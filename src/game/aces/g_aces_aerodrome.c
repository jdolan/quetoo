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
 * @brief Where pilots spawn: the aerodromes, which spawn points belong to each and which aircraft
 * each keeps, the choice of an aerodrome, an aircraft and a spawn point with room about it, the bombing
 * that closes a field until it is repaired, and the landmarks that the chart names.
 */

/**
 * @brief A field's defaults: the bombs' damage that closes it, some six 20 lb bombs on it; the objective
 * points that closing it scores; and how long, in seconds, it is closed for.
 */
#define G_AERODROME_HEALTH 1200
#define G_AERODROME_POINTS 5
#define G_AERODROME_REPAIR 180

/**
 * @see g_aces.h
 */
const GameTeam *G_ClassTeam(const char *classname) {

  const size_t length = Str_Length(classname);
  if (length < 6) {
    return NULL;
  }

  if (!Str_Compare(classname + length - 6, "_team1")) {
    return &gameTeamList[TEAM_RED];
  }

  if (!Str_Compare(classname + length - 6, "_team2")) {
    return &gameTeamList[TEAM_BLUE];
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
bool G_IsAerodrome(const GameEntity *ent) {

  const char *classname = ent->classname;
  if (!classname || Str_CompareN(classname, "func_aerodrome", 14)) {
    return false;
  }

  return !classname[14] || G_ClassTeam(classname) != NULL;
}

/**
 * @see g_aces.h
 */
GameAerodrome gameAerodromes[MAX_AERODROMES];
int32_t gameNumAerodromes;

/**
 * @see g_aces.h
 */
GameHangar gameHangars[G_MAX_HANGARS];
int32_t gameNumHangars;

/**
 * @return True if the client may fly the aircraft from the aerodrome: in team play, only one their own
 * team flew, and only one the aerodrome keeps.
 */
static bool G_AircraftAllowed(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index) {

  const GameTeam *team = cl->persistent.team;

  if (!Pm_AircraftAllowed(index, gameLevel.teams && team ? team->id : TEAM_NONE)) {
    return false;
  }

  return !aerodrome || Pm_AircraftKept(aerodrome->aircraft, index);
}

/**
 * @return True if the aircraft is a two-seater: a pilot and an observer, and no guns of the pilot's own.
 * Its work is to see over the lines, and its observer's gun, if it has one, defends it.
 */
static bool G_TwoSeater(const PMoveAircraft *a) {
  return a->numGuns == 0 && a->crew == 2;
}

/**
 * @brief One in how many of a team's bots crews a two-seater, where its fields keep one.
 */
#define G_TWO_SEATER_SHARE 4

/**
 * @return True if a bot should crew a two-seater, if its field keeps one: fewer than a share of its
 * team's bots, or of all the bots without teams, fly one now.
 */
static bool G_SpawnAircraft_observer(const GameClient *cl) {

  int32_t bots = 1, crews = 0;

  G_ForEachClient(other, {
    if (other == cl || !other->ai || other->persistent.spectator || (gameLevel.teams && !G_OnSameTeam(cl, other))) {
      continue;
    }

    bots++;
    if (G_TwoSeater(Pm_Aircraft(gameAircraft[other->ps.client].index))) {
      crews++;
    }
  });

  return crews * G_TWO_SEATER_SHARE < bots;
}

/**
 * @brief The aircraft that G_SpawnAircraft draws a client's from, when its own are not kept where it
 * spawns: a two-seater, an armed aircraft, or any.
 */
typedef enum {
  G_SPAWN_TWO_SEATER,
  G_SPAWN_ARMED,
  G_SPAWN_ANY,
} GameSpawnKind;

/**
 * @return True if the client may spawn in the aircraft at the aerodrome, and it is of the kind: a
 * candidate for G_SpawnAircraft to choose.
 */
static bool G_SpawnAircraft_candidate(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index, GameSpawnKind kind) {

  if (!G_AircraftAllowed(cl, aerodrome, index)) {
    return false;
  }

  switch (kind) {
    case G_SPAWN_TWO_SEATER:
      return G_TwoSeater(Pm_Aircraft(index));
    case G_SPAWN_ARMED:
      return Pm_Aircraft(index)->numGuns > 0;
    default:
      return true;
  }
}

/**
 * @see g_aces.h
 */
bool G_AircraftOffered(const GameTeam *team, int32_t index) {

  if (index < 0 || !Pm_AircraftAllowed(index, gameLevel.teams && team ? team->id : TEAM_NONE)) {
    return false;
  }

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    const GameAerodrome *aerodrome = &gameAerodromes[i];

    if (aerodrome->spawnPoints.count && (!team || !aerodrome->team || aerodrome->team == team) &&
        Pm_AircraftKept(aerodrome->aircraft, index)) {
      return true;
    }
  }

  return false;
}

/**
 * @see g_aces.h
 */
int32_t G_SpawnAircraft(const GameClient *cl, const GameAerodrome *aerodrome) {

  // a crew spawns in its flight's aircraft, which its aerodrome need not keep
  const GameInfoFlight *flight = G_Flight(cl);
  if (flight) {
    char livery[MAX_QPATH];
    const int32_t index = G_Flight_Aircraft(flight, cl, livery, sizeof(livery));
    if (index >= 0) {
      return index;
    }
  }

  // the first that they ask for, in the order they ask, that they may fly from here
  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(cl->persistent.userInfo, "aircraft", aircraft, sizeof(aircraft));

  int32_t asked;
  for (int32_t n = 0; G_AircraftChoice(aircraft, n, &asked, NULL, 0); n++) {
    if (asked >= 0 && G_AircraftAllowed(cl, aerodrome, asked)) {
      return asked;
    }
  }

  // or, for a player that named none, the roster's first, if it may fly it: a bot that named none is drawn
  // one below, as it is among those that it did, or its team's bots would all fly the roster's first, as
  // the Central Powers' did the AEG G.IV
  const int32_t chosen = G_AircraftIndex(cl);
  if (!cl->ai && G_AircraftAllowed(cl, aerodrome, chosen)) {
    return chosen;
  }

  // else one that the field keeps: a bot crews its two-seater while too few of its team's bots do, as
  // their work is to see over the lines, and the enemy's fighters' to stop them; and else flies an armed
  // aircraft, if there is one, rather than one with no guns of its own
  const GameSpawnKind first = cl->ai && G_SpawnAircraft_observer(cl) ? G_SPAWN_TWO_SEATER : G_SPAWN_ARMED;

  for (GameSpawnKind kind = first; kind <= G_SPAWN_ANY; kind++) {

    uint32_t count = 0;
    for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
      if (G_SpawnAircraft_candidate(cl, aerodrome, i, kind)) {
        count++;
      }
    }

    if (!count) {
      continue;
    }

    const uint32_t pick = cl->ai ? RandomRangeu(0, count) : 0;

    uint32_t seen = 0;
    for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
      if (G_SpawnAircraft_candidate(cl, aerodrome, i, kind)) {
        if (seen == pick) {
          return i;
        }
        seen++;
      }
    }
  }

  return chosen;
}

/**
 * @return True if the client may spawn at the aerodrome: it has spawn points, and in team play, it is
 * their team's, or of no team's.
 */
static bool G_AerodromeOpen(const GameClient *cl, const GameAerodrome *aerodrome) {

  if (!aerodrome->spawnPoints.count || G_Aerodrome_IsClosed(aerodrome)) {
    return false;
  }

  if (!gameLevel.teams || !cl->persistent.team || !aerodrome->team) {
    return true;
  }

  return aerodrome->team == cl->persistent.team;
}

/**
 * @see g_aces.h
 */
