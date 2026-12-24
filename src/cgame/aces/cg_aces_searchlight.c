/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *
 * See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#include "cg_aces.h"

/**
 * @file
 * @brief The searchlights' beams, and the light that they throw on what they find.
 */

/**
 * @brief How far a beam is seen, in metres, in a clear sky, and half its angle, in degrees, which is the server's.
 */
#define CG_SEARCHLIGHT_REACH 5000.f
#define CG_SEARCHLIGHT_BEAM 1.2f

/**
 * @brief How wide a beam is at its lamp, in metres; the pieces that it is drawn in, each longer, wider and fainter than
 * the last, so that none is seen to step; and how long the first is, in metres.
 */
#define CG_SEARCHLIGHT_LAMP .96f
#define CG_SEARCHLIGHT_PIECES 64
#define CG_SEARCHLIGHT_FIRST 10.f

/**
 * @brief How bright a beam is at its lamp.
 */
#define CG_SEARCHLIGHT_GLOW .24f

/**
 * @brief The carbon arc's color, a cold white.
 */
static const Vec3 searchlightColor = { { .8f, .9f, 1.f } };

/**
 * @brief How far before the middle of its drum a searchlight's lens is, in metres.
 */
#define CG_SEARCHLIGHT_LENS .45f

/**
 * @brief The light that the beam throws on an aircraft within it: its radius, in metres, beyond the aircraft's own, and
 * how bright it is: four beams on a black hull show it dark gray.
 */
#define CG_SEARCHLIGHT_SPOT 14.f
#define CG_SEARCHLIGHT_SPOT_INTENSITY 2.f

/**
 * @brief The beam across, soft at its edges, and the same all along it.
 */
static RenderImage *beamImage;

/**
 * @brief A searchlight's trailer, its yoke and its drum, each about the lamp.
 */
static const RenderModel *baseModel, *yokeModel, *drumModel;

/**
 * @see cg_aces.h
 */
void Cg_LoadSearchlights(void) {

  beamImage = cgi.LoadImage("sprites/searchlight", IMG_SPRITE);

  baseModel = cgi.LoadModel(SEARCHLIGHT_MODEL);
  yokeModel = cgi.LoadModel("models/mapobjects/searchlight/yoke.obj");
  drumModel = cgi.LoadModel("models/mapobjects/searchlight/drum.obj");
}

/**
 * @return How far from the lamp, in metres, the piece of a beam begins: the pieces grow with their distance from it, as
 * the beam does.
 */
static float Cg_SearchlightEdge(int32_t piece) {

  if (piece == 0) {
    return 0.f;
  }

  return CG_SEARCHLIGHT_FIRST * powf(CG_SEARCHLIGHT_REACH / CG_SEARCHLIGHT_FIRST, (piece - 1) / (float) (CG_SEARCHLIGHT_PIECES - 1));
}

/**
 * @return How many of its pieces the beam from the lamp has before a cloud stops it, or all of them. What is hidden from
 * the lamp by a cloud is hidden from there on, so that the place is found by halves.
 */
static int32_t Cg_SearchlightPieces(const Vec3 lamp, const Vec3 dir) {

  if (!Cg_CloudsHide(lamp, Vec3_Fmaf(lamp, CG_SEARCHLIGHT_REACH, dir))) {
    return CG_SEARCHLIGHT_PIECES;
  }

  int32_t clear = 0, hidden = CG_SEARCHLIGHT_PIECES;
  while (hidden - clear > 1) {
    const int32_t middle = (clear + hidden) / 2;

    if (Cg_CloudsHide(lamp, Vec3_Fmaf(lamp, Cg_SearchlightEdge(middle), dir))) {
      hidden = middle;
    } else {
      clear = middle;
    }
  }

  return clear;
}

/**
 * @brief Lights the aircraft that the beam falls on, each from the side that the beam comes from.
 */
