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

#include "tests.h"

#include <Objectively/Data.h>
#include <Objectively/JSONContext.h>

#include "bg_aircraft.h"
#include "bg_flight.h"
#include "cg_parts.h"

Quetoo quetoo;

/**
 * @file
 * @brief Flight tests of the aces aircraft: each flies as its spec sheet says, in open air.
 *
 * The flight model is fitted to each aircraft's maximum speed, climb and stalling speed, so these
 * fly it, by simple autopilots, and measure them. The rest are what flying it should feel like: a
 * loop from a shallow dive, a stall that the aircraft can not hang on its propeller through, the
 * roll it is rated for, a hands-off flight that stays level, and a control surface shot away.
 */

#define TEST_MSEC 8

/**
 * @brief An aircraft in flight, its controls, the buttons its pilot holds, and its statistics.
 */
typedef struct {
  const PMoveAircraft *aircraft;
  PMove pm;
  PMoveControls controls;
  uint8_t buttons;
  int16_t stats[MAX_STATS];
  float integral;
  float trim;
} Test_Flight;

/**
 * @brief Open air: nothing to strike.
 */
static CollisionTrace Test_Trace(const Vec3 start, const Vec3 end, const Box3 bounds) {
  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @brief A field: nothing but the ground at z = 0. A box that starts in the ground starts solid, as
 * the engine's trace reports it.
 */
static CollisionTrace Test_TraceField(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };

  const float from = start.z + bounds.mins.z;
  const float to = end.z + bounds.mins.z;

  if (from < -.001f) {
    trace.startSolid = true;
    trace.allSolid = to < -.001f;
    trace.fraction = 0.f;
    trace.end = start;
    trace.plane.normal = Vec3_Up();
  } else if (to < 0.f && to < from) {
    trace.fraction = from / (from - to);
    trace.end = Vec3_Mix(start, end, trace.fraction);
    trace.plane.normal = Vec3_Up();
  }

  return trace;
}

/**
 * @return The aircraft of the name, which must exist.
 */
static const PMoveAircraft *Test_Aircraft(const char *name) {

  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex(name));
  ck_assert_str_eq(a->name, name);

  return a;
}

/**
 * @brief Puts the aircraft in the air at the speed, along its nose.
 */
static void Test_Launch(Test_Flight *t, int32_t index, float speed, float pitch, float altitude) {

  memset(t, 0, sizeof(*t));

  t->aircraft = Pm_Aircraft(index);

  t->stats[STAT_AIRCRAFT] = index;
  t->stats[STAT_ENGINE_POWER] = 1000;
  t->stats[STAT_ELEVATOR] = 1000;
  t->stats[STAT_AILERONS] = 1000;
  t->stats[STAT_RUDDER] = 1000;
  t->stats[STAT_HEALTH] = (int16_t) PM_PILOT_HEALTH;

  t->pm.s.type = PM_NORMAL;
  t->pm.s.params.gravity = PM_GRAVITY;
  t->pm.s.origin = MakeVec3(0.f, 0.f, altitude);
  t->pm.s.viewAngles = MakeVec3(pitch, 0.f, 0.f);

  Vec3 forward;
  Vec3_Vectors(t->pm.s.viewAngles, &forward, NULL, NULL);
  t->pm.s.velocity = Vec3_Scale(forward, speed);

  t->pm.Trace = Test_Trace;
  t->pm.stats = t->stats;

  t->controls = (PMoveControls) {
    .throttle = 1.f,
    .radiator = 1.f,
    .mixture = Pm_IdealMixture(t->aircraft, altitude),
  };
}

/**
 * @brief Flies one command.
 */
static void Test_Step(Test_Flight *t) {

  t->pm.cmd = (PMoveCmd) { .msec = TEST_MSEC, .buttons = t->buttons };
  Pm_EncodeControls(&t->controls, &t->pm.cmd);

  Pm_Move(&t->pm);
}

/**
 * @return The aircraft's speed.
 */
static float Test_Speed(const Test_Flight *t) {
  return Vec3_Length(t->pm.s.velocity);
}

/**
 * @brief Holds the wings level with the ailerons.
 */
static void Test_HoldWings(Test_Flight *t) {
  t->controls.aileron = Clampf(-.03f * t->pm.s.viewAngles.z, -1.f, 1.f);
}

/**
 * @brief Holds the altitude with the elevator.
 */
static void Test_HoldAltitude(Test_Flight *t, float altitude) {

  // an aircraft turns by inertia, which a pilot leads with the climb rate rather than the height, and
  // trims out the steady sink of with an integral
  const float error = altitude - t->pm.s.origin.z;
  t->trim = Clampf(t->trim + .006f * error * TEST_MSEC / 1000.f, -.5f, .5f);

  t->controls.elevator = Clampf(.03f * error - .08f * t->pm.s.velocity.z + t->trim, -1.f, 1.f);
  Test_HoldWings(t);
}

/**
 * @brief Holds the airspeed as a pilot does: climbing more steeply to slow and less to speed up,
 * and flying the climb with the elevator.
 */
static void Test_HoldSpeed(Test_Flight *t, float speed) {

  const float dt = TEST_MSEC / 1000.f;

  const float error = Test_Speed(t) - speed;
  t->integral = Clampf(t->integral + error * dt, -20.f, 20.f);

  const float climb = Clampf(.03f * error + .01f * t->integral, -.3f, .6f);
  const float path = asinf(Clampf(t->pm.s.velocity.z / Maxf(Test_Speed(t), 1.f), -1.f, 1.f));

  t->trim = Clampf(t->trim + (climb - path) * dt, -1.f, 1.f);

  t->controls.elevator = Clampf(t->trim + 2.f * (climb - path), -1.f, 1.f);
  Test_HoldWings(t);
}

/**
 * @brief Flown level at full throttle, each aircraft reaches its maximum speed.
 */
START_TEST(check_Aces_MaxSpeed) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, .8f * Pm_Aircraft(i)->maxSpeed, 0.f, 0.f);

    for (int32_t j = 0; j < 120 * 1000 / TEST_MSEC; j++) {
      Test_HoldAltitude(&t, 0.f);
      Test_Step(&t);
    }

    const float speed = Test_Speed(&t);
    printf("%s: maximum speed %.1f m/s, rated %.1f m/s\n", t.aircraft->name, speed, t.aircraft->maxSpeed);

    ck_assert_float_eq_tol(speed, t.aircraft->maxSpeed, .05f * t.aircraft->maxSpeed);
  }
} END_TEST

/**
 * @brief Held at its best climbing speed at full throttle, each aircraft climbs at its best rate.
 */
START_TEST(check_Aces_ClimbRate) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, Pm_Aircraft(i)->climbSpeed, 0.f, 0.f);

    for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {
      Test_HoldSpeed(&t, t.aircraft->climbSpeed);
      Test_Step(&t);
    }

    const float start = t.pm.s.origin.z;

    for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC; j++) {
      Test_HoldSpeed(&t, t.aircraft->climbSpeed);
      Test_Step(&t);
    }

    const float rate = (t.pm.s.origin.z - start) / 10.f;
    printf("%s: climb %.2f m/s at %.1f m/s, rated %.2f m/s\n", t.aircraft->name, rate, Test_Speed(&t), t.aircraft->climbRate);

    ck_assert_float_eq_tol(rate, t.aircraft->climbRate, .15f * t.aircraft->climbRate);
  }
} END_TEST

/**
 * @brief Slowed, power off, while it holds its altitude, each aircraft sinks at its stalling speed.
 */
START_TEST(check_Aces_StallSpeed) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, 1.5f * Pm_Aircraft(i)->stallSpeed, 0.f, 500.f);
    t.controls.throttle = 0.f;

    float speed = 0.f;
    for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC; j++) {
      Test_HoldAltitude(&t, 500.f);
      Test_Step(&t);

      // not in the first moments, while the nose, which turns by inertia, comes up to the angle
      // that holds the altitude from the zero that it was launched at
      if (j > 3000 / TEST_MSEC && t.pm.s.velocity.z < -2.f) {
        speed = Test_Speed(&t);
        break;
      }
    }

    // the stall comes at the same dynamic pressure at any altitude, so a higher true airspeed
    const float stallSpeed = t.aircraft->stallSpeed / sqrtf(Pm_AirDensity(500.f));
    printf("%s: stalls at %.1f m/s, rated %.1f m/s\n", t.aircraft->name, speed, stallSpeed);

    ck_assert_float_eq_tol(speed, stallSpeed, .1f * stallSpeed);
  }
} END_TEST

/**
 * @brief Each aircraft built for 4 g or more loops with the stick held back, short of the stall,
 * from its maximum speed in level flight, or, if it is weak, from two and a half times its
 * stalling speed, to which its pilot dives first. A heavy bomber does not loop.
 */
START_TEST(check_Aces_Loop) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->gLimit < 4.f) {
      continue;
    }

    Test_Flight t;
    Test_Launch(&t, i, Maxf(a->maxSpeed, 2.5f * a->stallSpeed), 0.f, 1000.f);
    t.controls.elevator = .7f;

    float travel = 0.f, last = 0.f, slowest = FLT_MAX;
    int32_t j;
    for (j = 0; j < 30 * 1000 / TEST_MSEC && travel < 360.f; j++) {
      Test_Step(&t);

      Vec3 forward;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);

      const float pitch = Degrees(atan2f(forward.z, forward.x));
      travel += fmodf(pitch - last + 540.f, 360.f) - 180.f;
      last = pitch;

      slowest = Minf(slowest, Test_Speed(&t));
    }

    printf("%s: loops %.0f degrees in %.1f s, at %.1f m/s at the slowest\n", t.aircraft->name, travel, j * TEST_MSEC / 1000.f, slowest);

    ck_assert(travel >= 360.f);
    ck_assert(!(t.pm.s.flags & PMF_STALLED));
  }
} END_TEST

/**
 * @return The load factor, in g, that the wing pulls through the step, from the change in velocity.
 */
static float Test_LoadFactor(const Test_Flight *t, const Vec3 previousVelocity) {

  const Vec3 acceleration = Vec3_Scale(Vec3_Subtract(t->pm.s.velocity, previousVelocity), 1000.f / TEST_MSEC);

  Vec3 up;
  Vec3_Vectors(t->pm.s.viewAngles, NULL, NULL, &up);

  return Vec3_Dot(Vec3_Add(acceleration, MakeVec3(0.f, 0.f, PM_GRAVITY)), up) / PM_GRAVITY;
}

/**
 * @brief Pulled fully back at cruise, or below the speed at which it would pull its g limit first,
 * each aircraft turns harder, for a moment, than its wing can hold, and then stalls.
 */
START_TEST(check_Aces_SnapPull) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, Minf(.85f * a->maxSpeed, .9f * a->stallSpeed * sqrtf(a->gLimit)), 0.f, 1000.f);
    t.controls.elevator = 1.f;

    const float speed = Test_Speed(&t);
    const float sustained = .5f * PM_AIR_DENSITY * Pm_AirDensity(1000.f) * speed * speed * t.aircraft->wingArea * t.aircraft->liftMax / (t.aircraft->mass * PM_GRAVITY);

    float peak = 0.f;
    int32_t j;
    for (j = 0; j < 2 * 1000 / TEST_MSEC && !(t.pm.s.flags & PMF_STALLED); j++) {
      const Vec3 velocity = t.pm.s.velocity;
      Test_Step(&t);
      peak = Maxf(peak, Test_LoadFactor(&t, velocity));
    }

    printf("%s: snaps to %.1f g, past the %.1f g its wing holds, and stalls in %.2f s\n", t.aircraft->name, peak, sustained, j * TEST_MSEC / 1000.f);

    ck_assert(peak > 1.05f * sustained);
    ck_assert(t.pm.s.flags & PMF_STALLED);
  }
} END_TEST

/**
 * @brief Held fully back with the rudder over, each aircraft stalls and spins, falling as it turns.
 * The rudder held against the spin stops it, and the stick eased forward then unstalls the wing.
 */
START_TEST(check_Aces_Spin) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, .85f * Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);
    t.controls.elevator = 1.f;
    t.controls.rudder = .5f;

    // a fast aircraft bleeds its speed for longer before it stalls
    for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC && !(t.pm.s.flags & PMF_SPINNING); j++) {
      Test_Step(&t);
    }

    ck_assert(t.pm.s.flags & PMF_SPINNING);

    for (int32_t j = 0; j < 3 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    // developed, it turns about its flight path, which its heading shows only once that is vertical
    const float altitude = t.pm.s.origin.z;

    Vec3 right;
    Vec3_Vectors(t.pm.s.viewAngles, NULL, &right, NULL);

    float turned = 0.f;
    for (int32_t j = 0; j < 3 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);

      Vec3 r;
      Vec3_Vectors(t.pm.s.viewAngles, NULL, &r, NULL);

      const Vec3 dir = Vec3_Normalize(t.pm.s.velocity);
      turned += fabsf(Degrees(atan2f(Vec3_Dot(Vec3_Cross(right, r), dir), Vec3_Dot(right, r))));
      right = r;
    }

    const float sink = (altitude - t.pm.s.origin.z) / 3.f;

    // opposite rudder until it stops turning, and then the stick forward
    t.controls.rudder = (t.pm.s.flags & PMF_SPIN_RIGHT) ? -1.f : 1.f;

    int32_t j;
    for (j = 0; j < 5 * 1000 / TEST_MSEC && (t.pm.s.flags & PMF_SPINNING); j++) {
      Test_Step(&t);
    }

    t.controls.rudder = 0.f;
    t.controls.elevator = -.5f;

    int32_t k;
    for (k = 0; k < 5 * 1000 / TEST_MSEC && (t.pm.s.flags & PMF_STALLED); k++) {
      Test_Step(&t);
    }

    printf("%s: spins %.0f degrees in 3 s, sinking %.0f m/s; stops in %.1f s, and unstalls in %.1f s\n",
           t.aircraft->name, turned, sink, j * TEST_MSEC / 1000.f, k * TEST_MSEC / 1000.f);

    ck_assert(turned > 270.f);
    ck_assert(sink > 15.f);
    ck_assert(!(t.pm.s.flags & PMF_SPINNING));
    ck_assert(!(t.pm.s.flags & PMF_STALLED));
  }
} END_TEST

/**
 * @brief Each aircraft's wing stalls if it is pulled past its stalling angle in pulses, each shorter
 * than a stall takes to come on, eased below it only for a moment between them: the nose has
 * inertia, and does not come down in a moment, so pulsing the stick can not hold the pull short of
 * the stall for longer than a steady one.
 */
START_TEST(check_Aces_PulsedPullStalls) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, 1.4f * Pm_Aircraft(i)->stallSpeed, 0.f, 1500.f);

    int32_t above = 0, j;
    bool easing = false;
    for (j = 0; j < 6 * 1000 / TEST_MSEC && !(t.pm.s.flags & PMF_STALLED); j++) {

      Vec3 forward, up;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, &up);
      const float alpha = atan2f(-Vec3_Dot(t.pm.s.velocity, up), Vec3_Dot(t.pm.s.velocity, forward));

      // pull until the wing has been past its stalling angle for 280 ms, and then ease it below
      if (easing) {
        easing = alpha > t.aircraft->stallAngle;
      } else if (alpha > t.aircraft->stallAngle) {
        above += TEST_MSEC;
        easing = above >= 280;
      }
      if (!easing && above >= 280) {
        above = 0;
      }

      t.controls.elevator = easing ? -1.f : 1.f;
      Test_Step(&t);
    }

    printf("%s: pulsed past its stalling angle, stalls in %.1f s\n", t.aircraft->name, j * TEST_MSEC / 1000.f);
    ck_assert(t.pm.s.flags & PMF_STALLED);
  }
} END_TEST

/**
 * @brief Each aircraft's guns converge on its nose's line, PM_GUN_CONVERGENCE ahead, whatever its
 * attitude: a bullet fired from each muzzle along its direction reaches that point.
 */
START_TEST(check_Aces_GunsConverge) {

  const Vec3 angles = MakeVec3(-20.f, 75.f, 30.f);

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  const Vec3 convergence = Vec3_Scale(forward, PM_GUN_CONVERGENCE);

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t j = 0; j < a->numGuns; j++) {
      const Vec3 g = a->guns[j];
      const Vec3 muzzle = Vec3_Fmaf(Vec3_Fmaf(Vec3_Scale(forward, g.x), -g.y, right), g.z, up);

      const Vec3 dir = Pm_GunDirection(a, j, forward, right, up);
      ck_assert_float_eq_tol(Vec3_Length(dir), 1.f, 1e-5f);

      const Vec3 reached = Vec3_Fmaf(muzzle, Vec3_Distance(muzzle, convergence), dir);
      ck_assert_float_lt(Vec3_Distance(reached, convergence), .01f);
    }
  }
} END_TEST

/**
 * @brief Held straight up, each aircraft can not hang on its propeller: it slows until its controls
 * no longer hold it, and stalls; and, if it is built for 4 g or more, its nose falls through the
 * horizon. A heavy bomber slides back on its tail.
 */
START_TEST(check_Aces_StallsInAClimb) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, Pm_Aircraft(i)->maxSpeed, -89.f, 1000.f);

    float slowest = FLT_MAX, lowest = FLT_MAX;
    for (int32_t j = 0; j < 30 * 1000 / TEST_MSEC; j++) {

      Vec3 forward;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);

      // pull the nose back up as it falls forward, and push it as it falls back
      t.controls.elevator = Clampf(5.f * forward.x, -1.f, 1.f);
      Test_Step(&t);

      slowest = Minf(slowest, Test_Speed(&t));
      lowest = Minf(lowest, forward.z);
    }

    printf("%s: slows to %.1f m/s held straight up, the nose falling to %.0f degrees\n", t.aircraft->name, slowest, Degrees(asinf(lowest)));

    ck_assert_float_lt(slowest, .5f * t.aircraft->stallSpeed);
    if (t.aircraft->gLimit >= 4.f) {
      ck_assert_float_lt(lowest, -.25f);
    }
  }
} END_TEST

/**
 * @brief Each aircraft rolls through 360 degrees about as fast as it is rated to, about its own
 * nose: its Euler roll, which a slow roller's falling nose mixes with its yaw, would overstate it.
 */
START_TEST(check_Aces_RollRate) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);
    t.controls.aileron = 1.f;

    Vec3 right;
    Vec3_Vectors(t.pm.s.viewAngles, NULL, &right, NULL);

    float travel = 0.f;
    int32_t j;
    const int32_t steps = (int32_t) (Maxf(10.f, 2.f * 360.f / t.aircraft->rollRate) * 1000 / TEST_MSEC);
    for (j = 0; j < steps && travel < 360.f; j++) {
      Test_Step(&t);

      Vec3 f, r;
      Vec3_Vectors(t.pm.s.viewAngles, &f, &r, NULL);

      // the turn of the right wing about the nose, this step
      travel += Degrees(atan2f(Vec3_Dot(Vec3_Cross(right, r), f), Vec3_Dot(right, r)));
      right = r;
    }

    const float seconds = j * TEST_MSEC / 1000.f;
    printf("%s: rolls 360 degrees in %.2f s, rated %.2f s\n", t.aircraft->name, seconds, 360.f / t.aircraft->rollRate);

    ck_assert_float_eq_tol(seconds, 360.f / t.aircraft->rollRate, .25f * 360.f / t.aircraft->rollRate);
  }
} END_TEST

/**
 * @brief With the rudder fully over and the wings held level, each aircraft skids its nose well
 * off its path and turns flat, slowly.
 */
START_TEST(check_Aces_Rudder) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, .85f * Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);
    t.controls.rudder = 1.f;

    float slip = 0.f;
    for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
      Test_HoldAltitude(&t, 1000.f);
      Test_Step(&t);

      Vec3 forward, right;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, &right, NULL);
      slip = Maxf(slip, -Degrees(atan2f(Vec3_Dot(t.pm.s.velocity, right), Vec3_Dot(t.pm.s.velocity, forward))));
    }

    const float heading = Degrees(atan2f(t.pm.s.velocity.y, t.pm.s.velocity.x));
    printf("%s: full rudder for 5 s slips %.1f degrees and turns %.0f degrees\n", t.aircraft->name, slip, -heading);

    ck_assert(slip > 10.f);
    ck_assert(-heading > 25.f);
  }
} END_TEST

/**
 * @brief Hands off, each aircraft keeps its wings level.
 */
START_TEST(check_Aces_HandsOff) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, .85f * Pm_Aircraft(i)->maxSpeed, 0.f, 500.f);
    t.controls.throttle = .8f;

    float roll = 0.f;
    for (int32_t j = 0; j < 30 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
      roll = Maxf(roll, fabsf(t.pm.s.viewAngles.z));
    }

    printf("%s: hands off for 30 s, rolls %.2f degrees at most\n", t.aircraft->name, roll);

    ck_assert_float_lt(roll, 5.f);
  }
} END_TEST

/**
 * @brief With its elevator shot away, the stick does not pitch the aircraft.
 */
START_TEST(check_Aces_ElevatorShotAway) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight neutral, pulled;
    Test_Launch(&neutral, i, Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);
    Test_Launch(&pulled, i, Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);

    neutral.stats[STAT_ELEVATOR] = pulled.stats[STAT_ELEVATOR] = 0;
    pulled.controls.elevator = 1.f;

    for (int32_t j = 0; j < 3 * 1000 / TEST_MSEC; j++) {
      Test_Step(&neutral);
      Test_Step(&pulled);
    }

    ck_assert_float_eq_tol(pulled.pm.s.viewAngles.x, neutral.pm.s.viewAngles.x, .01f);
  }
} END_TEST

/**
 * @brief At full throttle, each engine turns at its rated speed at the aircraft's maximum speed,
 * and overspeeds in a dive.
 */
START_TEST(check_Aces_EngineOverspeeds) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_float_eq_tol(Pm_EngineRpm(a, true, 1.f, a->maxSpeed), a->rpm, 1.f);
    ck_assert_float_gt(Pm_EngineRpm(a, true, 1.f, a->vne), a->rpmMax);
    ck_assert_float_lt(Pm_EngineRpm(a, true, .5f, a->vne), a->rpmMax);
  }
} END_TEST

/**
 * @brief The controls survive the command they travel in.
 */
START_TEST(check_Aces_Controls) {

  const PMoveControls controls = {
    .elevator = -.5f,
    .aileron = .25f,
    .rudder = -1.f,
    .throttle = .75f,
    .radiator = .4f,
    .mixture = .9f,
    .flaps = 1.f,
  };

  PMoveCmd cmd = { 0 };
  Pm_EncodeControls(&controls, &cmd);

  const PMoveControls decoded = Pm_Controls(&cmd);

  ck_assert_float_eq_tol(decoded.elevator, controls.elevator, .001f);
  ck_assert_float_eq_tol(decoded.aileron, controls.aileron, .001f);
  ck_assert_float_eq_tol(decoded.rudder, controls.rudder, .001f);
  ck_assert_float_eq_tol(decoded.throttle, controls.throttle, .001f);
  ck_assert_float_eq_tol(decoded.radiator, controls.radiator, .005f);
  ck_assert_float_eq_tol(decoded.mixture, controls.mixture, .001f);
  ck_assert_float_eq_tol(decoded.flaps, controls.flaps, .005f);
} END_TEST

/**
 * @brief Sets the aircraft down on a field, at the speed, the sink and the roll, and reports whether
 * it crashed.
 */
static bool Test_Landing(int32_t index, float sink, float roll) {

  Test_Flight t;
  Test_Launch(&t, index, 0.f, 0.f, 0.f);

  t.pm.Trace = Test_TraceField;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.origin.z = -t.aircraft->bounds.mins.z + .5f;
  t.pm.s.viewAngles = MakeVec3(-5.f, 0.f, roll);
  t.pm.s.velocity = MakeVec3(1.2f * t.aircraft->stallSpeed, 0.f, -sink);
  t.controls.throttle = 0.f;

  for (int32_t j = 0; j < 1000 / TEST_MSEC; j++) {
    Test_Step(&t);
  }

  return t.pm.s.flags & PMF_CRASHED;
}

/**
 * @brief A landing wings level, gently, survives; one too hard, or banked, crashes.
 */
START_TEST(check_Aces_Landing) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert(!Test_Landing(i, .5f * a->crashSpeed, 0.f));
    ck_assert(Test_Landing(i, 2.f * a->crashSpeed, 0.f));
    ck_assert(Test_Landing(i, .5f * a->crashSpeed, 45.f));
  }
} END_TEST

/**
 * @brief What a wreck did, flown by `Pm_FlyWreck` from a slump to the ground, or to the cap.
 */
typedef struct {
  bool grounded;
  float seconds;
  float angle;
  float speed;
  float spun;
  float turned;
  float elevator;
} Test_WreckResult;

/**
 * @return A number in [0, 1), from a generator that every run of the tests shares.
 */
static float Test_Dice(uint32_t *seed) {
  *seed = *seed * 1664525u + 1013904223u;
  return (float) (*seed >> 8) / (float) (1 << 24);
}

/**
 * @brief Flies the aircraft from the state, slumps its pilot's stick, and flies on as the game flies
 * a wreck, until it meets the ground, or the cap passes.
 */
static Test_WreckResult Test_Wreck(int32_t index, float speed, float pitch, float bank, float altitude, int32_t lost, uint32_t *seed) {

  Test_Flight t;
  Test_Launch(&t, index, speed, pitch, altitude);

  t.pm.Trace = Test_TraceField;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.viewAngles.z = bank;

  if (lost & PM_LOST_ELEVATOR) {
    t.stats[STAT_ELEVATOR] = 0;
  }
  if (lost & PM_LOST_AILERONS) {
    t.stats[STAT_AILERONS] = 0;
  }
  if (lost & PM_LOST_RUDDER) {
    t.stats[STAT_RUDDER] = 0;
  }

  Vec3 forward;
  Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
  t.pm.s.velocity = Vec3_Scale(forward, speed);

  float dice[4];
  for (int32_t i = 0; i < 4; i++) {
    dice[i] = Test_Dice(seed);
  }

  PMoveControls controls = Pm_Slump(&t.controls, dice);

  Test_WreckResult r = { 0 };
  const float dt = TEST_MSEC / 1000.f;

  while (r.seconds * 1000.f < PM_SLUMP_LIMIT) {
    const Vec3 velocity = t.pm.s.velocity;
    const float yaw = t.pm.s.viewAngles.y;

    Pm_FlyWreck(&t.pm, &controls, 0, dt);
    Pm_SlumpCreep(&controls, dt);

    r.seconds += dt;
    r.turned += fabsf(ClampEuler(t.pm.s.viewAngles.y - yaw + 180.f) - 180.f);

    if (t.pm.s.flags & PMF_SPINNING) {
      r.spun += dt;
    }

    if (t.pm.s.flags & (PMF_CRASHED | PMF_ON_GROUND)) {
      r.grounded = true;
      r.speed = Vec3_Length(velocity);
      r.angle = Degrees(asinf(Clampf(-velocity.z / Maxf(r.speed, 1.f), -1.f, 1.f)));
      break;
    }
  }

  r.elevator = controls.elevator;
  return r;
}

/**
 * @brief A kite balloon sways within a few tens of metres of where it hangs, and its sway differs by
 * phase; a burning one falls no faster than its terminal speed; the pilot who did it the most harm is
 * credited with downing it.
 */
START_TEST(check_Aces_Balloon) {

  float most = 0.f;
  bool differs = false;

  for (uint32_t t = 0; t < 600000; t += 500) {
    Vec3 angles, other;
    const Vec3 offset = Pm_BalloonSway(t, 0.f, &angles);
    const Vec3 offset2 = Pm_BalloonSway(t, 77.f, &other);

    most = Maxf(most, Vec3_Length(offset));
    ck_assert(fabsf(angles.y) < 15.f && fabsf(angles.z) < 5.f);
    differs |= !Vec3_Equal(offset, offset2);
  }

  ck_assert(most > 5.f && most < 40.f);
  ck_assert(differs);

  float speed = 0.f;
  for (int32_t i = 0; i < 4000; i++) {
    const float next = Pm_BalloonFall(speed, .025f);
    ck_assert(next >= speed && next <= PM_BALLOON_TERMINAL);
    speed = next;
  }
  ck_assert_float_eq(speed, PM_BALLOON_TERMINAL);

  const float harm[4] = { 10.f, 0.f, 30.f, 30.f };
  ck_assert_int_eq(2, Pm_BalloonCredit(harm, 4));
  ck_assert_int_eq(-1, Pm_BalloonCredit((const float[2]) { 0.f, 0.f }, 2));

  const Vec3 tether = Pm_BalloonTether(Vec3_Zero(), Vec3_Zero());
  ck_assert_float_eq(tether.z, -PM_BALLOON_TETHER_DEPTH);

} END_TEST

/**
 * @brief Two pilots shoot a balloon: the one who did it the most harm is credited with it, whoever lit
 * it, and the harm is all still there when it has. Bullets burn it in 25 hits, and not before.
 */
START_TEST(check_Aces_BalloonDamage) {

  float harm[3] = { 0.f, 0.f, 0.f };
  int32_t health = PM_BALLOON_HEALTH, hits = 0;

  while (health > 0) {
    const int32_t shooter = hits % 3 == 2 ? 2 : 0; // pilot 0 fires twice as often as pilot 2
    harm[shooter] += 10.f;
    health -= 10;
    hits++;
  }

  ck_assert_int_eq(25, hits);
  ck_assert_int_eq(0, Pm_BalloonCredit(harm, 3));
  ck_assert(harm[0] > harm[2] && harm[2] > 0.f && harm[1] == 0.f);

} END_TEST

/**
 * @brief A balloon is hauled up from its winch at a winch's pace, 4 to 5 metres a second, so that a
 * kilometre takes three to four minutes, and has risen, whole, by the time it is there.
 */
