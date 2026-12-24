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

#include "tests_aces.h"

/**
 * @file
 * @brief Tests of the airship: the one that the roster holds, a Zeppelin L 30, is held up by its gas, settles to the height
 * where its lift is its weight, is carried by the wind, and turns as wide as such a hull does.
 */

/**
 * @return The roster's index of the first airship, which the tests fly.
 */
static int32_t Test_Airship(void) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      return i;
    }
  }

  ck_abort_msg("the roster holds no airship");
  return 0;
}

/**
 * @brief Flies the airship, with its controls as they are, for the seconds.
 */
static void Test_AirshipFly(Test_Flight *t, float seconds) {

  for (int32_t i = 0; i < (int32_t) (seconds * 1000.f / TEST_MSEC); i++) {
    Test_Step(t);
  }
}

/**
 * @brief The airship's data: it has a hull of gas, six propellers and no wing, and its figures are the L 30's.
 */
START_TEST(check_Aces_AirshipData) {

  const PMoveAircraft *a = Pm_Aircraft(Test_Airship());

  ck_assert(a->airship);
  ck_assert(a->noWakes);
  ck_assert_int_eq(a->numPropellers, 6);

  // 55,200 m3 of hydrogen lifts 64,000 kg at sea level
  ck_assert_float_eq_tol(Pm_AirshipLift(a, 0.f, 1.f), 64032.f, 100.f);

  // its raiding load floats it near the height that the L 30 reached, and no lower than its published ceiling's thin air
  const float height = Pm_AirshipHeight(a, a->mass, 1.f);
  Test_Report("%s at %.0f kg floats at %.0f m, rated %.0f m\n", a->name, a->mass, height, a->ceiling);
  ck_assert_float_gt(height, 3000.f);
  ck_assert_float_lt(height, 4200.f);

  // the full payload of 27,721 kg floats it at sea level and no higher
  ck_assert_float_lt(Pm_AirshipHeight(a, a->emptyMass + 27721.f, 1.f), 300.f);
}
END_TEST

/**
 * @brief No team, and no choice, is offered it: it belongs to a scripted flight that names it.
 */
START_TEST(check_Aces_AirshipNotOffered) {

  const int32_t index = Test_Airship();

  ck_assert(!Pm_AircraftAllowed(index, TEAM_RED));
  ck_assert(!Pm_AircraftAllowed(index, TEAM_BLUE));
  ck_assert(!Pm_AircraftAllowed(index, TEAM_NONE));

  // and its aeroplanes are offered as they were
  Test_ForEachAeroplane(i) {
    ck_assert(Pm_AircraftAllowed(i, TEAM_NONE));
  }
}
END_TEST

/**
 * @brief Left to itself the airship settles to the height at which its lift is its weight, at no more than its climb limit,
 * from above and from below.
 */
START_TEST(check_Aces_AirshipSettles) {

  const PMoveAircraft *a = Pm_Aircraft(Test_Airship());
  const float height = Pm_AirshipHeight(a, a->mass, 1.f);

  for (int32_t k = 0; k < 2; k++) {
    Test_Flight t;
    Test_Launch(&t, Test_Airship(), .8f * a->maxSpeed, 0.f, height + (k ? -600.f : 600.f));
    t.stats[STAT_MASS] = (int16_t) lroundf(a->mass / PM_AIRSHIP_MASS_UNIT);

    float fastest = 0.f;
    for (int32_t i = 0; i < 900 * 1000 / TEST_MSEC; i++) {
      Test_Step(&t);
      fastest = Maxf(fastest, fabsf(t.pm.s.velocity.z));
    }

    Test_Report("%s settles from %+.0f m: %.1f m from its height, at no more than %.2f m/s\n", a->name, k ? -600.f : 600.f,
                t.pm.s.origin.z - height, fastest);

    ck_assert_float_lt(fabsf(t.pm.s.origin.z - height), 30.f);
    ck_assert_float_lt(fastest, 3.1f);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));
  }
}
END_TEST

