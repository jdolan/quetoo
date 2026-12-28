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
 * @brief Tests of where a pilot starts, in what aircraft, and how they change it.
 */

/**
 * @brief A pilot who spawned earlier in the same frame holds their spawn point, though their movement is
 * not yet PM_NORMAL, which only their first move makes it: the next pilot is given another point, rather
 * than spawned into them.
 */
START_TEST(spawn_point_taken_this_frame) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[1].s.origin = MakeVec3(500.f, 0.f, 1000.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  GameClient *first = Test_Client(0, NULL, NULL);
  first->ps.pmState.type = PM_DEAD;
  testEntities[0].solid = SOLID_BOX;
  testEntities[0].s.origin = spots[0].s.origin;

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], 0, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }
} END_TEST

/**
 * @brief A pilot who spawned earlier in the same frame stands where G_ClientSpawn put them, the step
 * height above their spawn point, facing as the point faces, which their entity's angles do not yet: the
 * next pilot, in an aircraft whose wingspan is less than that height, is still given another point. At a
 * level's start every bot spawns in one frame, and two fighters given one point collided as they arrived.
 */
START_TEST(spawn_point_taken_this_frame_lifted) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[0].s.angles = MakeVec3(0.f, 180.f, 0.f);
  spots[1].s.origin = MakeVec3(500.f, 0.f, 1000.f);
  spots[1].s.angles = MakeVec3(0.f, 180.f, 0.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  // the smallest aircraft there is, whose wingspan the step height exceeds by more than the room
  int32_t index = 0;
  for (int32_t i = 1; i < Pm_NumAircraft(); i++) {
    if (Pm_Wingspan(Pm_Aircraft(i)) < Pm_Wingspan(Pm_Aircraft(index))) {
      index = i;
    }
  }
  ck_assert_float_lt(Pm_Wingspan(Pm_Aircraft(index)), PM_STEP_HEIGHT - 5.f);

  GameClient *first = Test_Client(0, NULL, NULL);
  first->ps.pmState.type = PM_DEAD;
  first->ps.pmState.flags = PMF_TIME_TELEPORT;
  first->ps.pmState.viewAngles = spots[0].s.angles;
  gameAircraft[0].index = index;
  testEntities[0].solid = SOLID_BOX;
  testEntities[0].s.origin = Vec3_Fmaf(spots[0].s.origin, PM_STEP_HEIGHT, Vec3_Up());

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], index, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }
} END_TEST

/**
 * @brief A pilot who spawned a moment ago, and has flown a little way at the height that they were lifted
 * to, still holds their spawn point: the next is lifted to the same height, and would spawn into them.
 */
START_TEST(spawn_point_taken_a_moment_ago) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[1].s.origin = MakeVec3(500.f, 0.f, 1000.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  const int32_t index = Pm_AircraftIndex("sopwith-camel");
  ck_assert_int_ge(index, 0);

  GameClient *first = Test_Client(0, NULL, NULL);
  first->ps.pmState.type = PM_NORMAL;
  gameAircraft[0].index = index;
  testEntities[0].solid = SOLID_BOX;
  testEntities[0].s.origin = MakeVec3(2.f, 0.f, 1000.f + PM_STEP_HEIGHT);
  testEntities[0].velocity = MakeVec3(50.f, 0.f, 0.f);

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], index, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }
} END_TEST

/**
 * @brief A spawn point that an aircraft flying through is about to pass is not clear, though it is far
 * from it now: the pilot is given the one that it will not pass, every time; and with none clear, the
 * spawn is still given, along the one that is clearest.
 */
START_TEST(spawn_point_in_the_way) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[1].s.origin = MakeVec3(0.f, 500.f, 1000.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  // an aircraft 60 m behind the first point, flying at it at 100 m/s
  Test_Client(0, NULL, NULL);
  testEntities[0].solid = SOLID_BOX;
  testEntities[0].s.origin = MakeVec3(-60.f, 0.f, 1000.f);
  testEntities[0].velocity = MakeVec3(100.f, 0.f, 0.f);

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], 0, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }

  // with it in the way of the only point there is, that is given anyway
  gameNumAerodromes = 1;
  gameAerodromes[0].spawnPoints.count = 1;
  spots[1].s.origin = spots[0].s.origin;

  GameClientSpawn spawn;
  memset(&spawn, 0, sizeof(spawn));
  ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], 0, &spawn), &gameAerodromes[0]);
  ck_assert(Vec3_Equal(spawn.origin, spots[0].s.origin));
} END_TEST

/**
 * @brief The places that a team's aircraft may spawn at are the spawn points of the aerodrome, and of the other open
 * aerodromes of its team's that keep the aircraft, each counted once; a field that is not clear has its places
 * taken; and an aerodrome aloft has as many as come.
 */
