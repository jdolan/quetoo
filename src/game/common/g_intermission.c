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

#include <Objectively/List.h>

#include "g_local.h"
#include "bg_intermission.h"

Cvar *g_voteNextMap;

#define BALLOT_NONE -1

static struct {
  bool active;
  bool voting;
  char maps[MAX_NEXT_MAPS][MAX_QPATH];
  char scenarios[MAX_NEXT_MAPS][MAX_QPATH];
  char titles[MAX_NEXT_MAPS][MAX_QPATH];
  int32_t indices[MAX_NEXT_MAPS];
  int32_t numMaps;
  int32_t ballots[MAX_CLIENTS];
  int32_t published[MAX_NEXT_MAPS];
} module;

static struct {
  GameHandleClientCommandHook HandleClientCommand;
  GameFrameDidEndHook FrameDidEnd;
  GameClientWillDisconnectHook ClientWillDisconnect;
  GameConfigureLevelHook ConfigureLevel;
  GameAllowNextMapHook AllowNextMap;
} previous;

static bool installed;

/**
 * @return The rotation's entry at `index`, or `NULL` where there is none, as for -1.
 */
static const Entity *G_Intermission_Entry(const List *list, int32_t index) {

  if (index < 0) {
    return NULL;
  }

  const ListNode *node = list->head;
  for (int32_t i = 0; i < index && node; i++) {
    node = node->next;
  }

  return node ? node->element : NULL;
}

/**
 * @brief Offers the rotation's entry at `index`, if it is a map this server can actually serve. A
 * rotation may name maps that were never installed; `nextMap` does not check, but a vote would let
 * clients elect one.
 * @details Every entry is a candidate, even one that names a map another does, since a map list
 * names a map more than once to play it with each of its scenarios. What tells entries apart is the
 * label: the scenario's title, which the server reads from its file, or the map's name.
 */
static void G_Intermission_Offer(const List *list, int32_t index, int32_t current) {

  if (module.numMaps == MAX_NEXT_MAPS) {
    return;
  }

  const Entity *entry = G_Intermission_Entry(list, index);
  if (entry == NULL) {
    return;
  }

  const char *name = gi.EntityValue(entry, "name")->string;
  if (!name || !*name) {
    return;
  }

  const char *scenario = gi.EntityValue(entry, "scenario")->string;

  // a rotation may play a sortie or a mission of a campaign, but no one votes for one
  if (Cm_ScenarioKind(scenario) != SCENARIO_MULTIPLAYER) {
    return;
  }

  // what we are playing is not a thing to vote for, however often the rotation lists it: the map and
  // scenario of the entry we came from, or, from outside the rotation, this map without a scenario
  const Entity *playing = G_Intermission_Entry(list, current);
  if (playing) {
    if (!Str_Compare(name, gi.EntityValue(playing, "name")->string) &&
        !Str_Compare(scenario, gi.EntityValue(playing, "scenario")->string)) {
      return;
    }
  } else if (!*scenario && !Str_Compare(name, gameLevel.name)) {
    return;
  }

  // nor is what is already offered, however often the rotation lists it: the same map and scenario
  for (int32_t i = 0; i < module.numMaps; i++) {
    if (!Str_Compare(module.maps[i], name) && !Str_Compare(module.scenarios[i], scenario)) {
      return;
    }
  }

  const char *bsp = va("maps/%s.bsp", name);
  if (!gi.FileExists(bsp)) {
    G_Debug("Skipping %s, which is not installed\n", name);
    return;
  }

  char title[MAX_QPATH] = "";
  if (*scenario && !gi.ScenarioTitle(bsp, scenario, title, sizeof(title))) {
    G_Debug("Skipping %s %s, which is not installed\n", name, scenario);
    return;
  }

  // the title is a field of the config string, which a backslash separates
  for (char *c = title; *c; c++) {
    if (*c == '\\') {
      *c = '/';
    }
  }

  module.indices[module.numMaps] = index;
  Str_Copy(module.maps[module.numMaps], name, MAX_QPATH);
  Str_Copy(module.scenarios[module.numMaps], scenario, MAX_QPATH);
  Str_Copy(module.titles[module.numMaps], *title ? title : name, MAX_QPATH);
  module.numMaps++;
}

/**
 * @brief Fills the candidates from the server's rotation.
 * @details Where we are is the server's index rather than our name, since a rotation
 * may name this map more than once, and the occurrences are different places to
 * resume from. The entry we are on is offered last, after the others, so that a rotation
 * of one map's scenarios still offers each of them.
 */
