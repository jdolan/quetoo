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
 * @brief Flight tests of the aces aircraft: each flies as its spec sheet says, in open air.
 *
 * The flight model is fitted to each aircraft's maximum speed, climb and stalling speed, so these
 * fly it, by simple autopilots, and measure them. The rest are what flying it should feel like: a
 * loop from a shallow dive, a stall that the aircraft can not hang on its propeller through, the
 * roll it is rated for, a hands-off flight that stays level, and a control surface shot away.
 */

/**
 * @brief Flown level at full throttle, each aircraft reaches its maximum speed.
 */
START_TEST(check_Aces_MaxSpeed) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Launch(&t, i, .8f * Pm_Aircraft(i)->maxSpeed, 0.f, 0.f);

    for (int32_t j = 0; j < 120 * 1000 / TEST_MSEC; j++) {
      Test_HoldAltitude(&t, 0.f);
      Test_Step(&t);
    }

    const float speed = Test_Speed(&t);
    Test_Report("%s: maximum speed %.1f m/s, rated %.1f m/s\n", t.aircraft->name, speed, t.aircraft->maxSpeed);

    ck_assert_float_eq_tol(speed, t.aircraft->maxSpeed, .05f * t.aircraft->maxSpeed);
  }
} END_TEST

/**
 * @brief Held at its best climbing speed at full throttle, each aircraft climbs at its best rate.
 */
START_TEST(check_Aces_ClimbRate) {

  Test_ForEachAeroplane(i) {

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
    Test_Report("%s: climb %.2f m/s at %.1f m/s, rated %.2f m/s\n", t.aircraft->name, rate, Test_Speed(&t), t.aircraft->climbRate);

    ck_assert_float_eq_tol(rate, t.aircraft->climbRate, .15f * t.aircraft->climbRate);
  }
} END_TEST

/**
 * @brief Held at its climbing speed at full throttle, each aircraft climbs at its service ceiling at
 * PM_SERVICE_CLIMB, as its engine's loss of power with the height is solved for it to, and halfway
 * there at the rate that its steady climb is reckoned at; and each fit is one that a wing and an
 * engine could have.
 */
START_TEST(check_Aces_Ceiling) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->ceiling <= 0.f) {
      continue;
    }

    float rates[2];
    const float altitudes[] = { .5f * a->ceiling, a->ceiling };

    for (size_t k = 0; k < lengthof(altitudes); k++) {
      Test_Flight t;
      Test_Launch(&t, i, Pm_ClimbSpeed(a, altitudes[k]), 0.f, altitudes[k]);

      for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {
        Test_HoldSpeed(&t, Pm_ClimbSpeed(a, t.pm.s.origin.z));
        Test_Step(&t);
      }

      const float start = t.pm.s.origin.z;

      for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {
        Test_HoldSpeed(&t, Pm_ClimbSpeed(a, t.pm.s.origin.z));
        Test_Step(&t);
      }

      rates[k] = (t.pm.s.origin.z - start) / 20.f;
    }

    const float half = Pm_ClimbRate(a, altitudes[0], Pm_ClimbSpeed(a, altitudes[0]), 1.f, 1.f);

    Test_Report("%s: climbs %.2f m/s at %.0f m, reckoned %.2f, and %.2f m/s at its ceiling of %.0f m; its engine loses "
                "%.2f of the density law's loss of power, and its propeller gives %.2f more in the climb, its induced drag %.3f\n",
                a->name, rates[0], altitudes[0], half, rates[1], a->ceiling, a->powerLapse, a->propellerClimb, a->dragInduced);

    ck_assert_float_eq_tol(Pm_Ceiling(a, 1.f, PM_SERVICE_CLIMB), a->ceiling, .02f * a->ceiling);
    ck_assert_float_eq_tol(rates[0], half, .15f * half);
    ck_assert_float_eq_tol(rates[1], PM_SERVICE_CLIMB, .3f);

    // an engine that holds its power with the height at least as well as a supercharged one's, or
    // loses it twice as fast as the density law has it, and a propeller that gives half as much again
    // in the climb, are each a figure that is wrong
    ck_assert_float_gt(a->powerLapse, .25f);
    ck_assert_float_lt(a->powerLapse, 2.f);
    ck_assert_float_lt(a->propellerClimb, .5f);
    ck_assert_float_ge(a->dragInduced, PM_DRAG_INDUCED_MIN - .001f);
  }
} END_TEST

