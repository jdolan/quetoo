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
 * @brief The engine's speed, as a fraction of its rated speed, at idle, and at full throttle
 * standing still; the rest of its rated speed is the air's, which unloads the propeller as the
 * square of the airspeed, up to the aircraft's maximum speed. The Shuttleworth Collection's rotaries
 * run up to 0.82 to 0.95 of their rated speeds on the ground: its Camel's Clerget to 1130 rpm, its
 * Triplane's to 1020, its Pup's Le Rhone to 1030 and its Bristol M.1C's to 1120, and a Gnome in a
 * Camel to 1185, measured from their firing. The two Clergets differ as much as any two engines do,
 * so one figure serves every engine, an inline's too, for which none was found: 0.87, a little under
 * their mean of 0.89, which is the most that still overspeeds every engine at its aircraft's vne.
 */
#define PM_RPM_IDLE .25f
#define PM_RPM_STATIC .87f

/**
 * @brief The engine's speed, as a fraction of its rated speed, with its ignition cut at the
 * aircraft's maximum speed, where the air windmills its propeller, in proportion to the airspeed. No
 * source was found for a fixed-pitch propeller's windmilling speed: it is kept at the 0.3 that the
 * engine windmilled at before its static speed was raised.
 */
#define PM_RPM_WINDMILL .3f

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
 * @brief The engine's friction and compression, as a fraction of its rated torque. The Pup's Le
 * Rhone, its ignition cut on the ground, ran down from 530 to 300 rpm in 2 s, by the swish of its
 * propeller's blades: its inertia, against its propeller's drag, leaves this much to friction.
 */
#define PM_ENGINE_FRICTION .07f

/**
 * @brief The inertia of each kind of engine with its propeller, in kilogram square metres per
 * kilowatt of its rated power, which sets how quickly its speed changes. A rotary's cylinders and
 * crankcase spin with its propeller: the Clerget 9B weighs 173 kg across 1.02 m, and the Le Rhone 9C
 * 121.5 kg across 0.945 m. Taking nine tenths of that to turn, its crankshaft alone fixed, at a
 * radius of gyration of half the engine's, its cylinders and their heads lying outboard, they hold
 * 10.1 and 6.1 kg m^2. A two-bladed wooden propeller, its blades thinning to their tips, turns at a
 * radius of gyration of 0.46 of its own: the 2.51 m, 8.6 kg Integrale of an 80 hp Le Rhone holds 2.9
 * kg m^2, the Camel's 2.59 m, scaled from it, 3.4, and the 2.43 m, 14.1 kg Hartzell of a 180 hp
 * Hispano-Suiza 4.4. So a rotary with its propeller holds 0.14 to 0.15 kg m^2 per kW, and an inline,
 * whose crankshaft adds little to its propeller, 0.033, under a quarter as much. A counter-rotary's
 * cylinders and propeller each turn at half the speed its rpm counts, which stores a quarter of the
 * energy that a rotary's would.
 */
#define PM_INERTIA_ROTARY .15f
#define PM_INERTIA_INLINE .033f
#define PM_INERTIA_COUNTER_ROTARY (PM_INERTIA_ROTARY / 4.f)

/**
 * @see bg_flight.h
 */
