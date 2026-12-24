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
 * @brief Handling tests of the aces aircraft: how each answers its controls, from moment to
 * moment. The roll's step response, the ailerons' adverse yaw, the nose's Dutch roll, a spin and a
 * stall that come on and go gradually, and the propeller's torque and precession.
 */

/**
 * @brief Hands off at full power and low speed, as in a climb, each aircraft rolls against its
 * propeller's turn: to the left for one that turns clockwise.
 */
START_TEST(check_Aces_TorqueRoll) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, 1.3f * a->stallSpeed, 0.f, 500.f);

    float roll = 0.f;
    for (int32_t j = 0; j < 3 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
      roll = t.pm.s.viewAngles.z;
    }

    const float spin = Test_NetSpin(a);

    Test_Report("%s: hands off at full power at 1.3 times its stalling speed, rolls %.1f degrees to the %s in 3 s\n", a->name, fabsf(roll),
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
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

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

    Test_Report("%s: pitched up for 1.5 s, yaws %.2f degrees to the %s\n", a->name, fabsf(yaw), yaw > 0.f ? "left" : "right");

    if (a->engine == PM_ENGINE_ROTARY && fabsf(spin) > .5f) {
      ck_assert_float_gt(-spin * yaw, .1f);
    } else {
      ck_assert_float_lt(fabsf(yaw), .01f);
    }
  }
} END_TEST

/**
 * @brief The Camel, whose rotary turns clockwise, turns right quicker than left: pulled as hard to
 * either side at the same bank, it comes round further to the right. Its precession lifts its nose in
 * a left turn, and drops it in a right, as its pilots told, so that pulled alike it climbs the more
 * turning left, and slows, and comes round the slower: over a turn and more, not in its first moments.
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
    for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC; j++) {
      t.controls.aileron = Clampf(.05f * (bank - t.pm.s.viewAngles.z), -1.f, 1.f);
      t.controls.elevator = j * TEST_MSEC > 1000 ? .5f : 0.f;
      Test_Step(&t);

      const float yaw = t.pm.s.viewAngles.y;
      heading += fmodf(yaw - last + 540.f, 360.f) - 180.f;
      last = yaw;
    }

    turned[side] = fabsf(heading);
  }

  Test_Report("sopwith-camel: turns %.0f degrees to the right and %.0f degrees to the left in 10 s at 60 degrees of bank\n", turned[0], turned[1]);

  ck_assert_float_gt(turned[0], turned[1] + 5.f);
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
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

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
    Test_Report("%s: ailerons over, rolls at %.0f of %.0f degrees per second: 90%% in %.2f s, %.0f%% overshoot, within 5%% after %.1f s\n",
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
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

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

    Test_Report("%s: ailerons over for a second slip the nose %.1f degrees off its path at %.0f m/s, and %.1f at %.0f m/s\n",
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
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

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

      // a wobble at the top of a swing, which turns back the same side of zero, is the same extreme
      const float slip = Test_Slip(&t);
      const float rate = slip - previous;
      if (slope != 0.f && rate * slope < 0.f && fabsf(previous) > .1f) {
        if (n > 0 && extremes[n - 1] * previous > 0.f) {
          if (fabsf(previous) > fabsf(extremes[n - 1])) {
            extremes[n - 1] = previous;
            times[n - 1] = j * TEST_MSEC / 1000.f;
          }
        } else {
          extremes[n] = previous;
          times[n++] = j * TEST_MSEC / 1000.f;
        }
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

    Test_Report("%s: kicked with the rudder, its slip rocks %d times, with a period of %.1f s and a damping ratio of %.2f:",
           a->name, n, period, damping);
    for (int32_t j = 0; j < n && j < 5; j++) {
      Test_Report(" %.1f", extremes[j]);
    }
    Test_Report("\n");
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
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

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

    Test_Report("%s: spins up from 10%% to 90%% of %.0f degrees per second in %.2f s, and out in %.2f s, in no step more than %.1f%%\n",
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
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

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

    Test_Report("%s: through the stall and out of it, the load peaks at %.1f g, falls to %.1f g, and changes by %.2f g in a step at most\n",
           a->name, peak, low, biggest);
    fflush(stdout);

    ck_assert(stalled);
    ck_assert(recovered);
    ck_assert_float_lt(biggest, .35f);
  }
} END_TEST

/**
 * @brief How an aircraft flew a knife edge: its mean climb, in metres per second, from the second second
 * to the tenth, the most that it slipped and how far its bank strayed from 90 on average, in degrees,
 * and its speed as the window opened and closed.
 */
typedef struct {
  float climb, slip, stray, from, to;
} Test_KnifeEdgeFlight;

/**
 * @brief A knife edge: the aircraft rolled onto its right wing at the speed, at full power, its bank held
 * at 90 degrees by the ailerons, its wing held at no lift by the elevator, so that it flies straight, and
 * the rudder held over as given.
 */