START_TEST(check_Aces_BalloonHaul) {

  ck_assert_float_eq(Pm_BalloonClimb(0, 1000.f), PM_BALLOON_CLEARANCE);

  uint32_t arrived = 0;
  float last = 0.f;
  for (uint32_t t = 0; t < 600000; t += 1000) {
    const float climb = Pm_BalloonClimb(t, 1000.f);
    ck_assert(climb >= last && climb <= 1000.f);
    if (!arrived && climb >= 1000.f) {
      arrived = t;
    }
    last = climb;
  }

  ck_assert(PM_BALLOON_HAUL_SPEED >= 4.f && PM_BALLOON_HAUL_SPEED <= 5.f);
  ck_assert(arrived >= 180000 && arrived <= 250000);

} END_TEST

/**
 * @return Where a point of the windsock's segment, in its model's coordinates, is as the sock is posed,
 * in the coordinates of its frame, which points along x.
 */
static Vec3 Test_WindsockPoint(const CGameWindsock *sock, int32_t segment, const Vec3 point) {

  Vec3 axes[3], translation;
  Cg_WindsockFrame(sock, segment, axes, &translation);

  return Vec3_Add(translation, Vec3_Add(Vec3_Add(Vec3_Scale(axes[0], point.x), Vec3_Scale(axes[1], point.y)),
                                        Vec3_Scale(axes[2], point.z)));
}

/**
 * @return The windsock's tail, the middle of its last segment's end, as the sock is posed.
 */
static Vec3 Test_WindsockTail(const CGameWindsock *sock) {
  return Test_WindsockPoint(sock, CG_WINDSOCK_SEGMENTS - 1, MakeVec3(CG_WINDSOCK_TAIL, 0.f, CG_WINDSOCK_HEIGHT));
}

/**
 * @brief Moves the windsock through a steady wind, in steps of a frame, for the seconds.
 */
static void Test_WindsockBlow(CGameWindsock *sock, const Vec3 wind, float seconds) {
  for (float t = 0.f; t < seconds; t += 1.f / 60.f) {
    Cg_WindsockUpdate(sock, wind, 1.f / 60.f);
  }
}

/**
 * @return A wind of the speed, in metres per second, that blows toward the yaw, in degrees.
 */
static Vec3 Test_Wind(float speed, float yaw) {
  return MakeVec3(speed * cosf(Radians(yaw)), speed * sinf(Radians(yaw)), 0.f);
}

/**
 * @brief The windsock's joints, in a steady wind: in calm air each hangs limp, and together they hang the
 * tail down; as the wind rises they fill one after another, the mouth's first, never falling back as it
 * rises, and each is straight at its own speed, the last at 15 knots.
 */
START_TEST(check_Aces_WindsockFills) {

  float limp = 0.f;
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert(Cg_WindsockDroop(j, 0.f) > 0.f);
    limp += Cg_WindsockDroop(j, 0.f);
  }
  ck_assert(limp > 90.f);

  for (float speed = 0.f; speed < 14.f; speed += .05f) {
    for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
      const float droop = Cg_WindsockDroop(j, speed);
      ck_assert(droop <= Cg_WindsockDroop(j, speed - .05f) + 1e-4f);
      ck_assert(droop >= 0.f && droop <= Cg_WindsockDroop(j, 0.f));

      // the joints fill in order: none is fuller than the one before it
      if (j > 0) {
        const float filled = 1.f - droop / Cg_WindsockDroop(j, 0.f);
        const float before = 1.f - Cg_WindsockDroop(j - 1, speed) / Cg_WindsockDroop(j - 1, 0.f);
        ck_assert(filled <= before + 1e-4f);
      }
    }
  }

  // each straight at 5, 7.5, 10, 12.5 and 15 knots
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    const float knots = 5.f + 2.5f * j;
    ck_assert_float_eq_tol(Cg_WindsockDroop(j, knots * .5144f + .01f), 0.f, 1e-4f);
    ck_assert(Cg_WindsockDroop(j, knots * .5144f - .5f) > 0.f);
  }
  ck_assert_float_eq_tol(Cg_WindsockDroop(CG_WINDSOCK_JOINTS - 1, CG_WINDSOCK_FULL), 0.f, 1e-4f);

  // in a light air the mouth's joint has risen, and the tail's three still hang
  ck_assert(Cg_WindsockDroop(0, 2.f) < .5f * Cg_WindsockDroop(0, 0.f));
  for (int32_t j = 2; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert_float_eq(Cg_WindsockDroop(j, 2.f), Cg_WindsockDroop(j, 0.f));
  }

} END_TEST

/**
 * @brief A windsock in calm air hangs limp from its frame, its tail below it, and nothing moves it; its
 * segments stay joined at their hinges however it hangs; in a full wind it stands straight out.
 */
START_TEST(check_Aces_WindsockHangs) {

  CGameWindsock sock;
  Cg_WindsockInit(&sock, Vec3_Zero(), 30.f, 1.f);

  ck_assert_float_eq(sock.yaw, 30.f);

  const Vec3 tail = Test_WindsockTail(&sock);
  ck_assert(tail.z < CG_WINDSOCK_HEIGHT - 2.f);
  ck_assert(tail.x < 2.5f);

  // the mouth is held by the frame, and does not move
  Vec3 axes[3], translation;
  Cg_WindsockFrame(&sock, 0, axes, &translation);
  ck_assert(Vec3_Equal(translation, Vec3_Zero()));
  ck_assert(Vec3_Equal(axes[0], MakeVec3(1.f, 0.f, 0.f)));

  // nothing moves it in a calm
  Test_WindsockBlow(&sock, Vec3_Zero(), 10.f);
  ck_assert_float_eq(sock.yaw, 30.f);
  ck_assert(Vec3_Distance(Test_WindsockTail(&sock), tail) < 1e-4f);

  // each segment's hinge is where the segment before it leaves it, as it hangs and as it fills
  const float hinges[CG_WINDSOCK_JOINTS][2] = CG_WINDSOCK_HINGES;
  for (float speed = 0.f; speed <= 12.f; speed += 3.f) {
    Cg_WindsockInit(&sock, Test_Wind(speed, 0.f), 0.f, 2.f);
    Test_WindsockBlow(&sock, Test_Wind(speed, 0.f), 1.3f);
    for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
      const Vec3 hinge = MakeVec3(hinges[j][0], 0.f, hinges[j][1]);
      ck_assert(Vec3_Distance(Test_WindsockPoint(&sock, j, hinge), Test_WindsockPoint(&sock, j + 1, hinge)) < 1e-4f);
    }
  }

  // in a full wind it stands straight out, its tail as high as its mouth, the flutter aside
  Cg_WindsockInit(&sock, Test_Wind(9.f, 0.f), 0.f, 0.f);
  Test_WindsockBlow(&sock, Test_Wind(9.f, 0.f), 5.f);
  ck_assert_float_eq_tol(Test_WindsockTail(&sock).z, CG_WINDSOCK_HEIGHT, .02f);
  ck_assert(Test_WindsockTail(&sock).x > CG_WINDSOCK_TAIL - .05f);

} END_TEST

/**
 * @brief A windsock turns downwind, whichever way the wind comes from, even from straight behind it,
 * and swings a little past and settles, as fabric does, not as a needle; and the joints follow the air
 * in the sock, filling within a second or two, not at once, and fall back as it goes.
 */
START_TEST(check_Aces_WindsockTurns) {

  CGameWindsock sock;
  Cg_WindsockInit(&sock, Test_Wind(6.f, 0.f), 0.f, 0.f);

  // a wind from abeam: it turns, not at once, and swings past before it settles
  float most = 0.f;
  for (int32_t i = 0; i < 60 * 20; i++) {
    Cg_WindsockUpdate(&sock, Test_Wind(6.f, 90.f), 1.f / 60.f);
    most = Maxf(most, sock.yaw);
    if (i == 11) {
      ck_assert(sock.yaw > 1.f && sock.yaw < 30.f);
    }
  }
  ck_assert(most > 91.f && most < 110.f);
  ck_assert_float_eq_tol(sock.yaw, 90.f, 1.f);

  // from straight behind it: it does not balance there, but comes round, across the wrap
  Test_WindsockBlow(&sock, Test_Wind(6.f, -90.f), 20.f);
  ck_assert_float_eq_tol(sock.yaw, -90.f, 1.f);
  Test_WindsockBlow(&sock, Test_Wind(6.f, 170.f), 20.f);
  ck_assert(fabsf(sock.yaw - 170.f) < 1.f || fabsf(sock.yaw + 190.f) < 1.f);

  // a breeze turns it more slowly than a gale
  CGameWindsock breeze, gale;
  Cg_WindsockInit(&breeze, Test_Wind(2.f, 0.f), 0.f, 0.f);
  Cg_WindsockInit(&gale, Test_Wind(9.f, 0.f), 0.f, 0.f);
  Test_WindsockBlow(&breeze, Test_Wind(2.f, 60.f), .5f);
  Test_WindsockBlow(&gale, Test_Wind(9.f, 60.f), .5f);
  ck_assert(breeze.yaw < gale.yaw);

  // a calm sock that a full wind strikes: it rises over a second or two, and falls back as the wind dies
  Cg_WindsockInit(&sock, Vec3_Zero(), 0.f, 0.f);
  Test_WindsockBlow(&sock, Test_Wind(8.f, 0.f), .1f);
  ck_assert(sock.droop[0] > .6f * Cg_WindsockDroop(0, 0.f));
  ck_assert(Test_WindsockTail(&sock).z < CG_WINDSOCK_HEIGHT - 1.f);
  Test_WindsockBlow(&sock, Test_Wind(8.f, 0.f), 8.f);
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert(sock.droop[j] < 1.f);
  }
  Test_WindsockBlow(&sock, Vec3_Zero(), .25f);
  ck_assert(sock.droop[CG_WINDSOCK_JOINTS - 1] < .5f * Cg_WindsockDroop(CG_WINDSOCK_JOINTS - 1, 0.f));
  Test_WindsockBlow(&sock, Vec3_Zero(), 10.f);
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert_float_eq_tol(sock.droop[j], Cg_WindsockDroop(j, 0.f), .5f);
  }

  // in a moderate wind the mouth's joints are filled and the tail's still droops
  Cg_WindsockInit(&sock, Test_Wind(5.f, 0.f), 0.f, 0.f);
  Test_WindsockBlow(&sock, Test_Wind(5.f, 0.f), 5.f);
  ck_assert(sock.droop[0] < 1.f && sock.droop[1] < 1.f);
  ck_assert(sock.droop[CG_WINDSOCK_JOINTS - 1] > .5f * Cg_WindsockDroop(CG_WINDSOCK_JOINTS - 1, 0.f));

  // gusts: it fills and empties with them
  float low = 90.f, high = 0.f;
  for (float t = 0.f; t < 30.f; t += 1.f / 60.f) {
    const float speed = 5.f + 2.f * sinf(2.f * (float) M_PI * t / 7.f);
    Cg_WindsockUpdate(&sock, Test_Wind(speed, 0.f), 1.f / 60.f);
    if (t > 10.f) {
      low = Minf(low, sock.droop[3]);
      high = Maxf(high, sock.droop[3]);
    }
  }
  ck_assert(high - low > 3.f);

  // a long hitch is flown through for no more than half a second
  CGameWindsock hitch, half;
  Cg_WindsockInit(&hitch, Vec3_Zero(), 0.f, 0.f);
  Cg_WindsockInit(&half, Vec3_Zero(), 0.f, 0.f);
  Cg_WindsockUpdate(&hitch, Test_Wind(8.f, 90.f), 30.f);
  Cg_WindsockUpdate(&half, Test_Wind(8.f, 90.f), .5f);
  ck_assert(memcmp(&hitch, &half, sizeof(hitch)) == 0);
  ck_assert(hitch.droop[CG_WINDSOCK_JOINTS - 1] > 1.f);

} END_TEST

/**
 * @brief The slump's elevator goes forward in about seven of ten, and back in three, each within
 * its limits, and the other controls stray a little; the levers are held; and the creep takes the
 * stick toward nose down, to its floor and no farther.
 */
START_TEST(check_Aces_Slump) {

  const PMoveControls held = { .throttle = .8f, .mixture = .6f, .radiator = .3f, .flaps = .5f, .elevator = .9f };

  uint32_t seed = 1;
  int32_t forward = 0;
  const int32_t n = 10000;

  for (int32_t i = 0; i < n; i++) {
    float dice[4];
    for (int32_t j = 0; j < 4; j++) {
      dice[j] = Test_Dice(&seed);
    }

    const PMoveControls c = Pm_Slump(&held, dice);

    if (c.elevator < 0.f) {
      forward++;
      ck_assert(c.elevator <= -PM_SLUMP_PUSH_MIN && c.elevator >= -PM_SLUMP_PUSH_MAX);
    } else {
      ck_assert(c.elevator >= PM_SLUMP_PULL_MIN && c.elevator <= PM_SLUMP_PULL_MAX);
    }

    ck_assert(fabsf(c.aileron) <= PM_SLUMP_ROLL && fabsf(c.rudder) <= PM_SLUMP_YAW);
    ck_assert(c.throttle == held.throttle && c.mixture == held.mixture);
    ck_assert(c.radiator == held.radiator && c.flaps == held.flaps);
  }

  ck_assert(forward > .66f * n && forward < .74f * n);

  PMoveControls c = held;
  for (int32_t i = 0; i < 100000; i++) {
    Pm_SlumpCreep(&c, .008f);
  }
  ck_assert(c.elevator == PM_SLUMP_FLOOR);
} END_TEST

/**
 * @brief A slumped aircraft, flown on from combat states at 50 to 3000 metres, comes down within the
 * cap, mostly in a dive that is not a spin. Prints what each state did.
 */
START_TEST(check_Aces_WreckFlies) {

  const struct {
    const char *name;
    float speed, pitch, bank;
  } states[] = {
    { "level", .75f, 0.f, 0.f },
    { "climbing", .6f, -15.f, 0.f },
    { "diving", .9f, 35.f, 0.f },
    { "turning", .7f, 0.f, 60.f },
  };

  const float altitudes[] = { 50.f, 500.f, 1500.f, 3000.f };

  printf("\n%-9s %6s %5s %7s %7s %7s %7s %6s %6s %6s\n", "state", "alt", "n", "ground", "t med", "t max", "angle", "speed", "spun", "turn/s");

  int32_t total = 0, grounded = 0, spun = 0;

  for (size_t si = 0; si < lengthof(states); si++) {
    for (size_t ai = 0; ai < lengthof(altitudes); ai++) {

      float times[256];
      int32_t n = 0, down = 0, spins = 0;
      float angle = 0.f, speed = 0.f, turned = 0.f, seconds = 0.f, longest = 0.f;

      uint32_t seed = 7 + (uint32_t) (si * 10 + ai);

      for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
        for (int32_t k = 0; k < 6; k++) {
          const PMoveAircraft *a = Pm_Aircraft(i);
          const Test_WreckResult r = Test_Wreck(i, states[si].speed * a->maxSpeed, states[si].pitch, states[si].bank, altitudes[ai], 0, &seed);

          times[n++] = r.seconds;
          longest = Maxf(longest, r.seconds);
          if (r.grounded) {
            down++;
            angle += r.angle;
            speed += r.speed;
          }
          if (r.spun > 3.f) {
            spins++;
          }
          turned += r.turned;
          seconds += r.seconds;
        }
      }

      for (int32_t i = 0; i < n; i++) {
        for (int32_t j = i + 1; j < n; j++) {
          if (times[j] < times[i]) {
            const float swap = times[i]; times[i] = times[j]; times[j] = swap;
          }
        }
      }

      printf("%-9s %6.0f %5d %6.0f%% %6.1fs %6.1fs %6.1f° %5.1fm/s %5.0f%% %6.1f\n", states[si].name, altitudes[ai], n,
             100.f * down / n, times[n / 2], longest, down ? angle / down : 0.f, down ? speed / down : 0.f, 100.f * spins / n, turned / seconds);

      total += n;
      grounded += down;
      spun += spins;
    }
  }

  printf("total %d, grounded %d, spun %d\n", total, grounded, spun);

  // an aircraft that lost control surfaces flies on as the movement flies it, with none of that surface
  const struct {
    const char *name;
    int32_t lost;
  } damaged[] = {
    { "no elevator", PM_LOST_ELEVATOR },
    { "no ailerons", PM_LOST_AILERONS },
    { "no rudder", PM_LOST_RUDDER },
    { "no surfaces", PM_LOST_ELEVATOR | PM_LOST_AILERONS | PM_LOST_RUDDER },
    { "no elev+ail", PM_LOST_ELEVATOR | PM_LOST_AILERONS },
    { "no elev+rud", PM_LOST_ELEVATOR | PM_LOST_RUDDER },
    { "no ail+rud", PM_LOST_AILERONS | PM_LOST_RUDDER },
  };

  for (size_t di = 0; di < lengthof(damaged); di++) {
    int32_t n = 0, down = 0, spins = 0;
    float seconds = 0.f, angle = 0.f, speed = 0.f;
    uint32_t seed = 99 + (uint32_t) di;

    for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
      for (size_t ai = 0; ai < lengthof(altitudes); ai++) {
        const PMoveAircraft *a = Pm_Aircraft(i);
        const Test_WreckResult r = Test_Wreck(i, .75f * a->maxSpeed, 0.f, 0.f, altitudes[ai], damaged[di].lost, &seed);

        n++;
        seconds += r.seconds;
        if (r.grounded) {
          down++;
          angle += r.angle;
          speed += r.speed;
        }
        spins += r.spun > 3.f;
      }
    }

    printf("%-12s n %3d  ground %3.0f%%  mean t %5.1fs  angle %5.1f°  speed %5.1fm/s  spun %3.0f%%\n", damaged[di].name, n,
           100.f * down / n, seconds / n, down ? angle / down : 0.f, down ? speed / down : 0.f, 100.f * spins / n);

    // without its elevator nothing steers the nose: only its droop brings a wreck down, gently, so a
    // wreck from high up may not reach the ground within the cap, and falls as it does, scripted
    if (damaged[di].lost & PM_LOST_ELEVATOR) {
      ck_assert(down >= .25f * n);
    } else {
      total += n;
      grounded += down;
    }
    spun += spins;
  }

  fflush(stdout);

  ck_assert(grounded >= .98f * total);
  ck_assert(spun <= .15f * total);
} END_TEST

/**
 * @brief What a live pilot did, flying a damaged aircraft down with what was left of it.
 */
typedef struct {
  bool grounded;
  bool crashed;
  float seconds;
  float sink;
  float spun;
} Test_PilotResult;

/**
 * @brief Flies the aircraft in the state with the surfaces lost, as a pilot who means to land it:
 * the throttle works the sink, the elevator the speed, and the wings are held level by the ailerons
 * or, without them, the rudder, which rolls it a little by its dihedral.
 */
static Test_PilotResult Test_Pilot(int32_t index, float speed, float pitch, float bank, float altitude, int32_t lost) {

  Test_Flight t;
  Test_Launch(&t, index, speed, pitch, altitude);

  t.pm.Trace = Test_TraceField;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.viewAngles.z = bank;

  Vec3 forward;
  Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
  t.pm.s.velocity = Vec3_Scale(forward, speed);

  t.stats[STAT_ELEVATOR] = (lost & PM_LOST_ELEVATOR) ? 0 : 1000;
  t.stats[STAT_AILERONS] = (lost & PM_LOST_AILERONS) ? 0 : 1000;
  t.stats[STAT_RUDDER] = (lost & PM_LOST_RUDDER) ? 0 : 1000;

  const float dt = TEST_MSEC / 1000.f;
  const float approach = 1.4f * t.aircraft->stallSpeed;

  Test_PilotResult r = { 0 };
  float throttle = .5f, integral = .5f, smooth = 0.f;

  while (r.seconds < 400.f) {
    const float height = t.pm.s.origin.z;
    const float vz = t.pm.s.velocity.z;

    // the throttle works the sink, slowly, as an aircraft that holds its angle of attack answers it, and the elevator holds the speed
    const float target = -Clampf(height / 25.f, 1.f, 3.f);
    smooth += (vz - smooth) * Minf(1.f, dt / 3.f);
    integral = Clampf(integral + .003f * (target - smooth) * dt, 0.f, 1.f);
    throttle = Clampf(integral + .01f * (target - smooth), 0.f, 1.f);

    Test_HoldSpeed(&t, approach);
    t.controls.throttle = throttle;

    // the last of the descent is flared, with the throttle closed
    if (height < 10.f && !(lost & PM_LOST_ELEVATOR)) {
      t.controls.throttle = 0.f;
      t.controls.elevator = Clampf(t.controls.elevator + .1f * (-1.f - vz), -1.f, 1.f);
    }

    const float level = Clampf(-.03f * t.pm.s.viewAngles.z, -1.f, 1.f);
    t.controls.aileron = level;
    t.controls.rudder = (lost & PM_LOST_AILERONS) ? level : 0.f;

    // banked past what it can be rolled out of, a pilot sits tight, and does not pull it into a stall
    if ((lost & PM_LOST_AILERONS) && (lost & PM_LOST_RUDDER) && fabsf(t.pm.s.viewAngles.z) > 30.f) {
      t.controls.elevator = 0.f;
    }

    const Vec3 velocity = t.pm.s.velocity;
    Test_Step(&t);
    r.seconds += dt;

    if (t.pm.s.flags & PMF_SPINNING) {
      r.spun += dt;
    }

    if (t.pm.s.flags & (PMF_CRASHED | PMF_ON_GROUND)) {
      r.grounded = true;
      r.crashed = t.pm.s.flags & PMF_CRASHED;
      r.sink = -velocity.z;
      break;
    }
  }

  return r;
}

/**
 * @brief An aircraft that loses one control surface, or any two, does not stall or spin by it, and a
 * pilot who flies it down with what is left reaches the ground at a rate that the aircraft survives.
 * Prints what each did.
 */
START_TEST(check_Aces_LostSurfaces) {

  const struct {
    const char *name;
    int32_t lost;
  } cases[] = {
    { "none", 0 },
    { "elevator", PM_LOST_ELEVATOR },
    { "ailerons", PM_LOST_AILERONS },
    { "rudder", PM_LOST_RUDDER },
    { "elev+ail", PM_LOST_ELEVATOR | PM_LOST_AILERONS },
    { "elev+rud", PM_LOST_ELEVATOR | PM_LOST_RUDDER },
    { "ail+rud", PM_LOST_AILERONS | PM_LOST_RUDDER },
  };

  const struct {
    const char *name;
    float speed, pitch, bank;
  } states[] = {
    { "level", .75f, 0.f, 0.f },
    { "climbing", .6f, -15.f, 0.f },
    { "diving", .9f, 35.f, 0.f },
    { "turning", .7f, 0.f, 60.f },
  };

  printf("\n%-9s %-9s %4s %6s %9s %8s %7s %6s\n", "lost", "state", "n", "ground", "survived", "t mean", "sink", "spun");

  int32_t total = 0, grounded = 0, spun = 0;

  for (size_t ci = 0; ci < lengthof(cases); ci++) {
    for (size_t si = 0; si < lengthof(states); si++) {

      int32_t n = 0, down = 0, lived = 0, spins = 0;
      float seconds = 0.f, sink = 0.f;

      for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
        const PMoveAircraft *a = Pm_Aircraft(i);
        const Test_PilotResult r = Test_Pilot(i, states[si].speed * a->maxSpeed, states[si].pitch, states[si].bank, 300.f, cases[ci].lost);

        n++;
        seconds += r.seconds;
        if (r.grounded) {
          down++;
          sink += r.sink;
          lived += !r.crashed;
        }
        spins += r.spun > 3.f;
      }

      printf("%-9s %-9s %4d %5.0f%% %8.0f%% %7.1fs %5.1fm/s %5.0f%%\n", cases[ci].name, states[si].name, n, 100.f * down / n,
             100.f * lived / n, seconds / n, down ? sink / down : 0.f, 100.f * spins / n);

      // the first case is the pilot with nothing lost, whose own spins the others are measured against
      if (cases[ci].lost) {
        total += n;
        grounded += down;
        spun += spins;
      }
    }
  }

  fflush(stdout);

  ck_assert(grounded >= .98f * total);
  ck_assert(spun <= .04f * total);
} END_TEST

/**
 * @brief What an aircraft that broke up did, flown from level flight at its state, by a pilot who tried
 * to hold it level, or as a wreck with the stick slumped.
 */
typedef struct {
  bool grounded;
  bool crashed;
  float seconds;
  float lost;
  float bank;
  float pitch;
  float held;
  float spun;
} Test_BreakResult;

/**
 * @brief Breaks the structures off an aircraft in flight, from a state, 300 metres up, and flies what is
 * left of it: the pilot holds the altitude and the wings level, with the ailerons or, without them,
 * the rudder, which is as much as they can do, or it is a wreck, which holds nothing. Records how far
 * it fell in the first ten seconds, the most it banked and pitched in them, how long it was held
 * within thirty degrees of level and a few metres a second of level, and when it struck the ground.
 */
static Test_BreakResult Test_Break(int32_t index, float speed, float pitch, float bank, int32_t broken, bool wreck) {

  Test_Flight t;
  Test_Launch(&t, index, speed, pitch, 300.f);

  t.pm.Trace = Test_TraceField;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.viewAngles.z = bank;

  Vec3 forward;
  Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
  t.pm.s.velocity = Vec3_Scale(forward, speed);

  const int32_t lost = Pm_LostWithStructures(broken);
  t.stats[STAT_BROKEN] = (int16_t) broken;
  t.stats[STAT_ELEVATOR] = (lost & PM_LOST_ELEVATOR) ? 0 : 1000;
  t.stats[STAT_AILERONS] = (lost & PM_LOST_AILERONS) ? 0 : 1000;
  t.stats[STAT_RUDDER] = (lost & PM_LOST_RUDDER) ? 0 : 1000;

  const float dt = TEST_MSEC / 1000.f;
  const float altitude = 300.f;

  PMoveControls slump = { .throttle = t.controls.throttle, .radiator = 1.f, .mixture = t.controls.mixture };

  Test_BreakResult r = { 0 };

  while (r.seconds < 200.f) {

    if (wreck) {
      Pm_FlyWreck(&t.pm, &slump, 0, dt);
    } else {
      Test_HoldAltitude(&t, altitude);

      // without its ailerons, the rudder rolls it a little, by its dihedral
      if (lost & PM_LOST_AILERONS) {
        t.controls.rudder = t.controls.aileron;
      }
      Test_Step(&t);
    }
    r.seconds += dt;

    Vec3 f, right, up;
    Vec3_Vectors(t.pm.s.viewAngles, &f, &right, &up);
    const float roll = Degrees(atan2f(-right.z, up.z));
    const float nose = Degrees(asinf(Clampf(f.z, -1.f, 1.f)));

    if (r.seconds <= 10.f) {
      r.lost = Maxf(r.lost, altitude - t.pm.s.origin.z);
      r.bank = Maxf(r.bank, fabsf(roll));
      r.pitch = Maxf(r.pitch, fabsf(nose));
    }

    if (r.held == r.seconds - dt && fabsf(roll) < 30.f && fabsf(nose) < 30.f && fabsf(t.pm.s.velocity.z) < 5.f) {
      r.held = r.seconds;
    }

    if (t.pm.s.flags & PMF_SPINNING) {
      r.spun += dt;
    }

    if (t.pm.s.flags & (PMF_CRASHED | PMF_ON_GROUND)) {
      r.grounded = true;
      r.crashed = t.pm.s.flags & PMF_CRASHED;
      break;
    }
  }

  return r;
}

/**
 * @brief An aircraft that has lost its left wings, its right wings or its tail in the air can not be
 * flown out of it: with any of them gone, from level, climbing, diving and turning flight, a pilot who
 * means to hold it level can not for even ten seconds, and the aircraft, flown or let go, strikes
 * the ground, as a wreck, within a few minutes. Prints what each did.
 */
START_TEST(check_Aces_BrokenUp) {

  const struct {
    const char *name;
    int32_t broken;
  } cases[] = {
    { "left wing", PM_LOST_WING_LEFT },
    { "right wing", PM_LOST_WING_RIGHT },
    { "tail", PM_LOST_TAIL },
  };

  const struct {
    const char *name;
    float speed, pitch, bank;
  } states[] = {
    { "level", .75f, 0.f, 0.f },
    { "climbing", .6f, -15.f, 0.f },
    { "diving", .9f, 35.f, 0.f },
    { "turning", .7f, 0.f, 60.f },
  };

  printf("\n%-10s %-9s %-6s %4s %6s %7s %7s %6s %6s %6s\n", "lost", "state", "flown", "n", "ground", "t mean", "t max", "fall10", "bank", "pitch");

  int32_t total = 0, grounded = 0, held = 0;

  for (size_t ci = 0; ci < lengthof(cases); ci++) {
    for (size_t si = 0; si < lengthof(states); si++) {
      for (int32_t wreck = 0; wreck < 2; wreck++) {

        int32_t n = 0, down = 0, kept = 0;
        float seconds = 0.f, longest = 0.f, fall = 0.f, bank = 0.f, pitch = 0.f;

        for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
          const PMoveAircraft *a = Pm_Aircraft(i);
          const Test_BreakResult r = Test_Break(i, states[si].speed * a->maxSpeed, states[si].pitch, states[si].bank, cases[ci].broken, wreck);

          n++;
          if (!(r.grounded && r.crashed)) {
            printf("  %s did not crash: %.1fs, grounded %d\n", a->name, r.seconds, r.grounded);
          }
          down += r.grounded && r.crashed;
          seconds += r.seconds;
          longest = Maxf(longest, r.seconds);
          fall += r.lost;
          bank += r.bank;
          pitch += r.pitch;
          kept += r.held >= 10.f;
        }

        printf("%-10s %-9s %-6s %4d %5.0f%% %6.1fs %6.1fs %5.0fm %5.0f° %5.0f°\n", cases[ci].name, states[si].name,
               wreck ? "wreck" : "pilot", n, 100.f * down / n, seconds / n, longest, fall / n, bank / n, pitch / n);

        total += n;
        grounded += down;
        held += kept;
      }
    }
  }

  fflush(stdout);

  // all of them come down, crashed, and none is held level for ten seconds
  ck_assert_int_eq(grounded, total);
  ck_assert_int_eq(held, 0);
} END_TEST

