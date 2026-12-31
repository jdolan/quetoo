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
 * @brief Ground handling tests of the aces aircraft: starting on the field, the take-off roll, its
 * swing and the ground loop, landing and the rollout, rolling ground and slopes, and a wingtip that
 * strikes the ground or a wall, and water.
 */

/**
 * @brief Sets the aircraft down on a field, at the speed, the sink and the roll, and reports how it fared: 0, whole, or
 * the mishaps it had, as `PMoveMishap`s, and `TEST_WRECKED` if it crashed.
 */
#define TEST_WRECKED (1 << 8)

static int32_t Test_Landing(int32_t index, float sink, float roll) {

  Test_Flight t;
  Test_Launch(&t, index, 0.f, 0.f, 0.f);

  t.pm.Trace = Test_TraceFloor;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.origin.z = -t.aircraft->bounds.mins.z + .5f;
  t.pm.s.viewAngles = MakeVec3(-5.f, 0.f, roll);
  t.pm.s.velocity = MakeVec3(1.2f * t.aircraft->stallSpeed, 0.f, -sink);
  t.controls.throttle = 0.f;

  for (int32_t j = 0; j < 1000 / TEST_MSEC; j++) {
    Test_Step(&t);
  }

  return t.mishaps | ((t.pm.s.flags & PMF_CRASHED) ? TEST_WRECKED : 0);
}

/**
 * @brief A landing wings level, gently, survives whole; a hard one damages the aircraft, and one twice as hard as its
 * landing gear takes wrecks it; one banked drags a wingtip, and does not.
 */
START_TEST(check_Aces_Landing) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_int_eq(Test_Landing(i, .5f * a->crashSpeed, 0.f), 0);
    ck_assert_int_eq(Test_Landing(i, 1.5f * a->crashSpeed, 0.f), PM_MISHAP_GEAR);
    ck_assert(Test_Landing(i, 2.5f * a->crashSpeed, 0.f) & TEST_WRECKED);
    ck_assert(Test_Landing(i, .5f * a->crashSpeed, 45.f) & PM_MISHAP_WINGTIP);
    ck_assert(!(Test_Landing(i, .5f * a->crashSpeed, 45.f) & TEST_WRECKED));
  }
} END_TEST

/**
 * @brief A crashing landing is struck once, at the step that crashes it, at the velocity it had as that
 * step began, which the crash takes from it: the server's crash and the client's prediction both read it
 * so. The steps before report none, and the steps after, with the crash already set, report none.
 */
START_TEST(check_Aces_Struck) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Launch(&t, i, 0.f, 0.f, 0.f);

    const PMoveAircraft *a = t.aircraft;

    t.pm.Trace = Test_TraceFloor;
    t.pm.bounds = a->bounds;
    t.pm.s.params.bounds = a->bounds;
    t.pm.s.origin.z = -a->bounds.mins.z + .5f;
    t.pm.s.viewAngles = MakeVec3(-5.f, 0.f, 0.f);
    t.pm.s.velocity = MakeVec3(1.2f * a->stallSpeed, 0.f, -2.5f * a->crashSpeed);
    t.controls.throttle = 0.f;

    int32_t strikes = 0;
    for (int32_t j = 0; j < 1000 / TEST_MSEC; j++) {
      const Vec3 before = t.pm.s.velocity;
      const bool crashed = t.pm.s.flags & PMF_CRASHED;

      Test_Step(&t);

      Vec3 velocity = Vec3_Zero();
      if (Pm_Struck(&velocity)) {
        strikes++;
        ck_assert(!crashed);
        ck_assert(t.pm.s.flags & PMF_CRASHED);
        ck_assert(Vec3_Equal(velocity, before));
      } else {
        ck_assert(Vec3_Equal(velocity, Vec3_Zero()));
      }
    }

    ck_assert_int_eq(strikes, 1);
    ck_assert(t.pm.s.flags & PMF_CRASHED);

    // a landing that does not crash strikes nothing
    Test_Launch(&t, i, 0.f, 0.f, 0.f);
    t.pm.Trace = Test_TraceFloor;
    t.pm.bounds = a->bounds;
    t.pm.s.params.bounds = a->bounds;
    t.pm.s.origin.z = -a->bounds.mins.z + .5f;
    t.pm.s.viewAngles = MakeVec3(-5.f, 0.f, 0.f);
    t.pm.s.velocity = MakeVec3(1.2f * a->stallSpeed, 0.f, -.5f * a->crashSpeed);
    t.controls.throttle = 0.f;

    for (int32_t j = 0; j < 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
      ck_assert(!Pm_Struck(NULL));
    }
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));
  }
} END_TEST

/**
 * @brief Each aircraft arriving at a spawn point on the field, lifted by the step height as every
 * spawn is, starts at rest on its wheels and its tail skid, at its three-point attitude, and stays
 * there; arriving at a spawn point high above it, it starts in flight, at 85% of its top speed.
 */
START_TEST(check_Aces_GroundStart) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Launch(&t, i, 0.f, 0.f, PM_STEP_HEIGHT + 2.f);
    t.pm.Trace = Test_TraceFloor;
    t.pm.s.flags |= PMF_TIME_TELEPORT;
    t.controls.throttle = 0.f;

    for (int32_t j = 0; j < 2000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    Vec3 forward;
    Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
    const float pitch = Degrees(asinf(forward.z));

    Test_Report("%s: starts on the field at %.2f m/s, its nose %.1f degrees up, rated %.1f\n", t.aircraft->name, Test_Speed(&t), pitch, t.aircraft->groundPitch);

    ck_assert(t.pm.s.flags & PMF_ON_GROUND);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));
    ck_assert_float_lt(Test_Speed(&t), .5f);
    ck_assert_float_eq_tol(pitch, t.aircraft->groundPitch, 1.f);

    Test_Launch(&t, i, 0.f, 0.f, 1000.f);
    t.pm.Trace = Test_TraceFloor;
    t.pm.s.flags |= PMF_TIME_TELEPORT;
    Test_Step(&t);

    ck_assert(!(t.pm.s.flags & PMF_ON_GROUND));
    ck_assert_float_gt(Test_Speed(&t), .8f * t.aircraft->maxSpeed);
  }
} END_TEST

/**
 * @brief The distance, in metres, that a trace stops short of the turf, as one stops short of a brush:
 * aces's worlds set their trace epsilon to a centimetre.
 */
#define TEST_TURF_EPSILON .01f

/**
 * @brief Turf at z = 0, met as the collision model meets a brush: a box that touches it starts in it,
 * and a trace that reaches it stops TEST_TURF_EPSILON short of it, or where it starts if it starts
 * nearer than that.
 */
static CollisionTrace Test_TraceTurf(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };

  const float from = start.z + bounds.mins.z;
  const float to = end.z + bounds.mins.z;

  if (from <= 0.f) {
    trace.startSolid = true;
    trace.allSolid = to <= 0.f;
    if (trace.allSolid) {
      trace.fraction = 0.f;
      trace.end = start;
    }
  } else if (to < 0.f) {
    trace.fraction = Maxf(0.f, (from - TEST_TURF_EPSILON) / (from - to));
    trace.end = Vec3_Mix(start, end, trace.fraction);
    trace.plane.normal = Vec3_Up();
    trace.ent = TEST_GROUND_ENT;
  }

  return trace;
}

