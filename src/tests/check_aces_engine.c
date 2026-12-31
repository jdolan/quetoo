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
 * @brief Controls and engine tests of the aces aircraft: the controls that a command carries,
 * and the stick as a wounded pilot works it; the engine's ignition, its blip switch and its
 * spool, its mixture and the altitude throttle, and the climb that they give.
 */

/**
 * @return The aircraft of the name, which must exist.
 */
static const PMoveAircraft *Test_Aircraft(const char *name) {

  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex(name));
  ck_assert_str_eq(a->name, name);

  return a;
}

/**
 * @brief At full throttle, each engine turns at its rated speed at the aircraft's maximum speed,
 * and overspeeds in a dive.
 */
START_TEST(check_Aces_EngineOverspeeds) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_float_eq_tol(Pm_EngineRpm(a, true, 1.f, a->maxSpeed), a->rpm, 1.f);
    ck_assert_float_gt(Pm_EngineRpm(a, true, 1.f, a->vne), a->rpmMax);
    ck_assert_float_lt(Pm_EngineRpm(a, true, .5f, a->vne), a->rpmMax);
  }
} END_TEST

/**
 * @brief The controls survive the command they travel in, which is marked as carrying them; and a
 * command that carries none, the view's angles, reads as no hand on the stick or the levers.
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
  ck_assert(cmd.buttons & BUTTON_CONTROLS);

  const PMoveCmd view = { .angles = MakeVec3(-30.f, 90.f, 20.f), .forward = 200, .right = 100 };
  const PMoveControls none = Pm_Controls(&view);

  ck_assert_float_eq(none.elevator, 0.f);
  ck_assert_float_eq(none.aileron, 0.f);
  ck_assert_float_eq(none.rudder, 0.f);
  ck_assert_float_eq(none.throttle, 0.f);
} END_TEST

/**
 * @brief A wounded pilot works the stick only as far as their health allows, which a light wound
 * costs little of: at half health, each aircraft rolls about three quarters as far in a second.
 */
START_TEST(check_Aces_WoundedPilot) {

  Test_ForEachAeroplane(i) {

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

    ck_assert_float_eq_tol(rolled[1] / rolled[0], .75f, .1f);
  }
} END_TEST

/**
 * @brief With the ignition switched off, each aircraft at rest on the field stays there at full
 * throttle, and switched on again, it moves off: the switch cuts the power at once, in the first move
 * that reads it, before the game's word of the engine arrives.
 */
START_TEST(check_Aces_EngineOff) {

  Test_ForEachAeroplane(i) {

    Test_Flight t;
    Test_Ground(&t, i, 0.f);
    t.controls.throttle = 1.f;
    t.stats[STAT_MAGNETOS] = 0;

    for (int32_t j = 0; j < 5 * 1000 / TEST_MSEC; j++) {
      Test_Step(&t);
    }

    ck_assert_msg(Test_Speed(&t) < .5f, "%s rolls at %.1f m/s with its engine off", t.aircraft->name, Test_Speed(&t));

    t.stats[STAT_MAGNETOS] = 1;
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

  Test_ForEachAeroplane(i) {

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
 * @brief An engine's mixture excess is 0 at the altitude's ideal, negative leaner and positive richer,
 * and reaches -1 at the lean end and 1 at the rich, where the engine stops: within them it runs, and
 * beyond them it does not. A carburettor that sets its own mixture runs at none, whatever its lever.
 */
START_TEST(check_Aces_MixtureExcess) {

  const PMoveAircraft *a = Test_Aircraft("spad-s7"), *d7 = Test_Aircraft("fokker-d7");
  ck_assert(!a->autoMixture);
  ck_assert(d7->autoMixture);

  for (float altitude = 0.f; altitude <= 4000.f; altitude += 1000.f) {
    const float ideal = Pm_IdealMixture(a, altitude);
    PMoveControls controls = { .throttle = 1.f, .mixture = ideal };

    ck_assert_float_eq_tol(Pm_MixtureExcess(a, &controls, altitude), 0.f, .0001f);

    controls.mixture = ideal - .1f;
    ck_assert_float_lt(Pm_MixtureExcess(a, &controls, altitude), 0.f);
    controls.mixture = ideal + .1f;
    ck_assert_float_gt(Pm_MixtureExcess(a, &controls, altitude), 0.f);

    for (int32_t side = -1; side <= 1; side += 2) {
      for (float error = .01f; error < .6f; error += .01f) {
        controls.mixture = ideal + side * error;

        const float excess = Pm_MixtureExcess(a, &controls, altitude);
        const bool runs = Pm_MixtureEfficiency(a, &controls, altitude) > 0.f;

        ck_assert_msg(runs == (fabsf(excess) <= 1.f), "%+.2f from the ideal at %.0f m: excess %.2f, %s", side * error, altitude,
                      excess, runs ? "runs" : "stops");
      }
    }

    const PMoveControls lever = { .throttle = 1.f, .mixture = 0.f };
    ck_assert_float_eq_tol(Pm_MixtureExcess(d7, &lever, altitude), 0.f, .0001f);
  }
} END_TEST

/**
 * @brief A propeller's slipstream spins the way it turns, fastest standing still at full power, where a
 * Camel's turns about once a second, and slower as the aircraft flies faster, and as the engine slows:
 * at its top speed, under a third as fast. The SE5a's propeller turns the other way, the Gotha's pair
 * turn opposite ways, and a stopped engine's slipstream does not spin.
 */
START_TEST(check_Aces_SlipstreamSwirl) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    Test_Report("%s: its slipstream spins at %.1f rad/s standing, %.1f at %.0f m/s\n", a->name,
                Pm_SlipstreamSwirl(a, 0, a->rpm, 0.f, 0.f), Pm_SlipstreamSwirl(a, 0, a->rpm, a->maxSpeed, 0.f), a->maxSpeed);
  }

  const PMoveAircraft *camel = Test_Aircraft("sopwith-camel");

  const float standing = Pm_SlipstreamSwirl(camel, 0, camel->rpm, 0.f, 0.f);
  ck_assert_float_gt(standing, 2.f * (float) M_PI * .75f);
  ck_assert_float_lt(standing, 2.f * (float) M_PI * 1.25f);

  const float flying = Pm_SlipstreamSwirl(camel, 0, camel->rpm, camel->maxSpeed, 0.f);
  ck_assert_float_gt(flying, 0.f);
  ck_assert_float_lt(flying, standing / 3.f);

  ck_assert_float_lt(Pm_SlipstreamSwirl(camel, 0, .5f * camel->rpm, 0.f, 0.f), standing / 3.f);
  ck_assert_float_eq(Pm_SlipstreamSwirl(camel, 0, 0.f, 0.f, 0.f), 0.f);
  ck_assert_float_eq(Pm_SlipstreamSwirl(camel, 1, camel->rpm, 0.f, 0.f), 0.f);

  const PMoveAircraft *se5a = Test_Aircraft("raf-se5a");
  ck_assert_float_lt(Pm_SlipstreamSwirl(se5a, 0, se5a->rpm, 0.f, 0.f), 0.f);

  const PMoveAircraft *gotha = Test_Aircraft("gotha-g5");
  ck_assert_int_eq(gotha->numPropellers, 2);
  ck_assert_float_lt(Pm_SlipstreamSwirl(gotha, 0, gotha->rpm, 0.f, 0.f) * Pm_SlipstreamSwirl(gotha, 1, gotha->rpm, 0.f, 0.f), 0.f);
} END_TEST

/**
 * @brief Every rotary's exhaust leaves the bottom of its cowling, which is open there; a straight
 * engine's, as the Mercedes', its right side; and a vee's, as the Hispano-Suiza's, the Renault's and
 * the Rolls-Royce's, either side.
 */
START_TEST(check_Aces_Exhaust) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->engine != PM_ENGINE_INLINE) {
      ck_assert_msg(a->powerplant->exhaust == PM_EXHAUST_BOTTOM, "%s's rotary exhausts from its side", a->name);
    }
  }

  const char *right[] = { "albatros-d3", "fokker-d7", "fokker-d7f", "pfalz-d3", "gotha-g5" };
  const char *sides[] = { "spad-s7", "spad-s13", "raf-se5a", "breguet-14", "handley-page-o400" };

  for (size_t i = 0; i < lengthof(right); i++) {
    ck_assert_msg(Test_Aircraft(right[i])->powerplant->exhaust == PM_EXHAUST_RIGHT, "%s does not exhaust from its right", right[i]);
  }

  for (size_t i = 0; i < lengthof(sides); i++) {
    ck_assert_msg(Test_Aircraft(sides[i])->powerplant->exhaust == PM_EXHAUST_SIDES, "%s does not exhaust from either side", sides[i]);
  }
} END_TEST