/**
 * @brief A wing or the tail that is lost is told in the entity data, with the surfaces that it carries,
 * to every client, and each is read back.
 */
START_TEST(check_Aces_BrokenData) {

  const int32_t structures[] = {
    0,
    PM_LOST_WING_LEFT,
    PM_LOST_WING_RIGHT,
    PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT,
    PM_LOST_TAIL,
    PM_LOST_TAIL | PM_LOST_WING_LEFT,
    PM_LOST_TAIL | PM_LOST_WING_RIGHT | PM_LOST_RUDDER,
  };

  for (size_t i = 0; i < lengthof(structures); i++) {
    const PMoveControls controls = { .elevator = .4f, .aileron = -1.f, .rudder = .6f };

    PMoveControls unpacked;
    float rpm;
    int32_t lost;
    Pm_UnpackAircraftData(Pm_PackAircraftData(&controls, 1313.f, structures[i]), &unpacked, &rpm, &lost);

    ck_assert_int_eq(lost, Pm_LostWithStructures(structures[i]));
    ck_assert_float_eq_tol(rpm, 1310.f, .1f);

    // what it carries is lost, and nothing else is
    ck_assert((lost & PM_LOST_ELEVATOR) == ((structures[i] & PM_LOST_TAIL) ? PM_LOST_ELEVATOR : 0));
    ck_assert((lost & PM_LOST_AILERONS) == ((structures[i] & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT)) ? PM_LOST_AILERONS : 0));

    if (!(lost & PM_LOST_ELEVATOR)) {
      ck_assert_float_eq_tol(unpacked.elevator, .4f, .01f);
    }
    if (!(lost & PM_LOST_AILERONS)) {
      ck_assert_float_eq_tol(unpacked.aileron, -1.f, .001f);
    }
    if (!(lost & PM_LOST_RUDDER)) {
      ck_assert_float_eq_tol(unpacked.rudder, .6f, .01f);
    }
  }
} END_TEST

/**
 * @brief A wounded pilot works the stick only as far as their health allows: at half health, each
 * aircraft rolls about half as far in a second.
 */
START_TEST(check_Aces_WoundedPilot) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    float rolled[2];
    for (int32_t j = 0; j < 2; j++) {
      Test_Flight t;
      Test_Launch(&t, i, Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);
      t.stats[STAT_HEALTH] = (int16_t) (PM_PILOT_HEALTH / (j + 1));
      t.controls.aileron = 1.f;

      for (int32_t k = 0; k < 500 / TEST_MSEC; k++) {
        Test_Step(&t);
      }

      rolled[j] = fabsf(t.pm.s.viewAngles.z);
    }

    ck_assert_float_eq_tol(rolled[1] / rolled[0], .5f, .1f);
  }
} END_TEST

/**
 * @brief From a diving bank, inverted, or a climbing bank, each aircraft with the auto-level
 * engaged and its throttle three quarters open rolls its wings level and holds its flight path
 * nearly level, without stalling, while its pilot's stick is centred.
 */
START_TEST(check_Aces_AutoLevel) {

  const Vec3 attitudes[] = {
    MakeVec3(20.f, 0.f, 60.f),
    MakeVec3(0.f, 0.f, 180.f),
    MakeVec3(-25.f, 0.f, -45.f),
  };

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    for (size_t j = 0; j < lengthof(attitudes); j++) {
      Test_Flight t;
      Test_Launch(&t, i, .8f * Pm_Aircraft(i)->maxSpeed, 0.f, 1500.f);

      t.pm.s.viewAngles = attitudes[j];
      Vec3 forward;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
      t.pm.s.velocity = Vec3_Scale(forward, .8f * t.aircraft->maxSpeed);

      t.controls.throttle = .75f;
      t.buttons = BUTTON_AUTO_LEVEL;

      for (int32_t k = 0; k < 20 * 1000 / TEST_MSEC; k++) {
        Test_Step(&t);
      }

      Vec3 right, up;
      Vec3_Vectors(t.pm.s.viewAngles, NULL, &right, &up);
      const float roll = Degrees(atan2f(-right.z, up.z));

      printf("%s from %g %g: roll %.1f, climbing %.2f m/s at %.0f m/s, %.0f m\n", t.aircraft->name,
             attitudes[j].x, attitudes[j].z, roll, t.pm.s.velocity.z, Test_Speed(&t), t.pm.s.origin.z);

      ck_assert(!(t.pm.s.flags & (PMF_CRASHED | PMF_STALLED | PMF_SPINNING)));
      ck_assert_float_lt(fabsf(roll), 3.f);
      ck_assert_float_lt(fabsf(t.pm.s.velocity.z), 2.f);
    }
  }
} END_TEST

/**
 * @brief Each aircraft, its stick worked by Pm_FlyToward, turns 90 degrees and 180 degrees onto a
 * heading and holds it, its height kept, climbs at full throttle at most of its best climbing
 * angle, and dives at an angle, never spinning, as a bot flies it.
 */
START_TEST(check_Aces_FlyToward) {

  const struct {
    const char *name;
    Vec3 direction;
    int32_t seconds;
  } cases[] = {
    { "a right turn", { { 0.f, -1.f, 0.f } }, 15 },
    { "a reversal", { { -1.f, 0.f, 0.f } }, 20 },
    { "a climb at 80% of its best angle", { { 0.f, 0.f, 0.f } }, 15 },
    { "a 20 degree dive", { { .94f, 0.f, -.342f } }, 10 },
  };

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    for (size_t j = 0; j < lengthof(cases); j++) {
      Test_Flight t;
      Test_Launch(&t, i, .8f * Pm_Aircraft(i)->maxSpeed, 0.f, 1500.f);

      Vec3 direction = cases[j].direction;
      if (Vec3_Equal(direction, Vec3_Zero())) {
        const float climb = .8f * asinf(t.aircraft->climbRate / t.aircraft->climbSpeed);
        direction = MakeVec3(cosf(climb), 0.f, sinf(climb));
      }

      t.controls.throttle = direction.z > 0.f ? 1.f : .9f;

      bool spun = false;
      for (int32_t k = 0; k < cases[j].seconds * 1000 / TEST_MSEC; k++) {
        Pm_FlyToward(t.aircraft, &t.pm.s, direction, &t.controls);
        Test_Step(&t);
        spun |= (t.pm.s.flags & PMF_SPINNING) != 0;
      }

      const Vec3 path = Vec3_Normalize(t.pm.s.velocity);
      const float off = Degrees(acosf(Clampf(Vec3_Dot(path, Vec3_Normalize(direction)), -1.f, 1.f)));

      printf("%s, %s: %.1f degrees off after %d s, %.0f m, %.0f m/s%s\n", t.aircraft->name, cases[j].name, off,
             cases[j].seconds, t.pm.s.origin.z, Test_Speed(&t), spun ? ", SPUN" : "");

      ck_assert(!spun);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));
      ck_assert_float_lt(off, 10.f);
      if (j < 2) {
        ck_assert_float_lt(fabsf(t.pm.s.origin.z - 1500.f), 200.f);
      }
    }
  }
} END_TEST

/**
 * @brief Flies a wingman, by Pm_FormationCourse and Pm_FlyToward, at its slot off a leader that flies
 * toward the direction at the speed, turning gently as it does when it leads a flight, and a decision
 * every 100 ms, as the bots make. Reports the worst error from the slot over the last ten seconds, the
 * least distance between the two over the flight, in metres, and whether either left controlled flight.
 */
static void Test_Formation(Test_Flight *leader, Test_Flight *wing, PMoveFormation *f, const Vec3 direction, float speed, float back, float side, float seconds, float *worst, float *closest, bool *unstable) {

  const float steps = seconds * 1000.f / TEST_MSEC;
  const int32_t decide = 100 / TEST_MSEC;

  Vec3 course = Vec3_Normalize(wing->pm.s.velocity);
  float throttle = wing->controls.throttle;

  *worst = 0.f;

  for (int32_t k = 0; k < steps; k++) {

    leader->controls.throttle = Clampf(.7f + .06f * (speed - Test_Speed(leader)), .2f, 1.f);
    Pm_FlyToward(leader->aircraft, &leader->pm.s, Pm_LimitTurn(Vec3_Normalize(leader->pm.s.velocity), direction, 5.f), &leader->controls);
    Test_Step(leader);

    if (k % decide == 0) {
      const Vec3 velocity = leader->pm.s.velocity;
      const Vec3 forward = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));
      const Vec3 right = Vec3_Cross(forward, Vec3_Up());

      Vec3 slot = Vec3_Fmaf(leader->pm.s.origin, -back, forward);
      slot = Vec3_Fmaf(slot, side, right);

      const float keep = 2.5f * Maxf(Pm_Wingspan(leader->aircraft), Pm_Wingspan(wing->aircraft));
      const Vec3 avoid = Pm_Separation(wing->pm.s.origin, wing->pm.s.velocity, leader->pm.s.origin, velocity, keep);

      Pm_FormationCourse(wing->aircraft, &wing->pm.s, slot, velocity, Vec3_Zero(), avoid, .1f, f, &course, &throttle);
    }

    wing->controls.throttle = throttle;
    Pm_FlyToward(wing->aircraft, &wing->pm.s, course, &wing->controls);
    Test_Step(wing);

    const float distance = Vec3_Distance(leader->pm.s.origin, wing->pm.s.origin);
    *closest = Minf(*closest, distance);

    *unstable |= (wing->pm.s.flags & (PMF_SPINNING | PMF_STALLED | PMF_CRASHED)) != 0;
    *unstable |= (leader->pm.s.flags & (PMF_SPINNING | PMF_STALLED | PMF_CRASHED)) != 0;

    if (k >= steps - 10 * 1000 / TEST_MSEC) {
      const Vec3 velocity = leader->pm.s.velocity;
      const Vec3 forward = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));
      const Vec3 right = Vec3_Cross(forward, Vec3_Up());

      Vec3 slot = Vec3_Fmaf(leader->pm.s.origin, -back, forward);
      slot = Vec3_Fmaf(slot, side, right);

      *worst = Maxf(*worst, Vec3_Distance(slot, wing->pm.s.origin));
    }
  }
}

/**
 * @brief A wingman flown by Pm_FormationCourse, starting off station, closes on its slot off a leader
 * that flies straight and then turns, and holds it within a few wingspans (four straight, eight in the
 * turn, where the outside wingman lags), never nearer the leader than two, and never stalling, spinning
 * or crashing. Every aircraft that can fly with another is flown beside itself, the slowest and the
 * fastest, left and right. Those whose speeds are too far apart, or too near their stall, are not
 * asked to: Pm_FormationSpeed finds no speed for them, and the bots do not form them into flights.
 */
START_TEST(check_Aces_Formation) {

  int32_t slowest = 0, fastest = 0;
  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->maxSpeed < Pm_Aircraft(slowest)->maxSpeed) {
      slowest = i;
    }
    if (Pm_Aircraft(i)->maxSpeed > Pm_Aircraft(fastest)->maxSpeed) {
      fastest = i;
    }
  }

  int32_t flown = 0;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const int32_t leaders[] = { i, slowest, fastest };

    for (size_t l = 0; l < lengthof(leaders); l++) {
      for (int32_t side = -1; side <= 1; side += 2) {

        const PMoveAircraft *lead = Pm_Aircraft(leaders[l]), *follow = Pm_Aircraft(i);

        const float cruise = Pm_FormationSpeed(Minf(lead->maxSpeed, follow->maxSpeed), Maxf(lead->stallSpeed, follow->stallSpeed));
        if (cruise == 0.f) {
          continue;
        }
        flown++;

        Test_Flight leader, wing;
        Test_Launch(&leader, leaders[l], cruise, 0.f, 1500.f);
        Test_Launch(&wing, i, cruise, 0.f, 1500.f);

        const float span = Maxf(Pm_Wingspan(lead), Pm_Wingspan(follow));
        const float back = 2.5f * span, lateral = 4.f * span * side;

        // it starts well off its slot, behind and to the side, and a little low
        wing.pm.s.origin = Vec3_Add(leader.pm.s.origin, MakeVec3(-150.f, -120.f * side, -20.f));

        PMoveFormation f = { 0 };
        float closest = FLT_MAX, straight, turning;
        bool unstable = false;

        Test_Formation(&leader, &wing, &f, MakeVec3(1.f, 0.f, 0.f), cruise, back, lateral, 60.f, &straight, &closest, &unstable);
        Test_Formation(&leader, &wing, &f, MakeVec3(0.f, 1.f, 0.f), cruise, back, lateral, 40.f, &turning, &closest, &unstable);

        printf("%s beside %s, %s: %.0f m off its slot straight, %.0f m turning, %.0f m at the nearest, "
               "span %.1f m%s\n", wing.aircraft->name, leader.aircraft->name, side < 0 ? "left" : "right",
               straight, turning, closest, span, unstable ? ", UNSTABLE" : "");

        ck_assert(!unstable);
        ck_assert_float_gt(closest, 2.f * span);
        ck_assert_float_lt(straight, 4.f * span);
        ck_assert_float_lt(turning, 8.f * span);
      }
    }
  }

  ck_assert_int_gt(flown, 2 * Pm_NumAircraft());
} END_TEST

/**
 * @return The slot off the leader, back and to the side of its track.
 */
static Vec3 Test_FormationSlot(const Test_Flight *leader, float back, float side) {

  const Vec3 velocity = leader->pm.s.velocity;
  const Vec3 forward = Vec3_Normalize(MakeVec3(velocity.x, velocity.y, 0.f));
  const Vec3 right = Vec3_Cross(forward, Vec3_Up());

  return Vec3_Fmaf(Vec3_Fmaf(leader->pm.s.origin, -back, forward), side, right);
}

/**
 * @brief Flies a flight in the wind, as the bots fly it: the leader holds its cruising airspeed and
 * crabs into the wind along its course, turning gently, and the wingman crabs along the course that
 * Pm_FormationCourse gives it, a decision every 100 ms. The wind is the level's well above the ground.
 * Reports the worst error from the slot over the last ten seconds, the least distance between the two,
 * the wingman's least airspeed as a share of its stalling speed, and whether either left controlled
 * flight.
 */
static void Test_FormationInWind(Test_Flight *leader, Test_Flight *wing, PMoveFormation *f, const Vec3 direction, float cruise,
                                 float back, float side, float seconds, float *worst, float *closest, float *slowest, bool *unstable) {

  const float steps = seconds * 1000.f / TEST_MSEC;
  const int32_t decide = 100 / TEST_MSEC;

  Vec3 course = Vec3_Normalize(wing->pm.s.velocity);
  float throttle = wing->controls.throttle;

  *worst = 0.f;

  for (int32_t k = 0; k < steps; k++) {

    const Vec3 leaderWind = Pm_WindAt(leader->pm.s.origin, 300.f);
    const float leaderAirspeed = Vec3_Length(Vec3_Subtract(leader->pm.s.velocity, leaderWind));

    leader->controls.throttle = Clampf(.7f + .06f * (cruise - leaderAirspeed), .2f, 1.f);
    const Vec3 leaderCourse = Pm_LimitTurn(Vec3_Normalize(leader->pm.s.velocity), direction, 5.f);
    Pm_FlyTowardInWind(leader->aircraft, &leader->pm.s, Pm_CrabCourse(leaderCourse, leaderWind, leaderAirspeed), leaderWind, &leader->controls);
    Test_Step(leader);

    const Vec3 wind = Pm_WindAt(wing->pm.s.origin, 300.f);
    const float airspeed = Vec3_Length(Vec3_Subtract(wing->pm.s.velocity, wind));

    if (k % decide == 0) {
      const Vec3 velocity = leader->pm.s.velocity;
      const Vec3 slot = Test_FormationSlot(leader, back, side);

      const float keep = 2.5f * Maxf(Pm_Wingspan(leader->aircraft), Pm_Wingspan(wing->aircraft));
      const Vec3 avoid = Pm_Separation(wing->pm.s.origin, wing->pm.s.velocity, leader->pm.s.origin, velocity, keep);

      Pm_FormationCourse(wing->aircraft, &wing->pm.s, slot, velocity, wind, avoid, .1f, f, &course, &throttle);
    }

    wing->controls.throttle = throttle;
    Pm_FlyTowardInWind(wing->aircraft, &wing->pm.s, Pm_CrabCourse(course, wind, airspeed), wind, &wing->controls);
    Test_Step(wing);

    *closest = Minf(*closest, Vec3_Distance(leader->pm.s.origin, wing->pm.s.origin));
    *slowest = Minf(*slowest, airspeed / wing->aircraft->stallSpeed);

    *unstable |=(wing->pm.s.flags & (PMF_SPINNING | PMF_STALLED | PMF_CRASHED)) != 0;
    *unstable |= (leader->pm.s.flags & (PMF_SPINNING | PMF_STALLED | PMF_CRASHED)) != 0;

    if (k >= steps - 10 * 1000 / TEST_MSEC) {
      *worst = Maxf(*worst, Vec3_Distance(Test_FormationSlot(leader, back, side), wing->pm.s.origin));
    }
  }
}

/**
 * @brief A wingman holds its slot in a strong wind as it does in calm air: from behind its slot and
 * from ahead of it, in calm air and with the wind ahead, behind and abeam, straight and in a turn, it
 * closes and holds within a few wingspans, never stalling, spinning or crashing. A slow leader's speed
 * over the ground, into the wind, is less than any airspeed its wingman can fly at, and a wingman ahead
 * of its slot falls back onto it all the same. A turn through the wind changes the leader's speed over
 * the ground by up to twice the wind's, so the outside wingman, which lags in calm air, overshoots
 * further: ten wingspans in the turn, not eight. Each aircraft flies beside itself.
 */
START_TEST(check_Aces_FormationInWind) {

  const struct {
    const char *name;
    float speed, angle;
  } winds[] = {
    { "calm", 0.f, 0.f },
    { "ahead", 8.f, 180.f },
    { "behind", 8.f, 0.f },
    { "abeam", 8.f, 90.f },
  };

  const struct {
    const char *name;
    Vec3 offset;
  } starts[] = {
    { "behind", { { -150.f, -120.f, -20.f } } },
    { "ahead", { { 150.f, -100.f, 20.f } } },
  };

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    const float cruise = Pm_FormationSpeed(a->maxSpeed, a->stallSpeed);
    if (cruise == 0.f) {
      continue;
    }

    for (size_t w = 0; w < lengthof(winds); w++) {
      for (size_t s = 0; s < lengthof(starts); s++) {

        Pm_SetWind(&(PMoveWind) { .speed = winds[w].speed, .angle = winds[w].angle });

        Test_Flight leader, wing;
        Test_Launch(&leader, i, cruise, 0.f, 1500.f);
        Test_Launch(&wing, i, cruise, 0.f, 1500.f);

        const float span = Pm_Wingspan(a);
        const float back = 2.5f * span, lateral = 4.f * span;

        wing.pm.s.origin = Vec3_Add(leader.pm.s.origin, starts[s].offset);

        // both are launched at the cruising speed through the air, carried by it
        leader.pm.s.velocity = Vec3_Add(leader.pm.s.velocity, Pm_WindAt(leader.pm.s.origin, 300.f));
        wing.pm.s.velocity = Vec3_Add(wing.pm.s.velocity, Pm_WindAt(wing.pm.s.origin, 300.f));

        PMoveFormation f = { 0 };
        float closest = FLT_MAX, slowest = FLT_MAX, straight, turning;
        bool unstable = false;

        Test_FormationInWind(&leader, &wing, &f, MakeVec3(1.f, 0.f, 0.f), cruise, back, lateral, 90.f, &straight, &closest, &slowest, &unstable);
        Test_FormationInWind(&leader, &wing, &f, MakeVec3(0.f, 1.f, 0.f), cruise, back, lateral, 40.f, &turning, &closest, &slowest, &unstable);

        Pm_SetWind(NULL);

        printf("%s, the wind %s, from %s its slot: %.0f m off its slot straight, %.0f m turning, %.0f m at the nearest, "
               "%.2f of its stall at the slowest, span %.1f m%s\n", a->name, winds[w].name, starts[s].name,
               straight, turning, closest, slowest, span, unstable ? ", UNSTABLE" : "");

        ck_assert(!unstable);
        ck_assert_float_gt(closest, 2.f * span);
        ck_assert_float_gt(slowest, 1.1f);
        ck_assert_float_lt(straight, 4.f * span);
        ck_assert_float_lt(turning, 10.f * span);
      }
    }
  }
} END_TEST

/**
 * @brief A bullet fired along Pm_GunLead from a moving aircraft, flown with the bullets' own drag and
 * gravity, passes within half a metre of a target holding its velocity: crossing, closing, climbing
 * away and far off.
 */
START_TEST(check_Aces_GunLead) {

  const struct {
    const char *name;
    Vec3 target, targetVelocity;
  } cases[] = {
    { "crossing at 200 m", { { 200.f, 0.f, 1000.f } }, { { 0.f, -45.f, 0.f } } },
    { "closing head on at 300 m", { { 300.f, 20.f, 1010.f } }, { { -50.f, 0.f, 0.f } } },
    { "climbing away at 150 m", { { 150.f, -30.f, 1020.f } }, { { 40.f, 10.f, 8.f } } },
    { "crossing at 400 m", { { 400.f, 50.f, 980.f } }, { { 5.f, 50.f, -5.f } } },
  };

  const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f), velocity = MakeVec3(45.f, 0.f, 0.f);

  for (size_t i = 0; i < lengthof(cases); i++) {
    const Vec3 guns = Pm_GunLead(origin, velocity, cases[i].target, cases[i].targetVelocity);

    Vec3 bullet = origin, speed = Vec3_Fmaf(velocity, PM_BULLET_SPEED, guns), target = cases[i].target;
    float nearest = FLT_MAX;
    for (int32_t j = 0; j < PM_BULLET_LIFE / 2; j++) {
      Pm_ProjectileMove(&bullet, &speed, PM_BULLET_DRAG, .002f);
      target = Vec3_Fmaf(target, .002f, cases[i].targetVelocity);
      nearest = Minf(nearest, Vec3_Distance(bullet, target));
    }

    printf("lead, %s: passes %.2f m from the target\n", cases[i].name, nearest);
    ck_assert_float_lt(nearest, .5f);
  }
} END_TEST

/**
 * @brief The interval of the ray from `origin` along the unit `dir` that lies in the box.
 * @return True if the ray meets the box at all, in front of its origin.
 */
static bool Test_RayInterval(const Vec3 origin, const Vec3 dir, const Box3 box, float *enter, float *leave) {

  float t0 = 0.f, t1 = FLT_MAX;

  for (int32_t i = 0; i < 3; i++) {
    if (fabsf(dir.xyz[i]) < 1e-6f) {
      if (origin.xyz[i] < box.mins.xyz[i] || origin.xyz[i] > box.maxs.xyz[i]) {
        return false;
      }
    } else {
      float a = (box.mins.xyz[i] - origin.xyz[i]) / dir.xyz[i];
      float b = (box.maxs.xyz[i] - origin.xyz[i]) / dir.xyz[i];
      if (a > b) {
        const float tmp = a; a = b; b = tmp;
      }
      t0 = Maxf(t0, a);
      t1 = Minf(t1, b);
      if (t0 > t1) {
        return false;
      }
    }
  }

  *enter = t0;
  *leave = t1;
  return true;
}

/**
 * @return True if a bullet leaving the mount's muzzle along the direction, in the aircraft's space,
 * strikes the aircraft's own structure within `reach` metres: a box of its airframe, engines or
 * control surfaces that it does not start in, or that it starts in and does not leave within
 * 3 m, as through a wing it can not climb out of; or a propeller's disc.
 */
static bool Test_MountStrikesOwn(const PMoveAircraft *a, int32_t mount, const Vec3 dir, float reach) {

  const Vec3 muzzle = a->mounts[mount].gun;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const PMoveZone zone = a->hitZones[i];
    if (zone == PM_ZONE_PILOT || (zone >= PM_ZONE_GUNNER && zone < PM_ZONE_GUNNER + MAX_AIRCRAFT_MOUNTS)) {
      continue;
    }

    float enter, leave;
    if (!Test_RayInterval(muzzle, dir, a->hitBoxes[i], &enter, &leave)) {
      continue;
    }

    if (enter > 0.f ? enter < reach : leave > 3.f) {
      return true;
    }
  }

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *p = &a->propellers[i];
    if (fabsf(dir.x) < 1e-6f) {
      continue;
    }

    const float t = (p->hub.x - muzzle.x) / dir.x;
    if (t > 0.f && t < reach) {
      const float dy = muzzle.y + t * dir.y - p->hub.y, dz = muzzle.z + t * dir.z - p->hub.z;
      if (sqrtf(dy * dy + dz * dz) < p->radius + .1f) {
        return true;
      }
    }
  }

  return false;
}

/**
 * @return The direction, in the aircraft's space, at the bearing to the left, and the elevation.
 */
static Vec3 Test_MountDirection(float bearing, float elevation) {
  const float b = Radians(bearing), e = Radians(elevation);
  return MakeVec3(cosf(e) * cosf(b), cosf(e) * sinf(b), sinf(e));
}

/**
 * @brief Every flexible gun's arcs exclude its own aircraft: a bullet fired anywhere within them, to
 * either side, at every 2.5 degrees of bearing and elevation and as far as 60 m, strikes none of
 * its airframe, its engines, its surfaces, or the discs of its propellers. A gunner is a part of the
 * aircraft that bullets strike, in a box about his gun, and each mount has a zone of its own.
 */
START_TEST(check_Aces_MountArcs) {

  int32_t mounts = 0, rays = 0;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    int32_t gunners = 0;
    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      if (a->hitZones[j] >= PM_ZONE_GUNNER) {
        const int32_t mount = a->hitZones[j] - PM_ZONE_GUNNER;
        ck_assert_msg(mount < a->numMounts, "%s: a gunner for a mount it has not", a->name);
        ck_assert_msg(Box3_ContainsPoint(a->hitBoxes[j], a->mounts[mount].gun), "%s: gun %d outside its gunner", a->name, mount);
        gunners++;
      }
    }
    ck_assert_msg(gunners == a->numMounts, "%s: %d gunners for %d mounts", a->name, gunners, a->numMounts);

    for (int32_t m = 0; m < a->numMounts; m++) {
      const PMoveMount *mount = &a->mounts[m];
      mounts++;

      ck_assert_float_ge(mount->bearingMin, 0.f);
      ck_assert_float_le(mount->bearingMax, 180.f);
      ck_assert_float_lt(mount->bearingMin, mount->bearingMax);
      ck_assert_float_lt(mount->elevationMin, mount->elevationMax);

      for (float bearing = mount->bearingMin; bearing <= mount->bearingMax; bearing += 2.5f) {
        for (float elevation = mount->elevationMin; elevation <= mount->elevationMax; elevation += 2.5f) {
          for (float side = -1.f; side <= 1.f; side += 2.f) {
            const Vec3 dir = Test_MountDirection(side * bearing, elevation);

            ck_assert_msg(Pm_MountBears(a, m, dir), "%s mount %d does not bear on its own arc", a->name, m);
            ck_assert_msg(!Test_MountStrikesOwn(a, m, dir, 60.f), "%s mount %d strikes its own aircraft at bearing %.1f, elevation %.1f",
                          a->name, m, side * bearing, elevation);
            rays++;
          }
        }
      }

      // and does not bear on the aircraft's own nose line, or tail, beyond its arcs
      if (mount->bearingMax < 170.f) {
        ck_assert(!Pm_MountBears(a, m, Test_MountDirection(mount->bearingMax + 5.f, mount->elevationMin)));
      }
      ck_assert(!Pm_MountBears(a, m, Test_MountDirection(mount->bearingMin, mount->elevationMax + 5.f)));
    }
  }

  printf("arcs: %d mounts, %d rays, none strikes its own aircraft\n", mounts, rays);
  ck_assert_int_eq(mounts, 8);
} END_TEST

/**
 * @brief A gunner's burst, aimed along Pm_GunLead from his mount on an aircraft flying at 40 m/s, hits
 * an aircraft holding a straight course: at the centre of each mount's arcs, 150, 300 and 400 m
 * off, crossing and closing. The bullet is flown with its drag and gravity, and passes within a
 * metre of the target's centre.
 */
START_TEST(check_Aces_GunnerLead) {

  const Vec3 velocity = MakeVec3(40.f, 0.f, 0.f);
  float worst = 0.f;
  int32_t shots = 0;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t m = 0; m < a->numMounts; m++) {
      const PMoveMount *mount = &a->mounts[m];

      const Vec3 centre = Test_MountDirection(.5f * (mount->bearingMin + mount->bearingMax),
                                              .5f * (mount->elevationMin + mount->elevationMax));

      const float ranges[] = { 150.f, 300.f, 400.f };
      const Vec3 courses[] = {
        { { 45.f, -35.f, 0.f } },
        { { 30.f, 40.f, 6.f } },
        { { -50.f, 10.f, -4.f } },
      };

      for (size_t r = 0; r < lengthof(ranges); r++) {
        for (size_t c = 0; c < lengthof(courses); c++) {

          // the aircraft's axes are the world's, nose along x and left along y
          const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f);
          const Vec3 muzzle = Vec3_Add(origin, mount->gun);
          const Vec3 target = Vec3_Fmaf(muzzle, ranges[r], centre);

          const Vec3 dir = Pm_GunLead(muzzle, velocity, target, courses[c]);

          Vec3 bullet = muzzle, speed = Vec3_Fmaf(velocity, PM_BULLET_SPEED, dir), where = target;
          float nearest = FLT_MAX;
          for (int32_t t = 0; t < PM_BULLET_LIFE / 2; t++) {
            Pm_ProjectileMove(&bullet, &speed, PM_BULLET_DRAG, .002f);
            where = Vec3_Fmaf(where, .002f, courses[c]);
            nearest = Minf(nearest, Vec3_Distance(bullet, where));
          }

          ck_assert_msg(nearest < 1.f, "%s mount %d, %.0f m, course %zu: passes %.2f m", a->name, m, ranges[r], c, nearest);
          worst = Maxf(worst, nearest);
          shots++;
        }
      }
    }
  }

  printf("gunner lead: %d shots, the worst passes %.2f m from the target\n", shots, worst);
  ck_assert_int_gt(shots, 0);
} END_TEST

