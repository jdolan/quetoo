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
#include "cg_aces_goggles.h"

/**
 * @file
 * @brief An aircraft's engine as it is heard and seen: its sound, at its speed and as loud as the power
 * it makes, a rotary's catching and windmilling among it, and its faults: a try at starting it that
 * does not catch, its coughs and its knocking; the exhaust, the smoke, the fire and the steam it
 * leaves, and the dust it raises; and the castor oil that a rotary showers its pilot's goggles with.
 */

/**
 * @brief Every rotary's engine turning with its ignition cut, by the blip switch or the magnetos:
 * noise shaped to the Pup's as it ran down, swelling with its propeller's blades, at its speed.
 */
static const PMoveEngineLayer windmill = { "aircraft/rotary/windmill", 605.6f };

/**
 * @brief Every rotary's engine catching from rest: the Camel's first coughs.
 */
#define CG_ENGINE_START "aircraft/rotary/start"

/**
 * @brief Every engine's faults: turned over by hand without catching, a cough as it misfires, and the
 * rattle of detonation.
 */
#define CG_ENGINE_FAILED_START "aircraft/engine/failedstart"
#define CG_ENGINE_SPUTTER "aircraft/engine/sputter"
#define CG_ENGINE_KNOCK "aircraft/engine/knock"

/**
 * @brief Each aircraft's engine sound, and its loops' samples, as loaded, and its faults'.
 */
static struct {
  const PMoveEngine *sound;
  SoundSample *running, *idle;
  SoundSample *layers[MAX_ENGINE_LAYERS], *windmill, *start;
  SoundSample *failedStart, *sputter, *knock;
} engines[MAX_AIRCRAFT];

/**
 * @brief How fully a rotary's engine fires, by entity, from 0, its ignition cut, to 1; and when it
 * was last heard, so that an engine heard anew is heard as it is, and not as starting.
 */
typedef struct {
  float firing;
  uint32_t heard;
} CGameEngineState;

static CGameEngineState engineStates[MAX_ENTITIES];

/**
 * @brief The seconds in which a rotary's engine falls quiet as its ignition is cut, and catches
 * again: blipped on the ground, its firing stops, and starts again, within 0.1 to 0.15 s.
 */
#define CG_ENGINE_CATCH .12f

/**
 * @brief How loud a rotary's engine turning with its ignition cut is, against it firing at the same
 * speed: blipped on the ground at full throttle, 11 to 13 dB quieter.
 */
#define CG_ENGINE_WINDMILL_GAIN .25f

/**
 * @brief The share of its rated speed below which an engine that catches starts, coughing, rather
 * than catching as it windmills; and the milliseconds unheard after which an engine is heard anew.
 */
#define CG_ENGINE_START_RPM .15f
#define CG_ENGINE_HEARD 500

/**
 * @brief How far apart, in tones, the pitches of an engine's coughs fall: a semitone and a half either
 * way. And the share of its rated speed that a knocking engine's rattle is pitched across, either
 * way: the rattle's own pitch is the engine's at its rated speed.
 */
#define CG_ENGINE_SPUTTER_PITCH 6
#define CG_ENGINE_KNOCK_SPEED .5f

/**
 * @brief How many puffs at once the slipstream can twist, as many as a dozen aircraft trail near by,
 * and the time, in seconds, over which a puff's twist falls by a factor of e, as the slipstream mixes
 * into the air behind the aircraft. A puff that has outlived four of them no longer turns.
 */
#define CG_SWIRLS 16384
#define CG_SWIRL_DECAY 1.5f

/**
 * @brief The slipstream a puff was released in: a point on its axis, which drifts with the air that
 * carries the puff, the axis, its disc's radius, and its rate, in radians per second, as it was
 * released. The puff it twists is named, so that a newer one that takes its place is not twisted
 * twice.
 */
typedef struct {
  const CGameSprite *sprite;
  Vec3 hub;
  Vec3 axis;
  float radius;
  float rate;
} CGameSwirl;

static CGameSwirl swirls[CG_SWIRLS];
static uint32_t numSwirls;

/**
 * @see cg_aces.h
 */
