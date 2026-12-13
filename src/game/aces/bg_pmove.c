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

#include "bg_flight.h"
#include "bg_pmove_local.h"

/**
 * @file
 * @brief Aces flies, and has one movement. A player flies an aircraft, by a flight model that
 * blends realism with play: thrust, lift and drag act on it as on a WW1 fighter, and it stalls
 * when it is slow, but its controls are forgiving. A spectator flies freely, through everything.
 * Common's kernels are not compiled into aces at all.
 */

/**
 * @brief The default bounding boxes, which code with no parameters to hand may use.
 */
const Box3 PM_BOUNDS = {
  .mins = { { -16.f, -16.f, -24.f } },
  .maxs = { {  16.f,  16.f,  36.f } }
};

const Box3 PM_CROUCHED_BOUNDS = {
  .mins = { { -16.f, -16.f, -24.f } },
  .maxs = { {  16.f,  16.f,  24.f } }
};

const Box3 PM_DEAD_BOUNDS = {
  .mins = { { -16.f, -16.f, -24.f } },
  .maxs = { {  16.f,  16.f,  -4.f } }
};

/**
 * @see bg_pmove.h
 */
Box3 Pm_Bounds(const PMoveParams *params, bool ducked) {
  return ducked ? params->boundsDucked : params->bounds;
}

/**
 * @brief The one movement, in the slot of the default, which a level runs when it names none.
 * A level that names another finds no such movement, and is warned and runs this one.
 */
static const PMovementInfo movements[] = {
  [PM_MOVEMENT_QUETOO] = { .name = "aces", .label = "Aces", .params = NULL, .hook = false },
};

/**
 * @see bg_pmove.h
 */
const PMovementInfo *Pm_Movement(PMovement movement) {

  if ((size_t) movement >= lengthof(movements)) {
    return NULL;
  }

  return &movements[movement];
}

/**
 * @see bg_pmove.h
 */
size_t Pm_MovementCount(void) {
  return lengthof(movements);
}

/**
 * @see bg_pmove.h
 */
bool Pm_MovementByName(const char *name, PMovement *movement) {

  assert(movement);

  if (!name || !*name) {
    return false;
  }

  for (size_t i = 0; i < lengthof(movements); i++) {
    if (!Str_CaseCompare(movements[i].name, name)) {
      *movement = (PMovement) i;
      return true;
    }
  }

  return false;
}

PMove *pm;

PMoveLocals pmoveLocals;

/**
 * @brief The rate, per second, at which the nose turns to the angle of attack the elevator holds it
 * at, or into the airflow.
 */
#define PM_STABILITY 6.f

/**
 * @brief The angle of attack, in radians, at which the tailplane holds the nose, hands off.
 */
#define PM_TRIM_ANGLE .07f

/**
 * @brief The rate, per second, at which dihedral rolls a sideslipping wing back up.
 */
#define PM_DIHEDRAL 1.5f

/**
 * @brief The sideslip, in radians, at which the rudder, fully deflected, holds the nose.
 */
#define PM_SLIP_ANGLE .26f

/**
 * @brief The drag coefficient per sin^2 of the sideslip, of the fuselage pushed sideways.
 */
#define PM_SLIP_DRAG .5f

/**
 * @brief The side force coefficient, per radian of sideslip.
 */
#define PM_SIDE_SLOPE 1.f

/**
 * @brief The drag coefficient per sin^2 of the angle of attack of a stalled wing.
 */
#define PM_STALL_DRAG 1.2f

/**
 * @brief What the flaps add, fully down, to the lift and the drag coefficients.
 */
#define PM_FLAPS_LIFT .45f
#define PM_FLAPS_DRAG .03f

/**
 * @brief The deceleration, in metres per second squared, of an aircraft rolling on the ground.
 */
#define PM_GROUND_FRICTION 3.f

/**
 * @return The statistic, in thousandths, as a fraction, or `fallback` if the move has none.
 */
static float Pm_Stat(int32_t stat, float fallback) {
  return pm->stats ? pm->stats[stat] / 1000.f : fallback;
}

/**
 * @return The lift coefficient at the angle of attack. Past the stall the wing loses much of its
 * lift at once, and the rest as the angle grows.
 */
