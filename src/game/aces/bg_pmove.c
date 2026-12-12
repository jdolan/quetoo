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
 * @brief The airframe of a SPAD VII: its mass, wing and engine, and how it answers its controls.
 */
static const struct {
  float mass; // kg
  float wingArea; // m^2
  float power; // W delivered to the air by the propeller, at 80% of the engine's 112 kW
  float thrustSpeed; // m/s, below which thrust no longer grows as the aircraft slows
  float liftSlope; // per radian of angle of attack
  float stallAngle; // radians
  float dragZeroLift; // the drag coefficient of the airframe, its wires and struts
  float dragInduced; // the drag coefficient per lift coefficient squared, 1 / (pi * e * AR)
  float dragStalled; // the drag coefficient per sin^2 of angle of attack, when stalled
  float sideSlope; // the side force coefficient per radian of sideslip
  float pitchRate, rollRate, yawRate; // radians per second, the controls fully deflected
  float stability; // per second, the rate at which the nose turns into the airflow
  float dihedral; // per second, the rate at which a sideslip rolls the wing into it back up
  float trimAngle; // radians, the angle of attack the airflow holds the nose at, hands off
  float controlSpeed; // m/s, at and above which the controls have their full authority
  float launchSpeed; // m/s, at which the aircraft enters the world
  float groundFriction; // m/s^2, sliding on the ground
} airframe = {
  .mass = 705.f,
  .wingArea = 17.85f,
  .power = 90000.f,
  .thrustSpeed = 25.f,
  .liftSlope = 4.5f,
  .stallAngle = .26f,
  .dragZeroLift = .048f,
  .dragInduced = .134f,
  .dragStalled = 1.2f,
  .sideSlope = 1.f,
  .pitchRate = 1.2f,
  .rollRate = 2.6f,
  .yawRate = .6f,
  .stability = 5.f,
  .dihedral = 4.f,
  .trimAngle = .07f,
  .controlSpeed = 35.f,
  .launchSpeed = 45.f,
  .groundFriction = 3.f,
};

/**
 * @brief The density of air at sea level, kg/m^3.
 */
#define PM_AIR_DENSITY 1.225f

/**
 * @return The lift coefficient at the angle of attack. Past the stall the wing loses much of its
 * lift at once, and the rest as the angle grows.
 */
static float Pm_LiftCoefficient(float alpha) {

  const float a = fabsf(alpha);
  if (a <= airframe.stallAngle) {
    return airframe.liftSlope * alpha;
  }

  const float stalled = .6f * airframe.liftSlope * airframe.stallAngle * cosf(a - airframe.stallAngle);
  return copysignf(Maxf(0.f, stalled), alpha);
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
 * @brief Moves the aircraft along its velocity, sliding along what it strikes, and slowing as it
 * slides along the ground.
 */
static void Pm_FlightClipMove(void) {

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
    pm->s.velocity = Vec3_Subtract(pm->s.velocity, Vec3_Scale(normal, Minf(0.f, Vec3_Dot(pm->s.velocity, normal)) * 1.001f));

    if (normal.z > .7f) {
      const float speed = Vec3_Length(pm->s.velocity);
      if (speed > 0.f) {
        const float slowed = Maxf(0.f, speed - airframe.groundFriction * pmoveLocals.time);
        pm->s.velocity = Vec3_Scale(pm->s.velocity, slowed / speed);
      }
    }
  }
}

/**
 * @brief Flies the aircraft. The controls turn it, at rates that grow with the air flowing over
 * them, while the airflow turns its nose into the wind. Thrust, lift, drag and gravity then
 * accelerate it.
 * @details The orientation is the movement's own, in its view angles, and is not the command's:
 * the command carries the controls. It is turned as axes, so that the aircraft may loop and roll
 * through any angle, and stored back as Euler angles.
 */
static void Pm_FlightMove(void) {

  const PMoveControls controls = pm->s.type == PM_DEAD ? (PMoveControls) { 0 } : Pm_Controls(&pm->cmd);
  const float dt = pmoveLocals.time;

  Vec3 forward, right, up;
  Vec3_Vectors(pm->s.viewAngles, &forward, &right, &up);

  // a new arrival enters the world in flight
  if (pm->s.flags & PMF_TIME_TELEPORT) {
    pm->s.velocity = Vec3_Scale(forward, airframe.launchSpeed);
    pm->s.flags &= ~PMF_TIME_MASK;
    pm->s.time = 0;
  }

  const Vec3 velocity = pm->s.velocity;
  const float speed = Vec3_Length(velocity);
  const float pressure = .5f * PM_AIR_DENSITY * speed * speed;

  float alpha = 0.f, beta = 0.f;
  if (speed > 1.f) {
    alpha = atan2f(-Vec3_Dot(velocity, up), Vec3_Dot(velocity, forward));
    beta = atan2f(Vec3_Dot(velocity, right), Vec3_Dot(velocity, forward));
  }

  const float controlPressure = .5f * PM_AIR_DENSITY * airframe.controlSpeed * airframe.controlSpeed;
  const float authority = Minf(1.f, pressure / controlPressure);

  const float pitchRate = (controls.elevator * airframe.pitchRate - (alpha - airframe.trimAngle) * airframe.stability) * authority;
  const float yawRate = (controls.rudder * airframe.yawRate + beta * airframe.stability) * authority;
  const float rollRate = (controls.aileron * airframe.rollRate - beta * airframe.dihedral) * authority;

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

  const float gravity = pm->s.params.gravity;

  Vec3 force = MakeVec3(0.f, 0.f, -gravity * airframe.mass);

  const float thrust = controls.throttle * airframe.power / Maxf(speed, airframe.thrustSpeed);
  force = Vec3_Fmaf(force, thrust, forward);

  if (speed > 1.f) {
    const Vec3 dir = Vec3_Scale(velocity, 1.f / speed);

    const float lift = Pm_LiftCoefficient(alpha);
    const Vec3 liftDir = Vec3_Normalize(Vec3_Subtract(up, Vec3_Scale(dir, Vec3_Dot(up, dir))));
    force = Vec3_Fmaf(force, pressure * airframe.wingArea * lift, liftDir);

    const Vec3 sideDir = Vec3_Normalize(Vec3_Subtract(right, Vec3_Scale(dir, Vec3_Dot(right, dir))));
    force = Vec3_Fmaf(force, -pressure * airframe.wingArea * airframe.sideSlope * beta, sideDir);

    float drag = airframe.dragZeroLift + airframe.dragInduced * lift * lift;
    if (fabsf(alpha) > airframe.stallAngle) {
      drag += airframe.dragStalled * sinf(alpha) * sinf(alpha);
    }
    force = Vec3_Fmaf(force, -pressure * airframe.wingArea * drag, dir);
  }

  pm->s.velocity = Vec3_Fmaf(velocity, dt / airframe.mass, force);

  // the pilot sits behind and above the middle of the aircraft
  pm->s.viewOffset = Vec3_Add(Vec3_Scale(forward, -.8f), Vec3_Scale(up, .9f));

  Pm_FlightClipMove();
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