const GameAerodrome *G_SpawnAerodrome(const GameClient *cl) {

  // a crew spawns at its flight's aerodrome
  const GameInfoFlight *flight = G_Flight(cl);
  if (flight) {
    return flight->aerodrome;
  }

  char choice[MAX_QPATH] = "";
  InfoString_Get(cl->persistent.userInfo, "spawn", choice, sizeof(choice));

  const GameAerodrome *open[MAX_AERODROMES];
  uint32_t count = 0;

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    const GameAerodrome *aerodrome = &gameAerodromes[i];

    if (G_AerodromeOpen(cl, aerodrome)) {
      if (!Str_CaseCompare(aerodrome->name, choice)) {
        return aerodrome;
      }
      open[count++] = aerodrome;
    }
  }

  // a bot spawns, if it can, at a field that keeps one of the aircraft that its roster entry names, at
  // random among those, as it does among all; with none that does, anywhere open, and it flies what
  // that field keeps
  if (cl->ai && count) {
    char aircraft[MAX_INFO_STRING_VALUE];
    InfoString_Get(cl->persistent.userInfo, "aircraft", aircraft, sizeof(aircraft));

    const GameAerodrome *keeps[MAX_AERODROMES];
    uint32_t kept = 0;

    for (uint32_t i = 0; i < count; i++) {
      int32_t asked;
      for (int32_t n = 0; G_AircraftChoice(aircraft, n, &asked, NULL, 0); n++) {
        if (asked >= 0 && G_AircraftAllowed(cl, open[i], asked)) {
          keeps[kept++] = open[i];
          break;
        }
      }
    }

    if (kept) {
      return keeps[RandomRangeu(0, kept)];
    }
  }

  return count ? open[RandomRangeu(0, count)] : NULL;
}

/**
 * @brief The room, in metres, that a spawning aircraft is given between its wingtips and another's: a
 * spawn point with less is taken.
 */
#define G_SPAWN_ROOM 5.f

/**
 * @brief How far ahead, in seconds, a spawning aircraft and the ones flying are looked at, for them to
 * pass each other with room: the length of a formation's spacing at a cruise's pace.
 */
#define G_SPAWN_HORIZON 3.f

/**
 * @return The speed that an aircraft of the index is taken to fly at as it spawns in the air, which its
 * engine's running and its first moves make of it: a little above its stall.
 */
static float G_SpawnSpeed(int32_t index) {
  return 1.2f * Pm_Aircraft(index)->stallSpeed;
}

/**
 * @return The room at the point for an aircraft of the aircraft's index, which spawns there flying along
 * the angles: the least distance between its wingtips and another flying aircraft's, each taken as a
 * disc of its wingspan, which is less than nothing where they would overlap; or FLT_MAX, with none
 * flying. It is the least over the next G_SPAWN_HORIZON seconds, with each aircraft flown straight along
 * its heading at its speed, so that a point that another aircraft is about to pass through is not clear,
 * and nor is one that this aircraft would fly into another; two flying one way at one speed keep the
 * room that they have.
 * @details An aircraft flies from the moment it spawns, by its entity: its movement's type becomes
 * PM_NORMAL only with its first move, so that one spawned earlier in the same frame, already on its
 * spawn point, would otherwise leave that point free, and the two would spawn into one another. Nor has
 * it yet a velocity, so that its heading and its spawn speed stand for one, and its entity's angles are not
 * yet its heading, which its movement's view angles are.
 */
static float G_SpawnRoom(const GameClient *cl, const Vec3 point, const Vec3 angles, int32_t index) {

  const float span = Pm_Wingspan(Pm_Aircraft(index));

  Vec3 forward;
  Vec3_Vectors(angles, &forward, NULL, NULL);

  const Vec3 velocity = Vec3_Scale(forward, G_SpawnSpeed(index));

  float room = FLT_MAX;

  G_ForEachClient(other, {
    const GameEntity *ent = other->entity;
    if (other != cl && ent && ent->inUse && !ent->dead && ent->solid != SOLID_NOT && ent->moveType != MOVE_TYPE_NO_CLIP) {
      const int32_t theirs = gameAircraft[other->ps.client].index;
      const float reach = .5f * (span + Pm_Wingspan(Pm_Aircraft(theirs)));

      // G_ClientSpawn lifts every spawn by the step height, so that an aircraft takes up all from the point to there:
      // one that spawned here, this frame or a moment ago, flies at the top of it, and one on its field stands at the
      // foot. The step between them would pass for room, and the next be lifted onto the first
      Vec3 origin = ent->s.origin;
      origin.z -= Clampf(origin.z - point.z, 0.f, PM_STEP_HEIGHT);

      const Vec3 heading = (other->ps.pmState.flags & PMF_TIME_TELEPORT) ? other->ps.pmState.viewAngles : ent->s.angles;

      // one standing on its field goes nowhere yet; one flying goes as it is going, or as it will
      Vec3 v = ent->velocity;
      if (Vec3_Length(v) < 5.f) {
        Vec3 f;
        Vec3_Vectors(heading, &f, NULL, NULL);
        v = (other->ps.pmState.flags & PMF_ON_GROUND) ? Vec3_Zero() : Vec3_Scale(f, G_SpawnSpeed(theirs));
      }

      // their closest approach: the two fly straight, so that their distance is least where it stops
      // falling, or at the horizon or now
      const Vec3 apart = Vec3_Subtract(origin, point);
      const Vec3 closing = Vec3_Subtract(v, velocity);
      const float rate = Vec3_Dot(closing, closing);
      const float t = rate > 0.f ? Clampf(-Vec3_Dot(apart, closing) / rate, 0.f, G_SPAWN_HORIZON) : 0.f;

      room = Minf(room, Vec3_Length(Vec3_Fmaf(apart, t, closing)) - reach);
    }
  });

  return room;
}

/**
 * @return A spawn point of the aerodrome that has G_SPAWN_ROOM about an aircraft of the index, at
 * random, or NULL with none; and, if `roomiest` is given, the one with the most room, and its room.
 */
static const GameEntity *G_SpawnChoice_free(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index,
                                            const GameEntity **roomiest, float *most) {

  const GameEntity *chosen = NULL;
  uint32_t free = 0;

  for (uint32_t i = 0; i < aerodrome->spawnPoints.count; i++) {
    const GameEntity *spot = aerodrome->spawnPoints.spots[i];
    const float room = G_SpawnRoom(cl, spot->s.origin, spot->s.angles, index);

    // each free one in turn replaces the one chosen so far, by a chance of one in the free so far
    if (room >= G_SPAWN_ROOM && RandomRangeu(0, ++free) == 0) {
      chosen = spot;
    }

    if (roomiest && room > *most) {
      *most = room;
      *roomiest = spot;
    }
  }

  return chosen;
}

/**
 * @see g_aces.h
 */
