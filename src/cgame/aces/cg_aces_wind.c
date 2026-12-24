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
 * @brief The slipstream, which takes over from the gusts as the aircraft flies: the rush of the air
 * past the pilot, a strong wind of its own, and the gusts' whistle over it, pitched higher the faster
 * they fly; and the wires, which sing with the air that passes them, in a note that rises with the
 * airspeed.
 */
#define CG_WIND_SLIPSTREAM "ambient/slipstream"
#define CG_WIND_WIRES "ambient/wires"

/**
 * @brief How far from the view, in metres, a wake is seen to lean the grass and the trees.
 */
#define CG_WAKE_DISTANCE 250.f

/**
 * @brief How much harder a wake leans them than a wind of its speed. They lean by the wind ten metres up, which is
 * about twice what it is among them, and a wake blows on them as fast as it is; and the ground turns back what would
 * blow through it, which doubles the wake where they stand.
 */
#define CG_WAKE_LEAN 4.f

/**
 * @brief The airspeed, in metres per second, from which the slipstream is heard. It is measured up to
 * the aircraft's never-exceed speed, so that a dive is a dive in every aircraft, as loud as it can be
 * flown.
 */
#define CG_SLIPSTREAM_AIRSPEED 6.f

/**
 * @brief How loud each layer of the slipstream is at never-exceed speed, from the cockpit, which is
 * open; and the fraction of that heard from the chase camera, where it is only the air that rushes
 * past the aircraft.
 */
#define CG_SLIPSTREAM_RUSH_GAIN .75f
#define CG_SLIPSTREAM_HISS_GAIN .55f
#define CG_SLIPSTREAM_WIRES_GAIN .22f
#define CG_SLIPSTREAM_EXTERNAL .35f
#define CG_SLIPSTREAM_EXTERNAL_WIRES .17f

/**
 * @brief The seconds in which each layer of the slipstream follows the airspeed.
 */
#define CG_SLIPSTREAM_SMOOTH .25f

/**
 * @brief The shares of `vne`, measured from CG_SLIPSTREAM_AIRSPEED, between which the wires come in:
 * from the cockpit, over the engine and the rush about the pilot, only at speed; from outside the
 * aircraft, where a wire's note carries over the rush, from a glide, so that one gliding in to land
 * with its engine stopped is heard singing as it comes.
 */
#define CG_SLIPSTREAM_WIRES_FROM .4f
#define CG_SLIPSTREAM_EXTERNAL_WIRES_FROM .1f
#define CG_SLIPSTREAM_WIRES_OVER .5f

/**
 * @brief How far off, in metres, another aircraft's slipstream is heard, as its gain falls by the
 * square of the share of it: a rush of air is lost in the wind sooner than an engine is, which is
 * heard to the sound stage's farthest distance, and a furball far off, a dozen aircraft at three
 * loops each, would take the channels that the guns near by need.
 */
#define CG_SLIPSTREAM_RANGE 300.f

/**
 * @brief Each entity's airspeed as its slipstream is heard, which follows its airspeed over
 * CG_SLIPSTREAM_SMOOTH, as our own does, so that a frame whose entity moved twice or not at all does
 * not jolt it; and when it was last heard, so that one heard anew is heard at its airspeed, and not
 * as speeding up from rest.
 */
typedef struct {
  float airspeed;
  uint32_t heard;
} CGameEntitySlipstream;

static CGameEntitySlipstream entitySlipstreams[MAX_ENTITIES];

/**
 * @brief The milliseconds unheard after which an entity's slipstream is heard anew.
 */
#define CG_SLIPSTREAM_HEARD 500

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
   * @brief The airspeed of the aircraft that is viewed, in metres per second, this frame.
   */
  float airspeed;

  /**
   * @brief The gusts' sounds, and how loud they are this frame, from 0 to 1, which follows how hard
   * the wind gusts over its mean.
   */
  SoundSample *rush, *whistle;
  float gusting;

  /**
   * @brief The slipstream's rush and wires, and how loud each of its layers is this frame, which
   * follows the airspeed.
   */
  SoundSample *slipstreamRush, *wires;
  float slipstream[3];
} module;

/**
 * @brief The layers of the slipstream.
 */
typedef enum {
  SLIPSTREAM_RUSH,
  SLIPSTREAM_HISS,
  SLIPSTREAM_WIRES,
} CGameSlipstreamLayer;

/**
 * @brief The slipstream's layers as they are heard at an airspeed: each one's gain, and its pitch
 * in tones.
 */
