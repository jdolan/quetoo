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

/**
 * @brief The least throttle, from 0 to 1, with which a stopped engine catches, and the least
 * efficiency of its mixture, from 0 to 1. A pilot starting an engine opens the throttle a crack, a
 * tenth or so, and sets the mixture near what the air asks for: a closed throttle passes no charge,
 * and a mixture off the ideal by a third of its travel is too lean or too rich to light, though an
 * engine already firing runs on it a little further. The automatic mixture is always the ideal.
 */
#define PM_START_THROTTLE .1f
#define PM_START_MIXTURE .6f

/**
 * @brief Detonation, the knock of an over-compressed engine whose altitude throttle is opened below
 * the height that asks for it. Its cylinders stand a lever .08 leaner than the altitude's ideal, a
 * quarter of the valve's travel, and knock fully by .2, two thirds; they knock only under load, from
 * 0.3 of the throttle, to the full by .7. At its worst it costs half the power.
 */
#define PM_DETONATION_MARGIN .08f
#define PM_DETONATION_RANGE .12f
#define PM_DETONATION_THROTTLE .3f
#define PM_DETONATION_POWER_LOSS .5f

/**
 * @see bg_flight.h
 */
float Pm_Pitch(const Vec3 forward) {
  return Degrees(asinf(Clampf(forward.z, -1.f, 1.f)));
}

/**
 * @see bg_flight.h
 */
float Pm_Roll(const Vec3 right, const Vec3 up) {
  return Degrees(atan2f(-right.z, up.z));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_LiftDirection(const Vec3 up, const Vec3 dir, float *fade) {

  float length;
  const Vec3 lift = Vec3_NormalizeLength(Vec3_Subtract(up, Vec3_Scale(dir, Vec3_Dot(up, dir))), &length);

  *fade = Clampf01(length / PM_LIFT_FADE);

  return length > FLT_EPSILON ? lift : up;
}

/**
 * @see bg_flight.h
 */
void Pm_ProjectileMove(Vec3 *origin, Vec3 *velocity, float drag, float seconds) {
  Pm_ProjectileMoveInAir(origin, velocity, drag, seconds, Vec3_Zero());
}

/**
 * @see bg_flight.h
 */
bool Pm_FlakTick(const Vec3 origin, Vec3 *velocity, uint32_t millis, float fuse, Vec3 *end) {

  Vec3 next = origin;
  Pm_ProjectileMove(&next, velocity, PM_FLAK_DRAG, QUETOO_TICK_SECONDS);

  const float age = millis / 1000.f;
  if (age >= fuse) {
    *end = Vec3_Mix(origin, next, Clampf01(1.f - (age - fuse) / QUETOO_TICK_SECONDS));
    return true;
  }

  *end = next;
  return false;
}

/**
 * @see bg_flight.h
 */
void Pm_ProjectileMoveInAir(Vec3 *origin, Vec3 *velocity, float drag, float seconds, const Vec3 wind) {

  const int32_t steps = (int32_t) ceilf(seconds / .005f);

  for (int32_t i = 0; i < steps; i++) {
    const float dt = seconds / steps;

    // the air slows what moves through it, so the velocity is the air's plus what is left of its own
    const Vec3 relative = Vec3_Subtract(*velocity, wind);
    *velocity = Vec3_Add(Vec3_Scale(relative, 1.f / (1.f + drag * Vec3_Length(relative) * dt)), wind);
    velocity->z -= PM_GRAVITY * dt;

    *origin = Vec3_Fmaf(*origin, dt, *velocity);
  }
}

/**
 * @brief The time, in seconds, between the points of a bomb's fall that `Pm_BombFall` traces between: a
 * bomb's path between them, a curve, is never more than a few centimetres from the line traced.
 */
#define PM_BOMB_FALL_STEP .2f

/**
 * @see bg_flight.h
 */
bool Pm_BombFall(Vec3 origin, Vec3 velocity, PMoveBombTracer trace, void *data, Vec3 *impact) {

  for (float time = 0.f; time < PM_BOMB_LIFE / 1000.f; time += PM_BOMB_FALL_STEP) {

    const Vec3 start = origin;
    Pm_ProjectileMoveInAir(&origin, &velocity, PM_BOMB_DRAG, PM_BOMB_FALL_STEP, Vec3_Zero());

    const CollisionTrace tr = trace(start, origin, data);
    if (tr.startSolid || tr.fraction < 1.f) {
      *impact = tr.end;
      return true;
    }
  }

  *impact = origin;
  return false;
}

/**
 * @brief How much more thrust a counter-rotary's slower, larger propeller keeps than another's
 * between standing and the maximum speed: a tenth more at the climbing speed, where the climb is
 * fit. Standing, it is held to another's, which a take-off's bite already multiplies, so that it
 * can not hang on its propeller; and at the maximum speed it is the same, and joins it smoothly.
 */
#define PM_COUNTER_ROTARY_GRIP 1.75f

/**
 * @see bg_flight.h
 */
float Pm_Thrust(const PMoveAircraft *aircraft, float output, float speed) {

  const float power = PM_PROPELLER_EFFICIENCY * aircraft->power * 1000.f * output;

  if (speed < aircraft->maxSpeed) {

    // a propeller on the ground, its pitch fine for the take-off, bites the still air harder than
    // a fixed pitch for the top speed would, until the climbing speed, where the fit to the
    // aircraft's climb is made
    const float standing = Clampf01(1.f - speed / aircraft->climbSpeed);
    const float bite = 1.f + PM_STATIC_THRUST * standing * standing;

    // its thrust is its thrust at the maximum speed, times 1 + s, where s is how far short of it it
    // flies; a counter-rotary's propeller adds to that between the two ends, as far as the climb
    const float slip = 1.f - speed / aircraft->maxSpeed;
    float slipping = 1.f + slip;
    if (aircraft->engine == PM_ENGINE_COUNTER_ROTARY) {
      slipping += PM_COUNTER_ROTARY_GRIP * slip * slip * (1.f - slip);
    }

    // and one whose pitch suits the climb better than another's adds its share more there, less on
    // either side of it, and nothing at the maximum speed, where its pitch is set, nor at the
    // stalling speed and below it, where its blades meet the slow air too steeply to bite it harder
    const float vs = aircraft->stallSpeed, vy = aircraft->climbSpeed, vm = aircraft->maxSpeed;
    if (aircraft->propellerClimb > 0.f && speed > vs && vy > vs && vy < vm) {
      const float share = (speed - vs) * (vm - speed) / ((vy - vs) * (vm - vy));
      slipping += aircraft->propellerClimb * (2.f - vy / vm) * share;
    }

    return bite * power * slipping / aircraft->maxSpeed;
  }

  return power / speed;
}

/**
 * @return The net turn of the aircraft's propellers, from -1 to 1: each carries its engine's share of
 * the power.
 */
static float Pm_PropellerSpin(const PMoveAircraft *a) {

  float spin = 0.f;
  for (int32_t i = 0; i < a->numPropellers; i++) {
    spin += a->propellers[i].spin;
  }

  return a->numPropellers ? spin / a->numPropellers : 0.f;
}

/**
 * @see bg_flight.h
 */
float Pm_PropellerTorque(const PMoveAircraft *a, float output) {

  // its propeller turns at its engine's speed, or slower through a reduction gear, with the more torque
  const float reduction = a->powerplant ? a->powerplant->reduction : 1.f;
  const float omega = reduction * a->rpm * 2.f * (float) M_PI / 60.f;
  const float torque = output * a->power * 1000.f / omega;

  return Pm_PropellerSpin(a) * torque / (a->mass * PM_GRAVITY) / PM_TORQUE_UNIT;
}

/**
 * @brief The speed, in metres per second, at which a propeller drives the air through its disc
 * standing still: a Camel's static thrust over its disc, by momentum theory.
 */
#define PM_SLIPSTREAM_STATIC 14.f

/**
 * @see bg_flight.h
 */
float Pm_SlipstreamSwirl(const PMoveAircraft *a, int32_t propeller, float rpm, float speed, float altitude) {

  if (propeller < 0 || propeller >= a->numPropellers || rpm <= 0.f) {
    return 0.f;
  }

  const PMovePropeller *p = &a->propellers[propeller];

  // its torque, which a fixed-pitch propeller draws as the square of its speed, its share of the rated
  const float reduction = a->powerplant ? a->powerplant->reduction : 1.f;
  const float omega = reduction * a->rpm * 2.f * (float) M_PI / 60.f;
  const float load = Clampf01(rpm / a->rpm);
  const float torque = a->power * 1000.f / a->numPropellers / omega * load * load;

  // the air through its disc, faster than the aircraft by what the propeller adds, takes the torque
  // as the slipstream's spin, an angular momentum of half its radius squared
  const float disc = .5f * speed + sqrtf(.25f * speed * speed + PM_SLIPSTREAM_STATIC * PM_SLIPSTREAM_STATIC);
  const float density = PM_AIR_DENSITY * Pm_AirDensity(altitude);
  const float r2 = p->radius * p->radius;

  return p->spin * 2.f * torque / (density * (float) M_PI * r2 * r2 * disc);
}

/**
 * @see bg_flight.h
 */
float Pm_SlipstreamSpeed(const PMoveAircraft *a, float rpm, float speed) {

  if (rpm <= 0.f || a->rpm <= 0.f) {
    return 0.f;
  }

  // the thrust at the rpm goes as its square, and the speed it drives the air at as its root
  const float thrust = Clampf01(rpm / a->rpm) * PM_SLIPSTREAM_STATIC;
  const float disc = .5f * speed + sqrtf(.25f * speed * speed + thrust * thrust);

  return 2.f * (disc - speed);
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_PropellerHub(const PMoveAircraft *a, int32_t propeller, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up) {

  const PMovePropeller *p = &a->propellers[propeller];

  Vec3 hub = Vec3_Fmaf(origin, p->hub.x, forward);
  hub = Vec3_Fmaf(hub, -p->hub.y, right);

  return Vec3_Fmaf(hub, p->hub.z, up);
}

/**
 * @brief The engine power times its speed, per kilogram of the aircraft, of a Camel's.
 */
#define PM_GYRO_UNIT 150.f

/**
 * @see bg_flight.h
 */
float Pm_EngineGyro(const PMoveAircraft *a, float rpm) {

  if (a->engine != PM_ENGINE_ROTARY) {
    return 0.f;
  }

  return Pm_PropellerSpin(a) * a->power * rpm / a->mass / PM_GYRO_UNIT;
}

/**
 * @brief Adds the point to the aircraft's extremities, unless it is one already.
 */
static void Pm_AddExtremity(PMoveAircraft *a, Vec3 point) {

  // nothing behind its wheels hangs below the line from them to its tail skid, the lowest point
  // aft, though the corners of its parts' boxes do
  if (point.x < a->wheels.x && a->wheels.x > a->skid.x) {
    const float slope = (a->skid.z - a->wheels.z) / (a->skid.x - a->wheels.x);
    point.z = Maxf(point.z, a->wheels.z + (point.x - a->wheels.x) * slope);
  }

  for (int32_t i = 0; i < a->numExtremities; i++) {
    if (Vec3_Distance(a->extremities[i], point) < .01f) {
      return;
    }
  }

  if (a->numExtremities < MAX_AIRCRAFT_EXTREMITIES) {
    a->extremities[a->numExtremities++] = point;
  }
}

/**
 * @brief Solves the aircraft's reach from its parts: the farthest any corner of their boxes, or any
 * of its propellers' blades, is from its middle; and its extremities: its hubs, and the corners at
 * its wingtips, its nose and its tail, none below the line from its wheels to its tail skid.
 */
static void Pm_InitAircraftReach(PMoveAircraft *a) {

  float span = 0.f, nose = 0.f, tail = 0.f;

  a->radius = 0.f;
  a->numExtremities = 0;

  for (int32_t i = 0; i < a->numPropellers; i++) {
    a->radius = Maxf(a->radius, Vec3_Length(a->propellers[i].hub) + a->propellers[i].radius);
    Pm_AddExtremity(a, a->propellers[i].hub);
  }

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    Vec3 corners[8];
    Box3_ToPoints(a->hitBoxes[i], corners);

    for (size_t j = 0; j < lengthof(corners); j++) {
      a->radius = Maxf(a->radius, Vec3_Length(corners[j]));
      span = Maxf(span, fabsf(corners[j].y));
      nose = Maxf(nose, corners[j].x);
      tail = Minf(tail, corners[j].x);
    }
  }

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    Vec3 corners[8];
    Box3_ToPoints(a->hitBoxes[i], corners);

    for (size_t j = 0; j < lengthof(corners); j++) {
      const Vec3 c = corners[j];
      if (fabsf(c.y) > span - .01f || c.x > nose - .01f || c.x < tail + .01f) {
        Pm_AddExtremity(a, c);
      }
    }
  }
}

