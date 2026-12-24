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
#include "cg_aces_turf.h"

/**
 * @file
 * @brief Tests of the turf, and of how an aircraft rides over it, which the client game draws it by:
 * its springs ring and settle, it stands still at rest, it rocks and bounces as it rolls, at a walk,
 * in a fast taxi and on its take-off roll, alike at any frame rate, and it settles once it flies.
 */

/**
 * @brief How a ride jolted an aircraft through a run: the root mean square and the most of its height,
 * in metres, and of its pitch and its roll, in degrees.
 */
typedef struct {
  double squares[3];
  float most[3];
  int32_t count;
} Test_Jolts;

static void Test_Jolt(Test_Jolts *jolts, const CGameRide *ride) {

  const float values[3] = { ride->height.position, ride->pitch.position, ride->roll.position };

  for (int32_t i = 0; i < 3; i++) {
    jolts->squares[i] += values[i] * values[i];
    jolts->most[i] = Maxf(jolts->most[i], fabsf(values[i]));
  }

  jolts->count++;
}

static float Test_JoltSpread(const Test_Jolts *jolts, int32_t i) {
  return (float) sqrt(jolts->squares[i] / Maxi(jolts->count, 1));
}

/**
 * @brief Rides the aircraft straight across the field at the speed, from a few places and on a few
 * headings, for `seconds` each after two to settle, in frames of `fps` that fall unevenly, as a
 * client's do: one and a half frames, then half of one, then one.
 */
static Test_Jolts Test_RideAcross(const PMoveAircraft *a, float speed, float fps, float seconds) {

  Test_Jolts jolts = { 0 };

  for (int32_t path = 0; path < 8; path++) {
    const float yaw = path * 37.3f;
    Vec3 origin = MakeVec3(-3000.f + path * 241.7f, 1500.f - path * 173.1f, 50.f);
    const Vec3 velocity = MakeVec3(speed * cosf(Radians(yaw)), speed * sinf(Radians(yaw)), 0.f);

    CGameRide ride;
    Cg_RideReset(&ride, a, origin, yaw);

    for (int32_t j = 0; j < (int32_t) ((2.f + seconds) * fps); j++) {
      const float frame = (j % 3 == 0 ? 1.5f : j % 3 == 1 ? .5f : 1.f) / fps;

      origin = Vec3_Fmaf(origin, frame, velocity);
      Cg_RideUpdate(&ride, a, origin, yaw, velocity, 1.f, frame);

      if (j >= 2.f * fps) {
        Test_Jolt(&jolts, &ride);
      }
    }
  }

  return jolts;
}

/**
 * @brief A spring kicked by a step in the turf beneath it, of 2 cm, swings through where the aircraft
 * moves and back, a cycle or two, and settles: within 2 seconds it is within a tenth of its first
 * swing, at a fighter's natural frequency and a bomber's. Unkicked, it never stirs.
 */
START_TEST(check_Aces_SpringRings) {

  const float step = 1.f / 240.f;
  const float frequencies[] = { 1.8f, 1.1f };

  for (size_t i = 0; i < lengthof(frequencies); i++) {
    CGameSpring spring = { 0 };

    float first = 0.f, last = 0.f;
    int32_t crossings = 0;

    for (int32_t j = 0; j < 2.f / step; j++) {
      Cg_SpringUpdate(&spring, j == 0 ? .02f / step : 0.f, frequencies[i], .18f, step);

      if (j && (spring.position > 0.f) != (last > 0.f)) {
        crossings++;
      }
      if (!crossings) {
        first = Maxf(first, fabsf(spring.position));
      }
      last = spring.position;
    }

    Test_Report("a spring of %.1f Hz kicked by 2 cm swings %.2f cm, crosses back %d times in 2 s, and is within %.3f cm\n",
                frequencies[i], 100.f * first, crossings, 100.f * fabsf(spring.position));

    ck_assert_float_gt(first, .002f);
    ck_assert_int_ge(crossings, 2);
    ck_assert_float_lt(fabsf(spring.position), .1f * first);

    CGameSpring still = { 0 };
    for (int32_t j = 0; j < 2.f / step; j++) {
      Cg_SpringUpdate(&still, 0.f, frequencies[i], .18f, step);
    }

    ck_assert(still.position == 0.f && still.speed == 0.f);
  }
} END_TEST

