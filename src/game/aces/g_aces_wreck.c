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

#include "g_aces.h"

/**
 * @file
 * @brief The wreck that an aircraft leaves when its pilot dies: it flies on without them, as long as
 * the flight model can fly it, or falls, spinning in; and it crashes, and burns where it lies.
 */

/**
 * @brief How a wreck falls: no faster than a spinning aircraft descends, in metres per second; its
 * spin, in degrees per second, if it was spinning or broke up, or else the gentler turn it falls
 * into; the pitch and bank its nose falls to as it turns; and how long it burns where it crashed, in
 * milliseconds, before it is cleared away.
 */
#define G_WRECK_DESCENT 55.f
#define G_WRECK_SPIN 150.f
#define G_WRECK_TURN 12.f
#define G_WRECK_PITCH 60.f

/**
 * @brief The aircraft that each wreck was, by the wreck's entity number, from the moment that it was left: its pilot
 * flies another by the time it comes down, and a wreck of two minutes' fall is still what it was.
 */
static int16_t wreckAircraft[MAX_ENTITIES];

/**
 * @see g_aces.h
 */
float G_WreckWindmill(const PMoveAircraft *a, float rpm, const Vec3 velocity, const Vec3 wind, float dt) {
  return Pm_EngineSpool(a, rpm, false, 0.f, Vec3_Distance(velocity, wind), dt);
}

/**
 * @return The aircraft that a wreck was.
 */
static const PMoveAircraft *G_Wreck_Was(const GameEntity *ent) {
  return Pm_Aircraft(wreckAircraft[ent->s.number]);
}

/**
 * @brief How an airship's wreck falls: at no more than this speed, in metres a second, through the air; with its nose this
 * far up, in degrees, its stern low; and turning this slowly, in degrees a second.
 */
#define G_WRECK_AIRSHIP_DESCENT 30.f
#define G_WRECK_AIRSHIP_PITCH 15.f
#define G_WRECK_AIRSHIP_SPIN 3.f
#define G_WRECK_BANK 30.f
#define G_WRECK_BURN_MILLIS 30000

/**
 * @brief The least upward slope of the normal of a surface that a wreck lies on. It slides down any
 * steeper, rather than stopping in the air against it.
 */
#define G_WRECK_FLOOR .7f

/**
 * @brief A wreck that strikes something and moves less than this, in metres, in a tick lies on it,
 * however steep: it is wedged, or slid to rest, and would otherwise slide on forever in place.
 */
#define G_WRECK_REST .01f

/**
 * @return The angle, in degrees, that `from` turns by the shortest way to reach `to`.
 */
static float G_Wreck_AngleTo(float from, float to) {
  return ClampEuler(to - from + 180.f) - 180.f;
}

/**
 * @brief Clears a wreck away, once its pilot no longer watches it: they respawned, or left.
 */
static void G_Wreck_Burnout(GameEntity *ent) {

  if (ent->owner && ent->owner->inUse && ent->owner->client && ent->owner->client->corpse == ent) {
    ent->nextThink = gameLevel.time + 1000;
    return;
  }

  G_FreeEntity(ent);
}

/**
 * @return How far below its origin the point of an aircraft reaches, in its own space, at the
 * attitude whose axes are given.
 */
static float G_Wreck_Below(const Vec3 point, const Vec3 forward, const Vec3 right, const Vec3 up) {
  return -(forward.z * point.x - right.z * point.y + up.z * point.z);
}

/**
 * @brief The widest, in metres, that a box of an aircraft's airframe is, and is its fuselage's, not
 * its wings'.
 */
#define G_WRECK_FUSELAGE_WIDTH 2.5f

/**
 * @return How far, in metres, below its origin the lowest of what is left of a wreck reaches, at the
 * angles, once its wings and its tail have gone: its wheels, its tail skid, its propellers' hubs, and
 * the boxes of its fuselage, its engine and its crew.
 */