/**
 * @brief Each aircraft, standing on turf that a trace stops a centimetre short of, as on cappy, and
 * rolling across it at 5 m/s, its tail down, holds its height: its gear does not sink into that
 * centimetre by its weight a move at a time, until it starts a move in the turf and is lifted the
 * whole centimetre at once, which shook an aircraft at rest up and down several times a second.
 * Its commands are 8 ms long, and then of uneven lengths, at which the weight's last step is a little
 * shorter or longer.
 */
START_TEST(check_Aces_StandsSteady) {

  static const uint8_t msecs[] = { 16, 17, 7, 9, 13, 4, 11 };

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Launch(&t, i, 0.f, 0.f, PM_STEP_HEIGHT + 2.f);
    t.pm.Trace = Test_TraceTurf;
    t.pm.s.flags |= PMF_TIME_TELEPORT;
    t.controls.throttle = 0.f;

    Test_Step(&t);

    float low = FLT_MAX, high = -FLT_MAX;
    for (int32_t j = 0; j < 2 * 1000 / TEST_MSEC; j++) {
      Test_StepFor(&t, j < 1000 / TEST_MSEC ? TEST_MSEC : msecs[j % lengthof(msecs)]);
      low = Minf(low, t.pm.s.origin.z);
      high = Maxf(high, t.pm.s.origin.z);
    }

    const float standing = high - low;

    float lowest = FLT_MAX, highest = -FLT_MAX;
    for (int32_t j = 0; j < 6 * 1000 / TEST_MSEC; j++) {
      Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
      t.controls.elevator = 1.f;
      t.controls.throttle = Clampf(.3f + .3f * (5.f - Test_Speed(&t)), 0.f, 1.f);

      Test_StepFor(&t, j < 3 * 1000 / TEST_MSEC ? TEST_MSEC : msecs[j % lengthof(msecs)]);

      if (j >= 2 * 1000 / TEST_MSEC) {
        lowest = Minf(lowest, Test_GearHeight(t.aircraft, t.pm.s.origin, t.pm.s.viewAngles));
        highest = Maxf(highest, Test_GearHeight(t.aircraft, t.pm.s.origin, t.pm.s.viewAngles));
      }
    }

    const float rolling = highest - lowest;

    Test_Report("%s: standing, its height moves %.2f mm; rolling at %.1f m/s, its gear's height moves %.2f mm\n",
                t.aircraft->name, standing * 1000.f, Test_Speed(&t), rolling * 1000.f);

    ck_assert(t.pm.s.flags & PMF_ON_GROUND);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));
    ck_assert_float_gt(Test_Speed(&t), 3.f);
    ck_assert_msg(standing < .001f, "%s standing moves %.2f mm", t.aircraft->name, standing * 1000.f);
    ck_assert_msg(rolling < .002f, "%s rolling moves %.2f mm", t.aircraft->name, rolling * 1000.f);
  }
} END_TEST

/**
 * @brief Leaves the aircraft at rest on the turf, facing east, as a pilot leaves it on the field, with its
 * engine stopped, or ticking over if `running`, and stands it in the wind for `seconds`, in commands of
 * `msec`, the wind's time running with them, as the game's does. Returns how far, in degrees, its nose
 * turns, and in metres, it moves across the ground.
 */
static void Test_Rest(int32_t index, const PMoveWind *wind, bool running, int32_t seconds, uint8_t msec, float *turned, float *moved) {

  Test_Flight t;
  Test_Launch(&t, index, 0.f, 0.f, PM_STEP_HEIGHT + 2.f);
  t.pm.Trace = Test_TraceTurf;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.flags |= PMF_TIME_TELEPORT;
  t.controls.throttle = 0.f;

  if (!running) {
    t.stats[STAT_MAGNETOS] = 0;
    t.rpm = 0.f;
    t.stats[STAT_ENGINE_RPM] = 0;
  }

  Test_Step(&t);

  const Vec3 origin = t.pm.s.origin;
  const float yaw = t.pm.s.viewAngles.y;

  Pm_SetWind(wind);

  // a passing assertion is a call to the test's runner, so the steps are checked once, at the end
  bool grounded = true;
  for (uint32_t time = 0; time < (uint32_t) seconds * 1000; time += msec) {
    Pm_SetWindTime(time);
    Test_StepFor(&t, msec);

    grounded = grounded && (t.pm.s.flags & PMF_ON_GROUND);
  }

  Pm_SetWind(NULL);
  Pm_SetWindTime(0);

  ck_assert_msg(grounded, "%s leaves the ground", t.aircraft->name);
  ck_assert_msg(!(t.pm.s.flags & PMF_CRASHED), "%s is wrecked", t.aircraft->name);

  *turned = ClampEuler(t.pm.s.viewAngles.y - yaw + 180.f) - 180.f;
  *moved = Vec2_Length(MakeVec2(t.pm.s.origin.x - origin.x, t.pm.s.origin.y - origin.y));
}

/**
 * @brief Each aircraft left at rest on the field stays where it stands for five minutes, its nose turned
 * by less than a tenth of a degree and its wheels moved less than a centimetre: in calm air; in a breeze
 * of 4 m/s at 10 m, 2.5 m/s at its height, 9 km/h on its instruments, from each of eight directions,
 * which its fin would swing it into and its side would push it along; and in cappy's windiest weather,
 * 6 m/s gusting 3, with eddies of 1.5, from ahead, behind and either side, its engine stopped, and
 * ticking over. Its skid, settled into the turf, and its wheels hold it, where they only damped it, so
 * that the breeze crept it round toward the wind by 20 to 82 degrees in five minutes, and 0.6 to 1.1 m
 * across the field. Half of the breeze comes in commands of 8 ms, and half in commands of 64, a client's
 * frames at 125 Hz at a time scale of 8; and the gusts in commands of 133, its frames at 60 Hz at a time
 * scale of 8, which the move flies in seventeen steps.
 */
START_TEST(check_Aces_StandsStill) {

  const PMoveWind gusts = { .speed = 6.f, .gust = 3.f, .turbulence = 1.5f };

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    float turned, moved, most = 0.f, furthest = 0.f;

    Test_Rest(i, NULL, false, 300, TEST_MSEC, &turned, &moved);
    ck_assert_msg(fabsf(turned) < .1f && moved < .01f, "%s turns %.2f degrees and moves %.1f cm in calm air",
                  a->name, turned, moved * 100.f);

    for (int32_t k = 0; k < 8; k++) {
      const PMoveWind breeze = { .speed = 4.f, .angle = 45.f * k };

      Test_Rest(i, &breeze, false, 300, (k & 1) ? 64 : TEST_MSEC, &turned, &moved);
      ck_assert_msg(fabsf(turned) < .1f && moved < .01f, "%s turns %.2f degrees and moves %.1f cm in a breeze toward %.0f degrees",
                    a->name, turned, moved * 100.f, breeze.angle);

      most = Maxf(most, fabsf(turned));
      furthest = Maxf(furthest, moved);
    }

    for (int32_t k = 0; k < 5; k++) {
      PMoveWind wind = gusts;
      wind.angle = 90.f * (k % 4);

      Test_Rest(i, &wind, k == 4, 300, 133, &turned, &moved);
      ck_assert_msg(fabsf(turned) < .1f && moved < .01f, "%s turns %.2f degrees and moves %.1f cm in gusts toward %.0f degrees%s",
                    a->name, turned, moved * 100.f, wind.angle, k == 4 ? ", ticking over" : "");

      most = Maxf(most, fabsf(turned));
      furthest = Maxf(furthest, moved);
    }

    Test_Report("%s: at rest for five minutes in a breeze and in gusts, turns at most %.3f degrees and moves %.2f mm\n",
                a->name, most, furthest * 1000.f);
  }
} END_TEST