const GameAerodrome *G_SpawnChoice(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index,
                                   GameClientSpawn *spawn) {

  if (!aerodrome) {
    return NULL;
  }

  const GameEntity *roomiest = NULL;
  float most = -FLT_MAX;

  const GameAerodrome *taken = aerodrome;
  const GameEntity *spot = G_SpawnChoice_free(cl, aerodrome, index, &roomiest, &most);

  if (!spot) {
    uint32_t others = 0;

    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      const GameAerodrome *other = &gameAerodromes[i];
      if (other == aerodrome || !G_AerodromeOpen(cl, other) || !G_AircraftAllowed(cl, other, index)) {
        continue;
      }

      const GameEntity *free = G_SpawnChoice_free(cl, other, index, NULL, NULL);
      if (free && RandomRangeu(0, ++others) == 0) {
        spot = free;
        taken = other;
      }
    }
  }

  if (!spot) {
    spot = roomiest;
    taken = aerodrome;
  }

  spawn->origin = spot->s.origin;
  spawn->angles = spot->s.angles;

  // with none clear, in the air, it spawns back along its heading, in the formation's line astern, at the
  // first place that is: or, with none, at the roomiest, as ever; a spawn is never refused for want of room
  if (taken->air && G_SpawnRoom(cl, spawn->origin, spawn->angles, index) < G_SPAWN_ROOM) {
    Vec3 forward;
    Vec3_Vectors(spawn->angles, &forward, NULL, NULL);

    const float step = Pm_Wingspan(Pm_Aircraft(index)) + G_SPAWN_ROOM;

    float best = G_SpawnRoom(cl, spawn->origin, spawn->angles, index);
    Vec3 origin = spawn->origin;

    for (int32_t i = 1; i <= MAX_CLIENTS && best < G_SPAWN_ROOM; i++) {
      const Vec3 astern = Vec3_Fmaf(spot->s.origin, -step * i, forward);
      const float room = G_SpawnRoom(cl, astern, spawn->angles, index);
      if (room > best) {
        best = room;
        origin = astern;
      }
    }

    spawn->origin = origin;
  }

  G_Debug("%s spawns with %.1f m of room\n", cl->persistent.netName, G_SpawnRoom(cl, spawn->origin, spawn->angles, index));

  return taken;
}

/**
 * @see g_aces.h
 */
int32_t G_SpawnPlaces(const GameTeam *team, const GameAerodrome *aerodrome, int32_t index, bool clear) {

  int32_t places = 0;

  // the aerodrome's own, and then those of its team's that keep the aircraft, as G_SpawnChoice looks for them
  for (int32_t n = -1; n < gameNumAerodromes; n++) {
    const GameAerodrome *a = n < 0 ? aerodrome : &gameAerodromes[n];

    if (n >= 0 && (a == aerodrome || !Pm_AircraftKept(a->aircraft, index))) {
      continue;
    }

    if (!a->spawnPoints.count || G_Aerodrome_IsClosed(a) || (gameLevel.teams && team && a->team && a->team != team)) {
      continue;
    }

    // a place aloft holds as many as come, in a line astern
    if (a->air) {
      return INT32_MAX;
    }

    for (uint32_t i = 0; i < a->spawnPoints.count; i++) {
      const GameEntity *spot = a->spawnPoints.spots[i];

      if (!clear || G_SpawnRoom(NULL, spot->s.origin, spot->s.angles, index) >= G_SPAWN_ROOM) {
        places++;
      }
    }
  }

  return places;
}

/*QUAKED func_aerodrome (0 .5 0) ?
 An aerodrome, where pilots spawn: a field that its team's aircraft take off from, which its brush bounds, or, if its brush bounds nothing solid, a place aloft, where they start in the air, their engines running; a scenario adds one with no brush, by its `origin`, and a field by its `origin` with `mins` and `maxs`. Its spawn points, info_aircraft_spawn, each target it. A pilot chooses it by its name, on the spawn menu's chart, and flies one of the aircraft it keeps. This one belongs to no team, and every team's pilots may spawn at it; func_aerodrome_team1 is the Entente's, and func_aerodrome_team2 the Central Powers'. Give its brush common/trigger, which draws nothing. The enemy's bombs that fall on a field of a team's, or within a bomb's blast of it, damage it, and its own team's do not: when their damage reaches its health, it is closed, until it is repaired, and no one spawns at it; everyone is told, and the enemy pilot who did it the most damage scores its points. One aloft can not be bombed.

 -------- Keys --------
 origin : With no brush, where it is: the place aloft that it is, the middle of the sky above its spawn points, which the chart marks; or, with `mins` and `maxs`, the field that they bound about it.
 mins : With no brush, and with `maxs`, the low corner of the field's box, relative to its origin, in metres, e.g. -400 -150 -10.
 maxs : With `mins`, the high corner of the field's box, relative to its origin, e.g. 400 150 30.
 name : Its name, unique in the level, which the chart labels it and the spawn setting chooses it by, e.g. "Bertangles".
 targetname : The name its spawn points target it by.
 aircraft : The aircraft it keeps, by their names, separated by spaces, e.g. "spad-s7 nieuport-17"; each must be one its team flew. Or "all", for every aircraft of its team's. With none it keeps none, and is idle: no aerodrome of the level, nor are the spawn points that target it. A map carries every field that a scenario might use, with no aircraft, and each scenario sets the aircraft of those it flies from.
 health : The bombs' damage that closes its field, some six 20 lb bombs on it (default 1200).
 points : The points that closing its field scores the enemy pilot who did it the most damage, as a destruction's do: a whole number, 0 or more (default 5). Its objective points come from the objective it counts toward, by its `objective` key.
 objective : The name of the func_objective that it counts toward, by its name: each event of it that an enemy pilot or team scores is progress toward the objective, which scores the objective's points. Unset, it counts toward none.
 repair : How long, in seconds, its field is closed for, until it is repaired (default 180).
*/
void G_func_aerodrome(GameEntity *ent) {

  // a field is a brush, the map's; a place aloft is a point, an `origin`, which a scenario may add, or a brush that
  // bounds nothing solid
  const bool brush = ent->model && *ent->model == '*';
  const bool point = !brush && (gi.EntityValue(ent->def, "origin")->parsed & ENTITY_VEC3);

  if (!brush && !point) {
    G_Warn("%s has no brush and no origin: no one spawns at it\n", etos(ent));
    G_FreeEntity(ent);
    return;
  }

  // a point with `mins` and `maxs`, about its origin, is a field that they bound, as a brush does; with neither,
  // it is a place aloft
  const Entity *mins = gi.EntityValue(ent->def, "mins"), *maxs = gi.EntityValue(ent->def, "maxs");
  const bool field = point && (mins->parsed & ENTITY_VEC3) && (maxs->parsed & ENTITY_VEC3);
  if (field) {
    ent->bounds = MakeBox3(mins->vec3, maxs->vec3);
    ent->absBounds = Box3_Translate(ent->bounds, ent->s.origin);
  }

  ent->solid = SOLID_NOT;
  ent->moveType = MOVE_TYPE_NONE;

  if (brush) {
    gi.SetModel(ent, ent->model);
    gi.LinkEntity(ent);
  }

  const char *name = gi.EntityValue(ent->def, "name")->string;
  if (!*name) {
    G_Warn("%s has no name: no one spawns at it\n", etos(ent));
    return;
  }

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    if (!Str_CaseCompare(gameAerodromes[i].name, name)) {
      G_Warn("%s is named %s, as %s is: no one spawns at it\n", etos(ent), name, etos(gameAerodromes[i].entity));
      return;
    }
  }

  if (gameNumAerodromes == MAX_AERODROMES) {
    G_Warn("%s is more than %d aerodromes: no one spawns at it\n", etos(ent), MAX_AERODROMES);
    return;
  }

  GameAerodrome *aerodrome = &gameAerodromes[gameNumAerodromes++];

  aerodrome->entity = ent;
  aerodrome->team = G_ClassTeam(ent->classname);
  aerodrome->air = point ? !field : !(gi.BoxContents(ent->absBounds) & CONTENTS_MASK_SOLID);
  aerodrome->point = point;
  Str_Copy(aerodrome->name, name, sizeof(aerodrome->name));

  // what bombing it takes to close it, what that scores, and how long it takes to repair
  const Entity *health = gi.EntityValue(ent->def, "health");
  aerodrome->maxHealth = (health->parsed & ENTITY_INTEGER) && health->integer > 0 ? health->integer : G_AERODROME_HEALTH;
  aerodrome->health = aerodrome->maxHealth;
  aerodrome->points = G_EntityPoints(ent, G_AERODROME_POINTS);

  Str_Copy(aerodrome->objective, gi.EntityValue(ent->def, "objective")->string, sizeof(aerodrome->objective));

  const Entity *repair = gi.EntityValue(ent->def, "repair");
  aerodrome->repair = 1000 * (uint32_t) ((repair->parsed & ENTITY_FLOAT) && repair->value > 0.f ? repair->value : G_AERODROME_REPAIR);

  // the aircraft it keeps: all of its team's, or each one named that its team flew, and none of the other team's
  char names[MAX_STRING_CHARS];
  Str_Copy(names, gi.EntityValue(ent->def, "aircraft")->string, sizeof(names));

  if (!Str_CaseCompare(names, PM_AIRCRAFT_ALL)) {
    Str_Copy(aerodrome->aircraft, PM_AIRCRAFT_ALL, sizeof(aerodrome->aircraft));
    *names = '\0';
  }

  char *save;
  for (char *token = Str_Tokenize(names, " ", &save); token; token = Str_Tokenize(NULL, " ", &save)) {

    int32_t index = -1;
    for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
      if (!Str_CaseCompare(Pm_Aircraft(i)->name, token)) {
        index = i;
      }
    }

    if (index < 0) {
      G_Warn("%s keeps %s, which is no aircraft\n", etos(ent), token);
    } else if (!Pm_AircraftAllowed(index, aerodrome->team ? aerodrome->team->id : TEAM_NONE)) {
      G_Warn("%s keeps %s, which the other team flew\n", etos(ent), token);
    } else if (Str_Length(aerodrome->aircraft) + Str_Length(token) + 1 >= sizeof(aerodrome->aircraft)) {
      G_Warn("%s keeps too many aircraft to name: %s is not kept\n", etos(ent), token);
    } else {
      if (*aerodrome->aircraft) {
        Str_Append(aerodrome->aircraft, " ", sizeof(aerodrome->aircraft));
      }
      Str_Append(aerodrome->aircraft, Pm_Aircraft(index)->name, sizeof(aerodrome->aircraft));
    }
  }

  // one that keeps no aircraft is idle: no scenario flies from it, so it is no aerodrome of this level
  if (!*aerodrome->aircraft) {
    memset(aerodrome, 0, sizeof(*aerodrome));
    gameNumAerodromes--;
    return;
  }

  G_Objective_Ref(aerodrome->objective);
}