/**
 * @brief A gunner picks the nearest aircraft that his gun bears on, in range: not one out of his arcs
 * however near, not one beyond the range, and none if there is none. Beyond the nearest, he picks
 * the next when it is gone.
 */
START_TEST(check_Aces_MountChoose) {

  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("gotha-g5"));
  ck_assert_int_eq(a->numMounts, 2);

  // the rear gunner's
  const PMoveMount *rear = &a->mounts[1];
  const float bearing = .5f * (rear->bearingMin + rear->bearingMax);
  const float elevation = .5f * (rear->elevationMin + rear->elevationMax);

  Vec3 positions[5];
  positions[0] = Vec3_Fmaf(rear->gun, 250.f, Test_MountDirection(bearing, elevation));
  positions[1] = Vec3_Fmaf(rear->gun, 120.f, Test_MountDirection(-bearing, elevation));
  positions[2] = Vec3_Fmaf(rear->gun, 40.f, Test_MountDirection(0.f, 0.f));
  positions[3] = Vec3_Fmaf(rear->gun, 60.f, Test_MountDirection(180.f, 0.f));
  positions[4] = Vec3_Fmaf(rear->gun, 700.f, Test_MountDirection(bearing, elevation));

  // the nearest he bears on is the second, though the third and fourth are nearer: the third is on
  // his nose, and the fourth is in his tail's shadow
  ck_assert_int_eq(Pm_MountChoose(a, 1, positions, 5, PM_GUNNER_RANGE), 1);

  // with the second gone, the first, and beyond it only one out of range
  positions[1] = positions[0];
  positions[0] = positions[4];
  ck_assert_int_eq(Pm_MountChoose(a, 1, positions, 5, PM_GUNNER_RANGE), 1);
  ck_assert_int_eq(Pm_MountChoose(a, 1, positions, 1, PM_GUNNER_RANGE), -1);

  // the nose gunner has the third, which is nearly on his nose, and not those astern
  ck_assert_int_eq(Pm_MountChoose(a, 0, positions, 5, PM_GUNNER_RANGE), 2);
  positions[2] = Vec3_Fmaf(a->mounts[0].gun, 5.f, Test_MountDirection(0.f, 0.f));
  ck_assert_int_eq(Pm_MountChoose(a, 0, positions, 5, PM_GUNNER_RANGE), -1);

  // and none, or a mount that does not exist, picks nothing
  ck_assert_int_eq(Pm_MountChoose(a, 0, positions, 0, PM_GUNNER_RANGE), -1);
  ck_assert_int_eq(Pm_MountChoose(a, 2, positions, 5, PM_GUNNER_RANGE), -1);

  // a better gunner reacts sooner and spreads his burst less
  ck_assert_float_lt(Pm_GunnerSpread(1.f), Pm_GunnerSpread(.5f));
  ck_assert_float_lt(Pm_GunnerSpread(.5f), Pm_GunnerSpread(0.f));
  ck_assert_uint_lt(Pm_GunnerReaction(1.f), Pm_GunnerReaction(0.f));

  printf("gunner: skill 0, 0.5, 1 spreads %.1f, %.1f, %.1f degrees and reacts in %u, %u, %u ms\n",
         Degrees(Pm_GunnerSpread(0.f)), Degrees(Pm_GunnerSpread(.5f)), Degrees(Pm_GunnerSpread(1.f)),
         Pm_GunnerReaction(0.f), Pm_GunnerReaction(.5f), Pm_GunnerReaction(1.f));
} END_TEST

/**
 * @brief Puts the aircraft at rest on the field, on its wheels.
 */
static void Test_Ground(Test_Flight *t, int32_t index, float speed) {

  Test_Launch(t, index, 0.f, 0.f, PM_STEP_HEIGHT + 2.f);

  t->pm.Trace = Test_TraceField;
  t->pm.bounds = t->aircraft->bounds;
  t->pm.s.params.bounds = t->aircraft->bounds;

  // arriving at a spawn point settles it on its wheels and tail skid, as the game does, where it
  // would otherwise start a hair above the ground, in flight
  t->pm.s.flags |= PMF_TIME_TELEPORT;
  const float throttle = t->controls.throttle;
  t->controls.throttle = 0.f;
  Test_Step(t);
  t->controls.throttle = throttle;

  Vec3 forward;
  Vec3_Vectors(t->pm.s.viewAngles, &forward, NULL, NULL);
  t->pm.s.velocity = Vec3_Scale(Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f)), speed);
}

/**
 * @brief Each aircraft arriving at a spawn point on the field, lifted by the step height as every
 * spawn is, starts at rest on its wheels and its tail skid, at its three-point attitude, and stays
 * there; arriving at a spawn point high above it, it starts in flight, at 85% of its top speed.
 */
START_TEST(check_Aces_GroundStart) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, 0.f, 0.f, PM_STEP_HEIGHT + 2.f);
    t.pm.Trace = Test_TraceField;
    t.pm.s.flags |= PMF_TIME_TELEPORT;
    t.controls.throttle = 0.f;

    for (int32_t j = 0; j < 2000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    Vec3 forward;
    Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
    const float pitch = Degrees(asinf(forward.z));

    printf("%s: starts on the field at %.2f m/s, its nose %.1f degrees up, rated %.1f\n", t.aircraft->name, Test_Speed(&t), pitch, t.aircraft->groundPitch);

    ck_assert(t.pm.s.flags & PMF_ON_GROUND);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));
    ck_assert_float_lt(Test_Speed(&t), .5f);
    ck_assert_float_eq_tol(pitch, t.aircraft->groundPitch, 1.f);

    Test_Launch(&t, i, 0.f, 0.f, 1000.f);
    t.pm.Trace = Test_TraceField;
    t.pm.s.flags |= PMF_TIME_TELEPORT;
    Test_Step(&t);

    ck_assert(!(t.pm.s.flags & PMF_ON_GROUND));
    ck_assert_float_gt(Test_Speed(&t), .8f * t.aircraft->maxSpeed);
  }
} END_TEST

/**
 * @return The net turn of the aircraft's propellers: 1 if they turn clockwise as its pilot sees them,
 * -1 if the other way, and 0 if they cancel.
 */
static float Test_NetSpin(const PMoveAircraft *a) {

  float spin = 0.f;
  for (int32_t i = 0; i < a->numPropellers; i++) {
    spin += a->propellers[i].spin;
  }

  return spin / a->numPropellers;
}

/**
 * @brief The range, in metres, in which an aircraft lifts off the field, in still air, on its
 * three-point attitude: a light single-engined aircraft in about 50 to 260 m, and a heavy one in about
 * 100 to 450 m. The only published figure found is an estimate, of 140 m, for the Camel at its
 * maximum weight at sea level, by aircraftinvestigation.info. Pilots took off into the wind, which
 * shortens the run by a third or more, so the figures that they quote are shorter than still air's.
 */
static void Test_TakeOffRange(const PMoveAircraft *a, float *min, float *max) {
  *min = a->mass > 1300.f ? 100.f : 50.f;
  *max = a->mass > 1300.f ? 450.f : 260.f;
}

/**
 * @brief From rest on the field, at full throttle, each aircraft, flown as a bot flies it, holds its
 * nose straight with the rudder against the propeller's swing, rolls, gathers speed as its wing
 * takes its weight off its wheels, lifts off within the range of a WWI aircraft's take-off, and
 * climbs through 10 m.
 */
START_TEST(check_Aces_TakeOff) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 0.f);

    const float rest = t.pm.s.origin.z;

    float run = 0.f, liftSpeed = 0.f, liftTime = 0.f, drift = 0.f;
    bool lifted = false;

    int32_t j;
    for (j = 0; j < 60 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 10.f; j++) {

      // a bot on the ground, and then the stick a little back, and the wings held level against the
      // torque, which rolls the aircraft as it lifts off
      if (t.pm.s.flags & PMF_ON_GROUND) {
        Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
      } else {
        Test_HoldWings(&t);
        t.controls.rudder = 0.f;
      }
      Test_Step(&t);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));

      if (!lifted) {
        drift = Maxf(drift, fabsf(t.pm.s.viewAngles.y));
        if (!(t.pm.s.flags & PMF_ON_GROUND) && j > 0) {
          lifted = true;
          run = t.pm.s.origin.x;
          liftSpeed = Test_Speed(&t);
          liftTime = j * TEST_MSEC / 1000.f;
        }
      }
    }

    printf("%s: lifts off in %.0f m and %.1f s at %.1f m/s, holding its nose within %.1f degrees, "
           "and climbs through 10 m in %.0f m and %.1f s at %.1f m/s\n", t.aircraft->name, run, liftTime, liftSpeed, drift,
           t.pm.s.origin.x, j * TEST_MSEC / 1000.f, Test_Speed(&t));

    float min, max;
    Test_TakeOffRange(t.aircraft, &min, &max);

    ck_assert(lifted);
    ck_assert_float_gt(t.pm.s.origin.z, rest + 10.f);
    ck_assert_float_ge(run, min);
    ck_assert_float_le(run, max);
    ck_assert_float_lt(drift, 10.f);
    ck_assert_float_ge(liftSpeed, .8f * t.aircraft->stallSpeed);
    ck_assert_float_le(liftSpeed, 1.5f * t.aircraft->stallSpeed);
  }
} END_TEST

/**
 * @brief From rest on the field at full throttle, with the rudder holding the nose straight on the
 * ground, the stick half back once the aircraft nears its flying speed, and the ailerons never
 * touched, each aircraft flies off without striking a wingtip: the torque its wheels bore takes it
 * as the ground falls away, over PM_LIFT_OFF_HEIGHT, not in one step as the gear leaves it, so that
 * a pilot has the height in which to answer it.
 */
START_TEST(check_Aces_TakeOffTorque) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 0.f);

    const float rest = t.pm.s.origin.z;
    float bank = 0.f;

    for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 3.f; j++) {

      if (t.pm.s.flags & PMF_ON_GROUND) {
        Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
      } else {
        t.controls.rudder = 0.f;
      }
      t.controls.elevator = Test_Speed(&t) > .9f * t.aircraft->stallSpeed ? .5f : 0.f;
      t.controls.aileron = 0.f;

      Test_Step(&t);
      ck_assert_msg(!(t.pm.s.flags & PMF_CRASHED), "%s crashed flying off", t.aircraft->name);

      bank = Maxf(bank, fabsf(t.pm.s.viewAngles.z));
    }

    printf("%s: flown off with the ailerons untouched, banks %.1f degrees at most below 3 m\n", t.aircraft->name, bank);

    ck_assert_float_gt(t.pm.s.origin.z, rest + 3.f);
    ck_assert_float_lt(bank, 10.f);
  }
} END_TEST

/**
 * @brief From rest on the field at full throttle, with the stick centred and the rudder holding the
 * nose straight, each aircraft raises its tail as the air builds over its tailplane and flies off
 * once its wing carries it, at about PM_TRIM_SPEED times its stalling speed, and climbs away rather
 * than settling back: it needs no up-elevator to leave the ground.
 */
START_TEST(check_Aces_TakeOffCentred) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 0.f);

    const float rest = t.pm.s.origin.z;

    float run = 0.f, liftSpeed = 0.f, liftTime = 0.f, tail = 90.f;
    bool lifted = false;

    int32_t j;
    for (j = 0; j < 90 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 10.f; j++) {

      if (t.pm.s.flags & PMF_ON_GROUND) {
        Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
        t.controls.elevator = 0.f;
      } else {
        Test_HoldWings(&t);
        t.controls.rudder = 0.f;
      }
      Test_Step(&t);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));

      if (!lifted) {
        Vec3 forward;
        Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
        tail = Minf(tail, Degrees(asinf(forward.z)));

        if (!(t.pm.s.flags & PMF_ON_GROUND)) {
          lifted = true;
          run = t.pm.s.origin.x;
          liftSpeed = Test_Speed(&t);
          liftTime = j * TEST_MSEC / 1000.f;
        }
      }
    }

    printf("%s: with the stick centred, lifts off in %.0f m and %.1f s at %.1f m/s, its nose down to %.1f degrees "
           "from its three-point %.1f\n", t.aircraft->name, run, liftTime, liftSpeed, tail, t.aircraft->groundPitch);

    ck_assert(lifted);
    ck_assert_float_gt(t.pm.s.origin.z, rest + 10.f);

    // its tail came up from its skid
    ck_assert_float_lt(tail, t.aircraft->groundPitch - 1.f);
    ck_assert_float_ge(liftSpeed, .9f * t.aircraft->stallSpeed);
    ck_assert_float_le(liftSpeed, 1.8f * t.aircraft->stallSpeed);
    ck_assert_float_le(run, 600.f);
  }
} END_TEST

/**
 * @brief The ground at z = 0 as far as the edge, at x = 100, and beyond it a slope that falls away at
 * the given tangent, or a cliff if it is steep.
 */
static float testEdgeSlope;

static float Test_EdgeHeight(float x) {
  return x < 100.f ? 0.f : -(x - 100.f) * testEdgeSlope;
}

static CollisionTrace Test_TraceEdge(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };

  if (start.z + bounds.mins.z < Test_EdgeHeight(start.x) - .001f) {
    trace.startSolid = true;
    trace.allSolid = end.z + bounds.mins.z < Test_EdgeHeight(end.x) - .001f;
    trace.fraction = 0.f;
    trace.end = start;
    trace.plane.normal = Vec3_Up();
    return trace;
  }

  float clear = 0.f;
  for (int32_t i = 1; i <= 64; i++) {
    const Vec3 point = Vec3_Mix(start, end, i / 64.f);
    if (point.z + bounds.mins.z < Test_EdgeHeight(point.x) - .001f) {

      float hit = i / 64.f;
      for (int32_t j = 0; j < 12; j++) {
        const float mid = .5f * (clear + hit);
        const Vec3 p = Vec3_Mix(start, end, mid);
        if (p.z + bounds.mins.z < Test_EdgeHeight(p.x) - .001f) {
          hit = mid;
        } else {
          clear = mid;
        }
      }

      trace.fraction = clear;
      trace.end = Vec3_Mix(start, end, clear);
      trace.plane.normal = Vec3_Normalize(MakeVec3(trace.end.x < 100.f ? 0.f : testEdgeSlope, 0.f, 1.f));
      return trace;
    }
    clear = i / 64.f;
  }

  return trace;
}

/**
 * @brief Rolling at a flyable speed, 1.5 times its stalling speed, off a crest, down a steep slope or
 * off a cliff, an aircraft leaves the ground and flies its own path: it is not on the ground .3 to .6 s after
 * its wheels pass the edge, its descent is not the ground's, which it would follow if the ground
 * snapped it back, and it is not wrecked.
 */
START_TEST(check_Aces_LeavesTheGround) {

  const float slopes[] = { .05f, .1f, .27f, .7f, 100.f };

  for (size_t k = 0; k < lengthof(slopes); k++) {
    for (int32_t i = 0; i < Pm_NumAircraft(); i++) {

      testEdgeSlope = slopes[k];

      Test_Flight t;
      Test_Ground(&t, i, 0.f);
      t.pm.Trace = Test_TraceEdge;
      t.pm.s.origin.x = 40.f;
      t.pm.s.velocity = MakeVec3(1.5f * t.aircraft->stallSpeed, 0.f, 0.f);

      float since = -1.f, drop = 0.f, ground = 0.f;
      for (int32_t j = 0; j < 12 * 1000 / TEST_MSEC && since < 1.f; j++) {
        if (t.pm.s.flags & PMF_ON_GROUND) {
          Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
          t.controls.elevator = 0.f;
        }
        Test_Step(&t);
        ck_assert(!(t.pm.s.flags & PMF_CRASHED));

        // measured from where its wheels are well past the edge
        if (t.pm.s.origin.x > 100.f + 1.f) {
          if (since < 0.f) {
            since = 0.f;
          }
          since += TEST_MSEC / 1000.f;

          // after a moment to clear the edge it is airborne; a gentle slope may let it settle back
          // on to the ground later, but not snap it there
          if (since > .3f && since < .6f && (t.pm.s.flags & PMF_ON_GROUND)) {
            ground = since;
          }
          drop = Test_EdgeHeight(t.pm.s.origin.x) - (t.pm.s.origin.z + t.aircraft->bounds.mins.z);
        }
      }

      printf("%s: off an edge falling away at %.2f it flies %.1f m clear of the ground after 1 s%s\n", t.aircraft->name, slopes[k], -drop,
             ground > 0.f ? ", and is back on it" : "");
      fflush(stdout);

      ck_assert(since >= 1.f);

      // snapped back to the ground it would follow it down, and be on it; flying its own path it is
      // clear of it by the ground's fall less its own, which a slope of a few degrees leaves little of
      ck_assert_msg(ground == 0.f, "%s is on the ground at %.1f s off the edge", t.aircraft->name, ground);
      if (slopes[k] >= .27f) {
        ck_assert_float_gt(-drop, 1.f);
      }
    }
  }
} END_TEST

/**
 * @brief Rolling ground: level as far as x = 0, and beyond it the sloped tops of brushes, which meet
 * in seams every TEST_SEAM metres, their grades changing by 3% or 6% at each.
 */
#define TEST_SEAM 16.f

static const float testSeamGrades[] = { .03f, 0.f, -.03f, -.03f, 0.f, .03f, .03f, -.03f, 0.f, .03f, -.03f, 0.f };

/**
 * @return The ground's grade at x, and its height there.
 */
static float Test_SeamHeight(float x, float *grade) {

  float z = 0.f;
  *grade = 0.f;

  for (size_t i = 0; x > 0.f; i++) {
    *grade = testSeamGrades[i % lengthof(testSeamGrades)];
    z += *grade * Minf(x, TEST_SEAM);
    x -= TEST_SEAM;
  }

  return z;
}

/**
 * @return The height at which the ground meets the bottom of a box, at x, of the half width: a
 * brush's top is met as its plane pushed out by the box, so that the box rests on the highest of the
 * planes of those it spans, at its corners.
 */
static float Test_SeamGround(float x, float half, Vec3 *normal) {

  float best = -FLT_MAX;

  for (float edge = TEST_SEAM * floorf((x - half) / TEST_SEAM); edge < x + half; edge += TEST_SEAM) {
    float grade;
    const float z = Test_SeamHeight(edge + .5f * TEST_SEAM, &grade);
    const float top = z + grade * (Clampf(x - half, edge, edge + TEST_SEAM) - (edge + .5f * TEST_SEAM));
    const float h = Maxf(top, z + grade * (Clampf(x + half, edge, edge + TEST_SEAM) - (edge + .5f * TEST_SEAM)));
    if (h > best) {
      best = h;
      *normal = Vec3_Normalize(MakeVec3(-grade, 0.f, 1.f));
    }
  }

  return best;
}

static bool Test_SeamSolid(const Vec3 point, const Box3 bounds, Vec3 *normal) {
  return point.z + bounds.mins.z < Test_SeamGround(point.x + .5f * (bounds.mins.x + bounds.maxs.x), .5f * (bounds.maxs.x - bounds.mins.x), normal) - .001f;
}

static CollisionTrace Test_TraceSeams(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };
  Vec3 normal;

  if (Test_SeamSolid(start, bounds, &normal)) {
    trace.startSolid = true;
    trace.allSolid = Test_SeamSolid(end, bounds, &normal);
    if (trace.allSolid) {
      trace.fraction = 0.f;
      trace.end = start;
      trace.plane.normal = Vec3_Up();
    }
    return trace;
  }

  float clear = 0.f;
  for (int32_t i = 1; i <= 64; i++) {
    if (Test_SeamSolid(Vec3_Mix(start, end, i / 64.f), bounds, &normal)) {

      float hit = i / 64.f;
      for (int32_t j = 0; j < 16; j++) {
        const float mid = .5f * (clear + hit);
        if (Test_SeamSolid(Vec3_Mix(start, end, mid), bounds, &normal)) {
          hit = mid;
        } else {
          clear = mid;
        }
      }

      Test_SeamSolid(Vec3_Mix(start, end, hit), bounds, &normal);

      trace.fraction = clear;
      trace.end = Vec3_Mix(start, end, clear);
      trace.plane.normal = normal;
      return trace;
    }
    clear = i / 64.f;
  }

  return trace;
}

/**
 * @brief Taxiing at 10 m/s with the stick back, over ground whose grade changes at seams between its
 * brushes, each aircraft stays on its wheels: it does not hop off a crest, its wheels' height above
 * the ground does not step from one move to the next, and its nose does not lurch as it crosses a
 * seam, but follows the ground beneath its wheels and skid.
 */
START_TEST(check_Aces_RollsOverSeams) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 10.f);
    t.pm.Trace = Test_TraceSeams;
    t.pm.s.origin.x = -20.f;

    int32_t airborne = 0;
    float step = 0.f, lurch = 0.f, height = 0.f, pitch = 0.f, rate = 0.f;

    for (int32_t j = 0; j < 30 * 1000 / TEST_MSEC && t.pm.s.origin.x < 12.f * TEST_SEAM; j++) {

      Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
      t.controls.elevator = .5f;
      t.controls.throttle = Clampf(.3f + .3f * (10.f - Test_Speed(&t)), 0.f, 1.f);

      Test_Step(&t);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));

      Vec3 forward, right, up;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, &right, &up);

      const Vec3 wheels = Vec3_Fmaf(Vec3_Fmaf(t.pm.s.origin, t.aircraft->wheels.x, forward), t.aircraft->wheels.z, up);
      float grade;
      const float h = wheels.z - Test_SeamHeight(wheels.x, &grade);
      const float p = Degrees(asinf(forward.z));
      const float r = (p - pitch) / (TEST_MSEC / 1000.f);

      if (t.pm.s.origin.x > 0.f) {
        airborne += !(t.pm.s.flags & PMF_ON_GROUND);
        step = Maxf(step, fabsf(h - height));
        lurch = Maxf(lurch, fabsf(r - rate));
      }

      height = h;
      pitch = p;
      rate = r;
    }

    printf("%s: over seams at 10 m/s, airborne %d moves, its wheels step %.3f m, its pitch rate %.1f degrees per second, in a move\n",
           t.aircraft->name, airborne, step, lurch);

    ck_assert_float_gt(t.pm.s.origin.x, 12.f * TEST_SEAM);
    ck_assert_int_eq(airborne, 0);
    ck_assert_float_lt(step, .02f);
    ck_assert_float_lt(lurch, 10.f);
  }
} END_TEST

/**
 * @return The aircraft's heading, in degrees from -180 to 180, to the left of the field's x axis.
 */
static float Test_Heading(const Test_Flight *t) {
  return ClampEuler(t->pm.s.viewAngles.y + 180.f) - 180.f;
}

/**
 * @brief On the takeoff roll at full power with no rudder, each aircraft swings, to the side opposite
 * its propeller's turn: left for one that turns clockwise as its pilot sees it. Propellers that turn
 * opposite ways cancel, and hold it straight. A swing not caught may grow into a ground loop, which
 * check_Aces_GroundLoop judges: here, only the way it first swings is.
 */
START_TEST(check_Aces_TakeOffSwing) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 0.f);
    t.controls.elevator = .5f;

    float swing = 0.f;
    for (int32_t j = 0; j < 6 * 1000 / TEST_MSEC && (j == 0 || (t.pm.s.flags & PMF_ON_GROUND)); j++) {
      Test_Step(&t);
      if (t.pm.s.flags & PMF_CRASHED) {
        break;
      }
      if (fabsf(Test_Heading(&t)) > fabsf(swing)) {
        swing = Test_Heading(&t);
      }
    }

    const float spin = Test_NetSpin(t.aircraft);

    printf("%s: with no rudder, swings %.1f degrees to the %s in 6 s of its takeoff roll\n", t.aircraft->name,
           fabsf(swing), swing > 0.f ? "left" : "right");

    if (fabsf(spin) > .5f) {
      ck_assert_float_gt(spin * swing, 1.f);
    } else {
      ck_assert_float_lt(fabsf(swing), 1.f);
    }
  }
} END_TEST

/**
 * @brief Rolls the aircraft along the field, its rudder worked as a pilot catches a swing: against
 * the rate at which its nose swings, and back toward its heading, from `delay` seconds; or not at
 * all, if `delay` is negative. It starts swinging at `swing` degrees per second, at `speed`, its
 * throttle closed and its stick at `elevator`, eased back to .8 below .6 of its stalling speed.
 * Returns the most, in degrees, that its nose turned from its heading; and its roll, in degrees,
 * the most it rolled from level, and whether it crashed.
 */
static float Test_GroundLoop(int32_t index, float speed, float elevator, float swing, float delay, float *roll, bool *crashed) {

  Test_Flight t;
  Test_Ground(&t, index, speed);
  t.controls.throttle = 0.f;
  t.pm.s.angularVelocity.y = Radians(swing);

  float off = 0.f, most = 0.f, previous = Test_Heading(&t);
  *roll = 0.f;

  for (int32_t j = 0; j < 30 * 1000 / TEST_MSEC && Test_Speed(&t) > .3f; j++) {

    t.controls.elevator = Test_Speed(&t) < .6f * t.aircraft->stallSpeed ? .8f : elevator;
    t.controls.rudder = 0.f;
    if (delay >= 0.f && j * TEST_MSEC / 1000.f >= delay) {
      t.controls.rudder = Clampf(-6.f * t.pm.s.angularVelocity.y + 4.f * Radians(off), -1.f, 1.f);
    }

    Test_Step(&t);
    if (t.pm.s.flags & PMF_CRASHED) {
      break;
    }

    const float heading = Test_Heading(&t);
    off += ClampEuler(heading - previous + 180.f) - 180.f;
    previous = heading;

    most = Maxf(most, fabsf(off));
    *roll = Maxf(*roll, fabsf(t.pm.s.viewAngles.z > 180.f ? t.pm.s.viewAngles.z - 360.f : t.pm.s.viewAngles.z));
  }

  *crashed = t.pm.s.flags & PMF_CRASHED;
  return delay < 0.f ? off : most;
}

/**
 * @brief A tail-dragger's centre of gravity sits behind its main wheels, so a swing on the ground,
 * once started, grows: rolling on its wheels, its tail up, at nine tenths of its stalling speed, a
 * biplane fighter's swing of 5 degrees per second not caught turns it round into a ground loop. A
 * mild one, as a wide-tracked Nieuport 11's, leaves it facing back the way it came; a severe one, as a
 * narrow-tracked Camel's, tips it onto its wing, which strikes the ground. The rudder, put against it
 * within half a second, catches every aircraft's swing, on its wheels or on its three points.
 */
START_TEST(check_Aces_GroundLoop) {

  const char *fighters[] = {
    "spad-s7", "fokker-dr1", "sopwith-camel", "nieuport-11", "raf-se5a", "airco-dh2", "ansaldo-sva5", "spad-s13",
    "fokker-d7", "pfalz-d3", "albatros-d5", "sopwith-triplane", "siemens-schuckert-d4", "nieuport-17",
  };

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    float roll;
    bool crashed;

    const float wheels = Test_GroundLoop(i, .9f * a->stallSpeed, -.2f, 5.f, .5f, &roll, &crashed);
    ck_assert_msg(!crashed && wheels < 30.f, "%s swings %.0f degrees on its wheels, caught", a->name, wheels);

    const float three = Test_GroundLoop(i, .85f * a->stallSpeed, .8f, 5.f, .5f, &roll, &crashed);
    ck_assert_msg(!crashed && three < 30.f, "%s swings %.0f degrees on its three points, caught", a->name, three);

    const float loop = Test_GroundLoop(i, .9f * a->stallSpeed, -.2f, 5.f, -1.f, &roll, &crashed);

    printf("%s: a swing on its wheels, caught, turns it %.0f degrees; on its three points, %.0f; not caught, "
           "%.0f degrees%s\n", a->name, wheels, three, loop, crashed ? ", and it crashes" : "");

    for (size_t j = 0; j < lengthof(fighters); j++) {
      if (!strcmp(a->name, fighters[j])) {
        ck_assert_msg(crashed || fabsf(loop) > 90.f, "%s does not ground loop", a->name);
      }
    }
  }

  float roll;
  bool crashed;

  const float mild = Test_GroundLoop(Pm_AircraftIndex("nieuport-11"), .9f * Pm_Aircraft(Pm_AircraftIndex("nieuport-11"))->stallSpeed, -.2f, 5.f, -1.f, &roll, &crashed);
  ck_assert(!crashed);
  ck_assert_float_gt(fabsf(mild), 135.f);

  Test_GroundLoop(Pm_AircraftIndex("sopwith-camel"), .9f * Pm_Aircraft(Pm_AircraftIndex("sopwith-camel"))->stallSpeed, -.2f, 5.f, -1.f, &roll, &crashed);
  ck_assert(crashed);
  ck_assert_float_gt(roll, 5.f);
} END_TEST

/**
 * @brief Flies the aircraft level at 10 m, hands on the stick, for twenty seconds, in the wind, which
 * it enters already moving with: its airspeed is what it would have in calm air. Returns where it ends.
 */
static Vec3 Test_Drift(int32_t index, const PMoveWind *wind, float *airspeed) {

  Pm_SetWind(wind);

  Test_Flight t;
  Test_Launch(&t, index, .8f * Pm_Aircraft(index)->maxSpeed, 0.f, 10.f);
  t.pm.Trace = Test_TraceField;
  t.pm.bounds = t.aircraft->bounds;

  // already moving with the air
  t.pm.s.velocity = Vec3_Add(t.pm.s.velocity, Pm_WindAt(t.pm.s.origin, 10.f));

  for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {
    Test_HoldAltitude(&t, 10.f);
    Test_Step(&t);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));
  }

  *airspeed = Vec3_Length(Vec3_Subtract(t.pm.s.velocity, Pm_WindAt(t.pm.s.origin, t.pm.s.origin.z)));

  Pm_SetWind(NULL);
  return t.pm.s.origin;
}

/**
 * @brief An aircraft flying level in a wind flies the same through the air, and so is carried over the
 * ground at the wind's speed, toward its angle, whichever way the aircraft points.
 */