/**
 * @brief It rises as the load goes, and sinks as the gas does: the bombs dropped lift it by some 500 to 600 m, over minutes,
 * and a tenth of its gas lost sinks it by a kilometre.
 */
START_TEST(check_Aces_AirshipLoad) {

  const PMoveAircraft *a = Pm_Aircraft(Test_Airship());
  const float height = Pm_AirshipHeight(a, a->mass, 1.f);

  const float bombs = a->bombLoads[0].count * 50.8f;
  ck_assert_float_gt(bombs, 2000.f);

  Test_Flight t;
  Test_Launch(&t, Test_Airship(), .8f * a->maxSpeed, 0.f, height);
  t.stats[STAT_MASS] = (int16_t) lroundf((a->mass - bombs) / PM_AIRSHIP_MASS_UNIT);

  int32_t half = 0;
  for (int32_t i = 0; i < 1200 * 1000 / TEST_MSEC; i++) {
    Test_Step(&t);
    if (!half && t.pm.s.origin.z - height > .5f * (Pm_AirshipHeight(a, a->mass - bombs, 1.f) - height)) {
      half = i * TEST_MSEC / 1000;
    }
  }

  const float rise = t.pm.s.origin.z - height;
  Test_Report("%s drops %.0f kg of bombs: rises %.0f m, half of it in %d s\n", a->name, bombs, rise, half);
  ck_assert_float_gt(rise, 450.f);
  ck_assert_float_lt(rise, 650.f);
  ck_assert_int_gt(half, 30);

  Test_Launch(&t, Test_Airship(), .8f * a->maxSpeed, 0.f, height);
  t.stats[STAT_MASS] = (int16_t) lroundf(a->mass / PM_AIRSHIP_MASS_UNIT);
  t.stats[STAT_GAS] = 900;
  Test_AirshipFly(&t, 1200.f);

  const float sink = height - t.pm.s.origin.z;
  Test_Report("%s loses a tenth of its gas: sinks %.0f m\n", a->name, sink);
  ck_assert_float_gt(sink, 800.f);
  ck_assert_float_lt(sink, 1200.f);
}
END_TEST

/**
 * @brief Its engines hold it to its speed, at the height it flies at as at sea level, and closed it slows toward a stop.
 */
START_TEST(check_Aces_AirshipSpeed) {

  const PMoveAircraft *a = Pm_Aircraft(Test_Airship());

  const float heights[] = { 0.f, 3500.f };
  for (size_t k = 0; k < lengthof(heights); k++) {
    Test_Flight t;
    Test_Launch(&t, Test_Airship(), .5f * a->maxSpeed, 0.f, heights[k]);
    t.stats[STAT_MASS] = (int16_t) lroundf(a->mass / PM_AIRSHIP_MASS_UNIT);
    Test_AirshipFly(&t, 240.f);

    const float speed = Vec2_Length(Vec3_XY(t.pm.s.velocity));
    Test_Report("%s at %.0f m, full power: %.1f m/s, rated %.1f\n", a->name, heights[k], speed, a->maxSpeed);
    ck_assert_float_gt(speed, .93f * a->maxSpeed);
    ck_assert_float_lt(speed, 1.07f * a->maxSpeed);
  }

  Test_Flight t;
  Test_Launch(&t, Test_Airship(), a->maxSpeed, 0.f, 3000.f);
  t.stats[STAT_MASS] = (int16_t) lroundf(a->mass / PM_AIRSHIP_MASS_UNIT);
  t.controls.throttle = 0.f;
  Test_AirshipFly(&t, 120.f);
  ck_assert_float_lt(Vec2_Length(Vec3_XY(t.pm.s.velocity)), .1f * a->maxSpeed);
}
END_TEST

/**
 * @brief The rudder, held, swings it round a circle of some 890 m at full speed; with none it holds its heading.
 */
