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
 * @brief AI and formation tests of the aces aircraft: the stick flown for the pilot, by the
 * auto-level and by the bots, alone, in formation, and in the wind.
 */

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
      t.buttons = BUTTON_MAGNETOS | BUTTON_AUTO_LEVEL;

      for (int32_t k = 0; k < 20 * 1000 / TEST_MSEC; k++) {
        Test_Step(&t);
      }

      Vec3 right, up;
      Vec3_Vectors(t.pm.s.viewAngles, NULL, &right, &up);
      const float roll = Degrees(atan2f(-right.z, up.z));

      Test_Report("%s from %g %g: roll %.1f, climbing %.2f m/s at %.0f m/s, %.0f m\n", t.aircraft->name,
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

      Test_Report("%s, %s: %.1f degrees off after %d s, %.0f m, %.0f m/s%s\n", t.aircraft->name, cases[j].name, off,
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

        Test_Report("%s beside %s, %s: %.0f m off its slot straight, %.0f m turning, %.0f m at the nearest, "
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

        Test_Report("%s, the wind %s, from %s its slot: %.0f m off its slot straight, %.0f m turning, %.0f m at the nearest, "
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
 * @brief A bot flies from the origin to a waypoint, steering as the game does: toward the waypoint over the
 * ground, crabbing into the wind if `crab`, and flying by the airspeed. Returns the time that it takes to
 * come within 60 m of it, or -1, and the most that it strays from the straight line to it.
 */
static float Test_BotCourse(int32_t index, const PMoveWind *wind, bool crab, float *stray) {

  Pm_SetWind(wind);

  const Vec3 waypoint = MakeVec3(3000.f, 0.f, 100.f);

  Test_Flight t;
  Test_Launch(&t, index, .8f * Pm_Aircraft(index)->maxSpeed, 0.f, 100.f);
  t.pm.Trace = Test_TraceFloor;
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

  Test_Report("a bot flying 3 km to a waypoint: calm, %.1f s, within %.0f m of the line; in a crosswind of 9 m/s, crabbing, %.1f s, "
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

    Test_Report("%s: a bot facing east lifts off facing %.1f degrees in calm air; in an 8 m/s wind from the north-east, %.1f degrees; from the south-west, %.1f\n",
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
 * @return The seconds the aircraft takes to climb from one altitude to another at its climbing speed
 * and full throttle, as Pm_ClimbRate gives its climb at each height, or FLT_MAX if it can not.
 */
static float Test_ClimbTime(const PMoveAircraft *a, float from, float to) {

  float seconds = 0.f;
  for (float altitude = from; altitude < to; altitude += 10.f) {
    const float rate = Pm_ClimbRate(a, altitude, Pm_ClimbSpeed(a, altitude), 1.f, 1.f);
    if (rate <= 0.f) {
      return FLT_MAX;
    }
    seconds += Minf(10.f, to - altitude) / rate;
  }

  return seconds;
}

/**
 * @brief A bot on patrol climbs toward its cruising altitude, as the game flies it: a decision every 100
 * ms, a turn of 90 degrees to a new waypoint every two minutes, which it turns onto no more than 10
 * degrees at a time, and a flight path that Pm_ClimbAngle gives it, at full throttle as it climbs and
 * at 0.85 when it cruises. It cruises at 2.5 km, or where its climb at full throttle falls to 1.5 m/s,
 * if that is lower: a heavy aircraft cruises lower. Each aircraft climbs there from 300 m at its own
 * pace, not much slower than its best climb, which Pm_ClimbRate gives, and never nearer its stall than
 * a fifth over it, which a climb flown at an angle rather than by the airspeed comes to, nor stalling,
 * spinning or crashing; and three minutes after, holds its altitude within 50 m.
 */
START_TEST(check_Aces_BotPatrolClimb) {

  const int32_t decide = 100 / TEST_MSEC;
  const int32_t turn = 120 * 1000 / TEST_MSEC;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, .8f * a->maxSpeed, 0.f, 300.f);

    const float cruise = Minf(2500.f, Pm_Ceiling(a, 1.f, 1.5f));
    const float expected = Test_ClimbTime(a, 300.f, cruise - 100.f);
    ck_assert_float_lt(expected, FLT_MAX);

    PMoveClimb climb = { 0 };
    Vec3 direction = MakeVec3(1.f, 0.f, 0.f);

    float reached = -1.f, strayed = 0.f, slowest = FLT_MAX;
    bool unstable = false;

    const int32_t steps = (int32_t) ((expected * 1.5f + 600.f) * 1000.f / TEST_MSEC);
    for (int32_t k = 0; k < steps; k++) {

      if (k % decide == 0) {
        const float altitude = t.pm.s.origin.z;
        t.controls.throttle = altitude < cruise - 100.f ? 1.f : .85f;
        t.controls.mixture = Pm_IdealMixture(a, altitude);

        const float speed = Pm_ClimbSpeed(a, altitude);
        const float rate = Pm_ClimbRate(a, altitude, speed, t.controls.throttle, 1.f);
        const float angle = Pm_ClimbAngle(&t.pm.s, Vec3_Zero(), cruise, speed, rate, .1f, &climb);

        const float yaw = Radians(90.f * (float) (k / turn));
        const Vec3 waypoint = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
        const Vec3 track = Vec3_Normalize(MakeVec3(t.pm.s.velocity.x, t.pm.s.velocity.y, 0.f));
        const Vec3 course = Pm_LimitTurn(track, waypoint, 10.f);

        direction = Vec3_Fmaf(Vec3_Scale(course, cosf(angle)), sinf(angle), Vec3_Up());
      }

      Pm_FlyToward(a, &t.pm.s, direction, &t.controls);
      Test_Step(&t);

      const float altitude = t.pm.s.origin.z;
      slowest = Minf(slowest, Test_Speed(&t) * sqrtf(Pm_AirDensity(altitude)) / a->stallSpeed);
      unstable |= (t.pm.s.flags & (PMF_SPINNING | PMF_STALLED | PMF_CRASHED)) != 0;

      if (reached < 0.f && altitude > cruise - 100.f) {
        reached = k * TEST_MSEC / 1000.f;
      }
      if (reached >= 0.f && k * TEST_MSEC / 1000.f > reached + 180.f) {
        strayed = Maxf(strayed, fabsf(altitude - cruise));
      }
    }

    Test_Report("%s: cruises at %.0f m, which it climbs within 100 m of in %.1f min, %.1f min at its best, "
                "at %.2f of its stall at the slowest, and holds within %.0f m%s\n", a->name, cruise, reached / 60.f,
                expected / 60.f, slowest, strayed, unstable ? ", UNSTABLE" : "");

    ck_assert(!unstable);
    ck_assert_float_ge(reached, 0.f);
    ck_assert_float_lt(reached, 1.5f * expected + 60.f);
    ck_assert_float_gt(slowest, 1.2f);
    ck_assert_float_lt(strayed, 50.f);
  }
} END_TEST

/**
 * @brief A flight climbs as its leader climbs it in the game: at the climbing speed of its aircraft that
 * climbs the fastest, and at the rate at which its aircraft that climbs the slowest climbs there at 0.85
 * of its throttle, the leader's own throttle set for that climb, and holding the speed, and turning
 * gently, while its wingman holds its slot by Pm_FormationCourse, a decision every 100 ms. From 500 m
 * to 1500 m, each aircraft beside itself, and beside the best climber of all as its leader, its
 * wingman holds its slot within six wingspans, never nearer the leader than two, and neither stalls,
 * spins or crashes.
 */
START_TEST(check_Aces_FormationClimb) {

  int32_t best = 0;
  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (Pm_Aircraft(i)->climbRate > Pm_Aircraft(best)->climbRate) {
      best = i;
    }
  }

  const int32_t decide = 100 / TEST_MSEC;
  int32_t flown = 0;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const int32_t leaders[] = { i, best };

    for (size_t l = 0; l < lengthof(leaders); l++) {
      const PMoveAircraft *lead = Pm_Aircraft(leaders[l]), *follow = Pm_Aircraft(i);

      const float cruise = Pm_FormationSpeed(Minf(lead->maxSpeed, follow->maxSpeed), Maxf(lead->stallSpeed, follow->stallSpeed));
      if ((l > 0 && leaders[l] == i) || cruise == 0.f || Pm_Ceiling(follow, .85f, .5f) < 1500.f || Pm_Ceiling(lead, .85f, .5f) < 1500.f) {
        continue;
      }
      flown++;

      Test_Flight leader, wing;
      Test_Launch(&leader, leaders[l], cruise, 0.f, 500.f);
      Test_Launch(&wing, i, cruise, 0.f, 500.f);

      const float span = Maxf(Pm_Wingspan(lead), Pm_Wingspan(follow));
      const float back = 2.5f * span, side = 4.f * span;

      wing.pm.s.origin = Test_FormationSlot(&leader, back, side);

      PMoveClimb climb = { 0 };
      PMoveFormation f = { 0 };
      Vec3 leaderCourse = MakeVec3(1.f, 0.f, 0.f), wingCourse = MakeVec3(1.f, 0.f, 0.f);

      float worst = 0.f, closest = FLT_MAX, seconds = 0.f;
      bool unstable = false;

      for (int32_t k = 0; leader.pm.s.origin.z < 1450.f && seconds < 1200.f; k++, seconds += TEST_MSEC / 1000.f) {

        if (k % decide == 0) {
          const float altitude = leader.pm.s.origin.z;
          const float speed = Maxf(Pm_ClimbSpeed(lead, altitude), Pm_ClimbSpeed(follow, altitude));
          const float rate = Minf(Pm_ClimbRate(lead, altitude, speed, .85f, 1.f), Pm_ClimbRate(follow, altitude, speed, .85f, 1.f));
          const float angle = Pm_ClimbAngle(&leader.pm.s, Vec3_Zero(), 1500.f, speed, rate, .1f, &climb);

          const float throttle = Pm_ClimbThrottle(lead, altitude, speed, rate, 1.f);
          leader.controls.throttle = Clampf(throttle + .06f * (speed - Test_Speed(&leader)), .2f, .85f);

          // straight for a minute, and then a gentle turn to the left
          const Vec3 waypoint = seconds < 60.f ? MakeVec3(1.f, 0.f, 0.f) : MakeVec3(0.f, 1.f, 0.f);
          const Vec3 track = Vec3_Normalize(MakeVec3(leader.pm.s.velocity.x, leader.pm.s.velocity.y, 0.f));
          const Vec3 course = Pm_LimitTurn(track, waypoint, 5.f);
          leaderCourse = Vec3_Fmaf(Vec3_Scale(course, cosf(angle)), sinf(angle), Vec3_Up());

          const float keep = 2.5f * span;
          const Vec3 avoid = Pm_Separation(wing.pm.s.origin, wing.pm.s.velocity, leader.pm.s.origin, leader.pm.s.velocity, keep);
          Pm_FormationCourse(follow, &wing.pm.s, Test_FormationSlot(&leader, back, side), leader.pm.s.velocity, Vec3_Zero(), avoid, .1f, &f, &wingCourse, &wing.controls.throttle);
        }

        Pm_FlyToward(lead, &leader.pm.s, leaderCourse, &leader.controls);
        Test_Step(&leader);
        Pm_FlyToward(follow, &wing.pm.s, wingCourse, &wing.controls);
        Test_Step(&wing);

        closest = Minf(closest, Vec3_Distance(leader.pm.s.origin, wing.pm.s.origin));
        unstable |= (leader.pm.s.flags & (PMF_SPINNING | PMF_STALLED | PMF_CRASHED)) != 0;
        unstable |= (wing.pm.s.flags & (PMF_SPINNING | PMF_STALLED | PMF_CRASHED)) != 0;

        if (seconds > 30.f) {
          worst = Maxf(worst, Vec3_Distance(Test_FormationSlot(&leader, back, side), wing.pm.s.origin));
        }
      }

      Test_Report("%s beside %s, climbing: %.0f m in %.1f min, %.0f m off its slot at the worst, %.0f m at the nearest, "
                  "span %.1f m%s\n", follow->name, lead->name, leader.pm.s.origin.z - 500.f, seconds / 60.f, worst, closest,
                  span, unstable ? ", UNSTABLE" : "");

      ck_assert(!unstable);
      ck_assert_float_ge(leader.pm.s.origin.z, 1450.f);
      ck_assert_float_gt(closest, 2.f * span);
      ck_assert_float_lt(worst, 6.f * span);
    }
  }

  ck_assert_int_gt(flown, Pm_NumAircraft());
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddAiTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_BotPatrolClimb);
  tcase_add_test(tcase, check_Aces_FormationClimb);
  tcase_add_test(tcase, check_Aces_BotCrab);
  tcase_add_test(tcase, check_Aces_BotTakeOffIntoWind);
  tcase_add_test(tcase, check_Aces_AutoLevel);
  tcase_add_test(tcase, check_Aces_FlyToward);
  tcase_add_test(tcase, check_Aces_Formation);
  tcase_add_test(tcase, check_Aces_FormationInWind);
}
