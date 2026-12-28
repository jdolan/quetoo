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

#include "tests_g_aces.h"

/**
 * @file
 * @brief Tests of the engine, its switches and the pilot at them, and of an airframe that flutters.
 */

/**
 * @brief A dead engine windmills with the air through its propeller, not the ground under it: a wreck that drifts
 * with a gale turns down, and one that falls through still air at the same ground speed turns up.
 */
START_TEST(wreck_windmills_with_the_air)
  {
    const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("sopwith-camel"));
    const Vec3 gale = MakeVec3(30.f, 0.f, 0.f);

    float drifting = 0.f, falling = 0.f;
    for (int32_t i = 0; i < 400; i++) {
      drifting = G_WreckWindmill(a, drifting, gale, gale, .05f);
      falling = G_WreckWindmill(a, falling, gale, Vec3_Zero(), .05f);
    }

    ck_assert_float_lt(drifting, 1.f);
    ck_assert_float_gt(falling, 100.f);
  }
END_TEST

/**
 * @brief A pilot sits at ease, and keeps a wave: his head shows where he looks, so the game gives him no
 * glances of its own.
 */
START_TEST(pilot_sits_at_ease)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->entity->s.model1 = MODEL_CLIENT;
    cl->entity->s.animation1 = ANIM_TORSO_STAND1;
    cl->entity->s.animation2 = ANIM_LEGS_JUMP1;
    cl->animation1Time = 0;
    for (int32_t m = 0; m < MAX_AIRCRAFT_MOUNTS; m++) {
      gameAircraft[0].gunners[m].health = PM_GUNNER_HEALTH;
    }

    gameLevel.time = 1000;
    G_ClientAnimation_Aces(cl);
    ck_assert(G_IsAnimation(cl, ANIM_LEGS_IDLECR));
    ck_assert(G_IsAnimation(cl, ANIM_TORSO_STAND1));

    G_SetAnimation(cl, ANIM_TORSO_GESTURE, true);
    gameLevel.time += 60000;
    G_ClientAnimation_Aces(cl);
    ck_assert(G_IsAnimation(cl, ANIM_TORSO_GESTURE));

    cl->entity->s.model1 = 0;
  }
END_TEST

/**
 * @brief A client is flying if it is connected, with an aircraft in the world that is alive and moves
 * as one: not one mid-disconnect, nor one that is dead, nor one that is spectating.
 */
START_TEST(is_flying)
  {
    GameClient *cl = &testClients[0];

    ck_assert(!G_IsFlying(cl));

    Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    ck_assert(G_IsFlying(cl));

    // a client that is leaving: in use, but with no entity left
    cl->entity = NULL;
    ck_assert(!G_IsFlying(cl));
    cl->entity = &testEntities[0];

    testEntities[0].inUse = false;
    ck_assert(!G_IsFlying(cl));
    testEntities[0].inUse = true;

    testEntities[0].dead = true;
    ck_assert(!G_IsFlying(cl));
    testEntities[0].dead = false;

    cl->ps.pmState.type = PM_SPECTATOR;
    ck_assert(!G_IsFlying(cl));
    cl->ps.pmState.type = PM_NORMAL;

    cl->inUse = false;
    ck_assert(!G_IsFlying(cl));
  }
END_TEST

/**
 * @brief A stopped engine is stopped for good: it delivers no power however the pilot works the
 * throttle and the mixture, or sets the magnetos, its propeller winds down, and it is not heard.
 */
START_TEST(engine_stopped_for_good)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    cl->inventory[AMMO_FUEL] = 1000;

    GameAircraftState *s = &gameAircraft[0];
    const PMoveAircraft *a = Pm_Aircraft(s->index);

    s->engine = s->power = 1.f;
    s->rpm = a->rpm;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);

    PMoveControls controls = { .throttle = 1.f };
    controls.mixture = Pm_IdealMixture(a, 0.f);

    G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
    ck_assert(s->power > 0.f);

    G_StopEngine(cl, s);
    ck_assert_float_eq(0.f, s->power);
    ck_assert_float_eq(0.f, s->engine);
    ck_assert_int_eq(EF_ENGINE_OUT, testEntities[0].s.effects & EF_ENGINE_STATE);

    // a swap within the settling time that a swapped engine runs on, and a pilot hard at work to
    // restart it, changes nothing
    gameLevel.time = 1000;
    s->swapTime = gameLevel.time;

    for (int32_t i = 0; i < 1000; i++) {
      G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(0.f, s->power);
      ck_assert_float_eq(0.f, s->engine);
    }

    G_WriteAircraftStats(cl);
    ck_assert_int_eq(0, cl->ps.stats[STAT_ENGINE_POWER]);
    ck_assert_int_eq(0, cl->ps.stats[STAT_ENGINE_HEALTH]);
  }