/**
 * @brief The Central Powers' inline engines set their own mixture: the Mercedes D.III family and the
 * Gotha's had a self-compensating carburettor, and no lever, and the Halberstadt's Argus As.II is
 * flown as they are. Every rotary, and every Entente aircraft, has one.
 */
START_TEST(check_Aces_AutoMixtureAircraft) {

  const char *automatic[] = { "fokker-d7", "pfalz-d3", "albatros-d5", "albatros-b2", "gotha-g5", "halberstadt-d3" };
  const char *manual[] = { "fokker-dr1", "fokker-d8", "fokker-e3", "siemens-schuckert-d4", "sopwith-camel", "nieuport-17", "spad-s7", "raf-se5a" };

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

  // the BMW IIIa climbs far better, at sea level and more so at altitude, where it holds its power,
  // as its published 1.7 times the D.VII's best at 3,000 m; and it is a little faster
  for (float altitude = 0.f; altitude <= 4000.f; altitude += 2000.f) {
    const float climb = Test_ClimbAt(d7, altitude, -1.f), climbF = Test_ClimbAt(d7f, altitude, -1.f);
    Test_Report("fokker-d7f: climbs %.2f m/s at %.0f m, the D.VII %.2f m/s\n", climbF, altitude, climb);

    ck_assert_float_gt(climbF, (altitude > 0.f ? 1.7f : 1.4f) * climb);
  }

  ck_assert_float_gt(d7f->maxSpeed, d7->maxSpeed);
  ck_assert_float_gt(d7f->climbRate, 1.3f * d7->climbRate);
  ck_assert_float_eq(d7f->wingArea, d7->wingArea);
  ck_assert_float_eq(d7f->mass, d7->mass);
} END_TEST

/**
 * @return The seconds that the aircraft takes to climb from sea level to the altitude, at full
 * throttle and its best climbing speed, as Pm_ClimbRate reckons each 10 m of it.
 */
static float Test_TimeToHeight(const PMoveAircraft *a, float altitude) {

  float seconds = 0.f;
  for (float h = 5.f; h < altitude; h += 10.f) {
    seconds += 10.f / Pm_ClimbRate(a, h, Pm_ClimbSpeed(a, h), 1.f, 1.f);
  }

  return seconds;
}

/**
 * @brief The Fokker D.VIII flies the Dr.I's engine on one wing, as Gray and Thetford and Grosz and Koos
 * publish it: 605 kg, 10.7 m^2, 204 km/h, and 1,000 m in 2 min, 2,000 m in 4 min 30 s, 3,000 m in 7 min
 * 30 s, 4,000 m in 10 min 45 s and 5,000 m in 15 min, to within a sixth at each height. It climbs far
 * faster than the Dr.I, and is faster, but carries its weight on less wing, so it stalls faster.
 */
START_TEST(check_Aces_FokkerD8) {

  const PMoveAircraft *d8 = Test_Aircraft("fokker-d8"), *dr1 = Test_Aircraft("fokker-dr1");

  ck_assert_str_eq(Pm_AircraftModel(d8), "fokker-d8");
  ck_assert_str_eq(d8->title, "Fokker D.VIII");
  ck_assert_int_eq(d8->faction, PM_FACTION_CENTRAL);
  ck_assert_float_eq_tol(d8->maxSpeed, 204.f / 3.6f, .1f);
  ck_assert_float_eq_tol(d8->wingArea, 10.7f, .01f);
  ck_assert_float_eq_tol(d8->mass, 605.f, .01f);

  const struct { float altitude, seconds; } published[] = {
    { 1000.f, 120.f }, { 2000.f, 270.f }, { 3000.f, 450.f }, { 4000.f, 645.f }, { 5000.f, 900.f }
  };
  for (size_t i = 0; i < lengthof(published); i++) {
    const float seconds = Test_TimeToHeight(d8, published[i].altitude);
    Test_Report("fokker-d8: climbs to %.0f m in %.1f min, published %.1f\n", published[i].altitude,
                seconds / 60.f, published[i].seconds / 60.f);

    ck_assert_msg(fabsf(seconds - published[i].seconds) < published[i].seconds / 6.f, "%.0f m in %.0f s",
                  published[i].altitude, seconds);
  }

  ck_assert_float_lt(Test_TimeToHeight(d8, 3000.f), Test_TimeToHeight(dr1, 3000.f));
  ck_assert_float_gt(d8->maxSpeed, dr1->maxSpeed);
  ck_assert_float_gt(d8->stallSpeed, dr1->stallSpeed);
} END_TEST

/**
 * @brief The Albatros D.III is its own aircraft with a model of its own, which climbs to
 * 1,000 m in its best published 3 min 18 s to 3 min 20 s, and flies a little behind the D.Va: a
 * little slower, and a little slower to every height.
 */
START_TEST(check_Aces_AlbatrosD3) {

  const PMoveAircraft *d3 = Test_Aircraft("albatros-d3"), *d5 = Test_Aircraft("albatros-d5");

  ck_assert_str_eq(Pm_AircraftModel(d3), "albatros-d3");
  ck_assert_str_eq(d3->title, "Albatros D.III");
  ck_assert_int_eq(d3->faction, PM_FACTION_CENTRAL);

  const float to1000 = Test_TimeToHeight(d3, 1000.f);
  ck_assert_msg(to1000 > 190.f && to1000 < 210.f, "1,000 m in %.0f s", to1000);

  for (float altitude = 1000.f; altitude <= 5000.f; altitude += 1000.f) {
    const float seconds = Test_TimeToHeight(d3, altitude), d5Seconds = Test_TimeToHeight(d5, altitude);
    Test_Report("albatros-d3: climbs to %.0f m in %.1f min, the D.Va in %.1f min\n", altitude,
                seconds / 60.f, d5Seconds / 60.f);

    ck_assert_msg(seconds > d5Seconds && seconds < 1.15f * d5Seconds, "%.0f m in %.0f s, the D.Va in %.0f s",
                  altitude, seconds, d5Seconds);
  }

  ck_assert_float_lt(d3->maxSpeed, d5->maxSpeed);
  ck_assert_float_lt(d3->ceiling, d5->ceiling);
  ck_assert_float_lt(d3->mass, d5->mass);
} END_TEST

/**
 * @brief The Rumpler C.IV climbs as Gray and Lamberton publish it, to 1,000 m in 3 min 45 s, to 2,000 m in 8 min
 * 24 s and to 3,000 m in 14 min 15 s, to within a tenth at each height, and flies its published mass, wing area
 * and ceiling.
 */
START_TEST(check_Aces_RumplerC4) {

  const PMoveAircraft *c4 = Test_Aircraft("rumpler-c4");

  ck_assert_int_eq(c4->faction, PM_FACTION_CENTRAL);
  ck_assert_float_eq_tol(c4->mass, 1530.f, .01f);
  ck_assert_float_eq_tol(c4->wingArea, 33.5f, .01f);
  ck_assert_float_eq_tol(c4->ceiling, 6400.f, .01f);

  const float heights[] = { 1000.f, 2000.f, 3000.f }, published[] = { 225.f, 504.f, 855.f };

  for (size_t i = 0; i < lengthof(heights); i++) {
    const float seconds = Test_TimeToHeight(c4, heights[i]);

    Test_Report("rumpler-c4: climbs to %.0f m in %.1f min, published %.1f min\n", heights[i], seconds / 60.f,
                published[i] / 60.f);
    ck_assert_msg(fabsf(seconds - published[i]) < .1f * published[i], "%.0f m in %.0f s, published %.0f s",
                  heights[i], seconds, published[i]);
  }
} END_TEST

