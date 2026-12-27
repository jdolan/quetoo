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
 * shoot down, whether an objective is met, whether they then land at a field of their team's, and whether
 * enough of a flight of their team's gets home. It is lost once any of that can no longer be done, or at the
 * time limit.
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
   * @brief The name of the `func_objective` that must be met, or empty.
   */
  char objective[MAX_QPATH];

  /**
   * @brief Whether the team's progress toward it counts, as a patrol held or a field closed is won together,
   * and a flight's crew lost is nobody's; or else the player's own alone, as a balloon burned or a gun
   * destroyed is; and the player's own.
   */
  bool shared;
  int32_t progress;

  /**
   * @brief The name of the flight of their team's that must get home, or empty; how many of its aircraft
   * must; and a bit for each of them that has been lost, which does not count though its crew flies on.
   */
  char escort[MAX_QPATH];
  int32_t escortHome;
  uint32_t escortLost;

  /**
   * @brief The aircraft, and the field, that the player flies it in: their team's first field, and the first
   * aircraft that it keeps.
   */
  char aircraft[MAX_QPATH], field[MAX_QPATH];

  /**
   * @brief The livery of it that the level names, or empty.
   */
  char livery[MAX_QPATH];

  /**
   * @brief How the player's flight ended, once it has; and whether it has.
   */
  GameFlightEnd end;
  bool ended;

  /**
   * @brief Whether the mission is decided, and won.
   */
  bool decided, won;

  /**
   * @brief Why it was lost, as the player is told, or empty.
   */
  char reason[MAX_QPATH];
} module;

/**
 * @brief Publishes the mission in `CS_MISSION`, for the client games: the player's team, what they fly and
 * where from, the flight that they escort, and once it is decided, whether it is won, and why it was lost.
 */