static float G_Wreck_Depth(const PMoveAircraft *a, const Vec3 angles) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  float depth = Maxf(G_Wreck_Below(a->wheels, forward, right, up), G_Wreck_Below(a->skid, forward, right, up));

  for (int32_t i = 0; i < a->numPropellers; i++) {
    depth = Maxf(depth, G_Wreck_Below(a->propellers[i].hub, forward, right, up));
  }

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const PMoveZone zone = a->hitZones[i];
    const Box3 box = a->hitBoxes[i];

    const bool fuselage = zone == PM_ZONE_AIRFRAME && box.maxs.y - box.mins.y < G_WRECK_FUSELAGE_WIDTH;
    if (!fuselage && zone != PM_ZONE_ENGINE && zone != PM_ZONE_PILOT && zone != PM_ZONE_GAS && zone < PM_ZONE_GUNNER) {
      continue;
    }

    Vec3 corners[8];
    Box3_ToPoints(box, corners);

    for (size_t j = 0; j < lengthof(corners); j++) {
      depth = Maxf(depth, G_Wreck_Below(corners[j], forward, right, up));
    }
  }

  return depth;
}

/**
 * @brief Reaches the wreck's bounds down to the lowest of what is left of it, at the angles: what it
 * falls and settles on.
 */
static void G_Wreck_SetDepth(GameEntity *ent, const PMoveAircraft *a, const Vec3 angles) {
  ent->bounds.mins.z = -G_Wreck_Depth(a, angles);
}

/**
 * @return The box that a wreck falls and settles by: narrow about its middle, from the lowest of what is
 * left of it, so that it lies on that, rather than on its middle.
 */
static Box3 G_Wreck_Box(const GameEntity *ent) {
  return MakeBox3(MakeVec3(-.5f, -.5f, Minf(ent->bounds.mins.z, 0.f)), MakeVec3(.5f, .5f, .5f));
}

/**
 * @brief How many stations along its length an airship's hull is felt for the ground at, and how many
 * points at each: its keel and both its flanks.
 */
#define G_WRECK_STATIONS 9

/**
 * @return The airship that a wreck was, or NULL if it was an aeroplane, or has no pilot's body to say.
 */
static const PMoveAircraft *G_Wreck_Airship(const GameEntity *ent) {

  const PMoveAircraft *a = G_Wreck_Was(ent);
  return a->airship ? a : NULL;
}

/**
 * @brief Traces a wreck's move, by delta, and returns where its origin ends, as a trace does: an
 * aeroplane's by the narrow column from its lowest part, which lies on that; an airship's by its whole
 * hull, a point at a time along its keel and its flanks, since a hull of nearly two hundred metres lies
 * on a roof under its nose or its stern, and not on the ground under its middle.
 */