typedef struct {
  float gain[3];
  int32_t pitch[3];
} CGameSlipstream;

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
  Cg_UpdateWakes();

  const Vec3 eye = cgi.view->origin;
  const CollisionTrace ground = cgi.Trace(eye, Vec3_Fmaf(eye, -300.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);
  module.windGround = ground.startSolid ? eye.z : ground.end.z;

  const PMoveState *flight = &cgi.client->frame.ps.pmState;
  module.airspeed = Vec3_Distance(flight->velocity, Cg_AircraftWind(flight->origin));

  // what leans the grass and the trees, in the view's units
  const PMoveWind *wind = Pm_GetWind();
  const PMoveWindGusts gusts = Pm_WindGusts();
  const float yaw = Radians(wind->angle);

  cgi.view->wind = (RenderWind) {
    .direction = MakeVec2(cosf(yaw), sinf(yaw)),
    .speed = wind->speed * cgameUnitsPerMetre,
    .gust = wind->gust * cgameUnitsPerMetre,
    .waves = gusts.waves / cgameUnitsPerMetre,
    .carried = gusts.carried * cgameUnitsPerMetre,
    .age = gusts.age,
  };

  // and the wakes about the view, which lean them where they pass low over them
  CGameWake nearest[MAX_WAKES];
  const int32_t count = Cg_NearestWakes(Vec3_Scale(eye, 1.f / cgameUnitsPerMetre), CG_WAKE_DISTANCE, nearest, MAX_WAKES);

  for (int32_t i = 0; i < count; i++) {
    const CGameWake *w = &nearest[i];

    cgi.view->wind.wakes[i] = (RenderWake) {
      .start = Vec3_Scale(w->start, cgameUnitsPerMetre),
      .end = Vec3_Scale(w->end, cgameUnitsPerMetre),
      .startRadius = w->startRadius * cgameUnitsPerMetre,
      .endRadius = w->endRadius * cgameUnitsPerMetre,
      .direction = w->direction,
      .startSpeed = w->startSpeed * CG_WAKE_LEAN * cgameUnitsPerMetre,
      .endSpeed = w->endSpeed * CG_WAKE_LEAN * cgameUnitsPerMetre,
      .swirl = w->swirl * CG_WAKE_LEAN,
    };
  }

  cgi.view->wind.numWakes = count;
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
Vec3 Cg_AircraftWind(const Vec3 origin) {

  const PMoveWind *wind = Pm_GetWind();
  if (wind->speed <= 0.f && wind->gust <= 0.f && wind->turbulence <= 0.f) {
    return Vec3_Zero();
  }

  const CollisionTrace ground = cgi.Trace(origin, Vec3_Fmaf(origin, -PM_WIND_PROBE, Vec3_Up()), Box3_Zero(), NULL,
                                          CONTENTS_MASK_SOLID);

  return Pm_WindOverGround(origin, &ground);
}

/**
 * @see cg_aces.h
 */
float Cg_Airspeed(void) {
  return module.airspeed;
}

/**
 * @see cg_aces.h
 */
void Cg_LoadWindSound(void) {

  module.rush = cgi.LoadSample(CG_WIND_RUSH, ASSET_CONTEXT_SOUNDS);
  module.whistle = cgi.LoadSample(CG_WIND_WHISTLE, ASSET_CONTEXT_SOUNDS);
  module.slipstreamRush = cgi.LoadSample(CG_WIND_SLIPSTREAM, ASSET_CONTEXT_SOUNDS);
  module.wires = cgi.LoadSample(CG_WIND_WIRES, ASSET_CONTEXT_SOUNDS);

  module.gusting = 0.f;
  memset(module.slipstream, 0, sizeof(module.slipstream));

  // and each entity's, by the last level's clock
  memset(entitySlipstreams, 0, sizeof(entitySlipstreams));
}

/**
 * @return The tones of a pitch that rises from `from` to `to` octaves as `x` goes from 0 to 1.
 */
static int32_t Cg_SlipstreamPitch(float x, float from, float to) {
  return (int32_t) lroundf((from + (to - from) * x) * TONES_PER_OCTAVE);
}

/**
 * @return The slipstream at an airspeed, in metres per second, for an aircraft that must never
 * exceed `vne`: a rush, a strong wind of its own, from silence at rest to a roar at `vne`, and
 * brighter as it goes; a hiss over it, the gusts' whistle, which comes in at cruising speed; and,
 * above it, the wires, whose note rises with the airspeed, and which sing from the cockpit only at
 * speed. From outside the aircraft, from the chase camera or the ground, all of it is the air that
 * passes the aircraft, and quieter, but for the wires, which are heard from a glide.
 */
static CGameSlipstream Cg_Slipstream(float airspeed, float vne, bool external) {

  const float x = Clampf01((airspeed - CG_SLIPSTREAM_AIRSPEED) / Maxf(vne - CG_SLIPSTREAM_AIRSPEED, 1.f));
  const float hiss = Clampf01((x - .2f) / .8f);
  const float wires = Clampf01((x - (external ? CG_SLIPSTREAM_EXTERNAL_WIRES_FROM : CG_SLIPSTREAM_WIRES_FROM)) / CG_SLIPSTREAM_WIRES_OVER);

  return (CGameSlipstream) {
    .gain = {
      [SLIPSTREAM_RUSH] = (external ? CG_SLIPSTREAM_EXTERNAL : 1.f) * CG_SLIPSTREAM_RUSH_GAIN * powf(x, .9f),
      [SLIPSTREAM_HISS] = (external ? CG_SLIPSTREAM_EXTERNAL : 1.f) * CG_SLIPSTREAM_HISS_GAIN * hiss * hiss * (3.f - 2.f * hiss),
      [SLIPSTREAM_WIRES] = (external ? CG_SLIPSTREAM_EXTERNAL_WIRES : CG_SLIPSTREAM_WIRES_GAIN) * wires * wires * (3.f - 2.f * wires),
    },
    .pitch = {
      [SLIPSTREAM_RUSH] = Cg_SlipstreamPitch(x, -.1f, .3f),
      [SLIPSTREAM_HISS] = Cg_SlipstreamPitch(x, 0.f, .4f),
      // a wire's note is in proportion to the airspeed, and is recorded at about half of `vne`
      [SLIPSTREAM_WIRES] = (int32_t) lroundf(log2f(.5f + 1.2f * x) * TONES_PER_OCTAVE),
    },
  };
}

/**
 * @return The slipstream heard this frame, for as long as our aircraft flies, or a demo of its flight
 * is watched. Its layers swell and die away as the airspeed changes; they take over from the gusts,
 * and are heard over a throttled engine without drowning one at full power.
 */
static CGameSlipstream Cg_UpdateSlipstream(float airspeed) {

  CGameSlipstream slipstream = { 0 };

  if (Cg_IsFlying() || Cg_IsWatchingFlight()) {
    const PlayerState *ps = &cgi.client->frame.ps;
    const PMoveAircraft *a = Pm_Aircraft(Mini(Maxi(ps->stats[STAT_AIRCRAFT], 0), Pm_NumAircraft() - 1));

    slipstream = Cg_Slipstream(airspeed, a->vne, cgi.client->thirdPerson);
  }

  const float step = Minf(1.f, cgi.client->worldMsec / 1000.f / CG_SLIPSTREAM_SMOOTH);

  for (int32_t i = 0; i < 3; i++) {
    module.slipstream[i] += (slipstream.gain[i] - module.slipstream[i]) * step;
    slipstream.gain[i] = module.slipstream[i];
  }

  return slipstream;
}

/**
 * @brief Plays one of the wind's samples about the eye, as the gusts and the slipstream are heard in
 * it together. They share the whistle, and a frame's sound is one channel for each sample and
 * entity, so the last of two to be added would silence the first. Here they are heard as two sources
 * of one sound are: by their power, at their pitches weighted by it.
 */
static void Cg_AddWind(SoundSample *sample, float gust, int32_t gustPitch, float slip, int32_t slipPitch) {

  const float power = gust * gust + slip * slip;

  if (!sample || power < .01f * .01f) {
    return;
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
    .gain = Minf(1.f, sqrtf(power)),
    .pitch = (int32_t) lroundf((gust * gust * gustPitch + slip * slip * slipPitch) / power),
    .entity = Cg_Self()
  });
}

