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
 * @brief Tests of who a match's bots are: the airmen and the aces that it draws, and what each flies.
 */

/**
 * @brief The level offers a team the aircraft that one of its open aerodromes keeps, and no other team's,
 * and a roster entry flies where its own aircraft is offered: the order that the level's bots are drawn
 * in, the entries that fly their own first, hangs on it.
 */
START_TEST(roster_flies_where_offered)
  {
    gameLevel.teams = true;

    GameTeam *entente = &gameTeamList[TEAM_RED];
    GameTeam *central = &gameTeamList[TEAM_BLUE];

    const int32_t ours = Test_TeamAircraft(entente, central);
    const int32_t theirs = Test_TeamAircraft(central, entente);
    ck_assert_int_ge(ours, 0);
    ck_assert_int_ge(theirs, 0);

    // the Entente's field keeps one aircraft, the Central Powers' another
    gameAerodromes[0].team = entente;
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(ours)->name, sizeof(gameAerodromes[0].aircraft));
    gameAerodromes[1].team = central;
    Str_Copy(gameAerodromes[1].aircraft, Pm_Aircraft(theirs)->name, sizeof(gameAerodromes[1].aircraft));
    gameAerodromes[2].spawnPoints.count = 0;

    ck_assert(G_AircraftOffered(entente, ours));
    ck_assert(G_AircraftOffered(central, theirs));
    ck_assert(!G_AircraftOffered(entente, theirs));
    ck_assert(!G_AircraftOffered(central, ours));

    GameAiRoster entry;
    memset(&entry, 0, sizeof(entry));

    // with or without its livery, an entry flies where its aircraft is offered, and not elsewhere
    InfoString_Set(entry.info, "aircraft", va("%s/livery", Pm_Aircraft(ours)->name));
    ck_assert(G_Ai_RosterFlies_Aces(&entry, entente));
    ck_assert(!G_Ai_RosterFlies_Aces(&entry, central));

    InfoString_Set(entry.info, "aircraft", Pm_Aircraft(ours)->name);
    ck_assert(G_Ai_RosterFlies_Aces(&entry, entente));

    // one that names none, or none that there is, is as good as any
    InfoString_Delete(entry.info, "aircraft");
    ck_assert(G_Ai_RosterFlies_Aces(&entry, entente));
    InfoString_Set(entry.info, "aircraft", "nonesuch/default");
    ck_assert(G_Ai_RosterFlies_Aces(&entry, central));

    // an aerodrome with no spawn point offers nothing, and one that keeps all, all its team's
    gameAerodromes[0].spawnPoints.count = 0;
    ck_assert(!G_AircraftOffered(entente, ours));
    gameAerodromes[0].spawnPoints.count = 1;
    Str_Copy(gameAerodromes[0].aircraft, PM_AIRCRAFT_ALL, sizeof(gameAerodromes[0].aircraft));
    ck_assert(G_AircraftOffered(entente, ours));
    ck_assert(!G_AircraftOffered(entente, theirs));
  }
END_TEST

/**
 * @brief A pilot of several machines flies the first that the aerodrome keeps, in the order they are
 * written, and a bot spawns at an aerodrome that keeps one of them if there is one, any of those at
 * random, and else anywhere that is open.
 */
START_TEST(bot_prefers_its_machines)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);

    struct GameAi bot;
    GameClient *cl = Test_Client(0, "aircraft", va("%s/x %s/y", Pm_Aircraft(0)->name, Pm_Aircraft(1)->name));
    cl->ai = &bot;

    // both are kept: the first written
    ck_assert_int_eq(0, G_SpawnAircraft(cl, NULL));
    ck_assert_int_eq(0, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // only the second is
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(1)->name, sizeof(gameAerodromes[0].aircraft));
    ck_assert_int_eq(1, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // one field keeps the second, another the first, and the third keeps neither, or has no room to
    Str_Copy(gameAerodromes[1].aircraft, Pm_Aircraft(0)->name, sizeof(gameAerodromes[1].aircraft));
    Str_Copy(gameAerodromes[2].aircraft, Pm_Aircraft(2)->name, sizeof(gameAerodromes[2].aircraft));

    bool seen[3] = { 0 };
    for (int32_t i = 0; i < 200; i++) {
      seen[G_SpawnAerodrome(cl) - gameAerodromes] = true;
    }
    ck_assert(seen[0] && seen[1] && !seen[2]);

    // only one keeps either: that one, every time
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(2)->name, sizeof(gameAerodromes[0].aircraft));
    for (int32_t i = 0; i < 100; i++) {
      ck_assert_ptr_eq(&gameAerodromes[1], G_SpawnAerodrome(cl));
    }

    // none does: it spawns, anywhere, and flies what the field keeps
    Str_Copy(gameAerodromes[1].aircraft, Pm_Aircraft(2)->name, sizeof(gameAerodromes[1].aircraft));
    memset(seen, 0, sizeof(seen));
    for (int32_t i = 0; i < 300; i++) {
      const GameAerodrome *a = G_SpawnAerodrome(cl);
      ck_assert_ptr_nonnull(a);
      seen[a - gameAerodromes] = true;
      ck_assert_int_eq(2, G_SpawnAircraft(cl, a));
    }
    ck_assert(seen[0] && seen[1] && seen[2]);
  }