static float Pm_LiftCoefficient(const PMoveAircraft *a, float alpha, float flaps) {

  const float angle = fabsf(alpha);
  const float extra = flaps * PM_FLAPS_LIFT;

  if (angle <= a->stallAngle) {
    return PM_LIFT_SLOPE * alpha + extra;
  }

  const float stalled = .6f * a->liftMax * cosf(angle - a->stallAngle);
  return copysignf(Maxf(0.f, stalled), alpha) + .5f * extra;
}

/**
 * @return The vector `v` rotated by `radians` about the unit `axis`.
 */
static Vec3 Pm_Rotate(const Vec3 v, const Vec3 axis, float radians) {

  float s, c;
  SinCosf(radians, &s, &c);

  return Vec3_Add(Vec3_Add(Vec3_Scale(v, c), Vec3_Scale(Vec3_Cross(axis, v), s)),
                  Vec3_Scale(axis, Vec3_Dot(axis, v) * (1.f - c)));
}

/**
 * @return The Euler angles of the orthonormal axes, which may roll and pitch through any angle.
 */
static Vec3 Pm_Angles(const Vec3 forward, const Vec3 right, const Vec3 up) {

  const float horizontal = sqrtf(forward.x * forward.x + forward.y * forward.y);
  const float pitch = -Degrees(atan2f(forward.z, horizontal));

  // only with the nose exactly up or down do yaw and roll turn about the same axis, and roll is
  // taken as none; any wider, and the nose passing through the vertical is folded back each move
  if (horizontal < 1e-5f) {
    return MakeVec3(pitch, Degrees(atan2f(right.x, -right.y)), 0.f);
  }

  return MakeVec3(pitch, Degrees(atan2f(forward.y, forward.x)), Degrees(atan2f(-right.z, up.z)));
}

/**
 * @return True if striking a surface of the normal at the speed, with the aircraft as it is, wrecks
 * it: anything but a landing, wings level and nose up, on gear that takes the descent.
 */
static bool Pm_Crashes(const PMoveAircraft *a, const Vec3 normal, float impact) {

  if (impact > a->crashSpeed) {
    return true;
  }

  // the attitude is read from the axes, because the view angles arrive from the network in
  // [0, 360), where a level wing may read 359 degrees
  if (normal.z > .7f) {
    Vec3 forward, right, up;
    Vec3_Vectors(pm->s.viewAngles, &forward, &right, &up);

    const float roll = Degrees(atan2f(-right.z, up.z));
    return fabsf(roll) > 30.f || forward.z < -sinf(Radians(15.f));
  }

  return false;
}

/**
 * @brief Moves the aircraft along its velocity, sliding along what it strikes, slowing as it rolls
 * on the ground, and wrecked if it strikes it badly.
 */
static void Pm_FlightClipMove(const PMoveAircraft *a) {

  float time = pmoveLocals.time;

  for (int32_t i = 0; i < 4 && time > 0.f; i++) {

    const Vec3 end = Vec3_Fmaf(pm->s.origin, time, pm->s.velocity);
    const CollisionTrace trace = pm->Trace(pm->s.origin, end, pm->bounds);

    if (trace.allSolid) {
      pm->s.velocity = Vec3_Zero();
      return;
    }

    pm->s.origin = trace.end;

    if (trace.fraction == 1.f) {
      return;
    }

    if (trace.ent && pm->numTouched < PM_MAX_TOUCHS) {
      pm->touched[pm->numTouched++] = trace;
    }

    time -= time * trace.fraction;

    const Vec3 normal = trace.plane.normal;
    const float impact = -Vec3_Dot(pm->s.velocity, normal);

    if (!(pm->s.flags & PMF_CRASHED) && Pm_Crashes(a, normal, impact)) {
      pm->s.flags |= PMF_CRASHED;
    }

    if (pm->s.flags & PMF_CRASHED) {
      pm->s.velocity = Vec3_Zero();
      return;
    }

    pm->s.velocity = Vec3_Fmaf(pm->s.velocity, Maxf(0.f, impact) * 1.001f, normal);

    if (normal.z > .7f) {
      const float speed = Vec3_Length(pm->s.velocity);
      if (speed > 0.f) {
        const float slowed = Maxf(0.f, speed - PM_GROUND_FRICTION * pmoveLocals.time);
        pm->s.velocity = Vec3_Scale(pm->s.velocity, slowed / speed);
      }
    }
  }
}