/**
 * @see cg_aces.h
 */
void Cg_AddWindSound(void) {

  const PMoveWind *wind = Pm_GetWind();

  // the air that passes the aircraft, and the wind that the listener hears, at the eye
  const Vec3 eye = cgi.view->origin;
  const float airspeed = Cg_Airspeed();

  const CGameSlipstream slipstream = Cg_UpdateSlipstream(airspeed);

  float level = 0.f;
  if (wind->speed > 0.f || wind->gust > 0.f) {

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
    const float flying = Clampf01((airspeed - CG_WIND_AIRSPEED_HEARD) / (CG_WIND_AIRSPEED_DROWNED - CG_WIND_AIRSPEED_HEARD));

    level *= 1.f - flying * flying * (3.f - 2.f * flying);
  }

  // it swells as a gust comes, and dies away slower after it, as a gust is heard to
  const float seconds = cgi.client->worldMsec / 1000.f;
  const float time = level > module.gusting ? CG_WIND_ATTACK : CG_WIND_RELEASE;
  module.gusting += (level - module.gusting) * Minf(1.f, seconds / time);

  // and rises a little in pitch as it blows harder, and whistles over its rush
  float rush = 0.f, whistle = 0.f;
  int32_t pitch = 0;

  if (module.gusting >= .01f) {
    const float w = Clampf01((module.gusting - .35f) / .65f);

    rush = .8f * powf(module.gusting, .7f);
    whistle = .5f * w * w * (3.f - 2.f * w);
    pitch = (int32_t) lroundf(log2f(1.f + .08f * module.gusting) * TONES_PER_OCTAVE);
  }

  Cg_AddWind(module.rush, rush, pitch, 0.f, 0);
  Cg_AddWind(module.slipstreamRush, 0.f, 0, slipstream.gain[SLIPSTREAM_RUSH], slipstream.pitch[SLIPSTREAM_RUSH]);
  Cg_AddWind(module.whistle, whistle, pitch, slipstream.gain[SLIPSTREAM_HISS], slipstream.pitch[SLIPSTREAM_HISS]);
  Cg_AddWind(module.wires, 0.f, 0, slipstream.gain[SLIPSTREAM_WIRES], slipstream.pitch[SLIPSTREAM_WIRES]);
}