END_TEST

/**
 * @brief As many clients as a full match, for the draw's tests.
 */
#define TEST_CROWD 40

static GameClient crowd[TEST_CROWD];
static struct GameAi crowdBots[TEST_CROWD];

static const GameAiRoster *Test_PreviousDraw(const GameClient *cl, const GameTeam *team, char *info) {
  return NULL;
}

/**
 * @brief The war's two teams, and a full server's clients, none in use.
 */
static void Test_Crowd(void) {

  gameLevel.teams = true;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));
  gamePrevious.DrawRoster = Test_PreviousDraw;

  memset(crowd, 0, sizeof(crowd));
  memset(crowdBots, 0, sizeof(crowdBots));
  for (int32_t i = 0; i < TEST_CROWD; i++) {
    crowd[i].ps.client = i;
    ge.clients[i] = &crowd[i];
  }
  testMaxClients.integer = TEST_CROWD;
}

/**
 * @brief Draws the bot of the client, for the team, and connects it.
 * @return Its roster entry, with the aircraft of its user info in `aircraft`.
 */
static const GameAiRoster *Test_Draw(int32_t i, const GameTeam *team, char *aircraft, size_t size) {

  char info[MAX_INFO_STRING_STRING] = "";
  const GameAiRoster *entry = G_Ai_DrawRoster_Aces(&crowd[i], team, info);

  if (entry) {
    crowdBots[i].roster = entry;
    crowd[i].ai = &crowdBots[i];
    crowd[i].inUse = true;
    InfoString_Get(info, "aircraft", aircraft, size);
  }

  return entry;
}

/**
 * @brief Adds a pilot of the team to the tests' roster.
 */
static void Test_Pilot(GameAiRoster *entry, const char *name, const GameTeam *team, const char *group,
                       const char *aircraft) {

  memset(entry, 0, sizeof(*entry));
  Str_Copy(entry->name, name, sizeof(entry->name));
  Str_Copy(entry->team, team->name, sizeof(entry->team));
  Str_Copy(entry->group, group, sizeof(entry->group));
  if (aircraft) {
    InfoString_Set(entry->info, "aircraft", aircraft);
  }
}

/**
 * @brief A match's bots are airmen of the groups at its front, but for one named ace a team in a small match,
 * who flies a livery of their own where one of the team's named has one; a named pilot who flies already is
 * that ace. A level's `aces` names the pilots whom the aces are of; a mission draws none.
 */