/**
 * @brief Publishes the aerodrome in `CS_AERODROMES`: its name, its team, whether it is aloft, its entity,
 * its spawn points, the aircraft it keeps, and, while it is closed, `closed`, the level time until which
 * it is.
 */
static void G_Aerodrome_Publish(const GameAerodrome *aerodrome) {

  char info[MAX_INFO_STRING_STRING] = "";
  InfoString_Set(info, "name", aerodrome->name);
  InfoString_Set(info, "team", va("%d", aerodrome->team ? aerodrome->team->id : TEAM_NONE));
  InfoString_Set(info, "air", aerodrome->air ? "1" : "0");
  if (aerodrome->point) {
    const Vec3 o = aerodrome->air ? aerodrome->entity->s.origin : Box3_Center(aerodrome->entity->absBounds);
    InfoString_Set(info, "origin", va("%d %d %d", (int32_t) o.x, (int32_t) o.y, (int32_t) o.z));
  } else {
    InfoString_Set(info, "entity", va("%d", aerodrome->entity->s.number));
  }
  InfoString_Set(info, "spawns", va("%u", aerodrome->spawnPoints.count));
  InfoString_Set(info, "aircraft", aerodrome->aircraft);
  if (G_Aerodrome_IsClosed(aerodrome)) {
    InfoString_Set(info, "closed", va("%u", aerodrome->closedUntil));
  }

  gi.SetConfigString(CS_AERODROMES + (int32_t) (aerodrome - gameAerodromes), info);
}

/*QUAKED info_aircraft_spawn (0 .5 1) (-16 -16 -24) (16 16 32)
 Aces: a spawn point, where an aircraft starts: on a field, at rest, facing down it, or aloft, flying the way it faces. It targets the func_aerodrome it belongs to, whose team, aircraft and name it takes; one that targets none is dropped.

 -------- Keys --------
 target : The targetname of its func_aerodrome.
 angle : The way the aircraft faces.
*/

/**
 * @brief Adds the aerodromes of last resort to a level that has none in use: an air start for each team, 8 km
 * apart on the east-west axis and centered on the level, the Entente's in the west, flying east, and the
 * Central Powers' in the east, flying west. A map is a place, and the scenario that is overlaid on it defines
 * where its pilots start, so a map played without one is flown from these. Each keeps every aircraft of its
 * team's, and has eight spawn points, in two ranks.
 */
static void G_Aerodrome_InitFallback(Vector *spots[MAX_AERODROMES]) {

  const Box3 bounds = gi.Bsp()->models[0].bounds;
  Vec3 center = Box3_Center(bounds);
  center.z = Maxf(center.z, bounds.mins.z + 800.f);

  // 4 km each side of the middle, or nearer it in a level too small for that
  const float half = Minf(4000.f, .4f * (bounds.maxs.x - bounds.mins.x));

  for (int32_t t = 0; t < 2; t++) {
    const GameTeam *team = G_ClassTeam(t ? "func_aerodrome_team2" : "func_aerodrome_team1");
    const float side = t ? 1.f : -1.f;
    const Vec3 origin = Vec3_Add(center, MakeVec3(side * half, 0.f, 0.f));

    GameEntity *ent = G_AllocEntity(t ? "func_aerodrome_team2" : "func_aerodrome_team1");
    ent->s.origin = origin;
    ent->solid = SOLID_NOT;
    ent->moveType = MOVE_TYPE_NONE;

    GameAerodrome *aerodrome = &gameAerodromes[gameNumAerodromes];
    *aerodrome = (GameAerodrome) {
      .entity = ent,
      .team = team,
      .air = true,
      .point = true,
      .maxHealth = G_AERODROME_HEALTH,
      .health = G_AERODROME_HEALTH,
      .points = G_AERODROME_POINTS,
      .repair = 1000 * (uint32_t) G_AERODROME_REPAIR,
      .aircraft = PM_AIRCRAFT_ALL,
    };
    Str_Copy(aerodrome->name, t ? "East air start" : "West air start", sizeof(aerodrome->name));

    // the ranks are behind the first, away from the other team, and the pilots face it
    for (int32_t i = 0; i < 8; i++) {
      GameEntity *spot = G_AllocEntity(team ? team->spawn : "info_player_team_any");
      spot->s.origin = Vec3_Add(origin, MakeVec3(-side * (i / 4) * 60.f, (i % 4 - 1.5f) * 80.f, (i / 4) * 30.f));
      spot->s.angles = MakeVec3(0.f, t ? 180.f : 0.f, 0.f);
      G_AddSpawn(&spots[gameNumAerodromes], spot);
    }

    gameNumAerodromes++;
  }

  gi.Print("  No aerodrome in use: an air start for each team, 8 km apart, in the middle of the level\n");
}

/**
 * @see g_aces.h
 */
