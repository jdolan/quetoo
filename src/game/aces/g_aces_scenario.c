/*
 * Copyright(c) 2002-2026 Jay Dolan, Quetoo: Aces
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
 */

#include "g_aces.h"

#include "g_ai_info.h"
#include "g_ai_main.h"

GameScenario gameScenario;

/**
 * @brief How far, in metres, a flight leader must be from its waypoint to have reached it, and how long,
 * in milliseconds, a flight waits for its field to open before it takes off.
 */
#define G_FLIGHT_REACH 300.f
#define G_FLIGHT_RETRY_MILLIS 5000

/**
 * @brief How long, in milliseconds, a flight waits for the aircraft ahead of it to leave its team's fields, to
 * have a place for each of its crews, before it takes off with as many as there are places for. One that does not
 * leave, a human's idling on its place or a bot's stranded there, would hold it on the ground for good.
 */
#define G_FLIGHT_CROWD_MILLIS 30000

/**
 * @brief How long before a flight takes off its crews' client slots are held back from the population's top-up.
 */
#define G_FLIGHT_RESERVE_MILLIS 30000

/**
 * @brief How long a flight that starts on the ground holds on its field before its takeoff roll, so that
 * humans have the time to claim its seats.
 */
#define G_FLIGHT_HOLD_MILLIS 60000

/**
 * @brief How near, in metres, a flight must come to its aerodrome's middle to be home, and how high
 * above it it flies there.
 */
#define G_FLIGHT_HOME_RANGE 800.f
#define G_FLIGHT_HOME_HEIGHT 300.f

/**
 * @brief How long, in milliseconds, a flight circles a bombing waypoint when its `wait` is none, for its
 * leader to bomb it, and a spotting waypoint when it is none.
 */
#define G_FLIGHT_BOMB_MILLIS 20000

/**
 * @brief How far, in metres, a circling flight leader's course is from its waypoint, and a waypoint's
 * spotting points when its `points` is none.
 */
#define G_FLIGHT_CIRCLE_RADIUS 400.f
#define G_FLIGHT_SPOT_POINTS 5

/**
 * @brief How long, in milliseconds, an airship that is brought down takes to fall, which its flight's sortie waits out,
 * so that its pilot stays until his wreck is down: from 4,500 m, at the 30 m/s that its hull falls at. A flight
 * of a single life waits it out too, which is longer than any aeroplane takes to fall.
 */
#define G_FLIGHT_FALL_MILLIS 150000

/**
 * @return The value of a numeric key of an entity, or the fallback if it is unset.
 */
static float Flight_Value(const GameEntity *ent, const char *key, float fallback) {
  const Entity *value = gi.EntityValue(ent->def, key);
  return (value->parsed & ENTITY_FLOAT) ? value->value : fallback;
}

/**
 * @return The waypoint with the targetname, by its index, or -1.
 */
static int32_t Flight_Waypoint(const char *targetName) {

  if (!*targetName) {
    return -1;
  }

  for (int32_t i = 0; i < gameScenario.numWaypoints; i++) {
    if (!Str_Compare(gameScenario.waypoints[i].targetName, targetName)) {
      return i;
    }
  }

  return -1;
}

/**
 * @return The flight's aerodrome's middle, which is where it goes home to.
 */
static Vec3 Flight_Middle(const GameInfoFlight *flight) {
  return flight->aerodrome->entity->s.origin;
}

/**
 * @return The nth of the space-separated words of a string, into the buffer, or false if there are not so many.
 */
static bool Flight_Word(const char *words, int32_t n, char *word, size_t size) {

  const char *s = words;
  for (int32_t i = 0; i <= n; i++) {

    while (*s == ' ') {
      s++;
    }

    if (!*s) {
      return false;
    }

    const char *end = s;
    while (*end && *end != ' ') {
      end++;
    }

    if (i == n) {
      const size_t length = Minf(end - s, size - 1);
      memcpy(word, s, length);
      word[length] = '\0';
      return true;
    }

    s = end;
  }

  return false;
}

/**
 * @return The number of the space-separated words of a string.
 */
static int32_t Flight_Count(const char *words) {

  char word[MAX_INFO_STRING_VALUE];
  int32_t count = 0;

  while (Flight_Word(words, count, word, sizeof(word))) {
    count++;
  }

  return Maxi(count, 1);
}

/**
 * @return True if the flight flies airships, which no human takes a seat in, and which are not made good once lost.
 */
static bool Flight_IsAirship(const GameInfoFlight *flight) {

  char choice[MAX_INFO_STRING_VALUE];
  int32_t index = -1;

  return Flight_Word(flight->aircraft, 0, choice, sizeof(choice)) && G_AircraftChoice(choice, 0, &index, NULL, 0) &&
         index >= 0 && Pm_Aircraft(index)->airship;
}

/*QUAKED info_waypoint (.9 .6 .1) (-16 -16 -16) (16 16 16) BOMB SPOT
 Aces: a waypoint on a scripted flight's route, at its origin, which is the height the flight flies at there. The route is chained by `target`: each waypoint's target names the next one's targetname, and the last has none, when the flight goes home to its aerodrome. A flight flies to the waypoint, circles it for its wait, and goes on. The waypoint is a point, which nothing draws, and which the level frees as it spawns.
 -------- SPAWNFLAGS --------
 BOMB (1): the flight's leader bombs the ground beneath it, as the waypoint's radius reaches, and the flight goes on once its bombs are gone.
 SPOT (2): the flight spots from it, and scores its points when it is home.
 -------- KEYS --------
 targetname : The name that the previous waypoint, or the flight's target, chains to it.
 target : The targetname of the next waypoint of the route; unset, the route ends here and the flight goes home.
 wait : How long the flight circles the waypoint, in seconds, before it goes on (default: none, for a bombing waypoint 20 seconds, to let its leader bomb).
 radius : How near, in metres, the leader comes to bomb, and how near it must come to reach the waypoint (default 150).
 points : The objective points that a spotting waypoint scores, when its flight is home, or that a bombing waypoint of an airship's scores, the first time one of its bombs falls within its radius (default 5).
*/
/**
 * @brief Forms a `info_waypoint`: a point on a flight's route, which the entity names by its targetname
 * and chains to the next by its target. What the flight does there is by its spawnflags, how long it
 * circles, and what it scores by spotting it. The entity is not needed once it is read.
 */