/**
 * @brief The AEG G.IV climbs as Gray and Thetford publish it, to 1,000 m in 5 min, to within a tenth, and flies
 * its published mass, wing area and ceiling.
 */
START_TEST(check_Aces_AegG4) {

  const PMoveAircraft *g4 = Test_Aircraft("aeg-g4");

  ck_assert_int_eq(g4->faction, PM_FACTION_CENTRAL);
  ck_assert_float_eq_tol(g4->mass, 3630.f, .01f);
  ck_assert_float_eq_tol(g4->wingArea, 67.f, .01f);
  ck_assert_float_eq_tol(g4->ceiling, 4500.f, .01f);

  const float seconds = Test_TimeToHeight(g4, 1000.f);
  Test_Report("aeg-g4: climbs to 1000 m in %.1f min, published 5.0 min\n", seconds / 60.f);
  ck_assert_msg(fabsf(seconds - 300.f) < 30.f, "1,000 m in %.0f s", seconds);
} END_TEST

/**
 * @brief The Sopwith 1 1/2 Strutter climbs as Bruce publishes it, to 6,500 ft in 9 min 10 s, to within a
 * tenth, and flies its published mass, wing area and ceiling, its pilot with a Vickers and his observer with
 * a Lewis.
 */
START_TEST(check_Aces_SopwithStrutter) {

  const PMoveAircraft *s = Test_Aircraft("sopwith-strutter");

  ck_assert_str_eq(s->title, "Sopwith 1 1/2 Strutter");
  ck_assert_int_eq(s->faction, PM_FACTION_ENTENTE);
  ck_assert_int_eq(s->crew, 2);
  ck_assert_int_eq(s->numGuns, 1);
  ck_assert_int_eq(s->numMounts, 1);
  ck_assert_float_eq_tol(s->mass, 975.f, .01f);
  ck_assert_float_eq_tol(s->wingArea, 32.1f, .01f);
  ck_assert_float_eq_tol(s->ceiling, 4700.f, .01f);

  const float seconds = Test_TimeToHeight(s, 1981.f);
  Test_Report("sopwith-strutter: climbs to 1981 m in %.1f min, published 9.2 min\n", seconds / 60.f);
  ck_assert_msg(fabsf(seconds - 550.f) < 55.f, "1,981 m in %.0f s, published 550 s", seconds);
} END_TEST

/**
 * @brief The Sopwith Dolphin climbs as historyofwar publishes it, to 10,000 ft in 12 min 5 s, to within a
 * tenth, and flies its published mass, wing area and ceiling, with two Vickers and two Lewis aimed up,
 * which fire on the second trigger.
 */
START_TEST(check_Aces_SopwithDolphin) {

  const PMoveAircraft *d = Test_Aircraft("sopwith-dolphin");

  ck_assert_int_eq(d->faction, PM_FACTION_ENTENTE);
  ck_assert_float_eq_tol(d->mass, 903.f, .01f);
  ck_assert_float_eq_tol(d->wingArea, 24.4f, .01f);
  ck_assert_float_eq_tol(d->ceiling, 6400.f, .01f);

  ck_assert_int_eq(d->numGuns, 4);
  for (int32_t i = 0; i < d->numGuns; i++) {
    ck_assert_int_eq(d->gunTriggers[i], i < 2 ? 1 : 2);
  }
  ck_assert_float_eq_tol(Degrees(atan2f(d->gunDirections[2].z, d->gunDirections[2].x)), 35.f, 1.f);

  const float seconds = Test_TimeToHeight(d, 3048.f);
  Test_Report("sopwith-dolphin: climbs to 3048 m in %.1f min, published 12.1 min\n", seconds / 60.f);
  ck_assert_msg(fabsf(seconds - 725.f) < 72.f, "3,048 m in %.0f s, published 725 s", seconds);
} END_TEST

/**
 * @brief The Sopwith Pup climbs as Thetford publishes it, to 10,000 ft in 14 min, to within a tenth, and flies
 * its published speed, mass, wing area and ceiling.
 */
START_TEST(check_Aces_SopwithPup) {

  const PMoveAircraft *pup = Test_Aircraft("sopwith-pup");

  ck_assert_int_eq(pup->faction, PM_FACTION_ENTENTE);
  ck_assert_int_eq(pup->numGuns, 1);
  ck_assert_float_eq_tol(pup->mass, 556.f, .01f);
  ck_assert_float_eq_tol(pup->wingArea, 23.6f, .01f);
  ck_assert_float_eq_tol(pup->maxSpeed, 180.f / 3.6f, .1f);
  ck_assert_float_eq_tol(pup->ceiling, 5300.f, .01f);

  const float seconds = Test_TimeToHeight(pup, 3048.f);
  Test_Report("sopwith-pup: climbs to 3048 m in %.1f min, published 14 min\n", seconds / 60.f);
  ck_assert_msg(fabsf(seconds - 840.f) < 84.f, "3,048 m in %.0f s, published 840 s", seconds);
} END_TEST

/**
 * @brief The Sopwith Snipe climbs as Bruce publishes it, to 6,500 ft in 5 min 10 s, to within a tenth, on its
 * Bentley B.R.2, with its published mass, wing area and ceiling and its two Vickers.
 */
START_TEST(check_Aces_SopwithSnipe) {

  const PMoveAircraft *snipe = Test_Aircraft("sopwith-snipe");

  ck_assert_int_eq(snipe->faction, PM_FACTION_ENTENTE);
  ck_assert_int_eq(snipe->numGuns, 2);
  ck_assert_float_eq_tol(snipe->mass, 916.f, .01f);
  ck_assert_float_eq_tol(snipe->wingArea, 25.2f, .01f);
  ck_assert_float_eq_tol(snipe->ceiling, 5900.f, .01f);

  const float seconds = Test_TimeToHeight(snipe, 1981.f);
  Test_Report("sopwith-snipe: climbs to 1981 m in %.1f min, published 5.2 min\n", seconds / 60.f);
  ck_assert_msg(fabsf(seconds - 310.f) < 31.f, "1,981 m in %.0f s, published 310 s", seconds);
} END_TEST

/**
 * @brief The Staaken R.VI climbs as Haddow and Grosz publish it, to 1,000 m in 10 min and to 2,000 m in 23,
 * each to within a tenth, and flies its published mass, wing area, speed and ceiling on its four engines.
 */
START_TEST(check_Aces_StaakenR6) {

  const PMoveAircraft *r6 = Test_Aircraft("staaken-r6");

  ck_assert_int_eq(r6->faction, PM_FACTION_CENTRAL);
  ck_assert_int_eq(r6->numPropellers, 4);
  ck_assert_float_eq_tol(r6->mass, 11848.f, .01f);
  ck_assert_float_eq_tol(r6->wingArea, 332.f, .01f);
  ck_assert_float_eq_tol(r6->maxSpeed, 135.f / 3.6f, .1f);
  ck_assert_float_eq_tol(r6->ceiling, 4320.f, .01f);

  const float heights[] = { 1000.f, 2000.f }, published[] = { 600.f, 1380.f };
  for (int32_t i = 0; i < (int32_t) lengthof(heights); i++) {
    const float seconds = Test_TimeToHeight(r6, heights[i]);
    Test_Report("staaken-r6: climbs to %.0f m in %.1f min, published %.0f min\n", heights[i], seconds / 60.f,
                published[i] / 60.f);
    ck_assert_msg(fabsf(seconds - published[i]) < .1f * published[i], "%.0f m in %.0f s, published %.0f s",
                  heights[i], seconds, published[i]);
  }
} END_TEST

/**
 * @brief The Albatros D.I is its own aircraft with a model of its own, the first of the Albatros fighters, and
 * climbs as Herris publishes it: to 1,000 m in 4 min, to 2,000 m in 9 min 30 s and to 3,000 m in 15 min, to within
 * a tenth at each height. It flies its published 175 km/h, with its published mass, wing area and ceiling, a little
 * behind the D.III that followed it: slower to every height, and no higher.
 */
