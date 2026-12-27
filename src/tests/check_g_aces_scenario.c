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
 * @brief Tests of the scenarios that aces-data ships, and of what a level reads of its own.
 */

/**
 * @brief cappy's worldspawn, as its map has it: no aerodrome. Each scenario defines its own, fields and air starts
 * alike, as points, with an origin and no brush.
 */
static const char *const cappyAerodromes =
  "{ \"classname\" \"worldspawn\" \"message\" \"Cappy\" }\n";

#define MAX_CAPPY_AERODROMES 10

/**
 * @brief cappy's scenarios, and the aircraft that each of its aerodromes keeps in each, in the order that the
 * scenario's file defines them: the aircraft of each team that flew over the Somme in that quarter, in
 * chronological order from the summer of 1915 to the autumn of 1918. A scenario's aerodromes are its own: it
 * flies from some of the map's fields, and an air start of each team's.
 */
static const struct {
  const char *scenario;
  const char *kept[MAX_CAPPY_AERODROMES];
} cappyScenarios[] = {
  {
    .scenario = "multiplayer-summer-1915",
    .kept = {
      "bristol-scout airco-dh2", // Air start near Chuignes
      "fokker-e3", // Air start near Dompierre
      "bristol-scout airco-dh2 caudron-g3", // Allonville
      "fokker-e3 albatros-b2", // Bernes
    },
  },
  {
    .scenario = "multiplayer-winter-1917",
    .kept = {
      "nieuport-17 spad-s7 airco-dh2 raf-be12 sopwith-triplane caudron-g4 sopwith-strutter sopwith-pup", // Bertangles
      "nieuport-17 spad-s7 airco-dh2 raf-be12 sopwith-triplane sopwith-pup", // Air start near Chuignes
      "albatros-d3 albatros-d1 halberstadt-d3 rumpler-c4 albatros-c3 albatros-b2 aeg-g4", // Cappy
      "albatros-d3 albatros-d1 halberstadt-d3", // Air start near Dompierre
      "nieuport-17 spad-s7 airco-dh2 sopwith-triplane sopwith-pup", // Allonville
      "raf-be12 caudron-g4 airco-dh2 sopwith-strutter", // Vert Galant
      "nieuport-17 spad-s7 sopwith-triplane sopwith-pup", // Villers-Bretonneux
      "albatros-d3 albatros-d1 halberstadt-d3", // Bernes
      "rumpler-c4 albatros-c3 albatros-b2 albatros-d1", // Peronne
      "albatros-d3 halberstadt-d3 albatros-b2", // Cartigny
    },
  },
  {
    .scenario = "multiplayer-autumn-1917",
    .kept = {
      "raf-se5a sopwith-camel spad-s13 spad-s7 sopwith-triplane breguet-14 sopwith-strutter sopwith-pup", // Bertangles
      "raf-se5a sopwith-camel spad-s13 spad-s7 sopwith-triplane sopwith-pup", // Air start near Chuignes
      "albatros-d5 albatros-d3 pfalz-d3 fokker-dr1 rumpler-c4 albatros-b2 gotha-g5 aeg-g4 staaken-r6", // Cappy
      "albatros-d5 albatros-d3 pfalz-d3 fokker-dr1", // Air start near Dompierre
      "raf-se5a sopwith-camel spad-s13 spad-s7 sopwith-triplane sopwith-pup", // Vert Galant
      "albatros-d5 albatros-d3 pfalz-d3 fokker-dr1", // Peronne
    },
  },
};

/**
 * @brief Spawns cappy's aerodromes with the scenario's entities overlaid on the map's, as the server
 * and its clients load them.
 * @return False if the scenario is not in ACES_DATA.
 */