/**
 * @brief A wind abeam of a parked aircraft that grows into a gale breaks it out of the turf at last, and
 * it swings into the wind, as a weathercock does, rather than sliding across the field: each aircraft,
 * at rest with its engine stopped, holds in a wind abeam of 15 m/s at 10 m, and the least wind abeam
 * that turns it, of those to 30 m/s, swings its nose 45 degrees or more into the wind within a minute, and
 * moves it less than half a metre.
 */
START_TEST(check_Aces_WeathercocksInAGale) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    float speed, turned = 0.f, moved = 0.f;
    for (speed = 15.f; speed <= 30.f; speed += 1.f) {

      // from the south, which is the aircraft's right, facing east: its nose swings right
      const PMoveWind gale = { .speed = speed, .angle = 90.f };
      Test_Rest(i, &gale, false, 60, TEST_MSEC, &turned, &moved);

      if (speed == 15.f) {
        ck_assert_msg(fabsf(turned) < .1f && moved < .01f, "%s turns %.1f degrees and moves %.1f cm in a wind abeam of 15 m/s",
                      a->name, turned, moved * 100.f);
      }

      if (fabsf(turned) >= .1f) {
        break;
      }
    }

    Test_Report("%s: parked, a wind abeam of %.0f m/s breaks it out, and it swings %.0f degrees into the wind in a minute, "
                "moving %.2f m\n", a->name, speed, -turned, moved);

    ck_assert_msg(speed <= 30.f, "%s is never broken out by a wind abeam", a->name);
    ck_assert_msg(turned < -45.f, "%s swings %.0f degrees, broken out by a wind abeam of %.0f m/s", a->name, -turned, speed);
    ck_assert_msg(moved < .5f, "%s slides %.1f m, broken out by a wind abeam of %.0f m/s", a->name, moved, speed);
  }
} END_TEST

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

  Test_ForEachAeroplane(i) {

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
        Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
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

    Test_Report("%s: lifts off in %.0f m and %.1f s at %.1f m/s, holding its nose within %.1f degrees, "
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

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Ground(&t, i, 0.f);

    const float rest = t.pm.s.origin.z;
    float bank = 0.f;

    for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 3.f; j++) {

      if (t.pm.s.flags & PMF_ON_GROUND) {
        Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
      } else {
        t.controls.rudder = 0.f;
      }
      t.controls.elevator = Test_Speed(&t) > .9f * t.aircraft->stallSpeed ? .5f : 0.f;
      t.controls.aileron = 0.f;

      Test_Step(&t);
      ck_assert_msg(!(t.pm.s.flags & PMF_CRASHED), "%s crashed flying off", t.aircraft->name);

      bank = Maxf(bank, fabsf(t.pm.s.viewAngles.z));
    }

    Test_Report("%s: flown off with the ailerons untouched, banks %.1f degrees at most below 3 m\n", t.aircraft->name, bank);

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

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Ground(&t, i, 0.f);

    const float rest = t.pm.s.origin.z;

    float run = 0.f, liftSpeed = 0.f, liftTime = 0.f, tail = 90.f;
    bool lifted = false;

    int32_t j;
    for (j = 0; j < 90 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 10.f; j++) {

      if (t.pm.s.flags & PMF_ON_GROUND) {
        Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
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

    Test_Report("%s: with the stick centred, lifts off in %.0f m and %.1f s at %.1f m/s, its nose down to %.1f degrees "
           "from its three-point %.1f\n", t.aircraft->name, run, liftTime, liftSpeed, tail, t.aircraft->groundPitch);

    ck_assert(lifted);
    ck_assert_float_gt(t.pm.s.origin.z, rest + 10.f);

    // its tail came up from its skid: by a degree, or by half of one for an aircraft on tall gear (the AEG G.IV's three-point
    // attitude is 8.3 degrees, nearly the 7.7 that its wing flies it off at, so that it leaves almost as it stands)
    ck_assert_float_lt(tail, t.aircraft->groundPitch - .5f);
    ck_assert_float_ge(liftSpeed, .9f * t.aircraft->stallSpeed);
    ck_assert_float_le(liftSpeed, 1.8f * t.aircraft->stallSpeed);
    ck_assert_float_le(run, 600.f);
  }
} END_TEST

/**
 * @brief Traces a box through a ground that `solid` describes: the box is in it, and where, if so, its surface
 * lies, by its normal. A trace steps along the segment 64 times, bisects the step that enters the ground, and
 * stops where it was last clear; it starts solid within the ground.
 */
static CollisionTrace Test_TraceSolid(const Vec3 start, const Vec3 end, const Box3 bounds,
                                      bool (*solid)(const Vec3 point, const Box3 bounds, Vec3 *normal)) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };
  Vec3 normal;

  if (solid(start, bounds, &normal)) {
    trace.startSolid = true;
    trace.allSolid = solid(end, bounds, &normal);
    if (trace.allSolid) {
      trace.fraction = 0.f;
      trace.end = start;
      trace.plane.normal = Vec3_Up();
    }
    return trace;
  }

  float clear = 0.f;
  for (int32_t i = 1; i <= 64; i++) {
    if (solid(Vec3_Mix(start, end, i / 64.f), bounds, &normal)) {

      float hit = i / 64.f;
      for (int32_t j = 0; j < 16; j++) {
        const float mid = .5f * (clear + hit);
        if (solid(Vec3_Mix(start, end, mid), bounds, &normal)) {
          hit = mid;
        } else {
          clear = mid;
        }
      }

      solid(Vec3_Mix(start, end, hit), bounds, &normal);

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
 * @brief The ground at z = 0 as far as the edge, at x = 100, and beyond it a slope that falls away at
 * the given tangent, or a cliff if it is steep.
 */
static float testEdgeSlope;

static float Test_EdgeHeight(float x) {
  return x < 100.f ? 0.f : -(x - 100.f) * testEdgeSlope;
}

static bool Test_EdgeSolid(const Vec3 point, const Box3 bounds, Vec3 *normal) {
  *normal = Vec3_Normalize(MakeVec3(point.x < 100.f ? 0.f : testEdgeSlope, 0.f, 1.f));
  return point.z + bounds.mins.z < Test_EdgeHeight(point.x) - .001f;
}

static CollisionTrace Test_TraceEdge(const Vec3 start, const Vec3 end, const Box3 bounds) {
  return Test_TraceSolid(start, end, bounds, Test_EdgeSolid);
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
    Test_ForEachAeroplane(i) {


      testEdgeSlope = slopes[k];

      Test_Flight t;
      Test_Ground(&t, i, 0.f);
      t.pm.Trace = Test_TraceEdge;
      t.pm.s.origin.x = 40.f;
      t.pm.s.velocity = MakeVec3(1.5f * t.aircraft->stallSpeed, 0.f, 0.f);

      float since = -1.f, drop = 0.f, ground = 0.f;
      for (int32_t j = 0; j < 12 * 1000 / TEST_MSEC && since < 1.f; j++) {
        if (t.pm.s.flags & PMF_ON_GROUND) {
          Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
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

      Test_Report("%s: off an edge falling away at %.2f it flies %.1f m clear of the ground after 1 s%s\n", t.aircraft->name, slopes[k], -drop,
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
  return Test_TraceSolid(start, end, bounds, Test_SeamSolid);
}

/**
 * @brief Taxiing at 10 m/s with the stick back, over ground whose grade changes at seams between its
 * brushes, each aircraft stays on its wheels: it does not hop off a crest, its wheels' height above
 * the ground does not step from one move to the next, and its nose does not lurch as it crosses a
 * seam, but follows the ground beneath its wheels and skid.
 */
START_TEST(check_Aces_RollsOverSeams) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Ground(&t, i, 10.f);
    t.pm.Trace = Test_TraceSeams;
    t.pm.s.origin.x = -20.f;

    int32_t airborne = 0;
    float step = 0.f, lurch = 0.f, height = 0.f, pitch = 0.f, rate = 0.f;

    for (int32_t j = 0; j < 30 * 1000 / TEST_MSEC && t.pm.s.origin.x < 12.f * TEST_SEAM; j++) {

      Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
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

    Test_Report("%s: over seams at 10 m/s, airborne %d moves, its wheels step %.3f m, its pitch rate %.1f degrees per second, in a move\n",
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

  Test_ForEachAeroplane(i) {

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

    Test_Report("%s: with no rudder, swings %.1f degrees to the %s in 6 s of its takeoff roll\n", t.aircraft->name,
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
 * throttle at `throttle` and its stick at `elevator`, eased back to .8 below .6 of its stalling speed,
 * and rolls until it stops or flies off. Returns the most, in degrees, that its nose turned from its
 * heading; and its roll, in degrees, the most it rolled from level, and whether it crashed.
 */
static float Test_GroundLoop(int32_t index, float speed, float throttle, float elevator, float swing, float delay, float *roll, bool *crashed) {

  Test_Flight t;
  Test_Ground(&t, index, speed);
  t.controls.throttle = throttle;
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
    if ((t.pm.s.flags & PMF_CRASHED) || (t.mishaps & PM_MISHAP_WINGTIP) || !(t.pm.s.flags & PMF_ON_GROUND)) {
      break;
    }

    const float heading = Test_Heading(&t);
    off += ClampEuler(heading - previous + 180.f) - 180.f;
    previous = heading;

    most = Maxf(most, fabsf(off));
    *roll = Maxf(*roll, fabsf(t.pm.s.viewAngles.z > 180.f ? t.pm.s.viewAngles.z - 360.f : t.pm.s.viewAngles.z));
  }

  *crashed = (t.pm.s.flags & PMF_CRASHED) || (t.mishaps & PM_MISHAP_WINGTIP);
  return delay < 0.f ? off : most;
}

/**
 * @brief An aircraft turned over on the ground lies on the top of what it has, and does not move: dropped on its back at
 * rest, it settles with none of its structure below the ground, nor far above it, and then stays where it is, as still
 * as the ground, while its pilot works the controls, whose surfaces move; and it is on the ground, not flying.
 */
START_TEST(check_Aces_Overturned) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Ground(&t, i, 0.f);

    const PMoveAircraft *a = t.aircraft;

    // on its back, dropped from a metre
    t.pm.s.viewAngles = MakeVec3(0.f, 0.f, 180.f);
    float deepest = 0.f;
    for (int32_t j = 0; j < a->numExtremities; j++) {
      deepest = Maxf(deepest, fabsf(a->extremities[j].z));
    }
    t.pm.s.origin.z = deepest + .2f;
    t.pm.s.velocity = Vec3_Zero();

    Vec3 rest = Vec3_Zero();
    for (int32_t j = 0; j < 20 * 1000 / TEST_MSEC; j++) {

      t.controls.throttle = 0.f;
      t.controls.elevator = (j / 10) % 2 ? 1.f : -1.f;
      t.controls.aileron = (j / 7) % 2 ? 1.f : -1.f;
      t.controls.rudder = (j / 13) % 2 ? 1.f : -1.f;

      Test_Step(&t);

      if (j == 10 * 1000 / TEST_MSEC) {
        rest = t.pm.s.origin;
      }
    }

    ck_assert_msg(!(t.pm.s.flags & PMF_CRASHED), "%s crashed, turned over", a->name);
    ck_assert_msg(t.pm.s.flags & PMF_ON_GROUND, "%s, turned over, is not on the ground", a->name);
    ck_assert_float_eq(0.f, Vec3_Length(t.pm.s.velocity));
    ck_assert_msg(Vec3_Distance(rest, t.pm.s.origin) < .001f, "%s, turned over, moved %.3f m in ten seconds", a->name,
                  Vec3_Distance(rest, t.pm.s.origin));

    // its structure rests on the ground and does not sink into it
    Vec3 forward, right, up;
    Vec3_Vectors(t.pm.s.viewAngles, &forward, &right, &up);

    float lowest = FLT_MAX;
    for (int32_t j = 0; j < a->numExtremities; j++) {
      lowest = Minf(lowest, t.pm.s.origin.z + Pm_BodyOffset(a->extremities[j], forward, right, up).z);
    }

    Test_Report("%s, turned over, lies with its lowest extremity %.2f m above the ground\n", a->name, lowest);
    ck_assert_msg(lowest > -.1f && lowest < 1.f, "%s, turned over, lies with its lowest extremity %.2f m above the ground",
                  a->name, lowest);
  }
} END_TEST


/**
 * @brief A takeoff roll with the stick and the rudder hard over, a ground loop, never turns an aircraft into the
 * ground: its wingtip drags, and its nose and wings do not pass through it, whatever it does, and none is lying on its
 * side or its back, or in the ground, at the end.
 */
START_TEST(check_Aces_GroundLoopHolds) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Ground(&t, i, 0.f);
    const PMoveAircraft *a = t.aircraft;

    float deepest = FLT_MAX;
    for (int32_t j = 0; j < 40 * 1000 / TEST_MSEC; j++) {

      t.controls.throttle = 1.f;
      t.controls.aileron = 1.f;
      t.controls.rudder = 1.f;
      t.controls.elevator = 0.f;
      Test_Step(&t);

      if (t.pm.s.flags & PMF_CRASHED) {
        break;
      }

      // slowly, as the ground holds it: faster, a strike wrecks it, which other tests hold to
      if (Vec3_Length(t.pm.s.velocity) > 1.6f * a->stallSpeed) {
        continue;
      }

      Vec3 forward, right, up;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, &right, &up);

      for (int32_t k = 0; k < a->numExtremities; k++) {
        deepest = Minf(deepest, t.pm.s.origin.z + Pm_BodyOffset(a->extremities[k], forward, right, up).z);
      }
    }

    Test_Report("%s, in a ground loop, goes %.2f m into the ground\n", a->name, -deepest);
    ck_assert_msg(deepest > -1.3f, "%s, in a ground loop, goes %.2f m into the ground", a->name, -deepest);
  }
} END_TEST
/**
 * @return The rate, in degrees per second, of a swing the way the aircraft's propellers swing it on
 * the ground: to the left, a negative rate, for propellers that turn clockwise as its pilot sees them.
 */
static float Test_PropellerSwing(const PMoveAircraft *a, float rate) {
  return Test_NetSpin(a) < 0.f ? rate : -rate;
}

/**
 * @brief A tail-dragger's centre of gravity sits behind its main wheels, so a swing on the ground,
 * once started, grows: rolling on its wheels on its take-off roll, its throttle open and its tail held
 * up, at nine tenths of its stalling speed, a biplane fighter's swing of 5 degrees per second the way
 * its propeller swings it, not caught, takes it 45 degrees and more off its heading, and all but the
 * Camel, which flies off first, round into a ground loop or onto a wingtip. A mild one, as a
 * wide-tracked Nieuport 11's, turns it round; a severe one, as a narrow-tracked SPAD XIII's, tips it
 * onto its wing, which strikes the ground. The rudder, put against it within half a second, catches
 * every aircraft's swing, on its wheels or on its three points.
 */
START_TEST(check_Aces_GroundLoop) {

  const char *fighters[] = {
    "spad-s7", "fokker-dr1", "nieuport-11", "raf-se5a", "airco-dh2", "ansaldo-sva5", "spad-s13",
    "fokker-d7", "pfalz-d3", "albatros-d5", "sopwith-triplane", "siemens-schuckert-d4", "nieuport-17",
    "nieuport-28",
  };

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    float roll;
    bool crashed;

    const float wheels = Test_GroundLoop(i, .9f * a->stallSpeed, 0.f, -.2f, 5.f, .5f, &roll, &crashed);
    ck_assert_msg(!crashed && wheels < 30.f, "%s swings %.0f degrees on its wheels, caught", a->name, wheels);

    const float three = Test_GroundLoop(i, .85f * a->stallSpeed, 0.f, .8f, 5.f, .5f, &roll, &crashed);
    ck_assert_msg(!crashed && three < 30.f, "%s swings %.0f degrees on its three points, caught", a->name, three);

    const float swing = Test_PropellerSwing(a, 5.f);
    const float loop = Test_GroundLoop(i, .9f * a->stallSpeed, 1.f, -.2f, swing, -1.f, &roll, &crashed);

    Test_Report("%s: a swing on its wheels, caught, turns it %.0f degrees; on its three points, %.0f; not caught on its "
           "take-off roll, %.0f degrees%s\n", a->name, wheels, three, loop, crashed ? ", and it crashes" : "");

    for (size_t j = 0; j < lengthof(fighters); j++) {
      if (!strcmp(a->name, fighters[j])) {
        ck_assert_msg(crashed || fabsf(loop) > 45.f, "%s holds its heading, its swing not caught", a->name);
      }
    }
  }

  float roll;
  bool crashed;

  const int32_t nieuport = Pm_AircraftIndex("nieuport-11");
  const PMoveAircraft *n = Pm_Aircraft(nieuport);
  const float mild = Test_GroundLoop(nieuport, .9f * n->stallSpeed, 1.f, -.2f, Test_PropellerSwing(n, 5.f), -1.f, &roll, &crashed);
  ck_assert(!crashed);
  ck_assert_float_gt(fabsf(mild), 135.f);

  const int32_t spad = Pm_AircraftIndex("spad-s13");
  const PMoveAircraft *s = Pm_Aircraft(spad);
  Test_GroundLoop(spad, .9f * s->stallSpeed, 1.f, -.2f, Test_PropellerSwing(s, 5.f), -1.f, &roll, &crashed);
  ck_assert(crashed);
  ck_assert_float_gt(roll, 5.f);
} END_TEST

/**
 * @brief The reaction time, in seconds, of the pilot whom check_Aces_PilotTakeOff flies with: what
 * they see of the nose's swing, they answer with the rudder this long after.
 */
#define TEST_PILOT_REACTION .25f

/**
 * @brief Flies the aircraft off the field as a pilot flies it, by hand: from rest at full throttle,
 * the stick a fifth forward, which holds its tail up and its weight on its wheels, until it is past its
 * stalling speed, and then eased back to fly it off; and the rudder worked by `gain` for each radian
 * that its nose is off its heading, and against `damp` for each radian per second that it swings, as
 * the pilot saw them TEST_PILOT_REACTION before. Returns true if it flies 10 m up, and the most, in
 * degrees, that its nose was off its heading on the ground.
 */
static bool Test_PilotTakeOff(int32_t index, float gain, float damp, float reaction, float *held) {

  Test_Flight t;
  Test_Ground(&t, index, 0.f);

  const float rest = t.pm.s.origin.z;
  const int32_t lag = (int32_t) lroundf(reaction * 1000.f / TEST_MSEC);

  float headings[64], rates[64];
  *held = 0.f;

  bool lifted = false;
  for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 10.f; j++) {

    headings[j % lengthof(headings)] = Radians(Test_Heading(&t));
    rates[j % lengthof(rates)] = t.pm.s.angularVelocity.y;

    if (t.pm.s.flags & PMF_ON_GROUND) {
      const int32_t seen = Maxi(0, j - lag) % lengthof(headings);
      t.controls.rudder = Clampf(gain * headings[seen] - damp * rates[seen], -1.f, 1.f);
      t.controls.elevator = Test_Speed(&t) < 1.15f * t.aircraft->stallSpeed ? -.2f : .3f;
      t.controls.aileron = 0.f;
    } else {
      Test_HoldWings(&t);
      t.controls.rudder = 0.f;
    }

    Test_Step(&t);
    if (t.pm.s.flags & PMF_CRASHED) {
      return false;
    }

    if (!lifted) {
      *held = Maxf(*held, fabsf(Test_Heading(&t)));
      lifted = !(t.pm.s.flags & PMF_ON_GROUND);
    }
  }

  return t.pm.s.origin.z >= rest + 10.f;
}

/**
 * @brief A pilot flies each aircraft off the field with its tail up, as the aircraft of the war were
 * flown off, and catches its swing with the rudder a quarter of a second after seeing it: none ground
 * loops, and each holds its nose within 20 degrees of its heading. On its wheels, its centre of
 * gravity behind them, a swing grows, but no faster than a pilot can answer it.
 */
START_TEST(check_Aces_PilotTakeOff) {

  const float pilots[][2] = { { 4.f, 1.f }, { 3.f, 1.f }, { 2.f, .5f } };

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    for (size_t j = 0; j < lengthof(pilots); j++) {
      float held;
      const bool flew = Test_PilotTakeOff(i, pilots[j][0], pilots[j][1], TEST_PILOT_REACTION, &held);

      Test_Report("%s: flown off by hand with its tail up, its rudder at %.0f per radian off and %.1f per radian per second, "
             "holds its nose within %.1f degrees\n", a->name, pilots[j][0], pilots[j][1], held);

      ck_assert_msg(flew, "%s ground loops, flown off by hand, its nose %.0f degrees off its heading", a->name, held);
      ck_assert_float_lt(held, 20.f);
    }
  }
} END_TEST

/**
 * @brief Taking off is a balancing act that wants the pilot's whole attention: the propeller's torque and slipstream
 * swing the aircraft on its wheels, and one who answers the swing with the rudder half a second after seeing it, as
 * one whose mind is elsewhere does, loses it more often than not in a third of the aeroplanes: it ground loops, or
 * swings 10 degrees off its heading and more.
 */
START_TEST(check_Aces_DistractedTakeOff) {

  int32_t total = 0, lost = 0;

  Test_ForEachAeroplane(i) {
    float held;
    const bool flew = Test_PilotTakeOff(i, 3.f, 1.f, .5f, &held);

    total++;
    lost += (!flew || held >= 10.f);

    Test_Report("%s: flown off by hand, answering the swing half a second late, %s, its nose %.0f degrees off its heading\n",
                Pm_Aircraft(i)->name, flew ? "flies" : "ground loops", held);
  }

  ck_assert_msg(3 * lost >= total, "only %d of %d aeroplanes are lost by a pilot who answers late", lost, total);
} END_TEST

/**
 * @brief Rolls the aircraft from rest at full throttle, its nose held straight with the rudder, its
 * stick worked by `stick` from its state, until it flies 5 m up, crashes, or a minute passes.
 * Returns true if it crashed, and its lowest pitch, in degrees, while on the ground.
 */
static int32_t takeOffMishaps;

static bool Test_TakeOffRoll(int32_t index, float (*stick)(const Test_Flight *t), bool *flew, float *lowest) {

  Test_Flight t;
  Test_Ground(&t, index, 0.f);
  t.controls.throttle = 1.f;

  const float rest = t.pm.s.origin.z;
  *lowest = 90.f;

  for (int32_t j = 0; j < 60 * 1000 / TEST_MSEC && t.pm.s.origin.z < rest + 5.f; j++) {
    if (t.pm.s.flags & PMF_ON_GROUND) {
      Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
    } else {
      Test_HoldWings(&t);
      t.controls.rudder = 0.f;
    }
    t.controls.elevator = stick(&t);

    Test_Step(&t);
    if ((t.pm.s.flags & PMF_CRASHED) || (t.mishaps & (PM_MISHAP_PROPELLER | PM_MISHAP_FUSELAGE))) {
      break;
    }

    if (t.pm.s.flags & PMF_ON_GROUND) {
      Vec3 forward;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
      *lowest = Minf(*lowest, Degrees(asinf(forward.z)));
    }
  }

  *flew = t.pm.s.origin.z >= rest + 5.f;
  takeOffMishaps = t.mishaps;
  return (t.pm.s.flags & PMF_CRASHED) || (t.mishaps & (PM_MISHAP_PROPELLER | PM_MISHAP_FUSELAGE));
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
 * flies; raising the tail with the stick a third forward, and then centring it, it flies off whole,
 * its wing's chord never below level: a wing rigged at an incidence to the fuselage lets the fuselage
 * ride that much flatter.
 */
START_TEST(check_Aces_NoseOver) {

  Test_ForEachAeroplane(i) {

    bool flew;
    float pushed, raised;

    const bool over = Test_TakeOffRoll(i, Test_StickForward, &flew, &pushed);

    Test_Report("%s: the stick held forward through its take-off roll, %s, its nose %.1f degrees down\n",
           Pm_Aircraft(i)->name, over ? "it noses over" : "it does not nose over", -pushed);

    ck_assert(over);
    ck_assert(!flew);

    // a single tractor goes over onto its propeller, as its nose goes down: the blades' lowest tip meets the ground
    // before its nose does, as they did before the touchdown of a pusher was told apart from it
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->numPropellers == 1 && a->propellers[0].hub.x >= a->wheels.x) {
      ck_assert_msg(takeOffMishaps & PM_MISHAP_PROPELLER, "%s noses over without striking its propeller, mishaps %d", a->name, takeOffMishaps);
    }

    // a long nose with a big propeller (the Rumpler's: 14 cm of blade) noses over in a few degrees; no aircraft in a
    // dozen of them does it in fewer than four
    ck_assert_float_lt(pushed, -4.f);

    ck_assert(!Test_TakeOffRoll(i, Test_StickTailUp, &flew, &raised));
    ck_assert(flew);
    ck_assert_float_gt(raised + Pm_Aircraft(i)->incidence, 0.f);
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

  t.pm.Trace = Test_TraceFloor;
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
      Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
    }
    t.controls.elevator = !touched ? air : (eased ? after : ground);
    t.controls.aileron = 0.f;

    Test_Step(&t);
    if ((t.pm.s.flags & PMF_CRASHED) || (t.mishaps & ~PM_MISHAP_GEAR)) {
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

  return (t.pm.s.flags & PMF_CRASHED) || (t.mishaps & ~PM_MISHAP_GEAR);
}

/**
 * @brief Sets the aircraft down slowly on the field, its nose twenty degrees down and its throttle closed,, and
 * returns what it struck as it goes over: which mishaps it met, and whether it crashed, its stick held forward so that it goes over.
 */
static int32_t Test_NoseDownTouch(int32_t index, bool *crashed) {

  Test_Flight t;
  Test_Launch(&t, index, 0.f, 20.f, -Pm_Aircraft(index)->wheels.z + .3f);

  t.pm.Trace = Test_TraceFloor;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.velocity = MakeVec3(.8f * t.aircraft->stallSpeed, 0.f, -1.f);
  t.controls.throttle = 0.f;

  // the stick forward, so that a tractor goes over onto its propeller
  t.controls.elevator = -1.f;

  int32_t mishaps = 0;
  for (int32_t j = 0; j < 10 * 1000 / TEST_MSEC; j++) {
    Test_Step(&t);
    mishaps |= t.mishaps;
    if (t.pm.s.flags & PMF_CRASHED) {
      break;
    }
  }

  *crashed = t.pm.s.flags & PMF_CRASHED;
  return mishaps;
}

/**
 * @brief An aircraft that touches down slowly with its nose well down scrapes its nose or belly, whatever it is; but
 * its propeller is struck only if it is the first to meet the ground, as a tractor's is, at the nose, and not a
 * pusher's, which is behind the wing.
 */
START_TEST(check_Aces_NoseDownTouchdownStrikesWhatLeads) {

  Test_ForEachAeroplane(i) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    bool crashed;
    const int32_t mishaps = Test_NoseDownTouch(i, &crashed);

    bool pusher = a->numPropellers > 0;
    for (int32_t j = 0; j < a->numPropellers; j++) {
      pusher = pusher && a->propellers[j].hub.x < a->wheels.x;
    }

    Test_Report("%s: touching down nose 20 degrees down, mishaps %d%s, %s\n", a->name, mishaps, crashed ? " (crashed)" : "",
                pusher ? "a pusher" : "not a pusher");

    if (pusher && !crashed) {
      ck_assert_msg(!(mishaps & PM_MISHAP_PROPELLER), "%s: a pusher's propeller strikes at a nose-down touchdown", a->name);
    }
  }
} END_TEST

/**
 * @brief Each aircraft set down in a three-point landing, at its stalling speed with the stick back,
 * or in a careful wheel landing, a little faster with its nose a little up, the stick eased forward to
 * hold its tail up and back as it slows, rolls to a stop whole; set down nose low and fast, the stick
 * held forward, it goes over onto its propeller, or its nose. Its nose is measured along its wing's
 * chord, which the stick sets, and which a wing rigged at an incidence holds that much above the
 * fuselage.
 */
START_TEST(check_Aces_LandingRolls) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    float lowest;

    ck_assert_msg(!Test_SetDown(i, 1.02f * a->stallSpeed, .8f, a->groundPitch, .6f, .8f, 0.f, .8f, &lowest),
                  "%s crashes in a three-point landing", a->name);

    ck_assert_msg(!Test_SetDown(i, 1.2f * a->stallSpeed, .6f, 2.f, 0.f, -.25f, .7f, .6f, &lowest),
                  "%s crashes in a wheel landing", a->name);
    ck_assert_float_gt(lowest + a->incidence, -3.f);

    ck_assert_msg(Test_SetDown(i, 1.4f * a->stallSpeed, 1.f, -2.f, -.3f, -1.f, 0.f, -1.f, &lowest),
                  "%s does not nose over, set down nose low with the stick forward", a->name);
    ck_assert_float_lt(lowest + a->incidence, -4.f);
  }
} END_TEST