void G_info_waypoint(GameEntity *ent) {

  if (gameScenario.numWaypoints == G_MAX_WAYPOINTS) {
    G_Warn("%s is one more than the %d waypoints a level holds, and is dropped\n", etos(ent), G_MAX_WAYPOINTS);
    G_FreeEntity(ent);
    return;
  }

  GameWaypoint *waypoint = &gameScenario.waypoints[gameScenario.numWaypoints++];
  memset(waypoint, 0, sizeof(*waypoint));

  Str_Copy(waypoint->targetName, gi.EntityValue(ent->def, "targetname")->string, sizeof(waypoint->targetName));
  Str_Copy(waypoint->target, gi.EntityValue(ent->def, "target")->string, sizeof(waypoint->target));

  waypoint->origin = ent->s.origin;
  waypoint->flags = (int32_t) Flight_Value(ent, "spawnflags", 0.f);
  waypoint->wait = (uint32_t) (Maxf(Flight_Value(ent, "wait", 0.f), 0.f) * 1000.f);
  waypoint->radius = Maxf(Flight_Value(ent, "radius", 150.f), 1.f);
  waypoint->points = (int32_t) Flight_Value(ent, "points", G_FLIGHT_SPOT_POINTS);
  waypoint->next = -1;

  G_FreeEntity(ent);
}

/*QUAKED info_flight (.9 .6 .1) (-16 -16 -16) (16 16 16)
 Aces: a scripted flight: a team's aircraft that take off from an aerodrome, and fly a route of info_waypoints, bombing and spotting as they go, and that are home when they reach their aerodrome. Its crews are bots, which fly its aircraft in turn; the leader flies the route and its wingmen fly on it, in formation. A crew that is shot down respawns at the aerodrome, as a player does, and rejoins the flight, unless `single_life` is set. The flight takes off `delay` seconds after the level begins, and again `respawn` seconds after each sortie, or never when `respawn` is -1. The entity is not needed once it is read.
 -------- KEYS --------
 name : Its name, which its take-off is announced by, e.g. "the Gotha raid". Default "the flight".
 aerodrome : The name of the aerodrome that it takes off from: the aerodrome's name, not its targetname.
 target : The targetname of its first waypoint.
 aircraft : The aircraft that its crews fly, each `<aircraft>[/<livery>]`, separated by spaces: the leader the first, and each wingman the next in turn.
 ai : The AI players who crew it first, by name, separated by spaces; the rest are chosen at random from the roster.
 count : How many aircraft it flies, from 1 to 8 (default 1).
 delay : How long, in seconds, after the level begins that it first takes off (default 120).
 respawn : How long, in seconds, after a sortie ends that it takes off again, or -1 to fly only once (default 180).
 single_life : Set to 1 for a flight whose crews, once shot down, do not fly again, as a named ace does not (default 0).
 passing : Set to 1 for airships that pass by, a sight and no one's task: they come in at the route's first waypoint and leave at its last, rather than taking off and coming home, and the other team's bots leave them alone.
*/
/**
 * @brief Forms a `info_flight`: a flight of up to eight aircraft that a team sends from an aerodrome along
 * a route of waypoints, with its respawn rules. Its crews are bots, which fly its aircraft in turn, and
 * the AI players named in its `ai` key come first. The entity is not needed once it is read.
 */
void G_info_flight(GameEntity *ent) {

  if (gameScenario.numFlights == G_MAX_FLIGHTS) {
    G_Warn("%s is one more than the %d flights a level holds, and is dropped\n", etos(ent), G_MAX_FLIGHTS);
    G_FreeEntity(ent);
    return;
  }

  GameInfoFlight *flight = &gameScenario.flights[gameScenario.numFlights++];
  memset(flight, 0, sizeof(*flight));

  Str_Copy(flight->name, gi.EntityValue(ent->def, "name")->string, sizeof(flight->name));
  Str_Copy(flight->aerodromeName, gi.EntityValue(ent->def, "aerodrome")->string, sizeof(flight->aerodromeName));
  Str_Copy(flight->target, gi.EntityValue(ent->def, "target")->string, sizeof(flight->target));
  Str_Copy(flight->aircraft, gi.EntityValue(ent->def, "aircraft")->string, sizeof(flight->aircraft));
  Str_Copy(flight->ai, gi.EntityValue(ent->def, "ai")->string, sizeof(flight->ai));
  Str_Copy(flight->objective, gi.EntityValue(ent->def, "objective")->string, sizeof(flight->objective));

  flight->count = (int32_t) Clampf(Flight_Value(ent, "count", 1.f), 1.f, (float) G_MAX_FLIGHT_CREWS);
  flight->delay = (uint32_t) (Maxf(Flight_Value(ent, "delay", 120.f), 0.f) * 1000.f);
  flight->free = !*flight->target;
  flight->respawn = (int32_t) Flight_Value(ent, "respawn", flight->free ? -1.f : 180.f);
  flight->singleLife = Flight_Value(ent, "single_life", 0.f) != 0.f;
  flight->passing = Flight_Value(ent, "passing", 0.f) != 0.f;

  if (!*flight->name) {
    Str_Copy(flight->name, "the flight", sizeof(flight->name));
  }

  G_FreeEntity(ent);
}