/**
 * @brief Slowed, power off, while it holds its altitude, each aircraft sinks at its stalling speed.
 */
START_TEST(check_Aces_StallSpeed) {

  Test_ForEachAeroplane(i) {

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
    Test_Report("%s: stalls at %.1f m/s, rated %.1f m/s\n", t.aircraft->name, speed, stallSpeed);

    ck_assert_float_eq_tol(speed, stallSpeed, .1f * stallSpeed);
  }
} END_TEST

/**
 * @brief Each aircraft built for 4 g or more loops with the stick held back, short of the stall,
 * from its maximum speed in level flight, or, if it is weak, from two and a half times its
 * stalling speed, to which its pilot dives first. A heavy bomber does not loop.
 */
START_TEST(check_Aces_Loop) {

  Test_ForEachAeroplane(i) {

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

    Test_Report("%s: loops %.0f degrees in %.1f s, at %.1f m/s at the slowest\n", t.aircraft->name, travel, j * TEST_MSEC / 1000.f, slowest);

    ck_assert(travel >= 360.f);
    ck_assert(!(t.pm.s.flags & PMF_STALLED));
  }
} END_TEST

/**
 * @brief Pulled fully back at cruise, or below the speed at which it would pull its g limit first,
 * each aircraft turns harder, for a moment, than its wing can hold, and then stalls.
 */
START_TEST(check_Aces_SnapPull) {

  Test_ForEachAeroplane(i) {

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

    Test_Report("%s: snaps to %.1f g, past the %.1f g its wing holds, and stalls in %.2f s\n", t.aircraft->name, peak, sustained, j * TEST_MSEC / 1000.f);

    ck_assert(peak > 1.05f * sustained);
    ck_assert(t.pm.s.flags & PMF_STALLED);
  }
} END_TEST

/**
 * @brief Held fully back with the rudder over, each aircraft stalls and spins, falling as it turns.
 * The rudder held against the spin stops it, and the stick eased forward then unstalls the wing.
 */