END_TEST

/**
 * @brief Negative g starves an engine of its fuel: it falters, and stops, and is told to every client
 * as a lean engine is, so that it coughs; at positive g again it catches by itself, the pilot's levers
 * as they were, and gives its full power. A light push, held, does neither, nor does a roll through
 * inverted.
 */
START_TEST(engine_starves_under_negative_g)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    cl->inventory[AMMO_FUEL] = 1000;

    GameAircraftState *s = &gameAircraft[0];
    const PMoveAircraft *a = Pm_Aircraft(s->index);

    s->engine = s->power = 1.f;
    s->rpm = a->rpm;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
    s->starved = 0.f;

    // the radiator open, as an engine that stands still at full throttle, a big one's, would otherwise heat past its
    // working temperature, and fall short of its full power for that, not for starving
    PMoveControls controls = { .throttle = 1.f, .radiator = 1.f };
    controls.mixture = Pm_IdealMixture(a, 0.f);

    // a light push, held, does nothing
    for (int32_t i = 0; i < 1000; i++) {
      G_RunEngine(cl, s, &controls, true, -.25f, G_Airspeed(cl), .01f);
    }
    ck_assert_float_eq(0.f, s->starved);
    ck_assert_float_eq(1.f, s->power);

    // nor does a second and a half inverted, a roll through it
    for (int32_t i = 0; i < 150; i++) {
      G_RunEngine(cl, s, &controls, true, -1.f, G_Airspeed(cl), .01f);
    }
    ck_assert_float_eq(1.f, s->power);

    for (int32_t i = 0; i < 200; i++) {
      G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
    }
    ck_assert_float_eq(0.f, s->starved);

    // held inverted, it falters, coughing, and stops within a few seconds
    float falters = 0.f, stops = 0.f;
    for (int32_t i = 1; i <= 800 && !stops; i++) {
      G_RunEngine(cl, s, &controls, true, -1.f, G_Airspeed(cl), .01f);
      if (!falters && s->power < 1.f) {
        falters = i * .01f;
        G_WriteAircraftStats(cl);
        ck_assert_int_gt(cl->ps.stats[STAT_ENGINE_STARVED], 0);
      }
      if (!stops && s->power <= 0.f) {
        stops = i * .01f;
      }
    }

    ck_assert(falters > 1.5f && falters < stops);
    ck_assert(stops > 3.5f && stops < 6.5f);
    ck_assert_float_eq(1.f, s->engine);

    // it is not heard firing, and runs on nothing, until the g is positive again
    for (int32_t i = 0; i < 100; i++) {
      G_RunEngine(cl, s, &controls, true, -1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(0.f, s->power);
    }

    float catches = 0.f, recovers = 0.f;
    for (int32_t i = 1; i <= 500 && !recovers; i++) {
      G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
      if (!catches && s->power > 0.f) {
        catches = i * .01f;
      }
      if (!recovers && s->power >= 1.f) {
        recovers = i * .01f;
      }
    }

    ck_assert(catches > .5f && catches < 2.f);
    ck_assert(recovers >= catches && recovers < 3.f);
    ck_assert_float_eq(1.f, s->engine);
  }
END_TEST

/**
 * @brief An engine that arrives stopped, on a field, starts only when its pilot switches its magnetos
 * on: not from their client's first commands, which carry the view's angles, whose yaw reads as an
 * open throttle, and no buttons; nor from the throttle opened with the magnetos off.
 */