START_TEST(spawn_places_are_the_points_of_the_fields) {

  GameEntity spots[5];
  memset(spots, 0, sizeof(spots));
  GameEntity *first[] = { &spots[0], &spots[1], &spots[2] };
  GameEntity *second[] = { &spots[3], &spots[4] };

  for (int32_t i = 0; i < 5; i++) {
    spots[i].s.origin = MakeVec3(500.f * (i % 3), i < 3 ? 0.f : 2000.f, 0.f);
  }

  gameNumAerodromes = 2;
  gameAerodromes[0].spawnPoints.count = lengthof(first);
  gameAerodromes[0].spawnPoints.spots = first;
  gameAerodromes[1].spawnPoints.count = lengthof(second);
  gameAerodromes[1].spawnPoints.spots = second;
  Str_Copy(gameAerodromes[1].aircraft, PM_AIRCRAFT_ALL, sizeof(gameAerodromes[1].aircraft));

  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], 0, false), 5);
  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], 0, true), 5);

  // an aircraft standing on one of them takes its place, though the field has it still
  Test_Client(0, NULL, NULL);
  testEntities[0].solid = SOLID_BOX;
  testEntities[0].s.origin = spots[1].s.origin;
  testClients[0].ps.pmState.flags = PMF_ON_GROUND;

  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], 0, true), 4);
  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], 0, false), 5);

  // the other aerodrome is the team's, or none is
  gameLevel.teams = true;
  gameAerodromes[1].team = &gameTeamList[TEAM_RED];
  ck_assert_int_eq(G_SpawnPlaces(&gameTeamList[TEAM_RED], &gameAerodromes[0], 0, false), 5);
  ck_assert_int_eq(G_SpawnPlaces(&gameTeamList[TEAM_BLUE], &gameAerodromes[0], 0, false), 3);

  // and a field that keeps no such aircraft is not counted
  Str_Copy(gameAerodromes[1].aircraft, Pm_Aircraft(1)->name, sizeof(gameAerodromes[1].aircraft));
  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], 0, false), 3);

  // an aerodrome aloft holds all that come, in a line astern
  gameAerodromes[0].air = true;
  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], 0, true), INT32_MAX);
} END_TEST

/**
 * @brief At an aerodrome aloft, aircraft that find no room at its point spawn back along its heading in a line astern,
 * as far back as there is need: the first of a long line took a place that a dozen others already held.
 */
START_TEST(spawn_line_astern_is_as_long_as_it_needs) {

  GameEntity spot;
  memset(&spot, 0, sizeof(spot));
  spot.s.origin = MakeVec3(0.f, 0.f, 1000.f);

  GameEntity *pointers[] = { &spot };
  gameNumAerodromes = 1;
  gameAerodromes[0].air = true;
  gameAerodromes[0].spawnPoints.count = 1;
  gameAerodromes[0].spawnPoints.spots = pointers;

  // the smallest aircraft arrives behind the biggest, whose wingspan keeps it a few places off, each side
  int32_t small = 0, big = 0;
  Test_ForEachAeroplane(i) {
    if (Pm_Wingspan(Pm_Aircraft(i)) < Pm_Wingspan(Pm_Aircraft(small))) {
      small = i;
    }
    if (Pm_Wingspan(Pm_Aircraft(i)) > Pm_Wingspan(Pm_Aircraft(big))) {
      big = i;
    }
  }

  const float step = Pm_Wingspan(Pm_Aircraft(small)) + 5.f;
  const float reach = .5f * (Pm_Wingspan(Pm_Aircraft(small)) + Pm_Wingspan(Pm_Aircraft(big)));
  const int32_t blocked = (int32_t) ceilf((reach + 5.f) / step) - 1;

  // four of them, each a few places from the next, fill the places from the point to the ninth astern, or beyond
  ck_assert_int_ge(blocked, 2);

  for (int32_t n = 0; n < 4; n++) {
    Test_Client(n, NULL, NULL);
    testEntities[n].solid = SOLID_BOX;
    testEntities[n].s.origin = MakeVec3(-step * blocked * n, 0.f, 1000.f);
    testEntities[n].velocity = MakeVec3(1.2f * Pm_Aircraft(small)->stallSpeed, 0.f, 0.f);
    gameAircraft[n].index = big;
  }

  GameClient *next = Test_Client(4, NULL, NULL);

  GameClientSpawn spawn;
  memset(&spawn, 0, sizeof(spawn));
  ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], small, &spawn), &gameAerodromes[0]);

  // it is behind them all, and clear of each
  ck_assert_float_lt(spawn.origin.x, testEntities[3].s.origin.x);
  for (int32_t n = 0; n < 4; n++) {
    ck_assert_float_ge(Vec3_Distance(spawn.origin, testEntities[n].s.origin), reach + 5.f);
  }
} END_TEST

/**
 * @brief A pilot's `spawn` setting names an aerodrome, whatever its case, and gets it.
 */
START_TEST(spawn_names_aerodrome)
  {
    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      const GameClient *cl = Test_Client(0, "spawn", testNames[i]);
      ck_assert_ptr_eq(&gameAerodromes[i], G_SpawnAerodrome(cl));
    }

    const GameClient *cl = Test_Client(0, "spawn", "LILLE");
    ck_assert_ptr_eq(&gameAerodromes[2], G_SpawnAerodrome(cl));
  }
END_TEST

/**
 * @brief `any`, a name that is none's, or no setting at all, is any of the aerodromes that are open,
 * and an aerodrome with no spawn point is never one.
 */
START_TEST(spawn_any_is_an_open_aerodrome)
  {
    gameAerodromes[1].spawnPoints.count = 0;

    const char *settings[] = { "any", "Nowhere", NULL };

    for (size_t s = 0; s < lengthof(settings); s++) {
      memset(testClients[0].persistent.userInfo, 0, sizeof(testClients[0].persistent.userInfo));
      const GameClient *cl = settings[s] ? Test_Client(0, "spawn", settings[s]) : Test_Client(0, NULL, NULL);

      bool seen[3] = { 0 };
      for (int32_t i = 0; i < 100; i++) {
        const GameAerodrome *a = G_SpawnAerodrome(cl);
        ck_assert_ptr_nonnull(a);
        ck_assert_ptr_ne(&gameAerodromes[1], a);
        seen[a - gameAerodromes] = true;
      }

      ck_assert(seen[0] && seen[2]);
    }

    // the one that is named is not open
    const GameClient *cl = Test_Client(0, "spawn", testNames[1]);
    ck_assert_ptr_ne(&gameAerodromes[1], G_SpawnAerodrome(cl));
  }
