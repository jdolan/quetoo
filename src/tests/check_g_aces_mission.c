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
 * @brief Tests of the missions, and of the campaigns that aces-data ships.
 */

/**
 * @brief Test entry point.
 */
/**
 * @brief Reads a mission of the worldspawn's keys, whose player, a pilot of the Entente, is in the air.
 * @return The player.
 */
static GameClient *Test_Mission(const char *keys) {

  static GameEntity world;
  memset(&world, 0, sizeof(world));

  List *defs = Entity_LoadAll(va("{ \"classname\" \"worldspawn\" %s }", keys));
  world.def = defs->head->element;
  ge.entities[0] = &world;

  gi.EntityValue = Entity_Value;
  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Warn = Test_ScenarioWarn;

  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  gameLevel.teams = true;
  gameLevel.numTeams = 2;

  gameAerodromes[0].team = &gameTeamList[TEAM_RED];
  Str_Copy(gameAerodromes[0].aircraft, "airco-dh2 nieuport-11", sizeof(gameAerodromes[0].aircraft));

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());

  G_InitMission();

  return cl;
}

/**
 * @return The value of the key in the published mission.
 */
static const char *Test_MissionValue(const char *key) {

  static char value[MAX_INFO_STRING_VALUE];
  InfoString_Get(testMissionString, key, value, sizeof(value));

  return value;
}

/**
 * @return True for the one livery that the tests' Airco DH.2 has.
 */
static bool Test_LiveryExists(const char *path) {
  return !Str_Compare(path, "models/aircraft/airco-dh2/rfc.skin");
}

/**
 * @brief Loads a campaign mission's scenario as the server does, its aerodromes, flights, routes, objectives and
 * patrols alike, and reads its rules for a player of its team, who is in the air.
 * @return The player.
 */
static GameClient *Test_Campaign(const char *path, const char *map) {

  char *string;
  ck_assert_msg(Fs_Load(path, (void **) &string) > 0, "%s is in the campaign, but not in ACES_DATA", path);

  List *defs = Entity_LoadAll(va("{ \"classname\" \"worldspawn\" \"message\" \"%s\" }\n", map));
  Entity_Overlay(defs, string, path);
  Fs_Free(string);

  Test_SetUpGame();

  gi.EntityValue = Entity_Value;
  gi.Warn = Test_ScenarioWarn;
  gi.SetModel = Test_ScenarioSetModel;
  gi.LinkEntity = Test_ScenarioLinkEntity;
  gi.BoxContents = Test_ScenarioBoxContents;
  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.FileExists = Fs_Exists;

  memset(&gameScenario, 0, sizeof(gameScenario));
  gameNumAerodromes = 0;
  G_ResetObjectives();
  testScenarioWarnings = 0;
  *testMissionString = '\0';

  gameLevel.teams = true;
  gameLevel.numTeams = 2;
  gameLevel.singleLife = true;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));

  static GameEntity world, ents[128];
  memset(&world, 0, sizeof(world));
  memset(ents, 0, sizeof(ents));
  world.def = defs->head->element;
  ge.entities[0] = &world;

  size_t n = 0;
  for (const ListNode *node = defs->head->next; node; node = node->next) {
    const Entity *def = node->element;
    const char *classname = Entity_Value(def, "classname")->string;

    void (*spawn)(GameEntity *) = NULL;
    if (!Str_CompareN(classname, "func_aerodrome", strlen("func_aerodrome"))) {
      spawn = G_func_aerodrome;
      testScenarioField = Entity_Value(def, "mins")->nullableString != NULL;
    } else if (!Str_Compare(classname, "info_waypoint")) {
      spawn = G_info_waypoint;
    } else if (!Str_Compare(classname, "info_flight")) {
      spawn = G_info_flight;
    } else if (!Str_Compare(classname, "func_objective")) {
      spawn = G_func_objective;
    } else if (!Str_Compare(classname, "func_cap")) {
      spawn = G_func_cap;
    } else {
      continue;
    }

    ck_assert_uint_lt(n, lengthof(ents));
    GameEntity *ent = &ents[n++];
    ent->def = def;
    ent->classname = classname;
    ent->inUse = true;
    ent->model = Entity_Value(def, "model")->nullableString;
    ent->s.origin = Entity_Value(def, "origin")->vec3;
    ent->s.number = (int32_t) n;
    spawn(ent);
  }

  G_InitFlights();

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());

  G_InitMission();

  return cl;
}

