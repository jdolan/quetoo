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

#include "g_aces.h"

/**
 * @file
 * @brief The campaign's missions. A mission is a practice match of a single life that the player wins by what
 * they do, as its worldspawn's `mission_*` keys say, and not by their team's score: how many aircraft they
 * shoot down, whether they then land at a field of their team's, and whether a flight of their team's gets
 * home. It is lost where the player is shot down or taken prisoner, where that flight loses an aircraft, or
 * at the time limit.
 */

/**
 * @brief The level's mission.
 */
static struct {
  /**
   * @brief The player's team, or NULL where the level is no mission.
   */
  const GameTeam *team;

  /**
   * @brief The enemy aircraft that the player must shoot down.
   */
  int32_t downs;

  /**
   * @brief Whether they must then land at a field of their team's.
   */
  bool home;

  /**
   * @brief The name of the flight of their team's that must get home, or empty.
   */
  char escort[MAX_QPATH];

  /**
   * @brief The aircraft, and the field, that the player flies it in: their team's first field, and the first
   * aircraft that it keeps.
   */
  char aircraft[MAX_QPATH], field[MAX_QPATH];

  /**
   * @brief How the player's flight ended, once it has; and whether it has.
   */
  GameFlightEnd end;
  bool ended;

  /**
   * @brief Whether the mission is decided, and won.
   */
  bool decided, won;
} module;

/**
 * @brief Publishes the mission in `CS_MISSION`, for the client games: the player's team, what they fly and
 * where from, and whether it is won.
 */
static void G_PublishMission(void) {

  char info[MAX_INFO_STRING_STRING] = "";

  if (module.team) {
    InfoString_Set(info, "team", module.team->name);
    InfoString_Set(info, "id", va("%d", module.team->id));
    InfoString_Set(info, "aircraft", module.aircraft);
    InfoString_Set(info, "field", module.field);
    InfoString_Set(info, "won", module.won ? "1" : "0");
  }

  gi.SetConfigString(CS_MISSION, info);
}

/**
 * @return The flight of the name, of the mission's team, or NULL.
 */
static const GameInfoFlight *G_MissionEscort(void) {

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    const GameInfoFlight *flight = &gameScenario.flights[i];

    if (!Str_CaseCompare(flight->name, module.escort) && flight->aerodrome && flight->aerodrome->team == module.team) {
      return flight;
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
void G_InitMission(void) {

  memset(&module, 0, sizeof(module));

  const Entity *world = ge.entities[0]->def;
  const char *team = gi.EntityValue(world, "mission_team")->string;

  if (gameLevel.singleLife && *team) {
    module.team = G_TeamByName(team);
    if (!module.team) {
      G_Warn("The mission's team, %s, is not a team of the level\n", team);
    }
  }

  if (module.team) {
    module.downs = gi.EntityValue(world, "mission_downs")->integer;
    module.home = gi.EntityValue(world, "mission_home")->integer;
    Str_Copy(module.escort, gi.EntityValue(world, "mission_escort")->string, sizeof(module.escort));

    for (int32_t i = 0; i < gameNumAerodromes && !*module.field; i++) {
      const GameAerodrome *aerodrome = &gameAerodromes[i];

      if (aerodrome->team == module.team && aerodrome->spawnPoints.count) {
        Str_Copy(module.field, aerodrome->name, sizeof(module.field));
        Str_Copy(module.aircraft, aerodrome->aircraft, Mini((int32_t) strcspn(aerodrome->aircraft, " ") + 1, (int32_t) sizeof(module.aircraft)));
      }
    }

    if (!*module.field) {
      G_Warn("The mission's team has no field for the player to fly from\n");
    }

    if (*module.escort && !G_MissionEscort()) {
      G_Warn("The mission's escort, %s, is not a flight of its team\n", module.escort);
      *module.escort = '\0';
    }
  }

  G_PublishMission();
}

/**
 * @see g_aces.h
 */
const GameTeam *G_MissionTeam(void) {
  return module.team;
}

/**
 * @see g_aces.h
 */
void G_MissionFlightEnded(const GameClient *cl, GameFlightEnd end) {

  if (module.team && !cl->ai) {
    module.ended = true;
    module.end = end;
  }
}

/**
 * @return The player of the mission, or NULL while none has joined its team.
 */
static const GameClient *G_MissionPlayer(void) {

  G_ForEachClient(cl, {
    if (!cl->ai && !cl->persistent.spectator && cl->persistent.team == module.team) {
      return cl;
    }
  });

  return NULL;
}

/**
 * @brief Decides the mission: publishes it, and tells the player.
 */
static void G_DecideMission(bool won, const char *reason) {

  module.decided = true;
  module.won = won;

  G_PublishMission();

  gi.BroadcastPrint(PRINT_HIGH, "%s%s%s\n", won ? "Mission accomplished" : "Mission failed", reason ? ": " : "",
                    reason ?: "");
}

/**
 * @see g_aces.h
 */
bool G_CheckMission(void) {

  if (!module.team || module.decided) {
    return false;
  }

  const GameClient *cl = G_MissionPlayer();
  if (!cl) {
    return false;
  }

  bool escorted = true;
  const GameInfoFlight *escort = *module.escort ? G_MissionEscort() : NULL;
  if (escort) {
    escorted = false;

    for (int32_t i = 0; i < escort->count; i++) {
      if (escort->down[i]) {
        G_DecideMission(false, va("%s lost an aircraft", escort->name));
        return true;
      }

      escorted |= escort->home[i];
    }
  }

  // shot down, or taken prisoner, the mission is lost, and the player's debrief offers to fly it again
  if (module.ended && (module.end == FLIGHT_KILLED || module.end == FLIGHT_CAPTURED)) {
    G_DecideMission(false, NULL);
    return false;
  }

  if (cl->persistent.frags - gameAircraft[cl->ps.client].sortie.kills < module.downs) {
    return false;
  }

  if (module.home && !(module.ended && module.end == FLIGHT_HOME)) {
    return false;
  }

  if (!escorted) {
    return false;
  }

  G_DecideMission(true, NULL);
  return true;
}
