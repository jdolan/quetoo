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

#include "bg_flight.h"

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
 * @brief An aircraft in flight, its controls and its statistics.
 */
typedef struct {
  const PMoveAircraft *aircraft;
  PMove pm;
  PMoveControls controls;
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
 * @brief A field: nothing but the ground at z = 0.
 */
static CollisionTrace Test_TraceField(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };

  const float from = start.z + bounds.mins.z;
  const float to = end.z + bounds.mins.z;

  if (to < 0.f && from >= 0.f) {
    trace.fraction = from / (from - to);
    trace.end = Vec3_Mix(start, end, trace.fraction);
    trace.plane.normal = Vec3_Up();
  }

  return trace;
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
    .mixture = Pm_IdealMixture(altitude),
  };
}

/**
 * @brief Flies one command.
 */
static void Test_Step(Test_Flight *t) {

  t->pm.cmd = (PMoveCmd) { .msec = TEST_MSEC };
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
  t->controls.elevator = Clampf(.05f * (altitude - t->pm.s.origin.z) - .2f * t->pm.s.velocity.z, -1.f, 1.f);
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

      if (t.pm.s.velocity.z < -2.f) {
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
 * @brief From its maximum speed in level flight, each aircraft loops with the stick held back.
 */
START_TEST(check_Aces_Loop) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);
    t.controls.elevator = 1.f;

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
  }
} END_TEST

/**
 * @brief Held straight up, each aircraft can not hang on its propeller: it slows until its controls
 * no longer hold it, stalls, and its nose falls through the horizon.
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
    ck_assert_float_lt(lowest, -.25f);
  }
} END_TEST

/**
 * @brief Each aircraft rolls through 360 degrees about as fast as it is rated to.
 */
START_TEST(check_Aces_RollRate) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    Test_Flight t;
    Test_Launch(&t, i, Pm_Aircraft(i)->maxSpeed, 0.f, 1000.f);
    t.controls.aileron = 1.f;

    float travel = 0.f, last = 0.f;
    int32_t j;
    for (j = 0; j < 10 * 1000 / TEST_MSEC && travel < 360.f; j++) {
      Test_Step(&t);
      travel += fmodf(t.pm.s.viewAngles.z - last + 540.f, 360.f) - 180.f;
      last = t.pm.s.viewAngles.z;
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
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_aces");
  tcase_set_timeout(tcase, 60);

  tcase_add_test(tcase, check_Aces_Controls);
  tcase_add_test(tcase, check_Aces_EngineOverspeeds);
  tcase_add_test(tcase, check_Aces_MaxSpeed);
  tcase_add_test(tcase, check_Aces_ClimbRate);
  tcase_add_test(tcase, check_Aces_StallSpeed);
  tcase_add_test(tcase, check_Aces_Loop);
  tcase_add_test(tcase, check_Aces_StallsInAClimb);
  tcase_add_test(tcase, check_Aces_RollRate);
  tcase_add_test(tcase, check_Aces_Rudder);
  tcase_add_test(tcase, check_Aces_HandsOff);
  tcase_add_test(tcase, check_Aces_ElevatorShotAway);
  tcase_add_test(tcase, check_Aces_Landing);

  Suite *suite = suite_create("check_aces");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();

  return failed;
}