/**
 * @brief Each mission of each campaign can be won by its own rules. The level loads it without a warning; its
 * player has a field and an aircraft of their team; each of its flights has an aerodrome, a route and aircraft
 * of its team; and a player who does all that it asks, shoots down what it asks, meets its objective, and comes
 * home, its escort with them, wins it, and not before.
 */
START_TEST(campaign_missions_can_be_won)
  {
    char *list;
    if (Fs_Load("practice-britain.lst", (void **) &list) <= 0) {
      fprintf(stderr, "campaign_missions_can_be_won: SKIPPED: there is no campaign in ACES_DATA\n");
      return;
    }

    static char missions[64][2][64];
    size_t count = 0;
    char map[64] = "";

    char *lines = NULL;
    for (char *line = strtok_r(list, "\n", &lines); line; line = strtok_r(NULL, "\n", &lines)) {
      char key[64] = "", value[64] = "";
      if (sscanf(line, " %63s %63s", key, value) != 2) {
        continue;
      }
      if (!Str_Compare(key, "name")) {
        Str_Copy(map, value, sizeof(map));
      } else if (!Str_Compare(key, "scenario")) {
        ck_assert_uint_lt(count, lengthof(missions));
        Str_Copy(missions[count][0], map, sizeof(map));
        Str_Copy(missions[count][1], value, sizeof(value));
        count++;
      }
    }
    Fs_Free(list);
    ck_assert_uint_gt(count, 0);

    for (size_t i = 0; i < count; i++) {
      char path[MAX_QPATH];
      ck_assert(Cm_ScenarioPath(va("maps/%s.bsp", missions[i][0]), missions[i][1], path, sizeof(path)));

      GameClient *cl = Test_Campaign(path, missions[i][0]);

      ck_assert_msg(!testScenarioWarnings, "%s: the level warns", path);

      // G_LevelOption takes no setting above INT16_MAX, a date for a cloud_seed among them
      for (const Entity *pair = ge.entities[0]->def; pair; pair = pair->next) {
        ck_assert_msg(!(pair->parsed & ENTITY_FLOAT) || pair->value <= INT16_MAX,
                      "%s: the worldspawn's %s is %s, above %d", path, pair->key, pair->string, INT16_MAX);
      }

      ck_assert_msg(G_MissionTeam() == &gameTeamList[TEAM_RED], "%s: it is no mission of the Entente", path);
      ck_assert_msg(*Test_MissionValue("field"), "%s: the player has no field", path);
      ck_assert_msg(!Str_Compare(Test_MissionValue("livery"), Entity_Value(ge.entities[0]->def, "mission_livery")->string),
                    "%s: the player is not in the mission's livery", path);

      int32_t aircraft;
      ck_assert_msg(G_AircraftChoice(Test_MissionValue("aircraft"), 0, &aircraft, NULL, 0) &&
                    Pm_AircraftAllowed(aircraft, TEAM_RED), "%s: the player has no aircraft", path);

      for (int32_t f = 0; f < gameScenario.numFlights; f++) {
        const GameInfoFlight *flight = &gameScenario.flights[f];
        ck_assert_msg(flight->state == G_FLIGHT_WAITING, "%s: %s never flies", path, flight->name);

        char types[sizeof(flight->aircraft)], *type = NULL;
        Str_Copy(types, flight->aircraft, sizeof(types));
        for (char *word = strtok_r(types, " ", &type); word; word = strtok_r(NULL, " ", &type)) {
          char livery[MAX_QPATH];
          ck_assert_msg(G_AircraftChoice(word, 0, &aircraft, livery, sizeof(livery)), "%s: no %s", path, word);
          // an airship is no one's to choose, but a flight's to fly, and the Germans' alone
          ck_assert_msg(Pm_Aircraft(aircraft)->airship ? flight->aerodrome->team->id == TEAM_BLUE
                                                       : Pm_AircraftAllowed(aircraft, flight->aerodrome->team->id),
                        "%s: %s may not fly the %s", path, flight->name, word);
          ck_assert_msg(!*livery || !Str_Compare(livery, "default") ||
                        Fs_Exists(va("models/aircraft/%s/%s.skin", Pm_AircraftModel(Pm_Aircraft(aircraft)), livery)),
                        "%s: %s asks for %s, which has no such livery", path, flight->name, word);
        }
      }

      const Entity *world = ge.entities[0]->def;
      ck_assert_msg(!G_CheckMission(), "%s: won before it begins", path);

      const char *objective = Entity_Value(world, "mission_objective")->string;
      for (int32_t o = 0; *objective && o < gameNumObjectives; o++) {
        if (!Str_Compare(gameObjectives[o].name, objective)) {
          for (int32_t e = 0; e < Maxi(1, gameObjectives[o].count); e++) {
            G_Objective_Event(objective, &gameTeamList[TEAM_RED], cl);
          }
        }
      }

      cl->persistent.frags = Entity_Value(world, "mission_downs")->integer;

      const char *escort = Entity_Value(world, "mission_escort")->string;
      for (int32_t f = 0; *escort && f < gameScenario.numFlights; f++) {
        GameInfoFlight *flight = &gameScenario.flights[f];
        if (!Str_Compare(flight->name, escort)) {
          for (int32_t c = 0; c < flight->count; c++) {
            flight->home[c] = true;
          }
        }
      }

      G_MissionFlightEnded(cl, FLIGHT_HOME);

      ck_assert_msg(G_CheckMission(), "%s: it is not won: %s", path, testMissionString);
      ck_assert_msg(!Str_Compare(Test_MissionValue("won"), "1"), "%s: it is not won: %s", path, testMissionString);
    }
  }