END_TEST

/**
 * @brief A level with no aerodrome open has none to spawn at.
 */
START_TEST(spawn_none_open)
  {
    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      gameAerodromes[i].spawnPoints.count = 0;
    }

    ck_assert_ptr_null(G_SpawnAerodrome(Test_Client(0, "spawn", testNames[0])));
    ck_assert_ptr_null(G_SpawnAerodrome(Test_Client(1, NULL, NULL)));
  }
END_TEST

/**
 * @brief In team play, a pilot spawns at their own team's aerodromes and those of no team's, whatever
 * their `spawn` setting names.
 */
START_TEST(spawn_team_play)
  {
    gameLevel.teams = true;

    gameAerodromes[0].team = &gameTeamList[TEAM_RED];
    gameAerodromes[1].team = &gameTeamList[TEAM_BLUE];

    GameClient *cl = Test_Client(0, "spawn", testNames[1]);
    cl->persistent.team = &gameTeamList[TEAM_RED];

    // the other team's is not open to them
    for (int32_t i = 0; i < 50; i++) {
      ck_assert_ptr_ne(&gameAerodromes[1], G_SpawnAerodrome(cl));
    }

    // their own is
    Test_Client(0, "spawn", testNames[0]);
    ck_assert_ptr_eq(&gameAerodromes[0], G_SpawnAerodrome(cl));

    // and so is the one of no team's
    Test_Client(0, "spawn", testNames[2]);
    ck_assert_ptr_eq(&gameAerodromes[2], G_SpawnAerodrome(cl));

    // outside team play, all are
    gameLevel.teams = false;
    Test_Client(0, "spawn", testNames[1]);
    ck_assert_ptr_eq(&gameAerodromes[1], G_SpawnAerodrome(cl));
  }
END_TEST

/**
 * @brief A pilot flies the aircraft that their `aircraft` names, if the aerodrome keeps it.
 */
START_TEST(spawn_aircraft_is_asked)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);

    Test_ForEachAeroplane(i) {
      char aircraft[MAX_QPATH];
      Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(i)->name);

      const GameClient *cl = Test_Client(0, "aircraft", aircraft);
      ck_assert_int_eq(i, G_AircraftIndex(cl));
      ck_assert_int_eq(i, G_SpawnAircraft(cl, &gameAerodromes[0]));
      ck_assert_int_eq(i, G_SpawnAircraft(cl, NULL));
    }
  }
END_TEST

static void Test_PrepareSpawn(GameClient *cl, GameClientSpawn *spawn) {
}

/**
 * @brief An aircraft that a pilot is given starts with no wakes laid: those of the aircraft before it ended
 * where it flew, and would be closed from there, as a long streak that others fly through.
 */
START_TEST(spawn_aircraft_clears_wakes)
  {
    GameClient *cl = Test_Client(0, "aircraft", va("%s/default", Pm_Aircraft(0)->name));

    GameAircraftState *s = &gameAircraft[cl->ps.client];
    s->wakes[0][0].t1 = s->wakes[0][1].t1 = 123456;
    s->wakes[1][1].end = MakeVec3(9000.f, 0.f, 0.f);

    GameClientSpawn spawn = { 0 };
    gamePrevious.PrepareSpawn = Test_PrepareSpawn;
    G_PrepareSpawn_Aces(cl, &spawn);
    gamePrevious.PrepareSpawn = NULL;

    for (int32_t p = 0; p < MAX_AIRCRAFT_PROPELLERS; p++) {
      for (int32_t w = 0; w < 2; w++) {
        ck_assert_int_eq(0, s->wakes[p][w].t1);
        ck_assert(Vec3_Equal(Vec3_Zero(), s->wakes[p][w].end));
      }
    }
  }
END_TEST

/**
 * @brief A pilot's client info ends with the aircraft they fly, in the livery their `aircraft` asks
 * for if it is of that aircraft, and else in its default; a spectator's names none.
 */
START_TEST(client_info_is_the_aircraft)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 1);

    char info[MAX_INFO_STRING_STRING];

    GameClient *cl = Test_Client(0, "aircraft", va("%s/red", Pm_Aircraft(1)->name));
    gameAircraft[0].index = 1;

    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/red", Pm_Aircraft(1)->name), info);

    // the aircraft they fly, not the one they ask for, which waits for their next spawn
    gameAircraft[0].index = 0;
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/default", Pm_Aircraft(0)->name), info);

    // a livery is a name, and not a way out of the aircraft's directory
    Test_Client(0, "aircraft", va("%s/../red", Pm_Aircraft(0)->name));
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/default", Pm_Aircraft(0)->name), info);

    // a bot flies the livery its roster entry names, as a player the one they chose, and so does a crew
    // whose seat names its aircraft alone; else it flies the default
    GameAiRoster entry = { .name = "Udet" };
    InfoString_Set(entry.info, "aircraft", va("%s/blue", Pm_Aircraft(1)->name));
    struct GameAi bot = { .roster = &entry };
    cl->ai = &bot;
    gameAircraft[0].index = 1;
    Test_Client(0, "aircraft", va("%s/red", Pm_Aircraft(1)->name));
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/red", Pm_Aircraft(1)->name), info);

    Test_Client(0, "aircraft", Pm_Aircraft(1)->name);
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/blue", Pm_Aircraft(1)->name), info);

    InfoString_Set(entry.info, "aircraft", va("%s/blue", Pm_Aircraft(0)->name));
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/default", Pm_Aircraft(1)->name), info);
    cl->ai = NULL;

    cl->persistent.spectator = true;
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq("\\", info);
  }
END_TEST