static void G_PublishMission(void) {

  char info[MAX_INFO_STRING_STRING] = "";

  if (module.team) {
    InfoString_Set(info, "team", module.team->name);
    InfoString_Set(info, "id", va("%d", module.team->id));
    InfoString_Set(info, "aircraft", module.aircraft);
    InfoString_Set(info, "field", module.field);

    if (*module.livery) {
      InfoString_Set(info, "livery", module.livery);
    }

    if (*module.escort) {
      InfoString_Set(info, "escort", module.escort);
    }

    if (module.decided) {
      InfoString_Set(info, "won", module.won ? "1" : "0");
    }

    if (*module.reason) {
      InfoString_Set(info, "reason", module.reason);
    }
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
 * @return The mission's objective, or NULL.
 */
static const GameObjectiveControl *G_MissionObjective(void) {

  for (int32_t i = 0; i < gameNumObjectives; i++) {
    if (!Str_Compare(gameObjectives[i].name, module.objective)) {
      return &gameObjectives[i];
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
bool G_MissionKeeps(const GameTeam *team, const char *objective) {

  // where only the player's own progress counts, a wingman who got there first would leave them none to make
  return *module.objective && !module.shared && team == module.team && !Str_Compare(objective, module.objective);
}

/**
 * @see g_aces.h
 */
void G_MissionObjectiveEvent(const char *name, const GameClient *pilot) {

  if (module.team && pilot && !pilot->ai && !Str_Compare(name, module.objective)) {
    module.progress++;
  }
}

/**
 * @see g_aces.h
 */
void G_InitMission(void) {

  memset(&module, 0, sizeof(module));

  const Entity *world = ge.entities[0]->def;
  const char *team = gi.EntityValue(world, "mission_team")->string;

  if (gameLevel.singleLife && *team) {

    // one of the war's two teams, which the level has not counted yet, and G_TeamByName looks only among
    // those that it has
    GameTeam *const war[] = { &gameTeamList[TEAM_RED], &gameTeamList[TEAM_BLUE] };

    for (size_t i = 0; i < lengthof(war) && !module.team; i++) {
      if (!Str_ColorCompare(war[i]->name, team)) {
        module.team = war[i];
      }
    }

    if (!module.team) {
      G_Warn("The mission's team, %s, is not a team of the level\n", team);
    }
  }

  if (module.team) {
    module.downs = gi.EntityValue(world, "mission_downs")->integer;
    module.home = gi.EntityValue(world, "mission_home")->integer;
    Str_Copy(module.objective, gi.EntityValue(world, "mission_objective")->string, sizeof(module.objective));
    Str_Copy(module.escort, gi.EntityValue(world, "mission_escort")->string, sizeof(module.escort));

    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      module.shared |= *module.objective && !Str_Compare(gameAerodromes[i].objective, module.objective);
    }

    for (int32_t i = 0; i < gameNumCaps; i++) {
      module.shared |= *module.objective && !Str_Compare(gameCaps[i].objective, module.objective);
    }

    for (int32_t i = 0; i < gameScenario.numFlights; i++) {
      module.shared |= *module.objective && !Str_Compare(gameScenario.flights[i].objective, module.objective);
    }

    if (*module.objective && !G_MissionObjective()) {
      G_Warn("The mission's objective, %s, is not an objective of the level\n", module.objective);
      *module.objective = '\0';
    }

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

    const char *livery = gi.EntityValue(world, "mission_livery")->string;
    if (*livery && *module.aircraft) {
      const PMoveAircraft *aircraft = Pm_Aircraft(Pm_AircraftIndex(module.aircraft));

      if (!Str_CaseCompare(livery, "default")
          || gi.FileExists(va("models/aircraft/%s/%s.skin", Pm_AircraftModel(aircraft), livery))) {
        Str_Copy(module.livery, livery, sizeof(module.livery));
      } else {
        G_Warn("The mission's livery, %s, is not a livery of the %s\n", livery, aircraft->name);
        Str_Copy(module.livery, "default", sizeof(module.livery));
      }
    }

    const GameInfoFlight *escort = G_MissionEscort();
    if (*module.escort && !escort) {
      G_Warn("The mission's escort, %s, is not a flight of its team\n", module.escort);
      *module.escort = '\0';
    }

    if (escort) {
      const int32_t home = gi.EntityValue(world, "mission_escort_home")->integer;
      module.escortHome = home > 0 ? Mini(home, escort->count) : escort->count;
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
 * @see g_aces.h
 */
bool G_MissionFlightOver(void) {
  return module.team && module.ended;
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
  Str_Copy(module.reason, won || !reason ? "" : reason, sizeof(module.reason));

  G_PublishMission();

  const char *outcome = won ? "Mission accomplished" : "Mission failed";

  gi.BroadcastPrint(PRINT_HIGH, "%s%s%s\n", outcome, reason ? ": " : "", reason ?: "");

  // still in the air, the player has the last minute to fly
  if (!module.ended) {
    G_TeamCenterPrint(module.team, "%s%s%s", outcome, reason ? "\n" : "", reason ?: "");
  }
}

/**
 * @see g_aces.h
 */
void G_MissionTimeLimit(void) {

  if (module.team && !module.decided) {
    G_DecideMission(false, "out of time");
  }
}

/**
 * @see g_aces.h
 */
bool G_CheckMission(void) {

  if (!module.team || module.decided) {
    return false;
  }

  // the escorted flight's losses are counted as they happen, whether or not the player has yet joined: a crew
  // shot down is down only until its pilot flies again
  const GameInfoFlight *escort = *module.escort ? G_MissionEscort() : NULL;
  int32_t crewsHome = 0, crewsLost = 0;

  for (int32_t i = 0; escort && i < escort->count; i++) {
    if (escort->down[i]) {
      module.escortLost |= 1u << i;
    }

    if (module.escortLost & (1u << i)) {
      crewsLost++;
    } else if (escort->home[i]) {
      crewsHome++;
    }
  }

  const GameClient *cl = G_MissionPlayer();
  if (!cl) {
    return false;
  }

  if (escort && escort->count - crewsLost < module.escortHome) {
    G_DecideMission(false, va("%s lost too many aircraft", escort->name));
    return true;
  }

  const bool escorted = !escort || crewsHome >= module.escortHome;

  // shot down, or taken prisoner, the mission is lost, and the player's debrief offers to fly it again
  if (module.ended && (module.end == FLIGHT_KILLED || module.end == FLIGHT_CAPTURED)) {
    G_DecideMission(false, NULL);

    // lost, but the level goes on, here and below, so that the player keeps their view and their debrief
    return false;
  }

  const bool downed = cl->persistent.frags - gameAircraft[cl->ps.client].sortie.kills >= module.downs;

  const GameObjectiveControl *objective = *module.objective ? G_MissionObjective() : NULL;
  const bool met = !objective || (module.shared ? objective->progress[module.team->id] : module.progress) >= objective->count;

  const bool home = !module.home || (module.ended && module.end == FLIGHT_HOME);

  // it is the player's only flight: what their own part lacks once it has ended is never done, though their
  // team may yet meet an objective of its own, and their flight get home
  if (module.ended && (!downed || (!met && !module.shared) || !home)) {
    G_DecideMission(false, home ? "your flight ended before it was done" : "you did not come home");
    return false;
  }

  if (!downed || !met || !home || !escorted) {
    return false;
  }

  G_DecideMission(true, NULL);
  return true;
}