START_TEST(check_Aces_AlbatrosD1) {

  const PMoveAircraft *d1 = Test_Aircraft("albatros-d1"), *d3 = Test_Aircraft("albatros-d3");

  ck_assert_str_eq(Pm_AircraftModel(d1), "albatros-d1");
  ck_assert_str_eq(d1->title, "Albatros D.I");
  ck_assert_int_eq(d1->faction, PM_FACTION_CENTRAL);
  ck_assert_float_eq_tol(d1->maxSpeed, 175.f / 3.6f, .1f);
  ck_assert_float_eq_tol(d1->wingArea, 24.9f, .01f);
  ck_assert_float_eq_tol(d1->mass, 921.5f, .01f);
  ck_assert_float_eq_tol(d1->ceiling, 5180.f, 1.f);

  const struct { float altitude, seconds; } published[] = { { 1000.f, 240.f }, { 2000.f, 570.f }, { 3000.f, 900.f } };
  for (size_t i = 0; i < lengthof(published); i++) {
    const float seconds = Test_TimeToHeight(d1, published[i].altitude);
    Test_Report("albatros-d1: climbs to %.0f m in %.1f min, published %.1f min\n", published[i].altitude,
                seconds / 60.f, published[i].seconds / 60.f);
    ck_assert_msg(fabsf(seconds - published[i].seconds) < .1f * published[i].seconds, "%.0f m in %.0f s, published %.0f s",
                  published[i].altitude, seconds, published[i].seconds);
  }

  for (float altitude = 1000.f; altitude <= 5000.f; altitude += 1000.f) {
    const float seconds = Test_TimeToHeight(d1, altitude), d3Seconds = Test_TimeToHeight(d3, altitude);
    Test_Report("albatros-d1: climbs to %.0f m in %.1f min, the D.III in %.1f min\n", altitude, seconds / 60.f,
                d3Seconds / 60.f);
    ck_assert_msg(seconds > d3Seconds, "%.0f m in %.0f s, the D.III in %.0f s", altitude, seconds, d3Seconds);
  }

  ck_assert_float_le(d1->maxSpeed, d3->maxSpeed);
  ck_assert_float_le(d1->ceiling, d3->ceiling);
  ck_assert_int_eq(d1->numGuns, 2);
} END_TEST

/**
 * @brief The Albatros C.III is an armed two-seater with a model of its own: its pilot has a synchronised
 * Spandau, and its observer a Parabellum on a ring, which covers the rear quarter and its sides above the horizon, and not the nose. It carries its
 * published 91 kg of bombs, and flies its published loaded mass, wing area, 140 km/h and ceiling, climbing to
 * 1,000 m in 9 min and to 2,000 m in 22 min, to within a tenth: a good deal slower than the Albatros D.I, whose
 * engine it shares.
 */
START_TEST(check_Aces_AlbatrosC3) {

  const PMoveAircraft *c3 = Test_Aircraft("albatros-c3"), *d1 = Test_Aircraft("albatros-d1");

  ck_assert_str_eq(Pm_AircraftModel(c3), "albatros-c3");
  ck_assert_str_eq(c3->title, "Albatros C.III");
  ck_assert_int_eq(c3->faction, PM_FACTION_CENTRAL);
  ck_assert_int_eq(c3->crew, 2);
  ck_assert_float_eq_tol(c3->maxSpeed, 140.f / 3.6f, .1f);
  ck_assert_float_eq_tol(c3->wingArea, 36.91f, .01f);
  ck_assert_float_eq_tol(c3->mass, 1343.f, .01f);
  ck_assert_float_eq_tol(c3->ceiling, 3350.f, 1.f);
  ck_assert_ptr_eq(c3->powerplant, d1->powerplant);

  // the pilot's Spandau and the observer's Parabellum, which fires aft and to the sides, and up, over its own tail
  ck_assert_int_eq(c3->numGuns, 1);
  ck_assert_int_eq(c3->numMounts, 1);
  ck_assert_float_ge(c3->mounts[0].bearingMin, 60.f);
  ck_assert_float_eq(c3->mounts[0].bearingMax, 180.f);
  ck_assert_float_lt(c3->mounts[0].elevationMin, 15.f);
  ck_assert_float_gt(c3->mounts[0].elevationMax, 60.f);

  // the observer sits behind the pilot, and the ring's muzzle is above his seat
  ck_assert_int_eq(c3->numSeats, 2);
  ck_assert_float_lt(c3->seats[1].origin.x, c3->seats[0].origin.x);
  ck_assert_float_lt(fabsf(c3->mounts[0].gun.x - c3->seats[1].origin.x), .3f);

  const struct { float altitude, seconds; } published[] = { { 1000.f, 540.f }, { 2000.f, 1320.f } };
  for (size_t i = 0; i < lengthof(published); i++) {
    const float seconds = Test_TimeToHeight(c3, published[i].altitude);
    Test_Report("albatros-c3: climbs to %.0f m in %.1f min, published %.1f min\n", published[i].altitude,
                seconds / 60.f, published[i].seconds / 60.f);
    ck_assert_msg(fabsf(seconds - published[i].seconds) < .1f * published[i].seconds, "%.0f m in %.0f s, published %.0f s",
                  published[i].altitude, seconds, published[i].seconds);
  }

  for (float altitude = 1000.f; altitude <= 3000.f; altitude += 1000.f) {
    const float seconds = Test_TimeToHeight(c3, altitude), d1Seconds = Test_TimeToHeight(d1, altitude);
    Test_Report("albatros-c3: climbs to %.0f m in %.1f min, the D.I in %.1f min\n", altitude, seconds / 60.f,
                d1Seconds / 60.f);
    ck_assert_msg(seconds > 1.5f * d1Seconds, "%.0f m in %.0f s, the D.I in %.0f s", altitude, seconds, d1Seconds);
  }

  ck_assert_float_lt(c3->maxSpeed, d1->maxSpeed);
  ck_assert_float_lt(c3->ceiling, d1->ceiling);
} END_TEST

/**
 * @brief The Albatros D.III and the Pfalz D.III climb with the Nieuport 17 and the SPAD VII that they
 * were flown against: to 1,000 m and to 3,000 m within a tenth of the slower one's time.
 */
START_TEST(check_Aces_AlbatrosAndPfalz) {

  const PMoveAircraft *n17 = Test_Aircraft("nieuport-17"), *spad = Test_Aircraft("spad-s7");
  const PMoveAircraft *german[] = { Test_Aircraft("albatros-d3"), Test_Aircraft("pfalz-d3") };

  for (size_t i = 0; i < lengthof(german); i++) {
    for (float altitude = 1000.f; altitude <= 3000.f; altitude += 2000.f) {
      const float seconds = Test_TimeToHeight(german[i], altitude);
      const float slower = Maxf(Test_TimeToHeight(n17, altitude), Test_TimeToHeight(spad, altitude));
      Test_Report("%s: climbs to %.0f m in %.2f min, the slower of the N17 and SPAD VII in %.2f min\n",
                  german[i]->name, altitude, seconds / 60.f, slower / 60.f);
      ck_assert_msg(seconds < 1.1f * slower, "%s: %.0f m in %.0f s, the slower of the N17 and SPAD VII in %.0f s",
                    german[i]->name, altitude, seconds, slower);
    }
  }
} END_TEST

/**
 * @brief The Bristol Scout C, an Entente scout of 1915 and 1916 with a model of its own, climbs to
 * 10,000 ft in its published 18 min 30 s (Barnes, for the Scout D with the same 80 hp Le Rhone), and
 * is slower to every height than the Nieuport 11 of the same engine, which its larger wing carries
 * more weight than. The Scout D, on its model with the 100 hp Monosoupape, flies its published
 * 104 mph, and climbs faster than the C to every height, its airframe's induced drag and its engine's
 * loss of power with height within a twentieth of the C's.
 */