/**
 * @brief An aircraft that the aerodrome does not keep is not flown from it: the pilot is given an armed
 * one that it does, the first for a player, and one of them for a bot.
 */
START_TEST(spawn_aircraft_is_kept)
  {
    // an aerodrome that keeps only the second aircraft
    ck_assert_int_gt(Pm_NumAircraft(), 2);
    const int32_t kept = 1;
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(kept)->name, sizeof(gameAerodromes[0].aircraft));

    char aircraft[MAX_QPATH];
    Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(0)->name);

    GameClient *cl = Test_Client(0, "aircraft", aircraft);

    const int32_t spawned = G_SpawnAircraft(cl, &gameAerodromes[0]);
    ck_assert_int_eq(kept, spawned);

    struct GameAi bot;
    cl->ai = &bot;
    for (int32_t i = 0; i < 20; i++) {
      ck_assert_int_eq(kept, G_SpawnAircraft(cl, &gameAerodromes[0]));
    }
  }
END_TEST

/**
 * @brief A bot whose own machines the field does not keep crews its two-seater while fewer than one in
 * four of the bots fly one, and otherwise flies its armed aircraft, as a player does.
 */
START_TEST(bot_crews_two_seater)
  {
    int32_t twoSeater = -1, armed = -1, asked = -1;
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      if (twoSeater < 0 && a->numGuns == 0 && a->crew == 2) {
        twoSeater = i;
      } else if (armed < 0 && a->numGuns > 0) {
        armed = i;
      } else if (asked < 0) {
        asked = i;
      }
    }
    ck_assert_int_ge(twoSeater, 0);
    ck_assert_int_ge(armed, 0);
    ck_assert_int_ge(asked, 0);

    Str_Format(gameAerodromes[0].aircraft, sizeof(gameAerodromes[0].aircraft), "%s %s", Pm_Aircraft(armed)->name,
               Pm_Aircraft(twoSeater)->name);

    struct GameAi bots[4];
    GameClient *cl = Test_Client(0, "aircraft", va("%s/default", Pm_Aircraft(asked)->name));
    cl->ai = &bots[0];

    // alone, it crews the two-seater
    ck_assert_int_eq(twoSeater, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // with three other bots, one of them in a two-seater, it flies the armed aircraft
    for (int32_t i = 1; i < 4; i++) {
      Test_Client(i, NULL, NULL)->ai = &bots[i];
      gameAircraft[i].index = i == 1 ? twoSeater : armed;
    }
    for (int32_t i = 0; i < 20; i++) {
      ck_assert_int_eq(armed, G_SpawnAircraft(cl, &gameAerodromes[0]));
    }

    // and with none of them in one, it crews it
    gameAircraft[1].index = armed;
    ck_assert_int_eq(twoSeater, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // a player is given the armed one
    cl->ai = NULL;
    ck_assert_int_eq(armed, G_SpawnAircraft(cl, &gameAerodromes[0]));
  }
END_TEST

/**
 * @brief A bot that names no aircraft is drawn one that its field keeps, as a bot whose own it does not keep
 * is, and is not given the roster's first for its team's field keeping it: the Central Powers' bots on a map
 * played as it was built all flew the AEG G.IV, which sorts first. A player that named none still is.
 */
START_TEST(bot_without_aircraft_is_drawn_one)
  {
    const int32_t first = 0;
    const int32_t armed = Test_ArmedAircraft();
    ck_assert_int_ne(first, armed);

    Str_Format(gameAerodromes[0].aircraft, sizeof(gameAerodromes[0].aircraft), "%s %s", Pm_Aircraft(first)->name,
               Pm_Aircraft(armed)->name);

    // one other bot flies the first, so that it is not a two-seater that this one is short of
    struct GameAi bots[4];
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ai = &bots[0];

    for (int32_t i = 1; i < 4; i++) {
      Test_Client(i, NULL, NULL)->ai = &bots[i];
      gameAircraft[i].index = i == 1 ? first : armed;
    }

    for (int32_t i = 0; i < 20; i++) {
      ck_assert_int_eq(armed, G_SpawnAircraft(cl, &gameAerodromes[0]));
    }

    // a player that asked for none is given the first
    cl->ai = NULL;
    ck_assert_int_eq(first, G_SpawnAircraft(cl, &gameAerodromes[0]));
  }
END_TEST

/**
 * @brief In team play, a pilot is not given an aircraft that the other team flew.
 */
START_TEST(spawn_aircraft_is_the_teams)
  {
    gameLevel.teams = true;

    GameTeam *entente = &gameTeamList[TEAM_RED];
    const GameTeam *central = &gameTeamList[TEAM_BLUE];

    const int32_t theirs = Test_TeamAircraft(central, entente);
    const int32_t ours = Test_TeamAircraft(entente, central);
    ck_assert_int_ge(theirs, 0);
    ck_assert_int_ge(ours, 0);

    char aircraft[MAX_QPATH];
    Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(theirs)->name);

    GameClient *cl = Test_Client(0, "aircraft", aircraft);
    cl->persistent.team = entente;

    const int32_t spawned = G_SpawnAircraft(cl, NULL);
    ck_assert_int_ne(theirs, spawned);
    ck_assert(Pm_AircraftAllowed(spawned, entente->id));

    // and the one they asked for, if it is theirs
    Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(ours)->name);
    Test_Client(0, "aircraft", aircraft);
    ck_assert_int_eq(ours, G_SpawnAircraft(cl, NULL));
  }
END_TEST

/**
 * @brief An `aircraft` names one aircraft, or several in the order preferred, each with its livery or
 * without; a name that is none's, or a livery that is not a name, is read as such.
 */