/**
 * @brief Touching down at a little over its stalling speed with the throttle closed, each aircraft
 * rolls to a stop, as an aircraft without brakes does, on its tail skid, which ploughs the turf: in
 * not much more than its take-off run, and at most 170 m.
 */
START_TEST(check_Aces_Rollout) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Ground(&t, i, 1.1f * Pm_Aircraft(i)->stallSpeed);
    t.controls.throttle = 0.f;

    int32_t j;
    for (j = 0; j < 60 * 1000 / TEST_MSEC && Test_Speed(&t) > .5f; j++) {
      Test_Step(&t);
    }

    Test_Report("%s: rolls to a stop in %.0f m and %.1f s\n", t.aircraft->name, t.pm.s.origin.x, j * TEST_MSEC / 1000.f);

    ck_assert_float_lt(Test_Speed(&t), .5f);
    ck_assert_float_lt(t.pm.s.origin.x, 170.f);
  }
} END_TEST

/**
 * @brief Swaps the aircraft for another, as the game does in flight where cheats allow it: the
 * movement reads it from the statistics, and its box from it.
 */
static void Test_Swap(Test_Flight *t, int32_t index) {

  t->aircraft = Pm_Aircraft(index);
  t->stats[STAT_AIRCRAFT] = index;
  t->pm.bounds = t->aircraft->bounds;
  t->pm.s.params.bounds = t->aircraft->bounds;
}