START_TEST(check_Aces_BristolScout) {

  const PMoveAircraft *scout = Test_Aircraft("bristol-scout"), *n11 = Test_Aircraft("nieuport-11");
  const PMoveAircraft *d = Test_Aircraft("bristol-scout-d");

  ck_assert_str_eq(Pm_AircraftModel(scout), "bristol-scout");
  ck_assert_str_eq(scout->title, "Bristol Scout C");
  ck_assert_int_eq(scout->faction, PM_FACTION_ENTENTE);

  ck_assert_str_eq(Pm_AircraftModel(d), "bristol-scout");
  ck_assert_str_eq(d->title, "Bristol Scout D");
  ck_assert_int_eq(d->faction, PM_FACTION_ENTENTE);
  ck_assert_float_eq_tol(d->maxSpeed, 104.f * 0.44704f, .1f);
  ck_assert_float_eq_tol(d->dragInduced, scout->dragInduced, .05f * scout->dragInduced);
  ck_assert_float_eq_tol(d->powerLapse, scout->powerLapse, .05f * scout->powerLapse);

  for (float altitude = 1000.f; altitude <= 5000.f; altitude += 1000.f) {
    const float seconds = Test_TimeToHeight(d, altitude), cSeconds = Test_TimeToHeight(scout, altitude);
    Test_Report("bristol-scout-d: climbs to %.0f m in %.1f min, the Scout C in %.1f min\n", altitude,
                seconds / 60.f, cSeconds / 60.f);
    ck_assert_msg(seconds < cSeconds, "%.0f m in %.0f s, the Scout C in %.0f s", altitude, seconds, cSeconds);
  }

  const float to10000ft = Test_TimeToHeight(scout, 3048.f);
  Test_Report("bristol-scout: climbs to 5,000 ft in %.1f min, to 10,000 ft in %.1f min, to 15,000 ft in %.1f min\n",
              Test_TimeToHeight(scout, 1524.f) / 60.f, to10000ft / 60.f, Test_TimeToHeight(scout, 4572.f) / 60.f);
  ck_assert_msg(to10000ft > 1050.f && to10000ft < 1130.f, "10,000 ft in %.0f s", to10000ft);

  for (float altitude = 1000.f; altitude <= 4000.f; altitude += 1000.f) {
    const float seconds = Test_TimeToHeight(scout, altitude), n11Seconds = Test_TimeToHeight(n11, altitude);
    Test_Report("bristol-scout: climbs to %.0f m in %.1f min, the Nieuport 11 in %.1f min\n", altitude,
                seconds / 60.f, n11Seconds / 60.f);
    ck_assert_msg(seconds > n11Seconds, "%.0f m in %.0f s, the Nieuport 11 in %.0f s", altitude, seconds, n11Seconds);
  }
} END_TEST

/**
 * @brief The R.A.F. B.E.12, an Entente single-seater of 1916 with a model of its own, flies its
 * published 102 mph at sea level (Wikipedia, Bruce) at its published 2,352 lb, and climbs as its
 * published times: to 3,000 ft in 6 min and to 6,000 ft in 14 min (historyofwar.org), and to 5,000 ft
 * in 11 min (Wikipedia). Its service ceiling is 12,500 ft. It is slower to every height than the
 * S.E.5a, which replaced it in the single-seat role, and its RAF 4a is geared down, 0.5 to 1.
 */
START_TEST(check_Aces_RafBE12) {

  const PMoveAircraft *be12 = Test_Aircraft("raf-be12"), *se5a = Test_Aircraft("raf-se5a");

  ck_assert_str_eq(Pm_AircraftModel(be12), "raf-be12");
  ck_assert_str_eq(be12->title, "R.A.F. B.E.12");
  ck_assert_int_eq(be12->faction, PM_FACTION_ENTENTE);
  ck_assert_str_eq(be12->powerplant->title, "R.A.F. 4a");
  ck_assert_float_eq(be12->powerplant->reduction, .5f);

  ck_assert_float_eq_tol(be12->maxSpeed, 102.f * 0.44704f, .1f);
  ck_assert_float_eq_tol(be12->mass, 2352.f * 0.45359f, 1.f);
  ck_assert_float_eq_tol(be12->wingArea, 371.f * 0.092903f, .1f);
  ck_assert_float_eq_tol(be12->ceiling, 12500.f * 0.3048f, 20.f);

  const float to3000ft = Test_TimeToHeight(be12, 914.f), to5000ft = Test_TimeToHeight(be12, 1524.f);
  const float to6000ft = Test_TimeToHeight(be12, 1829.f);
  Test_Report("raf-be12: climbs to 3,000 ft in %.2f min, to 5,000 ft in %.2f min, to 6,000 ft in %.2f min\n",
              to3000ft / 60.f, to5000ft / 60.f, to6000ft / 60.f);

  ck_assert_msg(to3000ft > 330.f && to3000ft < 400.f, "3,000 ft in %.0f s", to3000ft);
  ck_assert_msg(to5000ft > 600.f && to5000ft < 720.f, "5,000 ft in %.0f s", to5000ft);
  ck_assert_msg(to6000ft > 780.f && to6000ft < 900.f, "6,000 ft in %.0f s", to6000ft);

  for (float altitude = 1000.f; altitude <= 3000.f; altitude += 1000.f) {
    ck_assert_float_gt(Test_TimeToHeight(be12, altitude), Test_TimeToHeight(se5a, altitude));
  }
  ck_assert_float_lt(be12->maxSpeed, se5a->maxSpeed);
} END_TEST

/**
 * @brief The S.E.5a climbs as the 200 hp Hispano's published figures: to 6,500 ft in 6 min, and to
 * 10,000 ft in 10 min 20 s to 11 min 20 s (Bruce). The Fokker D.VII climbs to 3,000 m within its
 * published 12 min to 13 min 48 s, with the Albatros D.Va that it replaced.
 */
START_TEST(check_Aces_SE5aAndD7) {

  const PMoveAircraft *se5a = Test_Aircraft("raf-se5a"), *d7 = Test_Aircraft("fokker-d7"), *d5 = Test_Aircraft("albatros-d5");

  const float to6500 = Test_TimeToHeight(se5a, 1981.f), to10000 = Test_TimeToHeight(se5a, 3048.f);
  Test_Report("raf-se5a: climbs to 6,500 ft in %.2f min and to 10,000 ft in %.2f min\n", to6500 / 60.f, to10000 / 60.f);

  ck_assert_msg(to6500 > 345.f && to6500 < 390.f, "6,500 ft in %.0f s", to6500);
  ck_assert_msg(to10000 > 620.f && to10000 < 680.f, "10,000 ft in %.0f s", to10000);

  const float to3000 = Test_TimeToHeight(d7, 3000.f), d5To3000 = Test_TimeToHeight(d5, 3000.f);
  Test_Report("fokker-d7: climbs to 3,000 m in %.2f min, the D.Va in %.2f min\n", to3000 / 60.f, d5To3000 / 60.f);

  ck_assert_msg(to3000 > 700.f && to3000 < 828.f, "3,000 m in %.0f s", to3000);
  ck_assert_msg(to3000 < 1.05f * d5To3000, "3,000 m in %.0f s, the D.Va in %.0f s", to3000, d5To3000);
  ck_assert_float_gt(d7->ceiling, d5->ceiling);
} END_TEST

/**
 * @brief The Nieuport 28 climbs to 3,000 m within the published range, from 7 min 53 s (aircraftinvestigation.info)
 * to 11 min 30 s (Bowers), and it climbs faster than the Camel, which it was flown against, at every height.
 */
START_TEST(check_Aces_NieuportD28) {

  const PMoveAircraft *n28 = Test_Aircraft("nieuport-28"), *camel = Test_Aircraft("sopwith-camel");

  for (float altitude = 1000.f; altitude <= 3000.f; altitude += 1000.f) {
    const float seconds = Test_TimeToHeight(n28, altitude), camelSeconds = Test_TimeToHeight(camel, altitude);
    Test_Report("nieuport-28: climbs to %.0f m in %.2f min, the Camel in %.2f min\n", altitude,
                seconds / 60.f, camelSeconds / 60.f);
    ck_assert_msg(seconds < camelSeconds, "%.0f m in %.0f s, the Camel in %.0f s", altitude, seconds, camelSeconds);
  }

  const float to3000 = Test_TimeToHeight(n28, 3000.f) / 60.f;
  ck_assert_msg(to3000 > 7.9f && to3000 < 11.5f, "3,000 m in %.2f min", to3000);
} END_TEST

