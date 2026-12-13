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
 * standing still; the rest of its rated speed is the air driving the propeller at maximum speed.
 */
#define PM_RPM_IDLE .25f
#define PM_RPM_STATIC .7f

/**
 * @brief The aircraft. Their figures are each type's published maximum speed, climb, mass, wing
 * area and power where those are known; the stalling speeds, the rates of roll, pitch and yaw, the
 * never-exceed speeds, the engines' safe speeds and temperatures, the fuel and the g limits are
 * estimates. Their parts are measured from their models.
 */
static PMoveAircraft aircraft[] = {
  {
    // SPAD S.VII, Hispano-Suiza 8Aa, 110 kW (150 hp)
    .name = "spad7",
    .mass = 705.f,
    .wingArea = 17.85f,
    .bounds = { { { -3.f, -3.f, -1.3f } }, { { 3.f, 3.f, 1.2f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 110.f,
    .rpm = 1900.f,
    .rpmMax = 2100.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 100.f,
    .stallSpeed = 20.8f,
    .maxSpeed = 53.3f,
    .climbRate = 5.5f,
    .climbSpeed = 31.f,
    .vne = 100.f,
    .rollRate = 120.f,
    .pitchRate = 90.f,
    .yawRate = 35.f,
    .gLimit = 6.f,
    .crashSpeed = 4.f,
    .propellers = { { "propeller", { { 2.953f, 0.f, .129f } }, 1.f } },
    .numPropellers = 1,
    .guns = { { { 2.25f, -.12f, .45f } } },
    .numGuns = 1,
    .hitBoxes = {
      { { { .45f, -.35f, -.25f } }, { { 1.35f, .35f, .95f } } },
      { { { 1.75f, -.45f, -.55f } }, { { 2.95f, .45f, .5f } } },
      { { { -3.02f, -1.41f, -.2f } }, { { -2.4f, 1.41f, .25f } } },
      { { { -3.02f, -.12f, .25f } }, { { -2.45f, .12f, 1.22f } } },
      { { { .88f, 2.4f, .7f } }, { { 1.35f, 3.9f, 1.f } } },
      { { { .88f, -3.9f, .7f } }, { { 1.35f, -2.4f, 1.f } } },
      { { { -3.02f, -.45f, -.6f } }, { { 1.75f, .45f, .65f } } },
      { { { .88f, -3.9f, -.35f } }, { { 2.28f, 3.9f, 1.f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Fokker Dr.I, Oberursel Ur.II rotary, 82 kW (110 hp)
    .name = "dr1",
    .mass = 586.f,
    .wingArea = 18.7f,
    .bounds = { { { -2.85f, -2.85f, -1.45f } }, { { 2.85f, 2.85f, 1.45f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 82.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 72.f,
    .stallSpeed = 18.f,
    .maxSpeed = 51.4f,
    .climbRate = 5.7f,
    .climbSpeed = 28.f,
    .vne = 75.f,
    .rollRate = 150.f,
    .pitchRate = 110.f,
    .yawRate = 50.f,
    .gLimit = 6.f,
    .crashSpeed = 4.f,
    .propellers = { { "propeller", { { 2.834f, .003f, .073f } }, 1.f } },
    .numPropellers = 1,
    .guns = { { { 2.23f, .15f, .63f } }, { { 2.23f, -.15f, .63f } } },
    .numGuns = 2,
    .hitBoxes = {
      { { { .5f, -.34f, 0.f } }, { { 1.15f, .34f, 1.f } } },
      { { { 2.f, -.5f, -.45f } }, { { 2.85f, .5f, .55f } } },
      { { { -2.87f, -1.45f, -.21f } }, { { -2.3f, 1.45f, .2f } } },
      { { { -2.87f, -.1f, .2f } }, { { -2.3f, .1f, .9f } } },
      { { { .9f, 2.3f, 1.25f } }, { { 1.5f, 3.6f, 1.48f } } },
      { { { .9f, -3.6f, 1.25f } }, { { 1.5f, -2.3f, 1.48f } } },
      { { { -2.87f, -.4f, -.5f } }, { { 2.f, .4f, .6f } } },
      { { { .89f, -3.6f, -.63f } }, { { 2.34f, 3.6f, 1.48f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Fokker E.III, Oberursel U.I rotary, 75 kW (100 hp); it rolls by warping its wings, whose
    // outer panels are its ailerons' zones
    .name = "fokker-e3",
    .mass = 610.f,
    .wingArea = 16.f,
    .bounds = { { { -3.6f, -3.6f, -1.34f } }, { { 3.6f, 3.6f, 1.34f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 75.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 80.f,
    .stallSpeed = 22.f,
    .maxSpeed = 38.9f,
    .climbRate = 3.f,
    .climbSpeed = 28.f,
    .vne = 60.f,
    .rollRate = 70.f,
    .pitchRate = 90.f,
    .yawRate = 45.f,
    .gLimit = 5.f,
    .crashSpeed = 4.f,
    .propellers = { { "propeller", { { 3.504f, 0.f, .141f } }, 1.f } },
    .numPropellers = 1,
    .guns = { { { 3.16f, -.05f, .73f } } },
    .numGuns = 1,
    .hitBoxes = {
      { { { 1.43f, -.31f, -.21f } }, { { 2.f, .31f, .86f } } },
      { { { 3.04f, -.48f, -.32f } }, { { 3.39f, .48f, .63f } } },
      { { { -3.47f, -1.44f, .12f } }, { { -2.68f, 1.44f, .23f } } },
      { { { -3.59f, -.06f, -.13f } }, { { -2.74f, .06f, .85f } } },
      { { { .91f, 1.47f, .09f } }, { { 2.46f, 4.72f, .33f } } },
      { { { .91f, -4.72f, .09f } }, { { 2.46f, -1.47f, .33f } } },
      { { { -2.93f, -.52f, -.28f } }, { { 3.04f, .52f, .69f } } },
      { { { .91f, -4.72f, .09f } }, { { 2.69f, 4.72f, .33f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Albatros B.II, Mercedes D.II, 89 kW (120 hp); unarmed, its pilot in front, as its model
    // has him
    .name = "albatros",
    .mass = 1071.f,
    .wingArea = 41.9f,
    .bounds = { { { -3.8f, -3.8f, -1.54f } }, { { 3.8f, 3.8f, 1.54f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 89.f,
    .rpm = 1400.f,
    .rpmMax = 1550.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 120.f,
    .stallSpeed = 17.5f,
    .maxSpeed = 33.3f,
    .climbRate = 2.f,
    .climbSpeed = 25.f,
    .vne = 50.f,
    .rollRate = 60.f,
    .pitchRate = 60.f,
    .yawRate = 30.f,
    .gLimit = 4.5f,
    .crashSpeed = 3.5f,
    .propellers = { { "propeller", { { 3.745f, 0.f, .213f } }, 1.f } },
    .numPropellers = 1,
    .numGuns = 0,
    .hitBoxes = {
      { { { 1.586f, -.32f, -.146f } }, { { 2.286f, .32f, .958f } } },
      { { { 2.55f, -.463f, -.377f } }, { { 3.714f, .463f, .899f } } },
      { { { -3.81f, -1.678f, .014f } }, { { -3.085f, 1.678f, .394f } } },
      { { { -3.824f, -.19f, -.014f } }, { { -3.24f, .19f, 1.285f } } },
      { { { .789f, 3.656f, 1.349f } }, { { 1.472f, 6.382f, 1.437f } } },
      { { { .789f, -6.382f, 1.349f } }, { { 1.472f, -3.656f, 1.437f } } },
      { { { -3.24f, -.48f, -.446f } }, { { 2.55f, .48f, .714f } } },
      { { { .789f, -6.382f, -.48f } }, { { 2.597f, 6.382f, 1.535f } } },
      { { { -3.085f, -1.569f, .179f } }, { { -.321f, 1.569f, .229f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 9,
  },
};

/**
 * @see bg_flight.h
 */
void Pm_ProjectileMove(Vec3 *origin, Vec3 *velocity, float drag, float seconds) {

  const int32_t steps = (int32_t) ceilf(seconds / .005f);

  for (int32_t i = 0; i < steps; i++) {
    const float dt = seconds / steps;

    *velocity = Vec3_Scale(*velocity, 1.f / (1.f + drag * Vec3_Length(*velocity) * dt));
    velocity->z -= PM_GRAVITY * dt;

    *origin = Vec3_Fmaf(*origin, dt, *velocity);
  }
}

/**
 * @see bg_flight.h
 */
float Pm_Thrust(const PMoveAircraft *aircraft, float output, float speed) {

  const float power = PM_PROPELLER_EFFICIENCY * aircraft->power * 1000.f * output;

  if (speed < aircraft->maxSpeed) {
    return power * (2.f - speed / aircraft->maxSpeed) / aircraft->maxSpeed;
  }

  return power / speed;
}

/**
 * @brief Adds the point to the aircraft's extremities, unless it is one already.
 */
static void Pm_AddExtremity(PMoveAircraft *a, const Vec3 point) {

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
 * of its propellers' hubs, is from its middle; and its extremities: its hubs, and the corners at its
 * wingtips, its nose and its tail.
 */
static void Pm_InitAircraftReach(PMoveAircraft *a) {

  float span = 0.f, nose = 0.f, tail = 0.f;

  a->radius = 0.f;
  a->numExtremities = 0;

  for (int32_t i = 0; i < a->numPropellers; i++) {
    a->radius = Maxf(a->radius, Vec3_Length(a->propellers[i].hub));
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
 * @brief Solves the aircraft's coefficients from its spec sheet. Its stalling speed sets its
 * maximum lift. Its drag is solved so that, at full power at sea level, thrust meets drag at its
 * maximum speed, and the power to spare at its best climbing speed lifts it at its best climb.
 */
static void Pm_InitAircraft(PMoveAircraft *a) {

  const float weight = a->mass * PM_GRAVITY;
  const float area = a->wingArea;

  a->liftMax = 2.f * weight / (PM_AIR_DENSITY * area * a->stallSpeed * a->stallSpeed);
  a->stallAngle = a->liftMax / PM_LIFT_SLOPE;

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
const PMoveAircraft *Pm_Aircraft(int32_t index) {
  static bool initialized;

  if (!initialized) {
    for (size_t i = 0; i < lengthof(aircraft); i++) {
      Pm_InitAircraft(&aircraft[i]);
    }
    initialized = true;
  }

  if (index < 0 || index >= (int32_t) lengthof(aircraft)) {
    index = 0;
  }

  return &aircraft[index];
}

/**
 * @see bg_flight.h
 */
int32_t Pm_AircraftIndex(const char *name) {

  for (size_t i = 0; i < lengthof(aircraft); i++) {
    if (name && !Str_CaseCompare(aircraft[i].name, name)) {
      return (int32_t) i;
    }
  }

  return 0;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_NumAircraft(void) {
  return lengthof(aircraft);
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
 * @return The deflection, from -1 to 1, as a signed byte.
 */
static uint32_t Pm_PackDeflection(float deflection) {
  return (uint8_t) (int8_t) lroundf(Clampf(deflection, -1.f, 1.f) * INT8_MAX);
}

/**
 * @return The signed byte as a deflection, from -1 to 1.
 */
static float Pm_UnpackDeflection(uint32_t byte) {
  return Clampf((int8_t) (uint8_t) byte / (float) INT8_MAX, -1.f, 1.f);
}

/**
 * @see bg_flight.h
 */
uint32_t Pm_PackAircraftData(const PMoveControls *controls, float rpm) {

  const uint32_t speed = (uint32_t) Clampf(lroundf(rpm / 10.f), 0.f, UINT8_MAX);

  return Pm_PackDeflection(controls->elevator) |
         Pm_PackDeflection(controls->aileron) << 8 |
         Pm_PackDeflection(controls->rudder) << 16 |
         speed << 24;
}

/**
 * @see bg_flight.h
 */
void Pm_UnpackAircraftData(uint32_t data, PMoveControls *controls, float *rpm) {

  controls->elevator = Pm_UnpackDeflection(data & 0xff);
  controls->aileron = Pm_UnpackDeflection((data >> 8) & 0xff);
  controls->rudder = Pm_UnpackDeflection((data >> 16) & 0xff);

  *rpm = (data >> 24) * 10.f;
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
float Pm_IdealMixture(float altitude) {
  return .2f + .7f * Pm_AirDensity(altitude);
}

/**
 * @see bg_flight.h
 */
float Pm_MixtureEfficiency(float mixture, float altitude) {

  const float error = mixture - Pm_IdealMixture(altitude);

  if (error < -.35f || error > .4f) {
    return 0.f;
  }

  return 1.f - 4.f * error * error;
}

/**
 * @see bg_flight.h
 */
float Pm_EngineOutput(const PMoveControls *controls, float altitude, float condition) {

  // an engine without a supercharger breathes thinner air as it climbs
  const float altitudeFactor = Maxf(0.f, 1.13f * Pm_AirDensity(altitude) - .13f);

  return condition * controls->throttle * Pm_MixtureEfficiency(controls->mixture, altitude) * altitudeFactor;
}

/**
 * @see bg_flight.h
 */
float Pm_EngineRpm(const PMoveAircraft *a, bool running, float output, float speed) {

  const float idle = PM_RPM_IDLE * a->rpm, standing = PM_RPM_STATIC * a->rpm;
  const float windmill = (a->rpm - standing) / a->maxSpeed * Maxf(0.f, speed);

  return (running ? idle + (standing - idle) * output : 0.f) + windmill;
}