/**
 * @brief An aircraft at rest on the field, swapped for another, which the game asks the movement to set
 * on its own gear as it sets one spawned there, stands where it stood, on that one's wheels and tail
 * skid, at its three-point attitude, and stays there. One rolling, swapped for another whose gear the
 * game sets as low as the last one's, rolls on along the ground, and does not crash. Each aircraft is
 * swapped for the one that stands lowest on its gear, and the one that stands highest.
 */
START_TEST(check_Aces_SwapOnTheGround) {

  int32_t low = 0, high = 0;
  for (int32_t i = 1; i < Pm_NumAircraft(); i++) {
    if (!Test_IsAeroplane(i)) {
      continue;
    }
    if (Pm_Aircraft(i)->wheels.z > Pm_Aircraft(low)->wheels.z) {
      low = i;
    }
    if (Pm_Aircraft(i)->wheels.z < Pm_Aircraft(high)->wheels.z) {
      high = i;
    }
  }

  const int32_t into[] = { low, high };

  Test_ForEachAeroplane(i) {

    for (size_t k = 0; k < lengthof(into); k++) {
      if (into[k] == i || !Test_IsAeroplane(into[k])) {
        continue;
      }

      Test_Flight t;
      Test_Ground(&t, i, 0.f);
      t.controls.throttle = 0.f;

      for (int32_t j = 0; j < 500 / TEST_MSEC; j++) {
        Test_Step(&t);
      }

      const Vec3 stood = t.pm.s.origin;

      Test_Swap(&t, into[k]);
      t.pm.s.flags |= PMF_TIME_TELEPORT;

      for (int32_t j = 0; j < 1000 / TEST_MSEC; j++) {
        Test_Step(&t);
      }

      Vec3 forward;
      Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
      const float pitch = Degrees(asinf(forward.z));
      const float moved = Vec2_Distance(Vec3_XY(stood), Vec3_XY(t.pm.s.origin));

      Test_Report("%s swapped for the %s at rest: %.2f m/s, %.2f m from where it stood, its nose %.1f degrees up, rated %.1f\n",
                  Pm_Aircraft(i)->name, t.aircraft->name, Test_Speed(&t), moved, pitch, t.aircraft->groundPitch);

      ck_assert(t.pm.s.flags & PMF_ON_GROUND);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));
      ck_assert_float_lt(Test_Speed(&t), .5f);
      ck_assert_float_lt(moved, .5f);
      ck_assert_float_eq_tol(pitch, t.aircraft->groundPitch, 1.f);
      ck_assert_float_lt(fabsf(Test_GearHeight(t.aircraft, t.pm.s.origin, t.pm.s.viewAngles)), .05f);

      const float speed = .5f * Pm_Aircraft(i)->stallSpeed;

      Test_Ground(&t, i, speed);
      t.controls.throttle = 0.f;

      for (int32_t j = 0; j < 100 / TEST_MSEC; j++) {
        Test_Step(&t);
      }

      // its nose no higher than the new one's three-point attitude, as the game sets it
      const float gear = Test_GearHeight(t.aircraft, t.pm.s.origin, t.pm.s.viewAngles);
      Test_Swap(&t, into[k]);

      Vec3 nose;
      Vec3_Vectors(t.pm.s.viewAngles, &nose, NULL, NULL);
      if (Degrees(asinf(nose.z)) > t.aircraft->groundPitch) {
        t.pm.s.viewAngles.x = -t.aircraft->groundPitch;
      }

      t.pm.s.origin.z += gear - Test_GearHeight(t.aircraft, t.pm.s.origin, t.pm.s.viewAngles);

      for (int32_t j = 0; j < 500 / TEST_MSEC; j++) {
        Test_Step(&t);
      }

      Test_Report("%s swapped for the %s rolling at %.1f m/s: %.1f m/s half a second on\n",
                  Pm_Aircraft(i)->name, t.aircraft->name, speed, Test_Speed(&t));

      ck_assert(t.pm.s.flags & PMF_ON_GROUND);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));
      ck_assert_float_gt(Test_Speed(&t), .5f * speed);
    }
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

  Test_ForEachAeroplane(i) {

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
      Pm_FlyTowardInWind(a, &t.pm.s, Vec3_Normalize(Vec3_Subtract(ahead, t.pm.s.origin)), Vec3_Zero(), &t.controls);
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
 * @brief The underside of a roof above the flight path: solid where z is at least testCeilingZ, and clear below it.
 */
static float testCeilingZ;

static CollisionTrace Test_TraceCeiling(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };

  // the roof grown by the box, which the box's center meets as a ray would the roof
  const float maxZ = testCeilingZ - bounds.maxs.z;

  if (start.z >= maxZ) {
    trace.startSolid = true;
    trace.allSolid = end.z >= maxZ;
    trace.fraction = 0.f;
    trace.end = start;
    trace.plane.normal = MakeVec3(0.f, 0.f, -1.f);
  } else if (end.z > maxZ) {
    trace.fraction = Maxf(0.f, (maxZ - start.z) / (end.z - start.z) - .001f);
    trace.end = Vec3_Mix(start, end, trace.fraction);
    trace.plane.normal = MakeVec3(0.f, 0.f, -1.f);
  }

  return trace;
}