START_TEST(aircraft_choices)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);

    const char *first = Pm_Aircraft(0)->name;
    const char *second = Pm_Aircraft(1)->name;

    char choices[MAX_INFO_STRING_VALUE];
    Str_Format(choices, sizeof(choices), "  %s/red  nonesuch %s %s/../x ", first, second, first);

    int32_t index;
    char livery[MAX_QPATH];

    ck_assert(G_AircraftChoice(choices, 0, &index, livery, sizeof(livery)));
    ck_assert_int_eq(0, index);
    ck_assert_str_eq("red", livery);

    ck_assert(G_AircraftChoice(choices, 1, &index, livery, sizeof(livery)));
    ck_assert_int_eq(-1, index);

    ck_assert(G_AircraftChoice(choices, 2, &index, livery, sizeof(livery)));
    ck_assert_int_eq(1, index);
    ck_assert_str_eq("", livery);

    ck_assert(G_AircraftChoice(choices, 3, &index, livery, sizeof(livery)));
    ck_assert_int_eq(0, index);
    ck_assert_str_eq("", livery);

    ck_assert(!G_AircraftChoice(choices, 4, &index, livery, sizeof(livery)));
    ck_assert(!G_AircraftChoice("", 0, &index, livery, sizeof(livery)));
  }
END_TEST

/**
 * @brief Puts the client in the aircraft of the index, flying in the air with its engine running, as
 * it is after a fight: shot up and burning, its tanks low and its guns empty, and its pilot with a
 * score.
 */
static GameClient *Test_Flying(int32_t index) {

  gi.LinkEntity = Test_LinkEntity;
  gi.ClientPrint = Test_ClientPrint;

  GameClient *cl = Test_Client(0, "aircraft", va("%s/default", Pm_Aircraft(index)->name));
  cl->ps.pmState.type = PM_NORMAL;
  cl->ps.pmState.flags = 0;

  testEntities[0].s.origin = cl->ps.pmState.origin = MakeVec3(100.f, 200.f, 1000.f);
  testEntities[0].velocity = cl->ps.pmState.velocity = MakeVec3(40.f, 5.f, -2.f);
  cl->ps.pmState.viewAngles = MakeVec3(-5.f, 30.f, 10.f);

  const PMoveAircraft *a = Pm_Aircraft(index);

  GameAircraftState *s = &gameAircraft[0];
  s->index = index;
  s->engine = s->power = .3f;
  s->rpm = .9f * a->rpm;
  s->temperature = a->temperatureMax + 20.f;
  s->airframe = .4f;
  s->elevator = 0.f;
  s->strain[0] = 5.f;
  s->fire = true;
  s->damage[1] = 30.f;

  cl->inventory[AMMO_FUEL] = 10;
  cl->inventory[AMMO_BULLETS] = 0;

  cl->persistent.score = 12;
  cl->persistent.frags = 3;

  return cl;
}

/**
 * @brief Applies the client's user info with the aircraft that it asks for changed, between the hooks
 * that aces installs, as the common game's G_ClientUserInfoChanged does.
 */
static void Test_AskAircraft(GameClient *cl, const char *aircraft) {

  char userInfo[sizeof(cl->persistent.userInfo)];
  Str_Copy(userInfo, cl->persistent.userInfo, sizeof(userInfo));
  ck_assert(InfoString_Set(userInfo, "aircraft", aircraft));

  G_ClientWillChangeUserInfo_Aces(cl, userInfo);
  Str_Copy(cl->persistent.userInfo, userInfo, sizeof(cl->persistent.userInfo));
  G_ClientDidChangeUserInfo_Aces(cl);
}

/**
 * @brief With cheats enabled, a pilot who asks for another aircraft in the air is swapped into it, in
 * place: where they were, at their attitude and speed, whole, with their tanks and guns full and their
 * engine running at the share of its rated speed that the last one's ran. No one dies, and no one
 * scores. Its engine runs on for a moment whatever the pilot's levers, which were set for the last one
 * until the client hears of the new one; and then as any does.
 */