static CollisionTrace G_Wreck_Trace(const GameEntity *ent, const Vec3 delta, int32_t mask) {

  const PMoveAircraft *a = G_Wreck_Airship(ent);
  if (!a) {
    return gi.Trace(ent->s.origin, Vec3_Add(ent->s.origin, delta), G_Wreck_Box(ent), ent, mask);
  }

  CollisionTrace sweep = { .fraction = 1.f, .end = Vec3_Add(ent->s.origin, delta) };

  Vec3 forward, right, up;
  Vec3_Vectors(ent->s.angles, &forward, &right, &up);

  const Box3 probe = MakeBox3(MakeVec3(-.5f, -.5f, -.5f), MakeVec3(.5f, .5f, .5f));

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] != PM_ZONE_GAS) {
      continue;
    }

    const Box3 hull = a->hitBoxes[i];
    const Vec3 middle = Box3_Center(hull);
    const Vec3 half = Vec3_Scale(Box3_Size(hull), .5f);

    for (int32_t k = 0; k < G_WRECK_STATIONS; k++) {

      const float t = (float) k / (G_WRECK_STATIONS - 1);

      // the hull tapers to its ends
      const float taper = Maxf(.3f, sqrtf(Maxf(0.f, 1.f - (2.f * t - 1.f) * (2.f * t - 1.f))));
      const float x = Mixf(hull.mins.x, hull.maxs.x, t);

      const Vec3 points[] = {
        MakeVec3(x, middle.y, middle.z - half.z * taper),
        MakeVec3(x, middle.y + half.y * taper, middle.z),
        MakeVec3(x, middle.y - half.y * taper, middle.z)
      };

      for (size_t j = 0; j < lengthof(points); j++) {
        const Vec3 p = points[j];

        Vec3 at = Vec3_Fmaf(ent->s.origin, p.x, forward);
        at = Vec3_Fmaf(at, -p.y, right);
        at = Vec3_Fmaf(at, p.z, up);

        const CollisionTrace tr = gi.Trace(at, Vec3_Add(at, delta), probe, ent, mask);
        if (tr.startSolid || tr.fraction < sweep.fraction) {
          sweep = tr;
          sweep.end = Vec3_Fmaf(ent->s.origin, tr.fraction, delta);
          if (tr.startSolid) {
            return sweep;
          }
        }
      }
    }
  }

  return sweep;
}

/**
 * @brief The wreck lies where it came to rest, and burns.
 */
static void G_Wreck_Rest(GameEntity *ent) {

  ent->velocity = Vec3_Zero();

  ent->Think = G_Wreck_Burnout;
  ent->nextThink = gameLevel.time + G_WRECK_BURN_MILLIS;
}

/**
 * @brief Moves the wreck along its velocity for a tick, a box that reaches down to the lowest of what
 * is left of it, stopping at what it strikes, which is water's surface as much as the ground.
 * @return True if it struck the ground, water, or anything solid that it lies on; false if it moves
 * on, or slides down a wall, a cliff or a roof's edge along it, toward the ground.
 */
static bool G_Wreck_Move(GameEntity *ent) {

  const CollisionTrace tr = G_Wreck_Trace(ent, Vec3_Scale(ent->velocity, QUETOO_TICK_SECONDS), CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);

  const float moved = Vec3_Distance(ent->s.origin, tr.end);

  ent->s.origin = tr.end;

  gi.LinkEntity(ent);

  if (tr.startSolid || (tr.fraction < 1.f && (tr.plane.normal.z > G_WRECK_FLOOR || moved < G_WRECK_REST))) {
    return true;
  }

  if (tr.fraction < 1.f) {
    const float into = -Vec3_Dot(ent->velocity, tr.plane.normal);
    ent->velocity = Vec3_Fmaf(ent->velocity, Maxf(0.f, into) * 1.001f, tr.plane.normal);
  }

  return false;
}

/**
 * @brief What is left of a wreck after it strikes: the share of its speed along the ground that it
 * skids on with, as its wings and tail are torn away; how fast, in metres per second each second, the
 * ground ploughs it to a stop; and the speed, in metres per second, below which it lies still.
 */
#define G_WRECK_SKID .3f
#define G_WRECK_PLOUGH 6.f
#define G_WRECK_STILL .5f

/**
 * @brief How far, in metres, below the lowest of a wreck the water that it lies on reaches it, and the
 * speed, in metres per second, at which it sinks through water, as it fills.
 */
#define G_WRECK_AFLOAT .5f
#define G_WRECK_SINK 1.f

/**
 * @return True if the wreck is in water, or lies on it.
 */