START_TEST(engine_starts_by_its_magnetos)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    cl->inventory[AMMO_FUEL] = 1000;

    // the Albatros's Mercedes sets its own mixture, so no lever but the throttle stops it catching
    GameAircraftState *s = &gameAircraft[0];
    s->index = Pm_AircraftIndex("albatros-d5");
    ck_assert_int_ge(s->index, 0);

    const PMoveAircraft *a = Pm_Aircraft(s->index);
    ck_assert(a->autoMixture);

    // as a spawn on a field leaves it
    s->engine = 1.f;
    s->power = s->rpm = 0.f;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
    s->swapTime = 0;
    s->controls = (PMoveControls) { .mixture = Pm_IdealMixture(a, 0.f), .radiator = .5f };
    s->ignition = s->magnetos = false;

    // the view turned 90 degrees, which would read as the throttle wide open
    const PMoveCmd view = { .msec = 10, .angles = MakeVec3(0.f, 90.f, 0.f) };
    ck_assert_float_eq(0.f, Pm_Controls(&view).throttle);

    for (int32_t i = 0; i < 100; i++) {
      G_TakeControls(s, &view);
      G_RunEngine(cl, s, &s->controls, s->ignition, 1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(0.f, s->controls.throttle);
      ck_assert(!s->ignition);
      ck_assert_float_eq(0.f, s->power);
    }

    // the pilot opens the throttle, the magnetos off
    PMoveCmd cmd = { .msec = 10 };
    Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = Pm_IdealMixture(a, 0.f) }, &cmd);
    ck_assert(cmd.buttons & BUTTON_CONTROLS);

    for (int32_t i = 0; i < 100; i++) {
      G_TakeControls(s, &cmd);
      G_RunEngine(cl, s, &s->controls, s->ignition, 1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(1.f, s->controls.throttle);
      ck_assert_float_eq(0.f, s->power);
    }

    // and switches them on
    G_SetSwitches(cl, true, false);
    G_TakeControls(s, &cmd);
    G_RunEngine(cl, s, &s->controls, s->ignition, 1.f, G_Airspeed(cl), .01f);
    ck_assert(s->ignition);
    ck_assert(s->power > 0.f);
  }
END_TEST

/**
 * @return The temperature, in degrees, that the aircraft's engine settles to at the altitude at full
 * throttle, flying at its climbing speed, the mixture ideal, and the radiator worked as a bot works it.
 */
static float Test_EngineTemperature(int32_t index, float altitude) {

  GameClient *cl = Test_Client(0, NULL, NULL);
  cl->ps.pmState.type = PM_NORMAL;
  cl->inventory[AMMO_FUEL] = 30000;

  GameAircraftState *s = &gameAircraft[0];
  s->index = index;
  const PMoveAircraft *a = Pm_Aircraft(index);

  s->engine = s->power = 1.f;
  s->rpm = a->rpm;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);

  testEntities[0].s.origin = MakeVec3(0.f, 0.f, altitude);
  testEntities[0].velocity = MakeVec3(Pm_ClimbSpeed(a, altitude), 0.f, 0.f);

  const float middle = .5f * (a->temperatureMin + a->temperatureMax);
  const float range = a->temperatureMax - a->temperatureMin;

  for (int32_t i = 0; i < 6000; i++) {
    const PMoveControls controls = {
      .throttle = 1.f,
      .mixture = Pm_IdealMixture(a, altitude),
      .radiator = Clampf(.5f + 2.f * (s->temperature - middle) / range, 0.f, 1.f),
    };
    G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .1f);
    s->engine = 1.f;
  }

  return s->temperature;
}

/**
 * @brief An engine is cooled by the air that flows past it, which thins with the height as its power
 * does: climbing at full throttle, every engine stays warm enough for its working band from the
 * ground to three kilometres, where the bots cruise and most fights are, a rotary's spinning
 * cylinders, which have no radiator to close, as well as an inline's, and runs no hotter for the
 * height. Higher, a rotary whose power falls away faster than the density law's, as its ceiling has
 * it, makes less heat, and its pilot leans it to keep it warm.
 */
START_TEST(engine_holds_its_band_at_height)
  {
    const float altitudes[] = { 0.f, 1500.f, 3000.f };

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      float temperatures[lengthof(altitudes)];
      for (size_t h = 0; h < lengthof(altitudes); h++) {
        temperatures[h] = Test_EngineTemperature(i, altitudes[h]);
      }

      Test_Report("%s: climbing at full throttle, its engine runs at %.0f degrees at sea level, %.0f at 1.5 km and %.0f at 3 km, "
                  "in a band of %.0f to %.0f\n", a->name, temperatures[0], temperatures[1], temperatures[2], a->temperatureMin, a->temperatureMax);

      for (size_t h = 0; h < lengthof(altitudes); h++) {
        ck_assert_float_ge(temperatures[h], a->temperatureMin);
        ck_assert_float_le(temperatures[h], temperatures[0]);
      }
    }
  }
