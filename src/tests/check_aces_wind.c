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
 * @brief Wind tests of the aces aircraft: the wind field, and what it does to an aircraft in flight,
 * on its take-off roll and as a wreck, and to a bomb.
 */

/**
 * @brief Flies the aircraft level at 10 m, hands on the stick, for twenty seconds, in the wind, which
 * it enters already moving with: its airspeed is what it would have in calm air. Returns where it ends.
 */
static Vec3 Test_Drift(int32_t index, const PMoveWind *wind, float *airspeed) {

  Pm_SetWind(wind);

  Test_Flight t;
  Test_Launch(&t, index, .8f * Pm_Aircraft(index)->maxSpeed, 0.f, 10.f);
  t.pm.Trace = Test_TraceFloor;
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

  Test_Report("%s: in a 10 m/s wind, flown level for 20 s, it drifts (%.1f, %.1f) m, expected (%.1f, %.1f); airspeed %.2f in the wind, %.2f in calm air\n",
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

  Test_Report("a wind of 8 m/s gusting 4 m/s at 10 m over a minute: %.1f to %.1f m/s\n", lowest, highest);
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
      Pm_FlyTowardInWind(t.aircraft, &t.pm.s, MakeVec3(1.f, 0.f, 0.f), Vec3_Zero(), &t.controls);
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

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    float liftCalm, liftHead, liftTail;
    const float calm = Test_WindRoll(i, NULL, &liftCalm);
    const float into = Test_WindRoll(i, &head, &liftHead);
    const float behind = Test_WindRoll(i, &tail, &liftTail);

    Test_Report("%s: lifts off in %.0f m in calm air, %.0f m into an 8 m/s headwind, and %.0f m with it behind (ground speed at lift-off %.1f, %.1f, %.1f)\n",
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

  Test_Report("%s: rolling for 6 s: calm, its nose strays %.1f degrees and it is %.1f m off line; in an 8 m/s crosswind, %.1f degrees and %.1f m; "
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
    t.pm.Trace = Test_TraceFloor;
    t.pm.bounds = t.aircraft->bounds;
    t.pm.s.flags |= PMF_CRASHED;

    for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    Test_Report("a wreck falling for 5 s from 200 m, %s, has moved %.1f m downwind\n", k ? "in a 6 m/s wind" : "in calm air", t.pm.s.origin.x);

    if (k) {
      ck_assert_float_gt(t.pm.s.origin.x, 20.f);
    } else {
      ck_assert_float_eq_tol(t.pm.s.origin.x, 0.f, .01f);
    }
  }

  Pm_SetWind(NULL);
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

  Test_Report("a bomb dropped from 500 m, falling for 10 s: calm, it is at (%.1f, %.1f, %.1f); in a 6 m/s wind, (%.1f, %.1f, %.1f)\n",
         calm.x, calm.y, calm.z, blown.x, blown.y, blown.z);

  ck_assert_float_eq_tol(calm.y, 0.f, .01f);
  ck_assert_float_gt(blown.y, 2.f);
  ck_assert_float_lt(blown.y, 60.f);
  ck_assert_float_eq_tol(blown.z, calm.z, 1.f);
} END_TEST

/**
 * @brief Strikes the ground of `Test_BombFall`'s world, flat at 0 m.
 */
static CollisionTrace Test_BombFall_trace(const Vec3 start, const Vec3 end, void *data) {

  int32_t *traces = data;
  (*traces)++;

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  if (start.z <= 0.f) {
    tr.startSolid = true;
    tr.fraction = 0.f;
    tr.end = start;
  } else if (end.z <= 0.f) {
    tr.fraction = start.z / (start.z - end.z);
    tr.end = Vec3_Mix(start, end, tr.fraction);
  }

  return tr;
}

/**
 * @brief The bomb sight's reckoning, `Pm_BombFall`, finds where a bomb strikes flat ground as the game's
 * bombs, moved a tick at a time, do, to within a few centimetres: a bomb dropped at rest falls
 * straight down, and one released at speed falls short of where it would in a vacuum, slowed by its
 * drag. One released too high to fall to the ground before it is spent strikes nothing.
 */
START_TEST(check_Aces_BombFall) {

  const struct {
    float altitude, speed;
  } drops[] = {
    { 1000.f, 0.f },
    { 300.f, 40.f },
    { 300.f, 60.f },
    { 3000.f, 50.f },
  };

  for (size_t i = 0; i < lengthof(drops); i++) {
    const Vec3 origin = MakeVec3(0.f, 0.f, drops[i].altitude), velocity = MakeVec3(drops[i].speed, 0.f, 0.f);

    int32_t traces = 0;
    Vec3 impact;
    ck_assert(Pm_BombFall(origin, velocity, Test_BombFall_trace, &traces, &impact));

    Vec3 o = origin, v = velocity;
    float time = 0.f;
    while (o.z > 0.f) {
      const Vec3 last = o;
      Pm_ProjectileMoveInAir(&o, &v, PM_BOMB_DRAG, QUETOO_TICK_SECONDS, Vec3_Zero());
      if (o.z <= 0.f) {
        o = Vec3_Mix(last, o, last.z / (last.z - o.z));
      }
      time += QUETOO_TICK_SECONDS;
    }

    const float vacuum = drops[i].speed * sqrtf(2.f * drops[i].altitude / PM_GRAVITY);

    Test_Report("a bomb released at %.0f m/s from %.0f m strikes %.1f m ahead after %.1f s (%.1f m in a vacuum), reckoned "
                "%.1f m ahead in %d traces\n", drops[i].speed, drops[i].altitude, o.x, time, vacuum, impact.x, traces);

    ck_assert_float_eq_tol(impact.x, o.x, .1f);
    ck_assert_float_eq_tol(impact.y, 0.f, .001f);
    ck_assert_float_eq_tol(impact.z, 0.f, .001f);
    ck_assert_float_le(impact.x, vacuum);
    ck_assert_float_ge(impact.x, .5f * vacuum);
  }

  int32_t traces = 0;
  Vec3 impact;
  ck_assert(!Pm_BombFall(MakeVec3(0.f, 0.f, 20000.f), Vec3_Zero(), Test_BombFall_trace, &traces, &impact));
  ck_assert_float_gt(impact.z, 0.f);
  ck_assert_int_le(traces, (int32_t) (PM_BOMB_LIFE / 200) + 1);
} END_TEST

/**
 * @brief The wind at an aircraft is taken at its height above the ground that the trace beneath it finds, as
 * the game flies it and its instruments read it, wherever it is watched from: at 10 m, the wind's speed;
 * with no ground found, the wind as high as the trace reaches; and starting in the ground, the wind at its
 * floor.
 */
START_TEST(check_Aces_WindOverGround) {

  const PMoveWind wind = { .speed = 10.f };
  Pm_SetWind(&wind);

  const Vec3 point = MakeVec3(0.f, 0.f, 500.f);

  const CollisionTrace ground = { .fraction = PM_WIND_REFERENCE_HEIGHT / PM_WIND_PROBE };
  ck_assert_float_eq_tol(Vec3_Length(Pm_WindOverGround(point, &ground)), 10.f, .01f);

  const CollisionTrace none = { .fraction = 1.f };
  ck_assert_float_eq_tol(Vec3_Length(Pm_WindOverGround(point, &none)), 10.f * Pm_WindProfile(PM_WIND_PROBE), .01f);

  const CollisionTrace inside = { .startSolid = true, .fraction = 1.f };
  ck_assert_float_eq_tol(Vec3_Length(Pm_WindOverGround(point, &inside)), 10.f * Pm_WindProfile(0.f), .01f);

  Pm_SetWind(NULL);
} END_TEST


/**
 * @brief A Camel's wake: a propeller 1.3 m in radius, flown east at 50 m/s, whose slipstream the aircraft left
 * behind it at 7 m/s, spinning at 4 rad/s, over the second that ended at `t1`.
 */
static PMoveWake Test_Wake(uint32_t t1, int32_t owner) {
  return (PMoveWake) {
    .start = MakeVec3(-50.f, 0.f, 100.f),
    .end = MakeVec3(0.f, 0.f, 100.f),
    .t0 = t1 - PM_WAKE_INTERVAL,
    .t1 = t1,
    .axis = MakeVec3(1.f, 0.f, 0.f),
    .radius = 1.3f,
    .speed = 7.f,
    .swirl = 4.f,
    .owner = owner,
  };
}

/**
 * @brief The wake blows aft along its axis, strongest on it and weaker off it, to nothing a few widths away, and
 * not at all from where it was never laid or beside its own aircraft.
 */
START_TEST(check_Aces_WakeShape) {

  Pm_SetWind(NULL);
  const PMoveWake wake = Test_Wake(10000, 3);
  Pm_SetWakes(&wake, 1);
  Pm_SetWindOwner(-1);
  Pm_SetWindTime(10000);

  // the wind that everything else reads is the level's, whatever is flying in it
  const PMoveWind level = { .speed = 5.f, .angle = 20.f, .gust = 1.f };
  Pm_SetWind(&level);
  const Vec3 mean = Pm_WindAt(MakeVec3(-30.f, 0.f, 100.f), 100.f);
  Pm_SetWakes(NULL, 0);
  ck_assert(Vec3_Equal(Pm_WindAt(MakeVec3(-30.f, 0.f, 100.f), 100.f), mean));
  const CollisionTrace sky = { .fraction = 1.f };
  ck_assert(Vec3_Equal(Pm_WindOverGround(MakeVec3(-30.f, 0.f, 100.f), &sky), Pm_WindAt(MakeVec3(-30.f, 0.f, 100.f), PM_WIND_PROBE)));
  Pm_SetWind(NULL);
  Pm_SetWakes(&wake, 1);

  // just aft of where the aircraft is, on its axis
  const Vec3 on = Pm_WakeAt(MakeVec3(-30.f, 0.f, 100.f));
  const Vec3 off = Pm_WakeAt(MakeVec3(-30.f, 2.f, 100.f));
  const Vec3 far = Pm_WakeAt(MakeVec3(-30.f, 30.f, 100.f));
  const Vec3 ahead = Pm_WakeAt(MakeVec3(200.f, 0.f, 100.f));

  Test_Report("wake on axis %.2f, 2 m off %.2f, 30 m off %.2f m/s aft, 200 m ahead %.2f\n", -on.x, -off.x, -far.x, -ahead.x);

  ck_assert_float_lt(on.x, -2.f);
  ck_assert_float_lt(off.x, 0.f);
  ck_assert_float_gt(off.x, on.x);
  ck_assert_float_lt(Vec3_Length(far), .01f);
  ck_assert_float_lt(Vec3_Length(ahead), .01f);

  // it blows past it, and none of the aircraft that left it feels it
  Pm_SetWindOwner(3);
  ck_assert(Vec3_Equal(Pm_WakeAt(MakeVec3(-30.f, 0.f, 100.f)), Vec3_Zero()));
  Pm_SetWindOwner(4);
  ck_assert(!Vec3_Equal(Pm_WakeAt(MakeVec3(-30.f, 0.f, 100.f)), Vec3_Zero()));

  Pm_SetWindOwner(-1);
  Pm_SetWakes(NULL, 0);
} END_TEST

/**
 * @brief A wake spreads and fades as it ages, smoothly to nothing by the end of its life, and does not step as
 * that comes.
 */
START_TEST(check_Aces_WakeFade) {

  Pm_SetWind(NULL);
  const PMoveWake wake = Test_Wake(10000, 3);
  Pm_SetWakes(&wake, 1);
  Pm_SetWindOwner(-1);

  float last = 1e9f, step = 0.f;
  for (uint32_t time = 10000; time <= 10000 + PM_WAKE_LIFE + 1000; time += 50) {

    Pm_SetWindTime(time);

    // the strongest the wake blows anywhere along its path, on its axis, wherever it has been carried to
    float strongest = 0.f;
    for (float x = -120.f; x <= 20.f; x += .25f) {
      strongest = Maxf(strongest, Vec3_Length(Pm_WakeAt(MakeVec3(x, 0.f, 100.f))));
    }

    if (time % 1000 == 0) {
      Test_Report("wake at %u ms old blows %.2f m/s\n", time - 10000, strongest);
    }

    if (time > 10000 + PM_WAKE_LIFE) {
      ck_assert_float_lt(strongest, .001f);
    }

    ck_assert_float_le(strongest, last + .05f);
    step = Maxf(step, last < 1e8f ? last - strongest : 0.f);
    last = strongest;
  }

  // it falls a little in each fiftieth of a second, never a step
  ck_assert_float_lt(step, .8f);

  ck_assert_float_eq(Pm_WakeFade(0.f), 1.f);
  ck_assert_float_eq(Pm_WakeFade(PM_WAKE_LIFE * .001f), 0.f);
  ck_assert_float_lt(Pm_WakeFade(PM_WAKE_LIFE * .001f - .1f), .01f);

  Pm_SetWindTime(0);
  Pm_SetWakes(NULL, 0);
} END_TEST

/**
 * @brief A wake spins as its propeller does: the air beside its axis blows around it, one way on one side and the
 * other way on the opposite, at right angles to the axis and to the way out from it; and a propeller that turns the
 * other way spins it the other way.
 */
START_TEST(check_Aces_WakeSpin) {

  Pm_SetWind(NULL);
  PMoveWake wake = Test_Wake(10000, 3);
  wake.speed = 7.f;
  Pm_SetWakes(&wake, 1);
  Pm_SetWindTime(10000);

  const Vec3 centre = MakeVec3(-20.f, 0.f, 100.f);
  const Vec3 left = Pm_WakeAt(Vec3_Fmaf(centre, 1.f, MakeVec3(0.f, 1.f, 0.f)));
  const Vec3 right = Pm_WakeAt(Vec3_Fmaf(centre, -1.f, MakeVec3(0.f, 1.f, 0.f)));

  // about the axis, one against the other, whatever the wake blows along it, and sinks by
  const Vec3 around = Vec3_Subtract(left, right);

  Test_Report("wake spin: %.2f, %.2f, %.2f m/s between its two sides\n", around.x, around.y, around.z);

  ck_assert_float_gt(around.z, .5f);
  ck_assert_float_lt(fabsf(around.x), .1f);

  // turning the other way
  wake.swirl = -4.f;
  Pm_SetWakes(&wake, 1);
  const Vec3 back = Vec3_Subtract(Pm_WakeAt(Vec3_Fmaf(centre, 1.f, MakeVec3(0.f, 1.f, 0.f))),
                                  Pm_WakeAt(Vec3_Fmaf(centre, -1.f, MakeVec3(0.f, 1.f, 0.f))));
  ck_assert_float_lt(back.z, -.5f);

  Pm_SetWakes(NULL, 0);
} END_TEST

/**
 * @brief A standing engine's wake has no path, but the air it throws is carried aft as it slows, into a plume
 * behind it, some twenty metres long.
 */
START_TEST(check_Aces_WakeStanding) {

  Pm_SetWind(NULL);
  PMoveWake wake = Test_Wake(10000, 3);
  wake.start = wake.end = MakeVec3(0.f, 0.f, 2.f);
  wake.t0 = 10000 - PM_WAKE_LIFE;
  wake.speed = 14.f;
  Pm_SetWakes(&wake, 1);
  Pm_SetWindTime(10000);

  float reach = 0.f;
  for (float x = 0.f; x > -40.f; x -= .5f) {
    if (Vec3_Length(Pm_WakeAt(MakeVec3(x, 0.f, 2.f))) > .5f) {
      reach = -x;
    }
  }

  Test_Report("a standing engine's plume (14 m/s set by hand) blows %.1f m behind it, %.1f m/s at 3 m\n", reach, -Pm_WakeAt(MakeVec3(-3.f, 0.f, 2.f)).x);

  ck_assert_float_gt(reach, 10.f);
  ck_assert_float_lt(reach, 30.f);
  ck_assert_float_lt(Pm_WakeAt(MakeVec3(-3.f, 0.f, 2.f)).x, -3.f);

  Pm_SetWakes(NULL, 0);
} END_TEST

/**
 * @brief An aircraft that stands on its tail skid, its nose up, blows its slipstream level along the ground, and not down
 * into it, once the wake is rounded for the wire and by its head alike; and in the air it blows where the nose points from.
 */
START_TEST(check_Aces_WakeGround) {

  const Vec3 forward = MakeVec3(cosf(Radians(13.f)), 0.f, sinf(Radians(13.f)));

  for (int32_t ground = 0; ground <= 1; ground++) {
    PMoveWake w = { .t0 = 1000, .t1 = 2000, .axis = Pm_WakeAxis(forward, ground), .radius = 1.3f, .speed = 28.f };

    const PMoveWakeCode code = Pm_EncodeWake(&w);
    Pm_DecodeWake(&w, &code);

    const PMoveWake head = Pm_WakeHead(&w, Vec3_Zero(), forward, 2500);

    // two seconds on, some 28 m aft
    const float drop = Pm_WakeAtPiece(&w, 1.f, 4000).origin.z;
    if (ground) {
      ck_assert_float_eq(drop, 0.f);
      ck_assert_float_eq(head.axis.z, 0.f);
    } else {
      ck_assert_float_lt(drop, -4.f);
      ck_assert_float_eq_tol(head.axis.z, forward.z, .001f);
    }
  }
} END_TEST

/**
 * @brief One aircraft's overlapping wakes are one air, and are not summed; the wakes of two aircraft add.
 */
START_TEST(check_Aces_WakeOwners) {

  Pm_SetWind(NULL);
  Pm_SetWindTime(10000);

  const Vec3 point = MakeVec3(-20.f, 0.f, 100.f);

  PMoveWake wakes[3] = { Test_Wake(10000, 3), Test_Wake(10000, 3), Test_Wake(10000, 4) };

  Pm_SetWakes(wakes, 1);
  const Vec3 one = Pm_WakeAt(point);

  Pm_SetWakes(wakes, 2);
  const Vec3 same = Pm_WakeAt(point);
  ck_assert_float_eq_tol(Vec3_Distance(one, same), 0.f, .001f);

  Pm_SetWakes(wakes, 3);
  const Vec3 both = Pm_WakeAt(point);
  ck_assert_float_eq_tol(Vec3_Distance(Vec3_Scale(one, 2.f), both), 0.f, .01f);

  // and never past the limit
  PMoveWake many[16];
  for (int32_t i = 0; i < 16; i++) {
    many[i] = Test_Wake(10000, i);
    many[i].speed = 30.f;
  }
  Pm_SetWakes(many, 16);
  ck_assert_float_lt(Vec3_Length(Pm_WakeAt(point)), 12.1f);

  Pm_SetWakes(NULL, 0);
} END_TEST

/**
 * @brief The wakes of a leader that flies east at the speed, from where it is at the time, as the game lays them: a
 * segment each second of its path, and the open head, from the last of them to it.
 */
static int32_t Test_LeaderWakes(PMoveWake *wakes, const Vec3 origin, float speed, uint32_t start, uint32_t now, int32_t owner) {

  int32_t count = 0;
  const uint32_t closed = start + (now - start) / PM_WAKE_INTERVAL * PM_WAKE_INTERVAL;

  for (uint32_t t = closed; t > start && t + PM_WAKE_LIFE > now; t -= PM_WAKE_INTERVAL) {
    wakes[count++] = (PMoveWake) {
      .start = Vec3_Fmaf(origin, speed * (t - PM_WAKE_INTERVAL - start) * .001f, MakeVec3(1.f, 0.f, 0.f)),
      .end = Vec3_Fmaf(origin, speed * (t - start) * .001f, MakeVec3(1.f, 0.f, 0.f)),
      .t0 = t - PM_WAKE_INTERVAL, .t1 = t,
      .axis = MakeVec3(1.f, 0.f, 0.f), .radius = 1.3f, .speed = 7.f, .swirl = 4.f, .owner = owner,
    };
  }

  wakes[count++] = (PMoveWake) {
    .start = Vec3_Fmaf(origin, speed * (closed - start) * .001f, MakeVec3(1.f, 0.f, 0.f)),
    .end = Vec3_Fmaf(origin, speed * (now - start) * .001f, MakeVec3(1.f, 0.f, 0.f)),
    .t0 = closed, .t1 = now,
    .axis = MakeVec3(1.f, 0.f, 0.f), .radius = 1.3f, .speed = 7.f, .swirl = 4.f, .owner = owner,
  };

  return count;
}

/**
 * @brief Flies the aircraft level, 30 m behind a leader that flies as fast, for six seconds, through its wake, as
 * the aircraft numbered `owner` and so `follower`, and returns the most that its velocity and its attitude
 * differ from where they would be in calm air.
 */
static void Test_Follow(int32_t index, int32_t owner, int32_t follower, float gap, float lateral, float *speedDiff, float *angleDiff, float *rollDiff, bool *crashed) {

  const float speed = .8f * Pm_Aircraft(index)->maxSpeed;

  Vec3 velocities[6 * 1000 / TEST_MSEC + 1], angles[6 * 1000 / TEST_MSEC + 1];
  float rolls[6 * 1000 / TEST_MSEC + 1];

  for (int32_t run = 0; run < 2; run++) {

    Test_Flight t;
    Test_Launch(&t, index, speed, 0.f, 100.f);
    t.pm.Trace = Test_TraceFloor;
    t.pm.bounds = t.aircraft->bounds;

    // where it was three seconds before the follower began, so that its wake lies ahead of it
    Vec3 leader = Vec3_Fmaf(t.pm.s.origin, gap - 3.f * speed, MakeVec3(1.f, 0.f, 0.f));
    leader.y += lateral;
    Pm_SetWindOwner(follower);

    for (int32_t j = 0; j < 6 * 1000 / TEST_MSEC; j++) {

      const uint32_t now = 100000 + j * TEST_MSEC;
      PMoveWake wakes[16];
      Pm_SetWakes(wakes, run ? Test_LeaderWakes(wakes, leader, speed, 100000 - 3000, now, owner) : 0);
      Pm_SetWindTime(now);

      Test_HoldAltitude(&t, 100.f);
      Test_Step(&t);

      if (t.pm.s.flags & PMF_CRASHED) {
        *crashed = true;
        break;
      }

      if (run) {
        *speedDiff = Maxf(*speedDiff, Vec3_Distance(t.pm.s.velocity, velocities[j]));
        *rollDiff = Maxf(*rollDiff, Degrees(fabsf(t.pm.s.angularVelocity.z - rolls[j])));
        const Vec3 d = Vec3_Subtract(t.pm.s.viewAngles, angles[j]);
        *angleDiff = Maxf(*angleDiff, Maxf(fabsf(ClampEuler(d.x + 180.f) - 180.f), Maxf(fabsf(ClampEuler(d.y + 180.f) - 180.f), fabsf(ClampEuler(d.z + 180.f) - 180.f))));
      } else {
        velocities[j] = t.pm.s.velocity;
        angles[j] = t.pm.s.viewAngles;
        rolls[j] = t.pm.s.angularVelocity.z;
      }
    }
  }

  Pm_SetWindOwner(-1);
  Pm_SetWakes(NULL, 0);
}

/**
 * @brief An aircraft that follows another through its wake is shaken by it, and a leader's own is not felt by it;
 * it is never thrown out of control, at a distance of a wingspan's length or three, even with its hands off.
 */
START_TEST(check_Aces_WakeFelt) {

  Pm_SetWind(NULL);

  for (const char **name = (const char *[]) { "sopwith-camel", "fokker-d7", "handley-page-o400", NULL }; *name; name++) {
    const int32_t index = Pm_AircraftIndex(*name);

    for (float gap = 15.f; gap <= 60.f; gap *= 2.f) {
      float speed = 0.f, angle = 0.f, roll = 0.f, offSpeed = 0.f, offAngle = 0.f, offRoll = 0.f;
      bool crashed = false;
      Test_Follow(index, 3, 4, gap, 0.f, &speed, &angle, &roll, &crashed);

      // a wingman holds his station a little to the side, with the wake under one wing
      Test_Follow(index, 3, 4, gap, 4.f, &offSpeed, &offAngle, &offRoll, &crashed);

      float ownSpeed = 0.f, ownAngle = 0.f, ownRoll = 0.f;
      Test_Follow(index, 3, 3, gap, 0.f, &ownSpeed, &ownAngle, &ownRoll, &crashed);

      Test_Report("%s, %.0f m behind a leader: shaken by %.1f m/s and %.1f degrees, rolled %.0f degrees/s; 4 m to the side %.1f m/s, %.1f degrees, %.0f degrees/s; by its own wake, %.1f m/s\n",
             *name, gap, speed, angle, roll, offSpeed, offAngle, offRoll, ownSpeed);

      ck_assert(!crashed);
      ck_assert_float_lt(ownSpeed, .001f);
      ck_assert_float_lt(Maxf(angle, offAngle), 25.f);

      // a heavy bomber's wings reach past the wake of a single propeller on either side, and it hardly feels one
      if (gap < 40.f) {
        ck_assert_float_gt(speed, Pm_Wingspan(Pm_Aircraft(index)) > 20.f ? .1f : .5f);
      }
    }
  }
} END_TEST


/**
 * @brief The wakes of a leader that flies east at the speed, as the game lays them and as a client reads them: the
 * same segments, each closed a second apart and rounded as they go over the wire, and each its own head, which the
 * game takes from the leader's hub as it is, and the client from where it is drawn: a frame behind, and read at its
 * time.
 */
static int32_t Test_LeaderAir(PMoveWake *wakes, const Vec3 origin, float speed, uint32_t start, uint32_t now, bool client) {

  int32_t count = 0;
  PMoveWake last = { 0 };

  for (uint32_t t = start + PM_WAKE_INTERVAL; t <= now; t += PM_WAKE_INTERVAL) {

    PMoveWake w = {
      .start = Vec3_Fmaf(origin, speed * (t - PM_WAKE_INTERVAL - start) * .001f, MakeVec3(1.f, 0.f, 0.f)),
      .t0 = t - PM_WAKE_INTERVAL, .t1 = t,
      .axis = MakeVec3(1.f, 0.f, 0.f), .radius = 1.3f, .speed = 7.f, .swirl = 4.f, .owner = 3, .propeller = 0,
    };

    w.end = Vec3_Fmaf(origin, speed * (t - start) * .001f, MakeVec3(1.f, 0.f, 0.f));

    const PMoveWakeCode code = Pm_EncodeWake(&w);
    Pm_DecodeWake(&w, &code);

    last = w;
    if (t + PM_WAKE_LIFE > now) {
      wakes[count++] = w;
    }
  }

  // a client has it a frame later, from where the leader is drawn then
  const uint32_t drawn = client ? now - 25 : now;
  const Vec3 hub = Vec3_Fmaf(origin, speed * (drawn - start) * .001f, MakeVec3(1.f, 0.f, 0.f));

  wakes[count++] = Pm_WakeHead(&last, hub, MakeVec3(1.f, 0.f, 0.f), drawn);
  return count;
}

/**
 * @brief The client's move through the wakes, which it reads from what the server told it and from where the
 * leader is drawn, agrees with the server's, which reads them as it laid them: flown the same, the aircraft ends
 * within a metre of where the server has it, in six seconds in a leader's wake.
 */
START_TEST(check_Aces_WakeAgree) {

  Pm_SetWind(NULL);

  const int32_t index = Pm_AircraftIndex("sopwith-camel");
  const float speed = .8f * Pm_Aircraft(index)->maxSpeed;

  Vec3 ends[3];
  for (int32_t run = 0; run < 3; run++) {

    Test_Flight t;
    Test_Launch(&t, index, speed, 0.f, 100.f);
    t.pm.Trace = Test_TraceFloor;
    t.pm.bounds = t.aircraft->bounds;

    const Vec3 leader = Vec3_Fmaf(t.pm.s.origin, 30.f - 3.f * speed, MakeVec3(1.f, 0.f, 0.f));
    Pm_SetWindOwner(4);

    for (int32_t j = 0; j < 6 * 1000 / TEST_MSEC; j++) {

      const uint32_t now = 100000 + j * TEST_MSEC;
      PMoveWake wakes[16];

      // the client's moves read a frame behind, as they predict through what they last heard
      const int32_t count = run == 2 ? 0 : Test_LeaderAir(wakes, leader, speed, 97000, now, run == 1);

      Pm_SetWakes(wakes, count);
      Pm_SetWindTime(now);

      Test_HoldAltitude(&t, 100.f);
      Test_Step(&t);
    }

    ends[run] = t.pm.s.origin;
  }

  Test_Report("through a leader's wake the client's move ends %.2f m from the server's; the wake moves it %.2f m\n",
         Vec3_Distance(ends[0], ends[1]), Vec3_Distance(ends[0], ends[2]));

  ck_assert_float_lt(Vec3_Distance(ends[0], ends[1]), 1.f);
  ck_assert_float_lt(Vec3_Distance(ends[0], ends[1]), .5f * Vec3_Distance(ends[0], ends[2]));

  Pm_SetWindOwner(-1);
  Pm_SetWakes(NULL, 0);
} END_TEST

/**
 * @brief A wake goes over the wire and comes back as the server rounded it: the same again, whatever it began as.
 */
START_TEST(check_Aces_WakeCode) {

  PMoveWake w = Test_Wake(10000, 3);
  w.axis = Vec3_Normalize(MakeVec3(1.f, .2f, -.1f));
  w.swirl = -3.3f;

  PMoveWakeCode code = Pm_EncodeWake(&w);
  Pm_DecodeWake(&w, &code);

  const PMoveWakeCode again = Pm_EncodeWake(&w);
  ck_assert_mem_eq(&code, &again, sizeof(code));

  ck_assert_float_eq_tol(w.end.x, 0.f, 1.f / 16.f);
  ck_assert_float_eq_tol(w.radius, 1.3f, .03f);
  ck_assert_float_eq_tol(w.swirl, -3.3f, .13f);
  ck_assert_float_eq_tol(Vec3_Length(w.axis), 1.f, .001f);
} END_TEST


/**
 * @brief What the wakes cost a server frame with 64 aircraft, each leaving a wake a second for five, flown at
 * 40 m/s over a few kilometres: the time that every aircraft's move takes to read the air at its two wings, as
 * the flight model does.
 */
START_TEST(check_Aces_WakeCost) {

  Pm_SetWind(&(PMoveWind) { .speed = 6.f, .angle = 30.f, .gust = 2.f, .turbulence = 1.f });

  PMoveWake wakes[PM_MAX_WAKES];
  int32_t count = 0;
  Vec3 where[64];

  for (int32_t owner = 0; owner < 64; owner++) {
    const Vec3 start = MakeVec3(-2000.f + 61.f * (owner % 16), -1500.f + 37.f * (owner / 16) * 11.f, 100.f + 3.f * owner);
    where[owner] = Vec3_Fmaf(start, 5.f * 40.f, MakeVec3(1.f, 0.f, 0.f));

    for (uint32_t k = 0; k < 5; k++) {
      wakes[count++] = (PMoveWake) {
        .start = Vec3_Fmaf(start, 40.f * k, MakeVec3(1.f, 0.f, 0.f)),
        .end = Vec3_Fmaf(start, 40.f * (k + 1), MakeVec3(1.f, 0.f, 0.f)),
        .t0 = 100000 + k * 1000, .t1 = 101000 + k * 1000,
        .axis = MakeVec3(1.f, 0.f, 0.f), .radius = 1.3f, .speed = 7.f, .swirl = 4.f, .owner = owner,
      };
    }
  }

  Pm_SetWakes(wakes, count);

  const int32_t frames = 200;
  const clock_t began = clock();
  float sink = 0.f;

  for (int32_t frame = 0; frame < frames; frame++) {
    Pm_SetWindTime(105000 + frame * 25);
    for (int32_t owner = 0; owner < 64; owner++) {
      Pm_SetWindOwner(owner);
      for (int32_t wing = -1; wing <= 1; wing += 2) {
        sink += Pm_WakeAt(Vec3_Fmaf(where[owner], 2.f * wing, MakeVec3(0.f, 1.f, 0.f))).x;
      }
    }
  }

  const double micros = 1e6 * (double) (clock() - began) / CLOCKS_PER_SEC / frames;

  Test_Report("64 aircraft in %d wakes read the air at each wing: %.0f microseconds a frame (%.1f)\n", count, micros, sink);
  ck_assert_float_lt((float) micros, 2000.f);

  Pm_SetWindOwner(-1);
  Pm_SetWakes(NULL, 0);
  Pm_SetWind(NULL);
} END_TEST

/**
 * @brief Where a leader that takes off ahead of the follower is, `seconds` after the roll begins: from rest, at
 * 2 m/s squared, a Camel's at full power, 12 m ahead.
 */
static Vec3 Test_LeaderRoll(float seconds, float gap) {
  return MakeVec3(gap + (seconds > 0.f ? seconds * seconds : 0.f), 0.f, 2.f);
}

/**
 * @brief The wakes that the leader of a pair taking off leaves, as the game lays them, a second of its path each, at
 * full power, and the head to where it is at the time.
 */
static int32_t Test_RollWakes(PMoveWake *wakes, float gap, uint32_t start, uint32_t now) {

  int32_t count = 0;
  PMoveWake last = { 0 };

  const uint32_t closed = start + (now - start) / PM_WAKE_INTERVAL * PM_WAKE_INTERVAL;
  const uint32_t first = now > start + PM_WAKE_LIFE ? closed - PM_WAKE_LIFE : start;

  for (uint32_t t = first + PM_WAKE_INTERVAL; t <= closed; t += PM_WAKE_INTERVAL) {
    PMoveWake w = {
      .start = Test_LeaderRoll((t - PM_WAKE_INTERVAL - start) * .001f, gap), .end = Test_LeaderRoll((t - start) * .001f, gap),
      .t0 = t - PM_WAKE_INTERVAL, .t1 = t,
      .axis = MakeVec3(1.f, 0.f, 0.f), .radius = 1.43f, .speed = 28.f, .swirl = 6.f, .owner = 3,
    };
    const PMoveWakeCode code = Pm_EncodeWake(&w);
    Pm_DecodeWake(&w, &code);
    wakes[count++] = last = w;
  }

  if (last.t1) {
    wakes[count++] = Pm_WakeHead(&last, Test_LeaderRoll((now - start) * .001f, gap), MakeVec3(1.f, 0.f, 0.f), now);
  }

  return count;
}

/**
 * @brief Rolls the aircraft down the field, with another that began its roll `gap` metres ahead of it at the same
 * moment, for eight seconds in the other's wake; returns the most that its nose turned off its heading and how far to
 * one side it was carried, and whether it ended up a crash.
 */
static void Test_RollBehind(int32_t index, float gap, bool wake, float *yaw, float *lateral, float *distance, bool *crashed) {

  Test_Flight t;
  Test_Ground(&t, index, 0.f);
  t.controls.throttle = 1.f;
  t.controls.elevator = .3f;
  Pm_SetWindOwner(4);

  *yaw = 0.f;

  for (int32_t j = 0; j < 8 * 1000 / TEST_MSEC; j++) {

    const uint32_t now = 100000 + j * TEST_MSEC;
    PMoveWake wakes[16];

    Pm_SetWakes(wakes, wake ? Test_RollWakes(wakes, gap, 100000, now) : 0);
    Pm_SetWindTime(now);

    Test_HoldHeading(&t, 0.f);
    Test_Step(&t);

    if (t.pm.s.flags & PMF_CRASHED) {
      *crashed = true;
      break;
    }

    const float off = ClampEuler(t.pm.s.viewAngles.y + 180.f) - 180.f;
    *yaw = Maxf(*yaw, fabsf(off));
  }

  *lateral = t.pm.s.origin.y;
  *distance = t.pm.s.origin.x;

  Pm_SetWindOwner(-1);
  Pm_SetWakes(NULL, 0);
}

/**
 * @brief A pair that takes off together, the second 12 m or 25 m behind the first, in its slipstream: the wake blows
 * on the aircraft and pushes its nose about, but its pilot, holding the heading with the rudder, keeps the line; the
 * roll is neither long nor short by more than a tenth.
 */
START_TEST(check_Aces_WakeTakeOff) {

  Pm_SetWind(NULL);

  for (const char **name = (const char *[]) { "sopwith-camel", "fokker-d7", "fokker-dr1", NULL }; *name; name++) {
    const int32_t index = Pm_AircraftIndex(*name);

    for (float gap = 12.f; gap <= 25.f; gap += 13.f) {
      float yaw, lateral, distance, yawCalm, lateralCalm, distanceCalm;
      bool crashed = false;
      Test_RollBehind(index, gap, true, &yaw, &lateral, &distance, &crashed);
      Test_RollBehind(index, gap, false, &yawCalm, &lateralCalm, &distanceCalm, &crashed);

      Test_Report("%s, rolling %.0f m behind another: nose off %.1f degrees (%.1f in calm air), %.1f m to the side (%.1f), rolled %.0f m in 8 s (%.0f)\n",
             *name, gap, yaw, yawCalm, lateral, lateralCalm, distance, distanceCalm);

      ck_assert(!crashed);
      ck_assert_float_lt(yaw, 15.f);
      ck_assert_float_lt(fabsf(lateral - lateralCalm), 10.f);
      ck_assert_float_lt(fabsf(distance / distanceCalm - 1.f), .2f);
    }
  }
} END_TEST


/**
 * @brief The plume that a Camel at full power standing leaves, as the game lays it: a slipstream of twice the disc's
 * 14 m/s, which the wakes' sum is capped below, so that it does not blow a standing aircraft behind it off its brakes.
 */
START_TEST(check_Aces_WakeStandingCamel) {

  Pm_SetWind(NULL);

  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("sopwith-camel"));

  PMoveWake wake = Test_Wake(10000, 3);
  wake.start = wake.end = MakeVec3(0.f, 0.f, 2.f);
  wake.t0 = 10000 - PM_WAKE_LIFE;
  wake.speed = Pm_SlipstreamSpeed(a, a->rpm, 0.f);
  wake.swirl = Pm_SlipstreamSwirl(a, 0, a->rpm, 0.f, 0.f);
  wake.radius = a->propellers[0].radius;
  Pm_SetWakes(&wake, 1);
  Pm_SetWindTime(10000);

  float reach = 0.f;
  for (float x = 0.f; x > -60.f; x -= .5f) {
    if (Vec3_Length(Pm_WakeAt(MakeVec3(x, 0.f, 2.f))) > .5f) {
      reach = -x;
    }
  }

  Test_Report("a Camel standing at full power: slipstream %.1f m/s, swirl %.1f rad/s, radius %.2f m; plume %.1f m long, %.1f m/s at 3 m, %.1f m/s at 10 m\n",
         wake.speed, wake.swirl, wake.radius, reach, -Pm_WakeAt(MakeVec3(-3.f, 0.f, 2.f)).x, -Pm_WakeAt(MakeVec3(-10.f, 0.f, 2.f)).x);

  ck_assert_float_eq_tol(wake.speed, 28.f, 1.f);
  ck_assert_float_lt(Vec3_Length(Pm_WakeAt(MakeVec3(-3.f, 0.f, 2.f))), 12.1f);

  Pm_SetWakes(NULL, 0);
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddWindTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_WindField);
  tcase_add_test(tcase, check_Aces_WindOverGround);
  tcase_add_test(tcase, check_Aces_WindDrift);
  tcase_add_test(tcase, check_Aces_WindTakeOff);
  tcase_add_test(tcase, check_Aces_WindCrosswind);
  tcase_add_test(tcase, check_Aces_WindWreck);
  tcase_add_test(tcase, check_Aces_WindBomb);
  tcase_add_test(tcase, check_Aces_BombFall);
  tcase_add_test(tcase, check_Aces_WakeShape);
  tcase_add_test(tcase, check_Aces_WakeFade);
  tcase_add_test(tcase, check_Aces_WakeSpin);
  tcase_add_test(tcase, check_Aces_WakeStanding);
  tcase_add_test(tcase, check_Aces_WakeGround);
  tcase_add_test(tcase, check_Aces_WakeStandingCamel);
  tcase_add_test(tcase, check_Aces_WakeOwners);
  tcase_add_test(tcase, check_Aces_WakeFelt);
  tcase_add_test(tcase, check_Aces_WakeAgree);
  tcase_add_test(tcase, check_Aces_WakeCode);
  tcase_add_test(tcase, check_Aces_WakeCost);
  tcase_add_test(tcase, check_Aces_WakeTakeOff);
}