/**
 * @brief Solves the aircraft's drag at its propeller's thrust: so that at full power at sea level,
 * thrust meets drag at its maximum speed, and the power to spare at its best climbing speed lifts it
 * at its best climb.
 */
static void Pm_InitDrag(PMoveAircraft *a) {

  const float weight = a->mass * PM_GRAVITY;
  const float area = a->wingArea;

  // drag times speed, the power it takes, is dragZero * q S V + dragInduced * W^2 V / (q S)
  const float qm = .5f * PM_AIR_DENSITY * a->maxSpeed * a->maxSpeed;
  const float qy = .5f * PM_AIR_DENSITY * a->climbSpeed * a->climbSpeed;

  // in the climb, the wing lifts only the part of the weight across the flight path
  const float climbLift = weight * sqrtf(1.f - Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f) * Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f));

  const float a11 = qm * area * a->maxSpeed, a12 = weight * weight * a->maxSpeed / (qm * area);
  const float a21 = qy * area * a->climbSpeed, a22 = climbLift * climbLift * a->climbSpeed / (qy * area);

  const float b1 = Pm_Thrust(a, 1.f, a->maxSpeed) * a->maxSpeed;
  const float b2 = Pm_Thrust(a, 1.f, a->climbSpeed) * a->climbSpeed - weight * a->climbRate;

  const float det = a11 * a22 - a12 * a21;

  a->dragZero = (b1 * a22 - a12 * b2) / det;
  a->dragInduced = (a11 * b2 - a21 * b1) / det;

  // it flies at full power with its radiator open, which adds its own drag
  if (a->engine == PM_ENGINE_INLINE) {
    a->dragZero -= PM_RADIATOR_DRAG;
  }
}

/**
 * @return The fraction of its rated power that an ordinary engine delivers at the altitude, at full
 * throttle and the ideal mixture, as the density law has it; or, for one with a full-throttle height,
 * above that height.
 */
static float Pm_DensityPower(const PMoveAircraft *a, float altitude) {

  if (a->fullThrottleHeight > 0.f) {
    altitude -= Minf(altitude, a->fullThrottleHeight);
  }

  return Maxf(0.f, 1.13f * Pm_AirDensity(altitude) - .13f);
}

/**
 * @return The drag, in newtons, of the aircraft flying steadily at the altitude and the airspeed,
 * climbing at the rate, its radiator open: its wing carries the part of its weight across its flight
 * path.
 */
static float Pm_ClimbDrag(const PMoveAircraft *a, float altitude, float airspeed, float climb) {

  const float weight = a->mass * PM_GRAVITY;
  const float pressure = .5f * PM_AIR_DENSITY * Pm_AirDensity(altitude) * airspeed * airspeed;

  const float sine = Clampf(climb / Maxf(airspeed, 1.f), -1.f, 1.f);
  const float lift = weight * sqrtf(1.f - sine * sine) / Maxf(pressure * a->wingArea, 1.f);

  float drag = a->dragZero + a->dragInduced * lift * lift;
  if (a->engine == PM_ENGINE_INLINE) {
    drag += PM_RADIATOR_DRAG;
  }

  return pressure * a->wingArea * drag;
}

/**
 * @brief Pm_ClimbSpeed's least climbing speed, as a share of the stalling speed, which an aircraft
 * whose best climbing speed is nearer its stall climbs at instead, with room to turn.
 */
#define PM_CLIMB_STALL 1.3f

/**
 * @brief The highest altitude, in metres, that Pm_Ceiling looks for an aircraft's ceiling below.
 */
#define PM_CEILING_MAX 10000.f

/**
 * @see bg_flight.h
 */
float Pm_ClimbRate(const PMoveAircraft *a, float altitude, float airspeed, float throttle, float condition) {

  const float weight = a->mass * PM_GRAVITY;

  const PMoveControls controls = { .throttle = throttle, .mixture = Pm_IdealMixture(a, altitude), .radiator = 1.f };
  const float thrust = Pm_Thrust(a, Pm_EngineOutput(a, &controls, altitude, condition), airspeed);

  // its wing carries the part of its weight across its flight path, and its drag is the drag at that
  // lift, with its radiator open, as Pm_InitAircraft fits it: so its climb and its lift are each the
  // other's, and a second pass finds both
  float climb = 0.f;
  for (int32_t i = 0; i < 2; i++) {
    climb = (thrust - Pm_ClimbDrag(a, altitude, airspeed, climb)) * airspeed / weight;
  }

  return climb;
}

