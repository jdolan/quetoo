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
 * @brief What a match is played for: the objective score, beside the points, each pilot's and each
 * team's, which the objective limit ends a match by; who wins it, at a limit or at the time limit; and
 * the combat air patrols, `func_cap`, which a team scores objective points by holding.
 */

/**
 * @see g_aces.h
 */
GameCap gameCaps[G_MAX_CAPS];
int32_t gameNumCaps;

/**
 * @see g_aces.h
 */
GameObjectiveControl gameObjectives[G_MAX_OBJECTIVES];
int32_t gameNumObjectives;

/**
 * @brief The most members that name an objective a level has, and the names they give, as they spawn.
 */
#define G_MAX_OBJECTIVE_REFS 64
static char objectiveRefs[G_MAX_OBJECTIVE_REFS][MAX_QPATH];
static int32_t numObjectiveRefs;

/**
 * @brief The objective points that a member event scores its pilot, and its team, unless the objective's
 * `points` says otherwise.
 */
#define G_OBJECTIVE_POINTS 1

/**
 * @see g_aces.h
 */
void G_ScoreObjective(GameClient *cl, int32_t points) {

  cl->persistent.objectives = (uint32_t) Maxi((int32_t) cl->persistent.objectives + points, 0);

  if (gameLevel.teams && cl->persistent.team) {
    G_ScoreTeamObjective(cl->persistent.team, points);
  }
}

/**
 * @see g_aces.h
 */
void G_ScoreTeamObjective(const GameTeam *team, int32_t points) {

  GameTeam *t = &gameTeamList[team->id];
  t->objectives = (int16_t) Mini(Maxi(t->objectives + points, 0), INT16_MAX);
}

/**
 * @return True if the level plays for objectives: it has an objective limit, or combat air patrols to
 * hold, or a team, or a pilot, has scored any.
 */
static bool G_PlaysObjectives(void) {

  if (gameLevel.objectiveLimit || gameNumCaps || gameNumObjectives) {
    return true;
  }

  for (int32_t i = 0; i < gameLevel.numTeams; i++) {
    if (gameTeamList[i].objectives) {
      return true;
    }
  }

  G_ForEachClient(cl, {
    if (cl->persistent.objectives) {
      return true;
    }
  });

  return false;
}

/**
 * @return True if team `a` is ahead of team `b`: on objectives, where the level plays for them and
 * they differ, else on points.
 */
static bool G_TeamAhead(const GameTeam *a, const GameTeam *b, bool objectives) {

  if (objectives && a->objectives != b->objectives) {
    return a->objectives > b->objectives;
  }

  return a->frags > b->frags;
}

/**
 * @see g_aces.h
 */
void G_AnnounceTimeLimit(void) {

  if (G_MissionTeam()) {
    G_MissionTimeLimit();
    return;
  }

  const bool objectives = G_PlaysObjectives();

  if (gameLevel.teams) {
    const GameTeam *first = NULL, *second = NULL;

    for (int32_t i = 0; i < gameLevel.numTeams; i++) {
      const GameTeam *team = &gameTeamList[i];

      if (!first || G_TeamAhead(team, first, objectives)) {
        second = first;
        first = team;
      } else if (!second || G_TeamAhead(team, second, objectives)) {
        second = team;
      }
    }

    if (!first || !second) {
      return;
    }

    if (objectives && first->objectives != second->objectives) {
      gi.BroadcastPrint(PRINT_HIGH, "The %s win on objectives, %d to %d\n", first->name, first->objectives, second->objectives);
    } else if (first->frags != second->frags) {
      gi.BroadcastPrint(PRINT_HIGH, "The %s win on points, %d to %d\n", first->name, first->frags, second->frags);
    } else {
      gi.BroadcastPrint(PRINT_HIGH, "The match is drawn\n");
    }
    return;
  }

  const GameClient *winner = NULL;
  G_ForEachClient(cl, {
    if (cl->persistent.spectator) {
      continue;
    }

    if (!winner) {
      winner = cl;
    } else if (objectives && cl->persistent.objectives != winner->persistent.objectives) {
      winner = cl->persistent.objectives > winner->persistent.objectives ? cl : winner;
    } else if (cl->persistent.score > winner->persistent.score) {
      winner = cl;
    }
  });

  if (winner) {
    gi.BroadcastPrint(PRINT_HIGH, "%s wins\n", winner->persistent.netName);
  }
}

/**
 * @see g_aces.h
 */