START_TEST(match_draws_airmen_and_an_ace_a_team)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);
    Test_Crowd();

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    const char *ours = Pm_Aircraft(Test_TeamAircraft(entente, central))->name;
    const char *theirs = Pm_Aircraft(Test_TeamAircraft(central, entente))->name;

    gameAerodromes[0].team = entente;
    Str_Copy(gameAerodromes[0].aircraft, ours, sizeof(gameAerodromes[0].aircraft));
    gameAerodromes[1].team = central;
    Str_Copy(gameAerodromes[1].aircraft, theirs, sizeof(gameAerodromes[1].aircraft));
    gameNumAerodromes = 2;

    static GameAiRoster roster[7];
    Test_Pilot(&roster[0], "Liveried", entente, "", va("%s/red", ours));
    Test_Pilot(&roster[1], "Plain", entente, "", ours);
    Test_Pilot(&roster[2], "Theirs", central, "", theirs);
    Test_Pilot(&roster[3], "Sgt One", entente, "airmen-britain", NULL);
    Test_Pilot(&roster[4], "Sgt Two", entente, "airmen-usa", NULL);
    Test_Pilot(&roster[5], "Gefr One", central, "airmen-germany", NULL);
    Test_Pilot(&roster[6], "Gefr Two", central, "airmen-germany", NULL);
    testRoster = roster;
    testRosterCount = lengthof(roster);

    static GameEntity world;
    List *defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" \"airmen\" \"airmen-britain airmen-germany\" }");
    world.def = defs->head->element;
    ge.entities[0] = &world;
    gi.EntityValue = Entity_Value;

    char aircraft[MAX_INFO_STRING_VALUE];
    for (int32_t trial = 0; trial < 20; trial++) {
      Test_Crowd();
      G_Ai_InitDraw();

      // each team's ace comes with the first of their team, one that players can tell apart before another
      ck_assert_ptr_eq(&roster[0], Test_Draw(0, entente, aircraft, sizeof(aircraft)));
      ck_assert_str_eq(va("%s/red", ours), aircraft);
      ck_assert_ptr_eq(&roster[2], Test_Draw(1, central, aircraft, sizeof(aircraft)));

      // then airmen of the groups at the front, and those of another once none of them is free
      ck_assert_ptr_eq(&roster[3], Test_Draw(2, entente, aircraft, sizeof(aircraft)));
      ck_assert_ptr_eq(&roster[4], Test_Draw(3, entente, aircraft, sizeof(aircraft)));
      ck_assert_ptr_null(Test_Draw(4, entente, aircraft, sizeof(aircraft)));
    }

    // a named pilot who flies already is their team's ace, and no other's
    Test_Crowd();
    G_Ai_InitDraw();
    crowdBots[0].roster = &roster[1];
    crowd[0].ai = &crowdBots[0];
    crowd[0].inUse = true;
    ck_assert_ptr_eq(&roster[3], Test_Draw(1, entente, aircraft, sizeof(aircraft)));
    ck_assert_ptr_eq(&roster[2], Test_Draw(2, central, aircraft, sizeof(aircraft)));

    // a level's `aces` names the ace, though no field keeps their aircraft; a team it names none of has none
    static GameAiRoster listed[3];
    Test_Pilot(&listed[0], "Elsewhere", entente, "", theirs);
    listed[1] = roster[2];
    listed[2] = roster[5];
    testRoster = listed;
    testRosterCount = lengthof(listed);
    Entity_Free(defs->head->element);
    release(defs);
    defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" \"aces\" \"Elsewhere\" }");
    world.def = defs->head->element;
    Test_Crowd();
    G_Ai_InitDraw();
    ck_assert_ptr_eq(&listed[0], Test_Draw(0, entente, aircraft, sizeof(aircraft)));
    ck_assert_ptr_eq(&listed[2], Test_Draw(1, central, aircraft, sizeof(aircraft)));

    testRoster = NULL;
    testRosterCount = 0;
    Entity_Free(defs->head->element);
    release(defs);
  }
END_TEST

/**
 * @brief Roughly one bot in eight of a team is an ace: one up to eleven of them, two from twelve, and three from
 * twenty, those with liveries of their own first.
 */
START_TEST(one_bot_in_eight_is_an_ace)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);
    Test_Crowd();

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    const char *ours = Pm_Aircraft(Test_TeamAircraft(entente, central))->name;

    gameAerodromes[0].team = entente;
    Str_Copy(gameAerodromes[0].aircraft, ours, sizeof(gameAerodromes[0].aircraft));
    gameNumAerodromes = 1;

    static GameAiRoster roster[32];
    for (int32_t i = 0; i < (int32_t) lengthof(roster); i++) {
      const bool named = i < 4;
      Test_Pilot(&roster[i], va("%s %d", named ? "Ace" : "Sgt", i), entente, named ? "" : "airmen-britain",
                 named ? va(i == 3 ? "%s" : "%s/red", ours) : NULL);
    }
    testRoster = roster;
    testRosterCount = lengthof(roster);

    static GameEntity world;
    List *defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" }");
    world.def = defs->head->element;
    ge.entities[0] = &world;
    gi.EntityValue = Entity_Value;
    G_Ai_InitDraw();

    int32_t aces = 0;
    for (int32_t i = 0; i < 24; i++) {
      char aircraft[MAX_INFO_STRING_VALUE];
      const GameAiRoster *entry = Test_Draw(i, entente, aircraft, sizeof(aircraft));
      ck_assert_ptr_nonnull(entry);

      if (!*entry->group) {
        aces++;
        ck_assert_ptr_ne(&roster[3], entry);
      }

      ck_assert_int_eq(i + 1 < 12 ? 1 : i + 1 < 20 ? 2 : 3, aces);
    }

    testRoster = NULL;
    testRosterCount = 0;
    Entity_Free(defs->head->element);
    release(defs);
  }