static void G_Intermission_SelectMaps(void) {

  module.numMaps = 0;

  const int32_t wanted = module.voting ? MAX_NEXT_MAPS : 1;

  List *list = gi.MapList();
  if (list && list->count) {
    const int32_t length = (int32_t) list->count;

    // -1 when this level did not come from the rotation, which starts us at its head
    const int32_t current = gi.MapIndex();

    if (gi.GetCvarInteger("sv_mapListShuffle")) {
      // a shuffled rotation has no next, so offer a sample of it instead; the ordered
      // pass below tops up whatever the draws duplicated
      for (int32_t i = 0; i < length && module.numMaps < wanted; i++) {
        const int32_t index = (int32_t) RandomRangeu(0, (uint32_t) length);
        G_Intermission_Offer(list, index, current);
      }
    }

    // in order from wherever we are, which is what the rotation would have played
    for (int32_t i = 1; i <= length && module.numMaps < wanted; i++) {
      G_Intermission_Offer(list, (current + i) % length, current);
    }

    for (const ListNode *node = list->head; node; node = node->next) {
      gi.FreeEntity((Entity *) node->element);
    }

    release(list);
  }

  if (module.numMaps == 0) {
    // no rotation, or nothing in it we can serve: the server replays this map, which
    // is what `nextMap` falls back to on its own, so we leave it to do that
    module.indices[0] = -1;
    Str_Copy(module.maps[0], gameLevel.name, MAX_QPATH);
    module.scenarios[0][0] = '\0';
    Str_Copy(module.titles[0], gameLevel.name, MAX_QPATH);
    module.numMaps = 1;
  }

  // one candidate is not a choice
  module.voting &= module.numMaps > 1;
}

/**
 * @brief Counts the ballots cast for each candidate.
 */
static void G_Intermission_Count(int32_t *votes) {

  memset(votes, 0, sizeof(int32_t) * MAX_NEXT_MAPS);

  G_ForEachClient(cl, {
    const int32_t ballot = module.ballots[cl->ps.client];

    if (ballot != BALLOT_NONE && ballot < module.numMaps && G_Vote_Eligible(cl)) {
      votes[ballot]++;
    }
  });
}

/**
 * @brief Publishes the candidates and the tally to the clients, or their absence.
 */
static void G_Intermission_Publish(void) {

  if (!module.active) {
    gi.SetConfigString(CS_NEXT_MAP, "");
    return;
  }

  int32_t votes[MAX_NEXT_MAPS];
  G_Intermission_Count(votes);

  memcpy(module.published, votes, sizeof(votes));

  char string[MAX_STRING_CHARS];
  const GameNextMapMode mode = gameLevel.practice ? NEXT_MAP_PRACTICE
    : module.voting ? NEXT_MAP_VOTE : NEXT_MAP_ANNOUNCE;

  Str_Format(string, sizeof(string), "%d", mode);

  for (int32_t i = 0; i < module.numMaps; i++) {
    Str_Append(string, va("\\%s\\%s\\%s\\%d", module.maps[i], module.scenarios[i],
                          module.scenarios[i][0] ? module.titles[i] : "", votes[i]), sizeof(string));
  }

  G_Debug("%s\n", string);

  gi.SetConfigString(CS_NEXT_MAP, string);
}

/**
 * @brief Publishes the intermission's countdown.
 * @remarks The match clock stops at the intermission, so its config string is free to
 * carry this one instead; the HUD that reads it is hidden by then.
 */
static void G_Intermission_PublishTime(void) {

  const uint32_t end = gameLevel.intermission.time + INTERMISSION;

  gi.SetConfigString(CS_TIME, G_FormatTime(end > gameLevel.time ? end - gameLevel.time : 0));
}

/**
 * @brief Opens the intermission, choosing what it offers.
 */
static void G_Intermission_Begin(void) {

  module.active = true;
  module.voting = g_voteNextMap->integer && !gameLevel.practice;

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    module.ballots[i] = BALLOT_NONE;
  }

  if (!gameLevel.practice) {
    G_Intermission_SelectMaps();
  }

  // before the maps, since publishing those is what shows the view, and the clock it
  // reads still holds the match time until the next tick
  G_Intermission_PublishTime();

  G_Intermission_Publish();
}

/**
 * @brief Closes the intermission, naming the map the server should serve next.
 * @details The winner is the candidate with the most ballots, ties going to the one the
 * rotation would have played anyway. This runs in the frame that ends the intermission,
 * before the queued `nextMap` is executed.
 */