/**
 * @brief The planes that `CS_FLIGHTS` holds, to publish again only what changes. The level's own config strings
 * begin empty, so G_InitFlights empties it too: a module that stays loaded between games, as this one does where
 * thread-local data keeps its library from unloading, would otherwise find the last game's planes the same as this
 * game's and never send them.
 */
static char published[MAX_STRING_CHARS];

/**
 * @brief Resolves each waypoint's next, and each flight's aerodrome and first waypoint, and schedules each
 * flight's first take-off. A flight that cannot find its aerodrome, or its route, is warned of, and does
 * not fly.
 */
void G_InitFlights(void) {

  *published = '\0';

  for (int32_t i = 0; i < gameScenario.numWaypoints; i++) {
    GameWaypoint *waypoint = &gameScenario.waypoints[i];

    if (*waypoint->target) {
      waypoint->next = Flight_Waypoint(waypoint->target);
      if (waypoint->next == -1) {
        G_Warn("The waypoint %s targets %s, which is not a waypoint of the level\n", waypoint->targetName, waypoint->target);
      }
    }
  }

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    GameInfoFlight *flight = &gameScenario.flights[i];

    flight->aerodrome = NULL;
    for (int32_t j = 0; j < gameNumAerodromes && !flight->aerodrome; j++) {
      // as the spawn menu names a field, by its name, and without regard to case
      if (!Str_CaseCompare(gameAerodromes[j].name, flight->aerodromeName)) {
        flight->aerodrome = &gameAerodromes[j];
      }
    }

    flight->route = Flight_Waypoint(flight->target);

    if (flight->passing && (flight->free || !Flight_IsAirship(flight))) {
      G_Warn("The flight %s is not an airship with a route, and does not pass by\n", flight->name);
      flight->passing = false;
    }

    if (!flight->aerodrome) {
      G_Warn("The flight %s takes off from %s, which is not an aerodrome of the level\n", flight->name, flight->aerodromeName);
    } else if (flight->route == -1 && !flight->free) {
      G_Warn("The flight %s has no route: its target is not a waypoint of the level\n", flight->name);
    }

    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = gameLevel.time + flight->delay;
    flight->waypoint = -1;

    if (!flight->aerodrome || (flight->route == -1 && !flight->free)) {
      flight->state = G_FLIGHT_DONE;
    }
  }
}

/**
 * @see g_aces.h
 */
bool G_Flight_Passes(const GameClient *cl) {

  const GameInfoFlight *flight = G_Flight(cl);

  return flight && flight->passing;
}

/**
 * @return The client's place in the flight's crews, or -1.
 */
int32_t G_Flight_Crew(const GameInfoFlight *flight, const GameClient *cl) {

  for (int32_t i = 0; i < flight->count; i++) {
    if (flight->crews[i] == cl) {
      return i;
    }
  }

  return -1;
}

/**
 * @see g_aces.h
 */