START_TEST(check_Aces_Spin) {

  Test_ForEachAeroplane(i) {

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

    Test_Report("%s: spins %.0f degrees in 3 s, sinking %.0f m/s; stops in %.1f s, and unstalls in %.1f s\n",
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

  Test_ForEachAeroplane(i) {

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

    Test_Report("%s: pulsed past its stalling angle, stalls in %.1f s\n", t.aircraft->name, j * TEST_MSEC / 1000.f);
    ck_assert(t.pm.s.flags & PMF_STALLED);
  }
} END_TEST

/**
 * @brief Held straight up, each aircraft can not hang on its propeller: it slows until its controls
 * no longer hold it, and stalls; and, if it is built for 4 g or more, its nose falls through the
 * horizon. A heavy bomber slides back on its tail.
 */
START_TEST(check_Aces_StallsInAClimb) {

  Test_ForEachAeroplane(i) {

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

    Test_Report("%s: slows to %.1f m/s held straight up, the nose falling to %.0f degrees\n", t.aircraft->name, slowest, Degrees(asinf(lowest)));

    // a stall speed's half is a rule of thumb: a Snipe, with 172 kW on 916 kg, slows only to 11.5 m/s of its 22
    ck_assert_float_lt(slowest, .55f * t.aircraft->stallSpeed);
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

  Test_ForEachAeroplane(i) {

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
    Test_Report("%s: rolls 360 degrees in %.2f s, rated %.2f s\n", t.aircraft->name, seconds, 360.f / t.aircraft->rollRate);

    ck_assert_float_eq_tol(seconds, 360.f / t.aircraft->rollRate, .25f * 360.f / t.aircraft->rollRate);
  }
} END_TEST

/**
 * @brief With the rudder fully over and the wings held level, each aircraft skids its nose well
 * off its path and turns flat, slowly: its slab sided fuselage and fin, pushed sideways, turn its path
 * at a few degrees a second.
 */
START_TEST(check_Aces_Rudder) {

  Test_ForEachAeroplane(i) {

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
    Test_Report("%s: full rudder for 5 s slips %.1f degrees and turns %.0f degrees\n", t.aircraft->name, slip, -heading);

    ck_assert(slip > 10.f);
    ck_assert(-heading > 10.f);
  }
} END_TEST

/**
 * @brief Hands off, each aircraft keeps its wings level.
 */
START_TEST(check_Aces_HandsOff) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Launch(&t, i, .85f * Pm_Aircraft(i)->maxSpeed, 0.f, 500.f);
    t.controls.throttle = .8f;

    float roll = 0.f;
    for (int32_t j = 0; j < 30 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
      roll = Maxf(roll, fabsf(t.pm.s.viewAngles.z));
    }

    Test_Report("%s: hands off for 30 s, rolls %.2f degrees at most\n", t.aircraft->name, roll);

    ck_assert_float_lt(roll, 5.f);
  }
} END_TEST

/**
 * @brief With its elevator shot away, the stick does not pitch the aircraft.
 */
START_TEST(check_Aces_ElevatorShotAway) {

  Test_ForEachAeroplane(i) {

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

  Test_Report("spad-s7: the rudder 0.55 against the spin stops it in %.1f s\n", j * TEST_MSEC / 1000.f);

  ck_assert(!(t.pm.s.flags & PMF_SPINNING));
} END_TEST

/**
 * @brief The stick forward alone does not recover a developed spin: the spin holds the nose up.
 * With the rudder full against it as well, each aircraft unwinds and flies again, and pulls out of
 * the dive without spinning again, though its pilot holds the rudder against the spin for a second
 * after it stops, as pilots do.
 */
START_TEST(check_Aces_SpinRecovery) {

  Test_ForEachAeroplane(i) {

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

    Test_Report("%s: flies again %.1f s after the rudder goes against the spin, and pulls out to %.0f degrees\n",
           t.aircraft->name, recovered, pitch);

    ck_assert_float_lt(recovered, 2.f);
    ck_assert_float_gt(pitch, 0.f);
  }
} END_TEST

/**
 * @return The seconds that the aircraft, spun and then flown out of it as a bot flies it, its throttle
 * closed, its rudder full against the spin and its stick forward, by a pilot of the health, takes to
 * fly again, or a negative if it does not within ten seconds.
 */
static float Test_WoundedSpinRecovery(int32_t index, int16_t health) {

  Test_Flight t;
  Test_Launch(&t, index, .85f * Pm_Aircraft(index)->maxSpeed, 0.f, 3000.f);
  t.controls.elevator = 1.f;
  t.controls.rudder = .5f;

  for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC && !(t.pm.s.flags & PMF_SPINNING); j++) {
    Test_Step(&t);
  }

  for (int32_t j = 0; j < 3 * 1000 / TEST_MSEC; j++) {
    Test_Step(&t);
  }

  ck_assert(t.pm.s.flags & PMF_SPINNING);

  // wounded in the spin
  t.stats[STAT_HEALTH] = health;

  t.controls.throttle = 0.f;
  t.controls.rudder = (t.pm.s.flags & PMF_SPIN_RIGHT) ? -1.f : 1.f;
  t.controls.elevator = -1.f;

  for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC; j++) {
    if (!(t.pm.s.flags & (PMF_SPINNING | PMF_STALLED))) {
      return j * TEST_MSEC / 1000.f;
    }
    Test_Step(&t);
  }

  return -1.f;
}

/**
 * @brief A wounded pilot recovers from a spin as a whole one does, if more slowly as their wounds are
 * graver, until they are so badly wounded that they can not push the rudder far enough against it.
 */