END_TEST


/**
 * @brief The state of an aircraft's engine after seconds of a flight at the ground at full throttle, at its
 * climbing speed, with the mixture the ideal and then the radiator shut, or, for an engine with none, the mixture
 * a tenth lean.
 */
static float Test_EngineAfterAbuse(int32_t index, float seconds, float *abused) {

  GameClient *cl = Test_Client(0, NULL, NULL);
  cl->ps.pmState.type = PM_NORMAL;
  cl->inventory[AMMO_FUEL] = 30000;

  GameAircraftState *s = &gameAircraft[0];
  memset(s->worn, 0, sizeof(s->worn));
  memset(s->abused, 0, sizeof(s->abused));
  s->index = index;
  s->engine = s->power = 1.f;

  const PMoveAircraft *a = Pm_Aircraft(index);
  s->rpm = a->rpm;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);

  testEntities[0].s.origin = MakeVec3(0.f, 0.f, 10.f);
  testEntities[0].velocity = MakeVec3(Pm_ClimbSpeed(a, 10.f), 0.f, 0.f);

  const float ideal = Pm_IdealMixture(a, 10.f);
  const PMoveControls controls = {
    .throttle = 1.f,
    .mixture = a->engine == PM_ENGINE_INLINE ? ideal : ideal - .1f,
    .radiator = 0.f,
  };

  for (float t = 0.f; t < seconds; t += .1f) {
    G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .1f);
  }

  if (abused) {
    *abused = 0.f;
    for (int32_t q = 0; q < G_WEAR_CAUSES; q++) {
      *abused = Maxf(*abused, s->abused[q]);
    }
  }

  return s->engine;
}

/**
 * @return How much of the engine's health a mixture the error from its ideal, plus rich and minus lean, wears away
 * in a minute at full throttle at the ground, for the cause that the mixture's side is, which is `cause`.
 */
static float Test_MixtureWear(int32_t index, float error, int32_t cause) {

  GameClient *cl = Test_Client(0, NULL, NULL);
  cl->ps.pmState.type = PM_NORMAL;
  cl->inventory[AMMO_FUEL] = 30000;

  GameAircraftState *s = &gameAircraft[0];
  memset(s->worn, 0, sizeof(s->worn));
  memset(s->abused, 0, sizeof(s->abused));

  const PMoveAircraft *a = Pm_Aircraft(index);
  s->index = index;
  s->engine = s->power = 1.f;
  s->rpm = a->rpm;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);

  testEntities[0].s.origin = MakeVec3(0.f, 0.f, 10.f);
  testEntities[0].velocity = MakeVec3(Pm_ClimbSpeed(a, 10.f), 0.f, 0.f);

  const PMoveControls controls = { .throttle = 1.f, .mixture = Pm_IdealMixture(a, 10.f) + error, .radiator = 1.f };

  for (float t = 0.f; t < 60.f; t += .1f) {
    G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .1f);
  }

  return s->worn[cause];
}

/**
 * @brief The mixture wears the engine from PM_WEAR_LEAN lean and PM_WEAR_RICH rich of its ideal, and not before, which
 * is where the smoke, the cough and the tint that warn of it begin: they read the same figures, as excesses.
 */
START_TEST(mixture_wears_from_where_it_warns)
  {
    const int32_t camel = Pm_AircraftIndex("sopwith-camel");
    ck_assert_int_ge(camel, 0);

    ck_assert_float_eq(Test_MixtureWear(camel, -.9f * PM_WEAR_LEAN, G_WEAR_LEAN), 0.f);
    ck_assert_float_gt(Test_MixtureWear(camel, -1.1f * PM_WEAR_LEAN, G_WEAR_LEAN), 0.f);

    ck_assert_float_eq(Test_MixtureWear(camel, .9f * PM_WEAR_RICH, G_WEAR_RICH), 0.f);
    ck_assert_float_gt(Test_MixtureWear(camel, 1.1f * PM_WEAR_RICH, G_WEAR_RICH), 0.f);

    ck_assert_float_eq(PM_WEAR_LEAN_EXCESS, PM_WEAR_LEAN / PM_MIXTURE_LEAN);
    ck_assert_float_lt(PM_WEAR_LEAN_EXCESS, .15f);
  }