/**
 * @brief Flies the aircraft by its spec sheet: thrust, lift, drag and gravity accelerate it, and
 * its controls turn it, at rates that grow with the air flowing over them.
 * @details The elevator holds the nose at an angle of attack: up to the stall, or to the angle at
 * which the wing pulls the aircraft's g limit, whichever comes first, so that it may be stalled at
 * low speed but not broken at high speed. The rudder holds the nose at a sideslip, up to
 * PM_SLIP_ANGLE, which turns the flight path, rolls the aircraft by its dihedral, and slows it.
 * A stalled wing loses most of its lift, and its controls
 * most of their effect, so that the nose drops. Below about seven tenths of its stalling speed, its
 * controls do nothing at all, and they have their full effect from its stalling speed. A control surface shot away, by its statistic, does nothing either.
 *
 * The orientation is the movement's own, in its view angles, and is not the command's: the command
 * carries the controls. It is turned as axes, so that the aircraft may loop and roll through any
 * angle, and stored back as Euler angles.
 */
static void Pm_FlightMove(void) {

  const PMoveAircraft *a = Pm_Aircraft(pm->stats ? pm->stats[STAT_AIRCRAFT] : 0);
  const float dt = pmoveLocals.time;

  Vec3 forward, right, up;
  Vec3_Vectors(pm->s.viewAngles, &forward, &right, &up);

  // a new arrival enters the world in flight
  if (pm->s.flags & PMF_TIME_TELEPORT) {
    pm->s.velocity = Vec3_Scale(forward, .85f * a->maxSpeed);
    pm->s.flags &= ~(PMF_TIME_MASK | PMF_CRASHED);
    pm->s.time = 0;
  }

  pm->s.viewOffset = Vec3_Add(Vec3_Add(Vec3_Scale(forward, a->eye.x), Vec3_Scale(right, -a->eye.y)), Vec3_Scale(up, a->eye.z));

  // a wreck falls, and stops where it lands
  if (pm->s.flags & PMF_CRASHED) {
    pm->s.velocity = MakeVec3(0.f, 0.f, pm->s.velocity.z - pm->s.params.gravity * dt);
    Pm_FlightClipMove(a);
    return;
  }

  const PMoveControls controls = pm->s.type == PM_DEAD ? (PMoveControls) { 0 } : Pm_Controls(&pm->cmd);

  const float altitude = pm->s.origin.z;
  const float density = PM_AIR_DENSITY * Pm_AirDensity(altitude);

  const Vec3 velocity = pm->s.velocity;
  const float speed = Vec3_Length(velocity);
  const float pressure = .5f * density * speed * speed;

  // the air acts on the controls, as on the wing, by its pressure; the stall comes at that of the
  // stalling speed at sea level, at any altitude
  const float stallPressure = .5f * PM_AIR_DENSITY * a->stallSpeed * a->stallSpeed;
  const float airflow = Minf(1.f, pressure / stallPressure);
  const float authority = Clampf((pressure - .5f * stallPressure) / (.5f * stallPressure), 0.f, 1.f);

  Vec3 dir = forward;
  float alpha = 0.f, beta = 0.f;
  if (speed > 1.f) {
    dir = Vec3_Scale(velocity, 1.f / speed);
    alpha = atan2f(-Vec3_Dot(velocity, up), Vec3_Dot(velocity, forward));
    beta = atan2f(Vec3_Dot(velocity, right), Vec3_Dot(velocity, forward));
  }

  const bool stalled = fabsf(alpha) > a->stallAngle;
  const float flaps = a->flaps ? controls.flaps : 0.f;
  const float radiator = a->engine == PM_ENGINE_INLINE ? controls.radiator : 0.f;

  const float weight = a->mass * pm->s.params.gravity;
  Vec3 force = MakeVec3(0.f, 0.f, -weight);

  const float output = Pm_EngineOutput(&controls, altitude, Pm_Stat(STAT_ENGINE_POWER, 1.f));
  const float thrust = Pm_Thrust(a, output, speed);
  force = Vec3_Fmaf(force, thrust, forward);

  Vec3 liftDir = up;
  if (speed > 1.f) {
    const float lift = Pm_LiftCoefficient(a, alpha, flaps);

    liftDir = Vec3_Normalize(Vec3_Subtract(up, Vec3_Scale(dir, Vec3_Dot(up, dir))));
    force = Vec3_Fmaf(force, pressure * a->wingArea * lift, liftDir);

    const Vec3 sideDir = Vec3_Normalize(Vec3_Subtract(right, Vec3_Scale(dir, Vec3_Dot(right, dir))));
    force = Vec3_Fmaf(force, -pressure * a->wingArea * PM_SIDE_SLOPE * beta, sideDir);

    float drag = a->dragZero + a->dragInduced * lift * lift + flaps * PM_FLAPS_DRAG + radiator * PM_RADIATOR_DRAG;
    drag += PM_SLIP_DRAG * sinf(beta) * sinf(beta);
    if (stalled) {
      drag += PM_STALL_DRAG * sinf(alpha) * sinf(alpha);
    }
    force = Vec3_Fmaf(force, -pressure * a->wingArea * drag, dir);
  }

  // the rates at which the flight path turns, nose up and to the right, which the nose follows
  const float pathRate = speed > 1.f ? Vec3_Dot(force, liftDir) / (a->mass * speed) : 0.f;
  const float slipRate = speed > 1.f ? Vec3_Dot(force, Vec3_Normalize(Vec3_Subtract(right, Vec3_Scale(dir, Vec3_Dot(right, dir))))) / (a->mass * speed) : 0.f;

  // the angles of attack at which the wing stalls, or pulls the g limit, nose up and nose down
  const float liftLimit = a->gLimit * weight / (Maxf(pressure, 1.f) * a->wingArea * PM_LIFT_SLOPE);
  const float alphaUp = Minf(1.1f * a->stallAngle, liftLimit);
  const float alphaDown = -Minf(.6f * a->stallAngle, .5f * liftLimit);

  const float stall = stalled ? .4f : 1.f;

  const float elevator = controls.elevator * authority * stall * Pm_Stat(STAT_ELEVATOR, 1.f);
  const float aileron = controls.aileron * authority * stall * Pm_Stat(STAT_AILERONS, 1.f);
  const float rudder = controls.rudder * authority * Pm_Stat(STAT_RUDDER, 1.f);

  const float alphaCommand = PM_TRIM_ANGLE + elevator * (elevator > 0.f ? alphaUp - PM_TRIM_ANGLE : PM_TRIM_ANGLE - alphaDown);

  const float pitchMax = Radians(a->pitchRate);
  const float pitchRate = airflow * (pathRate + Clampf((alphaCommand - alpha) * PM_STABILITY, -pitchMax, pitchMax));
  const float betaCommand = -rudder * PM_SLIP_ANGLE;

  const float yawMax = Radians(a->yawRate);
  const float yawRate = airflow * (slipRate + Clampf((beta - betaCommand) * PM_STABILITY, -yawMax, yawMax));
  const float rollRate = aileron * Radians(a->rollRate) - airflow * beta * PM_DIHEDRAL;

  // pitching up turns about right, yawing right about down, and rolling right about forward
  const Vec3 rotation = Vec3_Add(Vec3_Add(Vec3_Scale(right, pitchRate), Vec3_Scale(up, -yawRate)), Vec3_Scale(forward, rollRate));

  float rate;
  const Vec3 axis = Vec3_NormalizeLength(rotation, &rate);
  if (rate > 0.f) {
    forward = Pm_Rotate(forward, axis, rate * dt);
    right = Pm_Rotate(right, axis, rate * dt);
  }

  forward = Vec3_Normalize(forward);
  right = Vec3_Normalize(Vec3_Subtract(right, Vec3_Scale(forward, Vec3_Dot(right, forward))));
  up = Vec3_Cross(right, forward);

  pm->s.viewAngles = Pm_Angles(forward, right, up);
  pm->angles = pm->s.viewAngles;

  pm->s.velocity = Vec3_Fmaf(velocity, dt / a->mass, force);

  Pm_FlightClipMove(a);
}