/**
 * @see cg_aces.h
 */
void Cg_AircraftWindSound(const ClientEntity *ent, const PMoveAircraft *a, const Vec3 origin) {

  // its wind is traced for, so one too far off to be heard is left before that
  const float distance = Vec3_Distance(origin, cgi.view->origin);
  if (distance > CG_SLIPSTREAM_RANGE) {
    return;
  }

  CGameEntitySlipstream *s = &entitySlipstreams[ent->current.number];
  const uint32_t now = cgi.client->unclampedTime;

  // the air that passes it, as its own wind is, which follows its airspeed as our own does
  const float airspeed = Vec3_Distance(Cg_EntityVelocity(ent), Cg_AircraftWind(origin));

  if (now - s->heard > CG_SLIPSTREAM_HEARD) {
    s->airspeed = airspeed;
  } else {
    s->airspeed += (airspeed - s->airspeed) * Minf(1.f, cgi.client->worldMsec / 1000.f / CG_SLIPSTREAM_SMOOTH);
  }
  s->heard = now;

  const float fade = 1.f - distance / CG_SLIPSTREAM_RANGE;
  const CGameSlipstream slipstream = Cg_Slipstream(s->airspeed, a->vne, true);

  SoundSample *samples[] = {
    [SLIPSTREAM_RUSH] = module.slipstreamRush,
    [SLIPSTREAM_HISS] = module.whistle,
    [SLIPSTREAM_WIRES] = module.wires,
  };

  // its layers are its own, by its entity, apart from ours and from every other's
  for (int32_t i = 0; i < 3; i++) {
    const float gain = slipstream.gain[i] * fade * fade;

    if (!samples[i] || gain < .01f) {
      continue;
    }

    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = samples[i],
      .origin = origin,
      .entity = ent,
      .flags = S_PLAY_LOOP | S_PLAY_FRAME,
      .pitch = slipstream.pitch[i],
      .gain = gain,
    });
  }
}

/**
 * @see cg_aces.h
 */
CGameSprite *Cg_AddWindSprite(const CGameSprite *sprite) {

  CGameSprite s = *sprite;

  const Vec3 wind = Cg_WindAt(s.origin);
  if (!Vec3_Equal(wind, Vec3_Zero())) {
    s.velocity = Vec3_Add(s.velocity, wind);
    s.acceleration = Vec3_Fmaf(s.acceleration, s.friction * Clampf01(Vec3_Length(wind) / 2.f), Vec3_Normalize(wind));
  }

  return Cg_AddSprite(&s);
}

/**
 * @return The wind at the windsock that stands at the origin: at its sock, its height above the ground, with the wakes
 * in it, which blow it as they do anything on the ground.
 */