END_TEST

/**
 * @brief Of the aces that fly a livery of their own, a team's second is one whose livery no other ace in the game
 * flies, as Scaroni's and Piccio's Nieuport are the same, while there is one; and when there is none, one of a
 * livery that is flown already comes before one that has none.
 */
START_TEST(second_ace_flies_a_livery_of_its_own)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);
    Test_Crowd();

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    const char *ours = Pm_Aircraft(Test_TeamAircraft(entente, central))->name;

    gameAerodromes[0].team = entente;
    Str_Copy(gameAerodromes[0].aircraft, ours, sizeof(gameAerodromes[0].aircraft));
    gameNumAerodromes = 1;

    static GameAiRoster roster[28];
    Test_Pilot(&roster[0], "Ball", entente, "", va("%s/red", ours));
    Test_Pilot(&roster[1], "Bishop", entente, "", va("%s/red", ours));
    Test_Pilot(&roster[2], "Mannock", entente, "", va("%s/blue", ours));
    Test_Pilot(&roster[3], "Plain", entente, "", ours);
    for (int32_t i = 4; i < (int32_t) lengthof(roster); i++) {
      Test_Pilot(&roster[i], va("Sgt %d", i), entente, "airmen-britain", NULL);
    }
    testRoster = roster;
    testRosterCount = lengthof(roster);

    static GameEntity world;
    List *defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" }");
    world.def = defs->head->element;
    ge.entities[0] = &world;
    gi.EntityValue = Entity_Value;

    for (int32_t trial = 0; trial < 40; trial++) {
      Test_Crowd();
      G_Ai_InitDraw();

      const GameAiRoster *aces[3] = { NULL, NULL, NULL };
      int32_t numAces = 0;

      for (int32_t i = 0; i < 20; i++) {
        char aircraft[MAX_INFO_STRING_VALUE];
        const GameAiRoster *entry = Test_Draw(i, entente, aircraft, sizeof(aircraft));
        ck_assert_ptr_nonnull(entry);

        if (!*entry->group) {
          ck_assert_int_lt(numAces, 3);
          aces[numAces++] = entry;

          // the second is not the first's twin, while there is one that is not
          if (numAces == 2) {
            ck_assert(!(aces[0] == &roster[0] && aces[1] == &roster[1]));
            ck_assert(!(aces[0] == &roster[1] && aces[1] == &roster[0]));
          }
        }
      }

      // and the third, of a livery that is flown already, or the only one left, comes before the plain
      ck_assert_int_eq(numAces, 3);
      for (int32_t i = 0; i < 3; i++) {
        ck_assert_ptr_ne(&roster[3], aces[i]);
      }
    }

    testRoster = NULL;
    testRosterCount = 0;
    Entity_Free(defs->head->element);
    release(defs);
  }
END_TEST

/**
 * @brief Over every match of the roster of aces-data, a full server of 16 a team draws airmen of the groups
 * that its front names, and two named aces a team, of the pilots that its `aces` names, or as many as it names of
 * the team.
 */