/**
 * @brief Each aircraft standing on the turf, its wheels on it, is not stirred at all, however long it
 * stands; and the turf is the same wherever it is sought from, as every client seeks it.
 */
START_TEST(check_Aces_RideRest) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);
    const Vec3 origin = MakeVec3(123.f, -456.f, 20.f);

    CGameRide ride;
    Cg_RideReset(&ride, a, origin, 33.f);

    for (int32_t j = 0; j < 5 * 60; j++) {
      Cg_RideUpdate(&ride, a, origin, 33.f, Vec3_Zero(), 1.f, 1.f / 60.f);
    }

    ck_assert(ride.height.position == 0.f && ride.pitch.position == 0.f && ride.roll.position == 0.f);
  }

  ck_assert_float_eq(Cg_TurfHeight(1234.5f, -678.9f), Cg_TurfHeight(1234.5f, -678.9f));
} END_TEST

/**
 * @brief Each aircraft rocks and bounces as it rolls over the turf: hardly at a walk, plainly in a fast
 * taxi and on its take-off roll, within 5 cm of height, 2 degrees of pitch and 4 degrees of roll at the
 * most; and the same at 20 frames a second as at 144, within a tenth.
 */
START_TEST(check_Aces_RideRolls) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);

    const Test_Jolts walk = Test_RideAcross(a, 2.f, 60.f, 10.f);
    const Test_Jolts taxi = Test_RideAcross(a, 10.f, 60.f, 10.f);
    const Test_Jolts roll = Test_RideAcross(a, .8f * a->stallSpeed, 60.f, 10.f);
    const Test_Jolts slow = Test_RideAcross(a, 10.f, 20.f, 10.f);
    const Test_Jolts fast = Test_RideAcross(a, 10.f, 144.f, 10.f);

    Test_Report("%s: at a walk, its height rocks %.2f cm, its pitch %.2f and its roll %.2f degrees; taxiing at 10 m/s, "
                "%.2f cm, %.2f and %.2f, at most %.1f cm, %.2f and %.2f; on its take-off roll at %.0f m/s, %.2f cm, "
                "%.2f and %.2f, at most %.1f cm, %.2f and %.2f\n", a->name,
                100.f * Test_JoltSpread(&walk, 0), Test_JoltSpread(&walk, 1), Test_JoltSpread(&walk, 2),
                100.f * Test_JoltSpread(&taxi, 0), Test_JoltSpread(&taxi, 1), Test_JoltSpread(&taxi, 2),
                100.f * taxi.most[0], taxi.most[1], taxi.most[2], .8f * a->stallSpeed,
                100.f * Test_JoltSpread(&roll, 0), Test_JoltSpread(&roll, 1), Test_JoltSpread(&roll, 2),
                100.f * roll.most[0], roll.most[1], roll.most[2]);

    for (int32_t k = 0; k < 3; k++) {
      ck_assert_float_lt(Test_JoltSpread(&walk, k), .5f * Test_JoltSpread(&taxi, k));
      ck_assert_float_gt(Test_JoltSpread(&roll, k), .4f * Test_JoltSpread(&taxi, k));
      ck_assert_float_eq_tol(Test_JoltSpread(&slow, k), Test_JoltSpread(&fast, k), .1f * Test_JoltSpread(&fast, k));
    }

    ck_assert_float_gt(Test_JoltSpread(&taxi, 0), .002f);
    ck_assert_float_gt(Test_JoltSpread(&roll, 0), .002f);
    ck_assert_float_gt(Test_JoltSpread(&taxi, 1), .03f);
    ck_assert_float_gt(Test_JoltSpread(&roll, 1), .03f);

    const Test_Jolts runs[] = { walk, taxi, roll, slow, fast };
    for (size_t k = 0; k < lengthof(runs); k++) {
      ck_assert_float_lt(runs[k].most[0], .05f);
      ck_assert_float_lt(runs[k].most[1], 2.f);
      ck_assert_float_lt(runs[k].most[2], 4.f);
    }
  }
} END_TEST

