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

Quetoo quetoo;

/**
 * @file
 * @brief The aces tests: each aircraft in the roster, loaded from aces-data's `target/aces` as the
 * game loads it, is flown by the movement the game flies it with, and drawn with the parts that the
 * client game draws on it. tests_aces.c is the harness that flies them, and each subject's tests
 * are in its own check_aces_<subject>.c.
 */

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  const char *data = getenv("ACES_DATA") ?: ACES_DATA_DEFAULT;
  if (!Test_LoadAircraft(data)) {
    fprintf(stderr, "check_aces: the aircraft in %s did not all load: set ACES_DATA to aces-data's target/aces\n", data);

    // a checkout of Quetoo alone has no aces-data to fly, which skips the suite, as automake's 77 says;
    // CI fetches it, and fails without it
    return getenv("CI") ? 1 : 77;
  }

  TCase *tcase = tcase_create("check_aces");

  // a test flies the whole fleet, which GitHub's runners take several times as long over as a desktop does
  tcase_set_timeout(tcase, 240);

  Test_AddEngineTests(tcase);
  Test_AddHandlingTests(tcase);
  Test_AddDataTests(tcase);
  Test_AddPartsTests(tcase);
  Test_AddFlightTests(tcase);
  Test_AddGunTests(tcase);
  Test_AddGroundTests(tcase);
  Test_AddWindTests(tcase);
  Test_AddAirshipTests(tcase);
  Test_AddWeatherTests(tcase);
  Test_AddAiTests(tcase);
  Test_AddDamageTests(tcase);
  Test_AddNamesTests(tcase);
  Test_AddTurfTests(tcase);
  Test_AddUnitsTests(tcase);

  Suite *suite = suite_create("check_aces");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();

  return failed;
}
