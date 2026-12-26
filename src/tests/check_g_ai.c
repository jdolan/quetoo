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

#include <Objectively/List.h>

#include "collision/entity.h"
#include "g_local.h"

Quetoo quetoo;

GameImport gi;
GameExport ge;
GameLevel gameLevel;
Cvar *sv_maxClients;
GameTeam gameTeamList[MAX_TEAMS];

GameTeam *G_TeamByName(const char *c) {
  return NULL;
}

GameTeam *G_SmallestTeam(void) {
  return NULL;
}

/**
 * @brief Two AI players of the ordinary kind, and two of a group.
 */
static const char *rosterString =
  "{\n\tname Guynemer\n\tskin qforcer/default\n\tskill .9\n\taggression .8\n\tawareness .8\n}\n"
  "{\n\tname \"Sgt Hughes\"\n\tskin qforcer/default\n\tgroup airmen\n\tskill .5\n\taggression .5\n\tawareness .5\n}\n"
  "{\n\tname \"Cpl Dubois\"\n\tskin qforcer/default\n\tgroup airmen\n\tskill .5\n\taggression .5\n\tawareness .5\n}\n"
  "{\n\tname Fonck\n\tskin qforcer/default\n\tskill .9\n\taggression .6\n\tawareness .9\n}\n";

static int64_t Test_LoadFile(const char *filename, void **buffer) {
  *buffer = strdup(rosterString);
  return (int64_t) strlen(rosterString);
}

static GameClient clients[24];
static GameAi ais[24];

/**
 * @brief Puts an AI player of the roster in the game.
 */
static void Test_Join(int32_t slot, const char *name) {
  ais[slot].roster = G_Ai_FindRoster(name);
  ck_assert_ptr_nonnull(ais[slot].roster);
  clients[slot].ai = &ais[slot];
  clients[slot].inUse = true;
}

/**
 * @brief Setup fixture.
 */
static void setup(void) {

  Mem_Init();
  Cmd_Init();
  Cvar_Init();

  gi.LoadFile = Test_LoadFile;
  gi.FreeFile = free;
  gi.LoadEntities = Entity_LoadAll;
  gi.FreeEntity = Entity_Free;
  gi.EntityValue = Entity_Value;
  gi.Malloc = Mem_TagMalloc;
  gi.AddCvar = Cvar_Add;
  gi.Warn = Com_Warn_;
  gi.Print = Com_Print;

  memset(clients, 0, sizeof(clients));
  for (size_t i = 0; i < lengthof(clients); i++) {
    ge.clients[i] = &clients[i];
  }
  sv_maxClients = Cvar_Add("sv_maxClients", "24", 0, "");

  memset(&gameLevel, 0, sizeof(gameLevel));

  G_Ai_InitSkins();
}

/**
 * @brief Teardown fixture.
 */
static void teardown(void) {
  G_Ai_ShutdownSkins();
  Cvar_Shutdown();
  Cmd_Shutdown();
  Mem_Shutdown();
}

/**
 * @brief An AI player of a group is never drawn, not even when every other one is in the game.
 */
START_TEST(a_group_is_never_drawn)
  {
    char info[MAX_INFO_STRING_STRING];

    for (int32_t i = 0; i < 50; i++) {
      const GameAiRoster *entry = G_Ai_GetRoster(&clients[0], NULL, info);
      ck_assert_str_eq(entry->group, "");
    }

    Test_Join(0, "Guynemer");
    Test_Join(1, "Fonck");

    for (int32_t i = 0; i < 50; i++) {
      const GameAiRoster *entry = G_Ai_GetRoster(&clients[2], NULL, info);
      ck_assert_str_eq(entry->group, "");
    }
  }
END_TEST

/**
 * @brief A group gives each of its AI players once, and then none.
 */
START_TEST(a_group_is_drawn_when_asked_for)
  {
    const GameAiRoster *first = G_Ai_FindGroupRoster("airmen");
    ck_assert_ptr_nonnull(first);
    ck_assert_str_eq(first->group, "airmen");
    Test_Join(0, first->name);

    const GameAiRoster *second = G_Ai_FindGroupRoster("airmen");
    ck_assert_ptr_nonnull(second);
    ck_assert_ptr_ne(second, first);
    Test_Join(1, second->name);

    ck_assert_ptr_null(G_Ai_FindGroupRoster("airmen"));
    ck_assert_ptr_null(G_Ai_FindGroupRoster("Guynemer"));
    ck_assert_ptr_null(G_Ai_FindGroupRoster(""));
  }
END_TEST

/**
 * @brief Puts a bot of the roster, or a human if `name` is NULL, in the game on a team: an added bot, which the
 * population control neither counts nor kicks, if `added`.
 */