static bool G_Wreck_InWater(const GameEntity *ent) {

  Box3 box = G_Wreck_Box(ent);

  // a long nose strikes the water with the aircraft's middle well above it, and what strikes first is its
  // propeller's disc, whose lowest blade reaches below the hub by the disc's radius
  const PMoveAircraft *a = G_Wreck_Was(ent);

  Vec3 forward, right, up;
  Vec3_Vectors(ent->s.angles, &forward, &right, &up);

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *p = &a->propellers[i];
    const float reach = G_Wreck_Below(p->hub, forward, right, up) + p->radius * sqrtf(Maxf(0.f, 1.f - forward.z * forward.z));
    box.mins.z = Minf(box.mins.z, -reach);
  }

  box = Box3_Translate(box, ent->s.origin);
  box.mins.z -= G_WRECK_AFLOAT;

  return gi.BoxContents(box) & CONTENTS_MASK_LIQUID;
}

/**
 * @brief The wreck, which has struck, skids on along the ground, ploughing to a stop, and settles under
 * its own weight onto what is beneath it: a wreck whose wingtip struck a hillside, or whose nose
 * struck the ground with its middle high above it, falls on down, and lies on the lowest of what is
 * left of it, its wings and tail gone. In water, it is stopped, its fire is put out, and it sinks,
 * slowly, to the bottom.
 */
static void G_Wreck_Settle(GameEntity *ent) {

  const float dt = QUETOO_TICK_SECONDS;

  Vec3 velocity = ent->velocity;
  velocity.z -= PM_GRAVITY * dt;

  if (G_Wreck_InWater(ent)) {
    velocity = MakeVec3(0.f, 0.f, Maxf(velocity.z, -G_WRECK_SINK));
    ent->s.effects &= ~EF_ENGINE_FIRE;
  }

  const float speed = hypotf(velocity.x, velocity.y);
  if (speed > 0.f) {
    const float slowed = Maxf(0.f, speed - G_WRECK_PLOUGH * dt) / speed;
    velocity.x *= slowed;
    velocity.y *= slowed;
  }

  // it slides along what it meets, and is on the ground if any of that is level enough to lie on; one
  // whose nose dug a little deeper into the ground than the move met it rises onto the ground first
  if (G_Wreck_Trace(ent, Vec3_Zero(), CONTENTS_MASK_SOLID).startSolid) {
    if (G_Wreck_Airship(ent)) {
      // a hull that sank into roofs is lifted off them, a little a tick
      ent->s.origin = Vec3_Fmaf(ent->s.origin, 1.f, Vec3_Up());
    } else {
      const Vec3 above = Vec3_Fmaf(ent->s.origin, 1.f, Vec3_Up());
      const CollisionTrace rise = gi.Trace(above, ent->s.origin, G_Wreck_Box(ent), ent, CONTENTS_MASK_SOLID);
      if (!rise.startSolid) {
        ent->s.origin = rise.end;
      }
    }
  }

  bool grounded = false;
  float time = dt;

  for (int32_t i = 0; i < 3 && time > 0.f; i++) {
    const CollisionTrace tr = G_Wreck_Trace(ent, Vec3_Scale(velocity, time), CONTENTS_MASK_SOLID);

    if (tr.startSolid) {
      grounded = true;
      velocity = Vec3_Zero();
      break;
    }

    ent->s.origin = tr.end;

    if (tr.fraction == 1.f) {
      break;
    }

    time -= time * tr.fraction;
    grounded |= tr.plane.normal.z > G_WRECK_FLOOR;

    const float into = -Vec3_Dot(velocity, tr.plane.normal);
    velocity = Vec3_Fmaf(velocity, Maxf(0.f, into) * 1.001f, tr.plane.normal);
  }

  ent->velocity = velocity;

  gi.LinkEntity(ent);

  if (grounded && hypotf(velocity.x, velocity.y) < G_WRECK_STILL) {
    G_Wreck_Rest(ent);
  } else {
    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }
}

/**
 * @brief The wreck strikes the ground, or anything solid, at the velocity: a burst of flame and smoke
 * goes up where it struck, at once, and then it settles onto what is beneath it, and lies burning.
 */