void Cg_InitPropwash(CGamePropwash *propwash, const PMoveAircraft *a, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up, float rpm, float speed) {

  *propwash = (CGamePropwash) {
    .axis = forward,
    .numPropellers = a->numPropellers,
  };

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *propeller = &a->propellers[i];

    Vec3 hub = Vec3_Fmaf(origin, propeller->hub.x, forward);
    hub = Vec3_Fmaf(hub, -propeller->hub.y, right);
    hub = Vec3_Fmaf(hub, propeller->hub.z, up);

    propwash->hubs[i] = hub;
    propwash->radii[i] = propeller->radius;
    propwash->rates[i] = Pm_SlipstreamSwirl(a, i, rpm, speed, origin.z);
  }
}

/**
 * @brief Turns a puff about its slipstream's axis, as the slipstream spins, while it mixes away. The
 * spin is the slipstream's own: within its disc's radius it turns as one, and it fades to nothing
 * within half as far again, so that the dust it blows from beneath it, and the air beside it, do not
 * whirl about it. The puff's own drift carries the axis with it, so that the twist only turns it. It is
 * seen to turn, too, as much as it is seen along the axis.
 */
static void Cg_Swirl_Think(CGameSprite *s, float life, float delta) {

  CGameSwirl *swirl = s->data;

  const float age = life * s->lifetime / 1000.f;

  if (swirl->sprite != s || age > 4.f * CG_SWIRL_DECAY) {
    if (swirl->sprite == s) {
      swirl->sprite = NULL;
    }
    s->Think = NULL;
    s->data = NULL;
    return;
  }

  swirl->hub = Vec3_Fmaf(swirl->hub, delta, s->velocity);

  const Vec3 offset = Vec3_Subtract(s->origin, swirl->hub);
  const float along = Vec3_Dot(offset, swirl->axis);
  const Vec3 radial = Vec3_Fmaf(offset, -along, swirl->axis);
  const float r = Vec3_Length(radial);

  const float within = 1.f - Clampf01((r - swirl->radius) / (.5f * swirl->radius));
  const float angle = swirl->rate * expf(-age / CG_SWIRL_DECAY) * within * delta;

  const Vec3 turned = Vec3_Add(Vec3_Scale(radial, cosf(angle)), Vec3_Scale(Vec3_Cross(swirl->axis, radial), sinf(angle)));
  s->origin = Vec3_Add(Vec3_Fmaf(swirl->hub, along, swirl->axis), turned);

  s->rotation += angle * Vec3_Dot(cgi.view->forward, swirl->axis);
}

/**
 * @see cg_aces.h
 */
CGameSprite *Cg_AddPropwashSprite(const CGamePropwash *propwash, const CGameSprite *sprite) {

  CGameSprite *s = Cg_AddWindSprite(sprite);
  if (!s || !propwash) {
    return s;
  }

  // it is released in the slipstream of the propeller it is nearest across the axis
  int32_t nearest = -1;
  float least = FLT_MAX;

  for (int32_t i = 0; i < propwash->numPropellers; i++) {
    const Vec3 offset = Vec3_Subtract(s->origin, propwash->hubs[i]);
    const float across = Vec3_Length(Vec3_Fmaf(offset, -Vec3_Dot(offset, propwash->axis), propwash->axis));

    if (across < least) {
      least = across;
      nearest = i;
    }
  }

  if (nearest < 0 || propwash->rates[nearest] == 0.f) {
    return s;
  }

  CGameSwirl *swirl = &swirls[numSwirls++ % CG_SWIRLS];
  *swirl = (CGameSwirl) {
    .sprite = s,
    .hub = propwash->hubs[nearest],
    .axis = propwash->axis,
    .radius = propwash->radii[nearest],
    .rate = propwash->rates[nearest],
  };

  // the swirl is the pool's, not the heap's: a puff that dies while it is held must not free it
  s->Think = Cg_Swirl_Think;
  s->data = swirl;
  s->flags |= SPRITE_DATA_NO_FREE;

  return s;
}

/**
 * @see cg_aces.h
 */