static void G_Intermission_End(void) {

  int32_t votes[MAX_NEXT_MAPS];
  G_Intermission_Count(votes);

  int32_t winner = 0, cast = votes[0];
  for (int32_t i = 1; i < module.numMaps; i++) {
    cast += votes[i];

    if (votes[i] > votes[winner]) {
      winner = i;
    }
  }

  if (module.voting) {
    gi.BroadcastPrint(PRINT_HIGH, "%s wins the vote with %d of %d\n",
                      module.titles[winner], votes[winner], cast);
  }

  if (module.numMaps && module.indices[winner] >= 0) {
    gi.SetNextMap(module.indices[winner]);
  }

  module.active = false;
  module.voting = false;
  module.numMaps = 0;

  G_Intermission_Publish();
}

/**
 * @brief Records a ballot, which a client may change until the intermission ends.
 */
static void G_Intermission_Cast(GameClient *cl, int32_t map) {

  if (!module.active || !module.voting) {
    gi.ClientPrint(cl, PRINT_HIGH, "No map vote is in progress\n");
    return;
  }

  if (map < 0 || map >= module.numMaps) {
    gi.ClientPrint(cl, PRINT_HIGH, "Usage: voteMap 1 - %d\n", module.numMaps);
    return;
  }

  if (!G_Vote_Eligible(cl)) {
    return;
  }

  if (module.ballots[cl->ps.client] == map) {
    return;
  }

  module.ballots[cl->ps.client] = map;

  gi.ClientPrint(cl, PRINT_HIGH, "You voted for %s\n", module.maps[map]);

  G_Intermission_Publish();
}

/**
 * @brief `voteMap <n>`, where `n` is the candidate as the client game numbers them.
 */
static bool G_HandleClientCommand_Intermission(GameClient *cl, const char *cmd) {

  if (Str_Compare(cmd, "voteMap")) {
    return previous.HandleClientCommand(cl, cmd);
  }

  if (gi.Argc() < 2) {
    gi.ClientPrint(cl, PRINT_HIGH, "Usage: voteMap <number>\n");
    return true;
  }

  G_Intermission_Cast(cl, (int32_t) strtol(gi.Argv(1), NULL, 10) - 1);

  return true;
}

/**
 * @brief Opens and closes the intermission around the level's own clock, and keeps the
 * countdown and the tally published while it runs.
 */
static void G_FrameDidEnd_Intermission(void) {

  const GameIntermission *intermission = &gameLevel.intermission;

  if (intermission->time && !intermission->didExit) {

    if (!module.active) {
      G_Intermission_Begin();
    }

    if (gameLevel.frameNum % QUETOO_TICK_RATE == 0) {
      G_Intermission_PublishTime();
    }

    int32_t votes[MAX_NEXT_MAPS];
    G_Intermission_Count(votes);

    if (memcmp(votes, module.published, sizeof(votes))) {
      G_Intermission_Publish();
    }

  } else if (module.active) {
    G_Intermission_End();
  }

  previous.FrameDidEnd();
}

/**
 * @brief A leaving client's ballot leaves with them, so that it can neither decide the
 * vote nor be inherited by whoever takes their slot.
 */
static void G_ClientWillDisconnect_Intermission(GameClient *cl) {

  if (module.ballots[cl->ps.client] != BALLOT_NONE) {
    module.ballots[cl->ps.client] = BALLOT_NONE;

    G_Intermission_Publish();
  }

  previous.ClientWillDisconnect(cl);
}

/**
 * @brief A practice match holds until the player chooses what to play next, which the client
 * game does by writing the map list and running `nextMap`.
 */
static bool G_AllowNextMap_Intermission(void) {

  if (gameLevel.practice) {
    return false;
  }

  return previous.AllowNextMap();
}

/**
 * @brief An intermission does not outlive its level.
 */
static void G_ConfigureLevel_Intermission(void) {

  module.active = false;
  module.voting = false;
  module.numMaps = 0;

  G_Intermission_Publish();

  previous.ConfigureLevel();
}

/**
 * @brief Installs the intermission over the hooks it needs, once per module image.
 */
void G_Intermission_Init(void) {

  g_voteNextMap = gi.AddCvar("g_voteNextMap", "1", CVAR_SERVER_INFO,
                               "Whether clients vote for the next map during the intermission.");

  if (!installed) {
    installed = true;

    previous.HandleClientCommand = G_HandleClientCommand;
    G_HandleClientCommand = G_HandleClientCommand_Intermission;

    previous.FrameDidEnd = G_FrameDidEnd;
    G_FrameDidEnd = G_FrameDidEnd_Intermission;

    previous.ClientWillDisconnect = G_ClientWillDisconnect;
    G_ClientWillDisconnect = G_ClientWillDisconnect_Intermission;

    previous.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Intermission;

    previous.AllowNextMap = G_AllowNextMap;
    G_AllowNextMap = G_AllowNextMap_Intermission;
  }
}