END_TEST

/**
 * @brief A mission's `mission_livery` is published, for the client games to choose for its player; one that the
 * aircraft has not is warned of, and its default chosen instead.
 */
START_TEST(mission_names_a_livery) {

  gameLevel.singleLife = true;
  gi.FileExists = Test_LiveryExists;
  testScenarioWarnings = 0;

  Test_Mission("\"mission_team\" \"Entente\" \"mission_livery\" \"rfc\"");
  ck_assert_str_eq(Test_MissionValue("livery"), "rfc");
  ck_assert_int_eq(testScenarioWarnings, 0);

  Test_Mission("\"mission_team\" \"Entente\" \"mission_livery\" \"nungesser\"");
  ck_assert_str_eq(Test_MissionValue("livery"), "default");
  ck_assert_int_eq(testScenarioWarnings, 1);

  Test_Mission("\"mission_team\" \"Entente\"");
  ck_assert_str_eq(Test_MissionValue("livery"), "");

} END_TEST

/**
 * @brief A mission is a single life's: without, the level is a match as ever.
 */
START_TEST(mission_is_a_single_life) {

  Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");

  ck_assert_ptr_null(G_MissionTeam());
  ck_assert_str_eq(testMissionString, "");

} END_TEST

/**
 * @brief A mission finds its team before the level has counted its teams, as it has not where neither its map
 * list entry nor its worldspawn says how many there are.
 */
START_TEST(mission_finds_its_team_uncounted) {

  Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");

  gameLevel.singleLife = true;
  gameLevel.numTeams = -1;
  G_InitMission();

  ck_assert_ptr_eq(G_MissionTeam(), &gameTeamList[TEAM_RED]);

} END_TEST

/**
 * @brief A mission is won by its player's victories, whatever any team scores; the client games are told what
 * the player flies, and where from.
 */