void Cg_EngineExhaust(const PMoveAircraft *a, const Vec3 engine, const Vec3 forward, float rpm, float distance, float density, const CGamePropwash *propwash) {

  const float speed = Clampf01(rpm / a->rpmMax);
  const float scale = Clampf(distance / CG_EXHAUST_NEAR, 1.f, CG_EXHAUST_MAX_SCALE);

  const Vec3 tint = a->engine == PM_ENGINE_INLINE ? MakeVec3(.77f, .72f, .78f) : MakeVec3(.88f, .92f, .88f);

  // each puff lives, spreads and drifts in the wake as it will, so that the trail is ragged and frays
  Cg_AddPropwashSprite(propwash, &(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(Vec3_Fmaf(engine, -1.f, forward), Vec3_RandomRange(-.1f, .1f)),
    .velocity = Vec3_Add(Vec3_Scale(forward, -2.f), Vec3_RandomRange(-1.f, 1.f)),
    .friction = 3.f,
    .lifetime = (uint32_t) (CG_EXHAUST_LIFETIME * RandomRangef(.5f, 1.5f)),
    .size = RandomRangef(.5f, .75f) * (.6f + .6f * speed) * scale,
    .sizeVelocity = RandomRangef(1.f, 3.f) * scale,
    .rotation = RandomRadian(),
    .color = Vec3_Mix(Vec3_One(), tint, (.3f + .7f * speed) * density),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @brief How many sprites of droplets of castor oil there are, `sprites/oil/drop_<n>`, which aces-data's
 * `goggles_oil.py` paints: each a mask, white where the droplet is, its head at the right and its tail
 * thinning to the left.
 */
#define CG_OIL_DROPLET_IMAGES 6

/**
 * @brief How many droplets can be on the goggles at once: more than a rotary throws in the time that
 * the wind takes to wipe one away where the aircraft is slowest, its pilot's goggles in its slipstream
 * alone.
 */
#define CG_OIL_DROPLETS 256

/**
 * @brief The color that castor oil tints the view through it, amber, and the least and the most of
 * it that a droplet tints it: faintly, as a film on the goggles does.
 */
#define CG_OIL_CASTOR MakeVec3(.6f, .37f, .07f)
#define CG_OIL_DROPLET_FAINT .2f
#define CG_OIL_DROPLET_DARK .45f

/**
 * @brief The least and the most of the screen's width that a droplet's sprite spans, most of them
 * small.
 */
#define CG_OIL_DROPLET_SMALL .012f
#define CG_OIL_DROPLET_LARGE .03f

/**
 * @brief The least and the most that the wind runs a droplet out from the middle of the goggles, in the
 * screen's half heights, by the time that it wipes it away; and the least and the most of the time it
 * takes to wipe a spatter away that it takes to wipe a droplet.
 */
#define CG_OIL_DROPLET_RUN_LEAST .03f
#define CG_OIL_DROPLET_RUN_MOST .12f
#define CG_OIL_DROPLET_WIPE_LEAST .25f
#define CG_OIL_DROPLET_WIPE_MOST .5f

/**
 * @brief How far in front of the eye a droplet is drawn, in the view's near distances: just beyond the
 * near plane, nearer than anything in the cockpit.
 */
#define CG_OIL_DROPLET_NEAR 1.25f

/**
 * @brief A droplet of castor oil on the goggles: where it struck them, in the screen's half heights from
 * its middle, so that its run is the same however wide the screen is; how far the wind runs it out
 * before it is wiped away; and its width, as a share of the screen's.
 */
typedef struct {
  Vec2 place;
  float run;
  float width;
} CGameOilDroplet;

/**
 * @brief The castor oil on the goggles: the droplets' sprites, the droplets, the next of them to land,
 * and the seconds until the next few land.
 */
static struct {
  RenderAtlasImage *images[CG_OIL_DROPLET_IMAGES];
  CGameOilDroplet droplets[CG_OIL_DROPLETS];
  size_t next;
  float due;
} oil;

/**
 * @brief Holds a droplet where it struck the goggles, in front of the eye however the pilot looks,
 * rolls or zooms, as the wind runs it out from their middle. The chase camera has no goggles: there, it
 * is freed, by a size below zero, before it is drawn.
 */
static void Cg_OilDroplet_Think(CGameSprite *s, float life, float delta) {

  if (!Cg_ViewIsSelf()) {
    s->size = -1.f;
    return;
  }

  const CGameOilDroplet *droplet = s->data;
  const RenderView *view = cgi.view;

  const float depth = (view->nearDistance ?: NEAR_DIST) * CG_OIL_DROPLET_NEAR;

  // the view's half width and half height, at a distance of one
  const float w = tanf(Radians(view->fov.x)), h = tanf(Radians(view->fov.y));

  const float out = atan2f(droplet->place.y, droplet->place.x);
  const float run = droplet->run * life;

  const float x = (droplet->place.x + cosf(out) * run) * h / w;
  const float y = droplet->place.y + sinf(out) * run;

  Vec3 origin = Vec3_Fmaf(view->origin, depth, view->forward);
  origin = Vec3_Fmaf(origin, x * w * depth, view->right);
  s->origin = Vec3_Fmaf(origin, y * h * depth, view->up);

  s->size = droplet->width * 2.f * w * depth;

  // its roll takes the place of the view's: its head is turned out from the middle, its tail behind
  s->rotation = Radians(view->angles.z) - out;
}

/**
 * @see cg_aces.h
 */
void Cg_LoadOilSprites(RenderAtlas *atlas) {
  char name[MAX_QPATH];

  for (size_t i = 0; i < lengthof(oil.images); i++) {
    Str_Format(name, sizeof(name), "sprites/oil/drop_%zd", i);
    oil.images[i] = cgi.LoadAtlasImage(atlas, name, IMG_SPRITE);
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddOilShower(void) {

  const PlayerState *ps = &cgi.client->frame.ps;
  const PMoveAircraft *a = Pm_Aircraft(ps->stats[STAT_AIRCRAFT]);

  const bool flying = ps->pmState.type == PM_NORMAL && !ps->stats[STAT_SPECTATOR];
  const bool rotary = a->engine == PM_ENGINE_ROTARY || a->engine == PM_ENGINE_COUNTER_ROTARY;

  float rate = 0.f;
  if (Cg_ViewIsSelf() && flying && rotary && a->rpm > 0.f) {
    rate = Cg_OilShower(ps->stats[STAT_ENGINE_RPM] / a->rpm);
  }

  if (rate <= 0.f) {
    oil.due = 0.f;
    return;
  }

  oil.due -= MILLIS_TO_SECONDS(cgi.client->worldMsec);
  if (oil.due > 0.f) {
    return;
  }

  const float aspect = tanf(Radians(cgi.view->fov.x)) / tanf(Radians(cgi.view->fov.y));
  const uint32_t wipe = Cg_OilWipe(Vec3_Length(ps->pmState.velocity));

  // a few land at once, every few frames
  const int32_t count = RandomRangei(1, 4);

  for (int32_t i = 0; i < count; i++) {
    CGameOilDroplet *droplet = &oil.droplets[oil.next++ % lengthof(oil.droplets)];

    // more of it low in the view, where the engine throws it from, than about the middle
    droplet->place = MakeVec2(RandomRangef(-aspect, aspect), 2.f * powf(Randomf(), 1.5f) - 1.f);
    droplet->run = Mixf(CG_OIL_DROPLET_RUN_LEAST, CG_OIL_DROPLET_RUN_MOST, Randomf());
    droplet->width = Mixf(CG_OIL_DROPLET_SMALL, CG_OIL_DROPLET_LARGE, Randomf() * Randomf());

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = oil.images[RandomRangeu(0, lengthof(oil.images))],
      .lifetime = (uint32_t) (wipe * Mixf(CG_OIL_DROPLET_WIPE_LEAST, CG_OIL_DROPLET_WIPE_MOST, Randomf())),
      .color = Vec3_Mix(Vec3_One(), CG_OIL_CASTOR, Mixf(CG_OIL_DROPLET_FAINT, CG_OIL_DROPLET_DARK, Randomf())),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN | SPRITE_SURFACE | SPRITE_DATA_NO_FREE,
      .Think = Cg_OilDroplet_Think,
      .data = droplet,
    });
  }

  oil.due = count / rate * Mixf(.5f, 1.5f, Randomf());
}

/**
 * @see cg_aces.h
 */
void Cg_GroundDust(const Vec3 ground, const Vec3 heading, float roll, float wash, const CGamePropwash *propwash) {

  const float thickness = Maxf(roll, wash);
  const Vec3 side = MakeVec3(heading.y, -heading.x, 0.f);

  Vec3 origin = Vec3_Fmaf(ground, RandomRangef(-1.f, 1.f), side);
  origin = Vec3_Add(Vec3_Fmaf(origin, .5f, Vec3_Up()), Vec3_RandomRange(-.2f, .2f));

  Cg_AddPropwashSprite(propwash, &(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = origin,
    .velocity = Vec3_Add(Vec3_Scale(heading, -6.f * wash), MakeVec3(RandomRangef(-.5f, .5f), RandomRangef(-.5f, .5f), RandomRangef(.2f, .6f))),
    .friction = 1.f,
    .lifetime = CG_DUST_LIFETIME + Randomf() * 600,
    .size = RandomRangef(1.5f, 2.25f) * (.6f + .4f * thickness),
    .sizeVelocity = 1.5f + 1.5f * thickness,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .color = Vec3_Scale(CG_DUST_COLOR, .3f + .7f * thickness),
  });
}

/**
 * @see cg_aces.h
 */
void Cg_EngineTrail(const ClientEntity *ent, const Vec3 engine, const CGamePropwash *propwash) {

  const int32_t effects = ent->current.effects;

  const bool fire = effects & EF_ENGINE_FIRE;
  const bool heavy = (effects & EF_ENGINE_STATE) == EF_ENGINE_HEAVY;

  Cg_AddPropwashSprite(propwash, &(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(engine, Vec3_RandomRange(-.3f, .3f)),
    .velocity = Vec3_RandomRange(-.5f, .5f),
    .acceleration.z = .5f,
    .lifetime = 3000 + Randomf() * 1000,
    .size = RandomRangef(1.25f, 1.875f) * (heavy ? 1.6f : 1.f),
    .sizeVelocity = heavy ? 3.75f : 2.5f,
    .rotationVelocity = RandomRangef(-.5f, .5f),
    .color = fire ? MakeVec3(.08f, .08f, .08f) : heavy ? MakeVec3(.34f, .32f, .29f) : MakeVec3(.6f, .6f, .6f),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });

  if (fire) {
    Cg_AddPropwashSprite(propwash, &(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = Vec3_Add(engine, Vec3_RandomRange(-.2f, .2f)),
      .velocity = Vec3_RandomRange(-.5f, .5f),
      .lifetime = 300 + Randomf() * 200,
      .size = RandomRangef(.8f, 1.6f),
      .sizeVelocity = -1.f,
      .color = ColorHSV(RandomRangef(20.f, 45.f), 1.f, 1.f).vec3,
    });
  }
}

/**
 * @see cg_aces.h
 */
void Cg_EngineSteam(const Vec3 engine, float distance, float density, const CGamePropwash *propwash) {

  const float scale = Clampf(distance / CG_EXHAUST_NEAR, 1.f, CG_EXHAUST_MAX_SCALE);

  Cg_AddPropwashSprite(propwash, &(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(engine, Vec3_RandomRange(-.3f, .3f)),
    .velocity = Vec3_Add(Vec3_RandomRange(-.6f, .6f), Vec3_Up()),
    .acceleration.z = 1.f,
    .lifetime = 2500 + Randomf() * 1000,
    .size = RandomRangef(.8f, 1.2f) * scale,
    .sizeVelocity = 2.5f * scale,
    .rotationVelocity = RandomRangef(-.5f, .5f),
    .color = Vec3_Scale(MakeVec3(.82f, .84f, .87f), density),
  });
}

/**
 * @see cg_aces.h
 */
void Cg_EngineSoot(const Vec3 engine, const Vec3 forward, float soot, float distance, float density, const CGamePropwash *propwash) {

  const float scale = Clampf(distance / CG_EXHAUST_NEAR, 1.f, CG_EXHAUST_MAX_SCALE);

  Cg_AddPropwashSprite(propwash, &(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(Vec3_Fmaf(engine, -1.f, forward), Vec3_RandomRange(-.2f, .2f)),
    .velocity = Vec3_Scale(forward, -2.f),
    .friction = 2.f,
    .acceleration.z = .3f,
    .lifetime = 2500 + 1500 * soot + Randomf() * 800,
    .size = RandomRangef(.7f, 1.f) * (.6f + .9f * soot) * scale,
    .sizeVelocity = (1.5f + 1.5f * soot) * scale,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.4f, .4f),
    .color = Vec3_Mix(Vec3_One(), Vec3_Mix(MakeVec3(.55f, .53f, .5f), MakeVec3(.1f, .09f, .08f), soot), density),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @see cg_aces.h
 */
void Cg_EngineMisfire(const ClientEntity *ent, int32_t index, const Vec3 engine, const Vec3 forward, float excess, float distance, const CGamePropwash *propwash) {

  const PMoveAircraft *a = Pm_Aircraft(index);

  Cg_EngineSputterSound(ent, index, engine);

  for (int32_t i = 0; i < 2; i++) {
    if (excess > 0.f) {
      Cg_EngineSoot(engine, forward, 1.f, distance, 1.f, propwash);
    } else {
      Cg_EngineExhaust(a, engine, forward, .5f * a->rpmMax, distance, 1.f, propwash);
    }
  }
}

/**
 * @brief Plays one of an engine's loops this frame, at the engine, pitched by its speed.
 */
static void Cg_EngineLoop(const ClientEntity *ent, const Vec3 engine, SoundSample *sample, const PMoveEngineLoop *loop, float rpm, float gain) {

  if (!sample || gain < .01f) {
    return;
  }

  const float pitch = Maxf(Clampf(loop->offset + loop->factor * rpm, loop->min, loop->max), .05f);

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .origin = engine,
    .entity = ent,
    .flags = S_PLAY_LOOP | S_PLAY_FRAME,
    .pitch = (int32_t) lroundf(log2f(pitch) * TONES_PER_OCTAVE),
    .gain = gain,
  });
}

/**
 * @brief Plays one of a rotary engine's loops this frame, at the engine, pitched by its speed
 * against the speed it was recorded at.
 */
static void Cg_EngineLayer(const ClientEntity *ent, const Vec3 engine, SoundSample *sample, const PMoveEngineLayer *layer, float rpm, float gain) {

  if (!sample || gain < .01f) {
    return;
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .origin = engine,
    .entity = ent,
    .flags = S_PLAY_LOOP | S_PLAY_FRAME,
    .pitch = (int32_t) lroundf(log2f(Clampf(rpm / layer->rpm, .05f, 2.f)) * TONES_PER_OCTAVE),
    .gain = gain,
  });
}

/**
 * @brief Sounds a rotary engine, at its speed: its loops recorded about its speed, as loud as the
 * power it makes, giving way to the sound of it windmilling as its ignition is cut, by the blip switch
 * or the magnetos, and back as it catches. The speed is the game's, which turns the engine against its
 * inertia, so that a blip's sound falls as the engine slows. One that catches from rest coughs.
 */
static void Cg_RotarySound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm, float power, bool firing) {

  const PMoveEngine *rotary = engines[index].sound;
  const float rated = Pm_Aircraft(index)->rpm;
  const uint32_t now = cgi.client->unclampedTime;

  CGameEngineState *state = &engineStates[ent->current.number];
  if (now - state->heard > CG_ENGINE_HEARD) {
    state->firing = firing;
  } else if (firing && state->firing == 0.f && rpm < CG_ENGINE_START_RPM * rated && engines[index].start) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = engines[index].start,
      .origin = engine,
      .entity = ent,
      .gain = .4f + .6f * Minf(power, 1.f),
    });
  }
  state->heard = now;

  const float step = cgi.client->worldMsec / 1000.f / CG_ENGINE_CATCH;
  state->firing = firing ? Minf(1.f, state->firing + step) : Maxf(0.f, state->firing - step);

  const float turning = Clampf01(rpm / rated);
  Cg_EngineLayer(ent, engine, engines[index].windmill, &windmill, rpm, CG_ENGINE_WINDMILL_GAIN * turning * (1.f - state->firing));

  if (state->firing <= 0.f) {
    return;
  }

  // the loops recorded either side of the engine's speed give way to each other at equal power; they
  // come in as an engine that has caught from rest speeds up, after its first coughs
  const float gain = (.4f + .6f * Minf(power, 1.f)) * state->firing * Clampf01(rpm / (2.f * CG_ENGINE_START_RPM * rated));
  const PMoveEngineLayer *layers = rotary->layers;
  const int32_t count = rotary->numLayers;

  int32_t below = 0;
  while (below < count - 1 && rpm >= layers[below + 1].rpm) {
    below++;
  }

  if (below == count - 1 || rpm <= layers[0].rpm) {
    Cg_EngineLayer(ent, engine, engines[index].layers[below], &layers[below], rpm, gain);
    return;
  }

  const float mix = (rpm - layers[below].rpm) / (layers[below + 1].rpm - layers[below].rpm);
  Cg_EngineLayer(ent, engine, engines[index].layers[below], &layers[below], rpm, gain * cosf(mix * .5f * (float) M_PI));
  Cg_EngineLayer(ent, engine, engines[index].layers[below + 1], &layers[below + 1], rpm, gain * sinf(mix * .5f * (float) M_PI));
}