START_TEST(check_Aces_WoundedSpinRecovery) {

  Test_ForEachAeroplane(i) {

    const float whole = Test_WoundedSpinRecovery(i, (int16_t) PM_PILOT_HEALTH);
    const float half = Test_WoundedSpinRecovery(i, (int16_t) (.5f * PM_PILOT_HEALTH));
    const float grave = Test_WoundedSpinRecovery(i, (int16_t) (.3f * PM_PILOT_HEALTH));
    const float dying = Test_WoundedSpinRecovery(i, (int16_t) (.1f * PM_PILOT_HEALTH));

    Test_Report("%s: flies out of a spin in %.1f s whole, %.1f s at half health and %.1f s at three tenths; at a tenth, %s\n",
                Pm_Aircraft(i)->name, whole, half, grave, dying < 0.f ? "never" : va("in %.1f s", dying));

    ck_assert(half > 0.f && half < 1.25f * whole);
    ck_assert(grave > 0.f && grave < 2.f * whole);
    ck_assert(dying < 0.f);
  }
} END_TEST

/**
 * @brief Flies a pull-up, then a roll, then lets go, in commands of the given length.
 */
static Test_Flight Test_FlyManoeuvre(int32_t index, uint8_t msec) {

  Test_Flight t;
  Test_Launch(&t, index, .9f * Pm_Aircraft(index)->maxSpeed, 0.f, 1000.f);

  // 528 ms is the least common multiple of 4, 8, 16 and 33 ms, so every rate changes the controls
  // at the same instant, and ends at the same time
  for (int32_t elapsed = 0; elapsed < 6336; elapsed += msec) {
    t.controls.elevator = elapsed < 1584 ? .5f : 0.f;
    t.controls.aileron = elapsed >= 1584 && elapsed < 3168 ? .6f : 0.f;
    Test_StepFor(&t, msec);
  }

  return t;
}

/**
 * @brief The aircraft flown does not depend on the rate that its pilot commands it at: the same
 * manoeuvre, in commands of 4, 8, 16 and 33 ms, ends in nearly the same state.
 */
START_TEST(check_Aces_FrameRateIndependent) {

  const uint8_t rates[] = { 4, 16, 33 };

  Test_ForEachAeroplane(i) {

    const Test_Flight reference = Test_FlyManoeuvre(i, 8);

    for (size_t j = 0; j < lengthof(rates); j++) {
      const Test_Flight t = Test_FlyManoeuvre(i, rates[j]);

      const float distance = Vec3_Distance(t.pm.s.origin, reference.pm.s.origin);
      const float speed = Vec3_Distance(t.pm.s.velocity, reference.pm.s.velocity);

      Vec3 f0, r0, f1, r1;
      Vec3_Vectors(reference.pm.s.viewAngles, &f0, &r0, NULL);
      Vec3_Vectors(t.pm.s.viewAngles, &f1, &r1, NULL);
      const float angle = Degrees(acosf(Clampf(Vec3_Dot(f0, f1), -1.f, 1.f))) + Degrees(acosf(Clampf(Vec3_Dot(r0, r1), -1.f, 1.f)));

      Test_Report("%s: %d ms commands end %.2f m, %.2f m/s and %.2f degrees from 8 ms\n", t.aircraft->name, rates[j], distance, speed, angle);

      ck_assert_float_lt(distance, .6f);
      ck_assert_float_lt(speed, .15f);
      ck_assert_float_lt(angle, 1.f);
    }
  }
} END_TEST

/**
 * @brief The same flight flown twice ends in exactly the same state, so that the server and the
 * client's prediction, which fly the same commands, agree to the bit.
 */