/**
 * @brief An aircraft that meets a surface that is not ground, at one and a half times its crash speed, is wrecked at once:
 * only the ground's gear takes a descent above its crash speed, as damage, and what is struck by anything else is wrecked.
 * It is flown at a wall face on, and up into a roof; the aircraft's box reaches the roof before the probes of its
 * extremities do, as it does not a wall, which they reach first.
 */
START_TEST(check_Aces_WhatIsNotGroundWrecksAboveCrashSpeed) {

  const struct {
    const char *name;
    Vec3 direction;
    CollisionTrace (*trace)(const Vec3, const Vec3, const Box3);
  } surfaces[] = {
    { "a wall", { .x = 1.f }, Test_TraceWall },
    { "a roof", { .z = 1.f }, Test_TraceCeiling },
  };

  int32_t tested = 0;

  for (size_t s = 0; s < lengthof(surfaces); s++) {
    Test_ForEachAeroplane(i) {

      const PMoveAircraft *a = Pm_Aircraft(i);

      // the surface is a gap of a third of a metre from the box, and the aircraft arrives with the speed that it has
      // gathered, or lost, to gravity, in that gap
      const float gap = .3f, closing = 1.7f * a->crashSpeed;
      testWallY = 1000.f;
      testCeilingZ = 50.f + a->bounds.maxs.z + gap;

      Test_Flight t;
      Test_Launch(&t, i, 0.f, 0.f, 50.f);
      t.pm.bounds = t.pm.s.params.bounds = a->bounds;
      t.pm.Trace = surfaces[s].trace;
      t.controls.throttle = 0.f;
      t.pm.s.velocity = Vec3_Scale(surfaces[s].direction, closing);
      if (surfaces[s].direction.x > 0.f) {
        t.pm.s.origin.x = -a->bounds.maxs.x - gap;
      }

      bool met = false, crashed = false;
      float impact = 0.f;
      for (int32_t j = 0; j < 2000 / TEST_MSEC && !met; j++) {
        const Vec3 before = t.pm.s.velocity;
        Pm_FlyTowardInWind(a, &t.pm.s, surfaces[s].direction, Vec3_Zero(), &t.controls);
        Test_Step(&t);

        crashed = t.pm.s.flags & PMF_CRASHED;
        met = crashed || Vec3_Dot(t.pm.s.velocity, surfaces[s].direction) < .5f * Vec3_Dot(before, surfaces[s].direction);
        impact = Vec3_Dot(before, surfaces[s].direction);
      }

      Test_Report("%s meets %s at %.1f m/s, crash speed %.1f: %s\n", a->name, surfaces[s].name, impact, a->crashSpeed,
                  crashed ? "wrecked" : "not wrecked");

      ck_assert_msg(met, "%s does not meet %s", a->name, surfaces[s].name);
      ck_assert_msg(impact > a->crashSpeed && impact < 2.f * a->crashSpeed, "%s meets %s at %.1f m/s, outside once and twice its crash speed of %.1f",
                    a->name, surfaces[s].name, impact, a->crashSpeed);
      ck_assert_msg(crashed, "%s meets %s at %.1f m/s, %.1f times its crash speed, and is not wrecked", a->name, surfaces[s].name, impact,
                    impact / a->crashSpeed);
      tested++;
    }
  }

  ck_assert_int_gt(tested, 0);
} END_TEST