START_TEST(mission_wins_by_its_downs) {

  gameLevel.singleLife = true;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"2\"");

  ck_assert_ptr_eq(G_MissionTeam(), &gameTeamList[TEAM_RED]);
  ck_assert_str_eq(Test_MissionValue("aircraft"), "airco-dh2");
  ck_assert_str_eq(Test_MissionValue("field"), gameAerodromes[0].name);
  ck_assert_str_eq(Test_MissionValue("won"), "");

  gameLevel.scoreLimit = 1;
  gameTeamList[TEAM_BLUE].frags = 100;
  cl->persistent.frags = 1;
  ck_assert(!G_CheckWinner_Aces());

  // it is won, and the player has a last minute to fly
  cl->persistent.frags = 2;
  ck_assert(!G_CheckWinner_Aces());
  ck_assert(gameLevel.decided);
  ck_assert_str_eq(Test_MissionValue("won"), "1");
  ck_assert_str_eq(testCenterPrinted[TEAM_RED], "Mission accomplished");

  // which their flight's end cuts short, and does not lose them the mission
  G_MissionFlightEnded(cl, FLIGHT_KILLED);
  ck_assert(G_CheckWinner_Aces());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  // one that is won as they land is over at once
  gameLevel.decided = false;
  cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"2\" \"mission_home\" \"1\"");
  cl->persistent.frags = 2;
  ck_assert(!G_CheckWinner_Aces());
  ck_assert(!gameLevel.decided);
  G_MissionFlightEnded(cl, FLIGHT_HOME);
  ck_assert(G_CheckWinner_Aces());

} END_TEST

/**
 * @brief The player's one flight ends once, however it ends: what of their own part is undone then is never
 * done, and nothing after wins the mission. A mission that ends at home is won by landing there alone.
 */
START_TEST(mission_ends_with_the_flight) {

  static const GameFlightEnd ends[] = {
    FLIGHT_HOME, FLIGHT_BEHIND_LINES, FLIGHT_FINISHED, FLIGHT_CAPTURED, FLIGHT_KILLED
  };

  gameLevel.singleLife = true;

  for (size_t i = 0; i < lengthof(ends); i++) {

    // the victory still to be had as the flight ends
    GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\" \"mission_home\" \"1\"");
    cl->persistent.frags = 0;
    G_MissionFlightEnded(cl, ends[i]);
    ck_assert(!G_CheckMission());

    cl->persistent.frags = 1;
    ck_assert(!G_CheckMission());
    ck_assert_str_eq(Test_MissionValue("won"), "0");

    // and had as it ends, with home asked
    cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\" \"mission_home\" \"1\"");
    cl->persistent.frags = 1;
    ck_assert(!G_CheckMission());

    G_MissionFlightEnded(cl, ends[i]);
    ck_assert(G_CheckMission() == (ends[i] == FLIGHT_HOME));
    ck_assert_str_eq(Test_MissionValue("won"), ends[i] == FLIGHT_HOME ? "1" : "0");
  }

} END_TEST

/**
 * @brief A mission's objective is met by the player's own progress toward it, or, where a patrol or a field
 * counts toward it, by their team's.
 */
START_TEST(mission_wins_by_its_objective) {

  gameLevel.singleLife = true;

  memset(gameObjectives, 0, sizeof(gameObjectives));
  gameNumObjectives = 1;
  Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
  gameObjectives[0].count = 2;

  const char *keys = "\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"";
  GameClient *cl = Test_Mission(keys);

  // a wingman's balloons are not the player's
  GameClient *wingman = Test_Flier(1, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
  wingman->ai = (ident) wingman;
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], wingman);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], wingman);
  ck_assert(!G_CheckMission());

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], cl);
  ck_assert(!G_CheckMission());

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], cl);
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  // a patrol held counts toward it: the team's progress, which outlasts the player's flight, wins it
  gameNumCaps = 1;
  Str_Copy(gameCaps[0].objective, "Balloon Bust", sizeof(gameCaps[0].objective));
  gameObjectives[0].progress[TEAM_RED] = 0;

  cl = Test_Mission(keys);
  G_MissionFlightEnded(cl, FLIGHT_HOME);
  ck_assert(!G_CheckMission());

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  ck_assert(G_CheckMission());
  gameNumCaps = 0;

  // as does a flight's crew lost, which nobody is credited with
  memset(&gameScenario, 0, sizeof(gameScenario));
  gameScenario.numFlights = 1;
  Str_Copy(gameScenario.flights[0].objective, "Balloon Bust", sizeof(gameScenario.flights[0].objective));
  gameObjectives[0].progress[TEAM_RED] = 0;

  Test_Mission(keys);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  ck_assert(G_CheckMission());

  gameNumObjectives = 0;
  memset(&gameScenario, 0, sizeof(gameScenario));

} END_TEST

