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
 * @brief The wreck strikes the ground, or anything solid: it stops, a burst of flame and smoke goes
 * up, and it lies burning.
 */
static void G_Wreck_Crash(GameEntity *ent) {

  ent->velocity = Vec3_Zero();

  // its engine stops where it struck, and burns: its propeller no longer turns, nor is it heard,
  // over the respawn menu its pilot watches it from
  ent->s.effects = (ent->s.effects & ~(EF_ENGINE_SMOKE | EF_ENGINE_STATE)) | EF_ENGINE_FIRE | EF_ENGINE_OUT;

  PMoveControls controls;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(ent->s.data, &controls, &rpm, &lost);
  ent->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, 0.f, lost);

  G_AircraftCrash(ent->s.origin, ent->s.number);

  ent->Think = G_Wreck_Burnout;
  ent->nextThink = gameLevel.time + G_WRECK_BURN_MILLIS;
}

/**
 * @brief The wreck falls, spinning, its nose dropping, as fast as gravity and its drag allow, until
 * it strikes something.
 */
static void G_Wreck_Fall(GameEntity *ent) {

  const float dt = QUETOO_TICK_SECONDS;

  // drag that grows as the square of its speed through the air holds it to its descent, and the air
  // carries it downwind
  const Vec3 wind = G_WindAt(ent->s.origin);

  Vec3 velocity = Vec3_Subtract(ent->velocity, wind);
  velocity.z -= PM_GRAVITY * dt;

  const float drag = PM_GRAVITY * Vec3_Length(velocity) / (G_WRECK_DESCENT * G_WRECK_DESCENT);
  velocity = Vec3_Add(Vec3_Scale(velocity, Maxf(0.f, 1.f - drag * dt)), wind);

  const float down = G_Wreck_AngleTo(0.f, Vec3_Euler(Vec3_Down()).x);
  const float pitch = down * G_WRECK_PITCH / 90.f;
  const float bank = copysignf(G_WRECK_BANK, ent->avelocity.y);

  ent->s.angles.x += G_Wreck_AngleTo(ent->s.angles.x, pitch) * Minf(1.f, dt);
  ent->s.angles.y = ClampEuler(ent->s.angles.y + ent->avelocity.y * dt);
  ent->s.angles.z += G_Wreck_AngleTo(ent->s.angles.z, bank) * Minf(1.f, dt);

  const Vec3 end = Vec3_Fmaf(ent->s.origin, dt, velocity);
  const CollisionTrace tr = gi.Trace(ent->s.origin, end, Box3f(1.f, 1.f, 1.f), ent, CONTENTS_MASK_SOLID);

  const float moved = Vec3_Distance(ent->s.origin, tr.end);

  ent->s.origin = tr.end;
  ent->velocity = velocity;

  if (tr.startSolid || (tr.fraction < 1.f && (tr.plane.normal.z > G_WRECK_FLOOR || moved < G_WRECK_REST))) {
    G_Wreck_Crash(ent);
  } else {

    // a wall, a cliff or a roof's edge does not stop it: it slides down along it, to the ground
    if (tr.fraction < 1.f) {
      const float into = -Vec3_Dot(ent->velocity, tr.plane.normal);
      ent->velocity = Vec3_Fmaf(ent->velocity, Maxf(0.f, into) * 1.001f, tr.plane.normal);
    }

    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }

  gi.LinkEntity(ent);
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
  uint8_t buttons;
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

  if (gameLevel.time - flight->flyTime > PM_SLUMP_LIMIT) {
    flight->wreck = NULL;
    ent->avelocity.y = Randomf() < .5f ? -G_WRECK_SPIN : G_WRECK_SPIN;
    ent->Think = G_Wreck_Fall;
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
  Pm_FlyWreck(&pm, &flight->controls, flight->buttons, dt);
  flyingWreck = NULL;

  Pm_SlumpCreep(&flight->controls, dt);

  // an engine that delivers no power, stopped or shot dead, is not run on by its wreck as it fell,
  // but turns over with the air, or winds down
  if (!flight->stats[STAT_ENGINE_POWER]) {
    const PMoveAircraft *a = Pm_Aircraft(flight->stats[STAT_AIRCRAFT]);
    flight->rpm = Pm_EngineSpool(a, flight->rpm, false, 0.f, Vec3_Length(pm.s.velocity), dt);
  }
  flight->stats[STAT_ENGINE_RPM] = (int16_t) lroundf(flight->rpm);

  flight->s = pm.s;

  ent->s.origin = pm.s.origin;
  ent->s.angles = pm.angles;
  ent->velocity = pm.s.velocity;
  ent->s.data = Pm_PackAircraftData(&flight->controls, flight->rpm, flight->lost);

  gi.LinkEntity(ent);

  // it ends where it strikes the ground or the world, or comes down in water, or lies on its wheels
  const float speed = Vec3_Length(pm.s.velocity);

  bool ends = (pm.s.flags & PMF_CRASHED) || (gi.PointContents(pm.s.origin) & CONTENTS_MASK_LIQUID);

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
    G_Wreck_Crash(ent);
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

  // no hand on the stick: it is the pilot's whole, whatever they were wounded to
  flight->stats[STAT_HEALTH] = (int16_t) PM_PILOT_HEALTH;

  const float dice[] = { Randomf(), Randomf(), Randomf(), Randomf() };
  const PMoveControls held = Pm_Controls(&cl->cmd);
  flight->controls = Pm_Slump(&held, dice);
  flight->buttons = cl->cmd.buttons;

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

  wreck->s.origin = ent->s.origin;
  wreck->s.angles = ent->s.angles;
  wreck->s.model1 = ent->s.model1;
  wreck->s.client = cl->persistent.corpseSlot;
  const int32_t state = ent->s.effects & EF_ENGINE_STATE;
  // its engine's state goes with it: heavy, or out, so that one that had stopped is not heard as it falls
  wreck->s.effects = EF_CLIENT | EF_CORPSE | (ent->s.effects & (EF_ENGINE_SMOKE | EF_ENGINE_FIRE)) |
                     (state == EF_ENGINE_HEAVY || state == EF_ENGINE_OUT ? state : 0);
  // its propeller turns on, as its engine runs on, or windmills
  const GameAircraftState *craft = &gameAircraft[cl->ps.client];
  wreck->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, craft->rpm, G_LostSurfaces(craft));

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
  wreck->Think = G_Wreck_Fall;
  wreck->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  // its aircraft flies on without its pilot, if the movement can fly it
  if (G_Wreck_BeginFlight(cl, wreck, velocity)) {
    wreck->Think = G_Wreck_Fly;
  }

  gi.LinkEntity(wreck);

  // one that crashed while it was flown has no speed, and no spin, left: it settles where it struck
  // if that was the ground, and falls on down to it if it was a wall, or a wing's brush with a hill
  if (cl->ps.pmState.flags & PMF_CRASHED) {
    wreck->velocity = wreck->avelocity = Vec3_Zero();
  }

  // the pilot watches their wreck, and their own entity, hidden, is carried along with it
  cl->corpse = wreck;
  cl->ps.entity = wreck->s.number;

  ent->solid = SOLID_NOT;
  ent->serverFlags |= SVF_NO_CLIENT;

  ent->s.event = EV_NONE;
  ent->s.effects = 0;
  ent->s.trail = TRAIL_NONE;
  ent->s.model1 = 0;
  ent->s.model2 = 0;
  ent->s.model3 = 0;
  ent->s.model4 = 0;
  ent->s.sound = 0;
}