GameInfoFlight *G_Flight(const GameClient *cl) {

  if (!cl || !cl->ai) {
    return NULL;
  }

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    GameInfoFlight *flight = &gameScenario.flights[i];

    if (G_Flight_Crew(flight, cl) != -1) {
      return flight;
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
GameClient *G_Flight_Leader(const GameInfoFlight *flight) {

  for (int32_t i = 0; i < flight->count; i++) {
    GameClient *cl = flight->crews[i];

    // a crew flying home, wounded or damaged, leads no one
    if (cl && cl->inUse && !flight->home[i] && cl->entity && !cl->entity->dead && !gamePilots[cl->ps.client].landing) {
      return cl;
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
const GameWaypoint *G_Flight_Waypoint(const GameInfoFlight *flight) {
  return flight->waypoint >= 0 ? &gameScenario.waypoints[flight->waypoint] : NULL;
}

/**
 * @see g_aces.h
 */
void G_Flight_Advance(GameInfoFlight *flight) {

  if (flight->waypoint < 0) {
    return;
  }

  const GameWaypoint *waypoint = &gameScenario.waypoints[flight->waypoint];
  if (waypoint->flags & G_WAYPOINT_SPOT) {
    flight->spotted += waypoint->points;
  }

  flight->waypoint = waypoint->next;
  flight->waitUntil = 0;
}

/**
 * @see g_aces.h
 */
void G_Flight_Bombed(const GameEntity *attacker, const Vec3 point) {

  GameClient *cl = attacker ? attacker->client : NULL;
  GameInfoFlight *flight = cl ? G_Flight(cl) : NULL;
  if (!flight || flight->free || !Flight_IsAirship(flight)) {
    return;
  }

  // the waypoints of its route, in their order, however they are chained
  for (int32_t i = flight->route, n = 0; i >= 0 && n < gameScenario.numWaypoints; i = gameScenario.waypoints[i].next, n++) {
    const GameWaypoint *waypoint = &gameScenario.waypoints[i];

    if (!(waypoint->flags & G_WAYPOINT_BOMB) || (flight->bombed & (UINT64_C(1) << i)) ||
        Vec2_Distance(Vec3_XY(point), Vec3_XY(waypoint->origin)) > waypoint->radius) {
      continue;
    }

    flight->bombed |= UINT64_C(1) << i;
    G_ScoreObjective(cl, waypoint->points);
    gi.BroadcastPrint(PRINT_HIGH, "%s bombs its target\n", flight->name);
    G_Ai_Profile_Event(cl->ps.client, "FLIGHT", "event=bombed points=%d", waypoint->points);
  }
}

/**
 * @see g_aces.h
 */
void G_Flight_Home(GameInfoFlight *flight, GameClient *cl) {

  const int32_t place = G_Flight_Crew(flight, cl);
  if (place == -1 || flight->home[place]) {
    return;
  }

  if (flight->spotted > 0) {
    G_ScoreObjective(cl, flight->spotted);
  }

  flight->home[place] = true;
  G_Ai_Profile_Event(cl->ps.client, "FLIGHT", "event=home spotted=%d", flight->spotted);

  // a crew home is a progress of its team's toward the flight's objective, if it names one
  if (*flight->objective) {
    G_Objective_Event(flight->objective, cl->persistent.team, cl);
  }
}

/**
 * @see g_aces.h
 */
bool G_Flight_IsHome(const GameClient *cl) {

  const GameInfoFlight *flight = G_Flight(cl);

  return flight && flight->home[G_Flight_Crew(flight, cl)];
}

/**
 * @see g_aces.h
 */
bool G_Flight_Landed(GameClient *cl) {

  if (!G_Flight_IsHome(cl)) {
    return false;
  }

  // its seat empties now, so that whoever next takes its client slot is not taken for the crew
  GameInfoFlight *flight = G_Flight(cl);
  flight->crews[G_Flight_Crew(flight, cl)] = NULL;
  gi.Cbuf(va("kick %d\n", cl->ps.client));
  return true;
}

/**
 * @see g_aces.h
 */
int32_t G_Flight_Aircraft(const GameInfoFlight *flight, const GameClient *cl, char *livery, size_t size) {

  const int32_t place = G_Flight_Crew(flight, cl);
  if (place == -1) {
    return -1;
  }

  // a crew flies the aircraft that its place names, the leader the first, and each wingman the next in turn
  char choice[MAX_INFO_STRING_VALUE];
  if (!Flight_Word(flight->aircraft, place % Flight_Count(flight->aircraft), choice, sizeof(choice))) {
    return -1;
  }

  int32_t index = -1;
  G_AircraftChoice(choice, 0, &index, livery, size);
  return index;
}

/**
 * @brief Takes the flight off from its aerodrome, if the field is open and a free client slot for each of
 * its crews is free: bots of its team, in its aircraft, the AI players it names first.
 * @return True if it took off.
 */
/**
 * @brief Remembers where a seat's pilot flies, if they fly, so that the next pilot of the seat spawns there, in
 * the air, with its engine running.
 */
static void Flight_Pose(GameInfoFlight *flight, int32_t place, const GameClient *cl) {

  if (cl->entity && cl->entity->inUse && !cl->entity->dead) {
    flight->takeOver[place] = true;

    // an entity stands a step above the spawn point that it spawned at
    flight->poseOrigin[place] = Vec3_Subtract(cl->entity->s.origin, MakeVec3(0.f, 0.f, PM_STEP_HEIGHT));
    flight->poseAngles[place] = cl->entity->s.angles;
  }
}

/**
 * @brief Whether a seat of a flight is held by a human pilot, who flies it instead of a bot.
 */
static bool Flight_Held(const GameInfoFlight *flight, int32_t place) {
  return flight->crews[place] && !flight->crews[place]->ai;
}

/**
 * @brief Whether a seat of a flight in the air is a plane that a human may take over: one that a bot pilots, whole
 * and in the air, and has not landed. A mission's player flies their own.
 */
static bool Flight_Claimable(const GameInfoFlight *flight, int32_t place) {

  const GameClient *bot = flight->crews[place];

  return !G_MissionTeam() && flight->state == G_FLIGHT_FLYING && !Flight_IsAirship(flight) && bot && bot->ai && bot->inUse &&
         !flight->home[place] && !flight->down[place] && bot->entity && !bot->entity->dead;
}

/**
 * @brief Publishes the planes that a human may take over, in `CS_FLIGHTS`, when they change.
 */
static void Flight_Publish(void) {

  // a client's number, a space after it, for each of them at the most
  _Static_assert(MAX_CLIENTS * 4 <= MAX_STRING_CHARS, "the planes that may be taken over fit in a config string");

  char planes[MAX_STRING_CHARS] = "";
  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    const GameInfoFlight *flight = &gameScenario.flights[i];

    for (int32_t j = 0; j < flight->count; j++) {
      if (Flight_Claimable(flight, j)) {
        Str_Append(planes, va("%s%d", *planes ? " " : "", flight->crews[j]->ps.client), sizeof(planes));
      }
    }
  }

  if (strcmp(planes, published)) {
    Str_Copy(published, planes, sizeof(published));
    gi.SetConfigString(CS_FLIGHTS, planes);
  }
}

/**
 * @return The places that a seat's crew has on its team's fields, as G_SpawnPlaces counts them, `clear` or all, or
 * INT32_MAX if the seat names no aircraft that it may fly.
 */
static int32_t Flight_Places(const GameInfoFlight *flight, int32_t place, bool clear) {

  char choice[MAX_INFO_STRING_VALUE];
  int32_t index = -1;

  const int32_t count = Flight_Count(flight->aircraft);
  if (count && Flight_Word(flight->aircraft, place % count, choice, sizeof(choice))) {
    G_AircraftChoice(choice, 0, &index, NULL, 0);
  }

  return index < 0 ? INT32_MAX : G_SpawnPlaces(flight->aerodrome->team, flight->aerodrome, index, clear);
}

/**
 * @brief Places the seats that `want`, in order, on their team's fields. A place is for an aircraft: a flight may fly more
 * than one type, and one needs more room than another, or is kept at fewer fields. So each seat counts the places for
 * its own aircraft, as Flight_Places, and the seats before it that have a place spend those of them that they take, of
 * whatever aircraft, as the bots that fill them have not spawned yet, and the fields do not show them.
 * @param want The seats that need a place.
 * @param clear As Flight_Places.
 * @param fits If not NULL, set for each seat of the flight, true for each that `want` and has a place.
 * @return The number of seats that have one.
 */
static int32_t Flight_Fit(const GameInfoFlight *flight, const bool *want, bool clear, bool *fits) {

  // the places for each aircraft that the flight flies, counted when the first seat that flies it is placed
  int32_t places[G_MAX_FLIGHT_CREWS];
  memset(places, -1, sizeof(places));

  const int32_t count = Flight_Count(flight->aircraft);
  int32_t fit = 0;

  for (int32_t i = 0; i < flight->count; i++) {

    bool has = false;

    if (want[i]) {
      const int32_t aircraft = i % count;

      if (places[aircraft] < 0) {
        places[aircraft] = Flight_Places(flight, i, clear);
      }

      has = places[aircraft] - fit >= 1;
      fit += has;
    }

    if (fits) {
      fits[i] = has;
    }
  }

  return fit;
}

/**
 * @brief Seats a bot in a seat of a flight: the bot of the roster its flight names first, or else one of its
 * team's, flying the aircraft that its seat names, as a connection does. The seat is the client's own before
 * the bot connects.
 */
static void Flight_Seat(GameInfoFlight *flight, int32_t place, GameClient *cl) {

  flight->crews[place] = cl;
  flight->home[place] = false;
  flight->down[place] = false;
  flight->refill[place] = false;

  const GameTeam *team = flight->aerodrome->team;
  const char *teamName = team ? team->name : "";

  const GameAiRoster *roster = NULL;
  for (int32_t n = 0; !roster; n++) {
    char name[MAX_QPATH];
    if (!Flight_Word(flight->ai, n, name, sizeof(name))) {
      break;
    }

    // each the crew of one seat, so that the next flies with the next that it names. A group of the roster
    // that it names has a member for every seat that comes to it
    const GameAiRoster *entry = G_Ai_FindRoster(name) ?: G_Ai_FindGroupRoster(name);
    if (entry && G_Ai_IsAllowed(entry) && !G_Ai_RosterInGame(entry)) {
      roster = entry;
    }
  }

  // the crew flies the aircraft that its place names, as G_Flight_Aircraft finds it
  char aircraft[MAX_INFO_STRING_VALUE] = "";
  Flight_Word(flight->aircraft, place % Flight_Count(flight->aircraft), aircraft, sizeof(aircraft));

  char info[MAX_INFO_STRING_STRING] = "";
  InfoString_Set(info, "team", teamName);
  InfoString_Set(info, "aircraft", aircraft);

  // with no roster entry named, or free, one of its team's is drawn
  if (!roster) {
    char scratch[MAX_INFO_STRING_STRING];
    roster = G_Ai_GetRoster(cl, team, scratch);
  }

  G_Ai_Add(cl, roster, info);
}

/**
 * @brief Takes the flight off from its aerodrome, if the field is open and a free client slot for each seat that
 * no human holds is free: bots of its team, in its aircraft, the AI players it names first. A seat a human holds
 * flies with them.
 * @return True if it took off.
 */
static bool Flight_TakeOff(GameInfoFlight *flight) {

  if (!flight->passing && G_Aerodrome_IsClosed(flight->aerodrome)) {
    return false;
  }

  // every seat that no human holds needs a free client slot, or none takes off
  int32_t free = 0;
  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    if (!ge.clients[i]->inUse) {
      free++;
    }
  }

  int32_t bots = 0;
  for (int32_t i = 0; i < flight->count; i++) {
    bots += Flight_Held(flight, i) ? 0 : 1;
  }

  if (free < bots) {
    return false;
  }

  // and a place to stand for each of them, on its team's fields, which another flight may fill: aircraft that spawn
  // where there is none spawn on one another, and collide. Each has a place for its own aircraft, as Flight_Fit finds
  // them. The flight waits for those ahead of it to be gone, unless there are no places for it at the fields at all,
  // however empty they are, which waiting does not mend. An aircraft that does not leave its place, a human's idling
  // there, would hold it on the ground for good, so it waits so long, and then takes off with the seats that have
  // places; the rest follow as places clear
  bool want[G_MAX_FLIGHT_CREWS] = { false };
  bool fits[G_MAX_FLIGHT_CREWS];

  for (int32_t i = 0; i < flight->count; i++) {
    want[i] = !Flight_Held(flight, i);
    fits[i] = true;
  }

  if (!flight->passing && bots > 0) {
    const int32_t clear = Flight_Fit(flight, want, true, fits);

    if (clear >= bots || Flight_Fit(flight, want, false, NULL) < bots) {
      flight->crowdedSince = 0;

      // it takes off whole: it is not crowded, or waiting would not mend it
      for (int32_t i = 0; i < flight->count; i++) {
        fits[i] = true;
      }
    } else {
      if (!flight->crowdedSince) {
        flight->crowdedSince = gameLevel.time;
      }

      if (gameLevel.time - flight->crowdedSince < G_FLIGHT_CROWD_MILLIS || clear < 1) {
        return false;
      }
    }
  }

  for (int32_t i = 0; i < flight->count; i++) {

    if (Flight_Held(flight, i)) {
      flight->down[i] = false;
      continue;
    }

    // a seat that has no place waits for one, and its bot spawns on the field, as Flight_Refill finds it
    if (!fits[i]) {
      flight->crews[i] = NULL;
      flight->home[i] = false;
      flight->down[i] = false;
      flight->refill[i] = true;
      flight->takeOver[i] = false;
      continue;
    }

    // the crew's slot is its own before its bot connects, so that its spawn knows it crews the flight
    GameClient *cl = NULL;
    for (int32_t j = 0; j < sv_maxClients->integer && !cl; j++) {
      if (!ge.clients[j]->inUse) {
        cl = ge.clients[j];
      }
    }

    flight->takeOver[i] = false;
    Flight_Seat(flight, i, cl);
  }

  flight->runs++;
  flight->crowdedSince = 0;
  memset(flight->lostUntil, 0, sizeof(flight->lostUntil));
  flight->bombed = 0;
  flight->state = G_FLIGHT_FLYING;
  flight->waypoint = flight->route;
  flight->waitUntil = 0;
  flight->spotted = 0;

  if (flight->passing) {
    gi.BroadcastPrint(PRINT_HIGH, "%s is sighted over the front\n", flight->name);
  } else {
    gi.BroadcastPrint(PRINT_HIGH, "%s takes off from %s\n", flight->name, flight->aerodrome->name);
  }
  return true;
}

/**
 * @brief Seats a bot in each seat that needs one, if a client slot is free for it: where a human left in the air, or,
 * where the flight took off without it, on the field, once there is a place for it there, as Flight_Fit finds it.
 * @details Only a seat taken in the air is announced. A human who leaves while dead has no aircraft to hand over, so
 * their seat is filled on the field, and without a message, as bots come and go without one.
 */
static void Flight_Refill(GameInfoFlight *flight) {

  // a bot that spawns on its field, as one does that the flight took off without, waits for a place there to clear
  bool want[G_MAX_FLIGHT_CREWS] = { false };
  bool field = false;

  for (int32_t i = 0; i < flight->count; i++) {
    want[i] = flight->refill[i] && !flight->takeOver[i];
    field |= want[i];
  }

  bool fits[G_MAX_FLIGHT_CREWS] = { false };
  if (field) {
    Flight_Fit(flight, want, true, fits);
  }

  for (int32_t i = 0; i < flight->count; i++) {
    if (!flight->refill[i] || (want[i] && !fits[i])) {
      continue;
    }

    GameClient *cl = NULL;
    for (int32_t j = 0; j < sv_maxClients->integer && !cl; j++) {
      if (!ge.clients[j]->inUse) {
        cl = ge.clients[j];
      }
    }

    if (cl) {
      Flight_Seat(flight, i, cl);

      if (!want[i]) {
        gi.BroadcastPrint(PRINT_HIGH, "A bot takes the seat of a pilot who left %s\n", flight->name);
      }
    }
  }
}

/**
 * @brief Each frame, for a flight in the air: leaves the crews that disconnect, sends those that are home on
 * to land, and ends the sortie when none are left in the air, or takes the leader on along its route.
 */
static void Flight_Run(GameInfoFlight *flight) {

  bool airborne = false;

  for (int32_t i = 0; i < flight->count; i++) {
    GameClient *cl = flight->crews[i];
    if (!cl) {
      continue;
    }

    // a bot that is home flies on to land at a friendly field, and its flight ends its sortie once it has, or at
    // once if there is none; one shot down on the way does not fly again before then
    if (flight->home[i]) {
      if (cl->inUse && cl->ai) {
        if (!cl->entity || cl->entity->dead) {
          cl->forceRespawnTime = 0;
        } else if (!Flight_IsAirship(flight) && G_IsFlying(cl) && G_Ai_LandHome(cl)) {
          airborne = true;
        }
      }
      continue;
    }

    // a crew that disconnects leaves the flight
    if (!cl->inUse) {
      flight->home[i] = true;
      continue;
    }

    // a crew that is shot down waits for its pilot to respawn at the aerodrome, as a player does, and the
    // flight goes on without it meanwhile. Each time it goes down is a progress of the enemy's toward the
    // flight's objective, if it names one: the enemy is who it is most likely to be shot down by, so a crew
    // lost otherwise also counts for them
    if (!cl->entity || cl->entity->dead) {
      if (!flight->down[i]) {
        flight->down[i] = true;
        flight->lostUntil[i] = gameLevel.time + G_FLIGHT_FALL_MILLIS;

        if (*flight->objective && flight->aerodrome->team && gameLevel.teams) {
          const GameTeam *enemy = &gameTeamList[flight->aerodrome->team->id == TEAM_RED ? TEAM_BLUE : TEAM_RED];
          G_Objective_Event(flight->objective, enemy, NULL);
        }
      }

      // an airship brought down, or a crew of a single life, is lost, and no other takes its place: the sortie
      // waits for it to fall
      if (Flight_IsAirship(flight) || flight->singleLife) {
        cl->forceRespawnTime = 0;

        if (gameLevel.time >= flight->lostUntil[i]) {
          flight->home[i] = true;
        } else {
          airborne = true;
        }
        continue;
      }

      gameAircraft[cl->ps.client].respawn = true;
      airborne = true;
      continue;
    }

    flight->down[i] = false;
    airborne = true;
  }

  if (!airborne) {
    for (int32_t i = 0; i < flight->count; i++) {
      GameClient *cl = flight->crews[i];
      if (cl && cl->inUse && cl->ai) {
        gi.Cbuf(va("kick %d\n", cl->ps.client));
      }
    }

    gi.BroadcastPrint(PRINT_HIGH, "%s ends its sortie\n", flight->name);

    if (flight->respawn < 0) {
      flight->state = G_FLIGHT_DONE;
    } else {
      flight->state = G_FLIGHT_WAITING;
      flight->launchTime = gameLevel.time + (uint32_t) flight->respawn * 1000;
    }
    return;
  }

  // a free flight has no route to take on, or home to go to: its crews hunt, and fly until they leave
  if (flight->free) {
    return;
  }

  const GameClient *leader = G_Flight_Leader(flight);
  if (!leader) {
    return;
  }

  // on its way home, the flight is home when its leader is over its aerodrome, or at once if it is only
  // passing by, and each crew is struck off
  if (flight->waypoint < 0) {
    const Vec3 home = Flight_Middle(flight);
    if (flight->passing || Vec2_Distance(Vec3_XY(leader->entity->s.origin), Vec3_XY(home)) < G_FLIGHT_HOME_RANGE) {
      for (int32_t i = 0; i < flight->count; i++) {
        if (flight->crews[i] && !flight->home[i]) {
          G_Flight_Home(flight, flight->crews[i]);
        }
      }
    }
    return;
  }

  // at a waypoint, the flight circles for its wait, or until its leader has bombed it, and then goes on
  const GameWaypoint *waypoint = &gameScenario.waypoints[flight->waypoint];
  const float distance = Vec2_Distance(Vec3_XY(leader->entity->s.origin), Vec3_XY(waypoint->origin));

  if (distance < Maxf(G_FLIGHT_REACH, waypoint->radius)) {
    if (!flight->waitUntil) {
      const uint32_t wait = waypoint->flags & G_WAYPOINT_BOMB ? (waypoint->wait ?: G_FLIGHT_BOMB_MILLIS) : waypoint->wait;
      flight->waitUntil = gameLevel.time + wait;
    }

    const bool bombed = waypoint->flags & G_WAYPOINT_BOMB && leader->inventory[AMMO_BOMBS] == 0;
    if (gameLevel.time >= flight->waitUntil || (bombed && !(waypoint->flags & G_WAYPOINT_SPOT))) {
      G_Flight_Advance(flight);
    }
  }
}

/**
 * @see g_aces.h
 */
bool G_Flight_Claim(GameClient *cl, int32_t client) {

  if (G_MissionTeam() || !gameLevel.teams || !cl->persistent.team ||
      (cl->entity && !cl->entity->dead && !cl->persistent.spectator)) {
    return false;
  }

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    GameInfoFlight *flight = &gameScenario.flights[i];

    if (flight->aerodrome->team != cl->persistent.team || Flight_IsAirship(flight)) {
      continue;
    }

    for (int32_t j = 0; j < flight->count; j++) {
      GameClient *bot = flight->crews[j];

      if (flight->state == G_FLIGHT_HOLDING && !bot && client < 0) {
        flight->takeOver[j] = false;
        gi.BroadcastPrint(PRINT_HIGH, "%s claims a seat in %s\n", cl->persistent.netName, flight->name);
      } else if (flight->state == G_FLIGHT_FLYING && bot && Flight_Claimable(flight, j) && (client < 0 || bot->ps.client == client)) {

        // a bot's plane in the air is taken over where it flies, and its pilot leaves it
        Flight_Pose(flight, j, bot);
        gi.Cbuf(va("kick %d\n", bot->ps.client));
        gi.BroadcastPrint(PRINT_HIGH, "%s takes over a plane of %s\n", cl->persistent.netName, flight->name);
      } else {
        continue;
      }

      flight->crews[j] = cl;
      flight->home[j] = false;
      flight->down[j] = false;
      flight->refill[j] = false;

      // their pilot spawns into the seat: a spectator joins, and a dead pilot respawns, as the menu does
      if (cl->persistent.spectator) {
        cl->persistent.spectator = false;
        G_ClientRespawn(cl, true);
      } else {
        gameAircraft[cl->ps.client].respawn = true;
      }
      return true;
    }
  }

  return false;
}

/**
 * @see g_aces.h
 */
bool G_Flight_Release(GameClient *cl) {

  if (cl->ai || !cl->entity || cl->entity->dead) {
    return false;
  }

  // G_Flight answers for a bot, which the flight steers: a human is found in the crews
  GameInfoFlight *flight = NULL;
  int32_t place = -1;
  for (int32_t i = 0; i < gameScenario.numFlights && place == -1; i++) {
    flight = &gameScenario.flights[i];
    place = G_Flight_Crew(flight, cl);
  }

  if (place == -1 || flight->state != G_FLIGHT_FLYING || flight->home[place]) {
    return false;
  }

  // the flight takes the seat up again, with a bot that drops in where the human flew
  Flight_Pose(flight, place, cl);
  flight->crews[place] = NULL;
  flight->refill[place] = true;

  G_ClientSpectate(cl, false);
  gi.BroadcastPrint(PRINT_HIGH, "%s hands a plane back to %s\n", cl->persistent.netName, flight->name);
  return true;
}

/**
 * @see g_aces.h
 */
bool G_Flight_TakeOver(const GameClient *cl, GameClientSpawn *spawn) {

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    GameInfoFlight *flight = &gameScenario.flights[i];

    for (int32_t j = 0; j < flight->count; j++) {
      if (flight->crews[j] == cl && flight->takeOver[j]) {
        flight->takeOver[j] = false;
        spawn->origin = flight->poseOrigin[j];
        spawn->angles = flight->poseAngles[j];
        return true;
      }
    }
  }

  return false;
}

/**
 * @see g_aces.h
 */
bool G_Flight_ComesIn(const GameClient *cl, GameClientSpawn *spawn) {

  const GameInfoFlight *flight = G_Flight(cl);
  if (!flight || !flight->passing || flight->route < 0) {
    return false;
  }

  const GameWaypoint *first = &gameScenario.waypoints[flight->route];
  spawn->origin = first->origin;

  if (first->next >= 0) {
    const Vec3 course = Vec3_Subtract(gameScenario.waypoints[first->next].origin, first->origin);
    spawn->angles = MakeVec3(0.f, Degrees(atan2f(course.y, course.x)), 0.f);
  }

  return true;
}

/**
 * @see g_aces.h
 */
int32_t G_Flight_ReservedClients(void) {

  int32_t reserved = 0;

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    const GameInfoFlight *flight = &gameScenario.flights[i];

    const bool due = (flight->state == G_FLIGHT_WAITING && flight->launchTime <= gameLevel.time + G_FLIGHT_RESERVE_MILLIS) ||
                     flight->state == G_FLIGHT_HOLDING;
    if (!due) {
      continue;
    }

    for (int32_t j = 0; j < flight->count; j++) {
      reserved += Flight_Held(flight, j) ? 0 : 1;
    }
  }

  return reserved;
}

