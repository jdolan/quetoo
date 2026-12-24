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

static GameClient clients[4];
static GameAi ais[4];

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
  sv_maxClients = Cvar_Add("sv_maxClients", "4", 0, "");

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

int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  Suite *suite = suite_create("check_g_ai");

  TCase *tcase = tcase_create("roster");
  tcase_add_checked_fixture(tcase, setup, teardown);
  tcase_add_test(tcase, a_group_is_never_drawn);
  tcase_add_test(tcase, a_group_is_drawn_when_asked_for);
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