/**
 * @brief The enemy completes nothing in a mission: it tells no one, and leaves the player's team to meet it.
 */
START_TEST(mission_objective_is_only_its_teams) {

  gameLevel.singleLife = true;

  memset(gameObjectives, 0, sizeof(gameObjectives));
  gameNumObjectives = 1;
  Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
  gameObjectives[0].count = 1;

  Test_Mission("\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"");

  testBroadcast[0] = '\0';
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_BLUE], NULL);
  ck_assert_int_eq(gameObjectives[0].progress[TEAM_BLUE], 1);
  ck_assert_ptr_null(gameObjectives[0].winner);
  ck_assert_str_eq(testBroadcast, "");

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  ck_assert_ptr_eq(gameObjectives[0].winner, &gameTeamList[TEAM_RED]);
  ck_assert_str_eq(testBroadcast, "The Entente complete the Balloon Bust objective\n");

  gameNumObjectives = 0;

} END_TEST

/**
 * @brief Where only the player's own progress toward the objective counts, the mission keeps what counts toward it
 * to them; where the team's does, it keeps nothing.
 */
START_TEST(mission_keeps_its_targets_for_the_player) {

  gameLevel.singleLife = true;

  memset(gameObjectives, 0, sizeof(gameObjectives));
  gameNumObjectives = 1;
  Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
  gameObjectives[0].count = 1;

  const char *keys = "\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"";
  Test_Mission(keys);

  ck_assert(G_MissionKeeps(&gameTeamList[TEAM_RED], "Balloon Bust"));
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_BLUE], "Balloon Bust"));
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_RED], ""));

  gameNumCaps = 1;
  Str_Copy(gameCaps[0].objective, "Balloon Bust", sizeof(gameCaps[0].objective));
  Test_Mission(keys);
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_RED], "Balloon Bust"));
  gameNumCaps = 0;

  // a level that is no mission keeps nothing
  Test_Mission("");
  ck_assert(!G_MissionKeeps(NULL, ""));
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_RED], "Balloon Bust"));

  gameNumObjectives = 0;

} END_TEST

/**
 * @brief A bot of a mission's team does not hunt a balloon that only its player's own burning counts.
 */
START_TEST(bots_leave_a_missions_balloon_to_its_player)
  {
    gameLevel.singleLife = true;

    memset(gameObjectives, 0, sizeof(gameObjectives));
    gameNumObjectives = 1;
    Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
    gameObjectives[0].count = 1;
    Test_Mission("\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"");

    // the field that the mission's helper gives the team stands nowhere, and the bot's alarms would look for it
    gameAerodromes[0].team = NULL;

    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"1500\" \"objective\" \"Balloon Bust\" }",
                      &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const Vec3 start = Vec3_Add(testBalloonEntity.s.origin, MakeVec3(-5000.f, 0.f, 0.f));
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), start);
    p->flying = p->departed = true;
    testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_int_eq(p->hunt, 0);

    // and in a match, it does
    gameLevel.singleLife = false;
    gi.EntityValue = Entity_Value;
    G_InitMission();
    gi.EntityValue = Test_ChartBounds;

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_int_eq(p->hunt, 1);

    gameNumObjectives = 0;
  }
END_TEST

/**
 * @brief A mission still open at the time limit is lost, and one already decided stays as it is.
 */
START_TEST(mission_is_lost_out_of_time) {

  gameLevel.singleLife = true;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");

  G_AnnounceTimeLimit();
  ck_assert_str_eq(Test_MissionValue("won"), "0");
  ck_assert_str_eq(Test_MissionValue("reason"), "out of time");

  cl->persistent.frags = 1;
  ck_assert(!G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "0");

  cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");
  cl->persistent.frags = 1;
  ck_assert(G_CheckMission());

  G_AnnounceTimeLimit();
  ck_assert_str_eq(Test_MissionValue("won"), "1");
  ck_assert_str_eq(Test_MissionValue("reason"), "");

} END_TEST

/**
 * @brief A mission's flights are not to be claimed: its player flies their own aircraft.
 */