void G_InitAerodromes(void) {

  Vector *spots[MAX_AERODROMES] = { NULL };

  GameEntity *spot = NULL;
  while ((spot = G_Find(spot, EOFS(classname), "info_aircraft_spawn")) != NULL) {

    int32_t i = 0;
    while (i < gameNumAerodromes && (!spot->target || Str_Compare(gameAerodromes[i].entity->targetName ?: "", spot->target))) {
      i++;
    }

    if (i == gameNumAerodromes) {
      // an idle aerodrome's spawn points are dropped with it, and any other's are a mistake
      if (!spot->target || !G_Find(NULL, EOFS(targetName), spot->target)) {
        G_Warn("%s targets no aerodrome%s%s, and is dropped\n", etos(spot), spot->target ? ": " : "", spot->target ?: "");
      }
      G_FreeEntity(spot);
      continue;
    }

    const GameTeam *team = gameAerodromes[i].team;
    spot->classname = team ? team->spawn : "info_player_team_any";

    G_AddSpawn(&spots[i], spot);
  }

  // a level with no aerodrome in use, as a map played without a scenario, is flown from an air start of each
  // team's in the middle of its sky, so that it is playable as it is
  if (gameNumAerodromes == 0) {
    G_Aerodrome_InitFallback(spots);
  }

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    GameAerodrome *aerodrome = &gameAerodromes[i];

    G_SetSpawnPoints(&aerodrome->spawnPoints, spots[i]);
    if (spots[i]) {
      release(spots[i]);
    } else {
      G_Warn("%s (%s) has no spawn points: no one spawns at it\n", etos(aerodrome->entity), aerodrome->name);
    }

    // what it keeps, which a scenario sets, for the admin to see
    gi.Print("  %s keeps ^2%s^7\n", aerodrome->name, aerodrome->aircraft);

    G_Aerodrome_Publish(aerodrome);
  }

  // each hangar to the field it stands at
  G_InitHangars();
}

/**
 * @see g_aces.h
 */
bool G_Aerodrome_IsClosed(const GameAerodrome *aerodrome) {
  return aerodrome->closedUntil != 0;
}

/**
 * @return The time, as a message gives it: "3 minutes", "1 minute" or "45 seconds".
 */
static const char *G_Aerodrome_Duration(uint32_t millis) {

  const uint32_t seconds = (millis + 500) / 1000;

  if (seconds < 60) {
    return va("%u second%s", seconds, seconds == 1 ? "" : "s");
  }

  const uint32_t minutes = (seconds + 30) / 60;
  return va("%u minute%s", minutes, minutes == 1 ? "" : "s");
}

/**
 * @brief Closes the aerodrome's field, bombed out, until it is repaired, and scores its objective points
 * for the enemy pilot who did it the most damage, and their team; with no such pilot to credit, for the
 * team of the one whose bomb closed it.
 */
static void G_Aerodrome_Close(GameAerodrome *aerodrome, const GameEntity *attacker) {

  aerodrome->health = 0;
  aerodrome->closedUntil = Maxui64(gameLevel.time + aerodrome->repair, 1);

  // closing it scores its points as a destruction does, to the enemy pilot who did it the most damage
  bool own;
  GameClient *cl = G_ScoreDestruction(aerodrome->damage, aerodrome->team, aerodrome->points, NULL, &own);
  if (cl) {
    G_Objective_Event(aerodrome->objective, cl->persistent.team, cl);
    gi.BroadcastPrint(PRINT_HIGH, "%s is bombed out by %s, and closed for %s\n", aerodrome->name,
                      cl->persistent.netName, G_Aerodrome_Duration(aerodrome->repair));
  } else {
    if (attacker && attacker->client && attacker->client->persistent.team) {
      G_Objective_Event(aerodrome->objective, attacker->client->persistent.team, NULL);
    }
    gi.BroadcastPrint(PRINT_HIGH, "%s is bombed out, and closed for %s\n", aerodrome->name,
                      G_Aerodrome_Duration(aerodrome->repair));
  }

  G_Aerodrome_Publish(aerodrome);

  // its field's hangars go up with it, and stand ruined until it is repaired
  G_Hangars_Blow((int32_t) (aerodrome - gameAerodromes));
}

/**
 * @see g_aces.h
 */
void G_Aerodrome_Blast(GameEntity *inflictor, GameEntity *attacker, int32_t damage, float radius) {

  const GameClient *bomber = attacker ? attacker->client : NULL;
  const Vec3 point = inflictor->s.origin;

  // every bomb comes this way, wherever it falls
  G_Flight_Bombed(attacker, point);

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    GameAerodrome *aerodrome = &gameAerodromes[i];

    // a field of a team's, open, which its own team's bombs do no damage
    if (aerodrome->air || !aerodrome->team || G_Aerodrome_IsClosed(aerodrome) || !aerodrome->entity || !aerodrome->entity->inUse) {
      continue;
    }

    if (bomber && bomber->persistent.team == aerodrome->team) {
      continue;
    }

    // on the field, the whole of it; beyond its edge, falling away to nothing at the blast's radius
    const Box3 bounds = aerodrome->entity->absBounds;
    if (point.z > bounds.maxs.z + radius || point.z < bounds.mins.z - radius) {
      continue;
    }

    const Vec3 nearest = Box3_ClampPoint(bounds, point);
    const float distance = Vec2_Distance(Vec3_XY(point), Vec3_XY(nearest));
    if (distance >= radius) {
      continue;
    }

    const int32_t dealt = (int32_t) ceilf(damage * (1.f - distance / radius));
    if (dealt <= 0) {
      continue;
    }

    if (bomber) {
      aerodrome->damage[bomber->ps.client] += dealt;
    }

    aerodrome->health -= dealt;
    if (aerodrome->health <= 0) {
      G_Aerodrome_Close(aerodrome, attacker);
    }
  }
}

/**
 * @see g_aces.h
 */
void G_RunAerodromes(void) {

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    GameAerodrome *aerodrome = &gameAerodromes[i];

    if (G_Aerodrome_IsClosed(aerodrome) && gameLevel.time >= aerodrome->closedUntil) {
      aerodrome->closedUntil = 0;
      aerodrome->health = aerodrome->maxHealth;
      memset(aerodrome->damage, 0, sizeof(aerodrome->damage));

      gi.BroadcastPrint(PRINT_HIGH, "%s is repaired, and open again\n", aerodrome->name);
      G_Aerodrome_Publish(aerodrome);

      G_Hangars_Repair(i);
    }
  }
}

/*QUAKED info_landmark (.9 .9 .9) (-8 -8 -8) (8 8 8)
 Aces: a landmark, a place on the map that has a name, such as a village, a bridge or a crossroads. The client game marks it in a neutral color among the markers, and names it on the map. The game has no use for it.

 -------- Keys --------
 name : The landmark's name, e.g. "Dompierre".
*/
void G_info_landmark(GameEntity *ent) {
  G_FreeEntity(ent);
}

// how far above and below a hangar's origin the ground under it is looked for, and how many steps across
// its footprint each way
#define HANGAR_SETTLE 10.f
#define HANGAR_SETTLE_STEPS 6

/**
 * @brief Sets the hangar down on the highest ground under its footprint, within HANGAR_SETTLE of where it
 * stands, so that no ground comes up through its floor, and carries its box down to the lowest, so that
 * on a slope it is solid to the ground: its model's walls run on below its floor.
 */