START_TEST(check_Aces_WindDrift) {

  const PMoveWind wind = { .speed = 10.f, .angle = 60.f };
  const Vec3 expected = Vec3_Scale(MakeVec3(cosf(Radians(60.f)), sinf(Radians(60.f)), 0.f), 10.f * 20.f);

  const char *name = "sopwith-camel";
  const int32_t index = Pm_AircraftIndex(name);

  float calmSpeed, windSpeed;
  const Vec3 calm = Test_Drift(index, NULL, &calmSpeed);
  const Vec3 blown = Test_Drift(index, &wind, &windSpeed);

  const Vec3 drift = Vec3_Subtract(blown, calm);

  printf("%s: in a 10 m/s wind, flown level for 20 s, it drifts (%.1f, %.1f) m, expected (%.1f, %.1f); airspeed %.2f in the wind, %.2f in calm air\n",
         name, drift.x, drift.y, expected.x, expected.y, windSpeed, calmSpeed);

  ck_assert_float_lt(Vec3_Distance(drift, expected), 12.f);
  ck_assert_float_eq_tol(windSpeed, calmSpeed, 1.f);
} END_TEST

/**
 * @brief The wind is a deterministic function of its inputs: the same at the same place and time, however
 * often it is asked, stronger with height, calm when calm, and gusting and turbulent as it is set to.
 */
START_TEST(check_Aces_WindField) {

  const Vec3 origin = MakeVec3(100.f, -50.f, 5.f);

  Pm_SetWind(NULL);
  ck_assert(Vec3_Equal(Pm_WindAt(origin, 10.f), Vec3_Zero()));

  PMoveWind wind = { .speed = 8.f, .angle = 90.f };
  Pm_SetWind(&wind);

  const Vec3 surface = Pm_WindAt(origin, PM_WIND_REFERENCE_HEIGHT);
  const Vec3 high = Pm_WindAt(origin, 100.f);
  ck_assert_float_eq_tol(Vec3_Length(surface), 8.f, .01f);
  ck_assert_float_eq_tol(surface.y, 8.f, .01f);
  ck_assert_float_gt(Vec3_Length(high), 1.3f * Vec3_Length(surface));
  ck_assert_float_lt(Vec3_Length(Pm_WindAt(origin, 1.f)), Vec3_Length(surface));

  wind.gust = 4.f;
  wind.turbulence = 2.f;
  Pm_SetWind(&wind);

  float lowest = 1e9f, highest = 0.f;
  for (uint32_t time = 0; time < 60000; time += 250) {
    Pm_SetWindTime(time);
    const Vec3 a = Pm_WindAt(origin, 10.f);
    const Vec3 b = Pm_WindAt(origin, 10.f);
    ck_assert(Vec3_Equal(a, b));

    lowest = Minf(lowest, a.y);
    highest = Maxf(highest, a.y);
  }

  printf("a wind of 8 m/s gusting 4 m/s at 10 m over a minute: %.1f to %.1f m/s\n", lowest, highest);
  ck_assert_float_lt(lowest, 7.f);
  ck_assert_float_gt(highest, 9.f);
  ck_assert_float_ge(lowest, 8.f - 4.f - 2.f - .01f);
  ck_assert_float_le(highest, 8.f + 4.f + 2.f + .01f);

  // the turbulence has died away high up
  Pm_SetWind(&(PMoveWind) { .turbulence = 3.f });
  ck_assert(Vec3_Equal(Pm_WindAt(origin, 200.f), Vec3_Zero()));

  Pm_SetWind(NULL);
  Pm_SetWindTime(0);
} END_TEST

/**
 * @brief Rolls from rest on the field at full throttle, a bot at the stick, in the wind, and returns the
 * distance along the field at which the wheels leave it.
 */
static float Test_WindRoll(int32_t index, const PMoveWind *wind, float *liftSpeed) {

  Pm_SetWind(wind);

  Test_Flight t;
  Test_Ground(&t, index, 0.f);

  float run = 0.f;
  for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC; j++) {
    if (t.pm.s.flags & PMF_ON_GROUND) {
      Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
    } else {
      Test_HoldWings(&t);
      t.controls.rudder = 0.f;
    }
    Test_Step(&t);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));

    if (!(t.pm.s.flags & PMF_ON_GROUND) && j > 0) {
      run = t.pm.s.origin.x;
      *liftSpeed = Test_Speed(&t);
      break;
    }
  }

  Pm_SetWind(NULL);
  return run;
}

/**
 * @brief Into a headwind the wing has its flying speed sooner, and the ground roll is shorter; with the
 * wind behind, it is longer.
 */
START_TEST(check_Aces_WindTakeOff) {

  const PMoveWind head = { .speed = 8.f, .angle = 180.f };
  const PMoveWind tail = { .speed = 8.f, .angle = 0.f };

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    float liftCalm, liftHead, liftTail;
    const float calm = Test_WindRoll(i, NULL, &liftCalm);
    const float into = Test_WindRoll(i, &head, &liftHead);
    const float behind = Test_WindRoll(i, &tail, &liftTail);

    printf("%s: lifts off in %.0f m in calm air, %.0f m into an 8 m/s headwind, and %.0f m with it behind (ground speed at lift-off %.1f, %.1f, %.1f)\n",
           a->name, calm, into, behind, liftCalm, liftHead, liftTail);

    ck_assert_float_gt(calm, 0.f);
    ck_assert_float_lt(into, .9f * calm);
    ck_assert_float_gt(behind, 1.1f * calm);
    ck_assert_float_lt(liftHead, liftCalm);
  }
} END_TEST

/**
 * @brief A pilot's rudder against the swing: it holds the nose to the heading.
 */
static void Test_HoldHeading(Test_Flight *t, float heading) {
  const float off = ClampEuler(t->pm.s.viewAngles.y - heading + 180.f) - 180.f;
  t->controls.rudder = Clampf(-6.f * t->pm.s.angularVelocity.y + 4.f * Radians(off), -1.f, 1.f);
}

/**
 * @brief Rolls the aircraft along the field, nose east, in a crosswind from the south, and reports the
 * most its nose turns, and how far north it is carried, over the roll's first six seconds.
 */
static void Test_CrosswindRoll(int32_t index, float speed, bool rudder, float *yaw, float *lateral, float *roll) {

  Pm_SetWind(&(PMoveWind) { .speed = speed, .angle = 90.f });

  Test_Flight t;
  Test_Ground(&t, index, 0.f);
  t.controls.elevator = .3f;

  *yaw = *lateral = *roll = 0.f;

  for (int32_t j = 0; j < 6 * 1000 / TEST_MSEC; j++) {
    t.controls.rudder = 0.f;
    if (rudder) {
      Test_HoldHeading(&t, 0.f);
    }
    Test_Step(&t);
    if (t.pm.s.flags & PMF_CRASHED) {
      break;
    }

    const float off = ClampEuler(t.pm.s.viewAngles.y + 180.f) - 180.f;
    *yaw = fabsf(off) > fabsf(*yaw) ? off : *yaw;
    *roll = Maxf(*roll, fabsf(ClampEuler(t.pm.s.viewAngles.z + 180.f) - 180.f));
  }

  *lateral = t.pm.s.origin.y;
  Pm_SetWind(NULL);
}

/**
 * @brief A crosswind on the roll pushes the aircraft sideways and turns its nose into the wind, as the
 * air strikes its fin; the rudder, held against it, keeps the nose on the heading, and the aircraft on
 * the line, to within what the wind's side force carries.
 */
START_TEST(check_Aces_WindCrosswind) {

  const char *name = "sopwith-camel";
  const int32_t index = Pm_AircraftIndex(name);

  float yaw0, side0, roll0, yaw1, side1, roll1, yaw2, side2, roll2;
  Test_CrosswindRoll(index, 0.f, false, &yaw0, &side0, &roll0);
  Test_CrosswindRoll(index, 8.f, false, &yaw1, &side1, &roll1);
  Test_CrosswindRoll(index, 8.f, true, &yaw2, &side2, &roll2);

  printf("%s: rolling for 6 s: calm, its nose strays %.1f degrees and it is %.1f m off line; in an 8 m/s crosswind, %.1f degrees and %.1f m; "
         "with rudder held, %.1f degrees and %.1f m\n", name, yaw0, side0, yaw1, side1, yaw2, side2);

  ck_assert_float_gt(fabsf(side1 - side0), 5.f);
  ck_assert_float_gt(fabsf(yaw1 - yaw0), 3.f);
  ck_assert_float_lt(fabsf(yaw2), .5f * fabsf(yaw1));
  ck_assert_float_lt(fabsf(yaw2), 15.f);
} END_TEST

/**
 * @brief A wreck falls with the air, and lies where it lands; in calm air it falls straight down.
 */
START_TEST(check_Aces_WindWreck) {

  for (int32_t k = 0; k < 2; k++) {
    Pm_SetWind(k ? &(PMoveWind) { .speed = 6.f, .angle = 0.f } : NULL);

    Test_Flight t;
    Test_Launch(&t, Pm_AircraftIndex("sopwith-camel"), 0.f, 0.f, 200.f);
    t.pm.Trace = Test_TraceField;
    t.pm.bounds = t.aircraft->bounds;
    t.pm.s.flags |= PMF_CRASHED;

    for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    printf("a wreck falling for 5 s from 200 m, %s, has moved %.1f m downwind\n", k ? "in a 6 m/s wind" : "in calm air", t.pm.s.origin.x);

    if (k) {
      ck_assert_float_gt(t.pm.s.origin.x, 20.f);
    } else {
      ck_assert_float_eq(t.pm.s.origin.x, 0.f);
    }
  }

  Pm_SetWind(NULL);
} END_TEST

/**
 * @brief A bot flies from the origin to a waypoint, steering as the game does: toward the waypoint over the
 * ground, crabbing into the wind if `crab`, and flying by the airspeed. Returns the time that it takes to
 * come within 60 m of it, or -1, and the most that it strays from the straight line to it.
 */
static float Test_BotCourse(int32_t index, const PMoveWind *wind, bool crab, float *stray) {

  Pm_SetWind(wind);

  const Vec3 waypoint = MakeVec3(3000.f, 0.f, 100.f);

  Test_Flight t;
  Test_Launch(&t, index, .8f * Pm_Aircraft(index)->maxSpeed, 0.f, 100.f);
  t.pm.Trace = Test_TraceField;
  t.pm.bounds = t.aircraft->bounds;

  *stray = 0.f;
  float arrived = -1.f;

  for (int32_t j = 0; j < 120 * 1000 / TEST_MSEC; j++) {
    const Vec3 air = Pm_WindAt(t.pm.s.origin, t.pm.s.origin.z);

    Vec3 direction = Vec3_Normalize(Vec3_Subtract(waypoint, t.pm.s.origin));
    if (crab) {
      direction = Pm_CrabCourse(direction, air, Vec3_Length(Vec3_Subtract(t.pm.s.velocity, air)));
    }

    Pm_FlyTowardInWind(t.aircraft, &t.pm.s, direction, air, &t.controls);
    Test_Step(&t);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));

    *stray = Maxf(*stray, fabsf(t.pm.s.origin.y));
    if (Vec3_Distance(t.pm.s.origin, waypoint) < 60.f) {
      arrived = j * TEST_MSEC / 1000.f;
      break;
    }
  }

  Pm_SetWind(NULL);
  return arrived;
}

/**
 * @brief In a strong crosswind a bot that crabs makes good its course over the ground, and reaches its
 * waypoint on a straight track; one that points at it is blown downwind and curves in to it.
 */
START_TEST(check_Aces_BotCrab) {

  const PMoveWind wind = { .speed = 9.f, .angle = 90.f };

  const int32_t index = Pm_AircraftIndex("sopwith-camel");

  float calmStray, crabStray, pursuitStray;
  const float calm = Test_BotCourse(index, NULL, true, &calmStray);
  const float crabbed = Test_BotCourse(index, &wind, true, &crabStray);
  const float pursued = Test_BotCourse(index, &wind, false, &pursuitStray);

  printf("a bot flying 3 km to a waypoint: calm, %.1f s, within %.0f m of the line; in a crosswind of 9 m/s, crabbing, %.1f s, "
         "within %.0f m; pointing at it, %.1f s, %.0f m off\n", calm, calmStray, crabbed, crabStray, pursued, pursuitStray);

  ck_assert_float_gt(calm, 0.f);
  ck_assert_float_gt(crabbed, 0.f);
  ck_assert_float_lt(crabStray, 60.f);
  ck_assert_float_gt(pursuitStray, 2.f * crabStray);
} END_TEST

/**
 * @brief Rolls a bot off the field, set down facing east, and returns its heading as it leaves the ground.
 */
static float Test_BotTakeOff(int32_t index, const PMoveWind *wind, bool *flew) {

  Pm_SetWind(wind);

  Test_Flight t;
  Test_Ground(&t, index, 0.f);

  *flew = false;
  float heading = 0.f;

  for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC; j++) {
    if (t.pm.s.flags & PMF_ON_GROUND) {
      Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Pm_WindAt(t.pm.s.origin, 2.f), &t.controls);
    } else {
      Test_HoldWings(&t);
      t.controls.rudder = 0.f;
    }
    Test_Step(&t);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));

    heading = ClampEuler(t.pm.s.viewAngles.y + 180.f) - 180.f;

    if (!(t.pm.s.flags & PMF_ON_GROUND) && j > 0) {
      *flew = true;
      break;
    }
  }

  Pm_SetWind(NULL);
  return heading;
}

/**
 * @brief Set down facing east with the wind blowing from the north-east, a bot turns on the field and
 * takes off into it; in calm air it keeps its heading; and with the wind from the south-west, behind
 * it, it keeps its heading too, rather than turn back across its field.
 */
START_TEST(check_Aces_BotTakeOffIntoWind) {

  const char *names[] = { "sopwith-camel", "spad-s7", "raf-se5a" };

  for (size_t i = 0; i < lengthof(names); i++) {
    const int32_t index = Pm_AircraftIndex(names[i]);

    // blowing toward the south-west, so that into it is toward the north-east, 45 degrees from the nose
    const PMoveWind wind = { .speed = 8.f, .angle = 225.f };

    // and toward the north-east, from behind it
    const PMoveWind behind = { .speed = 8.f, .angle = 45.f };

    bool flewCalm, flewWind, flewBehind;
    const float calm = Test_BotTakeOff(index, NULL, &flewCalm);
    const float into = Test_BotTakeOff(index, &wind, &flewWind);
    const float with = Test_BotTakeOff(index, &behind, &flewBehind);

    printf("%s: a bot facing east lifts off facing %.1f degrees in calm air; in an 8 m/s wind from the north-east, %.1f degrees; from the south-west, %.1f\n",
           names[i], calm, into, with);

    ck_assert(flewCalm);
    ck_assert(flewWind);
    ck_assert(flewBehind);
    ck_assert_float_lt(fabsf(calm), 10.f);
    ck_assert_float_lt(fabsf(into - 45.f), 20.f);
    ck_assert_float_lt(fabsf(with), 25.f);
  }
} END_TEST

/**
 * @brief A bomb dropped in a wind is carried with it, by its drag, as far as its fall is long, and falls as it did in calm air;
 * a bullet, moved by Pm_ProjectileMove, does not drift.
 */
START_TEST(check_Aces_WindBomb) {

  const Vec3 wind = MakeVec3(0.f, 6.f, 0.f);

  Vec3 calm = MakeVec3(0.f, 0.f, 500.f), calmVelocity = Vec3_Zero();
  Vec3 blown = calm, blownVelocity = Vec3_Zero();

  for (int32_t i = 0; i < 100; i++) {
    Pm_ProjectileMoveInAir(&calm, &calmVelocity, .0005f, .1f, Vec3_Zero());
    Pm_ProjectileMoveInAir(&blown, &blownVelocity, .0005f, .1f, wind);
  }

  printf("a bomb dropped from 500 m, falling for 10 s: calm, it is at (%.1f, %.1f, %.1f); in a 6 m/s wind, (%.1f, %.1f, %.1f)\n",
         calm.x, calm.y, calm.z, blown.x, blown.y, blown.z);

  ck_assert_float_eq(calm.y, 0.f);
  ck_assert_float_gt(blown.y, 2.f);
  ck_assert_float_lt(blown.y, 60.f);
  ck_assert_float_eq_tol(blown.z, calm.z, 1.f);
} END_TEST

/**
 * @brief Hands off at full power and low speed, as in a climb, each aircraft rolls against its
 * propeller's turn: to the left for one that turns clockwise.
 */
START_TEST(check_Aces_TorqueRoll) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, 1.3f * a->stallSpeed, 0.f, 500.f);

    float roll = 0.f;
    for (int32_t j = 0; j < 3 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
      roll = t.pm.s.viewAngles.z;
    }

    const float spin = Test_NetSpin(a);

    printf("%s: hands off at full power at 1.3 times its stalling speed, rolls %.1f degrees to the %s in 3 s\n", a->name, fabsf(roll),
           roll > 0.f ? "right" : "left");

    if (fabsf(spin) > .5f) {
      ck_assert_float_gt(-spin * roll, 1.f);
    } else {
      ck_assert_float_lt(fabsf(roll), 1.f);
    }
  }
} END_TEST

/**
 * @brief Pitched up at cruise, a rotary engine's aircraft yaws toward the side that its propeller turns
 * toward at the top, to the right for one that turns clockwise as its pilot sees it; an inline's does
 * not yaw at all.
 */
START_TEST(check_Aces_Precession) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, .85f * a->maxSpeed, 0.f, 500.f);
    t.controls.throttle = .8f;
    t.controls.elevator = .3f;

    for (int32_t j = 0; j < 1500 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    const float yaw = t.pm.s.viewAngles.y;
    const float spin = Test_NetSpin(a);

    printf("%s: pitched up for 1.5 s, yaws %.2f degrees to the %s\n", a->name, fabsf(yaw), yaw > 0.f ? "left" : "right");

    if (a->engine == PM_ENGINE_ROTARY && fabsf(spin) > .5f) {
      ck_assert_float_gt(-spin * yaw, .1f);
    } else {
      ck_assert_float_lt(fabsf(yaw), .01f);
    }
  }
} END_TEST

/**
 * @brief The Camel, whose rotary turns clockwise, turns right quicker than left: pulled as hard to
 * either side at the same bank, it comes round further to the right.
 */
START_TEST(check_Aces_CamelTurns) {

  const int32_t sopwithCamel = Pm_AircraftIndex("sopwith-camel");
  const PMoveAircraft *a = Pm_Aircraft(sopwithCamel);

  float turned[2];
  for (int32_t side = 0; side < 2; side++) {
    Test_Flight t;
    Test_Launch(&t, sopwithCamel, .8f * a->maxSpeed, 0.f, 1500.f);

    // right, then left, banked to 60 degrees and held there, pulling
    const float bank = side ? -60.f : 60.f;
    float heading = 0.f, last = 0.f;
    for (int32_t j = 0; j < 6 * 1000 / TEST_MSEC; j++) {
      t.controls.aileron = Clampf(.05f * (bank - t.pm.s.viewAngles.z), -1.f, 1.f);
      t.controls.elevator = j * TEST_MSEC > 1000 ? .5f : 0.f;
      Test_Step(&t);

      const float yaw = t.pm.s.viewAngles.y;
      heading += fmodf(yaw - last + 540.f, 360.f) - 180.f;
      last = yaw;
    }

    turned[side] = fabsf(heading);
  }

  printf("sopwith-camel: turns %.0f degrees to the right and %.0f degrees to the left in 6 s at 60 degrees of bank\n", turned[0], turned[1]);

  ck_assert_float_gt(turned[0], turned[1] + 5.f);
} END_TEST

/**
 * @brief Rolls the aircraft from rest at full throttle, its nose held straight with the rudder, its
 * stick worked by `stick` from its state, until it flies 5 m up, crashes, or a minute passes.
 * Returns true if it crashed, and its lowest pitch, in degrees, while on the ground.
 */
static bool Test_TakeOffRoll(int32_t index, float (*stick)(const Test_Flight *t), bool *flew, float *lowest) {

  Test_Flight t;
  Test_Ground(&t, index, 0.f);
  t.controls.throttle = 1.f;

  const float rest = t.pm.s.origin.z;
  *lowest = 90.f;

  for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 5.f; j++) {
    if (t.pm.s.flags & PMF_ON_GROUND) {
      Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
    } else {
      Test_HoldWings(&t);
      t.controls.rudder = 0.f;
    }
    t.controls.elevator = stick(&t);

    Test_Step(&t);
    if (t.pm.s.flags & PMF_CRASHED) {
      break;
    }

    if (t.pm.s.flags & PMF_ON_GROUND) {
      Vec3 forward;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
      *lowest = Minf(*lowest, Degrees(asinf(forward.z)));
    }
  }

  *flew = t.pm.s.origin.z >= rest + 5.f;
  return t.pm.s.flags & PMF_CRASHED;
}

/**
 * @return The stick held fully forward.
 */
static float Test_StickForward(const Test_Flight *t) {
  return -1.f;
}

/**
 * @return The stick of a tail-up take-off: a third forward until the tail is up, centred, and eased
 * back as the aircraft nears its flying speed.
 */
static float Test_StickTailUp(const Test_Flight *t) {

  Vec3 forward;
  Vec3_Vectors(t->pm.s.viewAngles, &forward, NULL, NULL);

  if (Degrees(asinf(forward.z)) > t->aircraft->groundPitch - 8.f && Test_Speed(t) < .7f * t->aircraft->stallSpeed) {
    return -.33f;
  }

  return Test_Speed(t) > .95f * t->aircraft->stallSpeed ? .3f : 0.f;
}

/**
 * @brief The stick held fully forward through the take-off roll takes each aircraft's nose down past
 * level, until its propeller's blades, or a pusher's nose, meet the ground, and it is wrecked before it
 * flies; raising the tail with the stick a third forward, and then centring it, it flies off whole.
 */
START_TEST(check_Aces_NoseOver) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    bool flew;
    float pushed, raised;

    const bool over = Test_TakeOffRoll(i, Test_StickForward, &flew, &pushed);

    printf("%s: the stick held forward through its take-off roll, %s, its nose %.1f degrees down\n",
           Pm_Aircraft(i)->name, over ? "it noses over" : "it does not nose over", -pushed);

    ck_assert(over);
    ck_assert(!flew);
    ck_assert_float_lt(pushed, -5.f);

    ck_assert(!Test_TakeOffRoll(i, Test_StickTailUp, &flew, &raised));
    ck_assert(flew);
    ck_assert_float_gt(raised, 0.f);
  }
} END_TEST

/**
 * @brief Sets the aircraft down on the field, `.3` m above it, at the speed along it, the sink and
 * its nose's pitch in degrees, the throttle closed: its stick at `air` until its wheels touch, then at
 * `ground` until it slows below `ease` of its stalling speed, and then at `after`, the rudder holding
 * its nose straight. Returns true if it crashed before it stopped.
 */
static bool Test_SetDown(int32_t index, float speed, float sink, float pitch, float air, float ground, float ease, float after, float *lowest) {

  Test_Flight t;
  Test_Launch(&t, index, 0.f, -pitch, -Pm_Aircraft(index)->wheels.z + .3f);

  t.pm.Trace = Test_TraceField;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.velocity = MakeVec3(speed, 0.f, -sink);
  t.controls.throttle = 0.f;

  bool touched = false, eased = false;
  *lowest = 90.f;

  for (int32_t j = 0; j < 40 * 1000 / TEST_MSEC; j++) {
    touched = touched || (t.pm.s.flags & PMF_ON_GROUND);
    eased = eased || (touched && Test_Speed(&t) < ease * t.aircraft->stallSpeed);

    if (touched) {
      Pm_FlyToward(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), &t.controls);
    }
    t.controls.elevator = !touched ? air : (eased ? after : ground);
    t.controls.aileron = 0.f;

    Test_Step(&t);
    if (t.pm.s.flags & PMF_CRASHED) {
      break;
    }

    if (touched) {
      Vec3 forward;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
      *lowest = Minf(*lowest, Degrees(asinf(forward.z)));

      if (Test_Speed(&t) < .5f) {
        break;
      }
    }
  }

  return t.pm.s.flags & PMF_CRASHED;
}

/**
 * @brief Each aircraft set down in a three-point landing, at its stalling speed with the stick back,
 * or in a careful wheel landing, a little faster with its nose a little up, the stick eased forward to
 * hold its tail up and back as it slows, rolls to a stop whole; set down nose low and fast, the stick
 * held forward, it goes over onto its propeller, or its nose.
 */
START_TEST(check_Aces_LandingRolls) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    float lowest;

    ck_assert_msg(!Test_SetDown(i, 1.02f * a->stallSpeed, .8f, a->groundPitch, .6f, .8f, 0.f, .8f, &lowest),
                  "%s crashes in a three-point landing", a->name);

    ck_assert_msg(!Test_SetDown(i, 1.2f * a->stallSpeed, .6f, 2.f, 0.f, -.25f, .7f, .6f, &lowest),
                  "%s crashes in a wheel landing", a->name);
    ck_assert_float_gt(lowest, -3.f);

    ck_assert_msg(Test_SetDown(i, 1.4f * a->stallSpeed, 1.f, -2.f, -.3f, -1.f, 0.f, -1.f, &lowest),
                  "%s does not nose over, set down nose low with the stick forward", a->name);
    ck_assert_float_lt(lowest, -5.f);
  }
} END_TEST

/**
 * @brief Touching down at a little over its stalling speed with the throttle closed, each aircraft
 * rolls to a stop, as an aircraft without brakes does, on its tail skid.
 */
START_TEST(check_Aces_Rollout) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 1.1f * Pm_Aircraft(i)->stallSpeed);
    t.controls.throttle = 0.f;

    int32_t j;
    for (j = 0; j < 60 * 1000 / TEST_MSEC && Test_Speed(&t) > .5f; j++) {
      Test_Step(&t);
    }

    printf("%s: rolls to a stop in %.0f m and %.1f s\n", t.aircraft->name, t.pm.s.origin.x, j * TEST_MSEC / 1000.f);

    ck_assert_float_lt(Test_Speed(&t), .5f);
    ck_assert_float_lt(t.pm.s.origin.x, 300.f);
  }
} END_TEST

/**
 * @brief With the ignition switched off, each aircraft at rest on the field stays there at full
 * throttle, and switched on again, it moves off: the switch cuts the power at once, in the command
 * that carries it, before the game's word of the engine arrives.
 */
START_TEST(check_Aces_EngineOff) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 0.f);
    t.controls.throttle = 1.f;
    t.buttons = BUTTON_ENGINE_OFF;

    for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    ck_assert_msg(Test_Speed(&t) < .5f, "%s rolls at %.1f m/s with its engine off", t.aircraft->name, Test_Speed(&t));

    t.buttons = 0;
    for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    ck_assert_msg(Test_Speed(&t) > 5.f, "%s does not move off with its engine on", t.aircraft->name);
  }
} END_TEST

/**
 * @brief Held on the field at full throttle, a rotary's blip switch keeps it where it stands, and let
 * go, it moves off; an engine with a throttle has no blip switch, and moves off with it held.
 */
START_TEST(check_Aces_Blip) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Ground(&t, i, 0.f);
    t.controls.throttle = 1.f;
    t.buttons = BUTTON_BLIP;

    for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    if (t.aircraft->engine == PM_ENGINE_ROTARY) {
      ck_assert_msg(Test_Speed(&t) < .5f, "%s rolls at %.1f m/s, blipped", t.aircraft->name, Test_Speed(&t));

      t.buttons = 0;
      for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
        Test_Step(&t);
      }
    }

    ck_assert_msg(Test_Speed(&t) > 5.f, "%s does not move off", t.aircraft->name);
  }
} END_TEST

/**
 * @brief A stopped engine catches with some throttle and a mixture near the ideal, at every altitude,
 * and not with its throttle closed, or its mixture so lean or rich that it will not light, though the
 * engine fires on a mixture further from the ideal than it starts on. The automatic mixture always
 * catches.
 */
START_TEST(check_Aces_EngineCatches) {

  const PMoveAircraft *a = Test_Aircraft("spad-s7");
  ck_assert(!a->autoMixture);

  for (float altitude = 0.f; altitude <= 4000.f; altitude += 500.f) {
    const float ideal = Pm_IdealMixture(a, altitude);

    PMoveControls controls = { .throttle = .5f, .mixture = ideal };
    ck_assert_msg(Pm_EngineCatches(a, &controls, altitude), "does not catch at %.0f m on the ideal mixture", altitude);

    controls.throttle = 0.f;
    ck_assert_msg(!Pm_EngineCatches(a, &controls, altitude), "catches at %.0f m with its throttle closed", altitude);

    controls.throttle = .5f;
    controls.mixture = ideal - .34f;
    ck_assert_msg(!Pm_EngineCatches(a, &controls, altitude), "catches at %.0f m too lean", altitude);
    ck_assert_msg(Pm_MixtureEfficiency(a, &controls, altitude) > 0.f, "a mixture too lean to start on is not one it runs on at %.0f m", altitude);

    controls.mixture = ideal - .3f;
    ck_assert_msg(Pm_EngineCatches(a, &controls, altitude), "does not catch at %.0f m on a mixture a little lean", altitude);

    controls.mixture = ideal + .39f;
    ck_assert_msg(!Pm_EngineCatches(a, &controls, altitude), "catches at %.0f m too rich", altitude);
    ck_assert_msg(Pm_MixtureEfficiency(a, &controls, altitude) > 0.f, "a mixture too rich to start on is not one it runs on at %.0f m", altitude);
  }
} END_TEST

/**
 * @brief The Central Powers' inline engines set their own mixture: the Mercedes D.III family and the
 * Gotha's had a self-compensating carburettor, and no lever. Every rotary, and every Entente
 * aircraft, has one.
 */