START_TEST(mission_keeps_its_flights) {

  memset(&gameScenario, 0, sizeof(gameScenario));
  gameScenario.numFlights = 1;
  gameScenario.flights[0].aerodrome = &gameAerodromes[0];
  gameScenario.flights[0].count = 1;
  gameScenario.flights[0].state = G_FLIGHT_HOLDING;

  gameLevel.singleLife = true;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\"");
  cl->persistent.team = &gameTeamList[TEAM_RED];
  cl->entity->dead = true;

  ck_assert(!G_Flight_Claim(cl, -1));
  ck_assert_ptr_null(gameScenario.flights[0].crews[0]);

  memset(&gameScenario, 0, sizeof(gameScenario));

} END_TEST

/**
 * @brief An escort is won once enough of its flight gets home, all of it unless the mission says fewer, and lost,
 * ending the level, once too few are left who can, though their crews fly again.
 */
START_TEST(mission_escorts_a_flight) {

  GameInfoFlight *flight = &gameScenario.flights[0];
  memset(&gameScenario, 0, sizeof(gameScenario));
  gameScenario.numFlights = 1;
  Str_Copy(flight->name, "the Quirks", sizeof(flight->name));
  flight->aerodrome = &gameAerodromes[0];
  flight->count = 3;

  gameLevel.singleLife = true;
  GameClient *home = Test_Mission("\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\"");
  ck_assert(!G_CheckMission());

  // the player home before their charges: nothing is decided, and the client games are told what is still out
  G_MissionFlightEnded(home, FLIGHT_HOME);
  ck_assert(!G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "");
  ck_assert_str_eq(Test_MissionValue("escort"), "the Quirks");

  flight->home[0] = flight->home[1] = true;
  ck_assert(!G_CheckMission());

  flight->home[2] = true;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  // one of them shot down is lost, though its crew is back in the air, and home, by the time the rest are
  memset(flight->home, 0, sizeof(flight->home));
  Test_Mission("\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\"");
  flight->down[0] = true;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "0");

  // as it is where the player had yet to join
  flight->down[0] = false;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\"");
  cl->persistent.spectator = true;
  flight->down[0] = true;
  ck_assert(!G_CheckMission());

  flight->down[0] = false;
  cl->persistent.spectator = false;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "0");

  // of which two must get home
  const char *keys = "\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\" \"mission_escort_home\" \"2\"";
  flight->down[0] = false;
  Test_Mission(keys);
  flight->down[0] = true;
  ck_assert(!G_CheckMission());
  flight->down[0] = false;

  flight->home[0] = flight->home[1] = true;
  ck_assert(!G_CheckMission());

  flight->home[2] = true;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  memset(&gameScenario, 0, sizeof(gameScenario));

} END_TEST

/**
 * @brief A practice game, which a sortie and a campaign mission are, announces no one's coming or going, bots'
 * or the player's, and a match of several players announces every one's.
 */
START_TEST(practice_game_announces_no_one) {

  GameClient bot = { .ai = (GameAi *) &bot }, player = { 0 };

  gameLevel.practice = true;
  ck_assert(!G_ClientAnnounced_Aces(&bot));
  ck_assert(!G_ClientAnnounced_Aces(&player));

  gameLevel.practice = false;
  ck_assert(G_ClientAnnounced_Aces(&bot));
  ck_assert(G_ClientAnnounced_Aces(&player));

} END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameMissionTests(TCase *tcase) {

  tcase_add_test(tcase, practice_game_announces_no_one);
  tcase_add_test(tcase, bots_leave_a_missions_balloon_to_its_player);
  tcase_add_test(tcase, mission_names_a_livery);
  tcase_add_test(tcase, mission_is_a_single_life);
  tcase_add_test(tcase, mission_finds_its_team_uncounted);
  tcase_add_test(tcase, mission_wins_by_its_downs);
  tcase_add_test(tcase, mission_ends_with_the_flight);
  tcase_add_test(tcase, mission_wins_by_its_objective);
  tcase_add_test(tcase, mission_objective_is_only_its_teams);
  tcase_add_test(tcase, mission_keeps_its_targets_for_the_player);
  tcase_add_test(tcase, mission_keeps_its_flights);
  tcase_add_test(tcase, mission_escorts_a_flight);
  tcase_add_test(tcase, mission_is_lost_out_of_time);
  tcase_add_test(tcase, campaign_missions_can_be_won);
}