START_TEST(check_Aces_AirshipTurn) {

  const PMoveAircraft *a = Pm_Aircraft(Test_Airship());

  Test_Flight t;
  Test_Launch(&t, Test_Airship(), a->maxSpeed, 0.f, 3000.f);
  t.stats[STAT_MASS] = (int16_t) lroundf(a->mass / PM_AIRSHIP_MASS_UNIT);
  Test_AirshipFly(&t, 120.f);

  const float heading = t.pm.s.viewAngles.y;
  Test_AirshipFly(&t, 60.f);
  ck_assert_float_lt(fabsf(Degrees(remainderf(Radians(t.pm.s.viewAngles.y - heading), 2.f * (float) M_PI))), .5f);

  // a right turn, which is a falling yaw
  t.controls.rudder = 1.f;
  Test_AirshipFly(&t, 60.f);

  const float turned = Degrees(remainderf(Radians(t.pm.s.viewAngles.y - heading), 2.f * (float) M_PI));
  const float speed = Vec2_Length(Vec3_XY(t.pm.s.velocity));
  const float radius = speed / Radians(fabsf(turned) / 60.f);

  Test_Report("%s turns %.0f degrees in 60 s at %.1f m/s: a radius of %.0f m\n", a->name, turned, speed, radius);
  ck_assert_float_lt(turned, 0.f);
  ck_assert_float_gt(radius, 700.f);
  ck_assert_float_lt(radius, 1100.f);

  // it turns by the rudder's air: slowly at a crawl
  Test_Launch(&t, Test_Airship(), .2f * a->maxSpeed, 0.f, 3000.f);
  t.stats[STAT_MASS] = (int16_t) lroundf(a->mass / PM_AIRSHIP_MASS_UNIT);
  t.controls.throttle = 0.f;
  t.controls.rudder = 1.f;
  Test_AirshipFly(&t, 10.f);
  ck_assert_float_lt(fabsf(t.pm.s.viewAngles.y), 3.f);
}
END_TEST

/**
 * @brief The wind carries it: a hull that is in the air goes where the air does, at its own speed through it.
 */
START_TEST(check_Aces_AirshipWind) {

  const PMoveAircraft *a = Pm_Aircraft(Test_Airship());
  const PMoveWind wind = { .speed = 10.f, .angle = 90.f };

  Pm_SetWind(&wind);

  Test_Flight t;
  Test_Launch(&t, Test_Airship(), a->maxSpeed, 0.f, 3000.f);
  t.stats[STAT_MASS] = (int16_t) lroundf(a->mass / PM_AIRSHIP_MASS_UNIT);
  t.controls.throttle = 0.f;
  Test_AirshipFly(&t, 600.f);

  // with its engines closed, it drifts at the wind's speed and heading, as a balloon does
  const Vec2 drift = Vec3_XY(t.pm.s.velocity);
  Test_Report("%s with its engines closed in a wind of 10 m/s: %.1f, %.1f m/s over the ground\n", a->name, drift.x, drift.y);

  Pm_SetWind(NULL);

  // which is the wind at its height, that blows harder aloft
  Pm_SetWind(&wind);
  const Vec3 aloft = Pm_WindAt(t.pm.s.origin, t.pm.s.origin.z);
  Pm_SetWind(NULL);

  ck_assert_float_lt(fabsf(drift.x - aloft.x), 1.f);
  ck_assert_float_lt(fabsf(drift.y - aloft.y), 1.f);
  ck_assert_float_gt(aloft.y, 10.f);
}
END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddAirshipTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_AirshipData);
  tcase_add_test(tcase, check_Aces_AirshipNotOffered);
  tcase_add_test(tcase, check_Aces_AirshipSettles);
  tcase_add_test(tcase, check_Aces_AirshipLoad);
  tcase_add_test(tcase, check_Aces_AirshipSpeed);
  tcase_add_test(tcase, check_Aces_AirshipTurn);
  tcase_add_test(tcase, check_Aces_AirshipWind);
}