void Pm_ProjectileMove(Vec3 *origin, Vec3 *velocity, float drag, float seconds) {
  Pm_ProjectileMoveInAir(origin, velocity, drag, seconds, Vec3_Zero());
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

  const float omega = a->rpm * 2.f * (float) M_PI / 60.f;
  const float torque = output * a->power * 1000.f / omega;

  return Pm_PropellerSpin(a) * torque / (a->mass * PM_GRAVITY) / PM_TORQUE_UNIT;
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
 * @see bg_flight.h
 */
void Pm_InitAircraft(PMoveAircraft *a) {

  const float weight = a->mass * PM_GRAVITY;
  const float area = a->wingArea;

  a->liftMax = 2.f * weight / (PM_AIR_DENSITY * area * a->stallSpeed * a->stallSpeed);
  a->stallAngle = a->liftMax / PM_LIFT_SLOPE;
  const float top = PM_TRIM_TOP * a->maxSpeed;
  a->trimAngle = Maxf(PM_TRIM_ANGLE, a->stallAngle * (a->stallSpeed * a->stallSpeed) / (top * top));
  a->takeoffAngle = Maxf(a->trimAngle, a->stallAngle / (PM_TRIM_SPEED * PM_TRIM_SPEED));
  a->groundPitch = Degrees(atan2f(a->skid.z - a->wheels.z, a->wheels.x - a->skid.x));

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

  Pm_InitAircraftReach(a);
}

/**
 * @see bg_flight.h
 */
float Pm_AircraftMass(const PMoveAircraft *a, float fuel, int32_t bullets, int32_t bombs) {

  return a->emptyMass + a->crew * PM_CREW_MASS + fuel * PM_FUEL_DENSITY +
         bullets * PM_BULLET_MASS + bombs * a->bombMass;
}

/**
 * @see bg_flight.h
 */
bool Pm_AircraftAllowed(int32_t index, int32_t team) {

  const PMoveAircraft *a = Pm_Aircraft(index);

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

  if (!kept || !*kept) {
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
  return fmodf(angle + 540.f, 360.f) - 180.f;
}

/**
 * @see bg_flight.h
 */
PMoveControls Pm_Controls(const PMoveCmd *cmd) {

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
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_GunDirection(const PMoveAircraft *a, int32_t gun, const Vec3 forward, const Vec3 right, const Vec3 up) {

  // a gun's point is along the nose, to the left, and up, as the aircraft's extremities are
  const Vec3 g = a->guns[gun];

  Vec3 dir = Vec3_Scale(forward, PM_GUN_CONVERGENCE - g.x);
  dir = Vec3_Fmaf(dir, g.y, right);
  dir = Vec3_Fmaf(dir, -g.z, up);

  return Vec3_Normalize(dir);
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
  const float flat = sqrtf(dir.x * dir.x + dir.y * dir.y);
  const float bearing = Degrees(atan2f(fabsf(dir.y), dir.x));
  const float elevation = Degrees(atan2f(dir.z, flat));

  // to a hundredth of a degree, so that the arcs' own edges are within them
  const float e = .01f;
  return bearing >= m->bearingMin - e && bearing <= m->bearingMax + e && elevation >= m->elevationMin - e && elevation <= m->elevationMax + e;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_MountChoose(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count, float range) {

  if (mount < 0 || mount >= a->numMounts) {
    return -1;
  }

  int32_t best = -1;
  float nearest = range;

  for (int32_t i = 0; i < count; i++) {
    const Vec3 offset = Vec3_Subtract(positions[i], a->mounts[mount].gun);
    const float distance = Vec3_Length(offset);

    if (distance < PM_GUNNER_RANGE_MIN || distance > nearest) {
      continue;
    }

    if (Pm_MountBears(a, mount, offset)) {
      best = i;
      nearest = distance;
    }
  }

  return best;
}

/**
 * @see bg_flight.h
 */
float Pm_GunnerSpread(float skill) {
  return Mixf(.035f, .01f, Clampf01(skill));
}

/**
 * @see bg_flight.h
 */
uint32_t Pm_GunnerReaction(float skill) {
  return (uint32_t) Mixf(1500.f, 350.f, Clampf01(skill));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_GunLead(const Vec3 origin, const Vec3 velocity, const Vec3 target, const Vec3 targetVelocity) {

  // the bullet's path, which leaves at its speed along the guns on top of the aircraft's velocity,
  // is a line in the world, its speed falling by its drag with each metre: so the time it takes to
  // fly a distance is (e^(drag s) - 1) / (drag speed), and the guns point where, added to the
  // aircraft's velocity, they send it along the line to where the target will be
  Vec3 path = Vec3_Normalize(Vec3_Subtract(target, origin)), guns = path;

  float t = 0.f;
  for (int32_t i = 0; i < 4; i++) {
    Vec3 meet = Vec3_Fmaf(target, t, targetVelocity);
    meet.z += .5f * PM_GRAVITY * t * t;

    const Vec3 line = Vec3_Subtract(meet, origin);
    const float distance = Vec3_Length(line);
    path = Vec3_Scale(line, 1.f / Maxf(distance, .001f));

    const float along = Vec3_Dot(path, velocity);
    const float speed = along + sqrtf(Maxf(0.f, along * along - Vec3_Dot(velocity, velocity) + PM_BULLET_SPEED * PM_BULLET_SPEED));

    guns = Vec3_Normalize(Vec3_Subtract(Vec3_Scale(path, speed), velocity));
    t = (expf(PM_BULLET_DRAG * distance) - 1.f) / (PM_BULLET_DRAG * Maxf(speed, 1.f));
  }

  return guns;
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
Vec3 Pm_WindAt(const Vec3 origin, float height) {

  if (wind.speed <= 0.f && wind.gust <= 0.f && wind.turbulence <= 0.f) {
    return Vec3_Zero();
  }

  const float yaw = Radians(wind.angle);
  const Vec3 dir = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
  const Vec3 side = MakeVec3(-dir.y, dir.x, 0.f);

  const float profile = powf(Clampf(height, PM_WIND_FLOOR, PM_WIND_CEILING) / PM_WIND_REFERENCE_HEIGHT, PM_WIND_EXPONENT);

  // the gusts and the eddies are a pattern in the air, which the wind carries along, and which
  // changes only slowly as it goes: where a point is in it is where it is in the moving air, and an
  // aircraft meets them as it flies through them, as often as its speed and their size have it
  const double seconds = fmod(windTime * .001, 100000.);
  const double along = (double) Vec3_Dot(origin, dir) - wind.speed * seconds;
  const double across = (double) Vec3_Dot(origin, side);

  float speed = wind.speed * profile;
  if (wind.gust > 0.f) {
    const double scale = 2. * M_PI / PM_WIND_GUST_SIZE;
    speed += wind.gust * profile * (float) Pm_WindPattern(along * scale, across * scale, seconds, PM_WIND_GUST_LIFE, 0.);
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

  if (error < -.35f || error > .4f) {
    return 0.f;
  }

  return 1.f - 4.f * error * error;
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
bool Pm_Ignition(const PMoveAircraft *aircraft, uint8_t buttons) {

  if (buttons & BUTTON_ENGINE_OFF) {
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
 * @see bg_flight.h
 */
float Pm_EngineOutput(const PMoveAircraft *a, const PMoveControls *controls, float altitude, float condition) {

  // an engine without a supercharger breathes thinner air as it climbs
  float altitudeFactor = Maxf(0.f, 1.13f * Pm_AirDensity(altitude) - .13f);

  // an over-compressed one holds its power to its full-throttle height, and breathes thinner air
  // above it
  if (a->fullThrottleHeight > 0.f) {
    const float height = Minf(altitude, a->fullThrottleHeight);
    altitudeFactor = Maxf(0.f, 1.13f * Pm_AirDensity(altitude - height) - .13f);
  }

  const float detonation = 1.f - PM_DETONATION_POWER_LOSS * Pm_Detonation(a, controls, altitude);

  return condition * controls->throttle * Pm_MixtureEfficiency(a, controls, altitude) * altitudeFactor * detonation;
}

/**
 * @see bg_flight.h
 */
float Pm_EngineRpm(const PMoveAircraft *a, bool running, float output, float speed) {

  const float air = Maxf(0.f, speed) / a->maxSpeed;

  if (!running) {
    return PM_RPM_WINDMILL * a->rpm * air;
  }

  const float idle = PM_RPM_IDLE * a->rpm, standing = PM_RPM_STATIC * a->rpm;

  return idle + (standing - idle) * output + (a->rpm - standing) * air * air;
}

/**
 * @return The inertia, in kilogram square metres, of the aircraft's engines and propellers, which
 * turn as one.
 */
static float Pm_EngineInertia(const PMoveAircraft *a) {

  switch (a->engine) {
    case PM_ENGINE_ROTARY:
      return PM_INERTIA_ROTARY * a->power;
    case PM_ENGINE_COUNTER_ROTARY:
      return PM_INERTIA_COUNTER_ROTARY * a->power;
    default:
      return PM_INERTIA_INLINE * a->power;
  }
}

/**
 * @return The torque, in newton metres, with which the propeller and the engine's friction resist
 * the engine turning at `omega`, in radians per second, at the airspeed, less a constant of the
 * airspeed's, which Pm_EngineSpool's difference of two loads cancels.
 */
static float Pm_EngineLoad(const PMoveAircraft *a, float omega, float speed) {

  const float rated = a->rpm * 2.f * (float) M_PI / 60.f;
  const float torque = a->power * 1000.f / rated;

  // the propeller's torque is k w (w - w0): it absorbs torque turning faster than w0, at which the
  // air alone would turn it, and drives the engine turning slower. At the aircraft's maximum speed,
  // it absorbs the engine's rated torque at its rated speed, and the air windmilling it overcomes
  // the engine's friction at PM_RPM_WINDMILL of it, which puts w0 there. Standing still, w0 is
  // nothing, and it absorbs the rated torque at PM_RPM_STATIC of its rated speed. Its blades stall
  // standing still, so that k is the less there, and it passes from the one to the other
  const float windmill = (PM_RPM_WINDMILL * PM_RPM_WINDMILL + PM_ENGINE_FRICTION) / (PM_RPM_WINDMILL + PM_ENGINE_FRICTION);
  const float air = Maxf(0.f, speed) / a->maxSpeed;

  const float standing = torque / (PM_RPM_STATIC * rated * PM_RPM_STATIC * rated);
  const float flying = torque / ((1.f - windmill) * rated * rated);
  const float k = Mixf(standing, flying, Minf(air, 1.f));
  const float w0 = windmill * rated * air;

  // k w (w - w0) is k (w - w0 / 2)^2, less that constant; mirrored below w0 / 2, where the air would
  // drive a slower propeller less, so that the engine always turns toward the speed it settles to
  const float slip = omega - .5f * w0;
  float load = k * slip * fabsf(slip);

  // the engine's friction and compression hold it still once it stops
  if (omega > 0.f) {
    load += torque * PM_ENGINE_FRICTION;
  }

  return load;
}

/**
 * @see bg_flight.h
 */
float Pm_EngineSpool(const PMoveAircraft *a, float rpm, bool running, float output, float speed, float dt) {

  const float settled = Pm_EngineRpm(a, running, output, speed);
  const float radians = 2.f * (float) M_PI / 60.f;

  // whatever holds the engine at the speed it settles to, its fuel or the air, is the load there,
  // and the difference from the load where it turns now accelerates it
  const float torque = Pm_EngineLoad(a, settled * radians, speed) - Pm_EngineLoad(a, rpm * radians, speed);
  const float next = rpm + torque / Pm_EngineInertia(a) * dt / radians;

  // it turns toward that speed, and not past it, where a long command's step would carry it
  return rpm < settled ? Minf(next, settled) : Maxf(next, settled);
}

/**
 * @see bg_flight.h
 */
PMoveControls Pm_Slump(const PMoveControls *held, const float dice[4]) {

  PMoveControls controls = *held;

  if (dice[0] < PM_SLUMP_FORWARD) {
    controls.elevator = -Mixf(PM_SLUMP_PUSH_MIN, PM_SLUMP_PUSH_MAX, dice[1]);
  } else {
    controls.elevator = Mixf(PM_SLUMP_PULL_MIN, PM_SLUMP_PULL_MAX, dice[1]);
  }

  controls.aileron = (2.f * dice[2] - 1.f) * PM_SLUMP_ROLL;
  controls.rudder = (2.f * dice[3] - 1.f) * PM_SLUMP_YAW;

  return controls;
}

/**
 * @see bg_flight.h
 */
void Pm_SlumpCreep(PMoveControls *controls, float dt) {
  controls->elevator = Maxf(PM_SLUMP_FLOOR, controls->elevator - PM_SLUMP_CREEP * dt);
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_BalloonSway(uint32_t time, float phase, Vec3 *angles) {

  const float t = time / 1000.f + phase;
  const float tau = 2.f * (float) M_PI;

  // it wanders slowly, about 16 m in two minutes, and swings on its tether in gusts, a few metres
  // every half minute, and heaves on the air a metre or so
  const Vec3 offset = {
    .x = 9.f * sinf(tau * t / 120.f) + 5.f * sinf(tau * t / 31.f + 1.3f) + 1.8f * sinf(tau * t / 9.7f),
    .y = 9.f * cosf(tau * t / 120.f + .7f) + 5.f * sinf(tau * t / 37.f + 2.6f) + 1.8f * sinf(tau * t / 11.3f + 4.f),
    .z = 1.2f * sinf(tau * t / 6.9f + .4f) + .5f * sinf(tau * t / 3.7f),
  };

  if (angles) {
    *angles = (Vec3) {
      .x = -4.f + 2.f * sinf(tau * t / 8.3f + 1.f), // nose up, as it lies to the wind, and pitching
      .y = 9.f * sinf(tau * t / 29.f + 3.f) + 3.f * sinf(tau * t / 7.1f), // veering with the wind
      .z = 3.f * sinf(tau * t / 10.9f + 2.f), // and rolling
    };
  }

  return offset;
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_BalloonTether(const Vec3 origin, const Vec3 angles) {

  Vec3 up;
  Vec3_Vectors(angles, NULL, NULL, &up);

  return Vec3_Fmaf(origin, -PM_BALLOON_TETHER_DEPTH, up);
}

/**
 * @see bg_flight.h
 */
float Pm_BalloonFall(float speed, float dt) {
  return Minf(PM_BALLOON_TERMINAL, speed + PM_GRAVITY * PM_BALLOON_GRAVITY * dt);
}


/**
 * @see bg_flight.h
 */
float Pm_BalloonClimb(uint32_t elapsed, float height) {
  return Minf(height, PM_BALLOON_CLEARANCE + PM_BALLOON_HAUL_SPEED * elapsed / 1000.f);
}

/**
 * @see bg_flight.h
 */
int32_t Pm_BalloonCredit(const float *harm, int32_t count) {

  int32_t credit = -1;
  float most = 0.f;

  for (int32_t i = 0; i < count; i++) {
    if (harm[i] > most) {
      most = harm[i];
      credit = i;
    }
  }

  return credit;
}