END_TEST

/**
 * @brief A wrong lever, or a closed radiator, wears no engine until its cause has shown for twenty seconds, long
 * enough to see its smoke or steam and put it right; it wears it after, and the count of the cause runs back down once
 * the pilot has.
 */
START_TEST(engine_is_warned_before_it_is_worn)
  {
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      float abused;
      const float early = Test_EngineAfterAbuse(i, 18.f, &abused);

      ck_assert_msg(early == 1.f, "%s: worn after 18 s of a wrong lever or a closed radiator, health %.3f", a->name, early);

      // on the lever or the radiator alone: an engine with its mixture set for it has nothing to put right
      if (a->engine == PM_ENGINE_INLINE || !a->autoMixture) {
        const float late = Test_EngineAfterAbuse(i, 80.f, NULL);
        Test_Report("%s: counted %.1f s of abuse at 18 s, health %.3f at 80 s\n", a->name, abused, late);
        ck_assert_msg(late < 1.f, "%s: not worn after 80 s of a wrong lever or a closed radiator", a->name);
      }
    }
  }
END_TEST

/**
 * @brief The command that a test last passed on to Quetoo's handler.
 */
static const char *previousCommand;

static bool Test_HandleClientCommand(GameClient *cl, const char *cmd) {
  previousCommand = cmd;
  return false;
}

static int32_t Test_Argc(void) {
  return 1;
}

/**
 * @brief Each of aces's commands reaches its own handler: respawn, which the respawn menu's Fly sends,
 * latches a dead pilot's respawn, and says nothing; release and claim answer a pilot who has no flight's
 * plane to hand back or to take; give is refused; and any other command is Quetoo's.
 */
START_TEST(client_commands_reach_their_handlers) {

  gi.ClientPrint = Test_ClientPrint;
  gi.Argc = Test_Argc;
  gamePrevious.HandleClientCommand = Test_HandleClientCommand;

  GameClient *cl = Test_Client(0, NULL, NULL);
  testEntities[0].dead = true;

  ck_assert(G_HandleClientCommand_Aces(cl, "respawn"));
  ck_assert(gameAircraft[0].respawn);
  ck_assert_int_eq(testClientPrints, 0);
  ck_assert_ptr_null(previousCommand);

  ck_assert(G_HandleClientCommand_Aces(cl, "release"));
  ck_assert_str_eq(testClientPrinted, "You are not flying a flight's plane\n");

  ck_assert(G_HandleClientCommand_Aces(cl, "claim"));
  ck_assert_ptr_nonnull(strstr(testClientPrinted, "No seat to claim"));
  ck_assert_ptr_null(previousCommand);

  // give is refused, and never reaches Quetoo's, which would fill the pilot's inventory
  ck_assert(G_HandleClientCommand_Aces(cl, "give"));
  ck_assert_str_eq(testClientPrinted, "There is nothing to give in Aces\n");
  ck_assert_ptr_null(previousCommand);

  ck_assert(!G_HandleClientCommand_Aces(cl, "say"));
  ck_assert_str_eq(previousCommand, "say");
} END_TEST

/**
 * @brief The argument of the switch command a test sends.
 */
static const char *switchArgument;

static int32_t Test_SwitchArgc(void) {
  return 2;
}

static const char *Test_SwitchArgv(int32_t n) {
  return n == 1 ? switchArgument : "";
}

/**
 * @brief A pilot's switches, which the server holds, are set by their commands, and reach the flight
 * model by their stats at once: the magnetos on and off, and the auto-level engaged and released, each
 * leaving the other as it was. A pilot who is not flying sets neither.
 */