START_TEST(matches_draw_airmen_and_an_ace_a_team)
  {
    char *string;
    if (Fs_Load("ai.lst", (void **) &string) <= 0) {
      fprintf(stderr, "matches_draw_airmen_and_an_ace_a_team: SKIPPED: there is no roster in ACES_DATA\n");
      return;
    }

    static GameAiRoster roster[512];
    uint32_t count = 0;
    List *pilots = Entity_LoadAll(string);
    Fs_Free(string);
    for (const ListNode *node = pilots->head; node; node = node->next) {
      const Entity *e = node->element;
      GameAiRoster *entry = &roster[count];
      memset(entry, 0, sizeof(*entry));
      Str_Copy(entry->name, Entity_Value(e, "name")->string, sizeof(entry->name));
      Str_Copy(entry->team, Entity_Value(e, "team")->string, sizeof(entry->team));
      Str_Copy(entry->group, Entity_Value(e, "group")->string, sizeof(entry->group));
      InfoString_Set(entry->info, "aircraft", Entity_Value(e, "aircraft")->string);
      if (*entry->name) {
        ck_assert_int_lt(++count, lengthof(roster));
      }
    }
    testRoster = roster;
    testRosterCount = count;

    static TestScenarios matches;
    matches.count = 0;
    const char *maps[] = { "argonne", "cappy", "flanders", "grappa", "london", "st-mihiel", "verdun", "vosges" };
    for (size_t m = 0; m < lengthof(maps); m++) {
      char pattern[MAX_QPATH];
      snprintf(pattern, sizeof(pattern), "scenarios/%s/multiplayer-*.ent", maps[m]);
      Fs_Enumerate(pattern, Test_EnumerateScenarios, &matches);
    }

    gi.EntityValue = Entity_Value;

    for (int32_t s = 0; s < matches.count; s++) {
      ck_assert_int_gt(Fs_Load(matches.paths[s], (void **) &string), 0);
      List *defs = Entity_LoadAll(string);
      Fs_Free(string);

      static GameEntity world;
      world.def = defs->head->element;
      ge.entities[0] = &world;
      const char *airmen = Entity_Value(world.def, "airmen")->string;
      const char *aces = Entity_Value(world.def, "aces")->string;
      ck_assert_msg(*airmen && *aces, "%s names no airmen, or no aces", matches.paths[s]);

      // how many of each team the match names, each of whom the roster has
      int32_t listed[2] = { 0, 0 };
      char names[MAX_STRING_CHARS];
      Str_Copy(names, aces, sizeof(names));
      char *save;
      for (char *name = Str_Tokenize(names, " ", &save); name; name = Str_Tokenize(NULL, " ", &save)) {
        if (!Str_CaseCompare(name, "none")) {
          continue;
        }
        const GameAiRoster *ace = NULL;
        for (uint32_t r = 0; r < count; r++) {
          if (!Str_CaseCompare(roster[r].name, name)) {
            ace = &roster[r];
          }
        }
        ck_assert_msg(ace && !*ace->group, "%s: %s is no named pilot of the roster", matches.paths[s], name);
        listed[!Str_CaseCompare(ace->team, "Central Powers")]++;
      }

      gameNumAerodromes = 0;
      for (const ListNode *node = defs->head->next; node; node = node->next) {
        const Entity *def = node->element;
        const char *classname = Entity_Value(def, "classname")->string;
        if (Str_CompareN(classname, "func_aerodrome", 14)) {
          continue;
        }
        ck_assert_int_lt(gameNumAerodromes, MAX_AERODROMES);
        GameAerodrome *field = &gameAerodromes[gameNumAerodromes++];
        memset(field, 0, sizeof(*field));
        field->team = Str_Find(classname, "team2") ? &gameTeamList[TEAM_BLUE] : &gameTeamList[TEAM_RED];
        field->spawnPoints.count = 1;
        Str_Copy(field->aircraft, Entity_Value(def, "aircraft")->string, sizeof(field->aircraft));
      }

      for (int32_t trial = 0; trial < 8; trial++) {
        Test_Crowd();
        G_Ai_InitDraw();

        int32_t named[2] = { 0, 0 };
        for (int32_t i = 0; i < 32; i++) {
          const GameTeam *team = &gameTeamList[i & 1 ? TEAM_BLUE : TEAM_RED];
          char aircraft[MAX_INFO_STRING_VALUE];
          const GameAiRoster *entry = Test_Draw(i, team, aircraft, sizeof(aircraft));

          ck_assert_msg(entry, "%s: a team ran out of airmen at %d", matches.paths[s], i);
          ck_assert_str_eq(entry->team, team->name);
          if (*entry->group) {
            ck_assert_msg(Str_Find(airmen, entry->group), "%s: %s is of %s, not of %s",
                          matches.paths[s], entry->name, entry->group, airmen);
          } else {
            ck_assert_msg(Str_Find(aces, entry->name), "%s: %s is not of its aces", matches.paths[s], entry->name);
            named[i & 1]++;
          }
        }
        ck_assert_msg(named[0] == Mini(listed[0], 2) && named[1] == Mini(listed[1], 2), "%s drew %d and %d aces",
                      matches.paths[s], named[0], named[1]);
      }

      for (const ListNode *node = defs->head; node; node = node->next) {
        Entity_Free(node->element);
      }
      release(defs);
    }

    ck_assert_int_gt(matches.count, 0);

    for (const ListNode *node = pilots->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(pilots);
    testRoster = NULL;
    testRosterCount = 0;
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameRosterTests(TCase *tcase) {

  tcase_add_test(tcase, roster_flies_where_offered);
  tcase_add_test(tcase, match_draws_airmen_and_an_ace_a_team);
  tcase_add_test(tcase, one_bot_in_eight_is_an_ace);
  tcase_add_test(tcase, second_ace_flies_a_livery_of_its_own);
  tcase_add_test(tcase, matches_draw_airmen_and_an_ace_a_team);
  tcase_add_test(tcase, bot_prefers_its_machines);
}