/**
 * @brief A fighter and a bomber, flown off the field as a bot flies them, by the movement, which rolls
 * them over the world's smooth ground, are jolted as their client draws them through their take-off
 * roll, and not at all once the air over their wing carries them; and once they lift off, their
 * springs settle within 2 seconds.
 */
START_TEST(check_Aces_RideTakeOff) {

  const char *names[] = { "sopwith-camel", "handley-page-o400" };

  for (size_t i = 0; i < lengthof(names); i++) {
    Test_Flight t;
    Test_Ground(&t, Pm_AircraftIndex(names[i]), 0.f);

    CGameRide ride;
    Cg_RideReset(&ride, t.aircraft, t.pm.s.origin, t.pm.s.viewAngles.y);

    Test_Jolts rolling = { 0 };
    float flown = -1.f;

    for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC; j++) {

      if (t.pm.s.flags & PMF_ON_GROUND) {
        Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
      } else {
        Test_HoldWings(&t);
        t.controls.rudder = 0.f;
      }
      Test_Step(&t);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));

      const bool ground = t.pm.s.flags & PMF_ON_GROUND;
      Cg_RideUpdate(&ride, t.aircraft, t.pm.s.origin, t.pm.s.viewAngles.y, t.pm.s.velocity, ground ? 1.f : 0.f, TEST_MSEC / 1000.f);

      const float seconds = j * TEST_MSEC / 1000.f;
      if (ground && flown < 0.f) {
        Test_Jolt(&rolling, &ride);
      } else if (flown < 0.f) {
        flown = seconds;
      } else if (seconds - flown > 2.f) {
        break;
      }
    }

    Test_Report("%s: on its take-off roll, its height rocks %.2f cm, its pitch %.2f and its roll %.2f degrees, at most "
                "%.1f cm, %.2f and %.2f; it lifts off at %.1f s, and 2 s after is within %.2f mm, %.3f and %.3f degrees\n",
                t.aircraft->name, 100.f * Test_JoltSpread(&rolling, 0), Test_JoltSpread(&rolling, 1), Test_JoltSpread(&rolling, 2),
                100.f * rolling.most[0], rolling.most[1], rolling.most[2], flown,
                1000.f * fabsf(ride.height.position), fabsf(ride.pitch.position), fabsf(ride.roll.position));

    ck_assert_float_gt(flown, 0.f);
    ck_assert_float_gt(Test_JoltSpread(&rolling, 0), .001f);
    ck_assert_float_gt(rolling.most[1], .15f);
    ck_assert_float_lt(fabsf(ride.height.position), .001f);
    ck_assert_float_lt(fabsf(ride.pitch.position), .05f);
    ck_assert_float_lt(fabsf(ride.roll.position), .05f);
  }
} END_TEST

/**
 * @brief The share of a ride that an aircraft keeps is of the air over its wing, not of the ground
 * under its wheels: all of it at rest and none at flying speed, in a calm; and none at all in a wind
 * that blows the air over it fast enough to fly, though it moves slowly over the ground.
 */
START_TEST(check_Aces_RideShare) {

  Pm_SetWind(NULL);

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_float_eq(Cg_RideShare(a, Vec3_Zero()), 0.f);
    ck_assert_float_eq(Cg_RideShare(a, MakeVec3(-2.f * a->stallSpeed, 0.f, 0.f)), 0.f);

    const Vec3 taxi = MakeVec3(-10.f, 0.f, 0.f);
    ck_assert_float_gt(Cg_RideShare(a, taxi), 0.f);

    // a gale blowing east, at the aircraft that taxis west into it
    Pm_SetWind(&(PMoveWind) { .speed = 20.f * a->stallSpeed, .angle = 0.f });
    ck_assert_float_eq(Cg_RideShare(a, taxi), 0.f);
    Pm_SetWind(NULL);
  }
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddTurfTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_SpringRings);
  tcase_add_test(tcase, check_Aces_RideRest);
  tcase_add_test(tcase, check_Aces_RideRolls);
  tcase_add_test(tcase, check_Aces_RideTakeOff);
  tcase_add_test(tcase, check_Aces_RideShare);
}