/**
 * @see bg_flight.h
 */
float Pm_ClimbSpeed(const PMoveAircraft *a, float altitude) {

  // the wing flies by the air's pressure on it, so that in the thinner air the same pressure, and the
  // same stall, comes at a higher speed through it
  return Maxf(a->climbSpeed, PM_CLIMB_STALL * a->stallSpeed) / sqrtf(Pm_AirDensity(altitude));
}

/**
 * @see bg_flight.h
 */
float Pm_Ceiling(const PMoveAircraft *a, float throttle, float climb) {

  float low = 0.f, high = PM_CEILING_MAX;

  if (Pm_ClimbRate(a, low, Pm_ClimbSpeed(a, low), throttle, 1.f) <= climb) {
    return low;
  }

  // its climb falls away with the height, as its engine and its wing breathe thinner air
  for (int32_t i = 0; i < 20; i++) {
    const float altitude = .5f * (low + high);
    if (Pm_ClimbRate(a, altitude, Pm_ClimbSpeed(a, altitude), throttle, 1.f) > climb) {
      low = altitude;
    } else {
      high = altitude;
    }
  }

  return low;
}

/**
 * @see bg_flight.h
 */
void Pm_InitAircraft(PMoveAircraft *a) {

  // an airship has no wing, no stall, no gear and no climb to fit: the gas holds it up
  if (a->airship) {
    a->powerLapse = 1.f;
    Pm_InitAircraftReach(a);
    return;
  }

  const float weight = a->mass * PM_GRAVITY;
  const float area = a->wingArea;

  a->liftMax = 2.f * weight / (PM_AIR_DENSITY * area * a->stallSpeed * a->stallSpeed);
  a->stallAngle = a->liftMax / PM_LIFT_SLOPE;
  const float top = PM_TRIM_TOP * a->maxSpeed;
  a->trimAngle = Maxf(PM_TRIM_ANGLE, a->stallAngle * (a->stallSpeed * a->stallSpeed) / (top * top));
  a->takeoffAngle = Maxf(a->trimAngle, a->stallAngle / (PM_TRIM_SPEED * PM_TRIM_SPEED));
  a->groundPitch = Degrees(atan2f(a->skid.z - a->wheels.z, a->wheels.x - a->skid.x));

  // a fixed pitch propeller's thrust grows as it slips, and its power to spare climbs the aircraft
  // at its climb; what of its power the climb does not take is its drag at its climbing speed
  a->propellerClimb = 0.f;
  Pm_InitDrag(a);

  // a climb that leaves its wing less induced drag than any wing has is its propeller's: the induced
  // drag grows in proportion to the thrust the propeller adds in the climb, so the share that leaves
  // it the least is found from two
  if (a->dragInduced < PM_DRAG_INDUCED_MIN) {
    const float induced = a->dragInduced;

    a->propellerClimb = 1.f;
    Pm_InitDrag(a);

    a->propellerClimb = (PM_DRAG_INDUCED_MIN - induced) / (a->dragInduced - induced);
    Pm_InitDrag(a);
  }

  // its engine loses power to the thinning air as the density law has it, unless its ceiling says
  // otherwise: there it climbs PM_SERVICE_CLIMB, with the power that thrust and its drag ask for,
  // in proportion to which its propeller thrusts, and which it delivers at full throttle
  a->powerLapse = 1.f;

  if (a->ceiling > 0.f) {
    const float speed = Pm_ClimbSpeed(a, a->ceiling);
    const float drag = Pm_ClimbDrag(a, a->ceiling, speed, PM_SERVICE_CLIMB);

    const float output = (weight * PM_SERVICE_CLIMB / speed + drag) / Pm_Thrust(a, 1.f, speed);
    const float loss = 1.f - Pm_DensityPower(a, a->ceiling);

    if (loss > 0.f) {
      a->powerLapse = Maxf(0.f, (1.f - output) / loss);
    }
  }

  Pm_InitAircraftReach(a);
}

/**
 * @see bg_flight.h
 */
Box3 Pm_AirshipGas(const PMoveAircraft *a) {

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_GAS) {
      return a->hitBoxes[i];
    }
  }

  return a->bounds;
}

/**
 * @see bg_flight.h
 */
bool Pm_MayClimbOut(const PMoveState *state) {
  return (state->flags & PMF_ON_GROUND) && Vec3_Length(state->velocity) < 30.f / 3.6f;
}

/**
 * @see bg_flight.h
 */
bool Pm_AircraftAllowed(int32_t index, int32_t team) {

  const PMoveAircraft *a = Pm_Aircraft(index);

  // an airship is flown by a scripted flight that names it, which the spawn gives it before it asks of this
  if (a->airship) {
    return false;
  }

  switch (team) {
    case TEAM_RED:
      return a->faction == PM_FACTION_ENTENTE;
    case TEAM_BLUE:
      return a->faction == PM_FACTION_CENTRAL;
    default:
      return true;
  }
}

/**
 * @see bg_flight.h
 */
bool Pm_AircraftKept(const char *kept, int32_t index) {

  if (!kept || !*kept || !Str_CaseCompare(kept, PM_AIRCRAFT_ALL)) {
    return true;
  }

  const char *name = Pm_Aircraft(index)->name;
  const size_t length = strlen(name);

  // the name, whole, among the names separated by spaces
  for (const char *s = kept; (s = Str_Find(s, name)); s += length) {
    if ((s == kept || s[-1] == ' ') && (s[length] == '\0' || s[length] == ' ')) {
      return true;
    }
  }

  return false;
}

/**
 * @return The angle, from -180 to 180 degrees, that a command's angle carries.
 */
static float Pm_ControlAngle(float angle) {
  return AngleDelta(0.f, angle);
}

/**
 * @see bg_flight.h
 */
PMoveControls Pm_Controls(const PMoveCmd *cmd) {

  // a command that carries no controls carries the view's angles, which are not the stick's
  if (!(cmd->buttons & BUTTON_CONTROLS)) {
    return (PMoveControls) { 0 };
  }

  const uint16_t levers = (uint16_t) cmd->up;

  return (PMoveControls) {
    .elevator = Clampf(-Pm_ControlAngle(cmd->angles.x) / PM_CONTROL_ANGLE, -1.f, 1.f),
    .aileron = Clampf(Pm_ControlAngle(cmd->angles.z) / PM_CONTROL_ANGLE, -1.f, 1.f),
    .rudder = Clampf(cmd->right / PM_CONTROL_RUDDER, -1.f, 1.f),
    .throttle = Clampf(Pm_ControlAngle(cmd->angles.y) / PM_CONTROL_ANGLE, 0.f, 1.f),
    .mixture = Clampf(cmd->forward / PM_CONTROL_MIXTURE, 0.f, 1.f),
    .radiator = (levers & 0xff) / 255.f,
    .flaps = (levers >> 8) / 255.f,
  };
}

/**
 * @see bg_flight.h
 */
void Pm_EncodeControls(const PMoveControls *c, PMoveCmd *cmd) {

  // a nose up elevator is a negative pitch, as looking up is
  cmd->angles = MakeVec3(-c->elevator * PM_CONTROL_ANGLE, c->throttle * PM_CONTROL_ANGLE, c->aileron * PM_CONTROL_ANGLE);

  cmd->right = (int16_t) (Clampf(c->rudder, -1.f, 1.f) * PM_CONTROL_RUDDER);
  cmd->forward = (int16_t) (Clampf(c->mixture, 0.f, 1.f) * PM_CONTROL_MIXTURE);

  const uint16_t radiator = (uint16_t) lroundf(Clampf(c->radiator, 0.f, 1.f) * 255.f);
  const uint16_t flaps = (uint16_t) lroundf(Clampf(c->flaps, 0.f, 1.f) * 255.f);

  cmd->up = (int16_t) (radiator | (flaps << 8));

  cmd->buttons |= BUTTON_CONTROLS;
}

/**
 * @brief The eight bits of a lost surface's deflection, -128, which no deflection is, and the three
 * values above it that tell a broken structure: the elevator's byte of a tail that is lost, and the
 * ailerons' of a left wing, a right wing, and both. A deflection spans no more than a 123rd either way.
 */