static bool Test_SpawnScenario(const char *scenario) {

  char path[MAX_QPATH];
  ck_assert(Cm_ScenarioPath("maps/cappy.bsp", scenario, path, sizeof(path)));

  char *string;
  if (Fs_Load(path, (void **) &string) <= 0) {
    return false;
  }

  List *defs = Entity_LoadAll(cappyAerodromes);
  Entity_Overlay(defs, string, path);
  Fs_Free(string);

  gi.EntityValue = Entity_Value;
  gi.Warn = Test_ScenarioWarn;
  gi.SetModel = Test_ScenarioSetModel;
  gi.LinkEntity = Test_ScenarioLinkEntity;
  gi.BoxContents = Test_ScenarioBoxContents;

  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  gameNumAerodromes = 0;
  testScenarioWarnings = 0;

  static GameEntity ents[MAX_CAPPY_AERODROMES];
  memset(ents, 0, sizeof(ents));

  // the aerodromes, after the worldspawn, among the balloons that a scenario may set
  int32_t i = 0;
  for (const ListNode *node = defs->head->next; node; node = node->next) {
    const Entity *def = node->element;

    if (Str_CompareN(Entity_Value(def, "classname")->string, "func_aerodrome", 14)) {
      continue;
    }

    ck_assert_int_lt(i, MAX_CAPPY_AERODROMES);
    GameEntity *ent = &ents[i++];
    ent->def = def;
    ent->classname = Entity_Value(def, "classname")->string;
    ent->model = Entity_Value(def, "model")->nullableString;
    ent->s.origin = Entity_Value(def, "origin")->vec3;
    ent->s.number = i;

    testScenarioField = Str_CompareN(Entity_Value(def, "targetname")->string, "air_", 4) != 0;
    G_func_aerodrome(ent);
  }

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  return true;
}

/**
 * @brief An aerodrome that keeps no aircraft is idle, and is no aerodrome of the level: the map carries every field
 * that its scenarios might use, and a scenario sets the aircraft of those it flies from. A point, which has an origin
 * and no brush, is an aerodrome aloft.
 */
START_TEST(scenario_idles_aerodrome)
{
  List *defs = Entity_LoadAll(cappyAerodromes);
  Entity_Overlay(defs,
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Bertangles\" \"targetname\" \"bertangles\" \"origin\" \"-6800 3300 520\" "
    "\"mins\" \"-300 -150 -5\" \"maxs\" \"300 150 25\" \"aircraft\" \"sopwith-camel\" }\n"
    "{ \"classname\" \"func_aerodrome_team2\" \"name\" \"Cappy\" \"targetname\" \"cappy\" \"origin\" \"6600 1300 420\" "
    "\"mins\" \"-300 -150 -5\" \"maxs\" \"300 150 25\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Air start\" \"targetname\" \"air\" \"origin\" \"-4000 0 1400\" \"aircraft\" \"sopwith-camel\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Ground\" \"targetname\" \"ground\" \"origin\" \"-7000 3000 500\" "
    "\"mins\" \"-400 -150 -10\" \"maxs\" \"400 150 30\" \"aircraft\" \"sopwith-camel\" }\n",
    "test");

  gi.EntityValue = Entity_Value;
  gi.Warn = Test_ScenarioWarn;
  gi.SetModel = Test_ScenarioSetModel;
  gi.LinkEntity = Test_ScenarioLinkEntity;
  gi.BoxContents = Test_ScenarioBoxContents;

  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  gameNumAerodromes = 0;
  testScenarioWarnings = 0;
  testScenarioField = true;

  static GameEntity ents[5];
  memset(ents, 0, sizeof(ents));

  int32_t i = 0;
  for (const ListNode *node = defs->head->next; node; node = node->next) {
    const Entity *def = node->element;
    ck_assert_int_lt(i, 5);
    GameEntity *ent = &ents[i++];
    ent->def = def;
    ent->classname = Entity_Value(def, "classname")->string;
    ent->model = Entity_Value(def, "model")->nullableString;
    ent->targetName = Entity_Value(def, "targetname")->nullableString;
    ent->s.origin = Entity_Value(def, "origin")->vec3;
    ent->s.number = i;
    G_func_aerodrome(ent);
  }

  // Bertangles, the point aloft and the field that a point bounds, which keep aircraft; Cappy keeps none, and is idle
  ck_assert_int_eq(3, gameNumAerodromes);
  ck_assert_str_eq("Bertangles", gameAerodromes[0].name);
  ck_assert(!gameAerodromes[0].air);
  ck_assert_str_eq("Air start", gameAerodromes[1].name);
  ck_assert(gameAerodromes[1].air);
  ck_assert(gameAerodromes[1].point);
  ck_assert_str_eq("Ground", gameAerodromes[2].name);
  ck_assert(!gameAerodromes[2].air);
  ck_assert(gameAerodromes[2].point);
  ck_assert(Vec3_Equal(MakeVec3(-7400.f, 2850.f, 490.f), gameAerodromes[2].entity->absBounds.mins));
  ck_assert(Vec3_Equal(MakeVec3(-6600.f, 3150.f, 530.f), gameAerodromes[2].entity->absBounds.maxs));
  ck_assert_int_eq(0, testScenarioWarnings);

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);
}
END_TEST

/**
 * @brief Cappy's sortie, which the Sortie menu rewrites for each flight, is a sandbox: each of its aerodromes, fields and
 * air starts alike, keeps every aircraft of its team, with no warning, and it flies a bomber raid from every field, along
 * waypoints that exist, which the enemy's field ends.
 */