/**
 * @brief The Halberstadt D.III climbs to its published heights in their published times, 1,000 m in
 * 4 min, 2,000 m in 9 and 3,000 m in 15, each within a tenth; and it is the slower of the autumn of
 * 1916's two German fighters, with one gun to the Albatros D.III's two, but the lighter loaded.
 */
START_TEST(check_Aces_HalberstadtD3) {

  const PMoveAircraft *h = Test_Aircraft("halberstadt-d3"), *d3 = Test_Aircraft("albatros-d3");

  ck_assert_str_eq(Pm_AircraftModel(h), "halberstadt-d3");
  ck_assert_str_eq(h->title, "Halberstadt D.III");
  ck_assert_int_eq(h->faction, PM_FACTION_CENTRAL);
  ck_assert_int_eq(h->numGuns, 1);
  ck_assert(h->autoMixture);

  const float published[][2] = { { 1000.f, 240.f }, { 2000.f, 540.f }, { 3000.f, 900.f } };
  for (size_t i = 0; i < lengthof(published); i++) {
    const float seconds = Test_TimeToHeight(h, published[i][0]);
    Test_Report("halberstadt-d3: climbs to %.0f m in %.1f min, published %.1f min\n", published[i][0],
                seconds / 60.f, published[i][1] / 60.f);
    ck_assert_msg(fabsf(seconds - published[i][1]) < 0.1f * published[i][1], "%.0f m in %.0f s, published %.0f s",
                  published[i][0], seconds, published[i][1]);
  }

  ck_assert_float_lt(h->maxSpeed, d3->maxSpeed);
  ck_assert_float_lt(h->mass, d3->mass);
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

    // it delivers more power than the Mercedes at every height that the D.VII climbs to, though each
    // loses its own share of its power to the thinning air, as their ceilings have it
    if (altitude <= d7->ceiling) {
      ck_assert_float_gt(output * d7f->power, Pm_EngineOutput(d7, &mercedes, altitude, 1.f) * d7->power);
    }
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
  Test_Report("fokker-d7f: climbs %.2f m/s at sea level, %.2f m/s with its altitude throttle open\n", proper, early);
  ck_assert_float_gt(proper, early + 1.f);

  const float right = Test_ClimbAt(d7f, 3000.f, open), shut = Test_ClimbAt(d7f, 3000.f, closed);
  Test_Report("fokker-d7f: climbs %.2f m/s at 3000 m open, %.2f m/s closed\n", right, shut);
  ck_assert_float_gt(right, shut);
} END_TEST

/**
 * @return The engine's speed after it turns for the seconds at the airspeed, at full throttle, as
 * the game runs it, its magnetos as given and the pilot holding the buttons.
 */
static float Test_Spool(const PMoveAircraft *a, float rpm, bool magnetos, uint8_t buttons, float speed, float seconds) {

  const PMoveControls controls = { .throttle = 1.f, .mixture = Pm_IdealMixture(a, 0.f) };
  const bool running = Pm_Ignition(a, magnetos, buttons);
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
    rpm = Test_Spool(a, rpm, true, 0, a->maxSpeed, TEST_MSEC / 1000.f);
    seconds += TEST_MSEC / 1000.f;
  }

  return seconds;
}

/**
 * @brief A computer pilot's controls move across their travel in the time that a hand takes, whatever it asks for, and no further
 * than it asks: a full roll asked in a single frame is a third of a second of aileron, and a small one is made in one frame.
 */
START_TEST(check_Aces_SlewControls) {

  const float dt = TEST_MSEC / 1000.f;

  PMoveControls has = { 0 };

  // full left aileron, asked at once, arrives in 0.3 s for the whole of its travel from the other end
  has.aileron = 1.f;
  float seconds = 0.f;
  while (has.aileron > -1.f && seconds < 2.f) {
    PMoveControls asks = { .aileron = -1.f };
    Pm_SlewControls(&asks, &has, dt);
    ck_assert_float_ge(has.aileron - asks.aileron, 0.f);
    ck_assert_float_le(has.aileron - asks.aileron, 2.f * dt / PM_STICK_TRAVEL_AILERON + .0001f);
    has.aileron = asks.aileron;
    seconds += dt;
  }
  ck_assert_float_eq_tol(seconds, PM_STICK_TRAVEL_AILERON, 2.f * dt);

  // a small movement is made at once, and in the other axes alike
  PMoveControls small = { .elevator = .03f, .rudder = -.02f, .aileron = .01f };
  PMoveControls now = { 0 };
  Pm_SlewControls(&small, &now, dt);
  ck_assert_float_eq(small.elevator, .03f);
  ck_assert_float_eq(small.rudder, -.02f);
  ck_assert_float_eq(small.aileron, .01f);

  // and the engine's levers are not the hand's to slew
  PMoveControls levers = { .throttle = 1.f, .mixture = .7f };
  Pm_SlewControls(&levers, &now, dt);
  ck_assert_float_eq(levers.throttle, 1.f);
  ck_assert_float_eq(levers.mixture, .7f);
} END_TEST

/**
 * @brief An engine that is stopped, with its ignition cut, stands still in a breeze and is turned over by the air from a
 * speed on, which is much below its aircraft's maximum, and as fast as the air drives it in a dive: it does at its maximum
 * speed what it always has, and at three times that, as a dive at 300 mph is to a Camel, it turns faster than its rated speed. One that
 * runs down on the ground stops, and one that is standing, caught, runs up again.
 */