static void G_SettleHangar(GameEntity *ent) {

  float highest = -FLT_MAX, lowest = FLT_MAX;

  for (int32_t i = 0; i <= HANGAR_SETTLE_STEPS; i++) {
    for (int32_t j = 0; j <= HANGAR_SETTLE_STEPS; j++) {

      const Vec3 at = Vec3_Add(ent->s.origin, MakeVec3(
          Mixf(ent->bounds.mins.x, ent->bounds.maxs.x, (float) i / HANGAR_SETTLE_STEPS),
          Mixf(ent->bounds.mins.y, ent->bounds.maxs.y, (float) j / HANGAR_SETTLE_STEPS), 0.f));

      const CollisionTrace trace = gi.Trace(Vec3_Add(at, MakeVec3(0.f, 0.f, HANGAR_SETTLE)),
                                   Vec3_Subtract(at, MakeVec3(0.f, 0.f, HANGAR_SETTLE)),
                                   Box3_Zero(), ent, CONTENTS_MASK_SOLID);

      if (!trace.startSolid && trace.fraction < 1.f) {
        highest = Maxf(highest, trace.end.z);
        lowest = Minf(lowest, trace.end.z);
      }
    }
  }

  if (highest >= lowest) {
    ent->s.origin.z = highest;
    ent->bounds.mins.z = Minf(ent->bounds.mins.z, lowest - highest);
  }
}

/*QUAKED func_hangar (.5 .55 .4) (-15 -11.4 0) (15 11.4 8.1)
 Aces: a timber hangar at an aerodrome, which the scenario stands, and not the map: the map compiles in only the buildings whose box hulls it needs. The game makes it solid, as a box that does not turn, the box about the hangar's footprint turned to its angle, so that an aircraft that strikes it crashes, and shots and bombs stop on it; shots and bombs do it no harm. The client game draws its model. When the aerodrome whose field it stands at is bombed out, it is blown up, one after another with the field's others over about three seconds, and is a ruin, burning for two minutes and smoking on, a heap of rubble that stands 3.5 m at most, until the aerodrome is repaired and open again, when the hangar stands as it was. A hangar that stands at no field of a team's, or at one that the scenario does not use, is never blown up. Stand it at the back of a field, its doors toward the field, at an angle of 0, 90, 180 or 270 degrees, where its box is no larger than the hangar: at another angle the box, which does not turn, holds the hangar's corners, and is larger. It comes in three sizes, each its model and its box: hangar.obj, 8.1 m to the ridge and the default; hangar-medium.obj, 10.8 m on the same footprint; and hangar-large.obj, 45 by 52 m, for the bombers. aces-data's scripts/aces/place_hangars.py gives each field its sizes.

 -------- Keys --------
 origin : The middle of its floor. It is set down on the highest ground under its footprint, within 10 m of here.
 angle : The way its doors face, in degrees (default 0, east).
 model : The hangar (default models/mapobjects/buildings/hangar/hangar.obj).
 ruin : Its ruin, which its model is when it is blown up (default its model's name with -ruin before the .obj: hangar-ruin.obj, hangar-medium-ruin.obj, hangar-large-ruin.obj).
 mins : Its box, about its origin as it faces east (default -14.97 -11.36 0).
 maxs : Its box, about its origin as it faces east (default 14.97 11.36 8.1).
*/
void G_func_hangar(GameEntity *ent) {

  const char *model = gi.EntityValue(ent->def, "model")->nullableString;

  const Entity *mins = gi.EntityValue(ent->def, "mins"), *maxs = gi.EntityValue(ent->def, "maxs");
  const Box3 footprint = MakeBox3((mins->parsed & ENTITY_VEC3) ? mins->vec3 : MakeVec3(-14.97f, -11.36f, 0.f),
                                  (maxs->parsed & ENTITY_VEC3) ? maxs->vec3 : MakeVec3(14.97f, 11.36f, 8.1f));

  // its box does not turn, so it holds the footprint turned to the angle
  ent->s.angles = MakeVec3(0.f, ent->s.angles.y, 0.f);
  ent->bounds = Mat4_TransformBounds(Mat4_FromRotationTranslationScale(ent->s.angles, Vec3_Zero(), 1.f), footprint);
  ent->s.model1 = gi.ModelIndex(model ?: "models/mapobjects/buildings/hangar/hangar.obj");
  ent->solid = SOLID_BOX;
  ent->moveType = MOVE_TYPE_NONE;

  G_SettleHangar(ent);

  gi.LinkEntity(ent);

  // its ruin, if its model has one, which it is blown up to when its aerodrome is bombed out
  char ruinName[MAX_QPATH];
  const char *ruin = gi.EntityValue(ent->def, "ruin")->nullableString;
  if (!ruin) {
    const char *path = model ?: "models/mapobjects/buildings/hangar/hangar.obj";
    const char *dot = strrchr(path, '.');
    Str_Format(ruinName, sizeof(ruinName), "%.*s-ruin.obj", (int32_t) (dot ? dot - path : (ptrdiff_t) Str_Length(path)), path);
    ruin = ruinName;
  }

  if (gameNumHangars == G_MAX_HANGARS) {
    G_Warn("%s is one more than the %d hangars a level blows up, and stands for good\n", etos(ent), G_MAX_HANGARS);
    return;
  }

  if (!gi.FileExists(ruin)) {
    G_Warn("%s has no ruin, %s, and stands for good\n", etos(ent), ruin);
    return;
  }

  GameHangar *h = &gameHangars[gameNumHangars++];
  *h = (GameHangar) {
    .ent = ent,
    .aerodrome = -1,
    .model = ent->s.model1,
    .ruinModel = gi.ModelIndex(ruin),
    .bounds = ent->bounds,
  };
}

/**
 * @brief How far, in metres, outside a field's box a hangar still stands at it: the scenarios stand them at the back,
 * within it or a few metres beyond.
 */
#define G_HANGAR_REACH 60.f

/**
 * @brief How long, in milliseconds, the hangars of an aerodrome that is bombed out are blown up over, one after
 * another; how long a ruin burns, flames and black smoke, before it smoulders on, which is until its aerodrome
 * is repaired; and how high, in metres, it is solid to, a heap of rubble and a few standing walls.
 */
#define G_HANGAR_BLAST_MILLIS 3000
#define G_HANGAR_BURN_MILLIS 120000
#define G_HANGAR_RUIN_HEIGHT 3.5f

/**
 * @see g_aces.h
 */
void G_InitHangars(void) {

  for (int32_t i = 0; i < gameNumHangars; i++) {
    GameHangar *h = &gameHangars[i];
    const Vec3 at = h->ent->s.origin;

    for (int32_t j = 0; j < gameNumAerodromes && h->aerodrome < 0; j++) {
      const GameAerodrome *aerodrome = &gameAerodromes[j];

      if (aerodrome->air || !aerodrome->entity || !aerodrome->entity->inUse) {
        continue;
      }

      const Box3 field = aerodrome->entity->absBounds;
      if (at.x >= field.mins.x - G_HANGAR_REACH && at.x <= field.maxs.x + G_HANGAR_REACH &&
          at.y >= field.mins.y - G_HANGAR_REACH && at.y <= field.maxs.y + G_HANGAR_REACH) {
        h->aerodrome = j;
      }
    }

    G_Debug("func_hangar @ %s belongs to %s\n", vtos(at), h->aerodrome < 0 ? "no aerodrome" : gameAerodromes[h->aerodrome].name);
  }
}

/**
 * @return The hangar that an entity is, or NULL.
 */
static GameHangar *G_Hangar(const GameEntity *ent) {

  for (int32_t i = 0; i < gameNumHangars; i++) {
    if (gameHangars[i].ent == ent) {
      return &gameHangars[i];
    }
  }

  return NULL;
}

/**
 * @brief Blows the hangar up: a ruin in its place, burning, whose solid box is a heap of rubble, and a blast that
 * the client game draws.
 */