/**
 * @brief Flies toward the command's intent, at no more than the spectator speed. Friction acts on
 * no less than the stop speed, so that letting go brings the flight to rest.
 */
static void Pm_FlyMove(void) {

  // at rest below a hundredth of the stop speed, as Quetoo's movement is below 1 of its 100; a
  // fixed 1 would discard the little speed a short command adds at a metre per unit
  const float speed = Vec3_Length(pm->s.velocity);
  if (speed < pm->s.params.speedStop * .01f) {
    pm->s.velocity = Vec3_Zero();
  } else {
    const float control = Maxf(pm->s.params.speedStop, speed);
    const float drop = Maxf(0.f, pm->s.params.frictionSpectator) * control * pmoveLocals.time;
    pm->s.velocity = Vec3_Scale(pm->s.velocity, Maxf(0.f, speed - drop) / speed);
  }

  Vec3 dir = Vec3_Zero();
  dir = Vec3_Fmaf(dir, pm->cmd.forward, pmoveLocals.forward);
  dir = Vec3_Fmaf(dir, pm->cmd.right, pmoveLocals.right);
  dir.z += pm->cmd.up;

  float intent;
  dir = Vec3_NormalizeLength(dir, &intent);
  intent = Clampf(intent, 0.f, Maxf(0.f, pm->s.params.speedSpectator));

  const float add = intent - Vec3_Dot(pm->s.velocity, dir);
  if (add > 0.f) {
    const float accel = Minf(add, Maxf(0.f, pm->s.params.accelSpectator) * pmoveLocals.time * intent);
    pm->s.velocity = Vec3_Fmaf(pm->s.velocity, accel, dir);
  }

  pm->s.origin = Vec3_Fmaf(pm->s.origin, pmoveLocals.time, pm->s.velocity);
}