static Test_KnifeEdgeFlight Test_KnifeEdge(int32_t index, float speed, float rudder) {

  Test_Flight t;
  Test_Launch(&t, index, speed, 0.f, 3000.f);
  t.pm.s.viewAngles.z = 90.f;
  t.controls.throttle = 1.f;
  t.controls.rudder = rudder;

  const float dt = TEST_MSEC / 1000.f;
  const int32_t open = 2 * 1000 / TEST_MSEC, steps = 10 * 1000 / TEST_MSEC;

  Test_KnifeEdgeFlight flight = { 0 };
  float elevator = 0.f, previous = 90.f;

  for (int32_t j = 0; j < steps; j++) {
    Vec3 forward, right, up;
    Vec3_Vectors(t.pm.s.viewAngles, &forward, &right, &up);

    // the bank, the right wing's roll below the horizon, 90 on its edge, and the wing's angle of attack
    const float bank = Degrees(atan2f(-right.z, up.z));
    const float alpha = atan2f(-Vec3_Dot(t.pm.s.velocity, up), Vec3_Dot(t.pm.s.velocity, forward));

    t.controls.aileron = Clampf(.05f * (90.f - bank) - .01f * (bank - previous) / dt, -1.f, 1.f);
    elevator = Clampf(elevator - 6.f * alpha * dt, -1.f, 1.f);
    t.controls.elevator = elevator;
    previous = bank;

    Test_Step(&t);

    if (j == open) {
      flight.from = Test_Speed(&t);
    }
    if (j >= open) {
      flight.climb += t.pm.s.velocity.z / (steps - open);
      flight.stray += fabsf(bank - 90.f) / (steps - open);
    }
    flight.slip = Maxf(flight.slip, fabsf(Test_Slip(&t)));
  }

  flight.to = Test_Speed(&t);
  return flight;
}

/**
 * @brief A knife edge can not be held: rolled onto its wing, with the rudder held over to keep its nose
 * up, an aircraft's slab sided fuselage and small fin make too little of a wing's lift to carry it, and
 * it sinks, at any speed it can fly at, however much rudder holds it, either way.
 */
START_TEST(check_Aces_KnifeEdge) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);

    // at cruise, at its top speed, and diving into it at its never exceed speed
    const float speeds[] = { .8f * a->maxSpeed, a->maxSpeed, a->vne };
    for (int32_t j = 0; j < (int32_t) lengthof(speeds); j++) {

      // the best climb of those flown with the bank held, as a pilot who holds it would fly it
      Test_KnifeEdgeFlight best = { .climb = -FLT_MAX };
      float rudder = 0.f;
      for (int32_t k = -10; k <= 10; k++) {
        const Test_KnifeEdgeFlight flight = Test_KnifeEdge(i, speeds[j], k / 10.f);
        if (flight.stray < 10.f && flight.climb > best.climb) {
          best = flight;
          rudder = k / 10.f;
        }
      }

      Test_Report("%s: in a knife edge from %.0f m/s, climbs at %.1f m/s with %+.1f rudder, slipping %.0f degrees, its bank %.0f off, and %.0f m/s to %.0f\n",
             a->name, speeds[j], best.climb, rudder, best.slip, best.stray, best.from, best.to);

      ck_assert_msg(best.climb > -FLT_MAX, "%s can not be held on its edge at %.0f m/s", a->name, speeds[j]);
      ck_assert_float_lt(best.climb, -5.f);
    }
  }
} END_TEST

/**
 * @brief How far round an outside loop an aircraft comes, and what it flies through on the way.
 */
typedef struct {
  float turned, slowest, least, rpm;
} Test_LoopFlight;

/**
 * @return The outside loop flown from inverted level flight at the speed, at full power, the stick
 * held fully forward and the wings square to the loop, for up to 30 s: the degrees that its path turns
 * through, its belly to the inside, the slowest it flies, the least load factor it pulls, and its
 * engine's speed at the end.
 */
static Test_LoopFlight Test_OutsideLoop(int32_t index, float speed) {

  Test_Flight t;
  Test_Launch(&t, index, speed, 0.f, 3000.f);
  t.pm.s.viewAngles.z = 180.f;
  t.controls.throttle = 1.f;
  t.controls.elevator = -1.f;

  Test_LoopFlight loop = { .slowest = FLT_MAX, .least = FLT_MAX };
  float turned = 0.f;
  for (int32_t j = 0; j < 30 * 1000 / TEST_MSEC && loop.turned < 360.f; j++) {
    Test_HoldSquare(&t);

    const Vec3 previous = t.pm.s.velocity;
    Test_Step(&t);

    // its path turns toward its belly as it is pushed, about its right wing, whichever way up it is
    Vec3 right;
    Vec3_Vectors(t.pm.s.viewAngles, NULL, &right, NULL);
    const Vec3 axis = Vec3_Cross(previous, t.pm.s.velocity);
    const float angle = atan2f(Vec3_Length(axis), Vec3_Dot(previous, t.pm.s.velocity));
    turned -= copysignf(Degrees(angle), Vec3_Dot(axis, right));

    loop.turned = Maxf(loop.turned, turned);
    loop.slowest = Minf(loop.slowest, Test_Speed(&t));
    loop.least = Minf(loop.least, Test_LoadFactor(&t, previous));
  }

  loop.rpm = t.rpm;
  return loop;
}