static void G_Hangar_Blow(GameHangar *h) {

  GameEntity *ent = h->ent;

  h->blowAt = 0;
  h->blownAt = Maxui64(gameLevel.time, 1);

  G_Debug("func_hangar @ %s is blown up\n", vtos(ent->s.origin));

  const Vec3 middle = Box3_Center(ent->absBounds);
  const Vec3 half = Vec3_Scale(Box3_Size(ent->absBounds), .5f);

  ent->s.model1 = h->ruinModel;
  ent->s.effects |= EF_ENGINE_FIRE | EF_ENGINE_SMOKE;
  ent->bounds.maxs.z = Minf(h->bounds.maxs.z, G_HANGAR_RUIN_HEIGHT);

  gi.LinkEntity(ent);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_HANGAR_DESTROYED);
  gi.WritePosition(middle);
  gi.WriteByte((int32_t) Clampf(half.x, 1.f, 255.f));
  gi.WriteByte((int32_t) Clampf(half.y, 1.f, 255.f));
  gi.Multicast(middle, MULTICAST_PHS);
}

/**
 * @brief Blows the hangar up when its time comes, and puts its flames out when its two minutes are up, leaving
 * it to smoulder.
 */
static void G_Hangar_Think(GameEntity *ent) {

  GameHangar *h = G_Hangar(ent);
  if (!h) {
    return;
  }

  if (h->blowAt && gameLevel.time >= h->blowAt) {
    G_Hangar_Blow(h);
  }

  if (h->blownAt && (ent->s.effects & EF_ENGINE_FIRE) && gameLevel.time - h->blownAt >= G_HANGAR_BURN_MILLIS) {
    ent->s.effects &= ~EF_ENGINE_FIRE;
  }

  if (h->blowAt) {
    ent->nextThink = h->blowAt;
  } else if (h->blownAt && (ent->s.effects & EF_ENGINE_FIRE)) {
    ent->nextThink = h->blownAt + G_HANGAR_BURN_MILLIS;
  } else {
    ent->nextThink = 0;
  }
}

/**
 * @see g_aces.h
 */
void G_Hangars_Blow(int32_t aerodrome) {

  for (int32_t i = 0; i < gameNumHangars; i++) {
    GameHangar *h = &gameHangars[i];

    if (h->aerodrome != aerodrome || !h->ent->inUse || h->blowAt || h->blownAt) {
      continue;
    }

    // the field's hangars go up in a rolling blast, not in one
    h->blowAt = gameLevel.time + (uint32_t) (Randomf() * G_HANGAR_BLAST_MILLIS) + QUETOO_TICK_MILLIS;

    h->ent->Think = G_Hangar_Think;
    h->ent->nextThink = h->blowAt;
  }
}

/**
 * @see g_aces.h
 */
void G_Hangars_Repair(int32_t aerodrome) {

  for (int32_t i = 0; i < gameNumHangars; i++) {
    GameHangar *h = &gameHangars[i];

    if (h->aerodrome != aerodrome || !h->ent->inUse || (!h->blowAt && !h->blownAt)) {
      continue;
    }

    GameEntity *ent = h->ent;

    h->blowAt = h->blownAt = 0;

    ent->s.model1 = h->model;
    ent->s.effects &= ~(EF_ENGINE_FIRE | EF_ENGINE_SMOKE);
    ent->bounds = h->bounds;
    ent->nextThink = 0;

    gi.LinkEntity(ent);
  }
}

/**
 * @brief How much damage an aircraft parked on a field takes before it is destroyed, unless its `health` says
 * otherwise: some fifteen bullets, or a 20 lb bomb that bursts within a few dozen metres, as it was wood and fabric.
 */
#define G_PARKED_HEALTH 150

/**
 * @brief What destroying a parked aircraft scores, unless its `points` says otherwise: a small prize beside a
 * field's 5.
 */
#define G_PARKED_POINTS 2

/**
 * @brief How far, in metres, the ground beneath a parked aircraft's origin may be above or below it before the game warns of it.
 */
#define G_PARKED_SLOPE 3.f

/**
 * @brief How long, in milliseconds, a parked aircraft that is destroyed burns where it stood, as a wreck does,
 * before it is cleared away.
 */
#define G_PARKED_BURN_MILLIS 30000

/**
 * @brief How fast, in metres per second, an aircraft is said to strike the ground that it is destroyed on,
 * which sets how great the fire and the wreckage that the client game throws are: that of a crash at speed.
 */
#define G_PARKED_CRASH_SPEED 42.f

/**
 * @see g_aces.h
 */
GameParkedAircraft gameParkedAircraft[G_MAX_PARKED_AIRCRAFT];

/**
 * @see g_aces.h
 */
GameParkedAircraft *G_ParkedAircraft(const GameEntity *ent) {

  if (ent->Think != G_ParkedAircraft_Think) {
    return NULL;
  }

  for (int32_t i = 0; i < G_MAX_PARKED_AIRCRAFT; i++) {
    if (gameParkedAircraft[i].ent == ent) {
      return &gameParkedAircraft[i];
    }
  }

  return NULL;
}

/**
 * @return How far, in metres, below its origin an aircraft at the angles rests: the lowest of its wheels and its tail
 * skid.
 */
static float G_ParkedAircraft_Depth(const PMoveAircraft *a, const Vec3 angles) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  const Vec3 contacts[] = {
    MakeVec3(a->wheels.x, .5f * a->track, a->wheels.z),
    MakeVec3(a->wheels.x, -.5f * a->track, a->wheels.z),
    a->skid,
  };

  float depth = 0.f;
  for (size_t i = 0; i < lengthof(contacts); i++) {
    depth = Maxf(depth, -(forward.z * contacts[i].x - right.z * contacts[i].y + up.z * contacts[i].z));
  }

  return depth;
}

/**
 * @return The box about an aircraft's origin that bullets and blasts meet it by: those of its hit boxes, turned to
 * the angles, and kept to the world's axes, as an entity's bounds are.
 */
static Box3 G_ParkedAircraft_Bounds(const PMoveAircraft *a, const Vec3 angles) {

  Box3 box = a->numHitBoxes ? a->hitBoxes[0] : Box3f(2.f, 2.f, 1.f);
  for (int32_t i = 1; i < a->numHitBoxes; i++) {
    box = Box3_Union(box, a->hitBoxes[i]);
  }

  return Mat4_TransformBounds(Mat4_FromRotationTranslationScale(angles, Vec3_Zero(), 1.f), box);
}

/**
 * @brief Scores the aircraft's destruction. The enemy pilot who did it the most damage is credited, with its
 * points, and every other enemy pilot who damaged it with an assist's. If one of its own team destroyed it, with no
 * enemy's hand in it, it costs them what a team kill does.
 */
static void G_ParkedAircraft_Score(const GameParkedAircraft *p, GameClient *blow) {

  bool own;
  GameClient *cl = G_ScoreDestruction(p->damage, p->team, p->points, blow, &own);
  if (!cl) {
    return;
  }

  const char *title = Pm_Aircraft(p->aircraft)->title;

  if (own) {
    gi.BroadcastPrint(PRINT_HIGH, "%s destroyed their own team's %s on the ground\n", cl->persistent.netName, title);
  } else {
    gi.BroadcastPrint(PRINT_HIGH, "%s destroyed %s %s on the ground\n", cl->persistent.netName,
                      p->team ? "an enemy" : "a", title);

    G_Objective_Event(p->objective, cl->persistent.team, cl);
  }
}

/**
 * @brief Destroys the aircraft: it explodes, as one that crashes does, and burns where it stands. Its destruction
 * is scored, once.
 */
static void G_ParkedAircraft_Destroy(GameParkedAircraft *p, GameClient *blow) {

  GameEntity *ent = p->ent;

  p->destroyed = true;
  p->time = gameLevel.time;

  // it is no more to be shot at, nor to be scored again, and its wings and tail are thrown from it by the explosion
  ent->solid = SOLID_NOT;
  ent->takeDamage = false;
  ent->s.effects = EF_CORPSE | EF_ENGINE_FIRE | EF_ENGINE_OUT;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(ent);

  G_AircraftCrash(ent->s.origin, MakeVec3(0.f, 0.f, -G_PARKED_CRASH_SPEED), ent->s.number);

  G_ParkedAircraft_Score(p, blow);
}