START_TEST(sortie_keeps_every_aircraft_and_raids_from_every_field)
  {
    gameLevel.teams = true;

    if (!Test_SpawnScenario("sortie-template")) {
      fprintf(stderr, "sortie_keeps_every_aircraft_and_raids_from_every_field: SKIPPED: it is not in ACES_DATA\n");
      return;
    }

    ck_assert_int_eq(0, testScenarioWarnings);
    ck_assert_int_eq(10, gameNumAerodromes);

    int32_t fields = 0;
    for (int32_t a = 0; a < gameNumAerodromes; a++) {
      const GameAerodrome *aerodrome = &gameAerodromes[a];
      ck_assert_ptr_nonnull(aerodrome->team);
      fields += aerodrome->air ? 0 : 1;

      Test_ForEachAeroplane(i) {
        ck_assert_msg(!Pm_AircraftAllowed(i, aerodrome->team->id) || Pm_AircraftKept(aerodrome->aircraft, i),
                      "%s does not keep an aircraft of its team: %s", aerodrome->name, Pm_Aircraft(i)->name);
      }
    }
    ck_assert_int_eq(8, fields);

    char path[MAX_QPATH];
    ck_assert(Cm_ScenarioPath("maps/cappy.bsp", "sortie-template", path, sizeof(path)));

    char *string;
    ck_assert_int_gt(Fs_Load(path, (void **) &string), 0);
    List *defs = Entity_LoadAll(string);
    Fs_Free(string);

    // a flight from each field, along a route of two waypoints, the first of which targets the second
    int32_t flights = 0;
    for (const ListNode *node = defs->head; node; node = node->next) {
      const Entity *flight = node->element;
      if (Str_Compare(Entity_Value(flight, "classname")->string, "info_flight")) {
        continue;
      }
      flights++;

      const Entity *front = NULL, *target = NULL;
      for (const ListNode *other = defs->head; other; other = other->next) {
        const Entity *e = other->element;
        if (!Str_Compare(Entity_Value(e, "targetname")->string, Entity_Value(flight, "target")->string)) {
          front = e;
        }
      }
      ck_assert_ptr_nonnull(front);

      for (const ListNode *other = defs->head; other; other = other->next) {
        const Entity *e = other->element;
        if (!Str_Compare(Entity_Value(e, "targetname")->string, Entity_Value(front, "target")->string)) {
          target = e;
        }
      }
      ck_assert_ptr_nonnull(target);
      ck_assert_int_ne(0, Entity_Value(target, "spawnflags")->integer & 1);
    }
    ck_assert_int_eq(8, flights);

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);
  }
END_TEST

/**
 * @brief Each flight of each scenario takes off from an aerodrome that the scenario has, and that keeps
 * aircraft: a flight that names another never flies, and a level only warns of it.
 */
START_TEST(scenario_flights_have_their_aerodromes)
  {
    gi.EntityValue = Entity_Value;

    static TestScenarios scenarios;
    scenarios.count = 0;

    const char *maps[] = { "argonne", "cappy", "flanders", "grappa", "london", "st-mihiel", "verdun", "vosges" };
    for (size_t i = 0; i < lengthof(maps); i++) {
      char pattern[MAX_QPATH];
      snprintf(pattern, sizeof(pattern), "scenarios/%s/*.ent", maps[i]);
      Fs_Enumerate(pattern, Test_EnumerateScenarios, &scenarios);
    }

    if (scenarios.count == 0) {
      fprintf(stderr, "scenario_flights_have_their_aerodromes: SKIPPED: there are no scenarios in ACES_DATA\n");
      return;
    }

    int32_t missing = 0;
    for (int32_t i = 0; i < scenarios.count; i++) {
      char *string;
      ck_assert_int_gt(Fs_Load(scenarios.paths[i], (void **) &string), 0);
      List *defs = Entity_LoadAll(string);
      Fs_Free(string);

      for (const ListNode *node = defs->head; node; node = node->next) {
        const Entity *flight = node->element;
        if (Str_Compare(Entity_Value(flight, "classname")->string, "info_flight")) {
          continue;
        }

        const char *aerodrome = Entity_Value(flight, "aerodrome")->string;
        bool found = false;

        for (const ListNode *other = defs->head; other && !found; other = other->next) {
          const Entity *e = other->element;
          found = !strncmp(Entity_Value(e, "classname")->string, "func_aerodrome", strlen("func_aerodrome")) &&
                  !Str_CaseCompare(Entity_Value(e, "name")->string, aerodrome) &&
                  Entity_Value(e, "aircraft")->nullableString;
        }

        if (!found) {
          fprintf(stderr, "%s: %s takes off from %s, which is not an aerodrome of the scenario\n", scenarios.paths[i],
                  Entity_Value(flight, "name")->string, aerodrome);
          missing++;
        }
      }

      for (const ListNode *node = defs->head; node; node = node->next) {
        Entity_Free(node->element);
      }
      release(defs);
    }

    ck_assert_int_eq(0, missing);
  }