static Vec3 Cg_WindsockWind(const Vec3 origin) {
  const Vec3 sock = Vec3_Fmaf(origin, CG_WINDSOCK_HEIGHT, Vec3_Up());
  return Vec3_Add(Pm_WindAt(sock, CG_WINDSOCK_HEIGHT), Pm_WakeAt(sock));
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
 * @brief Adds a part of a windsock to the scene, drawn as far as the aerodrome's buildings are, to
 * `cg_buildingDistance`.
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
      .fadeDistance = Maxf(cg_buildingDistance->value, 0.f) * cgameUnitsPerMetre,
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

/**
 * @brief The wakes that the server has told of, which have not yet faded, and the heads of those that propellers are
 * leaving, newest by each, as the entities that left them are drawn: the air that moves are predicted through.
 */
static PMoveWake closedWakes[PM_MAX_WAKES];
static int32_t numClosedWakes;

static PMoveWake headWakes[MAX_CLIENTS][MAX_AIRCRAFT_PROPELLERS];
static uint32_t headTimes[MAX_CLIENTS][MAX_AIRCRAFT_PROPELLERS];

static PMoveWake wakes[PM_MAX_WAKES];
static int32_t numWakes;
static uint32_t wakesTime;
static bool wakesDirty;

/**
 * @see cg_aces.h
 */
void Cg_ClearWakes(void) {

  numClosedWakes = numWakes = 0;
  memset(headTimes, 0, sizeof(headTimes));
  wakesDirty = true;
  Pm_SetWakes(NULL, 0);
}

/**
 * @see cg_aces.h
 */
void Cg_ParseWakes(void) {

  const uint32_t time = (uint32_t) cgi.ReadLong();
  const int32_t count = cgi.ReadByte();

  for (int32_t i = 0; i < count; i++) {

    PMoveWake w = { 0 };
    PMoveWakeCode code;

    w.owner = cgi.ReadByte();
    w.propeller = cgi.ReadByte();
    w.start = cgi.ReadPosition();
    w.t1 = time - (uint32_t) cgi.ReadShort();
    w.t0 = w.t1 - (uint32_t) cgi.ReadShort();

    for (int32_t j = 0; j < 3; j++) {
      code.reach[j] = (int16_t) cgi.ReadShort();
    }
    for (int32_t j = 0; j < 3; j++) {
      code.axis[j] = (int8_t) cgi.ReadChar();
    }
    code.radius = (uint8_t) cgi.ReadByte();
    code.speed = (uint8_t) cgi.ReadByte();
    code.swirl = (int8_t) cgi.ReadChar();

    Pm_DecodeWake(&w, &code);

    if (w.owner >= MAX_CLIENTS || w.propeller >= MAX_AIRCRAFT_PROPELLERS) {
      Cg_Warn("Bad wake %d/%d\n", w.owner, w.propeller);
      continue;
    }

    // each is told twice, and one that is already held is not held again
    bool held = false;
    for (int32_t j = 0; j < numClosedWakes && !held; j++) {
      held = closedWakes[j].owner == w.owner && closedWakes[j].propeller == w.propeller && closedWakes[j].t1 == w.t1;
    }

    if (held) {
      continue;
    }

    if (numClosedWakes == PM_MAX_WAKES) {
      memmove(closedWakes, closedWakes + 1, (PM_MAX_WAKES - 1) * sizeof(*closedWakes));
      numClosedWakes--;
    }

    closedWakes[numClosedWakes++] = w;
    wakesDirty = true;
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddWakeHeads(int32_t owner, const PMoveAircraft *a, bool running, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up) {

  if (owner < 0 || owner >= MAX_CLIENTS) {
    return;
  }

  for (int32_t p = 0; p < (a->noWakes ? 0 : a->numPropellers); p++) {

    headTimes[owner][p] = 0;

    if (!running) {
      continue;
    }

    // the newest that has been told of
    const PMoveWake *last = NULL;
    for (int32_t i = 0; i < numClosedWakes; i++) {
      const PMoveWake *w = &closedWakes[i];
      if (w->owner == owner && w->propeller == p && (!last || (int32_t) (w->t1 - last->t1) > 0)) {
        last = w;
      }
    }

    if (!last || cgi.client->time - last->t1 > 2 * PM_WAKE_INTERVAL) {
      continue;
    }

    const Vec3 hub = Pm_PropellerHub(a, p, origin, forward, right, up);

    headWakes[owner][p] = Pm_WakeHead(last, hub, forward, cgi.client->time);
    headTimes[owner][p] = cgi.client->time;
  }

  wakesDirty = true;
}

/**
 * @see cg_aces.h
 */
void Cg_UpdateWakes(void) {

  const uint32_t time = cgi.client->time;

  if (!wakesDirty && time == wakesTime) {
    return;
  }

  wakesTime = time;
  wakesDirty = false;

  // those that have faded away, and those that are yet to come, which a demo's seek back leaves
  int32_t kept = 0;
  for (int32_t i = 0; i < numClosedWakes; i++) {
    const int32_t age = (int32_t) (time - closedWakes[i].t1);
    if (age <= (int32_t) PM_WAKE_LIFE && age > -250) {
      closedWakes[kept++] = closedWakes[i];
    }
  }
  numClosedWakes = kept;

  numWakes = numClosedWakes;
  memcpy(wakes, closedWakes, numClosedWakes * sizeof(*wakes));

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    for (int32_t p = 0; p < MAX_AIRCRAFT_PROPELLERS; p++) {
      if (headTimes[i][p] && time - headTimes[i][p] < 200 && numWakes < PM_MAX_WAKES) {
        wakes[numWakes++] = headWakes[i][p];
      }
    }
  }

  Pm_SetWindTime(time);
  Pm_SetWakes(wakes, numWakes);
}

/**
 * @see cg_aces.h
 */
int32_t Cg_NearestWakes(const Vec3 point, float distance, CGameWake *out, int32_t max) {

  Cg_UpdateWakes();

  int32_t count = 0;
  float nearest[max];

  for (int32_t i = 0; i < numWakes; i++) {

    const PMoveWake *w = &wakes[i];

    const PMoveWakePoint start = Pm_WakeAtPiece(w, 0.f, wakesTime);
    const PMoveWakePoint middle = Pm_WakeAtPiece(w, .5f, wakesTime);
    const PMoveWakePoint end = Pm_WakeAtPiece(w, 1.f, wakesTime);

    if (start.speed <= 0.f && end.speed <= 0.f) {
      continue;
    }

    // how far the point is from the line between its ends, less how wide it is there
    const Vec3 line = Vec3_Subtract(end.origin, start.origin);
    const float length2 = Vec3_LengthSquared(line);
    const float along = length2 > .0001f ? Clampf01(Vec3_Dot(Vec3_Subtract(point, start.origin), line) / length2) : 0.f;
    const float gap = Vec3_Distance(point, Vec3_Fmaf(start.origin, along, line)) - Mixf(start.radius, end.radius, along);

    if (gap > distance) {
      continue;
    }

    int32_t slot = count;
    if (count == max) {
      slot = max - 1;
      if (nearest[slot] <= gap) {
        continue;
      }
    } else {
      count++;
    }

    while (slot > 0 && nearest[slot - 1] > gap) {
      nearest[slot] = nearest[slot - 1];
      out[slot] = out[slot - 1];
      slot--;
    }

    nearest[slot] = gap;
    out[slot] = (CGameWake) {
      .start = start.origin, .end = end.origin,
      .direction = Vec3_Scale(w->axis, -1.f),
      .startRadius = start.radius, .endRadius = end.radius,
      .startSpeed = start.speed, .endSpeed = end.speed,
      .swirl = middle.swirl,
      .owner = w->owner,
    };
  }

  return count;
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_WakeAt(const Vec3 point) {
  Cg_UpdateWakes();
  return Pm_WakeAt(point);
}

/**
 * @see cg_aces.h
 */
void Cg_Wakes_f(void) {

  Cg_UpdateWakes();

  int32_t heads = 0;
  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    for (int32_t p = 0; p < MAX_AIRCRAFT_PROPELLERS; p++) {
      heads += headTimes[i][p] && cgi.client->time - headTimes[i][p] < 200;
    }
  }

  cgi.Print("wakes: %d told of, %d heads, %d in the air at %u ms\n", numClosedWakes, heads, numWakes, cgi.client->time);

  CGameWake nearest[4];
  const int32_t count = Cg_NearestWakes(cgi.view->origin, 400.f, nearest, lengthof(nearest));
  for (int32_t i = 0; i < count; i++) {
    const CGameWake *w = &nearest[i];
    cgi.Print("  of client %d: from (%.0f %.0f %.0f) to (%.0f %.0f %.0f), %.1f m/s to %.1f m/s, %.1f m to %.1f m wide\n",
              w->owner, w->start.x, w->start.y, w->start.z, w->end.x, w->end.y, w->end.z,
              w->startSpeed, w->endSpeed, w->startRadius, w->endRadius);
  }
}