/**
 * @see g_aces.h
 */
void G_ParkedAircraft_Damage(GameParkedAircraft *p, GameDamage *dmg) {

  GameEntity *ent = p->ent;
  GameClient *attacker = dmg->attacker ? dmg->attacker->client : NULL;

  int32_t damage = dmg->damage;
  dmg->damage = 0;

  if (p->destroyed) {
    return;
  }

  // its own team's damage it as `g_friendlyFire` allows, as they do a gun or an aircraft of it
  damage = (int32_t) ceilf(damage * G_FriendlyFire(p->team, G_AttackerTeam(dmg->attacker)));
  if (damage <= 0) {
    return;
  }

  if (attacker) {
    p->damage[attacker->ps.client] += damage;
  }

  if (dmg->flags & DMG_BULLET) {
    G_AircraftHit(dmg->inflictor, dmg->point, dmg->normal);
  }

  ent->health -= damage;

  if (ent->health <= 0) {
    G_ParkedAircraft_Destroy(p, attacker);
  }
}

/**
 * @see g_aces.h
 */
void G_ParkedAircraft_Think(GameEntity *ent) {

  const GameParkedAircraft *p = G_ParkedAircraft(ent);
  if (!p || !p->destroyed) {
    return;
  }

  if (gameLevel.time - p->time >= G_PARKED_BURN_MILLIS) {
    G_FreeEntity(ent);
    return;
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/*QUAKED func_aircraft (0 .5 .5) (-4 -4 0) (4 4 3)
 Aces: an aircraft parked on a field, as scenery that makes an aerodrome easier to see from afar, and a small prize. Place it beside a func_aerodrome, and name an `aircraft` that the aerodrome keeps: the game sets it down on the ground beneath its origin, on its wheels and its tail skid, at its three-point attitude, facing its angle. This one belongs to no team, and scores for any pilot who destroys it; func_aircraft_team1 is the Entente's, and func_aircraft_team2 the Central Powers'. It is in no one's way: an aircraft taxis and flies through it. A bullet that strikes it damages it, as does a bomb that bursts within its blast, and when its health is gone it explodes, as an aircraft that crashes does, throws its wings and its tail, and burns where it stood for half a minute before it is cleared away. Destroying it scores for the enemy pilot who did it the most damage, two points or its points, and an assist's for any other enemy pilot who damaged it, and costs a pilot who destroys their own team's what a team kill does, so far as g_friendlyFire lets their fire damage it. It may count toward an objective by its `objective` key, as a field's bombing does. aces-data's scripts/aces/place_parked_aircraft.py parks one in front of each hangar of each field that a scenario flies from.

 -------- Keys --------
 aircraft : The aircraft it is, by its name, e.g. "sopwith-camel": one that the aerodrome it stands at keeps, and that its team flew. Required.
 angle : The way its nose points, in degrees (default 0, east).
 health : How much damage it takes before it is destroyed (default 150; a bullet does 10, give or take a quarter, and a 20 lb bomb that bursts in reach of it, 185 or more).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default 2; an aircraft scores 5): more for one that is well defended, or that a mission needs destroyed.
 objective : The name of the func_objective that it counts toward, by its name: each event of it that an enemy pilot or team scores is progress toward the objective, which scores the objective's points. Unset, it counts toward none.
*/
void G_func_aircraft(GameEntity *ent, const GameTeam *team) {

  // an entry of an earlier level, or of this entity's own, is not this aircraft's
  GameParkedAircraft *p = NULL;
  for (int32_t i = 0; i < G_MAX_PARKED_AIRCRAFT; i++) {
    if (gameParkedAircraft[i].ent == ent) {
      memset(&gameParkedAircraft[i], 0, sizeof(gameParkedAircraft[i]));
    }
  }
  for (int32_t i = 0; i < G_MAX_PARKED_AIRCRAFT && !p; i++) {
    const GameParkedAircraft *q = &gameParkedAircraft[i];
    if (!q->ent || !q->ent->inUse || q->ent->Think != G_ParkedAircraft_Think) {
      p = &gameParkedAircraft[i];
    }
  }

  if (!p) {
    G_Warn("Too many parked aircraft: %s @ %s\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return;
  }

  const char *name = gi.EntityValue(ent->def, "aircraft")->string;

  int32_t index = -1;
  if (!*name || !G_AircraftChoice(name, 0, &index, NULL, 0) || index < 0) {
    G_Warn("%s @ %s has no aircraft%s%s: dropped\n", ent->classname, vtos(ent->s.origin), *name ? " by the name " : "", name);
    G_FreeEntity(ent);
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(index);

  // an airship is not parked on a field, and an aircraft of the other team's is not this one's to keep
  if (a->airship) {
    G_Warn("%s @ %s is an airship, which is not parked on a field: dropped\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return;
  }

  if (team && gameLevel.teams && !Pm_AircraftAllowed(index, team->id)) {
    G_Warn("%s @ %s is a %s, which its team did not fly\n", ent->classname, vtos(ent->s.origin), a->name);
  }

  memset(p, 0, sizeof(*p));
  p->ent = ent;
  p->team = team;
  p->aircraft = index;
  p->points = G_EntityPoints(ent, G_PARKED_POINTS);

  Str_Copy(p->objective, gi.EntityValue(ent->def, "objective")->string, sizeof(p->objective));
  G_Objective_Ref(p->objective);

  const Entity *health = gi.EntityValue(ent->def, "health");

  // it stands on its wheels and its tail skid, at its three-point attitude, on the ground beneath its origin
  const float yaw = ent->s.angles.y;
  ent->s.angles = MakeVec3(-a->groundPitch, yaw, 0.f);

  const Vec3 origin = ent->s.origin;
  const CollisionTrace tr = gi.Trace(Vec3_Fmaf(origin, 30.f, Vec3_Up()), Vec3_Fmaf(origin, -200.f, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);
  if (tr.fraction == 1.f || tr.startSolid) {
    G_Warn("%s @ %s has no ground beneath it\n", ent->classname, vtos(origin));
  } else {
    // a field is flat, and so its parked aircraft's ground is its origin's: where it is not, it is on a roof, or in a ditch
    if (fabsf(tr.end.z - origin.z) > G_PARKED_SLOPE) {
      G_Warn("%s @ %s stands %.1f m %s its origin\n", ent->classname, vtos(origin), fabsf(tr.end.z - origin.z),
             tr.end.z > origin.z ? "above" : "below");
    }

    ent->s.origin = Vec3_Fmaf(tr.end, G_ParkedAircraft_Depth(a, ent->s.angles), Vec3_Up());
  }

  ent->s.model1 = gi.ModelIndex(va("models/aircraft/%s/%s.obj", Pm_AircraftModel(a), Pm_AircraftModel(a)));
  ent->s.PARKED_AIRCRAFT = (uint8_t) (index + 1);
  ent->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, 0.f, 0);

  ent->bounds = G_ParkedAircraft_Bounds(a, ent->s.angles);
  ent->solid = SOLID_DEAD;
  ent->moveType = MOVE_TYPE_NONE;
  ent->maxHealth = ent->health = (health->parsed & ENTITY_INTEGER) && health->integer > 0 ? health->integer : G_PARKED_HEALTH;
  ent->takeDamage = true;
  ent->Think = G_ParkedAircraft_Think;
  ent->nextThink = 0;

  gi.LinkEntity(ent);
}