/**
 * @return True if the move flies an aircraft, rather than a spectator.
 */
static bool Pm_IsFlight(void) {
  return pm->s.type == PM_NORMAL || pm->s.type == PM_DEAD;
}

/**
 * @brief Initializes the move: bounds, angles, timing and directional vectors.
 */
static void Pm_Init(void) {

  pm->bounds = pm->s.type == PM_DEAD ? pm->s.params.boundsDead : Pm_Bounds(&pm->s.params, false);

  pm->numTouched = 0;
  pm->waterLevel = WATER_NONE;
  pm->waterType = 0;
  pm->step = 0.f;

  pm->s.flags &= ~(PMF_ON_GROUND | PMF_ON_LADDER | PMF_JUMPED | PMF_UNDER_WATER);

  if (Pm_IsFlight()) {
    pm->angles = pm->s.viewAngles;
  } else {
    pm->s.viewAngles = pm->cmd.angles;
    pm->angles = Vec3_Add(pm->cmd.angles, pm->s.deltaAngles);

    // clamp pitch to prevent the player from looking up or down more than 90º
    if (pm->angles.x > 90.f && pm->angles.x < 270.f) {
      pm->angles.x = 90.f;
    } else if (pm->angles.x <= 360.f && pm->angles.x >= 270.f) {
      pm->angles.x -= 360.f;
    }
  }

  memset(&pmoveLocals, 0, sizeof(pmoveLocals));

  pmoveLocals.previousOrigin = pm->s.origin;
  pmoveLocals.previousVelocity = pm->s.velocity;
  pmoveLocals.time = pm->cmd.msec * .001f;

  Vec3_Vectors(pm->angles, &pmoveLocals.forward, &pmoveLocals.right, &pmoveLocals.up);
}

/**
 * @brief Called by the game and the client game to update the player's
 * authoritative or predicted movement state, respectively.
 */
void Pm_Move(PMove *move) {
  pm = move;

  Pm_Init();

  if (pm->s.type == PM_FREEZE) { // no movement
    return;
  }

  if (Pm_IsFlight()) {
    Pm_FlightMove();
  } else {
    Pm_FlyMove();
  }
}