START_TEST(aircraft_swap_in_flight)
  {
    // one whose mixture is the pilot's to set, and another to swap it in for
    int32_t to = -1;
    for (int32_t i = 0; i < Pm_NumAircraft() && to < 0; i++) {
      if (!Pm_Aircraft(i)->autoMixture) {
        to = i;
      }
    }
    ck_assert_int_ge(to, 0);
    const int32_t from = to ? 0 : 1;

    testCheats.integer = 1;
    gameLevel.time = 60000;

    GameClient *cl = Test_Flying(from);

    const Vec3 origin = testEntities[0].s.origin;
    const Vec3 velocity = cl->ps.pmState.velocity;
    const Vec3 attitude = cl->ps.pmState.viewAngles;

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(to)->name));

    const GameAircraftState *s = &gameAircraft[0];
    const PMoveAircraft *a = Pm_Aircraft(to);

    // the aircraft they fly, which the movement and the client read from the statistics
    ck_assert_int_eq(to, s->index);
    ck_assert_int_eq(to, cl->ps.stats[STAT_AIRCRAFT]);

    ck_assert(Vec3_Equal(origin, testEntities[0].s.origin));
    ck_assert(Vec3_Equal(velocity, cl->ps.pmState.velocity));
    ck_assert(Vec3_Equal(attitude, cl->ps.pmState.viewAngles));
    ck_assert(!(cl->ps.pmState.flags & PMF_TIME_TELEPORT));

    ck_assert_float_eq(1.f, s->engine);
    ck_assert_float_eq(1.f, s->airframe);
    ck_assert_float_eq(1.f, s->elevator);
    ck_assert_float_eq(0.f, s->strain[0]);
    ck_assert_float_eq(0.f, s->damage[1]);
    ck_assert(!s->fire);
    ck_assert_float_eq(1.f, s->power);
    ck_assert_float_eq_tol(Minf(.9f * a->rpm, a->rpmMax), s->rpm, .01f);
    ck_assert_float_le(s->temperature, a->temperatureMax);

    ck_assert_int_eq(lroundf(a->fuel * 10.f), cl->inventory[AMMO_FUEL]);
    ck_assert_int_eq(a->bullets * a->numGuns, cl->inventory[AMMO_BULLETS]);

    for (int32_t i = 0; i < a->numMounts; i++) {
      ck_assert_int_eq(a->mounts[i].gunType->drum, s->gunners[i].rounds);
      ck_assert_int_eq(PM_GUNNER_ROUNDS, s->gunners[i].rounds + s->gunners[i].spare);
    }

    ck_assert(!testEntities[0].dead);
    ck_assert_int_eq(12, cl->persistent.score);
    ck_assert_int_eq(3, cl->persistent.frags);

    ck_assert_str_eq(va("You are flying the %s\n", a->title), testClientPrinted);

    // starved of fuel by a mixture set for the last one, it runs on as it settles
    const PMoveControls controls = { .throttle = 1.f, .mixture = 0.f };
    ck_assert_float_eq(0.f, Pm_MixtureEfficiency(a, &controls, origin.z));

    G_RunEngine(cl, &gameAircraft[0], &controls, true, 1.f, G_Airspeed(cl), .01f);
    ck_assert_float_gt(gameAircraft[0].power, 0.f);

    gameLevel.time += 2000;
    G_RunEngine(cl, &gameAircraft[0], &controls, true, 1.f, G_Airspeed(cl), .01f);
    ck_assert_float_eq(0.f, gameAircraft[0].power);
  }
END_TEST

/**
 * @brief No pilot is swapped into another aircraft but where cheats are allowed, alone on the server or
 * with `g_cheats`, and they are told that it waits for their next flight; nor into one of the other
 * team's, nor one that is none's; nor is a bot, nor a pilot who is not flying. A livery alone is no
 * other aircraft.
 */
START_TEST(aircraft_swap_needs_cheats)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 1);

    const char *other = va("%s/default", Pm_Aircraft(1)->name);

    GameClient *cl = Test_Flying(0);
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(0, gameAircraft[0].index);
    ck_assert_float_eq(.3f, gameAircraft[0].engine);
    ck_assert_str_eq(va("Cheats are disabled: you will fly the %s on your next flight\n", Pm_Aircraft(1)->title), testClientPrinted);

    // alone on the server, they may
    testMaxClients.integer = 1;
    cl = Test_Flying(0);
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(1, gameAircraft[0].index);
    testMaxClients.integer = TEST_CLIENTS;

    testCheats.integer = 1;

    cl = Test_Flying(0);
    testClientPrints = 0;
    Test_AskAircraft(cl, va("%s/red", Pm_Aircraft(0)->name));
    ck_assert_float_eq(.3f, gameAircraft[0].engine);
    ck_assert_int_eq(0, testClientPrints);

    cl = Test_Flying(0);
    Test_AskAircraft(cl, "nothing/default");
    ck_assert_int_eq(0, gameAircraft[0].index);
    ck_assert_str_eq("There is no aircraft nothing\n", testClientPrinted);

    struct GameAi bot;
    cl = Test_Flying(0);
    cl->ai = &bot;
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(0, gameAircraft[0].index);
    cl->ai = NULL;

    cl = Test_Flying(0);
    testEntities[0].dead = true;
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(0, gameAircraft[0].index);
    testEntities[0].dead = false;

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    const int32_t ours = Test_TeamAircraft(entente, central), theirs = Test_TeamAircraft(central, entente);
    ck_assert_int_ge(ours, 0);
    ck_assert_int_ge(theirs, 0);

    gameLevel.teams = true;
    cl = Test_Flying(ours);
    cl->persistent.team = entente;
    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(theirs)->name));
    ck_assert_int_eq(ours, gameAircraft[0].index);
  }
END_TEST

/**
 * @brief On the ground, a swap keeps a stopped engine stopped, and a running one running. At rest, the
 * new aircraft is set on its own gear by the movement, as one spawned on a field is; rolling, it rolls
 * on at its speed, its gear as low as the last one's.
 */