START_TEST(check_Aces_Deterministic) {

  Test_ForEachAeroplane(i) {

    const Test_Flight a = Test_FlyManoeuvre(i, 33);
    const Test_Flight b = Test_FlyManoeuvre(i, 33);

    ck_assert_int_eq(0, memcmp(&a.pm.s.origin, &b.pm.s.origin, sizeof(Vec3)));
    ck_assert_int_eq(0, memcmp(&a.pm.s.velocity, &b.pm.s.velocity, sizeof(Vec3)));
    ck_assert_int_eq(0, memcmp(&a.pm.s.viewAngles, &b.pm.s.viewAngles, sizeof(Vec3)));
    ck_assert_int_eq(0, memcmp(&a.pm.s.angularVelocity, &b.pm.s.angularVelocity, sizeof(Vec3)));
  }
} END_TEST

/**
 * @brief The wing lifts across the flight path, toward the up axis. With the path along the up axis,
 * as in a flat spin, it has no direction to lift in, and none that float noise gives it counts: the
 * direction is the up axis, and the lift fades out as the path comes to lie along it.
 */
START_TEST(check_Aces_LiftDirection) {

  const Vec3 up = Vec3_Up();
  float fade;

  // across the path: perpendicular to it, unit, toward the up axis, all of the lift
  const Vec3 level = MakeVec3(1.f, 0.f, 0.f);
  Vec3 lift = Pm_LiftDirection(up, level, &fade);
  ck_assert_float_eq_tol(Vec3_Length(lift), 1.f, 1e-5f);
  ck_assert_float_eq_tol(Vec3_Dot(lift, level), 0.f, 1e-5f);
  ck_assert_float_eq_tol(lift.z, 1.f, 1e-5f);
  ck_assert_float_eq_tol(fade, 1.f, 1e-5f);

  // along the up axis exactly, and with the noise of a float's last places: up, and no lift
  const Vec3 along[] = {
    Vec3_Up(),
    MakeVec3(1e-8f, -1e-8f, 1.f),
    MakeVec3(0.f, 3e-8f, -1.f),
  };

  for (size_t i = 0; i < lengthof(along); i++) {
    lift = Pm_LiftDirection(up, Vec3_Normalize(along[i]), &fade);
    ck_assert_float_eq_tol(lift.z, 1.f, 1e-5f);
    ck_assert_float_eq_tol(Vec3_Length(lift), 1.f, 1e-5f);
    ck_assert_float_lt(fade, 1e-3f);
  }

  // coming to lie along it, the lift fades smoothly and monotonically
  float previous = 0.f;
  for (float angle = 0.f; angle <= 10.f; angle += .5f) {
    const Vec3 dir = MakeVec3(sinf(Radians(angle)), 0.f, cosf(Radians(angle)));
    Pm_LiftDirection(up, dir, &fade);
    ck_assert_float_ge(fade, previous);
    previous = fade;
  }
  ck_assert_float_eq_tol(previous, 1.f, 1e-5f);
} END_TEST


/**
 * @brief Flies the aircraft at a speed and a share of its engine's power at full throttle, held to the speed, and
 * @return its climb rate there, in m/s, over the last of the seconds.
 */
static float Test_LevelClimb(int32_t index, float speed, float power, float altitude) {

  Test_Flight t;
  Test_Launch(&t, index, speed, 0.f, altitude);

  float start = 0.f;
  for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {
    if (j == 15 * 1000 / TEST_MSEC) {
      start = t.pm.s.origin.z;
    }
    t.stats[STAT_ENGINE_POWER] = (int16_t) (power * 1000.f);
    Test_HoldSpeed(&t, speed);
    Test_Step(&t);
  }

  return (t.pm.s.origin.z - start) / 5.f;
}

/**
 * @brief Flies the aircraft banked, at full throttle and a share of its power, holding its height: whether it does
 * so for 40 s, and at what speed it settles, in `speed`.
 */