START_TEST(switch_commands_set_the_stats) {

  gi.Argc = Test_SwitchArgc;
  gi.Argv = Test_SwitchArgv;
  gamePrevious.HandleClientCommand = Test_HandleClientCommand;

  GameClient *cl = Test_Client(0, NULL, NULL);
  cl->ps.pmState.type = PM_NORMAL;
  testEntities[0].dead = false;

  GameAircraftState *s = &gameAircraft[0];
  memset(s, 0, sizeof(*s));

  switchArgument = "1";
  ck_assert(G_HandleClientCommand_Aces(cl, "setMagnetos"));
  ck_assert(s->magnetos);
  ck_assert_int_eq(1, cl->ps.stats[STAT_MAGNETOS]);
  ck_assert_int_eq(0, cl->ps.stats[STAT_AUTO_LEVEL]);

  ck_assert(G_HandleClientCommand_Aces(cl, "setAutoLevel"));
  ck_assert(s->autoLevel);
  ck_assert_int_eq(1, cl->ps.stats[STAT_AUTO_LEVEL]);
  ck_assert_int_eq(1, cl->ps.stats[STAT_MAGNETOS]);

  switchArgument = "0";
  ck_assert(G_HandleClientCommand_Aces(cl, "setMagnetos"));
  ck_assert(!s->magnetos);
  ck_assert_int_eq(0, cl->ps.stats[STAT_MAGNETOS]);
  ck_assert_int_eq(1, cl->ps.stats[STAT_AUTO_LEVEL]);

  ck_assert(G_HandleClientCommand_Aces(cl, "setAutoLevel"));
  ck_assert(!s->autoLevel);
  ck_assert_int_eq(0, cl->ps.stats[STAT_AUTO_LEVEL]);

  // a dead pilot's are left as they are, and the command is still aces's own
  testEntities[0].dead = true;
  switchArgument = "1";
  ck_assert(G_HandleClientCommand_Aces(cl, "setMagnetos"));
  ck_assert(!s->magnetos);
  ck_assert_int_eq(0, cl->ps.stats[STAT_MAGNETOS]);
  testEntities[0].dead = false;
} END_TEST

/**
 * @brief Every client sees how an aircraft's engine runs on its mixture: the game carries its
 * Pm_MixtureExcess, in twentieths, while the engine runs, positive rich and negative lean, and none
 * once it stops.
 */
START_TEST(engine_mixture_is_sent)
  {
    gi.Trace = Test_TraceFloorBox;
    gi.PointContents = Test_PointContents;
    gi.BoxContents = Test_BoxContents;
    Test_Flood(-FLT_MAX);
    gi.LinkEntity = Test_LinkEntity;
    gamePrevious.ClientDidMove = Test_NoClientDidMove;

    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
    cl->inventory[AMMO_FUEL] = 1000;

    GameEntity *ent = cl->entity;
    ent->s.origin = MakeVec3(0.f, 0.f, 1000.f);

    GameAircraftState *s = &gameAircraft[0];
    s->index = Pm_AircraftIndex("spad-s7");
    ck_assert_int_ge(s->index, 0);

    const PMoveAircraft *a = Pm_Aircraft(s->index);
    ck_assert(!a->autoMixture);

    s->engine = s->power = 1.f;
    s->rpm = a->rpm;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
    s->swapTime = 0;
    s->magnetos = true;

    const float ideal = Pm_IdealMixture(a, ent->s.origin.z);
    const float levers[] = { ideal, ideal + .25f, ideal - .25f };

    for (size_t i = 0; i < lengthof(levers); i++) {
      PMoveCmd cmd = { .msec = 10 };
      Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = levers[i], .radiator = 1.f }, &cmd);

      // the pilot looks up and to the left, which the aircraft carries beside its mixture
      cmd.muzzle = Pm_LookPoint(MakeVec3(1.f, 1.f, 1.f));

      G_ClientDidMove_Aces(cl, &cmd);
      ck_assert(s->power > 0.f);

      const float excess = Pm_MixtureExcess(a, &s->controls, ent->s.origin.z);
      ck_assert_float_eq_tol(ent->s.AIRCRAFT_MIXTURE, roundf(excess * 20.f) / 20.f, .0001f);

      const Vec3 look = Pm_Look(cl->angles, cmd.muzzle);
      ck_assert_float_gt(look.x, 20.f);
      ck_assert_float_eq_tol(ent->s.AIRCRAFT_LOOK.x, look.x, PM_LOOK_STEP);
      ck_assert_float_eq_tol(ent->s.AIRCRAFT_LOOK.y, look.y, PM_LOOK_STEP);
    }

    ck_assert_float_lt(ent->s.AIRCRAFT_MIXTURE, -.5f);

    G_StopEngine(cl, s);

    PMoveCmd cmd = { .msec = 10 };
    Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = ideal + .25f, .radiator = 1.f }, &cmd);
    G_ClientDidMove_Aces(cl, &cmd);
    ck_assert_float_eq(ent->s.AIRCRAFT_MIXTURE, 0.f);
  }