START_TEST(aircraft_swap_on_the_ground)
  {
    // the aircraft that stands lowest on its gear, and the one that stands highest
    int32_t low = 0, high = 0;
    for (int32_t i = 1; i < Pm_NumAircraft(); i++) {
      if (Pm_Aircraft(i)->wheels.z > Pm_Aircraft(low)->wheels.z) {
        low = i;
      }
      if (Pm_Aircraft(i)->wheels.z < Pm_Aircraft(high)->wheels.z) {
        high = i;
      }
    }
    ck_assert_int_ne(low, high);

    testCheats.integer = 1;

    // at rest, its engine stopped
    GameClient *cl = Test_Flying(low);
    cl->ps.pmState.flags = PMF_ON_GROUND;
    testEntities[0].velocity = cl->ps.pmState.velocity = Vec3_Zero();
    gameAircraft[0].power = gameAircraft[0].rpm = 0.f;

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(high)->name));
    ck_assert_int_eq(high, gameAircraft[0].index);
    ck_assert_float_eq(0.f, gameAircraft[0].power);
    ck_assert_float_eq(0.f, gameAircraft[0].rpm);
    ck_assert_float_eq(1.f, gameAircraft[0].engine);
    ck_assert_int_eq(EF_ENGINE_OUT, testEntities[0].s.effects & EF_ENGINE_STATE);
    ck_assert(cl->ps.pmState.flags & PMF_TIME_TELEPORT);

    // at rest, its engine idling
    cl = Test_Flying(low);
    cl->ps.pmState.flags = PMF_ON_GROUND;
    testEntities[0].velocity = cl->ps.pmState.velocity = Vec3_Zero();
    gameAircraft[0].rpm = .3f * Pm_Aircraft(low)->rpm;

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(high)->name));
    ck_assert_float_eq(1.f, gameAircraft[0].power);
    ck_assert_float_eq_tol(.3f * Pm_Aircraft(high)->rpm, gameAircraft[0].rpm, .01f);

    // rolling, on its wheels with its tail up
    cl = Test_Flying(low);
    cl->ps.pmState.flags = PMF_ON_GROUND;
    testEntities[0].velocity = cl->ps.pmState.velocity = MakeVec3(20.f, 0.f, 0.f);
    cl->ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);

    const float ground = Test_GearHeight(Pm_Aircraft(low), testEntities[0].s.origin, cl->ps.pmState.viewAngles);

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(high)->name));
    ck_assert_int_eq(high, gameAircraft[0].index);
    ck_assert(!(cl->ps.pmState.flags & PMF_TIME_TELEPORT));
    ck_assert(Vec3_Equal(MakeVec3(20.f, 0.f, 0.f), cl->ps.pmState.velocity));
    ck_assert_float_eq_tol(ground, Test_GearHeight(Pm_Aircraft(high), testEntities[0].s.origin, cl->ps.pmState.viewAngles), .001f);
    ck_assert_float_gt(testEntities[0].s.origin.z, 1000.f);
    ck_assert(Vec3_Equal(testEntities[0].s.origin, cl->ps.pmState.origin));
  }
END_TEST

/**
 * @brief No ground, anywhere.
 */