void G_FormatTeamState_Aces(const GameTeam *team, char *state, size_t size) {

  // the server decides what the team's card shows: its objectives where the level plays for them, else its
  // points; the client shows the number before the colon, and the text after it, if any, beneath
  if (G_PlaysObjectives()) {
    if (gameLevel.objectiveLimit) {
      snprintf(state, size, "%d:%d points, %d to win", team->objectives, team->frags, gameLevel.objectiveLimit);
    } else {
      snprintf(state, size, "%d:%d points", team->objectives, team->frags);
    }
  } else {
    snprintf(state, size, "%d:", team->frags);
  }
}

/**
 * @brief How long, in milliseconds, a match is flown on once it is decided.
 */
#define G_LAST_MINUTE_MILLIS 60000

/**
 * @brief The teams' objectives and points as the match was decided, which are its result: the last minute adds
 * to a pilot's own, and not to these.
 */
static struct {
  int16_t objectives, frags;
} result[MAX_TEAMS];

/**
 * @brief Decides the match, and begins its last minute, which the clock counts down: the winners have it to stay
 * alive in, and the losers to get even.
 */
static void G_BeginLastMinute(void) {

  gameLevel.decided = true;
  gameLevel.timeLimit = (int32_t) gameLevel.time + G_LAST_MINUTE_MILLIS;

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    result[i].objectives = gameTeamList[i].objectives;
    result[i].frags = gameTeamList[i].frags;
  }
}

/**
 * @brief Tells everyone that the team, or the pilot without teams, has won the match, and begins its last minute.
 */
static void G_WinMatch(const char *limit, const GameTeam *team, const GameClient *pilot) {

  G_BeginLastMinute();

  if (pilot) {
    gi.BroadcastPrint(PRINT_HIGH, "%s limit hit: %s wins. One minute left\n", limit, pilot->persistent.netName);
    return;
  }

  gi.BroadcastPrint(PRINT_HIGH, "%s limit hit: the %s win. One minute left\n", limit, team->name);

  for (int32_t i = 0; i < gameLevel.numTeams; i++) {
    G_TeamCenterPrint(&gameTeamList[i], "The %s win!\n%s", team->name,
                      &gameTeamList[i] == team ? "One minute left: stay alive" : "One minute left: get even");
  }
}

/**
 * @return True if the last minute of the decided match is over. The result stands meanwhile, whatever is shot down.
 */
static bool G_CheckLastMinute(void) {

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    gameTeamList[i].objectives = result[i].objectives;
    gameTeamList[i].frags = result[i].frags;
  }

  // a frame before the clock runs out, which would announce the time limit
  return gameLevel.time + QUETOO_TICK_MILLIS >= (uint32_t) gameLevel.timeLimit;
}

/**
 * @see g_aces.h
 */
bool G_CheckWinner_Aces(void) {

  if (gameLevel.decided) {
    return G_CheckLastMinute() || G_MissionFlightOver();
  }

  // a mission is decided by what its player does, not by any score. One whose flight is over has no last minute to fly
  if (G_MissionTeam()) {
    if (!G_CheckMission()) {
      return false;
    }

    if (G_MissionFlightOver()) {
      return true;
    }

    G_BeginLastMinute();
    return false;
  }

  if (gameLevel.objectiveLimit) {
    if (gameLevel.teams) {
      for (int32_t i = 0; i < gameLevel.numTeams; i++) {
        if (gameTeamList[i].objectives >= gameLevel.objectiveLimit) {
          G_WinMatch("Objective", &gameTeamList[i], NULL);
          return false;
        }
      }
    } else {
      G_ForEachClient(cl, {
        if (cl->persistent.objectives >= (uint32_t) gameLevel.objectiveLimit) {
          G_WinMatch("Objective", NULL, cl);
          return false;
        }
      });
    }
  }

  if (!gameLevel.scoreLimit) {
    return false;
  }

  if (gameLevel.teams) {
    for (int32_t i = 0; i < gameLevel.numTeams; i++) {
      if (gameTeamList[i].frags >= gameLevel.scoreLimit) {
        G_WinMatch("Score", &gameTeamList[i], NULL);
        return false;
      }
    }
  } else {
    G_ForEachClient(cl, {
      if (cl->persistent.score >= gameLevel.scoreLimit) {
        G_WinMatch("Score", NULL, cl);
        return false;
      }
    });
  }

  return false;
}

/**
 * @brief How long, in milliseconds, a team holds a combat air patrol, without a break, to score a minute;
 * and the radius and the height of one, in metres, and its points a minute, by default.
 */