static void Cg_SearchlightSpots(const Vec3 lamp, const Vec3 dir, float reach) {

  const ClientFrame *frame = &cgi.client->frame;

  for (int32_t i = 0; i < frame->numEntities; i++) {

    const EntityState *s = &cgi.client->entityStates[(frame->entityState + i) & ENTITY_STATE_MASK];
    if (s->model1 != MODEL_CLIENT) {
      continue;
    }

    const ClientEntity *ent = &cgi.client->entities[s->number];
    const Vec3 toward = Vec3_Subtract(ent->origin, lamp);

    const float along = Vec3_Dot(toward, dir);
    if (along < 50.f || along > reach) {
      continue;
    }

    const float radius = Box3_Radius(ent->current.bounds) * .5f;
    const float off = Vec3_Distance(toward, Vec3_Scale(dir, along));
    if (off > along * tanf(Radians(CG_SEARCHLIGHT_BEAM)) + radius) {
      continue;
    }

    // beneath it, toward the lamp, so that its belly is lit and its back is dark
    const float spot = CG_SEARCHLIGHT_SPOT + 2.f * radius;
    const Vec3 origin = Vec3_Fmaf(ent->origin, -(.4f * spot), dir);

    cgi.AddLight(cgi.view, &(const RenderLight) {
      .origin = origin,
      .radius = spot,
      .color = searchlightColor,
      .intensity = CG_SEARCHLIGHT_SPOT_INTENSITY,
      .bounds = Box3_FromCenterRadius(origin, spot),
    });
  }
}

/**
 * @brief Draws a part of a searchlight, at the angles.
 */
static void Cg_AddSearchlightPart(const ClientEntity *ent, const RenderModel *model, const Vec3 angles) {

  cgi.AddEntity(cgi.view, &(const RenderEntity) {
    .id = ent,
    .model = model,
    .origin = ent->origin,
    .angles = angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .fadeDistance = Cg_ObjectDistance(),
  });
}

/**
 * @brief Draws a searchlight's beam from its lens, as far as it reaches or a cloud stops it, and lights what it falls on.
 */
static void Cg_AddSearchlightBeam(const Vec3 lens, const Vec3 dir) {

  const float dark = Cg_Darkness();
  const float slope = 2.f * tanf(Radians(CG_SEARCHLIGHT_BEAM));

  const int32_t pieces = Cg_SearchlightPieces(lens, dir);

  for (int32_t i = 0; i < pieces; i++) {

    const float from = Cg_SearchlightEdge(i), to = Cg_SearchlightEdge(i + 1);
    const float middle = .5f * (from + to);
    const float left = 1.f - middle / CG_SEARCHLIGHT_REACH;

    cgi.AddBeam(cgi.view, &(const RenderBeam) {
      .start = Vec3_Fmaf(lens, from, dir),
      .end = Vec3_Fmaf(lens, to, dir),
      .size = CG_SEARCHLIGHT_LAMP + slope * middle,
      .image = beamImage,
      .color = Vec3_Scale(searchlightColor, CG_SEARCHLIGHT_GLOW * dark * left * left),
      .stretch = 1.f,
    });
  }

  const float reach = Cg_SearchlightEdge(pieces);

  // a cloud that stops it glows where it does
  if (pieces < CG_SEARCHLIGHT_PIECES) {
    Cg_AddGlow(Vec3_Fmaf(lens, reach, dir), 2.5f * (CG_SEARCHLIGHT_LAMP + slope * reach), Vec3_Scale(searchlightColor, .10f * dark));
  }

  // the lamp itself, seen from all about
  Cg_AddGlow(lens, 5.f, Vec3_Scale(searchlightColor, .7f * dark));

  Cg_SearchlightSpots(lens, dir, reach);
}

/**
 * @see cg_aces.h
 */
bool Cg_AddSearchlight(const ClientEntity *ent) {

  const EntityState *s = &ent->current;
  const RenderModel *model = s->model1 ? cgi.client->models[s->model1] : NULL;

  if (!model || model != baseModel) {
    return false;
  }

  Cg_AddSearchlightPart(ent, baseModel, Vec3_Zero());
  Cg_AddSearchlightPart(ent, yokeModel, MakeVec3(0.f, ent->angles.y, 0.f));
  Cg_AddSearchlightPart(ent, drumModel, ent->angles);

  if (s->trail == TRAIL_SEARCHLIGHT) {
    Vec3 dir;
    Vec3_Vectors(ent->angles, &dir, NULL, NULL);

    Cg_AddSearchlightBeam(Vec3_Fmaf(ent->origin, CG_SEARCHLIGHT_LENS, dir), dir);
  }

  return true;
}