/**
 * @see cg_aces.h
 */
void Cg_EngineSound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm, float power, bool firing) {

  const PMoveEngine *sound = engines[index].sound;
  if (sound && sound->numLayers) {
    Cg_RotarySound(ent, index, engine, rpm, power, firing);
    return;
  }

  // an engine that does not fire, its ignition cut or its engine out, is not heard, though the air
  // windmills its propeller
  if (!sound || power <= 0.f || !firing) {
    return;
  }

  const float gain = .4f + .6f * Minf(power, 1.f);

  float running = 1.f;
  if (engines[index].idle) {
    running = Clampf((rpm - sound->crossing + 200.f) / 400.f, 0.f, 1.f);
    Cg_EngineLoop(ent, engine, engines[index].idle, &sound->idle, rpm, gain * (1.f - running));
  }

  Cg_EngineLoop(ent, engine, engines[index].running, &sound->running, rpm, gain * running);
}

/**
 * @see cg_aces.h
 */
void Cg_EngineFailedStartSound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm) {

  // in the air, the wind turns the engine over, and it windmills
  if (rpm >= CG_ENGINE_START_RPM * Pm_Aircraft(index)->rpm) {
    return;
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = engines[index].failedStart,
    .origin = engine,
    .entity = ent,
    .flags = S_PLAY_FRAME,
  });
}

