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

#pragma once

#include "tests.h"

#include "bg_aircraft.h"
#include "bg_flight.h"
#include "g_aces_flight.h"

/**
 * @file
 * @brief The harness that the aces tests fly with: an aircraft in flight, the open air and the field
 * that it flies over, the autopilots that hold it, and the roster that it is one of. Each
 * check_aces_<subject>.c adds its tests to the test case that check_aces.c runs.
 */

#define TEST_MSEC 8

/**
 * @brief An aircraft in flight, its controls, the buttons its pilot holds, and its statistics, which
 * hold its switches too.
 */
typedef struct {
  const PMoveAircraft *aircraft;
  PMove pm;
  PMoveControls controls;
  uint8_t buttons;
  int16_t stats[MAX_STATS];

  /**
   * @brief The engine's speed, which each step spools as the game does, and writes to its statistics,
   * where the move reads it.
   */
  float rpm;

  /**
   * @brief How far the engine is starved of fuel, which each step's load factor sets as the game's
   * does, and by which it writes the engine's power to its statistics.
   */
  float starved;

  float integral;
  float trim;

  /**
   * @brief The mishaps of the steps since it was launched, as `PMoveMishap`s, the hardest landing, in crash speeds,
   * and the distance, in metres, that it scraped along the ground.
   */
  int32_t mishaps;
  float landing, scrape;
} Test_Flight;

/**
 * @return True if the roster's aircraft is an aeroplane: a wing flies it, and it stalls, rolls on its gear and climbs.
 * What a test asks of the roster's aircraft all, it asks of those, and not of an airship, which `check_aces_airship.c`
 * tests by its own rules.
 */
static inline bool Test_IsAeroplane(int32_t index) {
  return !Pm_Aircraft(index)->airship;
}

/**
 * @brief Loops `i` over the roster's aeroplanes, as `for` does: use it as `Test_ForEachAeroplane(i) { ... }`.
 */
#define Test_ForEachAeroplane(i) \
  for (int32_t i = 0; i < Pm_NumAircraft(); i++) \
    if (!Test_IsAeroplane(i)) { \
      continue; \
    } else

/**
 * @brief Prints a measurement that a test makes, as a table of what an aircraft does, to stdout, but
 * only if `ACES_VERBOSE` is set in the environment: `make check` is otherwise quiet.
 */
void Test_Report(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

/**
 * @brief Puts the aircraft in the air at the speed, along its nose.
 */
void Test_Launch(Test_Flight *t, int32_t index, float speed, float pitch, float altitude);

/**
 * @brief Floods the world with water to the height, which a launch drains again.
 */
void Test_Flood(float height);

/**
 * @return The contents of the world at the point: water, below the height that `Test_Flood` set.
 */
int32_t Test_PointContents(const Vec3 point);

/**
 * @return The contents of the world that the box reaches: water, if it reaches below that height.
 */
int32_t Test_BoxContents(const Box3 box);

/**
 * @return The height above the ground at z = 0 of the lowest of the aircraft's wheels and its tail skid, at the
 * origin and the attitude.
 */
float Test_GearHeight(const PMoveAircraft *a, const Vec3 origin, const Vec3 angles);

/**
 * @brief Flies one command.
 */
void Test_Step(Test_Flight *t);

/**
 * @brief Flies one command of the given length.
 */
void Test_StepFor(Test_Flight *t, uint8_t msec);

/**
 * @return The aircraft's speed.
 */
float Test_Speed(const Test_Flight *t);

/**
 * @brief Holds the wings level with the ailerons.
 */
void Test_HoldWings(Test_Flight *t);

/**
 * @brief Holds the altitude with the elevator.
 */
void Test_HoldAltitude(Test_Flight *t, float altitude);

/**
 * @brief Holds the altitude upside down, pushing the stick, and the wings level, the trim starting
 * pushed.
 */
void Test_HoldInverted(Test_Flight *t, float altitude);

/**
 * @brief Holds the wings square to the vertical plane of the flight with the ailerons, upright,
 * inverted or anywhere round a loop.
 */
void Test_HoldSquare(Test_Flight *t);

/**
 * @brief Holds the airspeed as a pilot does: climbing more steeply to slow and less to speed up,
 * and flying the climb with the elevator.
 */
void Test_HoldSpeed(Test_Flight *t, float speed);

/**
 * @return The load factor, in g, that the wing pulls through the step, from the change in velocity.
 */
float Test_LoadFactor(const Test_Flight *t, const Vec3 previousVelocity);

/**
 * @brief Puts the aircraft at rest on the field, on its wheels.
 */
void Test_Ground(Test_Flight *t, int32_t index, float speed);

/**
 * @return The net turn of the aircraft's propellers: 1 if they turn clockwise as its pilot sees them,
 * -1 if the other way, and 0 if they cancel.
 */
float Test_NetSpin(const PMoveAircraft *a);

/**
 * @brief Loads the roster from `data`, aces-data's `target/aces`, through the filesystem, as the
 * game does from its search paths.
 * @return True if every aircraft there loaded.
 */
bool Test_LoadAircraft(const char *data);

/**
 * @brief Adds the controls and engine tests, in check_aces_engine.c, to the test case.
 */
void Test_AddEngineTests(TCase *tcase);

/**
 * @brief Adds the handling tests, in check_aces_handling.c, to the test case.
 */
void Test_AddHandlingTests(TCase *tcase);

/**
 * @brief Adds the aircraft data tests, in check_aces_data.c, to the test case.
 */
void Test_AddDataTests(TCase *tcase);

/**
 * @brief Adds the parts and windsock tests, in check_aces_parts.c, to the test case.
 */
void Test_AddPartsTests(TCase *tcase);

/**
 * @brief Adds the flight performance tests, in check_aces_flight.c, to the test case.
 */
void Test_AddFlightTests(TCase *tcase);

/**
 * @brief Adds the gun tests, in check_aces_guns.c, to the test case.
 */
void Test_AddGunTests(TCase *tcase);

/**
 * @brief Adds the ground handling tests, in check_aces_ground.c, to the test case.
 */
void Test_AddGroundTests(TCase *tcase);

/**
 * @brief Adds the wind tests, in check_aces_wind.c, to the test case.
 */
void Test_AddWindTests(TCase *tcase);

/**
 * @brief Adds the airship tests, in check_aces_airship.c, to the test case.
 */
void Test_AddAirshipTests(TCase *tcase);

/**
 * @brief Adds the weather and time of day tests, in check_aces_weather.c, to the test case.
 */
void Test_AddWeatherTests(TCase *tcase);

/**
 * @brief Adds the AI and formation tests, in check_aces_ai.c, to the test case.
 */
void Test_AddAiTests(TCase *tcase);

/**
 * @brief Adds the damage tests, in check_aces_damage.c, to the test case.
 */
void Test_AddDamageTests(TCase *tcase);

/**
 * @brief Adds the tests of the pilots' names in the HUD's text, in check_aces_names.c, to the test case.
 */
void Test_AddNamesTests(TCase *tcase);

/**
 * @brief Adds the tests of the turf and how an aircraft rides over it, in check_aces_turf.c, to the
 * test case.
 */
void Test_AddTurfTests(TCase *tcase);
void Test_AddUnitsTests(TCase *tcase);