/**
 * @see g_aces.h
 */
void G_RunFlights(void) {

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    GameInfoFlight *flight = &gameScenario.flights[i];

    if (flight->state == G_FLIGHT_WAITING && gameLevel.time >= flight->launchTime) {
      // a flight in the air takes off at once, as does one that passes by, and every flight of a practice game,
      // which has no other human to hold its field for
      if (flight->aerodrome->air || flight->passing || gameLevel.practice) {
        if (!Flight_TakeOff(flight)) {
          flight->launchTime = gameLevel.time + G_FLIGHT_RETRY_MILLIS;
        }
      } else {
        flight->state = G_FLIGHT_HOLDING;
        flight->holdUntil = gameLevel.time + G_FLIGHT_HOLD_MILLIS;
      }
    } else if (flight->state == G_FLIGHT_HOLDING && gameLevel.time >= flight->holdUntil) {
      if (!Flight_TakeOff(flight)) {
        flight->holdUntil = gameLevel.time + G_FLIGHT_RETRY_MILLIS;
      }
    } else if (flight->state == G_FLIGHT_FLYING) {
      Flight_Refill(flight);
      Flight_Run(flight);
    }
  }

  Flight_Publish();
}

/**
 * @see g_aces.h
 */
void G_Flight_ClientWillDisconnect(const GameClient *cl) {

  for (int32_t i = 0; i < gameScenario.numFlights; i++) {
    GameInfoFlight *flight = &gameScenario.flights[i];

    for (int32_t j = 0; j < flight->count; j++) {
      if (flight->crews[j] == cl) {

        // a human who flies a seat in the air leaves it to a bot at once, which drops in where they flew
        flight->refill[j] = !cl->ai && flight->state == G_FLIGHT_FLYING;
        if (flight->refill[j]) {
          Flight_Pose(flight, j, cl);
        }

        flight->crews[j] = NULL;
        flight->home[j] = false;
        flight->down[j] = false;
      }
    }
  }
}