END_TEST

/**
 * @brief Each of cappy's scenarios sets what each of its aerodromes keeps, for its quarter, with no
 * warning: each aircraft one of the aerodrome's team's. Each team's field keeps all that its air
 * start does, and its two-seaters or bombers besides, which take off and climb; its air start keeps
 * armed aircraft only. Players and bots
 * alike spawn in an aircraft that their aerodrome keeps, whatever their `aircraft` asks for.
 */
START_TEST(scenario_aircraft_sets)
  {
    gameLevel.teams = true;

    for (size_t m = 0; m < lengthof(cappyScenarios); m++) {

      if (!Test_SpawnScenario(cappyScenarios[m].scenario)) {
        fprintf(stderr, "scenario_aircraft_sets: SKIPPED %s: it is not in ACES_DATA\n", cappyScenarios[m].scenario);
        continue;
      }

      ck_assert_int_eq(0, testScenarioWarnings);
      int32_t numAerodromes = 0;
      while (numAerodromes < MAX_CAPPY_AERODROMES && cappyScenarios[m].kept[numAerodromes]) {
        numAerodromes++;
      }
      ck_assert_int_eq(numAerodromes, gameNumAerodromes);

      for (int32_t a = 0; a < numAerodromes; a++) {
        const GameAerodrome *aerodrome = &gameAerodromes[a];
        const char *kept = cappyScenarios[m].kept[a];

        ck_assert_str_eq(kept, aerodrome->aircraft);
        ck_assert(aerodrome->air == !Str_CompareN(aerodrome->name, "Air start", 9));
        ck_assert_ptr_nonnull(aerodrome->team);

        Test_ForEachAeroplane(i) {
          if (Pm_AircraftKept(kept, i)) {
            ck_assert_msg(Pm_AircraftAllowed(i, aerodrome->team->id), "%s keeps %s, of the other team",
                          aerodrome->name, Pm_Aircraft(i)->name);
            ck_assert_msg(!aerodrome->air || Pm_Aircraft(i)->numGuns > 0, "%s keeps %s, which is unarmed",
                          aerodrome->name, Pm_Aircraft(i)->name);
          }
        }
      }

      // each team's air start keeps what its fields keep, and its fields keep two-seaters or bombers besides
      for (int32_t air = 0; air < numAerodromes; air++) {
        if (!gameAerodromes[air].air) {
          continue;
        }

        int32_t more = 0;
        Test_ForEachAeroplane(i) {
          const bool airKeeps = Pm_AircraftKept(cappyScenarios[m].kept[air], i);
          bool fieldsKeep = false;

          for (int32_t f = 0; f < numAerodromes; f++) {
            if (gameAerodromes[f].air || gameAerodromes[f].team != gameAerodromes[air].team) {
              continue;
            }
            if (Pm_AircraftKept(cappyScenarios[m].kept[f], i)) {
              fieldsKeep = true;
              if (!airKeeps) {
                // what a field keeps beyond its air start's fighters is its two-seaters, armed or not
                ck_assert_msg(Pm_Aircraft(i)->crew > 1 || Pm_Aircraft(i)->numGuns == 0,
                              "%s is kept by a field alone, and is a single-seat fighter", Pm_Aircraft(i)->name);
                more++;
              }
            }
          }

          ck_assert_msg(!airKeeps || fieldsKeep, "%s keeps %s, which no field of its team does",
                        gameAerodromes[air].name, Pm_Aircraft(i)->name);
        }
        ck_assert_int_gt(more, 0);
      }

      for (int32_t a = 0; a < numAerodromes; a++) {
        GameAerodrome *aerodrome = &gameAerodromes[a];

        // an aircraft of the aerodrome's team, which it does not keep
        int32_t unkept = -1;
        for (int32_t i = 0; i < Pm_NumAircraft() && unkept < 0; i++) {
          if (Pm_AircraftAllowed(i, aerodrome->team->id) && !Pm_AircraftKept(aerodrome->aircraft, i)) {
            unkept = i;
          }
        }
        ck_assert_int_ge(unkept, 0);

        char aircraft[MAX_QPATH];
        Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(unkept)->name);

        GameClient *cl = Test_Client(0, "aircraft", aircraft);
        cl->persistent.team = (GameTeam *) aerodrome->team;
        cl->ai = NULL;

        const int32_t flown = G_SpawnAircraft(cl, aerodrome);
        ck_assert(Pm_AircraftKept(aerodrome->aircraft, flown));

        // a bot, alone, crews the field's two-seater, and never a bomber
        struct GameAi bot;
        cl->ai = &bot;
        for (int32_t i = 0; i < 50; i++) {
          const int32_t spawned = G_SpawnAircraft(cl, aerodrome);
          ck_assert_msg(Pm_AircraftKept(aerodrome->aircraft, spawned), "a bot at %s flies %s",
                        aerodrome->name, Pm_Aircraft(spawned)->name);
          ck_assert_msg(Pm_Aircraft(spawned)->numGuns > 0 || Pm_Aircraft(spawned)->crew == 2, "a bot at %s flies %s",
                        aerodrome->name, Pm_Aircraft(spawned)->name);
        }
        cl->ai = NULL;
      }
    }
  }