#define G_CAP_HOLD_MILLIS 60000
#define G_CAP_RADIUS 1000.f
#define G_CAP_HEIGHT 1000.f
#define G_CAP_POINTS 5

/**
 * @see g_aces.h
 */
GameCap *G_Cap(const GameEntity *ent) {

  for (int32_t i = 0; i < gameNumCaps; i++) {
    if (gameCaps[i].ent == ent) {
      return &gameCaps[i];
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
bool G_Cap_Contains(const GameCap *cap, const Vec3 point) {

  if (point.z < cap->origin.z - cap->height * .5f || point.z > cap->origin.z + cap->height * .5f) {
    return false;
  }

  return Vec2_Distance(Vec3_XY(point), Vec3_XY(cap->origin)) <= cap->radius;
}

/**
 * @see g_aces.h
 */
bool G_Cap_Counts(const GameCap *cap, const GameClient *cl) {

  if (!G_IsAirborne(cl) || !cl->persistent.team) {
    return false;
  }

  return G_Cap_Contains(cap, cl->entity->s.origin);
}

/**
 * @see g_aces.h
 */
const GameTeam *G_Cap_Holder(const GameCap *cap) {

  int32_t counts[MAX_TEAMS] = { 0 };

  G_ForEachClient(cl, {
    if (G_Cap_Counts(cap, cl)) {
      counts[cl->persistent.team->id]++;
    }
  });

  // the team with the most aircraft in it, alone: a tie, or an empty sky, is no one's
  const GameTeam *holder = NULL;
  int32_t most = 0;
  bool tied = false;

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    if (counts[i] > most) {
      most = counts[i];
      holder = &gameTeamList[i];
      tied = false;
    } else if (counts[i] && counts[i] == most) {
      tied = true;
    }
  }

  return tied ? NULL : holder;
}

/**
 * @return The combat air patrol's title, as the messages give it: "the Proyart CAP", or "the CAP".
 */
static const char *G_Cap_Title(const GameCap *cap) {
  return *cap->name ? va("the %s CAP", cap->name) : "the CAP";
}

/**
 * @brief Publishes the combat air patrol in `CS_CAPS`: where it is, its size, who holds it, and for how
 * long, in whole seconds.
 */
static void G_Cap_Publish(GameCap *cap) {

  cap->published = cap->holder ? (int32_t) ((gameLevel.time - cap->since) / 1000) : 0;

  char info[MAX_INFO_STRING_STRING] = "";
  if (*cap->name) {
    InfoString_Set(info, "name", cap->name);
  }
  InfoString_Set(info, "origin", va("%.0f %.0f %.0f", cap->origin.x, cap->origin.y, cap->origin.z));
  InfoString_Set(info, "radius", va("%.0f", cap->radius));
  InfoString_Set(info, "height", va("%.0f", cap->height));
  InfoString_Set(info, "team", va("%d", cap->holder ? cap->holder->id : TEAM_NONE));
  InfoString_Set(info, "held", va("%d", cap->published));

  gi.SetConfigString(CS_CAPS + (int32_t) (cap - gameCaps), info);
}

/**
 * @see g_aces.h
 */
void G_Cap_Think(GameEntity *ent) {

  GameCap *cap = G_Cap(ent);
  if (!cap) {
    return;
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  const GameTeam *holder = G_Cap_Holder(cap);

  // the moment it changes hands, or is tied, or empties, the hold begins again
  if (holder != cap->holder) {
    cap->holder = holder;
    cap->since = gameLevel.time;

    if (holder && holder != cap->taken) {
      cap->taken = holder;
      gi.BroadcastPrint(PRINT_HIGH, "The %s hold %s\n", holder->name, G_Cap_Title(cap));
    }

    G_Cap_Publish(cap);
    return;
  }

  if (!holder) {
    return;
  }

  // a minute held, without a break, scores the team its points, and each of its pilots in it the same
  // on their own line; and the next minute begins
  if (gameLevel.time - cap->since >= G_CAP_HOLD_MILLIS) {
    cap->since += G_CAP_HOLD_MILLIS;

    // a minute scores each pilot of the holding team in the patrol its points, as a kill does, whether or not
    // the patrol names an objective; and counts toward that objective, if it names one, which scores its points
    const int32_t objectivePoints = G_Objective_Points(cap->objective);
    G_Objective_Event(cap->objective, holder, NULL);

    G_ForEachClient(cl, {
      if (cl->persistent.team == holder && G_Cap_Counts(cap, cl)) {
        G_ScorePoints(cl, cap->points);

        if (objectivePoints) {
          cl->persistent.objectives += (uint32_t) objectivePoints;
        }
      }
    });

    if (objectivePoints) {
      gi.BroadcastPrint(PRINT_HIGH, "The %s held %s for a minute: %d points, %d objective points\n", holder->name,
                        G_Cap_Title(cap), cap->points, objectivePoints);
    } else {
      gi.BroadcastPrint(PRINT_HIGH, "The %s held %s for a minute: %d points\n", holder->name, G_Cap_Title(cap), cap->points);
    }
  }

  if ((int32_t) ((gameLevel.time - cap->since) / 1000) != cap->published) {
    G_Cap_Publish(cap);
  }
}

/*QUAKED func_cap (.9 .7 .2) (-32 -32 -32) (32 32 32)
 Aces: a combat air patrol, a cylinder of sky that a team holds by flying more aircraft in it than the other team does. A team that holds it every moment of a minute scores each of its pilots in it its points, and counts that minute toward the objective it names, if any, and so on for each minute that it holds it; the moment it changes hands, or is tied, or is empty, the minute begins again. Aircraft on the ground do not count. Everyone is told when a team takes it, and each minute that a team scores by it. The chart draws it, shaded in the color of the team that holds it, and the markers name it. Place it over the lines, by its origin alone if its defaults suit: a scenario can add one, as it has no brush.
 -------- KEYS --------
 origin : The middle of the cylinder.
 name : Its name, which the chart, the markers and the messages give it, as "the Proyart CAP" (e.g. Proyart).
 radius : Its radius, in metres (default 1000).
 height : Its height, in metres (default 1000): its floor is half of it below its origin, and its ceiling half of it above.
 points : The score points that a minute's hold awards each of the holding team's pilots in it, as a kill does, whether or not the patrol names an objective: a whole number, 0 or more (default 5).
 objective : The func_objective that each minute's hold counts toward, by its name, if any: unset, a minute scores no objective points; otherwise it scores that objective's points, to the team that holds it and to each of its pilots in it.
*/
void G_func_cap(GameEntity *ent) {

  if (gameNumCaps == G_MAX_CAPS) {
    G_Warn("%s is one more than the %d combat air patrols a level holds, and is dropped\n", etos(ent), G_MAX_CAPS);
    G_FreeEntity(ent);
    return;
  }

  GameCap *cap = &gameCaps[gameNumCaps++];
  memset(cap, 0, sizeof(*cap));

  cap->ent = ent;
  cap->origin = ent->s.origin;

  Str_Copy(cap->name, gi.EntityValue(ent->def, "name")->string, sizeof(cap->name));

  cap->points = G_EntityPoints(ent, G_CAP_POINTS);

  Str_Copy(cap->objective, gi.EntityValue(ent->def, "objective")->string, sizeof(cap->objective));
  G_Objective_Ref(cap->objective);

  const Entity *radius = gi.EntityValue(ent->def, "radius");
  cap->radius = (radius->parsed & ENTITY_FLOAT) && radius->value > 0.f ? radius->value : G_CAP_RADIUS;

  const Entity *height = gi.EntityValue(ent->def, "height");
  cap->height = (height->parsed & ENTITY_FLOAT) && height->value > 0.f ? height->value : G_CAP_HEIGHT;

  ent->solid = SOLID_NOT;
  ent->serverFlags |= SVF_NO_CLIENT;
  ent->Think = G_Cap_Think;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  G_Cap_Publish(cap);
}

/**
 * @see g_aces.h
 */
void G_Objective_Ref(const char *name) {

  if (!*name) {
    return;
  }

  if (numObjectiveRefs == G_MAX_OBJECTIVE_REFS) {
    G_Warn("More than %d objective members name an objective: %s is not counted\n", G_MAX_OBJECTIVE_REFS, name);
    return;
  }

  Str_Copy(objectiveRefs[numObjectiveRefs++], name, MAX_QPATH);
}

/**
 * @return The objective named `name`, or NULL if no `func_objective` has it.
 */
static GameObjectiveControl *G_Objective(const char *name) {

  for (int32_t i = 0; i < gameNumObjectives; i++) {
    if (!Str_Compare(gameObjectives[i].name, name)) {
      return &gameObjectives[i];
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
void G_Objective_Event(const char *name, const GameTeam *team, GameClient *pilot) {

  if (!*name || !team) {
    return;
  }

  GameObjectiveControl *objective = G_Objective(name);
  if (!objective) {
    return;
  }

  objective->progress[team->id]++;

  G_MissionObjectiveEvent(name, pilot);

  if (pilot) {
    G_ScoreObjective(pilot, objective->points);
  } else {
    G_ScoreTeamObjective(team, objective->points);
  }

  // announced once, by the first team to complete it. In a mission only the player's team has an objective to meet:
  // told that the enemy had completed it, the player would take the mission for lost, which it is not
  const GameTeam *player = G_MissionTeam();
  if (!objective->winner && (!player || team == player) && objective->progress[team->id] >= objective->count) {
    objective->winner = team;
    gi.BroadcastPrint(PRINT_HIGH, "The %s complete the %s objective\n", team->name, objective->name);
  }
}

/**
 * @see g_aces.h
 */
void G_ResetObjectives(void) {
  memset(gameObjectives, 0, sizeof(gameObjectives));
  gameNumObjectives = 0;

  memset(objectiveRefs, 0, sizeof(objectiveRefs));
  numObjectiveRefs = 0;
}

/**
 * @see g_aces.h
 */
void G_InitObjectives(void) {

  // a level with objectives ends on none of them, unless its scenario, its map list entry or the
  // server sets an objective limit: tell the operator. A mission is not won on points.
  if ((gameNumCaps || gameNumObjectives) && !gameLevel.objectiveLimit && !G_MissionTeam()) {
    G_Warn("This level has objectives, and no objective limit: set g_objectiveLimit, or the scenario's objective_limit\n");
  }

  for (int32_t i = 0; i < numObjectiveRefs; i++) {
    if (!G_Objective(objectiveRefs[i])) {
      G_Warn("A member counts toward the objective %s, and no func_objective names it\n", objectiveRefs[i]);
    }
  }

  for (int32_t i = 0; i < gameNumObjectives; i++) {
    GameObjectiveControl *objective = &gameObjectives[i];

    if (objective->count > 0) {
      continue;
    }

    // by default, a team completes it with every one of its members' events
    for (int32_t j = 0; j < numObjectiveRefs; j++) {
      if (!Str_Compare(objectiveRefs[j], objective->name)) {
        objective->count++;
      }
    }

    if (objective->count == 0) {
      G_Warn("%s has no members, and no team can complete it\n", objective->name);
      objective->count = 1;
    }
  }
}

/**
 * @see g_aces.h
 */
int32_t G_Objective_Points(const char *name) {

  const GameObjectiveControl *objective = G_Objective(name);
  return objective ? objective->points : 0;
}

/*QUAKED func_objective (.2 .8 .9) (-16 -16 -16) (16 16 16)
 Aces: an objective, which the members that name it count toward: a balloon, a gun, an aerodrome or a combat air patrol, each with an `objective` key that is this one's name. Each event of a member that a team scores, by destroying it, closing its field or holding its patrol, is one of the team's progress toward the objective, and scores the objective's points to the pilot who made it, if any, and to the team. The first team to reach the count completes the objective, and everyone is told so once. A member scores its own points as it always did, whether or not it counts toward an objective; a member that counts toward none scores nothing toward one. The objective is a point, which nothing draws, and which the level frees as it spawns.
 -------- KEYS --------
 name : Its name, which its members' `objective` keys name. Required, and unique in the level.
 points : The objective points that each member event scores, to the pilot who made it and to the team: a whole number, 0 or more (default 1).
 count : How many member events a team needs to complete the objective: a whole number, 1 or more (default: the number of its members).
*/
void G_func_objective(GameEntity *ent) {

  const char *name = gi.EntityValue(ent->def, "name")->string;

  if (gameNumObjectives == G_MAX_OBJECTIVES) {
    G_Warn("%s is one more than the %d objectives a level holds, and is dropped\n", etos(ent), G_MAX_OBJECTIVES);
  } else if (!*name) {
    G_Warn("%s has no name, and no member can count toward it: it is dropped\n", etos(ent));
  } else if (G_Objective(name)) {
    G_Warn("%s names an objective that is already in the level: it is dropped\n", etos(ent));
  } else {
    GameObjectiveControl *objective = &gameObjectives[gameNumObjectives++];
    memset(objective, 0, sizeof(*objective));

    Str_Copy(objective->name, name, sizeof(objective->name));
    objective->points = G_EntityPoints(ent, G_OBJECTIVE_POINTS);

    const Entity *count = gi.EntityValue(ent->def, "count");
    objective->count = (count->parsed & ENTITY_FLOAT) && count->value >= 1.f ? (int32_t) count->value : 0;
  }

  G_FreeEntity(ent);
}
