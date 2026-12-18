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
 * windsocks, which show it, and the gusts, which are heard.
 */

/**
 * @brief The gusts as they are heard: a rush of the wind, low and even, which loops without a seam;
 * and, as they blow harder, a whistle over it.
 */
#define CG_WIND_RUSH "ambient/wind_7"
#define CG_WIND_WHISTLE "ambient/wind_3"

/**
 * @brief The peak of the gusts, in metres per second, at which they are heard in full: a gusty day's,
 * near the ground. Gentler gusts are heard as they rise, but quieter. And the mean wind, a strong
 * breeze, that is heard in full, as loud as a fifth of a gust.
 */
#define CG_WIND_GUST 5.f
#define CG_WIND_MEAN 12.f

/**
 * @brief The airspeeds, in metres per second, between which the rush of the air past an aircraft
 * drowns out the gusts, which are heard in full below the first, at rest or taxiing, and not above
 * the second, in flight, where an aircraft rides them, and its engine and its wires are heard.
 */
#define CG_WIND_AIRSPEED_HEARD 8.f
#define CG_WIND_AIRSPEED_DROWNED 25.f

/**
 * @brief The seconds in which the sound swells as a gust comes, and in which it dies away after it.
 */
#define CG_WIND_ATTACK .6f
#define CG_WIND_RELEASE 2.f

static struct {

  /**
   * @brief The height of the ground beneath the view, which gives the sprites and the debris a height
   * above the ground to read the wind at.
   */
  float windGround;

  /**
   * @brief The gusts' sounds, and how loud they are this frame, from 0 to 1, which follows how hard
   * the wind gusts over its mean.
   */
  SoundSample *rush, *whistle;
  float gusting;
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
void Cg_LoadWindSound(void) {

  module.rush = cgi.LoadSample(CG_WIND_RUSH, ASSET_CONTEXT_SOUNDS);
  module.whistle = cgi.LoadSample(CG_WIND_WHISTLE, ASSET_CONTEXT_SOUNDS);

  module.gusting = 0.f;
}

/**
 * @see cg_aces.h
 */
void Cg_AddWindSound(void) {

  const PMoveWind *wind = Pm_GetWind();

  float level = 0.f;
  if (wind->speed > 0.f || wind->gust > 0.f) {
    const Vec3 eye = cgi.view->origin;

    const float height = Maxf(0.f, eye.z - module.windGround);

    float mean;
    const float gust = Pm_WindGust(eye, height, &mean);

    // a gust is heard as it rises over the mean, in full at half the gusts' peak, which they seldom
    // pass, and as loud as the gusts are strong
    const float peak = wind->gust * Pm_WindProfile(height);
    const float rise = peak > 0.f ? Clampf01(gust / (.5f * peak)) : 0.f;
    const float strength = Clampf01(peak / CG_WIND_GUST);

    level = Maxf(.2f * Clampf01(mean / CG_WIND_MEAN), rise * (.4f + .6f * strength));

    // the rush of the air past an aircraft that flies drowns them out
    const Vec3 velocity = cgi.client->frame.ps.pmState.velocity;
    const float airspeed = Vec3_Distance(velocity, Cg_WindAt_Aces(eye));
    const float flying = Clampf01((airspeed - CG_WIND_AIRSPEED_HEARD) / (CG_WIND_AIRSPEED_DROWNED - CG_WIND_AIRSPEED_HEARD));

    level *= 1.f - flying * flying * (3.f - 2.f * flying);
  }

  // it swells as a gust comes, and dies away slower after it, as a gust is heard to
  const float seconds = cgi.client->worldMsec / 1000.f;
  const float time = level > module.gusting ? CG_WIND_ATTACK : CG_WIND_RELEASE;
  module.gusting += (level - module.gusting) * Minf(1.f, seconds / time);

  if (module.gusting < .01f) {
    return;
  }

  // and rises a little in pitch as it blows harder, and whistles over its rush
  const int32_t pitch = (int32_t) lroundf(log2f(1.f + .08f * module.gusting) * TONES_PER_OCTAVE);
  const float whistle = Clampf01((module.gusting - .35f) / .65f);

  if (module.rush) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = module.rush,
      .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
      .gain = .8f * powf(module.gusting, .7f),
      .pitch = pitch,
      .entity = Cg_Self()
    });
  }

  if (module.whistle && whistle > 0.f) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = module.whistle,
      .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
      .gain = .5f * whistle * whistle * (3.f - 2.f * whistle),
      .pitch = pitch,
      .entity = Cg_Self()
    });
  }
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