/**
 * @see cg_aces.h
 */
void Cg_EngineSputterSound(const ClientEntity *ent, int32_t index, const Vec3 engine) {

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = engines[index].sputter,
    .origin = engine,
    .entity = ent,
    .pitch = RandomRangei(-CG_ENGINE_SPUTTER_PITCH, CG_ENGINE_SPUTTER_PITCH + 1),
    .gain = RandomRangef(.8f, 1.f),
  });
}

/**
 * @see cg_aces.h
 */
void Cg_EngineKnockSound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm, float detonation) {

  const float speed = rpm / Pm_Aircraft(index)->rpm;

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = engines[index].knock,
    .origin = engine,
    .entity = ent,
    .pitch = (int32_t) lroundf(log2f(Clampf(speed, 1.f - CG_ENGINE_KNOCK_SPEED, 1.f + CG_ENGINE_KNOCK_SPEED)) * TONES_PER_OCTAVE),
    .gain = .5f + .5f * Clampf01(detonation),
  });
}

/**
 * @see cg_aces.h
 */
void Cg_ClearEngines(void) {
  memset(engines, 0, sizeof(engines));

  // and how each entity's engine fired, and when it was heard, by the last level's clock
  memset(engineStates, 0, sizeof(engineStates));
}

/**
 * @see cg_aces.h
 */