START_TEST(check_Aces_Windmill) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_float_eq(0.f, Pm_EngineRpm(a, false, 0.f, 0.f));

    // a breeze, which a light wind on the ground is, leaves it still
    ck_assert_float_eq(0.f, Pm_EngineRpm(a, false, 0.f, .08f * a->maxSpeed));
    ck_assert_float_eq(0.f, Test_Spool(a, 0.f, false, 0, .08f * a->maxSpeed, 120.f));

    // the air turns it over from a speed that is the greater the more it must overcome
    float breakaway = 0.f;
    float last = 0.f;
    for (float air = .01f; air < 4.f; air += .01f) {
      const float rpm = Pm_EngineRpm(a, false, 0.f, air * a->maxSpeed);
      ck_assert_msg(rpm >= last - .01f, "%s windmills slower at %.2f of its maximum speed than slower: %.0f, %.0f", a->name, air, rpm, last);
      if (rpm > 0.f && breakaway == 0.f) {
        breakaway = air;
      }
      last = rpm;
    }

    Test_Report("windmill, %s: turned over by the air from %.2f of its maximum speed, %.0f rpm at it, %.0f at twice, %.0f at three times\n", a->name,
                breakaway, Pm_EngineRpm(a, false, 0.f, a->maxSpeed), Pm_EngineRpm(a, false, 0.f, 2.f * a->maxSpeed),
                Pm_EngineRpm(a, false, 0.f, 3.f * a->maxSpeed));

    ck_assert_float_ge(breakaway, .1f);
    ck_assert_float_le(breakaway, .25f);

    ck_assert_float_eq_tol(Pm_EngineRpm(a, false, 0.f, a->maxSpeed), PM_RPM_WINDMILL * a->rpm, .01f * a->rpm);
    ck_assert_float_gt(Pm_EngineRpm(a, false, 0.f, 3.f * a->maxSpeed), .8f * a->rpm);
    ck_assert_float_gt(Pm_EngineRpm(a, false, 0.f, 4.f * a->maxSpeed), a->rpm);

    // a stopped propeller that the air turns over, comes to it
    const float half = Pm_EngineRpm(a, false, 0.f, .5f * a->maxSpeed);
    ck_assert_float_gt(half, 0.f);
    ck_assert_float_eq_tol(Test_Spool(a, 0.f, false, 0, .5f * a->maxSpeed, 120.f), half, .05f * a->rpm);

    // running down on the ground, an engine whose ignition is cut stops, and the faster the more it turns
    float rpm = a->rpm;
    float seconds = 0.f;
    while (rpm > 0.f && seconds < 120.f) {
      const float next = Test_Spool(a, rpm, false, 0, 0.f, TEST_MSEC / 1000.f);
      ck_assert_float_le(next, rpm);
      rpm = next;
      seconds += TEST_MSEC / 1000.f;
    }
    ck_assert_msg(rpm == 0.f, "%s still turns at %.0f rpm, its ignition cut 120 s", a->name, rpm);

    // and a stopped engine, its magnetos on, catches
    const float caught = Test_Spool(a, 0.f, true, 0, 0.f, 10.f);
    ck_assert_msg(caught > .8f * Pm_EngineRpm(a, true, 1.f, 0.f), "%s turns at %.0f rpm, caught from stopped", a->name, caught);
  }
} END_TEST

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

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->engine != PM_ENGINE_ROTARY) {
      continue;
    }

    const float floor = Pm_EngineRpm(a, false, 0.f, a->maxSpeed);

    const float half = Test_Spool(a, a->rpm, true, BUTTON_BLIP, a->maxSpeed, .5f);
    const float two = Test_Spool(a, a->rpm, true, BUTTON_BLIP, a->maxSpeed, 2.f);
    const float held = Test_Spool(a, a->rpm, true, BUTTON_BLIP, a->maxSpeed, 30.f);
    const float stopped = Test_Spool(a, Pm_EngineRpm(a, true, 0.f, 0.f), true, BUTTON_BLIP, 0.f, 10.f);

    const float standing = Pm_EngineRpm(a, true, 1.f, 0.f);
    const float cut = Test_Spool(a, standing, true, BUTTON_BLIP, 0.f, .4f);
    const float caught = Test_Spool(a, cut, true, 0, 0.f, .6f);
    const float fall = (standing - cut) / .4f, rise = (caught - cut) / .6f;

    Test_Report("blip, %s: %.0f rpm, %.0f after 0.5 s, back in %.2f s; %.0f after 2 s, back in %.2f s; windmills at %.0f; held, %.0f, back in %.2f s\n",
           a->name, a->rpm, half, Test_Recovery(a, half), two, Test_Recovery(a, two), floor, held, Test_Recovery(a, held));
    Test_Report("blip, %s, standing: %.0f rpm, falls %.0f rpm/s over 0.4 s, catches %.0f rpm/s over 0.6 s\n", a->name, standing, fall, rise);

    ck_assert_msg(half > .75f * a->rpm && half < .95f * a->rpm, "%s turns at %.0f rpm, blipped 0.5 s", a->name, half);
    ck_assert_msg(two > floor + .15f * a->rpm && two < .75f * a->rpm, "%s turns at %.0f rpm, blipped 2 s", a->name, two);
    ck_assert_msg(held > 0.f && fabsf(held - floor) < .05f * a->rpm, "%s turns at %.0f rpm, held, windmilling at %.0f", a->name, held, floor);
    ck_assert_msg(Test_Recovery(a, held) < 4.f, "%s does not spool up again", a->name);
    ck_assert_msg(stopped == 0.f, "%s turns at %.0f rpm, blipped on the ground", a->name, stopped);
    ck_assert_msg(standing > .82f * a->rpm && standing < .95f * a->rpm, "%s runs up to %.0f rpm standing", a->name, standing);
    ck_assert_msg(fall > 310.f && fall < 470.f, "%s falls %.0f rpm/s, blipped standing", a->name, fall);
    ck_assert_msg(rise > 190.f && rise < 340.f, "%s catches %.0f rpm/s, standing", a->name, rise);
  }
} END_TEST

/**
 * @brief The thrust and the gyroscopic pull follow the engine's speed, not the throttle: an engine
 * that has fallen behind its throttle, as after a blip, delivers less, and delivers its full output
 * again as it catches.
 */
START_TEST(check_Aces_ThrustFollowsRpm) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    const float speed = .6f * a->maxSpeed;

    for (float output = 0.f; output <= 1.f; output += .25f) {
      const float rpm = Pm_EngineRpm(a, true, output, speed);
      ck_assert_msg(fabsf(Pm_OutputAtRpm(a, rpm, speed) - output) < .001f, "%s: the speed %.0f does not settle at %.2f", a->name, rpm, output);
    }

    Test_Flight whole, lagging;
    Test_Launch(&whole, i, speed, 0.f, 500.f);
    Test_Launch(&lagging, i, speed, 0.f, 500.f);

    // a blipped engine, at idle, its throttle open
    lagging.stats[STAT_ENGINE_RPM] = (int16_t) lroundf(Pm_EngineRpm(a, true, 0.f, speed));
    lagging.rpm = lagging.stats[STAT_ENGINE_RPM];

    for (int32_t j = 0; j < 10; j++) {
      Test_Step(&whole);
      Test_Step(&lagging);
    }

    ck_assert_msg(Test_Speed(&whole) > Test_Speed(&lagging) + .001f, "%s: thrust does not follow its engine's speed", a->name);

    // and it recovers, as the engine's speed does
    for (int32_t j = 0; j < 4000 / TEST_MSEC; j++) {
      Test_Step(&whole);
      Test_Step(&lagging);
    }

    ck_assert_float_eq_tol(lagging.rpm, whole.rpm, .02f * a->rpm);

    if (a->engine == PM_ENGINE_ROTARY) {
      ck_assert_float_lt(fabsf(Pm_EngineGyro(a, Pm_EngineRpm(a, true, 0.f, speed))), fabsf(Pm_EngineGyro(a, Pm_EngineRpm(a, true, 1.f, speed))));
    }
  }
} END_TEST

/**
 * @brief An engine's ignition cut at its aircraft's maximum speed, a rotary, its cylinders spinning
 * with its propeller, keeps more of its speed than the inline nearest it in power, as it does cut
 * standing at full throttle, and on the ground takes longer to stop.
 */
START_TEST(check_Aces_RotaryInertia) {

  Test_ForEachAeroplane(i) {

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

    const float kept = Test_Spool(rotary, rotary->rpm, false, 0, rotary->maxSpeed, .5f) / rotary->rpm;
    const float nearestKept = Test_Spool(nearest, nearest->rpm, false, 0, nearest->maxSpeed, .5f) / nearest->rpm;

    float running = Pm_EngineRpm(rotary, true, 0.f, 0.f), nearestRunning = Pm_EngineRpm(nearest, true, 0.f, 0.f);
    float seconds = 0.f, nearestSeconds = 0.f;
    while (running > 0.f && seconds < 30.f) {
      running = Test_Spool(rotary, running, false, 0, 0.f, TEST_MSEC / 1000.f);
      seconds += TEST_MSEC / 1000.f;
    }
    while (nearestRunning > 0.f && nearestSeconds < 30.f) {
      nearestRunning = Test_Spool(nearest, nearestRunning, false, 0, 0.f, TEST_MSEC / 1000.f);
      nearestSeconds += TEST_MSEC / 1000.f;
    }

    const float standing = Pm_EngineRpm(rotary, true, 1.f, 0.f), nearestStanding = Pm_EngineRpm(nearest, true, 1.f, 0.f);
    const float keptStanding = Test_Spool(rotary, standing, false, 0, 0.f, .4f) / standing;
    const float nearestKeptStanding = Test_Spool(nearest, nearestStanding, false, 0, 0.f, .4f) / nearestStanding;

    Test_Report("cut, %s: keeps %.0f%% in 0.5 s, %.0f%% in 0.4 s standing, stops from idle in %.1f s; %s: %.0f%%, %.0f%%, %.1f s\n",
           rotary->name, 100.f * kept, 100.f * keptStanding, seconds,
           nearest->name, 100.f * nearestKept, 100.f * nearestKeptStanding, nearestSeconds);

    ck_assert_msg(kept > nearestKept, "%s keeps %.2f of its speed, %s %.2f", rotary->name, kept, nearest->name, nearestKept);
    ck_assert_msg(keptStanding > nearestKeptStanding, "%s keeps %.2f of its speed standing, %s %.2f", rotary->name, keptStanding, nearest->name, nearestKeptStanding);
    ck_assert_msg(seconds > nearestSeconds, "%s stops in %.1f s, %s in %.1f s", rotary->name, seconds, nearest->name, nearestSeconds);
  }
} END_TEST