static void G_Wreck_Crash(GameEntity *ent, const Vec3 velocity) {

  // its engine stops where it struck, and burns, unless it came down in water: its propeller no
  // longer turns, nor is it heard, over the respawn menu its pilot watches it from
  const bool burns = (ent->s.effects & EF_ENGINE_FIRE) || Vec3_Length(velocity) >= PM_CRASH_BURN_SPEED;
  const int32_t fire = G_Wreck_InWater(ent) || !burns ? 0 : EF_ENGINE_FIRE;
  ent->s.effects = (ent->s.effects & ~(EF_ENGINE_SMOKE | EF_ENGINE_STATE)) | fire | EF_ENGINE_OUT;

  PMoveControls controls;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(ent->s.data, &controls, &rpm, &lost);
  ent->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, 0.f, lost);

  G_AircraftCrash(ent->s.origin, velocity, ent->s.number);

  ent->velocity = MakeVec3(velocity.x * G_WRECK_SKID, velocity.y * G_WRECK_SKID, 0.f);
  ent->avelocity = Vec3_Zero();

  ent->Think = G_Wreck_Settle;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(ent);
}

/**
 * @brief The wreck falls, spinning, its nose dropping, as fast as gravity and its drag allow, until
 * the lowest of it strikes something.
 */
static void G_Wreck_Falling(GameEntity *ent, float descent, float pitch, float bank) {

  const float dt = QUETOO_TICK_SECONDS;

  // drag that grows as the square of its speed through the air holds it to its descent, and the air
  // carries it downwind
  const Vec3 wind = G_WindAt(ent->s.origin);

  Vec3 velocity = Vec3_Subtract(ent->velocity, wind);
  velocity.z -= PM_GRAVITY * dt;

  const float drag = PM_GRAVITY * Vec3_Length(velocity) / (descent * descent);
  velocity = Vec3_Add(Vec3_Scale(velocity, Maxf(0.f, 1.f - drag * dt)), wind);

  bank = copysignf(bank, ent->avelocity.y);

  ent->s.angles.x += G_Wreck_AngleTo(ent->s.angles.x, pitch) * Minf(1.f, dt);
  ent->s.angles.y = ClampEuler(ent->s.angles.y + ent->avelocity.y * dt);
  ent->s.angles.z += G_Wreck_AngleTo(ent->s.angles.z, bank) * Minf(1.f, dt);

  ent->velocity = velocity;

  if (G_Wreck_Move(ent)) {
    G_Wreck_Crash(ent, velocity);
  } else {
    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }
}

/**
 * @brief The wreck falls, spinning, its nose dropping.
 */
static void G_Wreck_Fall(GameEntity *ent) {
  const float down = G_Wreck_AngleTo(0.f, Vec3_Euler(Vec3_Down()).x);
  G_Wreck_Falling(ent, G_WRECK_DESCENT, down * G_WRECK_PITCH / 90.f, G_WRECK_BANK);
}

/**
 * @brief A dead airship's hull comes down slowly, as a great, burning, ragged thing, with no spin to speak of, its stern
 * heavier than its nose, and so low, and its nose tilted up, as the airships that burnt fell.
 */
static void G_Wreck_Sink(GameEntity *ent) {
  G_Wreck_Falling(ent, G_WRECK_AIRSHIP_DESCENT, -G_WRECK_AIRSHIP_PITCH, 0.f);
}

/**
 * @brief Readies a wreck that the flight model can not fly to fall, spinning in: its bounds reach down
 * to the lowest of what is left of it, at the attitude it begins to fall at, or the one its nose falls
 * to, whichever reaches lower.
 */