START_TEST(check_Aces_AutoMixtureAircraft) {

  const char *automatic[] = { "fokker-d7", "pfalz-d3", "albatros-d5", "albatros-b2", "gotha-g5" };
  const char *manual[] = { "fokker-dr1", "fokker-e3", "siemens-schuckert-d4", "sopwith-camel", "nieuport-17", "spad-s7", "raf-se5a" };

  for (size_t i = 0; i < lengthof(automatic); i++) {
    ck_assert_msg(Test_Aircraft(automatic[i])->autoMixture, "%s has a mixture lever", automatic[i]);
  }

  for (size_t i = 0; i < lengthof(manual); i++) {
    ck_assert_msg(!Test_Aircraft(manual[i])->autoMixture, "%s has an automatic mixture", manual[i]);
  }
} END_TEST

/**
 * @brief An aircraft with an automatic mixture runs at the ideal, at full efficiency, whatever its
 * lever says, at sea level and at altitude, and starts on it: the lever does nothing. A rotary's lever
 * does, as it will not run, or start, with its mixture far from the ideal.
 */
START_TEST(check_Aces_AutoMixtureRuns) {

  const float levers[] = { 0.f, .1f, .5f, 1.f };

  for (float altitude = 0.f; altitude <= 4000.f; altitude += 2000.f) {
    for (size_t i = 0; i < lengthof(levers); i++) {

      const PMoveControls controls = { .throttle = .5f, .mixture = levers[i] };

      const PMoveAircraft *d7 = Test_Aircraft("fokker-d7");
      ck_assert_float_eq_tol(Pm_MixtureEfficiency(d7, &controls, altitude), 1.f, .0001f);
      ck_assert_msg(Pm_EngineCatches(d7, &controls, altitude), "the D.VII does not catch at %.0f m with its lever at %.1f", altitude, levers[i]);

      const PMoveControls ideal = { .throttle = .5f, .mixture = Pm_IdealMixture(d7, altitude) };
      ck_assert_float_eq_tol(Pm_EngineOutput(d7, &controls, altitude, 1.f), Pm_EngineOutput(d7, &ideal, altitude, 1.f), .0001f);
    }

    // a rotary's lever at one end or the other leaves it dead
    const PMoveAircraft *dr1 = Test_Aircraft("fokker-dr1");
    const PMoveControls cut = { .throttle = .5f, .mixture = 0.f };
    ck_assert_float_eq(Pm_MixtureEfficiency(dr1, &cut, altitude), 0.f);
    ck_assert(!Pm_EngineCatches(dr1, &cut, altitude));
    ck_assert_float_eq(Pm_EngineOutput(dr1, &cut, altitude, 1.f), 0.f);

    const PMoveControls set = { .throttle = .5f, .mixture = Pm_IdealMixture(dr1, altitude) };
    ck_assert(Pm_EngineCatches(dr1, &set, altitude));
    ck_assert_float_eq_tol(Pm_MixtureEfficiency(dr1, &set, altitude), 1.f, .0001f);
  }
} END_TEST

/**
 * @return The rate of climb, in metres per second, of the aircraft held at its best climbing speed
 * at full throttle at the altitude, its mixture where the controls say it is, or the ideal for the
 * altitude if `mixture` is negative.
 */
static float Test_ClimbAt(const PMoveAircraft *a, float altitude, float mixture) {

  Test_Flight t;
  Test_Launch(&t, Pm_AircraftIndex(a->name), a->climbSpeed, 0.f, altitude);
  if (mixture >= 0.f) {
    t.controls.mixture = mixture;
  }

  for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {
    Test_HoldSpeed(&t, a->climbSpeed);
    Test_Step(&t);
  }

  const float start = t.pm.s.origin.z;

  for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC; j++) {
    Test_HoldSpeed(&t, a->climbSpeed);
    Test_Step(&t);
  }

  return (t.pm.s.origin.z - start) / 10.f;
}

/**
 * @brief The Fokker D.VIIF is its own aircraft in the D.VII's model directory, with a BMW IIIa that
 * holds its power, and climbs much better, than the D.VII's Mercedes.
 */
START_TEST(check_Aces_FokkerD7F) {

  const PMoveAircraft *d7 = Test_Aircraft("fokker-d7"), *d7f = Test_Aircraft("fokker-d7f");

  ck_assert_str_eq(Pm_AircraftModel(d7f), "fokker-d7");
  ck_assert_str_eq(Pm_AircraftModel(d7), "fokker-d7");
  ck_assert_str_eq(d7f->title, "Fokker D.VIIF");
  ck_assert_int_eq(d7f->faction, PM_FACTION_CENTRAL);
  ck_assert(d7f->fullThrottleHeight > 2000.f && d7f->fullThrottleHeight < 2500.f);
  ck_assert_msg(!d7f->autoMixture, "the D.VIIF's altitude throttle is the pilot's");

  // the BMW IIIa climbs far better, at sea level and more so at altitude, and is a little faster
  for (float altitude = 0.f; altitude <= 4000.f; altitude += 2000.f) {
    const float climb = Test_ClimbAt(d7, altitude, -1.f), climbF = Test_ClimbAt(d7f, altitude, -1.f);
    printf("fokker-d7f: climbs %.2f m/s at %.0f m, the D.VII %.2f m/s\n", climbF, altitude, climb);

    ck_assert_float_gt(climbF, 1.7f * climb);
  }

  ck_assert_float_gt(d7f->maxSpeed, d7->maxSpeed);
  ck_assert_float_gt(d7f->climbRate, 1.7f * d7->climbRate);
  ck_assert_float_eq(d7f->wingArea, d7->wingArea);
  ck_assert_float_eq(d7f->mass, d7->mass);
} END_TEST

/**
 * @brief The BMW IIIa holds its power, set on its altitude throttle's ideal, from sea level to its
 * full-throttle height, and falls off with the air's density above it, as any engine does; the
 * Mercedes falls off from sea level.
 */
START_TEST(check_Aces_AltitudeThrottlePower) {

  const PMoveAircraft *d7 = Test_Aircraft("fokker-d7"), *d7f = Test_Aircraft("fokker-d7f");

  const PMoveControls sea = { .throttle = 1.f, .mixture = Pm_IdealMixture(d7f, 0.f) };
  const float standard = Pm_EngineOutput(d7f, &sea, 0.f, 1.f);
  ck_assert_float_eq_tol(standard, 1.f, .0001f);

  float previous = standard;
  for (float altitude = 0.f; altitude <= 8000.f; altitude += 250.f) {
    const PMoveControls controls = { .throttle = 1.f, .mixture = Pm_IdealMixture(d7f, altitude) };
    const float output = Pm_EngineOutput(d7f, &controls, altitude, 1.f);
    const PMoveControls mercedes = { .throttle = 1.f, .mixture = Pm_IdealMixture(d7, altitude) };

    if (altitude <= 2000.f) {
      ck_assert_msg(fabsf(output - standard) < .01f, "the D.VIIF's power is %.3f of its sea level's at %.0f m", output / standard, altitude);
    } else {
      ck_assert_msg(output <= previous + .0001f, "the D.VIIF's power rises at %.0f m", altitude);
    }

    // it breathes better than the Mercedes at every altitude, and is at no height worse
    ck_assert_float_ge(output, Pm_EngineOutput(d7, &mercedes, altitude, 1.f) - .0001f);
    previous = output;
  }

  const PMoveControls high = { .throttle = 1.f, .mixture = Pm_IdealMixture(d7f, 6000.f) };
  ck_assert_float_lt(Pm_EngineOutput(d7f, &high, 6000.f, 1.f), .7f);

  const PMoveControls mercedes = { .throttle = 1.f, .mixture = Pm_IdealMixture(d7, 2000.f) };
  ck_assert_float_lt(Pm_EngineOutput(d7, &mercedes, 2000.f, 1.f), .85f);
} END_TEST

/**
 * @brief The altitude throttle, on the mixture lever, opens a quarter of its travel in each quarter
 * of the full-throttle height, and opened early it detonates, which costs the engine power, and
 * wears it, whatever its ideal mixture says: the lever's ideal is correct for the height, and an
 * ordinary engine never detonates.
 */
START_TEST(check_Aces_AltitudeThrottleDetonates) {

  const PMoveAircraft *d7f = Test_Aircraft("fokker-d7f"), *camel = Test_Aircraft("sopwith-camel");
  const float height = d7f->fullThrottleHeight;

  // it opens a quarter more in each quarter of its height, to fully open there
  const float closed = Pm_IdealMixture(d7f, 0.f), open = Pm_IdealMixture(d7f, height);
  ck_assert_float_gt(closed, open);
  for (int32_t i = 1; i <= 4; i++) {
    ck_assert_float_eq_tol(Pm_IdealMixture(d7f, height * i / 4.f), closed - (closed - open) * i / 4.f, .001f);
  }
  ck_assert_float_eq_tol(Pm_IdealMixture(d7f, 2.f * height), open, .001f);

  for (float altitude = 0.f; altitude <= 3000.f; altitude += 250.f) {

    // set where it belongs, it never detonates
    PMoveControls controls = { .throttle = 1.f, .mixture = Pm_IdealMixture(d7f, altitude) };
    ck_assert_float_eq(Pm_Detonation(d7f, &controls, altitude), 0.f);

    // richer than it belongs, which is the valve closed too long, it is merely down on power
    controls.mixture += .1f;
    ck_assert_float_eq(Pm_Detonation(d7f, &controls, altitude), 0.f);
  }

  // fully open at sea level, it detonates at its worst, and loses half its power at once, besides
  // what the lean mixture costs
  const PMoveControls early = { .throttle = 1.f, .mixture = open };
  const PMoveControls proper = { .throttle = 1.f, .mixture = closed };
  ck_assert_float_eq_tol(Pm_Detonation(d7f, &early, 0.f), 1.f, .001f);
  ck_assert_float_lt(Pm_EngineOutput(d7f, &early, 0.f, 1.f), .4f * Pm_EngineOutput(d7f, &proper, 0.f, 1.f));

  // opened a little early it knocks a little, and not at all within the margin
  PMoveControls little = { .throttle = 1.f, .mixture = closed - PM_ALTITUDE_THROTTLE_TRAVEL * .2f };
  ck_assert_float_eq(Pm_Detonation(d7f, &little, 0.f), 0.f);
  little.mixture = closed - PM_ALTITUDE_THROTTLE_TRAVEL * .5f;
  ck_assert_float_gt(Pm_Detonation(d7f, &little, 0.f), 0.f);
  ck_assert_float_lt(Pm_Detonation(d7f, &little, 0.f), 1.f);

  // the engine does not knock at idle, nor at altitude, where the same lever is right
  const PMoveControls idle = { .throttle = .1f, .mixture = open };
  ck_assert_float_eq(Pm_Detonation(d7f, &idle, 0.f), 0.f);
  ck_assert_float_eq(Pm_Detonation(d7f, &early, height), 0.f);

  // an ordinary engine, too lean, runs poorly but does not detonate
  const PMoveControls lean = { .throttle = 1.f, .mixture = Pm_IdealMixture(camel, 0.f) - .3f };
  ck_assert_float_eq(Pm_Detonation(camel, &lean, 0.f), 0.f);
} END_TEST

/**
 * @brief Flown, the D.VIIF's best altitude throttle climbs better than the lever opened too early or
 * left closed, at 3000 m, and opened early it climbs worse than on its main throttle alone at sea
 * level.
 */
START_TEST(check_Aces_AltitudeThrottleClimb) {

  const PMoveAircraft *d7f = Test_Aircraft("fokker-d7f");

  const float closed = Pm_IdealMixture(d7f, 0.f), open = Pm_IdealMixture(d7f, d7f->fullThrottleHeight);

  const float proper = Test_ClimbAt(d7f, 0.f, closed), early = Test_ClimbAt(d7f, 0.f, open);
  printf("fokker-d7f: climbs %.2f m/s at sea level, %.2f m/s with its altitude throttle open\n", proper, early);
  ck_assert_float_gt(proper, early + 1.f);

  const float right = Test_ClimbAt(d7f, 3000.f, open), shut = Test_ClimbAt(d7f, 3000.f, closed);
  printf("fokker-d7f: climbs %.2f m/s at 3000 m open, %.2f m/s closed\n", right, shut);
  ck_assert_float_gt(right, shut);
} END_TEST

/**
 * @return The engine's speed after it turns for the seconds at the airspeed, at full throttle, as
 * the game runs it, the pilot holding the buttons.
 */
static float Test_Spool(const PMoveAircraft *a, float rpm, uint8_t buttons, float speed, float seconds) {

  const PMoveControls controls = { .throttle = 1.f, .mixture = Pm_IdealMixture(a, 0.f) };
  const bool running = Pm_Ignition(a, buttons);
  const float output = running ? Pm_EngineOutput(a, &controls, 0.f, 1.f) : 0.f;

  for (int32_t i = 0; i < lroundf(seconds * 1000.f / TEST_MSEC); i++) {
    rpm = Pm_EngineSpool(a, rpm, running, output, speed, TEST_MSEC / 1000.f);
  }

  return rpm;
}

/**
 * @return The seconds the engine, its ignition on at full throttle, takes from the speed to come
 * within 5% of its rated speed, at the aircraft's maximum speed.
 */
static float Test_Recovery(const PMoveAircraft *a, float rpm) {

  float seconds = 0.f;
  while (rpm < .95f * a->rpm && seconds < 30.f) {
    rpm = Test_Spool(a, rpm, 0, a->maxSpeed, TEST_MSEC / 1000.f);
    seconds += TEST_MSEC / 1000.f;
  }

  return seconds;
}

/**
 * @brief Blipped at its maximum speed, each rotary slows over seconds, its cylinders and propeller
 * spinning on, toward the speed at which the air windmills it, and let go, it catches again and
 * spools back up; on the ground, it runs down to a stop. Standing at full throttle, it runs up to
 * 0.82 to 0.95 of its rated speed, as the Shuttleworth Collection's rotaries do, and blipped for
 * 0.4 s it falls at the 310 to 470 rpm/s at which a Gnome-engined Camel's did, blipped on the ground;
 * let go for 0.6 s, it catches. That Camel caught at 190 to 340 rpm/s, faster than an engine whose
 * torque is the same at every speed does.
 */
START_TEST(check_Aces_BlipSpool) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->engine != PM_ENGINE_ROTARY) {
      continue;
    }

    const float floor = Pm_EngineRpm(a, false, 0.f, a->maxSpeed);

    const float half = Test_Spool(a, a->rpm, BUTTON_BLIP, a->maxSpeed, .5f);
    const float two = Test_Spool(a, a->rpm, BUTTON_BLIP, a->maxSpeed, 2.f);
    const float held = Test_Spool(a, a->rpm, BUTTON_BLIP, a->maxSpeed, 30.f);
    const float stopped = Test_Spool(a, Pm_EngineRpm(a, true, 0.f, 0.f), BUTTON_BLIP, 0.f, 10.f);

    const float standing = Pm_EngineRpm(a, true, 1.f, 0.f);
    const float cut = Test_Spool(a, standing, BUTTON_BLIP, 0.f, .4f);
    const float caught = Test_Spool(a, cut, 0, 0.f, .6f);
    const float fall = (standing - cut) / .4f, rise = (caught - cut) / .6f;

    printf("blip, %s: %.0f rpm, %.0f after 0.5 s, back in %.2f s; %.0f after 2 s, back in %.2f s; windmills at %.0f; held, %.0f, back in %.2f s\n",
           a->name, a->rpm, half, Test_Recovery(a, half), two, Test_Recovery(a, two), floor, held, Test_Recovery(a, held));
    printf("blip, %s, standing: %.0f rpm, falls %.0f rpm/s over 0.4 s, catches %.0f rpm/s over 0.6 s\n", a->name, standing, fall, rise);

    ck_assert_msg(half > .75f * a->rpm && half < .95f * a->rpm, "%s turns at %.0f rpm, blipped 0.5 s", a->name, half);
    ck_assert_msg(two > floor + .15f * a->rpm && two < .75f * a->rpm, "%s turns at %.0f rpm, blipped 2 s", a->name, two);
    ck_assert_msg(held > 0.f && fabsf(held - floor) < .05f * a->rpm, "%s turns at %.0f rpm, held, windmilling at %.0f", a->name, held, floor);
    ck_assert_msg(Test_Recovery(a, held) < 4.f, "%s does not spool up again", a->name);
    ck_assert_msg(stopped == 0.f, "%s turns at %.0f rpm, blipped on the ground", a->name, stopped);
    ck_assert_msg(standing > .82f * a->rpm && standing < .95f * a->rpm, "%s runs up to %.0f rpm standing", a->name, standing);
    ck_assert_msg(fall > 310.f && fall < 470.f, "%s falls %.0f rpm/s, blipped standing", a->name, fall);
    ck_assert_msg(rise > 0.f, "%s does not catch, standing", a->name);
  }
} END_TEST

/**
 * @brief An engine's ignition cut at its aircraft's maximum speed, a rotary, its cylinders spinning
 * with its propeller, keeps more of its speed than the inline nearest it in power, as it does cut
 * standing at full throttle, and on the ground takes longer to stop.
 */
START_TEST(check_Aces_RotaryInertia) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *rotary = Pm_Aircraft(i);
    if (rotary->engine != PM_ENGINE_ROTARY) {
      continue;
    }

    const PMoveAircraft *nearest = NULL;
    for (int32_t j = 0; j < Pm_NumAircraft(); j++) {
      const PMoveAircraft *a = Pm_Aircraft(j);
      if (a->engine == PM_ENGINE_INLINE && (!nearest || fabsf(a->power - rotary->power) < fabsf(nearest->power - rotary->power))) {
        nearest = a;
      }
    }

    const float kept = Test_Spool(rotary, rotary->rpm, BUTTON_ENGINE_OFF, rotary->maxSpeed, .5f) / rotary->rpm;
    const float nearestKept = Test_Spool(nearest, nearest->rpm, BUTTON_ENGINE_OFF, nearest->maxSpeed, .5f) / nearest->rpm;

    float running = Pm_EngineRpm(rotary, true, 0.f, 0.f), nearestRunning = Pm_EngineRpm(nearest, true, 0.f, 0.f);
    float seconds = 0.f, nearestSeconds = 0.f;
    while (running > 0.f && seconds < 30.f) {
      running = Test_Spool(rotary, running, BUTTON_ENGINE_OFF, 0.f, TEST_MSEC / 1000.f);
      seconds += TEST_MSEC / 1000.f;
    }
    while (nearestRunning > 0.f && nearestSeconds < 30.f) {
      nearestRunning = Test_Spool(nearest, nearestRunning, BUTTON_ENGINE_OFF, 0.f, TEST_MSEC / 1000.f);
      nearestSeconds += TEST_MSEC / 1000.f;
    }

    const float standing = Pm_EngineRpm(rotary, true, 1.f, 0.f), nearestStanding = Pm_EngineRpm(nearest, true, 1.f, 0.f);
    const float keptStanding = Test_Spool(rotary, standing, BUTTON_ENGINE_OFF, 0.f, .4f) / standing;
    const float nearestKeptStanding = Test_Spool(nearest, nearestStanding, BUTTON_ENGINE_OFF, 0.f, .4f) / nearestStanding;

    printf("cut, %s: keeps %.0f%% in 0.5 s, %.0f%% in 0.4 s standing, stops from idle in %.1f s; %s: %.0f%%, %.0f%%, %.1f s\n",
           rotary->name, 100.f * kept, 100.f * keptStanding, seconds,
           nearest->name, 100.f * nearestKept, 100.f * nearestKeptStanding, nearestSeconds);

    ck_assert_msg(kept > nearestKept, "%s keeps %.2f of its speed, %s %.2f", rotary->name, kept, nearest->name, nearestKept);
    ck_assert_msg(keptStanding > nearestKeptStanding, "%s keeps %.2f of its speed standing, %s %.2f", rotary->name, keptStanding, nearest->name, nearestKeptStanding);
    ck_assert_msg(seconds > nearestSeconds, "%s stops in %.1f s, %s in %.1f s", rotary->name, seconds, nearest->name, nearestSeconds);
  }
} END_TEST

/**
 * @brief The side of a building beside the flight path: solid where x is at least 0 and y at most
 * testWallY, from the ground to the sky, and clear everywhere else, the ground included.
 */
static float testWallY;

static CollisionTrace Test_TraceWall(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };

  // the wall grown by the box, which the box's center meets as a ray would the wall
  const float minX = -bounds.maxs.x, maxY = testWallY - bounds.mins.y;

  const bool inStart = start.x >= minX && start.y <= maxY;
  const bool inEnd = end.x >= minX && end.y <= maxY;

  if (inStart) {
    trace.startSolid = true;
    trace.allSolid = inEnd;
    trace.fraction = 0.f;
    trace.end = start;
    trace.plane.normal = MakeVec3(0.f, 1.f, 0.f);
    return trace;
  }

  // the latest of the two faces' entries, if the ray is within the other face when it enters
  const Vec3 delta = Vec3_Subtract(end, start);

  float enter = -1.f;
  Vec3 normal = Vec3_Zero();

  if (start.x < minX && delta.x > 0.f) {
    const float t = (minX - start.x) / delta.x;
    if (t > enter) {
      enter = t;
      normal = MakeVec3(-1.f, 0.f, 0.f);
    }
  }
  if (start.y > maxY && delta.y < 0.f) {
    const float t = (maxY - start.y) / delta.y;
    if (t > enter) {
      enter = t;
      normal = MakeVec3(0.f, 1.f, 0.f);
    }
  }

  if (enter >= 0.f && enter <= 1.f) {
    const Vec3 p = Vec3_Fmaf(start, enter, delta);
    if (p.x >= minX - .001f && p.y <= maxY + .001f) {
      trace.fraction = Maxf(0.f, enter - .001f);
      trace.end = Vec3_Fmaf(start, trace.fraction, delta);
      trace.plane.normal = normal;
    }
  }

  return trace;
}

/**
 * @brief Flown level, with the wings level, past the corner of a building close enough that a
 * wingtip passes into its side while the aircraft's own box passes it by, each aircraft is wrecked:
 * the attitude in which its gear and tail skid may scrape the ground excuses no part that meets a
 * wall.
 */
START_TEST(check_Aces_WingtipStrikesWall) {

  int32_t tested = 0;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    // the right wingtip, which is the farthest extremity to the right, at -y as the aircraft flies +x
    float wingtip = 0.f;
    for (int32_t k = 0; k < a->numExtremities; k++) {
      wingtip = Maxf(wingtip, -a->extremities[k].y);
    }

    // a wall the box reaches is struck by the box, which is not what this tests
    const float box = -a->bounds.mins.y;
    if (wingtip < box + .5f) {
      continue;
    }

    testWallY = -.5f * (box + wingtip);

    Test_Flight t;
    Test_Launch(&t, i, .8f * a->maxSpeed, 0.f, 50.f);
    t.pm.Trace = Test_TraceWall;
    t.pm.s.origin.x = -60.f;

    // flown along y = 0, toward a point ahead on it, so that no swing carries it clear of the wall
    bool crashed = false;
    float closest = FLT_MAX;
    for (int32_t j = 0; j < 4000 / TEST_MSEC && !crashed; j++) {
      const Vec3 ahead = MakeVec3(t.pm.s.origin.x + 50.f, 0.f, 50.f);
      Pm_FlyToward(a, &t.pm.s, Vec3_Normalize(Vec3_Subtract(ahead, t.pm.s.origin)), &t.controls);
      Test_Step(&t);
      crashed = t.pm.s.flags & PMF_CRASHED;
      if (t.pm.s.origin.x > 0.f) {
        closest = Minf(closest, t.pm.s.origin.y);
      }
    }

    ck_assert_msg(crashed, "%s's wingtip passes into the wall at y %.2f, its box reaching %.2f, flying as near as y %.2f",
                  a->name, testWallY, -box, closest);
    tested++;
  }

  ck_assert_int_gt(tested, 0);
} END_TEST

/**
 * @brief At rest with the throttle closed on a slope of 8.5 degrees, steeper than its wheels and skid
 * drag it rolling, each aircraft stays where it stands: its skid has settled into the turf.
 */
START_TEST(check_Aces_HoldOnSlope) {

  testEdgeSlope = .15f;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, 0.f, 0.f, PM_STEP_HEIGHT + 2.f);
    t.pm.s.origin.x = 300.f;
    t.pm.s.origin.z += Test_EdgeHeight(300.f);
    t.pm.Trace = Test_TraceEdge;
    t.pm.bounds = t.aircraft->bounds;
    t.pm.s.params.bounds = t.aircraft->bounds;
    t.pm.s.flags |= PMF_TIME_TELEPORT;
    t.controls.throttle = 0.f;

    for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    ck_assert_msg(Test_Speed(&t) < .5f, "%s rolls down the slope at %.1f m/s", t.aircraft->name, Test_Speed(&t));
    ck_assert_float_lt(fabsf(t.pm.s.origin.x - 300.f), 2.f);
  }
} END_TEST

/**
 * @brief Commands as short as a fast client's still unwind a spin, with the rudder only a little more
 * than half against it.
 */
START_TEST(check_Aces_SpinShortCommands) {

  const int32_t spad = Pm_AircraftIndex("spad-s7");

  Test_Flight t;
  Test_Launch(&t, spad, .85f * Pm_Aircraft(spad)->maxSpeed, 0.f, 1000.f);
  t.controls.elevator = 1.f;
  t.controls.rudder = .5f;

  for (int32_t j = 0; j < 6 * 1000 / TEST_MSEC; j++) {
    Test_Step(&t);
  }

  ck_assert(t.pm.s.flags & PMF_SPINNING);

  t.controls.rudder = (t.pm.s.flags & PMF_SPIN_RIGHT) ? -.55f : .55f;

  int32_t j;
  for (j = 0; j < 30 * 1000 / TEST_MSEC && (t.pm.s.flags & PMF_SPINNING); j++) {
    Test_Step(&t);
  }

  printf("spad-s7: the rudder 0.55 against the spin stops it in %.1f s\n", j * TEST_MSEC / 1000.f);

  ck_assert(!(t.pm.s.flags & PMF_SPINNING));
} END_TEST

/**
 * @brief The stick forward alone does not recover a developed spin: the spin holds the nose up.
 * With the rudder full against it as well, each aircraft unwinds and flies again, and pulls out of
 * the dive without spinning again, though its pilot holds the rudder against the spin for a second
 * after it stops, as pilots do.
 */
START_TEST(check_Aces_SpinRecovery) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, .85f * Pm_Aircraft(i)->maxSpeed, 0.f, 3000.f);
    t.controls.elevator = 1.f;
    t.controls.rudder = .5f;

    for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC && !(t.pm.s.flags & PMF_SPINNING); j++) {
      Test_Step(&t);
    }

    for (int32_t j = 0; j < 3 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    ck_assert(t.pm.s.flags & PMF_SPINNING);

    // the stick forward, the rudder still with the spin
    t.controls.elevator = -1.f;
    for (int32_t j = 0; j < 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    ck_assert(t.pm.s.flags & PMF_SPINNING);

    // and now the rudder full against it
    const float against = (t.pm.s.flags & PMF_SPIN_RIGHT) ? -1.f : 1.f;
    t.controls.rudder = against;

    int32_t j;
    for (j = 0; j < 5 * 1000 / TEST_MSEC && (t.pm.s.flags & (PMF_SPINNING | PMF_STALLED)); j++) {
      Test_Step(&t);
    }

    ck_assert(!(t.pm.s.flags & (PMF_SPINNING | PMF_STALLED)));
    const float recovered = j * TEST_MSEC / 1000.f;

    for (j = 0; j < 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
      ck_assert(!(t.pm.s.flags & PMF_SPINNING));
    }

    // the rudder centred, and the stick back to pull out of the dive
    t.controls.rudder = 0.f;
    t.controls.elevator = .6f;

    float pitch = -90.f;
    for (j = 0; j < 8 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
      ck_assert(!(t.pm.s.flags & PMF_SPINNING));
      pitch = Maxf(pitch, -t.pm.s.viewAngles.x);
    }

    printf("%s: flies again %.1f s after the rudder goes against the spin, and pulls out to %.0f degrees\n",
           t.aircraft->name, recovered, pitch);

    ck_assert_float_lt(recovered, 2.f);
    ck_assert_float_gt(pitch, 0.f);
  }
} END_TEST

/**
 * @brief Banked steeply a little above the ground, each aircraft strikes it with a wingtip, though
 * its box is clear of the ground, and is wrecked.
 */
START_TEST(check_Aces_WingtipStrike) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, a->maxSpeed, 0.f, -a->bounds.mins.z + .5f);
    t.pm.Trace = Test_TraceField;
    t.pm.s.viewAngles.z = 70.f;

    Test_Step(&t);

    printf("%s: banked 70 degrees, its box 0.5 m above the ground, %s\n", a->name,
           (t.pm.s.flags & PMF_CRASHED) ? "strikes a wingtip" : "flies on");

    ck_assert(t.pm.s.flags & PMF_CRASHED);
  }
} END_TEST

/**
 * @brief The controls' deflections, the engine's speed and the surfaces lost survive their entity
 * data: the deflections to a 123rd, the speed to 10 rpm, up to 2550, and a lost surface as none,
 * which no full deflection is taken for.
 */
START_TEST(check_Aces_AircraftData) {

  const PMoveControls controls = { .elevator = -1.f, .aileron = .5f, .rudder = .3f };

  PMoveControls unpacked;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(Pm_PackAircraftData(&controls, 1313.f, 0), &unpacked, &rpm, &lost);

  ck_assert_float_eq_tol(unpacked.elevator, controls.elevator, .005f);
  ck_assert_float_eq_tol(unpacked.aileron, controls.aileron, .005f);
  ck_assert_float_eq_tol(unpacked.rudder, controls.rudder, .005f);
  ck_assert_float_eq_tol(rpm, 1310.f, .1f);
  ck_assert_int_eq(lost, 0);

  Pm_UnpackAircraftData(Pm_PackAircraftData(&(const PMoveControls) { .elevator = 1.f, .rudder = -1.f }, 99999.f, 0), &unpacked, &rpm, &lost);
  ck_assert_float_eq_tol(unpacked.elevator, 1.f, .001f);
  ck_assert_float_eq_tol(unpacked.rudder, -1.f, .001f);
  ck_assert_float_eq_tol(rpm, 2550.f, .1f);
  ck_assert_int_eq(lost, 0);

  Pm_UnpackAircraftData(Pm_PackAircraftData(&controls, 1313.f, PM_LOST_ELEVATOR | PM_LOST_RUDDER), &unpacked, &rpm, &lost);
  ck_assert_int_eq(lost, PM_LOST_ELEVATOR | PM_LOST_RUDDER);
  ck_assert_float_eq(unpacked.elevator, 0.f);
  ck_assert_float_eq(unpacked.rudder, 0.f);
  ck_assert_float_eq_tol(unpacked.aileron, controls.aileron, .005f);
  ck_assert_float_eq_tol(rpm, 1310.f, .1f);
} END_TEST

