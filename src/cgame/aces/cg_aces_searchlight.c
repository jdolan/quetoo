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
 * @brief How wide a beam is at its lamp, in metres, and the pieces that it is drawn in, each wider and fainter than the
 * last, and as long as its distance from the lamp asks, so that none is seen to step.
 */
#define CG_SEARCHLIGHT_LAMP 1.2f
#define CG_SEARCHLIGHT_PIECES 64

/**
 * @brief How bright a beam is at its lamp.
 */
#define CG_SEARCHLIGHT_GLOW .24f

/**
 * @brief The carbon arc's color, a cold white.
 */
static const Vec3 searchlightColor = { { .8f, .9f, 1.f } };

/**
 * @brief The light that the beam throws on an aircraft within it: its radius, in metres, beyond the aircraft's own, and
 * how bright it is.
 */
#define CG_SEARCHLIGHT_SPOT 14.f
#define CG_SEARCHLIGHT_SPOT_INTENSITY 5.f

/**
 * @brief The beam across, soft at its edges, and the same all along it.
 */
static RenderImage *beamImage;

/**
 * @see cg_aces.h
 */
void Cg_LoadSearchlights(void) {
  beamImage = cgi.LoadImage("sprites/searchlight", IMG_SPRITE);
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
 * @see cg_aces.h
 */
void Cg_AddSearchlight(const ClientEntity *ent) {

  Vec3 dir;
  Vec3_Vectors(ent->angles, &dir, NULL, NULL);

  const float dark = Cg_Darkness();
  const float slope = 2.f * tanf(Radians(CG_SEARCHLIGHT_BEAM));

  // the pieces grow with their distance from the lamp, as the beam does
  const float growth = powf(CG_SEARCHLIGHT_REACH / 20.f, 1.f / (CG_SEARCHLIGHT_PIECES - 1));

  float from = 0.f, to = 20.f, reach = CG_SEARCHLIGHT_REACH;

  for (int32_t i = 0; i < CG_SEARCHLIGHT_PIECES; i++) {

    const Vec3 a = Vec3_Fmaf(ent->origin, from, dir), b = Vec3_Fmaf(ent->origin, to, dir);

    // a cloud stops it, and glows where it does
    if (Cg_CloudsHide(ent->origin, b)) {
      const float width = CG_SEARCHLIGHT_LAMP + slope * to;

      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.particle,
        .origin = a,
        .lifetime = 1,
        .size = 2.5f * width,
        .color = Vec3_Scale(searchlightColor, .10f * dark),
      });

      reach = to;
      break;
    }

    const float middle = .5f * (from + to);
    const float left = 1.f - middle / CG_SEARCHLIGHT_REACH;

    cgi.AddBeam(cgi.view, &(const RenderBeam) {
      .start = a,
      .end = b,
      .size = CG_SEARCHLIGHT_LAMP + slope * middle,
      .image = beamImage,
      .color = Vec3_Scale(searchlightColor, CG_SEARCHLIGHT_GLOW * dark * left * left),
      .stretch = 1.f,
    });

    from = to;
    to = Minf(to * growth, CG_SEARCHLIGHT_REACH);
  }

  // the lamp itself, seen from all about
  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.particle,
    .origin = ent->origin,
    .lifetime = 1,
    .size = 5.f,
    .color = Vec3_Scale(searchlightColor, .7f * dark),
  });

  Cg_SearchlightSpots(ent->origin, dir, reach);
}