/**
 * @brief At rest with the throttle closed on a slope of 8.5 degrees, steeper than its wheels and skid
 * drag it rolling, each aircraft stays where it stands: its skid has settled into the turf.
 */
START_TEST(check_Aces_HoldOnSlope) {

  testEdgeSlope = .15f;

  Test_ForEachAeroplane(i) {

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
 * @brief Banked steeply a little above the ground, each aircraft strikes it with a wingtip, though
 * its box is clear of the ground, and is wrecked.
 */
START_TEST(check_Aces_WingtipStrike) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, a->maxSpeed, 0.f, -a->bounds.mins.z + .5f);
    t.pm.Trace = Test_TraceFloor;
    t.pm.s.viewAngles.z = 70.f;

    Test_Step(&t);

    Test_Report("%s: banked 70 degrees, its box 0.5 m above the ground, %s\n", a->name,
           (t.pm.s.flags & PMF_CRASHED) ? "strikes a wingtip" : "flies on");

    ck_assert(t.pm.s.flags & PMF_CRASHED);
  }
} END_TEST

/**
 * @return How far below its middle the lowest of the aircraft reaches, wings level and its nose level:
 * its wheels, its tail skid, an extremity, or a propeller's blades.
 */
static float Test_Lowest(const PMoveAircraft *a) {

  float lowest = Minf(a->wheels.z, a->skid.z);

  for (int32_t i = 0; i < a->numExtremities; i++) {
    lowest = Minf(lowest, a->extremities[i].z);
  }

  for (int32_t i = 0; i < a->numPropellers; i++) {
    lowest = Minf(lowest, a->propellers[i].hub.z - a->propellers[i].radius);
  }

  return lowest;
}