/**
 * @see g_aces.h
 */
bool G_Flight_Leg(const GameClient *cl, Vec3 *point, float *altitude, bool *bomb) {

  const GameInfoFlight *flight = G_Flight(cl);
  if (!flight || flight->free || flight->state != G_FLIGHT_FLYING || G_Flight_Leader(flight) != cl) {
    return false;
  }

  *bomb = false;

  // on its way home, the leader flies to the middle of its aerodrome, high above it
  if (flight->waypoint < 0) {
    const Vec3 middle = Flight_Middle(flight);
    *point = middle;
    *altitude = middle.z + G_FLIGHT_HOME_HEIGHT;
    return true;
  }

  const GameWaypoint *waypoint = &gameScenario.waypoints[flight->waypoint];
  *point = waypoint->origin;
  *altitude = waypoint->origin.z;

  // once it is there, the leader circles the waypoint, its course a circle about it, for its wait
  if (flight->waitUntil) {
    const float angle = .1f * (float) gameLevel.time / 1000.f;
    point->x += G_FLIGHT_CIRCLE_RADIUS * cosf(angle);
    point->y += G_FLIGHT_CIRCLE_RADIUS * sinf(angle);
  }

  // and over a bombing waypoint, it releases a bomb while it is within the waypoint's radius of it
  const float distance = Vec2_Distance(Vec3_XY(cl->entity->s.origin), Vec3_XY(waypoint->origin));
  *bomb = (waypoint->flags & G_WAYPOINT_BOMB) && distance < waypoint->radius && cl->inventory[AMMO_BOMBS] > 0 &&
    gameAircraft[cl->ps.client].bombTime <= gameLevel.time;

  return true;
}