static void G_Wreck_BeginFall(GameEntity *ent, const PMoveAircraft *a) {

  if (a->airship) {
    ent->avelocity.y = copysignf(G_WRECK_AIRSHIP_SPIN, ent->avelocity.y);
    ent->bounds.mins.z = -G_Wreck_Depth(a, MakeVec3(-G_WRECK_AIRSHIP_PITCH, 0.f, 0.f));
    ent->Think = G_Wreck_Sink;
    return;
  }

  const float down = G_Wreck_AngleTo(0.f, Vec3_Euler(Vec3_Down()).x) * G_WRECK_PITCH / 90.f;

  const float depth = Maxf(G_Wreck_Depth(a, ent->s.angles),
                           Maxf(G_Wreck_Depth(a, MakeVec3(down, 0.f, G_WRECK_BANK)), G_Wreck_Depth(a, MakeVec3(down, 0.f, -G_WRECK_BANK))));

  ent->bounds.mins.z = -depth;
  ent->Think = G_Wreck_Fall;
}

/**
 * @brief How long a wreck that comes to rest on its wheels, or rolls on them, lies there before it
 * burns, in milliseconds, and the speed, in metres per second, below which it lies at once.
 */
#define G_WRECK_ROLL_MILLIS 4000
#define G_WRECK_ROLL_SPEED 2.f

/**
 * @brief An aircraft whose pilot was killed, flying on without them: the state of its movement, the
 * statistics that the movement reads its engine and surfaces by, the stick as the pilot slumped on
 * it, and when it was last let go of. A wreck holds one while it flies, in the slot its `count` names.
 */
typedef struct {
  GameEntity *wreck;
  PMoveState s;
  int16_t stats[MAX_STATS];
  PMoveControls controls;
  int32_t lost;
  float rpm;
  uint32_t flyTime;
  uint32_t groundTime;
} GameWreckFlight;

static GameWreckFlight wreckFlights[MAX_CLIENTS];

/**
 * @brief The wreck that the move flies, which its trace does not strike.
 */
static GameEntity *flyingWreck;

/**
 * @brief Clips a wreck's move to the world, as an aircraft's, which other aircraft pass through.
 */
static CollisionTrace G_Wreck_FlyTrace(const Vec3 start, const Vec3 end, const Box3 bounds) {
  return gi.Trace(start, end, bounds, flyingWreck, CONTENTS_MASK_CLIP_CORPSE);
}

/**
 * @return The flight of the wreck, or NULL if it has none.
 */
static GameWreckFlight *G_Wreck_Flight(const GameEntity *wreck) {

  if (wreck->count < 0 || wreck->count >= MAX_CLIENTS) {
    return NULL;
  }

  GameWreckFlight *flight = &wreckFlights[wreck->count];
  return flight->wreck == wreck ? flight : NULL;
}

/**
 * @brief The wreck flies on, as its aircraft did, through the flight model, with the stick stuck
 * where its pilot slumped on it, and creeping toward nose down, until it strikes the ground or the
 * world, or lies on its wheels, or comes down in water. Past its time limit, it falls as one that
 * the flight model can not fly does.
 */