void Cg_LoadEngineSound(int32_t i) {

  const PMoveEngine *powerplant = Pm_Aircraft(i)->powerplant;
  if (powerplant && powerplant->numLayers) {
    engines[i].sound = powerplant;
    for (int32_t k = 0; k < powerplant->numLayers; k++) {
      engines[i].layers[k] = cgi.LoadSample(powerplant->layers[k].sample, ASSET_CONTEXT_SOUNDS);
    }
    engines[i].windmill = cgi.LoadSample(windmill.sample, ASSET_CONTEXT_SOUNDS);
    engines[i].start = cgi.LoadSample(CG_ENGINE_START, ASSET_CONTEXT_SOUNDS);
  } else if (powerplant && *powerplant->running.sample) {
    engines[i].sound = powerplant;
    engines[i].running = cgi.LoadSample(powerplant->running.sample, ASSET_CONTEXT_SOUNDS);
    if (*powerplant->idle.sample) {
      engines[i].idle = cgi.LoadSample(powerplant->idle.sample, ASSET_CONTEXT_SOUNDS);
    }
  }

  // every engine's faults sound alike
  engines[i].failedStart = cgi.LoadSample(CG_ENGINE_FAILED_START, ASSET_CONTEXT_SOUNDS);
  engines[i].sputter = cgi.LoadSample(CG_ENGINE_SPUTTER, ASSET_CONTEXT_SOUNDS);
  engines[i].knock = cgi.LoadSample(CG_ENGINE_KNOCK, ASSET_CONTEXT_SOUNDS);
}