/**
 * @brief Each aircraft that meets water is wrecked, however slowly it meets it, and struck at the
 * velocity it met it at, as by the ground: skimming it a metre clear, it flies on; its wheels in it,
 * or banked steeply into it, or standing in a flooded field, it is wrecked at once.
 */
START_TEST(check_Aces_Water) {

  const float altitude = 100.f;

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    const float speed = 1.5f * a->stallSpeed;

    Test_Flight t;
    Test_Launch(&t, i, speed, 0.f, altitude);
    Test_Flood(altitude + Test_Lowest(a) - 1.f);

    Test_Step(&t);
    ck_assert_msg(!(t.pm.s.flags & PMF_CRASHED), "%s skims the water", a->name);

    Test_Launch(&t, i, speed, 0.f, altitude);
    Test_Flood(altitude + a->wheels.z + .2f);

    const Vec3 before = t.pm.s.velocity;
    Test_Step(&t);

    Vec3 struck;
    ck_assert_msg(t.pm.s.flags & PMF_CRASHED, "%s puts its wheels in the water", a->name);
    ck_assert(Pm_Struck(&struck));
    ck_assert(Vec3_Equal(struck, before));
    ck_assert(Vec3_Equal(t.pm.s.velocity, Vec3_Zero()));

    // banked as the wingtip strike is, the box clear of the water
    Test_Launch(&t, i, a->maxSpeed, 0.f, altitude);
    Test_Flood(altitude + a->bounds.mins.z - .5f);
    t.pm.s.viewAngles.z = 70.f;

    Test_Step(&t);
    ck_assert_msg(t.pm.s.flags & PMF_CRASHED, "%s banks into the water", a->name);

    // standing on a field, it stands, until the field is flooded
    Test_Ground(&t, i, 0.f);
    t.controls.throttle = 0.f;

    Test_Step(&t);
    ck_assert(!(t.pm.s.flags & PMF_CRASHED));

    Test_Flood(.2f);

    Test_Step(&t);
    ck_assert_msg(t.pm.s.flags & PMF_CRASHED, "%s stands in a flooded field", a->name);
  }
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddGroundTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_Landing);
  tcase_add_test(tcase, check_Aces_Struck);
  tcase_add_test(tcase, check_Aces_GroundStart);
  tcase_add_test(tcase, check_Aces_StandsSteady);
  tcase_add_test(tcase, check_Aces_StandsStill);
  tcase_add_test(tcase, check_Aces_WeathercocksInAGale);
  tcase_add_test(tcase, check_Aces_TakeOff);
  tcase_add_test(tcase, check_Aces_TakeOffCentred);
  tcase_add_test(tcase, check_Aces_TakeOffTorque);
  tcase_add_test(tcase, check_Aces_LeavesTheGround);
  tcase_add_test(tcase, check_Aces_RollsOverSeams);
  tcase_add_test(tcase, check_Aces_TakeOffSwing);
  tcase_add_test(tcase, check_Aces_NoseOver);
  tcase_add_test(tcase, check_Aces_LandingRolls);
  tcase_add_test(tcase, check_Aces_NoseDownTouchdownStrikesWhatLeads);
  tcase_add_test(tcase, check_Aces_GroundLoop);
  tcase_add_test(tcase, check_Aces_Overturned);
  tcase_add_test(tcase, check_Aces_GroundLoopHolds);
  tcase_add_test(tcase, check_Aces_PilotTakeOff);
  tcase_add_test(tcase, check_Aces_DistractedTakeOff);
  tcase_add_test(tcase, check_Aces_Rollout);
  tcase_add_test(tcase, check_Aces_SwapOnTheGround);
  tcase_add_test(tcase, check_Aces_HoldOnSlope);
  tcase_add_test(tcase, check_Aces_WingtipStrikesWall);
  tcase_add_test(tcase, check_Aces_WhatIsNotGroundWrecksAboveCrashSpeed);
  tcase_add_test(tcase, check_Aces_WingtipStrike);
  tcase_add_test(tcase, check_Aces_Water);
}