static void Test_JoinTeam(int32_t slot, const char *name, int32_t team, bool added) {
  if (name) {
    Test_Join(slot, name);
    ais[slot].added = added;
  } else {
    clients[slot].ai = NULL;
    clients[slot].inUse = true;
  }
  clients[slot].persistent.team = &gameTeamList[team];
}

/**
 * @brief Each team of eight bots, filled in turn, so that the last to connect is on the second team. @return The
 * team of the bot that the population control kicks once a human has joined the first team, or the second.
 */
static int32_t Test_Kicked(int32_t humanTeam, int32_t flights) {

  gameLevel.teams = true;

  for (int32_t i = 0; i < 16; i++) {
    Test_JoinTeam(i, "Fonck", TEAM_RED + (i & 1), false);
  }
  for (int32_t i = 0; i < flights; i++) {
    Test_JoinTeam(17 + i, "Fonck", TEAM_BLUE, true);
  }
  Test_JoinTeam(16, NULL, humanTeam, false);

  const GameClient *kick = G_Ai_KickChoice();
  ck_assert_ptr_nonnull(kick);
  ck_assert_ptr_nonnull(kick->ai);
  ck_assert(!kick->ai->added);

  return (int32_t) (kick->persistent.team - gameTeamList);
}

/**
 * @brief A human who joins a team of eight against eight takes a bot of the team that they join, whichever it
 * is, and the teams are level again; the scripted flights on top of a team never make it look the larger.
 */
START_TEST(a_human_who_joins_takes_a_bot_of_their_team)
  {
    ck_assert_int_eq(Test_Kicked(TEAM_RED, 0), TEAM_RED);
    ck_assert_int_eq(Test_Kicked(TEAM_BLUE, 0), TEAM_BLUE);

    // three flights of the blue team's, which the population control does not count
    ck_assert_int_eq(Test_Kicked(TEAM_RED, 3), TEAM_RED);
    ck_assert_int_eq(Test_Kicked(TEAM_BLUE, 3), TEAM_BLUE);
  }
END_TEST

/**
 * @brief With no teams, the last bot to connect goes, as it did.
 */
START_TEST(a_match_without_teams_kicks_the_last_bot)
  {
    for (int32_t i = 0; i < 4; i++) {
      Test_Join(i, "Fonck");
    }
    Test_JoinTeam(4, NULL, TEAM_RED, false);

    ck_assert_ptr_eq(G_Ai_KickChoice(), &clients[3]);

    // a level's named pilot goes last
    Str_Copy(gameLevel.ai, "Guynemer", sizeof(gameLevel.ai));
    Test_Join(3, "Guynemer");
    ck_assert_ptr_eq(G_Ai_KickChoice(), &clients[2]);
  }
END_TEST

/**
 * @brief The largest team gives up a bot that its level does not name before one that it does; when it has no bot
 * to give, the other team's does; and a bot that the server no longer allows goes first, whichever its team.
 */
START_TEST(the_largest_team_gives_up_an_unnamed_bot_first)
  {
    gameLevel.teams = true;
    Str_Copy(gameLevel.ai, "Guynemer", sizeof(gameLevel.ai));

    // red: a named bot and an unnamed one, then a human; blue: two unnamed bots
    Test_JoinTeam(0, "Guynemer", TEAM_RED, false);
    Test_JoinTeam(1, "Fonck", TEAM_RED, false);
    Test_JoinTeam(2, NULL, TEAM_RED, false);
    Test_JoinTeam(3, "Fonck", TEAM_BLUE, false);
    Test_JoinTeam(4, "Fonck", TEAM_BLUE, false);
    ck_assert_ptr_eq(G_Ai_KickChoice(), &clients[1]);

    // red is the larger, and has only its named bot left to go
    Test_JoinTeam(1, NULL, TEAM_RED, false);
    ck_assert_ptr_eq(G_Ai_KickChoice(), &clients[0]);

    // red is larger still, and has no bots at all
    Test_JoinTeam(0, NULL, TEAM_RED, false);
    ck_assert_ptr_eq(G_Ai_KickChoice(), &clients[4]);

    // level teams: the last of the two goes, as it did
    Test_JoinTeam(5, NULL, TEAM_BLUE, false);
    Test_JoinTeam(6, NULL, TEAM_BLUE, false);
    ck_assert_ptr_eq(G_Ai_KickChoice(), &clients[4]);
  }
END_TEST

int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  Suite *suite = suite_create("check_g_ai");

  TCase *tcase = tcase_create("roster");
  tcase_add_checked_fixture(tcase, setup, teardown);
  tcase_add_test(tcase, a_group_is_never_drawn);
  tcase_add_test(tcase, a_group_is_drawn_when_asked_for);
  tcase_add_test(tcase, a_human_who_joins_takes_a_bot_of_their_team);
  tcase_add_test(tcase, a_match_without_teams_kicks_the_last_bot);
  tcase_add_test(tcase, the_largest_team_gives_up_an_unnamed_bot_first);
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