/**
 * @brief No aircraft comes round an outside loop, which holds negative g all the way round, and which
 * no one is known to have flown before Doolittle, in a Curtiss Hawk in 1927: pushed fully forward from
 * inverted level flight, at full power, its cambered wing lifts it too little, and its engine, starved,
 * runs too little longer, for it to climb up and over.
 */
START_TEST(check_Aces_OutsideLoop) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);

    const float speeds[] = { .8f * a->maxSpeed, a->maxSpeed };
    for (int32_t j = 0; j < (int32_t) lengthof(speeds); j++) {
      const Test_LoopFlight loop = Test_OutsideLoop(i, speeds[j]);

      Test_Report("%s: pushed round an outside loop from inverted at %.0f m/s, turns %.0f degrees, pulling %.1f g at least, slowing to %.0f m/s, its engine at %.0f rpm of %.0f\n",
                  a->name, speeds[j], loop.turned, loop.least, loop.slowest, loop.rpm, a->rpm);

      ck_assert_msg(loop.turned < 360.f, "%s comes round an outside loop from %.0f m/s", a->name, speeds[j]);
    }
  }
} END_TEST

/**
 * @brief Inverted at cruise, an aircraft can be held level for a few seconds, pushing, as long as its
 * engine runs and a little longer: its wing, upside down, lifts less, but enough.
 */
START_TEST(check_Aces_Inverted) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, .8f * a->maxSpeed, 0.f, 3000.f);
    t.pm.s.viewAngles.z = 180.f;
    t.controls.throttle = 1.f;
    t.trim = -.3f;

    float lost = 0.f, least = FLT_MAX;
    for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC; j++) {
      Test_HoldInverted(&t, 3000.f);

      const Vec3 previous = t.pm.s.velocity;
      Test_Step(&t);
      least = Minf(least, Test_LoadFactor(&t, previous));

      if ((j + 1) * TEST_MSEC == 3000) {
        lost = 3000.f - t.pm.s.origin.z;
      }
    }

    Test_Report("%s: held inverted from %.0f m/s, loses %.0f m in 3 s, and %.0f m in 10 s, its engine windmilling at %.0f rpm, pushing %.1f g at least\n",
                a->name, .8f * a->maxSpeed, lost, 3000.f - t.pm.s.origin.z, t.rpm, least);

    ck_assert_msg(lost < 25.f, "%s loses %.0f m held inverted for 3 s", a->name, lost);
  }
} END_TEST

/**
 * @brief Pushed over from level flight at cruise, an aircraft pulls negative g, if less than it
 * pulls positive: its cambered wing lifts less upside down.
 */
START_TEST(check_Aces_Pushover) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->airship) {
      continue;
    }

    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, .8f * a->maxSpeed, 0.f, 3000.f);
    t.controls.throttle = 1.f;

    float least = FLT_MAX;
    for (int32_t j = 0; j < 1000 / TEST_MSEC; j++) {
      t.controls.elevator = -1.f;
      Test_HoldSquare(&t);

      const Vec3 previous = t.pm.s.velocity;
      Test_Step(&t);
      least = Minf(least, Test_LoadFactor(&t, previous));
    }

    Test_Report("%s: pushed over from %.0f m/s, pulls %.1f g at least in 1 s\n", a->name, .8f * a->maxSpeed, least);

    ck_assert_msg(least < -.5f, "%s pulls %.1f g at least, pushed over", a->name, least);
  }
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddHandlingTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_KnifeEdge);
  tcase_add_test(tcase, check_Aces_OutsideLoop);
  tcase_add_test(tcase, check_Aces_Inverted);
  tcase_add_test(tcase, check_Aces_Pushover);

  tcase_add_test(tcase, check_Aces_RollStep);
  tcase_add_test(tcase, check_Aces_AdverseYaw);
  tcase_add_test(tcase, check_Aces_DutchRoll);
  tcase_add_test(tcase, check_Aces_SpinIsGradual);
  tcase_add_test(tcase, check_Aces_StallIsMush);
  tcase_add_test(tcase, check_Aces_TorqueRoll);
  tcase_add_test(tcase, check_Aces_Precession);
  tcase_add_test(tcase, check_Aces_CamelTurns);
}
