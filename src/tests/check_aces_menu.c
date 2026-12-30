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

#include "tests.h"
#include "cg_aces_menu.h"

Quetoo quetoo;

/**
 * @brief Setup fixture.
 */
void setup(void) {
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {
}

/**
 * @brief A small sortie: a worldspawn, a field and an air start for each team, one of each gun, a balloon, an
 * artillery piece with its targets, a lorry of each team and a civilian's, a train, a vessel, and a bomber raid.
 */
static const char *const sortie =
  "// A comment, which the rewrite drops\n"
  "{\n\"classname\" \"worldspawn\"\n\"message\" \"Sortie\"\n\"season\" \"summer\"\n\"time\" \"10:30\"\n\"clouds\" \"0.3\"\n}\n"
  "{\n\"classname\" \"func_aerodrome_team1\"\n\"targetname\" \"bertangles\"\n\"name\" \"Bertangles\"\n"
  "\"origin\" \"-6821 3318 524\"\n\"mins\" \"-368 -184 -5\"\n\"maxs\" \"368 184 25\"\n\"aircraft\" \"spad-s13 breguet-14\"\n}\n"
  "{\n\"classname\" \"func_aerodrome_team1\"\n\"targetname\" \"air_chuignes\"\n\"name\" \"Air start near Chuignes\"\n"
  "\"origin\" \"-4200 150 1400\"\n\"aircraft\" \"spad-s13\"\n}\n"
  "{\n\"classname\" \"func_aerodrome_team2\"\n\"targetname\" \"cappy\"\n\"name\" \"Cappy\"\n"
  "\"origin\" \"6637 1290 422\"\n\"mins\" \"-368 -184 -5\"\n\"maxs\" \"368 184 25\"\n\"aircraft\" \"fokker-d7 gotha-g5\"\n}\n"
  "{\n\"classname\" \"func_balloon_team1\"\n\"origin\" \"-1200 3000 1400\"\n}\n"
  "{\n\"classname\" \"func_artillery_team2\"\n\"name\" \"Bray battery\"\n\"origin\" \"4441 2089 1000\"\n\"target\" \"bray_1\"\n}\n"
  "{\n\"classname\" \"info_notnull\"\n\"targetname\" \"bray_1\"\n\"team\" \"bray\"\n\"origin\" \"416 3750 1000\"\n}\n"
  "{\n\"classname\" \"info_notnull\"\n\"targetname\" \"somewhere\"\n\"origin\" \"0 0 0\"\n}\n"
  "{\n\"classname\" \"func_flak_team1\"\n\"origin\" \"-4724 -1918 1000\"\n}\n"
  "{\n\"classname\" \"func_machine_gun_nest_team2\"\n\"origin\" \"4540 -2750 1000\"\n}\n"
  "{\n\"classname\" \"func_vehicle_team1\"\n\"vehicle\" \"liberty-truck\"\n\"origin\" \"-5000 3000 500\"\n}\n"
  "{\n\"classname\" \"func_vehicle_team2\"\n\"vehicle\" \"german-lorry\"\n\"origin\" \"5000 3000 500\"\n}\n"
  "{\n\"classname\" \"func_vehicle\"\n\"vehicle\" \"wagon\"\n\"origin\" \"0 3000 500\"\n}\n"
  "{\n\"classname\" \"func_train_team1\"\n\"consist\" \"jinty closed-rail-car\"\n\"origin\" \"-3000 -3000 500\"\n}\n"
  "{\n\"classname\" \"func_vessel_team1\"\n\"vehicle\" \"motor-pinnace\"\n\"origin\" \"-2000 -2000 0\"\n}\n"
  "{\n\"classname\" \"info_flight\"\n\"name\" \"the raid from Cappy\"\n\"aerodrome\" \"Cappy\"\n\"target\" \"front\"\n\"aircraft\" \"gotha-g5\"\n\"count\" \"2\"\n}\n";

/**
 * @brief Loads the entities of `text`, and reads their aerodromes.
 */
static size_t Test_Aerodromes(const char *text, CGameScenarioAerodrome *aerodromes, size_t max) {

  List *entities = Entity_LoadAll(text);
  const size_t count = Cg_ScenarioAerodromes(entities, Entity_Value, aerodromes, max);

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(entities);

  return count;
}

/**
 * @brief Loads the entities of `text`, and rewrites them.
 */
static char *Test_Rewrite(const char *text, const CGameScenario *ask) {

  List *entities = Entity_LoadAll(text);
  char *out = Cg_ScenarioRewrite(entities, Entity_Value, ask);

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(entities);

  return out;
}

static bool Test_Has(const char *text, const char *needle) {
  return strstr(text, needle) != NULL;
}

/**
 * @brief The aerodromes are read in order, with their teams, whether they are air starts, and what they keep.
 */
START_TEST(check_Cg_ScenarioAerodromes)
  {
    CGameScenarioAerodrome aerodromes[8];
    const size_t count = Test_Aerodromes(sortie, aerodromes, lengthof(aerodromes));

    ck_assert_int_eq(3, (int32_t) count);

    ck_assert_str_eq("Bertangles", aerodromes[0].name);
    ck_assert_int_eq(1, aerodromes[0].team);
    ck_assert(!aerodromes[0].air);
    ck_assert_str_eq("spad-s13 breguet-14", aerodromes[0].aircraft);

    ck_assert_str_eq("Air start near Chuignes", aerodromes[1].name);
    ck_assert(aerodromes[1].air);

    ck_assert_str_eq("Cappy", aerodromes[2].name);
    ck_assert_int_eq(2, aerodromes[2].team);

    // a smaller array is filled, and no more
    ck_assert_int_eq(2, (int32_t) Test_Aerodromes(sortie, aerodromes, 2));

    // one that keeps no aircraft is idle, and left out
    ck_assert_int_eq(1, (int32_t) Test_Aerodromes(
      "{\n\"classname\" \"func_aerodrome_team1\"\n\"name\" \"Idle\"\n}\n"
      "{\n\"classname\" \"func_aerodrome_team2\"\n\"name\" \"Cappy\"\n\"aircraft\" \"all\"\n}\n",
      aerodromes, lengthof(aerodromes)));
    ck_assert_str_eq("Cappy", aerodromes[0].name);
    ck_assert_str_eq("all", aerodromes[0].aircraft);
  }
END_TEST

/**
 * @brief With everything kept, the entities stay but for the comment, and the world is set: a key that the player
 * sets replaces the scenario's, and one that the scenario does not set is added.
 */
START_TEST(check_Cg_ScenarioRewrite_world)
  {
    const CGameScenario ask = {
      .balloons = true, .artillery = true, .flak = true, .nests = true, .vehicles = true, .trains = true, .vessels = true,
      .world = "\tseason winter\n\tsnow 0.3\n",
    };

    char *out = Test_Rewrite(sortie, &ask);

    ck_assert(!Test_Has(out, "A comment"));
    ck_assert(Test_Has(out, "\"message\" \"Sortie\""));
    ck_assert(Test_Has(out, "\"season\" \"winter\""));
    ck_assert(!Test_Has(out, "\"season\" \"summer\""));
    ck_assert(Test_Has(out, "\"snow\" \"0.3\""));
    ck_assert(Test_Has(out, "\"time\" \"10:30\""));
    ck_assert(Test_Has(out, "func_balloon_team1"));
    ck_assert(Test_Has(out, "func_artillery_team2"));
    ck_assert(Test_Has(out, "bray_1"));
    ck_assert(Test_Has(out, "func_flak_team1"));
    ck_assert(Test_Has(out, "func_machine_gun_nest_team2"));
    ck_assert(Test_Has(out, "func_vehicle_team1") && Test_Has(out, "func_vehicle_team2") && Test_Has(out, "\"classname\" \"func_vehicle\""));
    ck_assert(Test_Has(out, "func_train_team1") && Test_Has(out, "func_vessel_team1"));
    ck_assert(!Test_Has(out, "the raid from Cappy"));

    // the output reads back as the same aerodromes
    CGameScenarioAerodrome aerodromes[8];
    ck_assert_int_eq(3, (int32_t) Test_Aerodromes(out, aerodromes, lengthof(aerodromes)));

    free(out);
  }
END_TEST

/**
 * @brief Each class that the player leaves out goes, and only it: the artillery's targets go with it, but another
 * `info_notnull` stays.
 */
START_TEST(check_Cg_ScenarioRewrite_classes)
  {
    CGameScenario ask = { .balloons = false, .artillery = true, .flak = true, .nests = true, .vehicles = true, .trains = true, .vessels = true };
    char *out = Test_Rewrite(sortie, &ask);
    ck_assert(!Test_Has(out, "func_balloon"));
    ck_assert(Test_Has(out, "func_artillery") && Test_Has(out, "func_flak") && Test_Has(out, "nest"));
    free(out);

    ask = (CGameScenario) { .balloons = true, .artillery = false, .flak = true, .nests = true, .vehicles = true, .trains = true, .vessels = true };
    out = Test_Rewrite(sortie, &ask);
    ck_assert(!Test_Has(out, "func_artillery"));
    ck_assert(!Test_Has(out, "bray_1"));
    ck_assert(Test_Has(out, "\"somewhere\""));
    ck_assert(Test_Has(out, "func_balloon") && Test_Has(out, "func_flak"));
    free(out);

    ask = (CGameScenario) { .balloons = true, .artillery = true, .flak = false, .nests = false, .vehicles = true, .trains = true, .vessels = true };
    out = Test_Rewrite(sortie, &ask);
    ck_assert(!Test_Has(out, "func_flak"));
    ck_assert(!Test_Has(out, "func_machine_gun_nest"));
    ck_assert(Test_Has(out, "func_artillery"));
    ck_assert(Test_Has(out, "func_vehicle_team1") && Test_Has(out, "func_train_team1") && Test_Has(out, "func_vessel_team1"));
    free(out);

    // the vehicles of either team and a civilian's go together, and the trains and the vessels stay
    const CGameScenario guns = { .balloons = true, .artillery = true, .flak = true, .nests = true };

    ask = guns;
    ask.trains = ask.vessels = true;
    out = Test_Rewrite(sortie, &ask);
    ck_assert(!Test_Has(out, "func_vehicle"));
    ck_assert(!Test_Has(out, "liberty-truck") && !Test_Has(out, "german-lorry") && !Test_Has(out, "wagon"));
    ck_assert(Test_Has(out, "func_train_team1") && Test_Has(out, "func_vessel_team1"));
    ck_assert(Test_Has(out, "func_artillery") && Test_Has(out, "func_flak") && Test_Has(out, "nest"));
    free(out);

    // the trains go, with every car of their consists, and the vehicles and the vessels stay
    ask = guns;
    ask.vehicles = ask.vessels = true;
    out = Test_Rewrite(sortie, &ask);
    ck_assert(!Test_Has(out, "func_train") && !Test_Has(out, "jinty"));
    ck_assert(Test_Has(out, "func_vehicle_team1") && Test_Has(out, "func_vehicle_team2") && Test_Has(out, "func_vessel_team1"));
    free(out);

    // the vessels go, and the rest stay
    ask = guns;
    ask.vehicles = ask.trains = true;
    out = Test_Rewrite(sortie, &ask);
    ck_assert(!Test_Has(out, "func_vessel") && !Test_Has(out, "motor-pinnace"));
    ck_assert(Test_Has(out, "func_vehicle_team2") && Test_Has(out, "func_train_team1"));
    free(out);

    // nothing wanted: the aerodromes stay, and the template's raids, which nobody asked for, do not
    ask = (CGameScenario) { 0 };
    out = Test_Rewrite(sortie, &ask);
    ck_assert(!Test_Has(out, "func_balloon") && !Test_Has(out, "func_artillery") && !Test_Has(out, "func_flak"));
    ck_assert(!Test_Has(out, "func_vehicle") && !Test_Has(out, "func_train") && !Test_Has(out, "func_vessel"));
    ck_assert(Test_Has(out, "func_aerodrome_team1") && Test_Has(out, "func_aerodrome_team2"));
    ck_assert(!Test_Has(out, "the raid from Cappy"));
    free(out);
  }
END_TEST

/**
 * @brief A flight that asks for the template's bomber from its field flies that raid's route, with the count asked
 * for; a flight of any other aircraft from the same field flies free.
 */
START_TEST(check_Cg_ScenarioRewrite_raid)
  {
    const CGameScenario ask = {
      .numFlights = 2,
      .flights = {
        { .name = "Friendly Flight A", .count = 3, .aircraft = "gotha-g5", .aerodrome = "Cappy" },
        { .name = "Friendly Flight B", .count = 1, .aircraft = "spad-s13", .aerodrome = "Cappy" },
      },
    };

    char *out = Test_Rewrite(sortie, &ask);
    ck_assert(Test_Has(out, "\"name\" \"the raid from Cappy\"\n\t\"aerodrome\" \"Cappy\"\n\t\"target\" \"front\"\n"
                            "\t\"aircraft\" \"gotha-g5\"\n\t\"count\" \"3\""));
    ck_assert(!Test_Has(out, "Friendly Flight A"));
    ck_assert(Test_Has(out, "Friendly Flight B"));
    free(out);
  }
END_TEST

/**
 * @brief The flights asked for are added, free: with a count, an aircraft and an aerodrome, and a flight of no
 * pilots, or with no aerodrome, is left out.
 */
START_TEST(check_Cg_ScenarioRewrite_flights)
  {
    const CGameScenario ask = {
      .numFlights = 3,
      .flights = {
        { .name = "Friendly Flight A", .count = 2, .aircraft = "spad-s13", .aerodrome = "Bertangles" },
        { .name = "Friendly Flight B", .count = 0, .aircraft = "spad-s13", .aerodrome = "Bertangles" },
        { .name = "Enemy Flight A", .count = 3, .aircraft = "fokker-d7f", .aerodrome = "Cappy" },
      },
    };

    char *out = Test_Rewrite(sortie, &ask);

    ck_assert(Test_Has(out, "\"name\" \"Friendly Flight A\"\n\t\"aerodrome\" \"Bertangles\"\n\t\"aircraft\" \"spad-s13\"\n\t\"count\" \"2\""));
    ck_assert(Test_Has(out, "\"name\" \"Enemy Flight A\"\n\t\"aerodrome\" \"Cappy\"\n\t\"aircraft\" \"fokker-d7f\"\n\t\"count\" \"3\""));
    ck_assert(!Test_Has(out, "Friendly Flight B"));

    // a flight names no target, so that it flies free
    const char *flight = strstr(out, "Friendly Flight A");
    ck_assert_ptr_nonnull(flight);
    ck_assert(strstr(flight, "\"target\"") == NULL);

    free(out);
  }
END_TEST

/**
 * @brief A sortie reads back as it was asked for: the guns that stay, the flights, and the world's keys.
 */
START_TEST(check_Cg_ScenarioRead)
  {
    const CGameScenario ask = {
      .artillery = true,
      .nests = true,
      .trains = true,
      .world = "\tseason winter\n\ttime 07:30\n",
      .numFlights = 3,
      .flights = {
        { .name = "Friendly Flight A", .count = 2, .aircraft = "spad-s13", .aerodrome = "Air start near Chuignes" },
        { .name = "Enemy Flight A", .count = 4, .aircraft = "gotha-g5", .aerodrome = "Cappy" },
        { .name = "Enemy Flight C", .count = 3, .aircraft = "fokker-d7", .aerodrome = "Cappy" },
      },
    };

    char *out = Test_Rewrite(sortie, &ask);
    List *entities = Entity_LoadAll(out);
    free(out);

    CGameScenario read;
    Cg_ScenarioRead(entities, Entity_Value, &read);

    ck_assert(!read.balloons && read.artillery && !read.flak && read.nests);
    ck_assert(!read.vehicles && read.trains && !read.vessels);
    ck_assert(Test_Has(Entity_Value(entities->head->element, "without")->string, "balloons flak vehicles vessels"));
    ck_assert_ptr_null(read.world);
    ck_assert_int_eq(3, (int32_t) read.numFlights);

    // the raid that a flight asks for keeps the name that the map gives it, and is written in the map's order
    ck_assert_str_eq("the raid from Cappy", read.flights[0].name);
    ck_assert_int_eq(4, read.flights[0].count);
    ck_assert_str_eq("gotha-g5", read.flights[0].aircraft);

    ck_assert_str_eq("Friendly Flight A", read.flights[1].name);
    ck_assert_int_eq(2, read.flights[1].count);
    ck_assert_str_eq("spad-s13", read.flights[1].aircraft);
    ck_assert_str_eq("Air start near Chuignes", read.flights[1].aerodrome);
    ck_assert_str_eq("Enemy Flight C", read.flights[2].name);

    ck_assert(Cg_ScenarioHasKeys(entities, Entity_Value, "\tseason winter\n"));
    ck_assert(Cg_ScenarioHasKeys(entities, Entity_Value, ask.world));
    ck_assert(!Cg_ScenarioHasKeys(entities, Entity_Value, "\tseason summer\n"));
    ck_assert(!Cg_ScenarioHasKeys(entities, Entity_Value, "\tseason winter\n\ttime 10:30\n"));

    for (const ListNode *node = entities->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(entities);
  }
END_TEST

/**
 * @brief A sortie that was flown before there were trains to leave out, or with everything, reads back with everything.
 */
START_TEST(check_Cg_ScenarioRead_older)
  {
    List *entities = Entity_LoadAll("{\n\"classname\" \"worldspawn\"\n}\n{\n\"classname\" \"func_balloon_team1\"\n}\n");

    CGameScenario read;
    Cg_ScenarioRead(entities, Entity_Value, &read);
    ck_assert(read.balloons && read.artillery && read.flak && read.nests && read.vehicles && read.trains && read.vessels);

    for (const ListNode *node = entities->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(entities);

    const CGameScenario all = {
      .balloons = true, .artillery = true, .flak = true, .nests = true, .vehicles = true, .trains = true, .vessels = true,
    };
    char *out = Test_Rewrite(sortie, &all);
    ck_assert(!Test_Has(out, "without"));
    free(out);
  }
END_TEST

/**
 * @brief The world settings that the tabs share are all there, each with options, and are found by their selects.
 */
START_TEST(check_Cg_WorldSetting)
  {
    const CGameWorldSetting *time = Cg_WorldSetting("time");
    ck_assert_ptr_nonnull(time);
    ck_assert_str_eq("Early morning", time->options[0].title);
    ck_assert_str_eq("\ttime 07:30\n", time->options[0].keys);

    ck_assert_ptr_nonnull(Cg_WorldSetting("season"));
    ck_assert_ptr_eq(NULL, Cg_WorldSetting("nothing"));
    ck_assert_int_eq(5, (int32_t) cgameNumRealismSettings);
  }
END_TEST

/**
 * @brief The team ahead is so on objective points where they differ, whatever its points, and else on
 * points; and two that are level on both have drawn, though a third is behind them.
 */
START_TEST(leading_team) {

  bool objectives;

  ck_assert_int_eq(Cg_LeadingTeam((const int32_t[]) { 300, 287 }, (const int32_t[]) { 10, 15 }, 2, &objectives), 1);
  ck_assert(objectives);

  ck_assert_int_eq(Cg_LeadingTeam((const int32_t[]) { 300, 287 }, (const int32_t[]) { 15, 15 }, 2, &objectives), 0);
  ck_assert(!objectives);

  ck_assert_int_eq(Cg_LeadingTeam((const int32_t[]) { -2, 0 }, (const int32_t[]) { 0, 0 }, 2, &objectives), 1);
  ck_assert(!objectives);

  ck_assert_int_eq(Cg_LeadingTeam((const int32_t[]) { 7, 7 }, (const int32_t[]) { 5, 5 }, 2, &objectives), -1);
  ck_assert_int_eq(Cg_LeadingTeam((const int32_t[]) { 3, 9, 9 }, (const int32_t[]) { 0, 0, 0 }, 3, &objectives), -1);
  ck_assert_int_eq(Cg_LeadingTeam((const int32_t[]) { 9, 3, 9 }, (const int32_t[]) { 0, 0, 5 }, 3, &objectives), 2);
  ck_assert(objectives);

  ck_assert_int_eq(Cg_LeadingTeam(NULL, NULL, 0, &objectives), -1);

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_aces_menu");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_Cg_ScenarioAerodromes);
  tcase_add_test(tcase, check_Cg_ScenarioRewrite_world);
  tcase_add_test(tcase, check_Cg_ScenarioRewrite_classes);
  tcase_add_test(tcase, check_Cg_ScenarioRewrite_flights);
  tcase_add_test(tcase, check_Cg_ScenarioRewrite_raid);
  tcase_add_test(tcase, check_Cg_ScenarioRead);
  tcase_add_test(tcase, check_Cg_ScenarioRead_older);
  tcase_add_test(tcase, check_Cg_WorldSetting);
  tcase_add_test(tcase, leading_team);

  Suite *suite = suite_create("check_aces_menu");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();

  return failed;
}