#define PM_LOST_DEFLECTION 0x80
#define PM_LOST_STRUCTURE 0x81
#define PM_DEFLECTION_STEPS 123.f

/**
 * @return The deflection, from -1 to 1, as eight signed bits.
 */
static uint32_t Pm_PackDeflection(float deflection) {
  return (uint32_t) lroundf(Clampf(deflection, -1.f, 1.f) * PM_DEFLECTION_STEPS) & 0xff;
}

/**
 * @return The eight signed bits as a deflection, from -1 to 1.
 */
static float Pm_UnpackDeflection(uint32_t bits) {
  const int32_t value = (int32_t) (bits & 0xff) - ((bits & 0x80) ? 0x100 : 0);
  return Clampf(value / PM_DEFLECTION_STEPS, -1.f, 1.f);
}

/**
 * @return True if the eight bits are not a deflection, but a lost surface's.
 */
static bool Pm_IsLostDeflection(uint32_t bits) {
  const int32_t value = (int32_t) (bits & 0xff) - ((bits & 0x80) ? 0x100 : 0);
  return value <= -(int32_t) PM_DEFLECTION_STEPS - 1;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_LostWithStructures(int32_t lost) {

  if (lost & PM_LOST_TAIL) {
    lost |= PM_LOST_ELEVATOR | PM_LOST_RUDDER;
  }
  if (lost & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT)) {
    lost |= PM_LOST_AILERONS;
  }

  return lost;
}

/**
 * @see bg_flight.h
 */
uint32_t Pm_PackAircraftData(const PMoveControls *controls, float rpm, int32_t lost) {

  const uint32_t speed = (uint32_t) Clampf(lroundf(rpm / 10.f), 0.f, 0xff);

  lost = Pm_LostWithStructures(lost);

  uint32_t elevator = (lost & PM_LOST_ELEVATOR) ? PM_LOST_DEFLECTION : Pm_PackDeflection(controls->elevator);
  uint32_t aileron = (lost & PM_LOST_AILERONS) ? PM_LOST_DEFLECTION : Pm_PackDeflection(controls->aileron);
  const uint32_t rudder = (lost & PM_LOST_RUDDER) ? PM_LOST_DEFLECTION : Pm_PackDeflection(controls->rudder);

  if (lost & PM_LOST_TAIL) {
    elevator = PM_LOST_STRUCTURE;
  }

  const int32_t wings = lost & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT);
  if (wings) {
    aileron = PM_LOST_STRUCTURE + (wings == PM_LOST_WING_LEFT ? 0 : wings == PM_LOST_WING_RIGHT ? 1 : 2);
  }

  return elevator | aileron << 8 | rudder << 16 | speed << 24;
}

/**
 * @see bg_flight.h
 */
void Pm_UnpackAircraftData(uint32_t data, PMoveControls *controls, float *rpm, int32_t *lost) {

  *lost = 0;

  if (Pm_IsLostDeflection(data)) {
    *lost |= PM_LOST_ELEVATOR;
  }
  if (Pm_IsLostDeflection(data >> 8)) {
    *lost |= PM_LOST_AILERONS;
  }
  if (Pm_IsLostDeflection(data >> 16)) {
    *lost |= PM_LOST_RUDDER;
  }

  if ((data & 0xff) == PM_LOST_STRUCTURE) {
    *lost |= PM_LOST_TAIL;
  }

  switch ((data >> 8) & 0xff) {
    case PM_LOST_STRUCTURE:
      *lost |= PM_LOST_WING_LEFT;
      break;
    case PM_LOST_STRUCTURE + 1:
      *lost |= PM_LOST_WING_RIGHT;
      break;
    case PM_LOST_STRUCTURE + 2:
      *lost |= PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT;
      break;
    default:
      break;
  }

  controls->elevator = (*lost & PM_LOST_ELEVATOR) ? 0.f : Pm_UnpackDeflection(data);
  controls->aileron = (*lost & PM_LOST_AILERONS) ? 0.f : Pm_UnpackDeflection(data >> 8);
  controls->rudder = (*lost & PM_LOST_RUDDER) ? 0.f : Pm_UnpackDeflection(data >> 16);

  *rpm = ((data >> 24) & 0xff) * 10.f;
}

/**
 * @see bg_flight.h
 */
float Pm_AirDensity(float altitude) {
  return expf(-altitude / 9500.f);
}

/**
 * @see bg_flight.h
 */
float Pm_AirshipLift(const PMoveAircraft *a, float altitude, float gas) {
  return a->gasVolume * a->gasLift * Clampf01(gas) * Pm_AirDensity(altitude);
}

/**
 * @see bg_flight.h
 */
float Pm_AirshipHeight(const PMoveAircraft *a, float mass, float gas) {

  const float lift = a->gasVolume * a->gasLift * Clampf01(gas);
  if (mass <= 0.f) {
    return FLT_MAX;
  }

  // the density that carries the mass is the ratio of the two
  const float ratio = mass / Maxf(lift, FLT_EPSILON);
  return -9500.f * logf(ratio);
}

static PMoveWind wind;
static uint32_t windTime;

/**
 * @brief The exponent of the power law that grows the wind's speed with the height: open country.
 */
#define PM_WIND_EXPONENT .2f

/**
 * @brief The heights, in metres, between which the wind grows: below the floor the ground drags it
 * no further, and above the ceiling it grows no more.
 */
#define PM_WIND_FLOOR 1.f
#define PM_WIND_CEILING 300.f

/**
 * @brief The height, in metres, above which the low-level turbulence has died away, and below which
 * the ground damps its vertical eddies.
 */
#define PM_WIND_TURBULENCE_HEIGHT 120.f
#define PM_WIND_EDDY_HEIGHT 15.f

/**
 * @see bg_flight.h
 */
void Pm_SetWind(const PMoveWind *w) {
  wind = w ? *w : (PMoveWind) { 0 };
}

/**
 * @see bg_flight.h
 */
const PMoveWind *Pm_GetWind(void) {
  return &wind;
}

/**
 * @see bg_flight.h
 */
void Pm_SetWindTime(uint32_t time) {
  windTime = time;
}

/**
 * @brief The size, in metres, of the gusts: fronts that run long across the wind, so that an aircraft
 * flying at 50 m/s meets one every few seconds to half a minute, as it does in a real wind.
 */
#define PM_WIND_GUST_SIZE 600.0

/**
 * @brief The size, in metres, of the eddies near the ground, about which an aircraft is bumped once or
 * twice a second, low down.
 */
#define PM_WIND_EDDY_SIZE 120.0

/**
 * @brief The time, in seconds, over which the gusts and the eddies change as the wind carries them, so
 * that no pattern of them is ever met twice.
 */
#define PM_WIND_GUST_LIFE 90.0
#define PM_WIND_EDDY_LIFE 30.0

/**
 * @brief A smooth pattern in -1 to 1 over the air: three waves of unrelated lengths and headings, in
 * radians of the pattern's size along the wind and across it, which change slowly over its life.
 */
static double Pm_WindPattern(double along, double across, double seconds, double life, double seed) {
  const double age = 2. * M_PI * seconds / life;

  return (sin(along + .3 * across + age + seed)
        + sin(.43 * along - .7 * across + .59 * age + 2.1 * seed + 1.)
        + sin(1.9 * along + .2 * across - 1.6 * age + 3.3 * seed + 2.)) / 3.;
}

/**
 * @see bg_flight.h
 */
float Pm_WindProfile(float height) {
  return powf(Clampf(height, PM_WIND_FLOOR, PM_WIND_CEILING) / PM_WIND_REFERENCE_HEIGHT, PM_WIND_EXPONENT);
}

/**
 * @return The gusts at the point in the moving air, along the wind and across it, at the time in
 * seconds, from -1 to 1, of the gust's peak.
 */
static float Pm_WindGustPattern(double along, double across, double seconds) {

  const double scale = 2. * M_PI / PM_WIND_GUST_SIZE;

  return (float) Pm_WindPattern(along * scale, across * scale, seconds, PM_WIND_GUST_LIFE, 0.);
}

/**
 * @see bg_flight.h
 */