END_TEST

/**
 * @brief Flown past the most that its surfaces stand, through the air, an aircraft's controls flutter and tear,
 * which the ground speed of a tail wind does not. And a bot near that speed eases its engine.
 */
START_TEST(flutter_comes_of_airspeed)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t fighter = Test_ArmedAircraft();
    const PMoveAircraft *a = Pm_Aircraft(fighter);
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 1000.f));
    p->flying = p->departed = true;

    testGusts = true;
    Pm_SetWind(&(PMoveWind) { .speed = 20.f });
    const Vec3 origin = testClients[0].entity->s.origin;
    const Vec3 wind = G_WindAt(origin);
    ck_assert_float_gt(Vec3_Length(wind), 5.f);
    const Vec3 downwind = Vec3_Normalize(wind);

    GameAircraftState *s = &gameAircraft[0];
    s->elevator = s->ailerons = s->rudder = 1.f;

    // faster over the ground than its limit, downwind, but not through the air
    testClients[0].entity->velocity = Vec3_Fmaf(wind, a->vne - 2.f, downwind);
    ck_assert_float_gt(Vec3_Length(testClients[0].entity->velocity), a->vne);
    G_RunAirframe(s, G_Airspeed(&testClients[0]), 1.f);
    ck_assert_float_eq(s->elevator, 1.f);
    ck_assert_float_eq(s->ailerons, 1.f);
    ck_assert_float_eq(s->rudder, 1.f);

    testClients[0].entity->velocity = Vec3_Fmaf(wind, a->vne + 5.f, downwind);
    G_RunAirframe(s, G_Airspeed(&testClients[0]), 1.f);
    ck_assert_float_lt(s->elevator, 1.f);
    ck_assert_float_lt(s->ailerons, 1.f);
    ck_assert_float_lt(s->rudder, 1.f);

    // nor does the tail wind blow a fire out, but the dive does, given long enough
    s->fire = true;
    testClients[0].entity->velocity = Vec3_Fmaf(wind, .8f * a->vne, downwind);
    ck_assert_float_gt(Vec3_Length(testClients[0].entity->velocity), .85f * a->vne);
    G_RunFire(&testClients[0], s, G_Airspeed(&testClients[0]), 2.f);
    ck_assert(s->fire);

    testClients[0].entity->velocity = Vec3_Fmaf(wind, .9f * a->vne, downwind);
    G_RunFire(&testClients[0], s, G_Airspeed(&testClients[0]), 2.f);
    ck_assert(!s->fire);
    ck_assert(!testClients[0].entity->dead);
    s->engine = 1.f;
    s->burns = 0.f;

    testClients[0].ps.pmState.velocity = Vec3_Fmaf(wind, .95f * a->vne, downwind);
    testClients[0].ps.pmState.origin = origin;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_float_lt(Pm_Controls(&cmd).throttle, .3f);

    testGusts = false;
    Pm_SetWind(NULL);
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameEngineTests(TCase *tcase) {

  tcase_add_test(tcase, wreck_windmills_with_the_air);
  tcase_add_test(tcase, engine_is_warned_before_it_is_worn);
  tcase_add_test(tcase, mixture_wears_from_where_it_warns);
  tcase_add_test(tcase, pilot_sits_at_ease);
  tcase_add_test(tcase, is_flying);
  tcase_add_test(tcase, engine_stopped_for_good);
  tcase_add_test(tcase, engine_starves_under_negative_g);
  tcase_add_test(tcase, engine_starts_by_its_magnetos);
  tcase_add_test(tcase, engine_mixture_is_sent);
  tcase_add_test(tcase, engine_holds_its_band_at_height);
  tcase_add_test(tcase, client_commands_reach_their_handlers);
  tcase_add_test(tcase, switch_commands_set_the_stats);
  tcase_add_test(tcase, flutter_comes_of_airspeed);
}