/**
 * @brief The deflections an aircraft flew, which the other clients draw, are the commanded ones
 * as the pilot's wounds scale them, the auto-level's when it flies for the pilot, and none for a
 * wreck.
 */
START_TEST(check_Aces_FlownControls) {

  Test_Flight t;
  Test_Launch(&t, Pm_AircraftIndex("spad-s7"), 40.f, 0.f, 1500.f);

  t.controls.elevator = .5f;
  t.controls.aileron = -.4f;
  t.controls.rudder = .8f;
  Test_Step(&t);

  PMoveControls flown = Pm_FlownControls();
  ck_assert_float_eq_tol(flown.elevator, .5f, .01f);
  ck_assert_float_eq_tol(flown.aileron, -.4f, .01f);
  ck_assert_float_eq_tol(flown.rudder, .8f, .01f);

  // a wounded pilot works half the stick
  t.stats[STAT_HEALTH] = (int16_t) (PM_PILOT_HEALTH * .5f);
  Test_Step(&t);

  flown = Pm_FlownControls();
  ck_assert_float_eq_tol(flown.elevator, .25f, .01f);
  ck_assert_float_eq_tol(flown.aileron, -.2f, .01f);
  ck_assert_float_eq_tol(flown.rudder, .4f, .01f);

  // the auto-level flies a banked aircraft's ailerons whatever the stick says
  t.stats[STAT_HEALTH] = (int16_t) PM_PILOT_HEALTH;
  t.pm.s.viewAngles.z = 60.f;
  t.controls = (PMoveControls) { .throttle = 1.f, .rudder = .5f };
  t.buttons = BUTTON_AUTO_LEVEL;
  Test_Step(&t);

  flown = Pm_FlownControls();
  ck_assert_float_lt(flown.aileron, -.1f);
  ck_assert_float_eq_tol(flown.rudder, 0.f, .001f);

  // a wreck flies none
  t.pm.s.flags |= PMF_CRASHED;
  t.controls.elevator = 1.f;
  Test_Step(&t);

  flown = Pm_FlownControls();
  ck_assert_float_eq(flown.elevator, 0.f);
  ck_assert_float_eq(flown.aileron, 0.f);
  ck_assert_float_eq(flown.rudder, 0.f);

  // and what is packed is what was flown
  t.pm.s.flags &= ~PMF_CRASHED;
  t.buttons = 0;
  t.controls = (PMoveControls) { .throttle = 1.f, .elevator = -1.f };
  Test_Step(&t);
  flown = Pm_FlownControls();

  PMoveControls unpacked;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(Pm_PackAircraftData(&flown, 0.f, 0), &unpacked, &rpm, &lost);
  ck_assert_float_eq_tol(unpacked.elevator, -1.f, .01f);
} END_TEST

/**
 * @brief Reads parts from JSON text, as the client game reads them from a model's aircraft.json.
 */
static bool Test_ReadParts(const char *text, CGameParts *parts, char *error, size_t size) {

  JSONContext *context = $(alloc(JSONContext), init);
  Data *data = $$(Data, dataWithConstMemory, (ident) text, strlen(text));

  PMoveReader reader = { .path = "test" };
  bool read = false;

  ident root = $(context, objectFromData, data, 0);
  if (root && $((Object *) root, isKindOfClass, _Dictionary())) {
    read = Cg_ReadParts(&reader, root, parts);
  } else if (root) {
    Pm_ReadError(&reader, "must hold an object");
  } else {
    const Error *e = $(context->errors, firstObject);
    Pm_ReadError(&reader, "%s", e->message->chars);
  }

  snprintf(error, size, "%s", reader.error);

  release(root);
  release(data);
  release(context);

  return read;
}

/**
 * @brief The SPAD's parts, and a part nested in another, as an aircraft.json has them.
 */
static const char *Test_PartsConfig =
  "{ \"parts\": [\n"
  "  { \"name\": \"rudder\", \"model\": \"rudder.obj\", \"driver\": \"rudder\", \"pivot\": [-2.4206, 0, 0.6311],\n"
  "    \"axis\": [0, 0, 1], \"travel\": [[-1, -15], [1, 15]] },\n"
  "  { \"name\": \"elevator\", \"model\": \"elevator.obj\", \"driver\": \"elevator\", \"pivot\": [-2.3156, 0, 0.5031],\n"
  "    \"axis\": [0, 1, 0], \"travel\": [[-1, -15], [1, 15]] },\n"
  "  { \"name\": \"aileron-left\", \"model\": \"aileron-left.obj\", \"driver\": \"aileron\", \"pivot\": [1.3044, 2.965, 0.9091],\n"
  "    \"axis\": [0, 1, 0], \"travel\": [[-0.75, 15], [0, 0], [0.75, -15]] },\n"
  "  { \"name\": \"aileron-right\", \"model\": \"aileron-right.obj\", \"driver\": \"aileron\", \"pivot\": [1.3044, -2.965, 0.9091],\n"
  "    \"axis\": [0, 1, 0], \"travel\": [[-0.75, -15], [0, 0], [0.75, 15]] },\n"
  "  // a part that only turns the part nested in it\n"
  "  { \"name\": \"warp\", \"driver\": \"aileron\", \"pivot\": [0, 0, 0], \"axis\": [1, 0, 0], \"travel\": [[-1, -1], [1, 1]],\n"
  "    \"parts\": [\n"
  "      { \"name\": \"warp-tip\", \"model\": \"warp-tip.obj\", \"driver\": \"aileron\", \"pivot\": [0, 3, 0], \"axis\": [0, 0, 2],\n"
  "        \"travel\": [[-1, -2], [1, 2]] }\n"
  "    ] },\n"
  "  // the wheels, which no control turns, and a pair that is canted, as acwheels.py writes them\n"
  "  { \"name\": \"wheels\", \"model\": \"wheels.obj\", \"driver\": \"wheels\", \"pivot\": [1.97, 0, -1.125],\n"
  "    \"axis\": [0, 1, 0], \"radius\": 0.3544 },\n"
  "  { \"name\": \"wheels-2\", \"model\": \"wheels-2.obj\", \"driver\": \"wheels\", \"pivot\": [2.5, 1, -1],\n"
  "    \"axis\": [0, 0.99863, -0.0523], \"radius\": 0.32 }\n"
  "] }\n";

/**
 * @brief One part, `{ "parts": [ { ... } ] }`, for the cases that are refused.
 */
#define Test_Part(fields) "{ \"parts\": [ { " fields " } ] }"
#define Test_Rudder "\"name\": \"a\", \"driver\": \"rudder\", \"pivot\": [0, 0, 0], \"axis\": [0, 0, 1]"
#define Test_Wheels "\"name\": \"a\", \"driver\": \"wheels\", \"pivot\": [0, 0, 0]"

/**
 * @return Where the part's model's point is in the world, for an entity at the origin and angles.
 */
static Vec3 Test_PartPoint(const Vec3 point, const Vec3 origin, const Vec3 angles) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  return Vec3_Add(origin, Vec3_Add(Vec3_Add(Vec3_Scale(forward, point.x), Vec3_Scale(right, -point.y)), Vec3_Scale(up, point.z)));
}

/**
 * @brief Parts give each one's model, driver, hinge and travel, and a part nests in another.
 * Anything else is refused, and says where.
 */
START_TEST(check_Aces_PartsConfig) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];

  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));
  ck_assert_int_eq(parts.numParts, 8);

  const CGamePart *elevator = &parts.parts[1];
  ck_assert_str_eq(elevator->name, "elevator");
  ck_assert_str_eq(elevator->model, "elevator.obj");
  ck_assert_int_eq(elevator->driver, CG_DEFLECTION_ELEVATOR);
  ck_assert_float_eq_tol(elevator->pivot.x, -2.3156f, 1e-5f);
  ck_assert_float_eq_tol(elevator->pivot.z, .5031f, 1e-5f);
  ck_assert_float_eq_tol(elevator->axis.y, 1.f, 1e-5f);
  ck_assert_int_eq(elevator->parent, -1);

  ck_assert_int_eq(parts.parts[3].driver, CG_DEFLECTION_AILERON);
  ck_assert_int_eq(parts.parts[3].numTable, 3);

  ck_assert_str_eq(parts.parts[4].model, "");
  ck_assert_int_eq(parts.parts[5].parent, 4);
  ck_assert_float_eq_tol(parts.parts[5].axis.z, 1.f, 1e-5f);                // normalized

  // the wheels have a radius and no table, and an axle that points to the left wing
  ck_assert(!elevator->wheels);
  ck_assert(parts.parts[6].wheels);
  ck_assert_str_eq(parts.parts[6].model, "wheels.obj");
  ck_assert_int_eq(parts.parts[6].numTable, 0);
  ck_assert_float_eq_tol(parts.parts[6].radius, .3544f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[6].pivot.x, 1.97f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[7].axis.y, .99863f, 1e-4f);
  ck_assert_float_eq_tol(Vec3_Length(parts.parts[7].axis), 1.f, 1e-5f);

  // an empty file has no parts
  ck_assert(Test_ReadParts("{}", &parts, error, sizeof(error)));
  ck_assert_int_eq(parts.numParts, 0);

  const char *invalid[] = {
    Test_Part("\"name\": \"a\", \"driver\": \"flaps\", \"pivot\": [0, 0, 0], \"axis\": [0, 0, 1], \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part("\"name\": \"a\", \"driver\": \"rudder\", \"pivot\": [0, 0], \"axis\": [0, 0, 1], \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part("\"name\": \"a\", \"driver\": \"rudder\", \"pivot\": [0, 0, 0], \"axis\": [0, 0, 0], \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1]]"),
    Test_Part(Test_Rudder ", \"travel\": [[1, -1], [-1, 1]]"),
    Test_Part(Test_Rudder ", \"travel\": []"),
    Test_Part(Test_Rudder),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"parts\": {}"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"color\": \"red\""),
    "{ \"parts\": [ { \"name\": \"a\" ",
    ("{ \"parts\": [ { " Test_Rudder ", \"travel\": [[-1, -1], [1, 1]] }, "       // a name twice
     "{ " Test_Rudder ", \"travel\": [[-1, -1], [1, 1]] } ] }"),
    "\"part\"",
    "{ \"parts\": \"a\" }",

    // the wheels: no travel, a radius of metres, and an axle toward the left wing
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0]"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": 0"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": -0.3"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": 30"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": \"big\""),
    Test_Part(Test_Wheels ", \"axis\": [0, -1, 0], \"radius\": 0.3"),
    Test_Part(Test_Wheels ", \"axis\": [1, 0, 0], \"radius\": 0.3"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": 0.3, \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"radius\": 0.3"),
  };

  for (size_t i = 0; i < lengthof(invalid); i++) {
    ck_assert_msg(!Test_ReadParts(invalid[i], &parts, error, sizeof(error)), "%s", invalid[i]);
    ck_assert_msg(strstr(error, "parts") || strstr(error, "line ") || strstr(error, "object"), "%s", error);
  }
} END_TEST

/**
 * @brief The structures, as `acbreak.py` writes them, and the surfaces and wheels that hang on them.
 */
static const char *Test_BreakConfig =
  "{ \"parts\": [\n"
  "  { \"name\": \"wing-left\", \"model\": \"wing-left.obj\", \"break\": \"left\", \"pivot\": [1, 3, 0.5], \"rest\": 0.6, \"radius\": 3.5,\n"
  "    \"parts\": [\n"
  "      { \"name\": \"aileron-left\", \"model\": \"aileron-left.obj\", \"driver\": \"aileron\", \"pivot\": [1.3, 2.9, 0.9],\n"
  "        \"axis\": [0, 1, 0], \"travel\": [[-1, 15], [1, -15]] },\n"
  "      { \"name\": \"wheels-left\", \"model\": \"wheels-left.obj\", \"driver\": \"wheels\", \"pivot\": [1.9, 0, -1.1],\n"
  "        \"axis\": [0, 1, 0], \"radius\": 0.35 }\n"
  "    ] },\n"
  "  { \"name\": \"wing-right\", \"model\": \"wing-right.obj\", \"break\": \"right\", \"pivot\": [1, -3, 0.5], \"rest\": 0.6, \"radius\": 3.5 },\n"
  "  { \"name\": \"tail\", \"model\": \"tail.obj\", \"break\": \"tail\", \"pivot\": [-2.2, 0, 0.4], \"rest\": 0.4, \"radius\": 1.5,\n"
  "    \"parts\": [\n"
  "      { \"name\": \"elevator\", \"model\": \"elevator.obj\", \"driver\": \"elevator\", \"pivot\": [-2.3, 0, 0.5],\n"
  "        \"axis\": [0, 1, 0], \"travel\": [[-1, -15], [1, 15]] }\n"
  "    ] }\n"
  "] }\n";

#define Test_Structure "\"name\": \"a\", \"model\": \"a.obj\", \"pivot\": [0, 0, 0]"

/**
 * @brief A structure is a part with a break, a pivot at its centre of mass, a rest and a radius, and
 * the surfaces and wheels that hang on it nest in it. Anything else is refused.
 */
START_TEST(check_Aces_BreakConfig) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];

  ck_assert_msg(Test_ReadParts(Test_BreakConfig, &parts, error, sizeof(error)), "%s", error);
  ck_assert_int_eq(parts.numParts, 6);

  ck_assert_int_eq(parts.parts[0].structure, CG_BREAK_LEFT);
  ck_assert_int_eq(parts.parts[3].structure, CG_BREAK_RIGHT);
  ck_assert_int_eq(parts.parts[4].structure, CG_BREAK_TAIL);
  ck_assert_str_eq(parts.parts[0].model, "wing-left.obj");
  ck_assert_float_eq_tol(parts.parts[0].pivot.y, 3.f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[0].rest, .6f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[0].radius, 3.5f, 1e-5f);
  ck_assert(!parts.parts[0].wheels);

  ck_assert_int_eq(parts.parts[1].parent, 0);
  ck_assert_int_eq(parts.parts[2].parent, 0);
  ck_assert_int_eq(parts.parts[5].parent, 4);
  ck_assert_int_eq(parts.parts[1].structure, CG_BREAK_NONE);

  const char *invalid[] = {
    Test_Part(Test_Structure ", \"break\": \"up\", \"rest\": 1, \"radius\": 1"),
    Test_Part("\"name\": \"a\", \"break\": \"left\", \"pivot\": [0, 0, 0], \"rest\": 1, \"radius\": 1"),
    Test_Part("\"name\": \"a\", \"model\": \"a.obj\", \"break\": \"left\", \"rest\": 1, \"radius\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"radius\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": -1, \"radius\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1, \"driver\": \"rudder\""),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1, \"axis\": [0, 0, 1]"),
    ("{ \"parts\": [ { " Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1 }, "       // a structure twice
     "{ \"name\": \"b\", \"model\": \"b.obj\", \"pivot\": [0, 0, 0], \"break\": \"left\", \"rest\": 1, \"radius\": 1 } ] }"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"rest\": 1"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], "                                       // a structure nested
              "\"parts\": [ { " Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1 } ]"),
  };

  for (size_t i = 0; i < lengthof(invalid); i++) {
    ck_assert_msg(!Test_ReadParts(invalid[i], &parts, error, sizeof(error)), "%s", invalid[i]);
    ck_assert_msg(strstr(error, "parts") || strstr(error, "line ") || strstr(error, "object"), "%s", error);
  }
} END_TEST

/**
 * @brief A structure turns nothing, so what hangs on it is posed as if it were not there; and a piece that
 * separates carries its parts rigidly: placed at the aircraft's own frame, its pivot where it was, they
 * are exactly where the aircraft drew them, and turned about the pivot they keep their places in it.
 */
START_TEST(check_Aces_PieceRigid) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_BreakConfig, &parts, error, sizeof(error)));

  const float deflections[CG_NUM_DEFLECTIONS] = { .3f, -.6f, .2f };
  const Vec3 origin = MakeVec3(10.f, -20.f, 300.f), angles = MakeVec3(-12.f, 70.f, 35.f);

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);
  const Vec3 left = Vec3_Negate(right);

  const CGamePart *wing = &parts.parts[0];
  const Vec3 pivot = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(origin, wing->pivot.x, forward), wing->pivot.y, left), wing->pivot.z, up);

  // a turn about an axis through the pivot, of the whole piece
  const Vec3 axis = Vec3_Normalize(MakeVec3(1.f, 2.f, -1.f));
  const float radians = Radians(77.f);
  const Vec3 turned[3] = {
    Vec3_RotateAxis(forward, axis, radians), Vec3_RotateAxis(left, axis, radians), Vec3_RotateAxis(up, axis, radians),
  };

  for (int32_t i = 1; i < parts.numParts; i++) {
    if (parts.parts[i].parent != 0) {
      continue;
    }

    // the part, drawn on the aircraft
    Vec3 o, a;
    Cg_PartPose(&parts, i, deflections, NULL, origin, angles, &o, &a);

    // and as the piece carries it
    Vec3 axes[3], translation;
    Cg_PartFrame(&parts, i, deflections, NULL, axes, &translation);
    translation = Vec3_Subtract(translation, wing->pivot);

    Vec3 po, pa;
    Cg_PartPlace(axes, translation, forward, left, up, pivot, &po, &pa);
    ck_assert_float_eq_tol(Vec3_Distance(o, po), 0.f, 1e-4f);

    Vec3 f1, r1, u1, f2, r2, u2;
    Vec3_Vectors(a, &f1, &r1, &u1);
    Vec3_Vectors(pa, &f2, &r2, &u2);
    ck_assert_float_eq_tol(Vec3_Dot(f1, f2), 1.f, 1e-4f);
    ck_assert_float_eq_tol(Vec3_Dot(u1, u2), 1.f, 1e-4f);

    // turned about the pivot, it is where the rigid turn of its offset from the pivot puts it, and
    // turned as the piece is
    Vec3 to, ta;
    Cg_PartPlace(axes, translation, turned[0], turned[1], turned[2], pivot, &to, &ta);

    const Vec3 offset = Vec3_Subtract(o, pivot);
    ck_assert_float_eq_tol(Vec3_Distance(to, Vec3_Add(pivot, Vec3_RotateAxis(offset, axis, radians))), 0.f, 1e-3f);

    Vec3 f3, r3, u3;
    Vec3_Vectors(ta, &f3, &r3, &u3);
    ck_assert_float_eq_tol(Vec3_Dot(f3, Vec3_RotateAxis(f1, axis, radians)), 1.f, 1e-4f);
    ck_assert_float_eq_tol(Vec3_Dot(u3, Vec3_RotateAxis(u1, axis, radians)), 1.f, 1e-4f);
  }
} END_TEST

/**
 * @brief Every aircraft's parts, in its model's aircraft.json, read; each structure is given, at most
 * once, with its model, and every part with a model has it as a file, where the models are present.
 */
START_TEST(check_Aces_ShippedParts) {

  const PMoveFiles files = {
    .LoadFile = Fs_Load,
    .FreeFile = Fs_Free,
    .EnumerateFiles = Fs_Enumerate,
    .Warn = Com_Warn_,
  };

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const char *directory = Pm_AircraftModel(Pm_Aircraft(i));

    PMoveReader reader = { 0 };
    Dictionary *root = Pm_ReadFile(&reader, &files, va("models/aircraft/%s/aircraft.json", directory));
    ck_assert_msg(root != NULL, "%s", reader.error);

    CGameParts parts;
    ck_assert_msg(Cg_ReadParts(&reader, root, &parts), "%s", reader.error);
    release(root);

    // the models are checked where they are present, which in CI they are not
    const bool models = Fs_Exists(va("models/aircraft/%s/%s.obj", directory, directory));

    int32_t structures = 0;
    for (int32_t j = 0; j < parts.numParts; j++) {
      structures += parts.parts[j].structure != CG_BREAK_NONE;

      if (*parts.parts[j].model && models) {
        const char *path = va("models/aircraft/%s/%s", directory, parts.parts[j].model);
        ck_assert_msg(Fs_Exists(path), "%s", path);
      }
    }

    ck_assert_msg(structures == 3, "%s has %d structures", directory, structures);
  }
} END_TEST

/**
 * @brief A part's degrees are its table's, linear between its entries and held beyond them.
 */
START_TEST(check_Aces_PartDegrees) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const CGamePart *elevator = &parts.parts[1], *left = &parts.parts[2], *right = &parts.parts[3];

  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, 0.f), 0.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, .5f), 7.5f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, -1.f), -15.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, 3.f), 15.f, 1e-5f);

  // an aileron's travel is full at three quarters of the stick, and opposite on the other wing
  ck_assert_float_eq_tol(Cg_PartDegrees(right, .375f), 7.5f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(right, 1.f), 15.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(left, 1.f), -15.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(left, -.375f), 7.5f, 1e-5f);
} END_TEST

/**
 * @brief Each surface turns about its hinge, the right way: at a stick aft the elevator's trailing
 * edge rises and its hinge stays where it is; at a stick right the right aileron's trailing edge
 * rises and the left's falls; at a right rudder the rudder's trailing edge goes right. An aircraft
 * flown at any attitude carries its surfaces with it.
 */
START_TEST(check_Aces_PartPose) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const Vec3 attitudes[] = {
    Vec3_Zero(), MakeVec3(-20.f, 130.f, 35.f), MakeVec3(80.f, -40.f, 170.f), MakeVec3(0.f, 0.f, 180.f)
  };
  const Vec3 origin = MakeVec3(100.f, -50.f, 300.f);

  // a trailing edge point of each: 0.3 m aft of its hinge
  const Vec3 aft[] = {
    [0] = MakeVec3(-2.4206f - .3f, 0.f, .6311f),                    // the rudder
    [1] = MakeVec3(-2.3156f - .3f, 0.f, .5031f),                    // the elevator
    [2] = MakeVec3(1.3044f - .3f, 2.965f, .9091f),                  // the left aileron
    [3] = MakeVec3(1.3044f - .3f, -2.965f, .9091f),                 // the right aileron
  };

  for (size_t a = 0; a < lengthof(attitudes); a++) {
    Vec3 forward, right, up;
    Vec3_Vectors(attitudes[a], &forward, &right, &up);

    for (int32_t i = 0; i < 4; i++) {
      const CGamePart *part = &parts.parts[i];

      float rest[CG_NUM_DEFLECTIONS] = { 0.f }, full[CG_NUM_DEFLECTIONS] = { 0.f };
      full[part->driver] = 1.f;

      Vec3 o, r;
      Cg_PartPose(&parts, i, rest, NULL, origin, attitudes[a], &o, &r);
      const Vec3 neutral = Test_PartPoint(aft[i], o, r);
      ck_assert_float_lt(Vec3_Distance(neutral, Test_PartPoint(aft[i], origin, attitudes[a])), 1e-3f);

      Cg_PartPose(&parts, i, full, NULL, origin, attitudes[a], &o, &r);
      const Vec3 deflected = Test_PartPoint(aft[i], o, r);

      // the hinge stays put, and the point swings 0.3 m about it, through its travel
      const Vec3 hinge = Test_PartPoint(MakeVec3(part->pivot.x, part->pivot.y, part->pivot.z), o, r);
      ck_assert_float_lt(Vec3_Distance(hinge, Test_PartPoint(part->pivot, origin, attitudes[a])), 1e-3f);

      const float radians = Radians(fabsf(Cg_PartDegrees(part, 1.f)));
      ck_assert_float_eq_tol(Vec3_Distance(deflected, neutral), 2.f * .3f * sinf(radians / 2.f), 1e-3f);

      const Vec3 moved = Vec3_Subtract(deflected, neutral);
      switch (i) {
        case 0:
          ck_assert_float_gt(Vec3_Dot(moved, right), .05f);         // to the right
          break;
        case 1:
        case 3:
          ck_assert_float_gt(Vec3_Dot(moved, up), .05f);            // up
          break;
        case 2:
          ck_assert_float_lt(Vec3_Dot(moved, up), -.05f);           // down
          break;
      }

      // and the other way, the other way
      float opposite[CG_NUM_DEFLECTIONS] = { 0.f };
      opposite[part->driver] = -1.f;
      Cg_PartPose(&parts, i, opposite, NULL, origin, attitudes[a], &o, &r);
      const Vec3 back = Vec3_Subtract(Test_PartPoint(aft[i], o, r), neutral);
      ck_assert_float_lt(Vec3_Dot(back, moved), 0.f);
    }
  }
} END_TEST

/**
 * @brief A part nested in another is turned about its own hinge, and then the parent's: its point
 * lands where the two turns, in that order, put it.
 */
START_TEST(check_Aces_PartPoseNested) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const float deflections[CG_NUM_DEFLECTIONS] = { 0.f, 1.f, 0.f };
  const Vec3 point = MakeVec3(1.f, 4.f, 0.f);

  Vec3 o, r;
  Cg_PartPose(&parts, 5, deflections, NULL, Vec3_Zero(), Vec3_Zero(), &o, &r);
  const Vec3 got = Test_PartPoint(point, o, r);

  // the tip's own turn, 2 degrees about the vertical through (0, 3, 0), and then the parent's,
  // 1 degree about the x axis through the origin
  const float a = Radians(2.f), b = Radians(1.f);
  Vec3 p = MakeVec3(point.x, point.y - 3.f, point.z);
  p = MakeVec3(p.x * cosf(a) - p.y * sinf(a), p.x * sinf(a) + p.y * cosf(a), p.z);
  p.y += 3.f;
  p = MakeVec3(p.x, p.y * cosf(b) - p.z * sinf(b), p.y * sinf(b) + p.z * cosf(b));

  ck_assert_float_lt(Vec3_Distance(got, p), 1e-4f);

  // the part that only turns another has no model, but poses the same
  Cg_PartPose(&parts, 4, deflections, NULL, Vec3_Zero(), Vec3_Zero(), &o, &r);
  const Vec3 turned = Test_PartPoint(point, o, r);
  ck_assert_float_lt(Vec3_Distance(turned, MakeVec3(1.f, 4.f * cosf(b), 4.f * sinf(b))), 1e-4f);
} END_TEST

/**
 * @brief The wheels turn by the distance rolled over their radius: a metre of a tyre of half a metre's
 * radius is two radians, forward turns them right-handed about an axle that points to the left wing, and
 * backward the other way.
 */
START_TEST(check_Aces_WheelDegrees) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const CGamePart *wheels = &parts.parts[6];

  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, 0.f), 0.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, .3544f), Degrees(1.f), 1e-3f);
  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, 2.f * (float) M_PI * .3544f), 360.f, 1e-2f);
  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, -.3544f), -Degrees(1.f), 1e-3f);

  // a smaller tyre turns further for the same distance
  ck_assert_float_gt(Cg_WheelDegrees(&parts.parts[7], 1.f), Cg_WheelDegrees(wheels, 1.f));
} END_TEST

/**
 * @brief The wheels, turned by the distance rolled, stay on their axle and carry the tyre over the ground:
 * the hub does not move, and the tyre's lowest point, rolled forward a quarter turn, is the point that
 * was at the back. They stand still without rolls, and an aircraft flown at any attitude carries them
 * with it. Wheels that are canted turn about their own axle.
 */
START_TEST(check_Aces_PartPoseWheels) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const Vec3 attitudes[] = { Vec3_Zero(), MakeVec3(-20.f, 130.f, 35.f), MakeVec3(80.f, -40.f, 170.f) };
  const Vec3 origin = MakeVec3(100.f, -50.f, 300.f);

  for (size_t a = 0; a < lengthof(attitudes); a++) {
    for (int32_t i = 6; i < 8; i++) {
      const CGamePart *part = &parts.parts[i];

      const Vec3 hub = part->pivot;
      const Vec3 bottom = Vec3_Fmaf(hub, -part->radius, MakeVec3(0.f, 0.f, 1.f));

      float rolls[CG_MAX_PARTS] = { 0.f };
      Vec3 o, r;

      // standing still, or without rolls, the wheels are where the airframe has them
      Cg_PartPose(&parts, i, NULL, NULL, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);

      Cg_PartPose(&parts, i, NULL, rolls, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);

      // a quarter turn forward: the hub stays, and the lowest point of the tyre goes to the rear
      rolls[i] = 90.f;
      Cg_PartPose(&parts, i, NULL, rolls, origin, attitudes[a], &o, &r);

      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(hub, o, r), Test_PartPoint(hub, origin, attitudes[a])), 1e-3f);

      Vec3 forward, right, up;
      Vec3_Vectors(attitudes[a], &forward, &right, &up);

      const Vec3 moved = Vec3_Subtract(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a]));
      const float tyre = Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(hub, o, r));
      ck_assert_float_eq_tol(tyre, part->radius, 1e-3f);

      // forward over the ground, the tyre's bottom swings to the rear, and its rear to the top
      ck_assert_float_lt(Vec3_Dot(moved, forward), -.5f * part->radius);

      // the other wheels' rolls do not turn it
      float others[CG_MAX_PARTS] = { 0.f };
      others[i == 6 ? 7 : 6] = 90.f;
      Cg_PartPose(&parts, i, NULL, others, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);

      // and a full turn is the wheel where it was
      rolls[i] = 360.f;
      Cg_PartPose(&parts, i, NULL, rolls, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);
    }
  }

  // the canted wheel turns about its own axle: a point on its tyre keeps its distance from the hub,
  // along the axle too, and goes round it
  const CGamePart *canted = &parts.parts[7];
  const Vec3 point = Vec3_Add(canted->pivot, Vec3_Scale(Vec3_Cross(canted->axis, MakeVec3(1.f, 0.f, 0.f)), .3f));

  float rolls[CG_MAX_PARTS] = { 0.f };
  rolls[7] = 37.f;

  Vec3 o, r;
  Cg_PartPose(&parts, 7, NULL, rolls, Vec3_Zero(), Vec3_Zero(), &o, &r);
  const Vec3 turned = Test_PartPoint(point, o, r);

  ck_assert_float_eq_tol(Vec3_Distance(turned, canted->pivot), Vec3_Distance(point, canted->pivot), 1e-4f);
  ck_assert_float_eq_tol(Vec3_Dot(Vec3_Subtract(turned, canted->pivot), canted->axis), 0.f, 1e-4f);
  ck_assert_float_gt(Vec3_Distance(turned, point), .05f);
} END_TEST