static void G_Wreck_Fly(GameEntity *ent) {

  GameWreckFlight *flight = G_Wreck_Flight(ent);
  if (!flight) {
    ent->Think = G_Wreck_Fall;
    G_Wreck_Fall(ent);
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(flight->stats[STAT_AIRCRAFT]);

  if (gameLevel.time - flight->flyTime > PM_SLUMP_LIMIT) {
    flight->wreck = NULL;
    ent->avelocity.y = Randomf() < .5f ? -G_WRECK_SPIN : G_WRECK_SPIN;
    G_Wreck_BeginFall(ent, a);
    G_Wreck_Fall(ent);
    return;
  }

  const float dt = QUETOO_TICK_SECONDS;

  PMove pm = { 0 };
  pm.s = flight->s;
  pm.stats = flight->stats;
  pm.PointContents = gi.PointContents;
  pm.BoxContents = gi.BoxContents;
  pm.Trace = G_Wreck_FlyTrace;

  flyingWreck = ent;
  Pm_SetWindTime(gameLevel.time);
  Pm_FlyWreck(&pm, &flight->controls, dt);
  flyingWreck = NULL;

  // what it struck at, if it struck, which the move has taken from it; else what it moves at
  Vec3 impact;
  if (!Pm_Struck(&impact)) {
    impact = pm.s.velocity;
  }

  Pm_SlumpCreep(&flight->controls, dt);

  // an engine that delivers no power, stopped or shot dead, is not run on by its wreck as it fell,
  // but turns over with the air, or winds down
  if (!flight->stats[STAT_ENGINE_POWER]) {
    flight->rpm = G_WreckWindmill(a, flight->rpm, pm.s.velocity, G_WindAt(ent->s.origin), dt);
  }
  flight->stats[STAT_ENGINE_RPM] = (int16_t) lroundf(flight->rpm);

  flight->s = pm.s;

  ent->s.origin = pm.s.origin;
  ent->s.angles = pm.angles;
  ent->velocity = pm.s.velocity;
  ent->s.data = Pm_PackAircraftData(&flight->controls, flight->rpm, flight->lost);

  gi.LinkEntity(ent);

  // it ends where it strikes the ground or the world, or comes down in water, or lies on its wheels; and where it touches
  // the ground with anything else, or lands harder than its gear takes: a pilot's aircraft is damaged by what it
  // scrapes along and lands on, and a wreck has no pilot to spare, and would scrape on, held up by it, until it fell
  const float speed = Vec3_Length(pm.s.velocity);

  bool ends = (pm.s.flags & PMF_CRASHED) || Pm_Mishap(NULL, NULL);

  if (pm.s.flags & PMF_ON_GROUND) {
    if (!flight->groundTime) {
      flight->groundTime = gameLevel.time;
    }
    ends |= speed < G_WRECK_ROLL_SPEED || gameLevel.time - flight->groundTime > G_WRECK_ROLL_MILLIS;
  } else {
    flight->groundTime = 0;
  }

  if (ends) {
    flight->wreck = NULL;
    G_Wreck_SetDepth(ent, a, ent->s.angles);
    G_Wreck_Crash(ent, impact);
  } else {
    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }
}

/**
 * @brief Gives the wreck of the client's aircraft its flight, if the flight model can fly it: from
 * the state of the aircraft as its pilot died, with the stick slumped. An aircraft that crashed
 * while it was flown falls as the movement can not fly it; one that broke up flies, as it was
 * flown, without what separated.
 * @return True if the wreck flies.
 */
static bool G_Wreck_BeginFlight(GameClient *cl, GameEntity *wreck, const Vec3 velocity) {

  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  if (cl->ps.pmState.flags & PMF_CRASHED) {
    return false;
  }

  GameWreckFlight *flight = NULL;
  for (int32_t i = 0; i < MAX_CLIENTS && !flight; i++) {
    const GameWreckFlight *f = &wreckFlights[i];
    if (!f->wreck || !f->wreck->inUse || f->wreck->Think != G_Wreck_Fly || f->wreck->count != i) {
      flight = &wreckFlights[i];
      wreck->count = i;
    }
  }

  if (!flight) {
    return false;
  }

  G_WriteAircraftStats(cl);

  memset(flight, 0, sizeof(*flight));
  flight->wreck = wreck;
  flight->s = cl->ps.pmState;
  flight->s.origin = wreck->s.origin;
  flight->s.velocity = velocity;
  flight->s.flags &= ~PMF_TIME_TELEPORT;

  memcpy(flight->stats, cl->ps.stats, sizeof(flight->stats));

  // no hand on the stick: it is the pilot's whole, whatever they were wounded to; and no aid flies
  // it, though its magnetos stay as the pilot left them
  flight->stats[STAT_HEALTH] = (int16_t) PM_PILOT_HEALTH;
  flight->stats[STAT_AUTO_LEVEL] = 0;

  const float dice[] = { Randomf(), Randomf(), Randomf(), Randomf() };
  const PMoveControls held = Pm_Controls(&cl->cmd);
  flight->controls = Pm_Slump(&held, dice);

  flight->lost = G_LostSurfaces(s);
  flight->rpm = s->rpm;
  flight->flyTime = gameLevel.time;

  return true;
}

/**
 * @see g_aces.h
 */
void G_ClientLeaveBody_Aces(GameClient *cl, uint32_t mod, const Vec3 velocity) {

  GameEntity *ent = cl->entity;

  GameEntity *wreck = G_AllocEntity("aircraft_wreck");
  wreckAircraft[wreck->s.number] = (int16_t) gameAircraft[cl->ps.client].index;

  wreck->s.origin = ent->s.origin;
  wreck->s.angles = ent->s.angles;
  wreck->s.model1 = ent->s.model1;
  wreck->s.client = cl->persistent.corpseSlot;
  // its pilot slumps dead in his seat, forward over the stick, or to one side
  wreck->s.animation1 = wreck->s.animation2 = Randomf() < .5f ? ANIM_BOTH_DEATH1 : ANIM_BOTH_DEATH2;
  const int32_t state = ent->s.effects & EF_ENGINE_STATE;
  // its engine's state goes with it: heavy, or out, so that one that had stopped is not heard as it falls
  wreck->s.effects = EF_CLIENT | EF_CORPSE | (ent->s.effects & (EF_ENGINE_SMOKE | EF_ENGINE_FIRE)) |
                     (state == EF_ENGINE_HEAVY || state == EF_ENGINE_OUT ? state : 0);
  // its propeller turns on, as its engine runs on, or windmills
  const GameAircraftState *craft = &gameAircraft[cl->ps.client];
  wreck->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, craft->rpm, G_LostSurfaces(craft));

  // an airship's hull burns on, where it was alight
  if (Pm_Aircraft(craft->index)->airship) {
    wreck->s.AIRCRAFT_BURNING = ent->s.AIRCRAFT_BURNING;
  }

  wreck->bounds = ent->bounds;
  wreck->solid = SOLID_NOT;
  wreck->moveType = MOVE_TYPE_NONE;
  wreck->clipMask = CONTENTS_MASK_SOLID;
  wreck->velocity = velocity;

  // it spins on if it was spinning, or spins in if its airframe broke up; else it turns a little as
  // its nose falls, and dives in
  const bool spins = (cl->ps.pmState.flags & PMF_SPINNING) || craft->airframe <= 0.f;
  const bool right = (cl->ps.pmState.flags & PMF_SPINNING) ? (cl->ps.pmState.flags & PMF_SPIN_RIGHT) : Randomf() < .5f;
  wreck->avelocity.y = (right ? -1.f : 1.f) * (spins ? G_WRECK_SPIN : G_WRECK_TURN);

  wreck->owner = ent;
  wreck->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  const PMoveAircraft *a = Pm_Aircraft(craft->index);

  // one that crashed while it was flown crashes where it struck, as it struck, at once, with the frame
  // that first carries its wreck; then it settles, with no speed or spin left, where it struck if that
  // was the ground, and on down to it if it was a wall, or a wing's brush with a hill
  if (cl->ps.pmState.flags & PMF_CRASHED) {
    gi.LinkEntity(wreck);
    G_Wreck_SetDepth(wreck, a, wreck->s.angles);
    G_Wreck_Crash(wreck, craft->impact);
  } else if (G_Wreck_BeginFlight(cl, wreck, velocity)) {
    // its aircraft flies on without its pilot, if the movement can fly it
    wreck->Think = G_Wreck_Fly;
  } else {
    G_Wreck_BeginFall(wreck, a);
  }

  gi.LinkEntity(wreck);

  // the pilot watches their wreck, and their own entity, hidden, is carried along with it
  cl->corpse = wreck;
  cl->ps.entity = wreck->s.number;

  G_HidePilot(ent);

  // whoever plays alone is told how they did, as one who lands is
  if (gameLevel.practice) {
    G_Debrief(cl, FLIGHT_KILLED);
  }
}