/**
 * @brief Held inverted at full power, each engine is starved of its fuel by the negative g: it falters
 * after two seconds or more and stops within several, an inline's float chamber sooner than a rotary's pipe,
 * and windmills; rolled upright, at positive g again, it catches within a couple of seconds and gives
 * its full power again. A second and a half inverted, a roll through it, does nothing to it.
 */
START_TEST(check_Aces_InvertedStarves) {

  float stopped[2] = { 0.f, 0.f };

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, .8f * a->maxSpeed, 0.f, 3000.f);
    t.pm.s.viewAngles.z = 180.f;
    t.controls.throttle = 1.f;
    t.trim = -.3f;

    float briefly = 1.f, falters = 0.f, stops = 0.f;
    for (int32_t j = 1; j <= 12 * 1000 / TEST_MSEC; j++) {
      Test_HoldInverted(&t, 3000.f);
      Test_Step(&t);

      const float seconds = j * TEST_MSEC / 1000.f, power = t.stats[STAT_ENGINE_POWER] / 1000.f;
      if (seconds <= 1.5f) {
        briefly = Minf(briefly, power);
      }
      if (!falters && power < 1.f) {
        falters = seconds;
      }
      if (!stops && power <= 0.f) {
        stops = seconds;
      }
    }

    const float windmilling = t.rpm;

    if (!strcmp(a->name, "raf-se5a")) {
      stopped[0] = stops;
    } else if (!strcmp(a->name, "sopwith-camel")) {
      stopped[1] = stops;
    }

    t.pm.s.viewAngles.z = 0.f;
    t.pm.s.angularVelocity = Vec3_Zero();
    t.trim = 0.f;

    const float altitude = t.pm.s.origin.z;
    float catches = 0.f, recovers = 0.f;
    for (int32_t j = 1; j <= 6 * 1000 / TEST_MSEC && !recovers; j++) {
      Test_HoldAltitude(&t, altitude);
      Test_Step(&t);

      const float seconds = j * TEST_MSEC / 1000.f, power = t.stats[STAT_ENGINE_POWER] / 1000.f;
      if (!catches && power > 0.f) {
        catches = seconds;
      }
      if (!recovers && power >= 1.f) {
        recovers = seconds;
      }
    }

    Test_Report("%s: held inverted, its engine falters in %.1f s and stops in %.1f s, windmilling at %.0f rpm of %.0f; upright again, it catches in %.1f s, its full power in %.1f s\n",
                a->name, falters, stops, windmilling, a->rpm, catches, recovers);

    ck_assert_float_eq(briefly, 1.f);
    ck_assert_msg(falters > 1.5f && falters < stops, "%s falters in %.1f s, inverted", a->name, falters);
    ck_assert_msg(stops > 3.f && stops < 10.f, "%s stops in %.1f s, inverted", a->name, stops);
    ck_assert_msg(windmilling < .6f * a->rpm, "%s turns at %.0f rpm, starved", a->name, windmilling);
    ck_assert_msg(catches > 0.f && catches < 2.f, "%s catches in %.1f s, upright", a->name, catches);
    ck_assert_msg(recovers > 0.f && recovers < 3.f, "%s recovers in %.1f s, upright", a->name, recovers);
  }

  // the SE5a's float chamber empties sooner than the pipe to the Camel's rotary
  ck_assert_float_lt(stopped[0], stopped[1]);
} END_TEST

/**
 * @brief A barrel roll, the stick held back as the ailerons roll the aircraft round, through inverted
 * and on, keeps a positive load factor the whole way, whichever way up it is, and so its engine fed:
 * what starves an engine is negative g, not the attitude.
 */
START_TEST(check_Aces_BarrelRollFeeds) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    Test_Flight t;
    Test_Launch(&t, i, .9f * a->maxSpeed, 15.f, 3000.f);
    t.controls.throttle = 1.f;
    t.controls.aileron = 1.f;
    t.controls.elevator = .3f;

    // its load factor from the moment that the stick, pulled, has loaded the wing, and its least power
    float least = FLT_MAX, power = 1.f, rolled = 0.f;
    for (int32_t j = 0; j < 15 * 1000 / TEST_MSEC && fabsf(rolled) < 720.f; j++) {
      const Vec3 previous = t.pm.s.velocity;
      Test_Step(&t);
      if (j * TEST_MSEC > 500) {
        least = Minf(least, Test_LoadFactor(&t, previous));
      }
      power = Minf(power, t.stats[STAT_ENGINE_POWER] / 1000.f);
      rolled += Degrees(t.pm.s.angularVelocity.z) * TEST_MSEC / 1000.f;
    }

    Test_Report("%s: barrel rolls %.0f degrees, pulling %.1f g at least, its engine at %.2f of its power at least\n", a->name, rolled, least, power);

    ck_assert_msg(fabsf(rolled) > 180.f, "%s rolls %.0f degrees, never inverted", a->name, rolled);
    ck_assert_float_gt(least, 0.f);
    ck_assert_float_eq(power, 1.f);
  }
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddEngineTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_InvertedStarves);
  tcase_add_test(tcase, check_Aces_BarrelRollFeeds);

  tcase_add_test(tcase, check_Aces_Controls);
  tcase_add_test(tcase, check_Aces_EngineCatches);
  tcase_add_test(tcase, check_Aces_MixtureExcess);
  tcase_add_test(tcase, check_Aces_SlipstreamSwirl);
  tcase_add_test(tcase, check_Aces_Exhaust);
  tcase_add_test(tcase, check_Aces_AutoMixtureAircraft);
  tcase_add_test(tcase, check_Aces_AutoMixtureRuns);
  tcase_add_test(tcase, check_Aces_FokkerD7F);
  tcase_add_test(tcase, check_Aces_AlbatrosD3);
  tcase_add_test(tcase, check_Aces_RumplerC4);
  tcase_add_test(tcase, check_Aces_AegG4);
  tcase_add_test(tcase, check_Aces_StaakenR6);
  tcase_add_test(tcase, check_Aces_SopwithStrutter);
  tcase_add_test(tcase, check_Aces_SopwithDolphin);
  tcase_add_test(tcase, check_Aces_SopwithPup);
  tcase_add_test(tcase, check_Aces_SopwithSnipe);
  tcase_add_test(tcase, check_Aces_AlbatrosD1);
  tcase_add_test(tcase, check_Aces_AlbatrosC3);
  tcase_add_test(tcase, check_Aces_AlbatrosAndPfalz);
  tcase_add_test(tcase, check_Aces_BristolScout);
  tcase_add_test(tcase, check_Aces_RafBE12);
  tcase_add_test(tcase, check_Aces_SE5aAndD7);
  tcase_add_test(tcase, check_Aces_NieuportD28);
  tcase_add_test(tcase, check_Aces_HalberstadtD3);
  tcase_add_test(tcase, check_Aces_FokkerD8);
  tcase_add_test(tcase, check_Aces_AltitudeThrottlePower);
  tcase_add_test(tcase, check_Aces_AltitudeThrottleDetonates);
  tcase_add_test(tcase, check_Aces_AltitudeThrottleClimb);
  tcase_add_test(tcase, check_Aces_EngineOverspeeds);
  tcase_add_test(tcase, check_Aces_WoundedPilot);
  tcase_add_test(tcase, check_Aces_EngineOff);
  tcase_add_test(tcase, check_Aces_Blip);
  tcase_add_test(tcase, check_Aces_SlewControls);
  tcase_add_test(tcase, check_Aces_Windmill);
  tcase_add_test(tcase, check_Aces_BlipSpool);
  tcase_add_test(tcase, check_Aces_ThrustFollowsRpm);
  tcase_add_test(tcase, check_Aces_RotaryInertia);
}