PMoveWindGusts Pm_WindGusts(void) {

  const double seconds = fmod(windTime * .001, 100000.);

  return (PMoveWindGusts) {
    .waves = (float) (2. * M_PI / PM_WIND_GUST_SIZE),
    .carried = (float) (wind.speed * seconds),
    .age = (float) (2. * M_PI * seconds / PM_WIND_GUST_LIFE),
  };
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_WindAt(const Vec3 origin, float height) {

  if (wind.speed <= 0.f && wind.gust <= 0.f && wind.turbulence <= 0.f) {
    return Vec3_Zero();
  }

  const float yaw = Radians(wind.angle);
  const Vec3 dir = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
  const Vec3 side = MakeVec3(-dir.y, dir.x, 0.f);

  const float profile = Pm_WindProfile(height);

  // the gusts and the eddies are a pattern in the air, which the wind carries along, and which
  // changes only slowly as it goes: where a point is in it is where it is in the moving air, and an
  // aircraft meets them as it flies through them, as often as its speed and their size have it
  const double seconds = fmod(windTime * .001, 100000.);
  const double along = (double) Vec3_Dot(origin, dir) - wind.speed * seconds;
  const double across = (double) Vec3_Dot(origin, side);

  float speed = wind.speed * profile;
  if (wind.gust > 0.f) {
    speed += wind.gust * profile * Pm_WindGustPattern(along, across, seconds);
  }

  Vec3 velocity = Vec3_Scale(dir, Maxf(0.f, speed));

  // the eddies near the ground die away with height; the ground damps those that rise and fall
  if (wind.turbulence > 0.f && height < PM_WIND_TURBULENCE_HEIGHT) {
    const float strength = wind.turbulence * (1.f - Clampf01(height / PM_WIND_TURBULENCE_HEIGHT));
    const double scale = 2. * M_PI / PM_WIND_EDDY_SIZE;
    const double u = along * scale, v = across * scale, w = origin.z * scale;

    const float a = (float) Pm_WindPattern(u, v + .5 * w, seconds, PM_WIND_EDDY_LIFE, 1.);
    const float b = (float) Pm_WindPattern(v, u - .5 * w, seconds, PM_WIND_EDDY_LIFE * 1.3, 2.);
    const float c = (float) Pm_WindPattern(u + w, v, seconds, PM_WIND_EDDY_LIFE * .8, 3.);

    velocity = Vec3_Fmaf(velocity, strength * a, dir);
    velocity = Vec3_Fmaf(velocity, strength * b, side);
    velocity.z += strength * c * .5f * Clampf01(height / PM_WIND_EDDY_HEIGHT);
  }

  return velocity;
}

/**
 * @brief The wakes in the air, and the client whose own they are not felt by.
 */
static PMoveWake wakes[PM_MAX_WAKES];
static int32_t numWakes;

/**
 * @brief The sphere that each wake keeps within for all its life, its middle and its radius, squared. An aircraft
 * reads the air many times a frame, and most of the wakes are far from it.
 */
static struct {
  Vec3 middle;
  float reach2;
} wakeSpheres[PM_MAX_WAKES];

static int32_t wakeOwner = -1;

/**
 * @see bg_flight.h
 */
int32_t Pm_NumWakes(void) {
  return numWakes;
}

/**
 * @see bg_flight.h
 */
void Pm_SetWakeOwner(int32_t owner) {
  wakeOwner = owner;
}

/**
 * @brief How much a free jet widens for each metre that it blows, about a tenth: the slipstream is one, which keeps its
 * speed for some diameters and slows only as it widens, by its momentum, which it keeps.
 */
#define PM_WAKE_JET .1f

/**
 * @brief How fast, in metres per second, the air of a wake sinks at its peak, as the air does that an aircraft has
 * flown through.
 */
#define PM_WAKE_SINK 1.5f

/**
 * @brief The wakes of how many aircraft at once a point feels: the strongest are kept.
 */
#define PM_WAKE_OWNERS 8

/**
 * @brief How many widths of a wake, from its axis, the air that it turns reaches.
 */
#define PM_WAKE_REACH 6.f

/**
 * @brief The strongest speed, in metres per second, that the wakes of all aircraft add to the air at a point. A Camel
 * standing at full power blows 28 m/s at its disc, which at a take-off 12 m behind it, with a cap of 24, threw the aircraft
 * behind it off the ground; 12 is a gale that it rolls through.
 */
#define PM_WAKE_MAX 12.f

/**
 * @see bg_flight.h
 */
float Pm_WakeFade(float age) {

  if (age < 0.f) {
    return 1.f;
  }

  const float left = 1.f - age / (PM_WAKE_LIFE * .001f);
  if (left <= 0.f) {
    return 0.f;
  }

  return left * left;
}

/**
 * @brief The jet that a wake's slipstream has become at the age in seconds: how wide, in metres, and how far aft
 * of where it was laid down it has blown. It widens by `PM_WAKE_JET` of the distance that it blows, at the speed that
 * its momentum leaves it, the speed at its start times its radius over the radius it has: so the radius is the root of
 * its start's, squared, and twice the jet's rate, its speed and its radius, over the age.
 */
static void Pm_WakeJet(const PMoveWake *w, float age, float *radius, float *blown) {

  *radius = sqrtf(w->radius * w->radius + 2.f * PM_WAKE_JET * w->speed * w->radius * age);
  *blown = (*radius - w->radius) / PM_WAKE_JET;
}

/**
 * @see bg_flight.h
 */
void Pm_SetWakes(const PMoveWake *w, int32_t count) {

  numWakes = Mini(count, PM_MAX_WAKES);

  for (int32_t i = 0; i < numWakes; i++, w++) {
    wakes[i] = *w;

    // its path, as far aft as it ever carries and the wind takes it, and its widest
    float widest, farthest;
    Pm_WakeJet(w, PM_WAKE_LIFE * .001f, &widest, &farthest);

    const float reach = Vec3_Distance(w->start, w->end) * .5f + farthest + PM_WAKE_REACH * widest + wind.speed * PM_WAKE_LIFE * .001f;

    wakeSpheres[i].middle = Vec3_Mix(w->start, w->end, .5f);
    wakeSpheres[i].reach2 = reach * reach;
  }
}

/**
 * @see bg_flight.h
 */
PMoveWakePoint Pm_WakeAtPiece(const PMoveWake *w, float fraction, uint32_t time) {

  const float seconds = (float) (int32_t) (time - w->t0) * .001f;
  const float span = (float) (int32_t) (w->t1 - w->t0) * .001f;
  const float age = Maxf(0.f, seconds - fraction * span);

  // the air thrown aft carries on aft as it widens and slows, and drifts with the wind
  float radius, carry;
  Pm_WakeJet(w, age, &radius, &carry);

  const float yaw = Radians(wind.angle);
  const Vec3 drift = MakeVec3(cosf(yaw), sinf(yaw), 0.f);

  Vec3 origin = Vec3_Mix(w->start, w->end, fraction);
  origin = Vec3_Fmaf(origin, -carry, w->axis);
  origin = Vec3_Fmaf(origin, wind.speed * age, drift);

  const float fade = Pm_WakeFade(age);

  return (PMoveWakePoint) {
    .origin = origin,
    .axis = w->axis,
    .radius = radius,

    // what the slipstream's momentum leaves it, as it spreads over a wider disc
    .speed = w->speed * (w->radius / radius) * fade,
    .swirl = w->swirl * (w->radius * w->radius / (radius * radius)) * fade,
    .sink = PM_WAKE_SINK * fade,
  };
}

/**
 * @brief Adds to the velocity what a wake blows at the point: the nearest of the pieces that it is cut into, with
 * each laid down earlier, and so carried further aft, than the next.
 * @return The speed of the wake at the point, which is how it is compared with the owner's others.
 */
static float Pm_WakeBlows(const PMoveWake *w, const Vec3 point, uint32_t time, Vec3 *velocity) {

  // a wake that has not begun, or has ended, blows none
  const int32_t since = (int32_t) (time - w->t1);
  if (since > (int32_t) PM_WAKE_LIFE || (int32_t) (time - w->t0) < -100) {
    return 0.f;
  }

  PMoveWakePoint ends[PM_WAKE_PIECES + 1];
  for (int32_t i = 0; i <= PM_WAKE_PIECES; i++) {
    ends[i] = Pm_WakeAtPiece(w, (float) i / PM_WAKE_PIECES, time);
  }

  // the nearest point of the carried path, and how wide the wake is there
  float best = FLT_MAX;
  PMoveWakePoint at = ends[0];
  Vec3 offset = Vec3_Zero();

  for (int32_t i = 0; i < PM_WAKE_PIECES; i++) {

    const Vec3 a = ends[i].origin, b = ends[i + 1].origin;
    const Vec3 line = Vec3_Subtract(b, a);
    const float length2 = Vec3_LengthSquared(line);

    const float along = length2 > .0001f ? Clampf01(Vec3_Dot(Vec3_Subtract(point, a), line) / length2) : 0.f;
    const Vec3 nearest = Vec3_Fmaf(a, along, line);
    const float distance2 = Vec3_DistanceSquared(point, nearest);

    if (distance2 < best) {
      best = distance2;
      offset = Vec3_Subtract(point, nearest);

      at = ends[i];
      at.radius = Mixf(ends[i].radius, ends[i + 1].radius, along);
      at.speed = Mixf(ends[i].speed, ends[i + 1].speed, along);
      at.swirl = Mixf(ends[i].swirl, ends[i + 1].swirl, along);
      at.sink = Mixf(ends[i].sink, ends[i + 1].sink, along);
    }
  }

  // the air along the axis is a Gaussian in how far it is from it, and about it a vortex, as air that is
  // turned is: rigid within the width, and falling away as the distance beyond it, until it is a long way off
  const float r2 = best / (at.radius * at.radius);
  if (r2 > PM_WAKE_REACH * PM_WAKE_REACH) {
    return 0.f;
  }

  const float gauss = expf(-r2);
  const float r = sqrtf(best);
  const float vortex = r2 > .0001f ? at.radius * at.radius / r * (1.f - gauss) : r;
  const float envelope = 1.f - sqrtf(r2) / PM_WAKE_REACH;

  // aft along the axis; about it, as the propeller turns it; and down
  Vec3 v = Vec3_Scale(at.axis, -at.speed * gauss);
  v = Vec3_Fmaf(v, at.swirl * vortex * envelope * envelope / Maxf(r, .0001f), Vec3_Cross(at.axis, offset));
  v.z -= at.sink * gauss * Clampf01(at.speed / 4.f);

  *velocity = v;
  return Vec3_Length(v);
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_WakeAt(const Vec3 point) {

  if (!numWakes) {
    return Vec3_Zero();
  }

  const uint32_t time = windTime;

  // the strongest wake that each owner has at the point, and only that: an aircraft's overlapping wakes
  // are one air, at a turn or standing, and are not summed
  Vec3 owned[PM_WAKE_OWNERS];
  float strength[PM_WAKE_OWNERS];
  int32_t owners[PM_WAKE_OWNERS];
  int32_t count = 0;

  for (int32_t i = 0; i < numWakes; i++) {

    const PMoveWake *w = &wakes[i];

    if (w->owner == wakeOwner && wakeOwner >= 0) {
      continue;
    }

    if (Vec3_DistanceSquared(wakeSpheres[i].middle, point) > wakeSpheres[i].reach2) {
      continue;
    }

    Vec3 v;
    const float s = Pm_WakeBlows(w, point, time, &v);
    if (s <= 0.f) {
      continue;
    }

    int32_t slot = -1;
    for (int32_t j = 0; j < count; j++) {
      if (owners[j] == w->owner) {
        slot = j;
        break;
      }
    }

    if (slot >= 0) {
      if (s > strength[slot]) {
        owned[slot] = v;
        strength[slot] = s;
      }
      continue;
    }

    if (count < PM_WAKE_OWNERS) {
      slot = count++;
    } else {
      slot = 0;
      for (int32_t j = 1; j < count; j++) {
        if (strength[j] < strength[slot]) {
          slot = j;
        }
      }
      if (strength[slot] >= s) {
        continue;
      }
    }

    owners[slot] = w->owner;
    owned[slot] = v;
    strength[slot] = s;
  }

  Vec3 sum = Vec3_Zero();
  for (int32_t i = 0; i < count; i++) {
    sum = Vec3_Add(sum, owned[i]);
  }

  const float length = Vec3_Length(sum);
  return length > PM_WAKE_MAX ? Vec3_Scale(sum, PM_WAKE_MAX / length) : sum;
}

/**
 * @see bg_flight.h
 */
PMoveWakeCode Pm_EncodeWake(const PMoveWake *w) {

  PMoveWakeCode code;

  const Vec3 reach = Vec3_Subtract(w->end, w->start);
  const Vec3 axis = Vec3_Normalize(w->axis);

  for (int32_t i = 0; i < 3; i++) {
    code.reach[i] = (int16_t) Clampf(roundf(reach.xyz[i] * 16.f), INT16_MIN, INT16_MAX);
    code.axis[i] = (int8_t) roundf(axis.xyz[i] * 127.f);
  }

  code.radius = (uint8_t) Clampf(roundf(w->radius * 20.f), 0.f, 255.f);
  code.speed = (uint8_t) Clampf(roundf(w->speed * 4.f), 0.f, 255.f);
  code.swirl = (int8_t) Clampf(roundf(w->swirl * 4.f), -127.f, 127.f);

  return code;
}

/**
 * @see bg_flight.h
 */
void Pm_DecodeWake(PMoveWake *w, const PMoveWakeCode *code) {

  for (int32_t i = 0; i < 3; i++) {
    w->end.xyz[i] = w->start.xyz[i] + code->reach[i] / 16.f;
    w->axis.xyz[i] = code->axis[i] / 127.f;
  }

  w->axis = Vec3_Normalize(w->axis);
  w->radius = code->radius / 20.f;
  w->speed = code->speed / 4.f;
  w->swirl = code->swirl / 4.f;
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_WakeAxis(const Vec3 forward, bool ground) {
  return ground ? Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f)) : forward;
}

/**
 * @see bg_flight.h
 */
PMoveWake Pm_WakeHead(const PMoveWake *last, const Vec3 hub, const Vec3 forward, uint32_t now) {

  PMoveWake head = *last;

  head.start = last->end;
  head.end = hub;
  head.t0 = last->t1;
  head.t1 = (int32_t) (now - last->t1) > 0 ? now : last->t1;
  head.axis = Pm_WakeAxis(forward, last->axis.z == 0.f);

  return head;
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_WindOverGround(const Vec3 point, const CollisionTrace *ground) {
  return Pm_WindAt(point, ground->startSolid ? 0.f : ground->fraction * PM_WIND_PROBE);
}

/**
 * @see bg_flight.h
 */
float Pm_WindGust(const Vec3 origin, float height, float *mean) {

  const float profile = Pm_WindProfile(height);

  *mean = Maxf(0.f, wind.speed) * profile;

  if (wind.gust <= 0.f) {
    return 0.f;
  }

  const float yaw = Radians(wind.angle);
  const Vec3 dir = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
  const Vec3 side = MakeVec3(-dir.y, dir.x, 0.f);

  const double seconds = fmod(windTime * .001, 100000.);
  const double along = (double) Vec3_Dot(origin, dir) - wind.speed * seconds;
  const double across = (double) Vec3_Dot(origin, side);

  return wind.gust * profile * Pm_WindGustPattern(along, across, seconds);
}

/**
 * @see bg_flight.h
 */
float Pm_IdealMixture(const PMoveAircraft *a, float altitude) {

  if (a->fullThrottleHeight > 0.f) {
    return .9f - PM_ALTITUDE_THROTTLE_TRAVEL * Clampf(altitude / a->fullThrottleHeight, 0.f, 1.f);
  }

  return .2f + .7f * Pm_AirDensity(altitude);
}

/**
 * @see bg_flight.h
 */
float Pm_Mixture(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {
  return a->autoMixture ? Pm_IdealMixture(a, altitude) : controls->mixture;
}

/**
 * @see bg_flight.h
 */
float Pm_MixtureEfficiency(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {

  const float error = Pm_Mixture(a, controls, altitude) - Pm_IdealMixture(a, altitude);

  if (error < -PM_MIXTURE_LEAN || error > PM_MIXTURE_RICH) {
    return 0.f;
  }

  return 1.f - 4.f * error * error;
}

/**
 * @see bg_flight.h
 */
float Pm_MixtureExcess(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {

  const float error = Pm_Mixture(a, controls, altitude) - Pm_IdealMixture(a, altitude);

  return error > 0.f ? error / PM_MIXTURE_RICH : error / PM_MIXTURE_LEAN;
}

/**
 * @see bg_flight.h
 */
float Pm_Detonation(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {

  if (a->fullThrottleHeight <= 0.f) {
    return 0.f;
  }

  const float lean = Pm_IdealMixture(a, altitude) - Pm_Mixture(a, controls, altitude);
  const float load = Clampf((controls->throttle - PM_DETONATION_THROTTLE) / .4f, 0.f, 1.f);

  return load * Clampf((lean - PM_DETONATION_MARGIN) / PM_DETONATION_RANGE, 0.f, 1.f);
}

/**
 * @see bg_flight.h
 */
bool Pm_Ignition(const PMoveAircraft *aircraft, bool magnetos, uint8_t buttons) {

  if (!magnetos) {
    return false;
  }

  return !(aircraft->engine == PM_ENGINE_ROTARY && (buttons & BUTTON_BLIP));
}

/**
 * @see bg_flight.h
 */
bool Pm_EngineCatches(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {
  return controls->throttle >= PM_START_THROTTLE && Pm_MixtureEfficiency(a, controls, altitude) >= PM_START_MIXTURE;
}

/**
 * @brief How long, in seconds, a full negative g, inverted, starves each kind of engine, and how long its
 * fuel takes to run back to its jet once the load is above PM_STARVE_LOAD. An inline's float carburettor
 * draws its jet from the floor of its float chamber, to which its fuel no longer falls: a float carburettor
 * keeps working under negative g for only a few seconds, which is why the pressure carburettor was made, a
 * generation later. A rotary's carburettor has no float chamber, but its tank, pressurised or gravity fed,
 * feeds from its floor, so that inverted the fuel is at its top and air at its outlet, and none reaches the
 * engine (the Great War Forum's "Inverted fuel supply", of Oliver Stewart's Camel, whose later tanks were
 * modified for minutes of it); it runs a little longer, on what is in its pipe. Their times are estimates,
 * set long enough that a roll through inverted, or a short push, does not cost the engine.
 */
#define PM_STARVE_INLINE 4.f
#define PM_STARVE_ROTARY 6.f
#define PM_STARVE_REFILL 2.f

/**
 * @brief The load factor, in g, below which an engine starves: the fuel still settles to the jet at a little
 * negative g, as in a push over the top of a climb or a bunt into a dive. Below it, an engine starves the
 * faster the more negative the load, at the full rate at -1 g.
 */
#define PM_STARVE_LOAD -.3f

/**
 * @brief How far starved an engine falters, losing its power, and how far it must be fed again to
 * catch, once it has run out.
 */
#define PM_STARVE_FALTER .5f
#define PM_STARVE_CATCH .5f

/**
 * @see bg_flight.h
 */
float Pm_FuelStarvation(const PMoveAircraft *a, float starved, float loadFactor, float dt) {

  if (loadFactor < PM_STARVE_LOAD) {
    const float rate = Clampf01((PM_STARVE_LOAD - loadFactor) / (1.f + PM_STARVE_LOAD));
    return Minf(1.f, starved + rate * dt / (a->engine == PM_ENGINE_INLINE ? PM_STARVE_INLINE : PM_STARVE_ROTARY));
  }

  return Maxf(0.f, starved - dt / PM_STARVE_REFILL);
}

/**
 * @see bg_flight.h
 */
float Pm_StarvedPower(float starved) {
  return Clampf01((1.f - starved) / (1.f - PM_STARVE_FALTER));
}

/**
 * @see bg_flight.h
 */
bool Pm_StarvedFed(float starved, bool firing) {
  return starved < (firing ? 1.f : PM_STARVE_CATCH);
}

/**
 * @see bg_flight.h
 */
float Pm_StarvedExcess(float excess, float starved) {
  return Mixf(excess, -1.f, Clampf01(starved));
}

/**
 * @see bg_flight.h
 */
float Pm_EngineOutput(const PMoveAircraft *a, const PMoveControls *controls, float altitude, float condition) {

  // an engine without a supercharger breathes thinner air as it climbs, and an over-compressed one
  // holds its power to its full-throttle height, and breathes thinner air above it; each loses its
  // own share of what the density law takes
  const float altitudeFactor = Maxf(0.f, 1.f - a->powerLapse * (1.f - Pm_DensityPower(a, altitude)));

  const float detonation = 1.f - PM_DETONATION_POWER_LOSS * Pm_Detonation(a, controls, altitude);

  return condition * controls->throttle * Pm_MixtureEfficiency(a, controls, altitude) * altitudeFactor * detonation;
}

/**
 * @see bg_flight.h
 */
float Pm_OutputAtRpm(const PMoveAircraft *a, float rpm, float speed) {

  const float air = Maxf(0.f, speed) / a->maxSpeed;

  const float idle = PM_RPM_IDLE * a->rpm, standing = PM_RPM_STATIC * a->rpm;
  const float floor = idle + (a->rpm - standing) * air * air;

  return Clampf01((rpm - floor) / (standing - idle));
}

/**
 * @see bg_flight.h
 */
float Pm_EngineFriction(float w) {

  const float share = Minf(Maxf(w, 0.f) / PM_ENGINE_FRICTION_SPEED, 1.f);

  return PM_ENGINE_FRICTION_STATIC + (PM_ENGINE_FRICTION - PM_ENGINE_FRICTION_STATIC) * share * share;
}

/**
 * @see bg_flight.h
 */
float Pm_PropellerFreeSpeed(float air) {

  const float friction = Pm_EngineFriction(PM_RPM_WINDMILL);

  return (PM_RPM_WINDMILL * PM_RPM_WINDMILL + friction) / (PM_RPM_WINDMILL + friction) * Maxf(air, 0.f);
}

/**
 * @see bg_flight.h
 */
float Pm_PropellerStiffness(float air) {

  const float standing = 1.f / (PM_RPM_STATIC * PM_RPM_STATIC);

  // at the maximum speed it absorbs the rated torque at the rated speed
  const float flying = 1.f / (1.f - Pm_PropellerFreeSpeed(1.f));

  return Mixf(standing, flying, Clampf01(air));
}

/**
 * @see bg_flight.h
 */
float Pm_WindmillSpeed(float air) {

  const float w0 = Pm_PropellerFreeSpeed(air);
  const float k = Pm_PropellerStiffness(air);

  // k w (w0 - w) is the engine's friction. At the speeds from PM_ENGINE_FRICTION_SPEED up, that is a constant, and the larger root
  // of the quadratic is the speed that the propeller settles at, if it has one
  const float full = w0 * w0 - 4.f * PM_ENGINE_FRICTION / k;
  if (full >= 0.f) {

    const float w = .5f * (w0 + sqrtf(full));
    if (w >= PM_ENGINE_FRICTION_SPEED) {
      return w;
    }
  }

  // and below them it is the static friction and a part that grows as the square of the speed, which is again a quadratic
  const float c = (PM_ENGINE_FRICTION - PM_ENGINE_FRICTION_STATIC) / (PM_ENGINE_FRICTION_SPEED * PM_ENGINE_FRICTION_SPEED);

  const float discriminant = k * k * w0 * w0 - 4.f * (k + c) * PM_ENGINE_FRICTION_STATIC;
  if (discriminant < 0.f) {
    return 0.f;
  }

  return Minf((k * w0 + sqrtf(discriminant)) / (2.f * (k + c)), PM_ENGINE_FRICTION_SPEED);
}

/**
 * @see bg_flight.h
 */
float Pm_EngineRpm(const PMoveAircraft *a, bool running, float output, float speed) {

  const float air = Maxf(0.f, speed) / a->maxSpeed;

  if (!running) {
    return Pm_WindmillSpeed(air) * a->rpm;
  }

  const float idle = PM_RPM_IDLE * a->rpm, standing = PM_RPM_STATIC * a->rpm;

  return idle + (standing - idle) * output + (a->rpm - standing) * air * air;
}

/**
 * @see bg_flight.h
 */
bool Pm_MountBears(const PMoveAircraft *a, int32_t mount, const Vec3 dir) {

  if (mount < 0 || mount >= a->numMounts) {
    return false;
  }

  const float length = Vec3_Length(dir);
  if (length < .001f) {
    return false;
  }

  const PMoveMount *m = &a->mounts[mount];

  // the arcs are rectangles of bearing and elevation about the nose: the bearing is taken in the
  // plane of the horizon, to either side alike, and the elevation from it
  const float bearing = fabsf(Pm_Bearing(dir));
  const float elevation = Pm_Elevation(dir);

  // to a hundredth of a degree, so that the arcs' own edges are within them
  const float e = .01f;
  if (bearing < m->bearingMin - e || bearing > m->bearingMax + e || elevation < m->elevationMin - e || elevation > m->elevationMax + e) {
    return false;
  }

  // what its own aircraft hides, its edges with it, so that a gun never fires along the edge of a tail
  for (int32_t i = 0; i < m->numMasks; i++) {
    const float *mask = m->masks[i];
    if (bearing >= mask[0] - e && bearing <= mask[1] + e && elevation >= mask[2] - e && elevation <= mask[3] + e) {
      return false;
    }
  }

  return true;
}

/**
 * @return The index of the nearest of the positions, beyond `PM_GUNNER_RANGE_MIN` and within `range` metres of
 * the mount's gun, that it bears on, or with a glance, whose bearing is within so many degrees of its arcs,
 * at any elevation; or -1 if none.
 */
static int32_t Pm_GunnerNearest(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count, float range, float glance) {

  if (mount < 0 || mount >= a->numMounts) {
    return -1;
  }

  const PMoveMount *m = &a->mounts[mount];

  int32_t best = -1;
  float nearest = range;

  for (int32_t i = 0; i < count; i++) {
    const Vec3 offset = Vec3_Subtract(positions[i], m->gun);
    const float distance = Vec3_Length(offset);

    if (distance < PM_GUNNER_RANGE_MIN || distance > nearest) {
      continue;
    }

    const float bearing = fabsf(Pm_Bearing(offset));
    if (glance ? bearing >= m->bearingMin - glance && bearing <= m->bearingMax + glance : Pm_MountBears(a, mount, offset)) {
      best = i;
      nearest = distance;
    }
  }

  return best;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_GunnerChoose(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count, float range) {
  return Pm_GunnerNearest(a, mount, positions, count, range, 0.f);
}

/**
 * @see bg_flight.h
 */
int32_t Pm_SeatMount(const PMoveAircraft *a, int32_t seat) {

  if (seat <= 0 || seat >= a->numSeats) {
    return -1;
  }

  for (int32_t m = 0; m < a->numMounts; m++) {
    if (Pm_MountSeat(a, m) == seat) {
      return m;
    }
  }

  return -1;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_MountSeat(const PMoveAircraft *a, int32_t mount) {

  if (mount < 0 || mount >= a->numMounts) {
    return -1;
  }

  if (a->mounts[mount].seat) {
    return a->mounts[mount].seat;
  }

  int32_t nearest = -1;
  float best = PM_GUNNER_REACH * PM_GUNNER_REACH;

  for (int32_t i = 1; i < a->numSeats; i++) {
    const float d = Vec3_DistanceSquared(a->seats[i].origin, a->mounts[mount].gun);
    if (d < best) {
      best = d;
      nearest = i;
    }
  }

  return nearest;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_MountGunner(const PMoveAircraft *a, int32_t mount) {

  const int32_t seat = Pm_MountSeat(a, mount);

  return seat == -1 ? mount : Pm_SeatMount(a, seat);
}

/**
 * @see bg_flight.h
 */
uint32_t Pm_GunnerBit(const PMoveAircraft *a, int32_t seat) {

  if (Pm_SeatMount(a, seat) == -1) {
    return 0;
  }

  uint32_t bit = 1;
  for (int32_t i = 1; i < seat; i++) {
    if (Pm_SeatMount(a, i) != -1) {
      bit <<= 1;
    }
  }

  return bit;
}

/**
 * @brief The sequences of `Pm_KilledGunners`, by the gunners' bits.
 */
static const EntityAnimation killedGunners[] = {
  ANIM_LEGS_IDLECR, ANIM_BOTH_DEATH1, ANIM_BOTH_DEATH2, ANIM_BOTH_DEATH3,
  ANIM_BOTH_DEAD1, ANIM_BOTH_DEAD2, ANIM_BOTH_DEAD3, ANIM_TORSO_GESTURE,
};

/**
 * @see bg_flight.h
 */
EntityAnimation Pm_KilledGunners(uint32_t killed) {
  return killedGunners[killed & (lengthof(killedGunners) - 1)];
}

/**
 * @see bg_flight.h
 */
bool Pm_GunnerIsKilled(const PMoveAircraft *a, uint8_t animation2, int32_t seat) {

  for (uint32_t killed = 1; killed < lengthof(killedGunners); killed++) {
    if ((animation2 & ~ANIM_TOGGLE_BIT) == killedGunners[killed]) {
      return killed & Pm_GunnerBit(a, seat);
    }
  }

  return false;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_GunnerWatch(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count) {

  const int32_t bears = Pm_GunnerNearest(a, mount, positions, count, PM_GUNNER_WATCH, 0.f);
  return bears != -1 ? bears : Pm_GunnerNearest(a, mount, positions, count, PM_GUNNER_WATCH, PM_GUNNER_GLANCE);
}

/**
 * @see bg_flight.h
 */
float Pm_Bearing(const Vec3 dir) {
  return Degrees(atan2f(dir.y, dir.x));
}

/**
 * @see bg_flight.h
 */
float Pm_Elevation(const Vec3 dir) {
  return Degrees(atan2f(dir.z, sqrtf(dir.x * dir.x + dir.y * dir.y)));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_BodyOffset(const Vec3 point, const Vec3 forward, const Vec3 right, const Vec3 up) {
  return Vec3_Fmaf(Vec3_Fmaf(Vec3_Scale(forward, point.x), -point.y, right), point.z, up);
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_BodyPoint(const Vec3 origin, const Vec3 angles, const Vec3 point) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  return Vec3_Add(origin, Pm_BodyOffset(point, forward, right, up));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_BodyDir(const Vec3 angles, const Vec3 dir) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  return MakeVec3(Vec3_Dot(dir, forward), -Vec3_Dot(dir, right), Vec3_Dot(dir, up));
}

/**
 * @see bg_flight.h
 */
float Pm_GunnerFace(const PMoveAircraft *a, int32_t mount, float bearing) {

  const int32_t seat = Pm_MountSeat(a, mount);
  if (seat != -1 && a->seats[seat].stance == PM_STANCE_SEATED) {
    return Clampf(bearing, -PM_GUNNER_TWIST, PM_GUNNER_TWIST);
  }

  return bearing;
}

/**
 * @see bg_flight.h
 */
float Pm_GunnerTurn(float yaw, float face, float seconds) {

  const float step = PM_GUNNER_TURN * seconds;

  yaw += Clampf(AngleDelta(yaw, face), -step, step);
  return AngleDelta(0.f, yaw);
}

/**
 * @see bg_flight.h
 */
bool Pm_GunnerIsFacing(float yaw, float face) {
  return fabsf(AngleDelta(yaw, face)) <= PM_GUNNER_FACING;
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_LookPoint(const Vec3 dir) {
  const Vec3 point = Vec3_Scale(Vec3_Normalize(dir), PM_LOOK_REACH);
  return MakeVec3(roundf(point.x), roundf(point.y), roundf(point.z));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_Look(const Vec3 angles, const Vec3 muzzle) {

  if (Vec3_Equal(muzzle, Vec3_Zero())) {
    return Vec3_Zero();
  }

  const Vec3 dir = Pm_BodyDir(angles, muzzle);
  return MakeVec3(Pm_Elevation(dir), Pm_Bearing(dir), 0.f);
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_SteadyLook(const Vec3 carried, const Vec3 look) {

  if (fabsf(look.x - carried.x) < PM_LOOK_STEP && fabsf(AngleDelta(carried.y, look.y)) < PM_LOOK_STEP) {
    return carried;
  }

  return look;
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_GunnerPoint(const Vec3 seat, const Vec3 offset, float yaw) {

  const float c = cosf(Radians(yaw)), s = sinf(Radians(yaw));

  return Vec3_Add(seat, MakeVec3(offset.x * c - offset.y * s, offset.x * s + offset.y * c, offset.z));
}

/**
 * @see bg_flight.h
 */
float Pm_GunnerRest(const PMoveAircraft *a, int32_t mount) {

  const PMoveMount *m = &a->mounts[mount];
  const int32_t seat = Pm_MountSeat(a, mount);
  const bool aft = seat != -1 && a->seats[seat].origin.x < a->seats[0].origin.x;

  return Clampf(aft ? 180.f : 0.f, m->bearingMin, m->bearingMax);
}

/**
 * @return The point, forward, left and up, tipped `elevation` degrees up.
 */
static Vec3 Pm_Tip(const Vec3 point, float elevation) {

  const float c = cosf(Radians(elevation)), s = sinf(Radians(elevation));

  return MakeVec3(point.x * c - point.z * s, point.y, point.x * s + point.z * c);
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_GripShift(const PMoveMount *m, float elevation) {
  return Vec3_Subtract(m->pivot, Pm_Tip(m->pivot, elevation));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_DrawnMuzzle(const PMoveMount *m, const Vec3 seat, float yaw, float elevation) {

  const Vec3 grip = Vec3_Add(PM_GUNNER_GRIP, Pm_GripShift(m, elevation));

  return Pm_GunnerPoint(seat, Vec3_Add(grip, Pm_Tip(m->tip, elevation)), yaw);
}