/**
 * @brief `FsEnumerator` that gathers the names of a team's tracks, each its path below `music/`.
 */
static void G_LevelMusic_enumerate(const char *path, void *data) {

  char name[MAX_QPATH];
  StripExtension(path + Str_Length("music/"), name, sizeof(name));

  $((Vector *) data, add, name);
}

/**
 * @see g_aces.h
 */
void G_LevelMusic(void) {

  if (*gameLevel.music) {
    return;
  }

  const char *patterns[] = { "music/" GAME_ENTENTE_MUSIC "*.ogg", "music/" GAME_CENTRAL_MUSIC "*.ogg" };
  Vector *tracks[lengthof(patterns)];

  for (size_t i = 0; i < lengthof(patterns); i++) {
    tracks[i] = $(alloc(Vector), initWithSize, MAX_QPATH);
    gi.EnumerateFiles(patterns[i], G_LevelMusic_enumerate, tracks[i]);
  }

  // the teams' turn about, for a spectator, who hears both
  int32_t next = 0;
  for (int32_t i = 0; i < MAX_MUSICS; i++) {

    Vector *team = tracks[i % lengthof(tracks)];
    if (team->count) {
      const size_t pick = RandomRangei(0, (int32_t) team->count);

      gi.SetConfigString(CS_MUSICS + next++, VectorElement(team, char, pick * MAX_QPATH));
      $(team, removeAt, pick);
    }
  }

  for (size_t i = 0; i < lengthof(tracks); i++) {
    release(tracks[i]);
  }
}