/**
 * @brief Each aircraft's parts, in its model's aircraft.json, read, and every model in them is there,
 * where the models are present.
 */
START_TEST(check_Aces_PartsData) {

  const PMoveFiles files = {
    .LoadFile = Fs_Load,
    .FreeFile = Fs_Free,
    .EnumerateFiles = Fs_Enumerate,
    .Warn = Com_Warn_,
  };

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {

    // an aircraft that shares another's model, as the D.VIIF the D.VII's, has its parts too
    const char *name = Pm_AircraftModel(Pm_Aircraft(i));

    PMoveReader reader = { 0 };
    Dictionary *root = Pm_ReadFile(&reader, &files, va("models/aircraft/%s/aircraft.json", name));
    ck_assert_msg(root != NULL, "%s", reader.error);

    CGameParts parts;
    ck_assert_msg(Cg_ReadParts(&reader, root, &parts), "%s", reader.error);
    release(root);

    ck_assert_int_ge(parts.numParts, 3);

    // the models are checked where they are present, which in CI they are not
    const bool models = Fs_Exists(va("models/aircraft/%s/%s.obj", name, name));

    // every aircraft rolls on at least a pair of wheels
    int32_t numWheels = 0;

    for (int32_t j = 0; j < parts.numParts; j++) {
      const CGamePart *part = &parts.parts[j];

      if (*part->model && models) {
        const char *model = va("models/aircraft/%s/%s", name, part->model);
        ck_assert_msg(Fs_Exists(model), "%s", model);
      }

      ck_assert_int_lt(part->parent, j);

      // the wheels: of the size of a tyre, on an axle that is level, or nearly, and have a model
      if (part->wheels) {
        ck_assert_msg(*part->model, "%s's %s has no model", name, part->name);
        ck_assert_msg(part->radius >= .25f && part->radius <= .5f, "%s's %s has a radius of %g", name, part->name, part->radius);
        ck_assert_msg(part->axis.y > .99f, "%s's %s has an axle of %g, %g, %g", name, part->name, part->axis.x, part->axis.y, part->axis.z);
        ck_assert_msg(part->pivot.z < 0.f && part->pivot.x > 0.f, "%s's %s has its axle at %g, %g, %g", name, part->name,
                      part->pivot.x, part->pivot.y, part->pivot.z);

        // and a model that is not empty: its faces are most of its lines
        if (!models) {
          numWheels++;
          continue;
        }

        void *buffer;
        const int64_t length = Fs_Load(va("models/aircraft/%s/%s", name, part->model), &buffer);
        ck_assert(length > 0);
        int32_t numFaces = 0;
        for (const char *line = buffer; line && *line; line = strchr(line, '\n') ? strchr(line, '\n') + 1 : NULL) {
          numFaces += line[0] == 'f' && line[1] == ' ';
        }
        Fs_Free(buffer);
        ck_assert_msg(numFaces >= 100, "%s's %s has %d faces", name, part->name, numFaces);

        numWheels++;
        continue;
      }

      // a structure, the wings of a side or the tail, turns nothing: it has a model, and the size and
      // the height it lies at when it separates
      if (part->structure != CG_BREAK_NONE) {
        ck_assert_msg(*part->model, "%s's %s has no model", name, part->name);
        ck_assert_msg(part->radius > 0.f && part->rest >= 0.f, "%s's %s has a radius of %g and a rest of %g", name,
                      part->name, part->radius, part->rest);
        continue;
      }

      ck_assert_float_ge(fabsf(Cg_PartDegrees(part, 1.f)) + fabsf(Cg_PartDegrees(part, -1.f)), 1.f);

      // only the E.III's warping wings stay on when their control is lost; any other part is shed
      const bool warps = !Str_Compare(name, "fokker-e3") && part->driver == CG_DEFLECTION_AILERON;
      ck_assert_msg(part->fixed == warps, "%s's %s is %sfixed", name, part->name, part->fixed ? "" : "not ");
    }

    ck_assert_msg(numWheels >= 1, "%s has no wheels", name);
  }
} END_TEST

/**
 * @brief A surface eases to the deflection it is flown at, in a few frames, by no more than the
 * stick can move, and not past it.
 */
START_TEST(check_Aces_SmoothDeflection) {

  float d = 0.f;
  for (int32_t i = 0; i < 1000; i++) {
    const float next = Cg_SmoothDeflection(d, 1.f, .01f);
    ck_assert_float_ge(next, d);
    ck_assert_float_le(next, 1.f);
    ck_assert_float_le(next - d, 6.f * .01f + 1e-6f);
    d = next;
  }
  ck_assert_float_eq_tol(d, 1.f, 1e-4f);

  // from one stop to the other takes about a third of a second, as quickly as the stick may move
  d = -1.f;
  int32_t frames = 0;
  while (d < .99f && frames < 1000) {
    d = Cg_SmoothDeflection(d, 1.f, .01f);
    frames++;
  }
  ck_assert_int_ge(frames, 33);
  ck_assert_int_le(frames, 50);

  // a long frame does not overshoot
  ck_assert_float_le(Cg_SmoothDeflection(0.f, .2f, 10.f), .2f);
  ck_assert_float_eq(Cg_SmoothDeflection(.4f, .4f, .02f), .4f);
} END_TEST

/**
 * @brief An aircraft's model directory is its name, unless it names another's, and is never empty.
 */
START_TEST(check_Aces_AircraftModel) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    const char *model = Pm_AircraftModel(a);

    ck_assert_ptr_nonnull(model);
    ck_assert(*model);

    if (!*a->model) {
      ck_assert_str_eq(model, a->name);
    }
  }
} END_TEST

/**
 * @brief In team play each side flies its own aircraft, and every aircraft has a side and a title.
 */
START_TEST(check_Aces_AircraftAllowed) {

  const int32_t spadS7 = Pm_AircraftIndex("spad-s7"), fokkerDr1 = Pm_AircraftIndex("fokker-dr1");
  const int32_t gotha = Pm_AircraftIndex("gotha-g5"), handleyPage = Pm_AircraftIndex("handley-page-o400");

  ck_assert(Pm_AircraftAllowed(spadS7, TEAM_RED));
  ck_assert(!Pm_AircraftAllowed(spadS7, TEAM_BLUE));
  ck_assert(Pm_AircraftAllowed(fokkerDr1, TEAM_BLUE));
  ck_assert(!Pm_AircraftAllowed(fokkerDr1, TEAM_RED));
  ck_assert(Pm_AircraftAllowed(fokkerDr1, TEAM_NONE));

  ck_assert(Pm_AircraftAllowed(gotha, TEAM_BLUE));
  ck_assert(!Pm_AircraftAllowed(gotha, TEAM_RED));
  ck_assert(Pm_AircraftAllowed(gotha, TEAM_NONE));
  ck_assert(Pm_AircraftAllowed(handleyPage, TEAM_RED));
  ck_assert(!Pm_AircraftAllowed(handleyPage, TEAM_BLUE));

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    ck_assert_msg(*a->title, "%s has no title", a->name);
    ck_assert_msg(Pm_AircraftAllowed(i, TEAM_RED) != Pm_AircraftAllowed(i, TEAM_BLUE),
                  "%s flies for neither side, or both", a->name);
  }
} END_TEST

/**
 * @brief An aerodrome keeps the aircraft it names, each by its whole name, or every one, naming none.
 */
START_TEST(check_Aces_AircraftKept) {

  const int32_t d7 = Pm_AircraftIndex("fokker-d7"), d7f = Pm_AircraftIndex("fokker-d7f");
  const int32_t dr1 = Pm_AircraftIndex("fokker-dr1");

  ck_assert(Pm_AircraftKept(NULL, d7));
  ck_assert(Pm_AircraftKept("", d7));

  ck_assert(Pm_AircraftKept("fokker-d7", d7));
  ck_assert(!Pm_AircraftKept("fokker-d7", d7f));
  ck_assert(!Pm_AircraftKept("fokker-d7f", d7));
  ck_assert(Pm_AircraftKept("fokker-d7f fokker-d7", d7));
  ck_assert(Pm_AircraftKept("fokker-d7 fokker-d7f", d7f));
  ck_assert(Pm_AircraftKept("pfalz-d3 fokker-dr1 albatros-d5", dr1));
  ck_assert(!Pm_AircraftKept("pfalz-d3 albatros-d5", dr1));
} END_TEST

/**
 * @brief An aircraft in level flight at cruise, trimmed and settled: at a good speed, with its
 * altitude held for a few seconds, which is where the step responses begin.
 */
static void Test_Cruise(Test_Flight *t, int32_t index, float speed) {

  Test_Launch(t, index, speed, 0.f, 1000.f);
  t->controls.throttle = .8f;

  for (int32_t j = 0; j < 4000 / TEST_MSEC; j++) {
    Test_HoldAltitude(t, 1000.f);
    Test_Step(t);
  }

  t->controls.elevator = t->controls.aileron = t->controls.rudder = 0.f;
}

/**
 * @return The rate, in degrees per second, at which the right wing turned about the nose in the last
 * step: the roll about the aircraft's own axis, which its Euler roll does not give once its nose is
 * pitched or yawed away.
 */
static float Test_RollRate(Test_Flight *t, Vec3 *right) {

  Vec3 f, r;
  Vec3_Vectors(t->pm.s.viewAngles, &f, &r, NULL);

  const float rate = Degrees(atan2f(Vec3_Dot(Vec3_Cross(*right, r), f), Vec3_Dot(*right, r))) / (TEST_MSEC / 1000.f);
  *right = r;

  return rate;
}

/**
 * @return The nose's sideslip against its flight path, in degrees, positive as the air comes from
 * the right.
 */
static float Test_Slip(const Test_Flight *t) {

  Vec3 f, r;
  Vec3_Vectors(t->pm.s.viewAngles, &f, &r, NULL);

  return Degrees(atan2f(Vec3_Dot(t->pm.s.velocity, r), Vec3_Dot(t->pm.s.velocity, f)));
}

/**
 * @brief With the ailerons put fully over, a fighter's roll rate climbs to its rated rate, and
 * overshoots it: the yaw that the ailerons make, and the dihedral's roll against the slip that the
 * yaw makes, take it back, and it rocks about the rate that it settles at. A bomber does too, but
 * its rate is too slow to show it.
 */
START_TEST(check_Aces_RollStep) {

  float fast = 0.f;
  int32_t numFast = 0;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Cruise(&t, i, Maxf(.7f * a->maxSpeed, 1.8f * a->stallSpeed));

    Vec3 right;
    Vec3_Vectors(t.pm.s.viewAngles, NULL, &right, NULL);

    t.controls.aileron = 1.f;

    float rates[500];
    const int32_t steps = lengthof(rates);
    for (int32_t j = 0; j < steps; j++) {
      Test_Step(&t);
      rates[j] = Test_RollRate(&t, &right);
    }

    // it settles to the mean of the last half second, and peaks above it after the first tenth
    float settled = 0.f, peak = 0.f;
    for (int32_t j = steps - 62; j < steps; j++) {
      settled += rates[j] / 62.f;
    }
    for (int32_t j = 12; j < steps; j++) {
      peak = Maxf(peak, rates[j]);
    }

    int32_t rise = 0, last = 0;
    while (rise < steps && rates[rise] < .9f * settled) {
      rise++;
    }
    for (int32_t j = 0; j < steps; j++) {
      if (fabsf(rates[j] - settled) > .05f * settled) {
        last = j;
      }
    }

    const float overshoot = 100.f * (peak - settled) / settled;
    printf("%s: ailerons over, rolls at %.0f of %.0f degrees per second: 90%% in %.2f s, %.0f%% overshoot, within 5%% after %.1f s\n",
           a->name, settled, a->rollRate, rise * TEST_MSEC / 1000.f, overshoot, (last + 1) * TEST_MSEC / 1000.f);
    fflush(stdout);

    ck_assert_float_ge(settled, .75f * a->rollRate);
    ck_assert_float_le(settled, 1.25f * a->rollRate);

    // quickly, not at once
    ck_assert_float_lt(rise * TEST_MSEC / 1000.f, .6f);
    ck_assert_float_gt(rise * TEST_MSEC / 1000.f, .08f);

    if (a->rollRate >= 90.f) {
      ck_assert_float_gt(overshoot, 1.f);
      ck_assert_float_lt(overshoot, 50.f);

      fast += overshoot;
      numFast++;
    }
  }

  ck_assert_float_gt(fast / numFast, 6.f);
} END_TEST

/**
 * @brief The ailerons yaw the nose away from the roll, so that a turn needs rudder: put fully over,
 * the air comes from the side that the wing is rolling toward, and more so at low speed and high
 * angle of attack than at high speed.
 */
START_TEST(check_Aces_AdverseYaw) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    float slips[2][2];
    const float speeds[] = { 1.35f * a->stallSpeed, Maxf(.8f * a->maxSpeed, 2.2f * a->stallSpeed) };
    for (int32_t j = 0; j < 2; j++) {
      for (int32_t side = 0; side < 2; side++) {
        Test_Flight t;
        Test_Cruise(&t, i, speeds[j]);
        t.controls.aileron = side ? -1.f : 1.f;

        float slip = 0.f;
        for (int32_t k = 0; k < 1000 / TEST_MSEC; k++) {
          Test_Step(&t);
          slip = side ? Minf(slip, Test_Slip(&t)) : Maxf(slip, Test_Slip(&t));
        }
        slips[j][side] = slip;
      }
    }

    printf("%s: ailerons over for a second slip the nose %.1f degrees off its path at %.0f m/s, and %.1f at %.0f m/s\n",
           a->name, slips[0][0], speeds[0], slips[1][0], speeds[1]);
    fflush(stdout);

    // a roll to the right yaws the nose to the left, so the air comes from the right, and a roll to the
    // left the other way
    ck_assert_float_gt(slips[0][0], 1.f);
    ck_assert_float_lt(slips[0][1], -1.f);
    ck_assert_float_gt(slips[0][0], slips[1][0]);
  }
} END_TEST

/**
 * @brief The nose rocks about the air: kicked with the rudder, it swings back past where it began and
 * again, in a Dutch roll that the yaw's damping brings to rest over some cycles, at a period of a
 * few seconds.
 */
START_TEST(check_Aces_DutchRoll) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Cruise(&t, i, Maxf(.7f * a->maxSpeed, 1.8f * a->stallSpeed));

    // the rudder, over for half a second, and then let go
    t.controls.rudder = .6f;
    for (int32_t j = 0; j < 500 / TEST_MSEC; j++) {
      Test_Step(&t);
    }
    t.controls.rudder = 0.f;

    // the sideslip's extremes after that, which alternate
    float extremes[8], times[8];
    int32_t n = 0;

    float previous = Test_Slip(&t), slope = 0.f;
    for (int32_t j = 0; j < 14 * 1000 / TEST_MSEC && n < 6; j++) {
      Test_Step(&t);

      const float slip = Test_Slip(&t);
      const float rate = slip - previous;
      if (slope != 0.f && rate * slope < 0.f && fabsf(previous) > .1f) {
        extremes[n] = previous;
        times[n++] = j * TEST_MSEC / 1000.f;
      }
      if (fabsf(rate) > 1e-5f) {
        slope = rate;
      }
      previous = slip;
    }

    // the period from every other extreme, and the damping ratio from the ratio of their sizes
    float period = 0.f, damping = 0.f;
    if (n >= 3) {
      period = times[2] - times[0];
      const float decay = logf(fabsf(extremes[2] / extremes[0]));
      damping = -decay / sqrtf(4.f * (float) M_PI * (float) M_PI + decay * decay);
    }

    printf("%s: kicked with the rudder, its slip rocks %d times, with a period of %.1f s and a damping ratio of %.2f:",
           a->name, n, period, damping);
    for (int32_t j = 0; j < n && j < 5; j++) {
      printf(" %.1f", extremes[j]);
    }
    printf("\n");
    fflush(stdout);

    // it rocks back past zero at least once, which a nose with no inertia does not
    ck_assert_int_ge(n, 3);
    ck_assert(extremes[0] * extremes[1] < 0.f);
    ck_assert_float_gt(period, .8f);
    ck_assert_float_lt(period, 8.f);
    ck_assert_float_gt(damping, 0.f);
    ck_assert_float_lt(damping, .8f);
  }
} END_TEST

/**
 * @return The spin's turn about its flight path, in degrees per second, from the step that the
 * aircraft's right wing took about it.
 */
static float Test_SpinTurn(Test_Flight *t, Vec3 *right) {

  Vec3 r;
  Vec3_Vectors(t->pm.s.viewAngles, NULL, &r, NULL);

  const Vec3 dir = Vec3_Normalize(t->pm.s.velocity);
  const float rate = Degrees(atan2f(Vec3_Dot(Vec3_Cross(*right, r), dir), Vec3_Dot(*right, r))) / (TEST_MSEC / 1000.f);
  *right = r;

  return rate;
}

/**
 * @brief A spin builds and dies away gradually, through the rate of its turn, rather than being on or
 * off: stalled with the rudder over, the turn takes a good part of a second to come from a tenth of
 * its rate to nine tenths, in no step more than a few percent of it; and held against by the rudder,
 * with the stick forward, it dies away as slowly.
 */
START_TEST(check_Aces_SpinIsGradual) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, .85f * a->maxSpeed, 0.f, 3000.f);
    t.controls.elevator = 1.f;
    t.controls.rudder = .5f;

    Vec3 right;
    Vec3_Vectors(t.pm.s.viewAngles, NULL, &right, NULL);

    // the rate of its turn, from the stall to a developed spin and out of it
    float rates[2000];
    int32_t n = 0, spinning = -1;
    for (int32_t j = 0; j < 16 * 1000 / TEST_MSEC; j++) {
      if (spinning >= 0 && n - spinning == 3000 / TEST_MSEC) {
        t.controls.elevator = -1.f;
        t.controls.rudder = (t.pm.s.flags & PMF_SPIN_RIGHT) ? -1.f : 1.f;
      }

      Test_Step(&t);
      rates[n++] = fabsf(Test_SpinTurn(&t, &right));

      if (spinning < 0 && (t.pm.s.flags & PMF_SPINNING)) {
        spinning = n;
      }
    }

    ck_assert(spinning >= 0);

    // smoothed over a twentieth of a second, which is as fast as the rate is read
    float smooth[2000];
    for (int32_t j = 0; j < n; j++) {
      float sum = 0.f;
      int32_t count = 0;
      for (int32_t k = Maxi(0, j - 6); k <= j; k++, count++) {
        sum += rates[k];
      }
      smooth[j] = sum / count;
    }

    // its developed rate is the most that it reaches before the recovery
    const int32_t recovery = spinning + 3000 / TEST_MSEC;
    float developed = 0.f;
    for (int32_t j = 0; j < recovery; j++) {
      developed = Maxf(developed, smooth[j]);
    }

    // entry, from a tenth to nine tenths of the developed rate
    int32_t from = 0, to;
    while (from < n && smooth[from] < .1f * developed) {
      from++;
    }
    to = from;
    while (to < n && smooth[to] < .9f * developed) {
      to++;
    }
    const float entry = (to - from) * TEST_MSEC / 1000.f;

    // and out, from nine tenths of the rate at the start of the recovery to a tenth of it
    const float held = smooth[recovery];
    int32_t out = recovery, end;
    while (out < n && smooth[out] > .9f * held) {
      out++;
    }
    end = out;
    while (end < n && smooth[end] > .1f * held) {
      end++;
    }
    const float exit = (end - out) * TEST_MSEC / 1000.f;

    // the biggest change from one step to the next, as a share of the developed rate
    float jump = 0.f;
    for (int32_t j = 1; j < n; j++) {
      jump = Maxf(jump, fabsf(smooth[j] - smooth[j - 1]) / developed);
    }

    printf("%s: spins up from 10%% to 90%% of %.0f degrees per second in %.2f s, and out in %.2f s, in no step more than %.1f%%\n",
           a->name, developed, entry, exit, 100.f * jump);
    fflush(stdout);

    ck_assert_float_gt(developed, 100.f);
    ck_assert_float_gt(entry, .25f);
    ck_assert_float_gt(exit, .2f);
    ck_assert_float_lt(jump, .06f);
  }
} END_TEST

/**
 * @brief The lift that the wing makes does not step as it stalls, or as it flies again: pulled slowly
 * through the peak of its lift and eased back, the load on the aircraft, from one step to the next,
 * never changes by more than a part of a g, where a stall that turned on and off would change it by
 * several.
 */
START_TEST(check_Aces_StallIsMush) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, 1.3f * a->stallSpeed, 0.f, 2000.f);
    t.controls.throttle = .6f;

    float biggest = 0.f, peak = 0.f, low = 1000.f, previous = 1.f;
    bool stalled = false, recovered = false;

    // the stick slowly back through the stall, and then forward again
    for (int32_t j = 0; j < 14 * 1000 / TEST_MSEC; j++) {
      const float seconds = j * TEST_MSEC / 1000.f;
      t.controls.elevator = seconds < 6.f ? Minf(1.f, seconds / 4.f) : Maxf(-.3f, 1.f - (seconds - 6.f) / 1.5f);

      const Vec3 velocity = t.pm.s.velocity;
      Test_Step(&t);

      const float load = Test_LoadFactor(&t, velocity);
      if (j > 1) {
        biggest = Maxf(biggest, fabsf(load - previous));
      }
      previous = load;
      peak = Maxf(peak, load);

      if (t.pm.s.flags & PMF_STALLED) {
        stalled = true;
        low = Minf(low, load);
      } else if (stalled) {
        recovered = true;
      }
    }

    printf("%s: through the stall and out of it, the load peaks at %.1f g, falls to %.1f g, and changes by %.2f g in a step at most\n",
           a->name, peak, low, biggest);
    fflush(stdout);

    ck_assert(stalled);
    ck_assert(recovered);
    ck_assert_float_lt(biggest, .35f);
  }
} END_TEST

/**
 * @brief Loads the roster from `data`, quetoo-data's `target/aces`, through the filesystem, as the
 * game does from its search paths.
 * @return True if every aircraft there loaded.
 */
static bool Test_LoadAircraft(const char *data) {

  Mem_Init();
  Fs_Init(FS_NONE);
  Fs_AddToSearchPath(data);

  const PMoveFiles files = {
    .LoadFile = Fs_Load,
    .FreeFile = Fs_Free,
    .EnumerateFiles = Fs_Enumerate,
    .Warn = Com_Warn_,
  };

  static char found[MAX_AIRCRAFT][MAX_QPATH];
  const int32_t count = Pm_EnumerateAircraft(&files, found);

  const char *names[MAX_AIRCRAFT];
  for (int32_t i = 0; i < count; i++) {
    names[i] = found[i];
  }

  return count > 0 && Pm_LoadAircraft(names, count, &files, NULL) == count;
}

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  const char *data = getenv("ACES_DATA") ?: ACES_DATA_DEFAULT;
  if (!Test_LoadAircraft(data)) {
    fprintf(stderr, "check_aces: the aircraft in %s did not all load: set ACES_DATA to quetoo-data's target/aces\n", data);
    return 1;
  }

  TCase *tcase = tcase_create("check_aces");
  tcase_set_timeout(tcase, 60);

  tcase_add_test(tcase, check_Aces_Controls);
  tcase_add_test(tcase, check_Aces_EngineCatches);
  tcase_add_test(tcase, check_Aces_AutoMixtureAircraft);
  tcase_add_test(tcase, check_Aces_AutoMixtureRuns);
  tcase_add_test(tcase, check_Aces_FokkerD7F);
  tcase_add_test(tcase, check_Aces_AltitudeThrottlePower);
  tcase_add_test(tcase, check_Aces_AltitudeThrottleDetonates);
  tcase_add_test(tcase, check_Aces_AltitudeThrottleClimb);
  tcase_add_test(tcase, check_Aces_RollStep);
  tcase_add_test(tcase, check_Aces_AdverseYaw);
  tcase_add_test(tcase, check_Aces_DutchRoll);
  tcase_add_test(tcase, check_Aces_SpinIsGradual);
  tcase_add_test(tcase, check_Aces_StallIsMush);
  tcase_add_test(tcase, check_Aces_AircraftData);  tcase_add_test(tcase, check_Aces_FlownControls);  tcase_add_test(tcase, check_Aces_PartsConfig);
  tcase_add_test(tcase, check_Aces_PartDegrees);
  tcase_add_test(tcase, check_Aces_PartPose);
  tcase_add_test(tcase, check_Aces_PartPoseNested);
  tcase_add_test(tcase, check_Aces_WheelDegrees);
  tcase_add_test(tcase, check_Aces_PartPoseWheels);
  tcase_add_test(tcase, check_Aces_PartsData);
  tcase_add_test(tcase, check_Aces_SmoothDeflection);


  tcase_add_test(tcase, check_Aces_AircraftAllowed);
  tcase_add_test(tcase, check_Aces_AircraftKept);
  tcase_add_test(tcase, check_Aces_AircraftModel);
  tcase_add_test(tcase, check_Aces_EngineOverspeeds);
  tcase_add_test(tcase, check_Aces_MaxSpeed);
  tcase_add_test(tcase, check_Aces_ClimbRate);
  tcase_add_test(tcase, check_Aces_StallSpeed);
  tcase_add_test(tcase, check_Aces_Loop);
  tcase_add_test(tcase, check_Aces_SnapPull);
  tcase_add_test(tcase, check_Aces_Spin);
  tcase_add_test(tcase, check_Aces_SpinShortCommands);
  tcase_add_test(tcase, check_Aces_SpinRecovery);
  tcase_add_test(tcase, check_Aces_GunsConverge);
  tcase_add_test(tcase, check_Aces_GunLead);
  tcase_add_test(tcase, check_Aces_MountArcs);
  tcase_add_test(tcase, check_Aces_GunnerLead);
  tcase_add_test(tcase, check_Aces_MountChoose);
  tcase_add_test(tcase, check_Aces_PulsedPullStalls);
  tcase_add_test(tcase, check_Aces_StallsInAClimb);
  tcase_add_test(tcase, check_Aces_RollRate);
  tcase_add_test(tcase, check_Aces_Rudder);
  tcase_add_test(tcase, check_Aces_HandsOff);
  tcase_add_test(tcase, check_Aces_ElevatorShotAway);
  tcase_add_test(tcase, check_Aces_Landing);
  tcase_add_test(tcase, check_Aces_GroundStart);
  tcase_add_test(tcase, check_Aces_TakeOff);
  tcase_add_test(tcase, check_Aces_TakeOffCentred);
  tcase_add_test(tcase, check_Aces_TakeOffTorque);
  tcase_add_test(tcase, check_Aces_LeavesTheGround);
  tcase_add_test(tcase, check_Aces_RollsOverSeams);
  tcase_add_test(tcase, check_Aces_TakeOffSwing);
  tcase_add_test(tcase, check_Aces_NoseOver);
  tcase_add_test(tcase, check_Aces_LandingRolls);
  tcase_add_test(tcase, check_Aces_GroundLoop);
  tcase_add_test(tcase, check_Aces_WindField);
  tcase_add_test(tcase, check_Aces_WindDrift);
  tcase_add_test(tcase, check_Aces_WindTakeOff);
  tcase_add_test(tcase, check_Aces_WindCrosswind);
  tcase_add_test(tcase, check_Aces_WindWreck);
  tcase_add_test(tcase, check_Aces_WindBomb);
  tcase_add_test(tcase, check_Aces_BotCrab);
  tcase_add_test(tcase, check_Aces_BotTakeOffIntoWind);
  tcase_add_test(tcase, check_Aces_TorqueRoll);
  tcase_add_test(tcase, check_Aces_Precession);
  tcase_add_test(tcase, check_Aces_CamelTurns);
  tcase_add_test(tcase, check_Aces_WoundedPilot);
  tcase_add_test(tcase, check_Aces_AutoLevel);
  tcase_add_test(tcase, check_Aces_FlyToward);
  tcase_add_test(tcase, check_Aces_Formation);
  tcase_add_test(tcase, check_Aces_FormationInWind);
  tcase_add_test(tcase, check_Aces_Rollout);
  tcase_add_test(tcase, check_Aces_HoldOnSlope);
  tcase_add_test(tcase, check_Aces_WingtipStrikesWall);
  tcase_add_test(tcase, check_Aces_EngineOff);
  tcase_add_test(tcase, check_Aces_Blip);
  tcase_add_test(tcase, check_Aces_BlipSpool);
  tcase_add_test(tcase, check_Aces_RotaryInertia);
  tcase_add_test(tcase, check_Aces_WingtipStrike);
  tcase_add_test(tcase, check_Aces_Slump);
  tcase_add_test(tcase, check_Aces_Balloon);
  tcase_add_test(tcase, check_Aces_BalloonDamage);
  tcase_add_test(tcase, check_Aces_BalloonHaul);
  tcase_add_test(tcase, check_Aces_WindsockFills);
  tcase_add_test(tcase, check_Aces_WindsockHangs);
  tcase_add_test(tcase, check_Aces_WindsockTurns);
  tcase_add_test(tcase, check_Aces_WreckFlies);
  tcase_add_test(tcase, check_Aces_LostSurfaces);
  tcase_add_test(tcase, check_Aces_BrokenUp);
  tcase_add_test(tcase, check_Aces_BrokenData);
  tcase_add_test(tcase, check_Aces_BreakConfig);
  tcase_add_test(tcase, check_Aces_PieceRigid);
  tcase_add_test(tcase, check_Aces_ShippedParts);

  Suite *suite = suite_create("check_aces");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();

  return failed;
}