static CollisionTrace Test_TraceNothing(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip,
                               const int32_t contents) {
  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @brief Ground that rises 1 m in 10 toward the east, level with 300 m under x = 100.
 */
static CollisionTrace Test_TraceSlope(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip,
                             const int32_t contents) {
  return (CollisionTrace) { .fraction = .5f, .end = MakeVec3(start.x, start.y, 300.f + (start.x - 100.f) / 10.f) };
}

static char testRuinAsked[MAX_QPATH];
static bool testRuinExists = true;

/**
 * @brief Answers whether a hangar's ruin exists as the test says, and keeps the path it was asked for.
 */
static bool Test_RuinExists(const char *path) {
  Str_Copy(testRuinAsked, path, sizeof(testRuinAsked));
  return testRuinExists;
}

/**
 * @brief A hangar on a slope stands on the highest ground under its footprint, and is solid down to the lowest.
 */
START_TEST(hangar_slope)
{
  gi.EntityValue = Entity_Value;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.Trace = Test_TraceSlope;
  gi.FileExists = Test_RuinExists;
  testRuinExists = true;
  gameNumHangars = 0;

  List *defs = Entity_LoadAll("{ \"classname\" \"func_hangar\" \"origin\" \"100 200 300\" }\n");

  GameEntity ent = { .inUse = true, .s.origin = MakeVec3(100.f, 200.f, 300.f) };
  ent.def = defs->head->element;
  ent.classname = "func_hangar";

  G_func_hangar(&ent);
  ck_assert_float_eq_tol(301.497f, ent.s.origin.z, .01f);
  ck_assert_float_eq_tol(-2.994f, ent.bounds.mins.z, .01f);
  ck_assert_float_eq_tol(8.1f, ent.bounds.maxs.z, .01f);

  Entity_Free(defs->head->element);
  release(defs);
}
END_TEST

/**
 * @brief A hangar is a solid box that does not turn, about its footprint turned to its angle: the footprint's
 * own at 0 and 180 degrees, and across it at 90 and 270.
 */
START_TEST(hangar_box)
{
  gi.EntityValue = Entity_Value;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.Trace = Test_TraceNothing;
  gi.FileExists = Test_RuinExists;
  testRuinExists = true;
  gameNumHangars = 0;

  const float angles[] = { 0.f, 90.f, 180.f, 270.f };
  for (size_t i = 0; i < lengthof(angles); i++) {

    List *defs = Entity_LoadAll("{ \"classname\" \"func_hangar\" \"origin\" \"100 200 300\" }\n");

    GameEntity ent = { .inUse = true };
    ent.def = defs->head->element;
    ent.classname = "func_hangar";
    ent.s.angles = MakeVec3(0.f, angles[i], 0.f);

    G_func_hangar(&ent);
    ck_assert_int_eq(SOLID_BOX, ent.solid);
    ck_assert_int_ne(0, ent.s.model1);

    const bool across = i & 1;
    ck_assert_float_eq_tol(across ? 11.36f : 14.97f, ent.bounds.maxs.x, .01f);
    ck_assert_float_eq_tol(across ? 14.97f : 11.36f, ent.bounds.maxs.y, .01f);
    ck_assert_float_eq_tol(0.f, ent.bounds.mins.z, .01f);
    ck_assert_float_eq_tol(8.1f, ent.bounds.maxs.z, .01f);

    Entity_Free(defs->head->element);
    release(defs);
  }
}
END_TEST

/**
 * @brief A hangar's ruin is its model's name with -ruin before the .obj, or its `ruin` key's; a hangar with no such
 * ruin is no part of a blast, and a level holds a limited number of them.
 */
START_TEST(hangar_ruin_names)
{
  gi.EntityValue = Entity_Value;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.Trace = Test_TraceNothing;
  gi.FileExists = Test_RuinExists;
  gi.Warn = Test_Warn;

  const struct {
    const char *keys, *ruin;
  } cases[] = {
    { "", "models/mapobjects/buildings/hangar/hangar-ruin.obj" },
    { "\"model\" \"models/mapobjects/buildings/hangar/hangar-medium.obj\"", "models/mapobjects/buildings/hangar/hangar-medium-ruin.obj" },
    { "\"model\" \"models/mapobjects/buildings/hangar/hangar-large.obj\"", "models/mapobjects/buildings/hangar/hangar-large-ruin.obj" },
    { "\"model\" \"models/x/shed.obj\" \"ruin\" \"models/x/rubble.obj\"", "models/x/rubble.obj" },
  };

  for (size_t i = 0; i < lengthof(cases); i++) {
    testRuinExists = true;
    gameNumHangars = 0;

    List *defs = Entity_LoadAll(va("{ \"classname\" \"func_hangar\" \"origin\" \"100 200 300\" %s }\n", cases[i].keys));
    GameEntity ent = { .inUse = true };
    ent.def = defs->head->element;
    ent.classname = "func_hangar";

    G_func_hangar(&ent);
    ck_assert_str_eq(testRuinAsked, cases[i].ruin);
    ck_assert_int_eq(gameNumHangars, 1);
    ck_assert_ptr_eq(gameHangars[0].ent, &ent);
    ck_assert_int_eq(gameHangars[0].aerodrome, -1);

    // none by that name: it stands for good, which is no hangar of the table's
    testRuinExists = false;
    gameNumHangars = 0;
    GameEntity bare = { .inUse = true };
    bare.def = defs->head->element;
    bare.classname = "func_hangar";
    G_func_hangar(&bare);
    ck_assert_int_eq(gameNumHangars, 0);
    ck_assert_int_eq(bare.solid, SOLID_BOX);

    Entity_Free(defs->head->element);
    release(defs);
  }

  // a level's hangars beyond its table's are scenery
  testRuinExists = true;
  gameNumHangars = G_MAX_HANGARS;
  List *defs = Entity_LoadAll("{ \"classname\" \"func_hangar\" \"origin\" \"0 0 0\" }\n");
  GameEntity extra = { .inUse = true };
  extra.def = defs->head->element;
  extra.classname = "func_hangar";
  G_func_hangar(&extra);
  ck_assert_int_eq(gameNumHangars, G_MAX_HANGARS);
  Entity_Free(defs->head->element);
  release(defs);
  gameNumHangars = 0;
}
END_TEST

/**
 * @brief Only an aircraft off the ground is in the air: not one on it, nor a dead pilot's, nor a player who is
 * still loading the level, who has no entity, whatever the last level left in their state. A gun of no team's has
 * every one for an enemy.
 */
START_TEST(airborne_needs_an_aircraft)
  {
    gameLevel.teams = true;

    GameTeam *red = &gameTeamList[TEAM_RED], *blue = &gameTeamList[TEAM_BLUE];
    GameClient *cl = Test_Flier(0, red, Vec3_Zero(), Vec3_Zero());
    ck_assert(G_IsAirborne(cl));
    ck_assert(G_IsAirborneEnemy(blue, cl));
    ck_assert(G_IsAirborneEnemy(NULL, cl));
    ck_assert(!G_IsAirborneEnemy(red, cl));

    cl->ps.pmState.flags |= PMF_ON_GROUND;
    ck_assert(G_IsFlying(cl));
    ck_assert(!G_IsAirborne(cl));
    ck_assert(!G_IsAirborneEnemy(blue, cl));
    cl->ps.pmState.flags &= ~PMF_ON_GROUND;

    cl->entity->dead = true;
    ck_assert(!G_IsAirborne(cl));
    cl->entity->dead = false;

    cl->entity = NULL;
    ck_assert(!G_IsAirborne(cl));
    ck_assert(!G_IsAirborneEnemy(blue, cl));
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameSpawnTests(TCase *tcase) {

  tcase_add_test(tcase, spawn_point_taken_a_moment_ago);
  tcase_add_test(tcase, spawn_point_in_the_way);
  tcase_add_test(tcase, spawn_places_are_the_points_of_the_fields);
  tcase_add_test(tcase, spawn_line_astern_is_as_long_as_it_needs);
  tcase_add_test(tcase, spawn_names_aerodrome);
  tcase_add_test(tcase, spawn_point_taken_this_frame);
  tcase_add_test(tcase, spawn_point_taken_this_frame_lifted);
  tcase_add_test(tcase, spawn_any_is_an_open_aerodrome);
  tcase_add_test(tcase, spawn_none_open);
  tcase_add_test(tcase, spawn_team_play);
  tcase_add_test(tcase, spawn_aircraft_is_asked);
  tcase_add_test(tcase, client_info_is_the_aircraft);
  tcase_add_test(tcase, spawn_aircraft_is_kept);
  tcase_add_test(tcase, bot_crews_two_seater);
  tcase_add_test(tcase, bot_without_aircraft_is_drawn_one);
  tcase_add_test(tcase, spawn_aircraft_is_the_teams);
  tcase_add_test(tcase, aircraft_choices);
  tcase_add_test(tcase, spawn_aircraft_clears_wakes);
  tcase_add_test(tcase, hangar_box);
  tcase_add_test(tcase, hangar_slope);
  tcase_add_test(tcase, hangar_ruin_names);
  tcase_add_test(tcase, aircraft_swap_in_flight);
  tcase_add_test(tcase, aircraft_swap_needs_cheats);
  tcase_add_test(tcase, aircraft_swap_on_the_ground);
  tcase_add_test(tcase, airborne_needs_an_aircraft);
}