static bool Test_HoldsBank(int32_t index, float start, float power, float bank, float altitude, float *speed) {

  Test_Flight t;
  Test_Launch(&t, index, start, 0.f, altitude);
  t.pm.s.viewAngles.z = bank;

  for (int32_t j = 0; j < 40 * 1000 / TEST_MSEC; j++) {
    t.stats[STAT_ENGINE_POWER] = (int16_t) (power * 1000.f);

    Test_HoldAltitude(&t, altitude);
    t.controls.aileron = Clampf(.03f * (bank - t.pm.s.viewAngles.z), -1.f, 1.f);
    Test_Step(&t);

    if (t.pm.s.origin.z < altitude - 15.f) {
      *speed = Test_Speed(&t);
      return false;
    }
  }

  *speed = Test_Speed(&t);
  return fabsf(t.pm.s.origin.z - altitude) < 4.f && fabsf(t.pm.s.velocity.z) < .5f;
}

/**
 * @brief What each of the slow aircraft can hold near the ground, as loaded to take off: at full power, at 80% and
 * at half, its best speed and the climb there, and the steepest bank it holds its height in. That is a tool, slow, so
 * it prints its table only if `ACES_LEVEL_TABLE` is set, to the aircraft that it names, or `all`. The one thing that it
 * asserts always, in a second, is that each aeroplane, whole and loaded, climbs near the ground at its climbing speed.
 */
START_TEST(check_Aces_LevelNearTheGround) {

  const char *names = getenv("ACES_LEVEL_TABLE");

  Test_ForEachAeroplane(i) {

    ck_assert_float_gt(Test_LevelClimb(i, Pm_Aircraft(i)->climbSpeed, 1.f, 60.f), 0.f);

    if (!names) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);
    if (!strstr(names, a->name) && strcmp(names, "all")) {
      continue;
    }

    for (int32_t k = 0; k < 3; k++) {
      const float power = (const float[]) { 1.f, .8f, .5f }[k];

      float best = 0.f, rate = -FLT_MAX;
      for (float speed = ceilf(a->stallSpeed); speed <= a->maxSpeed; speed += 2.f) {
        const float climb = Test_LevelClimb(i, speed, power, 60.f);
        if (climb > rate) {
          rate = climb;
          best = speed;
        }
      }

      float bank = 0.f, settled = 0.f, speed;
      for (float degrees = 2.f; degrees <= 80.f; degrees += 2.f) {
        if (!Test_HoldsBank(i, best, power, degrees, 60.f, &speed)) {
          break;
        }
        bank = degrees;
        settled = speed;
      }

      Test_Report("%s: at %.0f%% power, flies level best at %.0f m/s (stall %.1f), climbing %.2f m/s there, and holds its height "
                  "to %.0f degrees of bank, settling at %.1f m/s\n", a->name, power * 100.f, best, a->stallSpeed, rate, bank, settled);
    }
  }
} END_TEST


/**
 * @see tests_aces.h
 */
void Test_AddFlightTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_MaxSpeed);
  tcase_add_test(tcase, check_Aces_ClimbRate);
  tcase_add_test(tcase, check_Aces_Ceiling);
  tcase_add_test(tcase, check_Aces_StallSpeed);
  tcase_add_test(tcase, check_Aces_Loop);
  tcase_add_test(tcase, check_Aces_SnapPull);
  tcase_add_test(tcase, check_Aces_Spin);
  tcase_add_test(tcase, check_Aces_SpinShortCommands);
  tcase_add_test(tcase, check_Aces_SpinRecovery);
  tcase_add_test(tcase, check_Aces_WoundedSpinRecovery);
  tcase_add_test(tcase, check_Aces_PulsedPullStalls);
  tcase_add_test(tcase, check_Aces_StallsInAClimb);
  tcase_add_test(tcase, check_Aces_RollRate);
  tcase_add_test(tcase, check_Aces_Rudder);
  tcase_add_test(tcase, check_Aces_HandsOff);
  tcase_add_test(tcase, check_Aces_ElevatorShotAway);
  tcase_add_test(tcase, check_Aces_FrameRateIndependent);
  tcase_add_test(tcase, check_Aces_Deterministic);
  tcase_add_test(tcase, check_Aces_LiftDirection);
  tcase_add_test(tcase, check_Aces_LevelNearTheGround);
}
