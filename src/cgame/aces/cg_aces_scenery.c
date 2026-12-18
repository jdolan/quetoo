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
#include "cg_aces_windsock.h"

/**
 * @file
 * @brief The level's wind, which carries the smoke and the debris as it carries the aircraft, and the
 * windsocks, which show it.
 */

static struct {

  /**
   * @brief The height of the ground beneath the view, which gives the sprites and the debris a height
   * above the ground to read the wind at.
   */
  float windGround;
} module;

/**
 * @brief The most windsocks a level may stand.
 */
#define CG_MAX_WINDSOCKS 32

/**
 * @brief The windsock's models: its pole, which stands still, its frame, which turns, and its sock's
 * segments, from the mouth to the tail, each bent at its joints.
 */
static struct {
  const RenderModel *pole, *frame, *segments[CG_WINDSOCK_SEGMENTS];
} windsockModels;

/**
 * @brief The level's windsocks, `misc_windsock`, which the client game reads from its entities and
 * draws, each where it stands, at the foot of its pole, as the wind at it hangs it; and the time they
 * were last moved through it. The game has no use for them, and frees them.
 */
static struct {
  Vec3 origin;
  float angle;
  CGameWindsock sock;
} windsocks[CG_MAX_WINDSOCKS];

static int32_t numWindsocks;
static uint32_t windsockTime;

/**
 * @see cg_aces.h
 */
void Cg_ParseWind(void) {

  PMoveWind wind = { 0 };
  sscanf(cgi.ConfigString(CS_WIND), "%f %f %f %f", &wind.speed, &wind.angle, &wind.gust, &wind.turbulence);

  Pm_SetWind(&wind);
}

/**
 * @see cg_aces.h
 */
void Cg_UpdateWind(void) {

  Pm_SetWindTime(cgi.client->time);

  const Vec3 eye = cgi.view->origin;
  const CollisionTrace ground = cgi.Trace(eye, Vec3_Fmaf(eye, -300.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);
  module.windGround = ground.startSolid ? eye.z : ground.end.z;
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_WindAt_Aces(const Vec3 point) {

  const PMoveWind *wind = Pm_GetWind();
  if (wind->speed <= 0.f && wind->gust <= 0.f && wind->turbulence <= 0.f) {
    return Vec3_Zero();
  }

  return Pm_WindAt(point, Maxf(0.f, point.z - module.windGround));
}

/**
 * @see cg_aces.h
 */
void Cg_AddWindSprite(const CGameSprite *sprite) {

  CGameSprite s = *sprite;

  const Vec3 wind = Cg_WindAt(s.origin);
  if (!Vec3_Equal(wind, Vec3_Zero())) {
    s.velocity = Vec3_Add(s.velocity, wind);
    s.acceleration = Vec3_Fmaf(s.acceleration, s.friction * Clampf01(Vec3_Length(wind) / 2.f), Vec3_Normalize(wind));
  }

  Cg_AddSprite(&s);
}

/**
 * @return The wind at the windsock that stands at the origin: at its sock, its height above the ground.
 */
static Vec3 Cg_WindsockWind(const Vec3 origin) {
  return Pm_WindAt(Vec3_Fmaf(origin, CG_WINDSOCK_HEIGHT, Vec3_Up()), CG_WINDSOCK_HEIGHT);
}

/**
 * @see cg_aces.h
 */
void Cg_LoadWindsocks(void) {

  windsockModels.pole = cgi.LoadModel("models/mapobjects/windsock/pole.obj");
  windsockModels.frame = cgi.LoadModel("models/mapobjects/windsock/frame.obj");

  for (int32_t i = 0; i < CG_WINDSOCK_SEGMENTS; i++) {
    windsockModels.segments[i] = cgi.LoadModel(va("models/mapobjects/windsock/sock%d.obj", i));
  }

  numWindsocks = 0;
  windsockTime = cgi.client->time;

  const CollisionBsp *bsp = cgi.WorldModel()->bsp->collision;
  for (int32_t i = 0; i < bsp->numEntities; i++) {
    const Entity *def = bsp->entities[i];

    if (Str_Compare(cgi.EntityValue(def, "classname")->string, "misc_windsock")) {
      continue;
    }

    if (numWindsocks == CG_MAX_WINDSOCKS) {
      Cg_Warn("More than %d misc_windsock\n", CG_MAX_WINDSOCKS);
      break;
    }

    const Vec3 origin = cgi.EntityValue(def, "origin")->vec3;
    const float angle = cgi.EntityValue(def, "angle")->value;
    const float phase = fmodf(fabsf(origin.x * .013f + origin.y * .029f), 2.f * (float) M_PI);

    windsocks[numWindsocks].origin = origin;
    windsocks[numWindsocks].angle = angle;
    Cg_WindsockInit(&windsocks[numWindsocks].sock, Cg_WindsockWind(origin), angle, phase);

    numWindsocks++;
  }
}

/**
 * @brief Adds a part of a windsock to the scene, as a map's model is: scenery, which dissolves at
 * `r_entityDistance`.
 */
static void Cg_AddWindsockPart(const RenderModel *model, const Vec3 origin, const Vec3 angles) {

  if (model) {
    cgi.AddEntity(cgi.view, &(const RenderEntity) {
      .model = model,
      .origin = origin,
      .angles = angles,
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
      .effects = EF_SCENERY,
    });
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddWindsocks(void) {

  const uint32_t time = cgi.client->time;
  const float seconds = time > windsockTime ? (time - windsockTime) / 1000.f : 0.f;
  windsockTime = time;

  for (int32_t i = 0; i < numWindsocks; i++) {
    CGameWindsock *sock = &windsocks[i].sock;
    const Vec3 origin = windsocks[i].origin;

    Cg_WindsockUpdate(sock, Cg_WindsockWind(origin), seconds);

    Cg_AddWindsockPart(windsockModels.pole, origin, MakeVec3(0.f, windsocks[i].angle, 0.f));

    const Vec3 angles = MakeVec3(0.f, sock->yaw, 0.f);
    Cg_AddWindsockPart(windsockModels.frame, origin, angles);

    Vec3 forward, right, up;
    Vec3_Vectors(angles, &forward, &right, &up);

    for (int32_t j = 0; j < CG_WINDSOCK_SEGMENTS; j++) {
      Vec3 axes[3], translation, segmentOrigin, segmentAngles;
      Cg_WindsockFrame(sock, j, axes, &translation);
      Cg_PartPlace(axes, translation, forward, Vec3_Negate(right), up, origin, &segmentOrigin, &segmentAngles);
      Cg_AddWindsockPart(windsockModels.segments[j], segmentOrigin, segmentAngles);
    }
  }
}