END_TEST

/**
 * @brief The music that the level has set.
 */
static char musicStrings[MAX_MUSICS][MAX_STRING_CHARS];

static void Test_SetMusicString(const int32_t index, const char *string) {

  ck_assert_int_ge(index, CS_MUSICS);
  ck_assert_int_lt(index, CS_MUSICS + MAX_MUSICS);
  ck_assert_str_eq(musicStrings[index - CS_MUSICS], "");

  Str_Copy(musicStrings[index - CS_MUSICS], string, MAX_STRING_CHARS);
}

/**
 * @brief The Entente has six tracks, and the Central Powers three.
 */
static void Test_EnumerateMusic(const char *pattern, FsEnumerator func, void *data) {

  const bool entente = !strcmp(pattern, "music/aces/entente/*.ogg");
  ck_assert(entente || !strcmp(pattern, "music/aces/central/*.ogg"));

  for (int32_t i = 0; i < (entente ? 6 : 3); i++) {
    func(va("music/aces/%s/%d.ogg", entente ? "entente" : "central", i), data);
  }
}

/**
 * @brief A level that names no music has as many of a team's tracks as it has room for, each once, and one that names its
 * own keeps it.
 */
START_TEST(level_music_is_shared_by_the_teams)
  {
    gi.EnumerateFiles = Test_EnumerateMusic;
    gi.SetConfigString = Test_SetMusicString;

    memset(musicStrings, 0, sizeof(musicStrings));
    *gameLevel.music = '\0';

    G_LevelMusic();

    int32_t entente = 0, central = 0;
    for (int32_t i = 0; i < MAX_MUSICS; i++) {

      entente += Str_HasPrefix(musicStrings[i], GAME_ENTENTE_MUSIC);
      central += Str_HasPrefix(musicStrings[i], GAME_CENTRAL_MUSIC);

      for (int32_t j = 0; j < i; j++) {
        ck_assert(!*musicStrings[i] || strcmp(musicStrings[i], musicStrings[j]));
      }
    }

    ck_assert_int_eq(entente, MAX_MUSICS / 2);
    ck_assert_int_eq(central, 3);

    memset(musicStrings, 0, sizeof(musicStrings));
    Str_Copy(gameLevel.music, "aces/central/0", sizeof(gameLevel.music));

    G_LevelMusic();
    ck_assert_str_eq(musicStrings[0], "");

    *gameLevel.music = '\0';
  }
END_TEST

START_TEST(brief_keeps_its_new_lines)
  {
    // a scenario's brief runs over several lines, which its \n escapes make; the respawn menu shows them
    List *defs = Entity_LoadAll("{\n\"classname\" \"worldspawn\"\n\"brief\" \"Hold the air.\nTen minutes wins.\"\n}\n");
    const Entity *def = defs->head->element;

    ck_assert_str_eq(Entity_Value(def, "brief")->nullableString, "Hold the air.\nTen minutes wins.");

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameScenarioTests(TCase *tcase) {

  tcase_add_test(tcase, scenario_flights_have_their_aerodromes);
  tcase_add_test(tcase, scenario_aircraft_sets);
  tcase_add_test(tcase, sortie_keeps_every_aircraft_and_raids_from_every_field);
  tcase_add_test(tcase, scenario_idles_aerodrome);
  tcase_add_test(tcase, level_music_is_shared_by_the_teams);
  tcase_add_test(tcase, brief_keeps_its_new_lines);
}
