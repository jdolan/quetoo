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
 * @brief Tests of the scripted flights, their crews, the players who join them, and the airships.
 */

static void Test_Cbuf(const char *text) {
}

/**
 * @brief A func_cap is a cylinder about its origin, its radius across the ground and half its height
 * above and below; with no keys, 1 km across and 1 km tall, scoring 5 a minute.
 */
/**
 * @brief A scripted flight's route, as its entities spawn: a flight takes off from bertangles, flies a spotting
 * waypoint, then bombs one, and goes home. The entities are read, and the route resolved as the level configures.
 */
static void Test_FlightLevelOfCount(const char *aircraft, const char *keys, int32_t count) {

  gameLevel.time = 1000;

  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  gameNumAerodromes = 1;
  Str_Copy(gameAerodromes[0].name, "Bertangles", sizeof(gameAerodromes[0].name));
  static GameEntity field;
  memset(&field, 0, sizeof(field));
  field.s.origin = MakeVec3(1000.f, 2000.f, 0.f);
  gameAerodromes[0].entity = &field;

  memset(&gameScenario, 0, sizeof(gameScenario));
  gi.SetConfigString = Test_SetConfigString;

  List *defs = Entity_LoadAll(va(
    "{\n\"classname\" \"info_waypoint\"\n\"targetname\" \"spot\"\n\"target\" \"bomb\"\n\"origin\" \"0 0 1500\"\n"
    "\"spawnflags\" \"2\"\n\"wait\" \"4\"\n\"points\" \"7\"\n}\n"
    "{\n\"classname\" \"info_waypoint\"\n\"targetname\" \"bomb\"\n\"origin\" \"500 0 1500\"\n\"spawnflags\" \"1\"\n\"radius\" \"100\"\n}\n"
    "{\n\"classname\" \"info_flight\"\n\"name\" \"the Gotha raid\"\n\"aerodrome\" \"bertangles\"\n\"target\" \"spot\"\n"
    "\"aircraft\" \"%s\"\n\"count\" \"%d\"\n\"delay\" \"30\"\n\"respawn\" \"-1\"\n%s}\n", aircraft, count, keys));

  static GameEntity ents[8];
  int32_t n = 0;

  for (const ListNode *node = defs->head; node; node = node->next) {
    const Entity *def = node->element;

    GameEntity *ent = &ents[n++];
    memset(ent, 0, sizeof(*ent));
    ent->def = def;
    ent->classname = Entity_Value(def, "classname")->string;
    ent->s.origin = Entity_Value(def, "origin")->vec3;

    if (!Str_Compare(ent->classname, "info_waypoint")) {
      G_info_waypoint(ent);
    } else {
      G_info_flight(ent);
    }
  }

  G_InitFlights();
}

static void Test_FlightLevelOf(const char *aircraft, const char *keys) {
  Test_FlightLevelOfCount(aircraft, keys, 2);
}

/**
 * @brief A raid's flight of two bombers, which spots at its route's first waypoint and bombs at its second.
 */
static void Test_FlightLevel(void) {
  Test_FlightLevelOf("gotha-g5 handley-page-o400", "");
}

START_TEST(flight_parses_its_route)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();

    ck_assert_int_eq(gameScenario.numWaypoints, 2);
    ck_assert_int_eq(gameScenario.numFlights, 1);

    // the spotting waypoint chains to the bombing one, which goes home
    const GameWaypoint *spot = &gameScenario.waypoints[0];
    const GameWaypoint *bomb = &gameScenario.waypoints[1];
    ck_assert_int_eq(spot->next, 1);
    ck_assert_int_eq(bomb->next, -1);
    ck_assert_int_eq(spot->flags, G_WAYPOINT_SPOT);
    ck_assert_int_eq(spot->points, 7);
    ck_assert_int_eq(spot->wait, 4000);
    ck_assert_int_eq(bomb->flags, G_WAYPOINT_BOMB);
    ck_assert_float_eq(bomb->radius, 100.f);
    ck_assert_int_eq(bomb->points, 5);

    // the flight takes off from its aerodrome, by its name, at its route's first waypoint, after its delay
    const GameInfoFlight *flight = &gameScenario.flights[0];
    ck_assert(flight->aerodrome == &gameAerodromes[0]);
    ck_assert_int_eq(flight->route, 0);
    ck_assert_int_eq(flight->count, 2);
    ck_assert_int_eq(flight->state, G_FLIGHT_WAITING);
    ck_assert_int_eq(flight->launchTime, 1000 + 30000);
    ck_assert_int_eq(flight->respawn, -1);
  }
END_TEST

/**
 * @brief An airship is no one's choice: not a player's, in their userinfo or by a swap or a menu, which all ask
 * `Pm_AircraftAllowed`; not a bot's, whose roster and field offer none; and not any field's. A flight that names it
 * flies it.
 */
START_TEST(airship_is_flown_by_a_flight_alone)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    const int32_t zeppelin = Pm_AircraftIndex("zeppelin-l30");
    ck_assert(Pm_Aircraft(zeppelin)->airship);

    ck_assert(!Pm_AircraftAllowed(zeppelin, TEAM_RED));
    ck_assert(!Pm_AircraftAllowed(zeppelin, TEAM_BLUE));
    ck_assert(!Pm_AircraftAllowed(zeppelin, TEAM_NONE));

    // a field that keeps all, and one that names it, still offer it to none
    Str_Copy(gameAerodromes[0].aircraft, "all", sizeof(gameAerodromes[0].aircraft));
    ck_assert(!G_AircraftOffered(NULL, zeppelin));
    Str_Copy(gameAerodromes[0].aircraft, "zeppelin-l30", sizeof(gameAerodromes[0].aircraft));
    ck_assert(!G_AircraftOffered(NULL, zeppelin));

    // a player, or a bot, who asks for it is given another
    struct GameAi bot;
    GameClient *cl = Test_Client(0, "aircraft", "zeppelin-l30/default");
    ck_assert_int_ne(zeppelin, G_SpawnAircraft(cl, NULL));
    ck_assert_int_ne(zeppelin, G_SpawnAircraft(cl, &gameAerodromes[0]));
    cl->ai = &bot;
    ck_assert_int_ne(zeppelin, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // but a crew of a flight that names it flies it, from a field that keeps others
    Str_Copy(gameAerodromes[0].aircraft, "all", sizeof(gameAerodromes[0].aircraft));
    Test_FlightLevel();

    GameInfoFlight *flight = &gameScenario.flights[0];
    Str_Copy(flight->aircraft, "zeppelin-l30", sizeof(flight->aircraft));
    flight->crews[0] = cl;

    ck_assert_int_eq(zeppelin, G_SpawnAircraft(cl, &gameAerodromes[0]));
  }
END_TEST

/**
 * @brief The population's top-up leaves free the client slots that a flight about to take off needs for its
 * bots: none while the flight is far off, the bots of its crew within 30 seconds of it, and while it holds at
 * its field; a seat that a human holds needs none.
 */
START_TEST(flight_reserves_its_crews_slots)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];

    // it takes off at 31,000: at 1,000 that is 30 seconds off, and the two bots of its crew are held for
    ck_assert_int_eq(2, G_Flight_ReservedClients());

    gameLevel.time = 0;
    ck_assert_int_eq(0, G_Flight_ReservedClients());

    gameLevel.time = 1000;
    flight->state = G_FLIGHT_HOLDING;
    ck_assert_int_eq(2, G_Flight_ReservedClients());

    // a human flies a seat of it, and needs no bot
    static GameClient human;
    memset(&human, 0, sizeof(human));
    flight->crews[0] = &human;
    ck_assert_int_eq(1, G_Flight_ReservedClients());

    // in the air, or done, it holds none
    flight->state = G_FLIGHT_FLYING;
    ck_assert_int_eq(0, G_Flight_ReservedClients());
    flight->state = G_FLIGHT_DONE;
    ck_assert_int_eq(0, G_Flight_ReservedClients());
  }
END_TEST

/**
 * @brief A crew of a scripted flight with no forward guns breaks away from an enemy on its tail, and then
 * flies its route again; a bomber with its bombs aboard holds its course.
 */
START_TEST(flight_crew_evades_an_attacker)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];

    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    ck_assert_int_eq(Pm_Aircraft(gotha)->numGuns, 0);

    int32_t fighter = 0;
    while (Pm_Aircraft(fighter)->numGuns == 0) {
      fighter++;
    }

    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(0.f, 0.f, 1000.f));
    static GameAi crewAi;
    testClients[0].ai = &crewAi;
    testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    p->origin = MakeVec3(0.f, 5000.f, 0.f); // where its flight began, to its north
    flight->crews[0] = &testClients[0];
    flight->state = G_FLIGHT_FLYING;

    // the enemy is astern, its nose on it, where the rear gunner sees it
    for (int32_t i = 0; i < Pm_Aircraft(gotha)->numMounts; i++) {
      gameAircraft[0].gunners[i].health = PM_GUNNER_HEALTH;
    }
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(-300.f, 0.f, 1000.f));
    testClients[1].ps.pmState.viewAngles = Vec3_Zero();

    testClients[0].inventory[AMMO_BOMBS] = 10;
    ck_assert(!G_Ai_UpdateEvade(&testClients[0], p, 0.f));

    testClients[0].inventory[AMMO_BOMBS] = 0;
    ck_assert(G_Ai_UpdateEvade(&testClients[0], p, 0.f));
    ck_assert_float_gt(p->direction.y, .1f);

    // the enemy gone, it breaks away a little longer, and then flies on
    testClients[1].entity->s.origin = MakeVec3(0.f, 8000.f, 1000.f);
    gameLevel.time += 10000;
    ck_assert(!G_Ai_UpdateEvade(&testClients[0], p, 0.f));
  }
END_TEST

/**
 * @brief A flight with no `target` flies free, as a sortie's do: it has no route, so it is not dropped for lacking
 * one; its crews have no leader to fly on or route to fly, and the flight does not go home when they are over their
 * field, as it takes off.
 */
START_TEST(flight_without_a_target_flies_free)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;
    gi.SetConfigString = Test_SetConfigString;

    gameLevel.time = 1000;

    memset(gameAerodromes, 0, sizeof(gameAerodromes));
    gameNumAerodromes = 1;
    Str_Copy(gameAerodromes[0].name, "Bertangles", sizeof(gameAerodromes[0].name));
    static GameEntity field;
    memset(&field, 0, sizeof(field));
    field.s.origin = MakeVec3(1000.f, 2000.f, 0.f);
    gameAerodromes[0].entity = &field;

    memset(&gameScenario, 0, sizeof(gameScenario));

    List *defs = Entity_LoadAll("{\n\"classname\" \"info_flight\"\n\"name\" \"Flight A\"\n\"aerodrome\" \"Bertangles\"\n"
                                "\"aircraft\" \"spad-s13\"\n\"count\" \"2\"\n\"delay\" \"0\"\n}\n");

    static GameEntity ent;
    memset(&ent, 0, sizeof(ent));
    ent.def = defs->head->element;
    ent.classname = Entity_Value(ent.def, "classname")->string;
    G_info_flight(&ent);
    G_InitFlights();

    ck_assert_int_eq(gameScenario.numFlights, 1);
    GameInfoFlight *flight = &gameScenario.flights[0];
    ck_assert(flight->free);
    ck_assert_int_eq(flight->route, -1);
    ck_assert_int_eq(flight->state, G_FLIGHT_WAITING);

    // it flies once, unless it says otherwise
    ck_assert_int_eq(flight->respawn, -1);

    // in the air, its leader has no route, and it does not send its crews home over their field
    GameClient *leader = Test_Client(0, NULL, NULL);
    static GameAi crewAi;
    leader->ai = &crewAi;
    leader->entity->dead = false;
    leader->entity->s.origin = field.s.origin;
    flight->crews[0] = leader;
    flight->state = G_FLIGHT_FLYING;
    flight->waypoint = flight->route;

    Vec3 point;
    float altitude;
    bool bomb;
    ck_assert(!G_Flight_Leg(leader, &point, &altitude, &bomb));

    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert(!flight->home[0]);
  }
END_TEST

START_TEST(flight_flies_once_or_respawns)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];

    // a flight in the air whose crews are gone ends its sortie: with a respawn of -1, it flies once
    flight->state = G_FLIGHT_FLYING;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_DONE);

    // and one with a respawn relaunches that many seconds after the sortie
    Test_FlightLevel();
    flight = &gameScenario.flights[0];
    flight->respawn = 180;
    flight->state = G_FLIGHT_FLYING;
    gameLevel.time = 50000;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_WAITING);
    ck_assert_int_eq(flight->launchTime, 50000 + 180000);
  }
END_TEST

static int32_t testKicks;

static void Test_CountKicks(const char *text) {
  testKicks += !strncmp(text, "kick ", 5);
}

/**
 * @brief A flight that is home flies on to land at a friendly field, and ends its sortie once none of it is in the
 * air; a crew leaves as it lands. With no field to go to, the sortie ends at once.
 */
START_TEST(flight_lands_once_home)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_CountKicks;

    // a home crew's field is chosen within the map, whose bounds these give
    gi.Worldspawn = Test_NoWorldspawn;
    gi.Bsp = Test_NoBsp;

    for (int32_t field = 0; field < 2; field++) {
      Test_FlightLevel();
      GameInfoFlight *flight = &gameScenario.flights[0];

      GameEntity *aerodrome = gameAerodromes[0].entity;
      aerodrome->inUse = field;
      aerodrome->absBounds = MakeBox3(MakeVec3(800.f, 1900.f, 0.f), MakeVec3(1200.f, 2100.f, 10.f));

      const int32_t gotha = Pm_AircraftIndex("gotha-g5");
      GameAiPilot *a = Test_FlightBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(1000.f, 2000.f, 1000.f));
      GameAiPilot *b = Test_FlightBot(1, &gameTeamList[TEAM_RED], gotha, MakeVec3(3000.f, 2000.f, 1000.f));
      memset(a, 0, sizeof(*a));
      memset(b, 0, sizeof(*b));

      flight->crews[0] = &testClients[0];
      flight->crews[1] = &testClients[1];
      flight->state = G_FLIGHT_FLYING;
      G_Flight_Home(flight, &testClients[0]);
      G_Flight_Home(flight, &testClients[1]);

      gi.Trace = Test_TraceGround;

      testKicks = 0;
      G_RunFlights();

      if (!field) {
        ck_assert_int_eq(flight->state, G_FLIGHT_DONE);
        ck_assert_int_eq(testKicks, 2);
        continue;
      }

      ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
      ck_assert_int_eq(testKicks, 0);
      ck_assert_int_eq(a->landing, G_AI_LANDING_JOIN);
      ck_assert_int_eq(b->landing, G_AI_LANDING_JOIN);

      // shot down on its way, one asks for no other aeroplane, where a crew not home would
      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      testClients[1].entity->dead = true;
      gameLevel.frameNum = 1;
      G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
      ck_assert_int_eq(cmd.buttons & BUTTON_ATTACK, 0);
      testClients[1].entity->dead = false;

      // one comes to rest, and leaves, while the other is still on its way down
      ck_assert(G_Flight_Landed(&testClients[0]));
      ck_assert_ptr_null(flight->crews[0]);
      ck_assert_int_eq(testKicks, 1);
      G_RunFlights();
      ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);

      // the other is shot down on the way, and the sortie ends
      testClients[1].entity->dead = true;
      G_RunFlights();
      ck_assert_int_eq(flight->state, G_FLIGHT_DONE);
      ck_assert_int_eq(testKicks, 2);
    }

    testClients[0].ai = testClients[1].ai = NULL;
  }
END_TEST

/**
 * @brief A crew of a flight with a route and empty guns flies on while the route has work left: a waypoint to
 * observe, one to bomb with bombs for it, or what it has seen to take home; and once the route is flown, which
 * takes it home as it is. Else it goes home.
 */
START_TEST(flight_crew_with_empty_guns_finishes_its_work)
  {
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Worldspawn = Test_NoWorldspawn;
    gi.Bsp = Test_NoBsp;

    // the route observes at its first waypoint, and bombs at its second, which is its last
    const struct {
      int32_t at, bombs, spotted;
      bool flies;
    } cases[] = {
      { 0, 4, 0, true },
      { 0, 0, 0, true },
      { 1, 4, 0, true },
      { 1, 0, 0, false },
      { 1, 0, 7, true },
      { -1, 0, 0, true },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      gi.EntityValue = Entity_Value;
      Test_FlightLevel();
      GameInfoFlight *flight = &gameScenario.flights[0];
      ck_assert_int_eq(flight->route, 0);
      ck_assert_int_eq(gameScenario.waypoints[0].flags, G_WAYPOINT_SPOT);
      ck_assert_int_eq(gameScenario.waypoints[1].flags, G_WAYPOINT_BOMB);
      gi.EntityValue = Test_ChartBounds;

      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Pm_AircraftIndex("raf-se5a"), MakeVec3(-1500.f, 0.f, 1000.f));
      memset(p, 0, sizeof(*p));
      Test_Heading(0, p);
      testClients[0].inventory[AMMO_BULLETS] = 0;
      testClients[0].inventory[AMMO_BOMBS] = cases[c].bombs;

      flight->crews[0] = &testClients[0];
      flight->state = G_FLIGHT_FLYING;
      flight->spotted = cases[c].spotted;
      flight->waypoint = cases[c].at == 0 ? flight->route :
        cases[c].at == 1 ? gameScenario.waypoints[flight->route].next : -1;

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time = 10000;
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

      ck_assert_msg((p->landing == G_AI_LANDING_NONE) == cases[c].flies, "case %d: landing %d", (int32_t) c, p->landing);
    }

    testClients[0].ai = NULL;
  }
END_TEST

START_TEST(flight_respawns_a_crew_shot_down)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];
    GameClient *crew = Test_Client(0, NULL, NULL);
    crew->entity->dead = false;

    flight->crews[0] = crew;
    flight->home[0] = false;
    flight->down[0] = false;
    flight->state = G_FLIGHT_FLYING;
    flight->waypoint = 0;

    // shot down, the crew stays in the flight, and its pilot is set to respawn, as a player's is
    crew->entity->dead = true;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert(flight->crews[0] == crew);
    ck_assert(!flight->home[0]);
    ck_assert(flight->down[0]);
    ck_assert(gameAircraft[crew->ps.client].respawn);

    // and once it has respawned, it is no longer down, and goes on in the flight
    crew->entity->dead = false;
    G_RunFlights();
    ck_assert(!flight->down[0]);
    ck_assert(flight->crews[0] == crew);
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
  }
END_TEST

/**
 * @brief A crew of a flight of a single life, shot down, does not fly again: its pilot is not set to respawn, and
 * the sortie ends once the wreck has had time to fall.
 */
START_TEST(flight_of_a_single_life_does_not_respawn)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->singleLife = true;

    GameClient *crew = Test_Client(0, NULL, NULL);
    crew->entity->dead = false;
    gameAircraft[crew->ps.client].respawn = false;

    flight->crews[0] = crew;
    flight->state = G_FLIGHT_FLYING;
    flight->waypoint = 0;

    crew->entity->dead = true;
    G_RunFlights();
    ck_assert(flight->down[0]);
    ck_assert(!gameAircraft[crew->ps.client].respawn);
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);

    // another crew goes down after it, which has its own time to fall
    GameClient *second = Test_Client(1, NULL, NULL);
    second->entity->dead = true;
    flight->crews[1] = second;
    gameLevel.time += 1000;
    G_RunFlights();
    ck_assert_uint_eq(flight->lostUntil[1], flight->lostUntil[0] + 1000);

    gameLevel.time = flight->lostUntil[0];
    G_RunFlights();
    ck_assert(flight->home[0]);
    ck_assert(!flight->home[1]);
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);

    // both wrecks have fallen: the sortie is over, and this one flies only once
    gameLevel.time = flight->lostUntil[1];
    G_RunFlights();
    ck_assert(flight->home[1]);
    ck_assert_int_eq(flight->state, G_FLIGHT_DONE);
  }
END_TEST

/**
 * @brief An airship's flight scores its bombs: the points of each bombing waypoint that one of them falls within, the
 * once each sortie. An aeroplane's bombs score nothing this way.
 */
START_TEST(airship_flight_scores_its_bombs_once)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    gameLevel.teams = true;
    GameInfoFlight *flight = &gameScenario.flights[0];

    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->persistent.team = &gameTeamList[TEAM_BLUE];
    cl->persistent.objectives = 0;
    gameTeamList[TEAM_BLUE].objectives = 0;
    static GameAi bot;
    cl->ai = &bot;
    flight->crews[0] = cl;

    // a Gotha's bomb on the bombing waypoint
    G_Flight_Bombed(cl->entity, MakeVec3(500.f, 0.f, 0.f));
    ck_assert_int_eq(cl->persistent.objectives, 0);

    Str_Copy(flight->aircraft, "zeppelin-l30", sizeof(flight->aircraft));

    // a bomb that falls wide of it scores nothing
    G_Flight_Bombed(cl->entity, MakeVec3(900.f, 0.f, 0.f));
    ck_assert_int_eq(cl->persistent.objectives, 0);

    G_Flight_Bombed(cl->entity, MakeVec3(550.f, 0.f, 0.f));
    ck_assert_int_eq(cl->persistent.objectives, 5);
    ck_assert_int_eq(gameTeamList[TEAM_BLUE].objectives, 5);

    // and the rest of the stick no more
    G_Flight_Bombed(cl->entity, MakeVec3(480.f, 0.f, 0.f));
    ck_assert_int_eq(cl->persistent.objectives, 5);
  }
END_TEST

/**
 * @brief An airship that only passes by comes in at its route's first waypoint, heading along the route, and leaves
 * at its last, and no bot of the other team hunts it, nor one of its own escorts it. A flight of aeroplanes does not
 * pass by.
 */
START_TEST(airship_passing_by_comes_and_goes)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;
    gi.Worldspawn = Test_NoWorldspawn;
    gi.Bsp = Test_NoBsp;

    Test_FlightLevelOf("gotha-g5", "\"passing\" \"1\"\n");
    ck_assert(!gameScenario.flights[0].passing);

    Test_FlightLevelOf("zeppelin-l30", "\"passing\" \"1\"\n");
    GameInfoFlight *flight = &gameScenario.flights[0];
    ck_assert(flight->passing);
    flight->count = 1;
    gameLevel.teams = true;
    gameAerodromes[0].team = &gameTeamList[TEAM_BLUE];

    // from a field on the ground, it does not hold for humans to claim its seats
    sv_maxClients->integer = TEST_CLIENTS;
    testFlightCrewsAdded = 0;
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 1);

    gi.EntityValue = Test_ChartBounds;
    const int32_t fighter = Test_ArmedAircraft();
    Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Pm_AircraftIndex("zeppelin-l30"), MakeVec3(100.f, 0.f, 1500.f));
    GameAiPilot *enemy = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-100.f, 0.f, 1500.f));
    GameAiPilot *friendly = Test_FlightBot(2, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(100.f, 200.f, 1500.f));
    flight->crews[0] = &testClients[0];
    flight->state = G_FLIGHT_FLYING;

    GameClientSpawn spawn = { .angles = { .y = 90.f } };
    ck_assert(G_Flight_ComesIn(&testClients[0], &spawn));
    ck_assert_float_eq(spawn.origin.x, 0.f);
    ck_assert_float_eq(spawn.origin.z, 1500.f);
    ck_assert_float_eq_tol(spawn.angles.y, 0.f, .01f);
    ck_assert(!G_Flight_ComesIn(&testClients[1], &spawn));

    ck_assert_ptr_ne(G_Ai_SelectTarget(&testClients[1], enemy), testClients[0].entity);
    G_Ai_UpdateEscort(&testClients[2], friendly);
    ck_assert_int_eq(friendly->escort, 0);

    // one that does not pass by is hunted
    flight->passing = false;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[1], enemy), testClients[0].entity);
    flight->passing = true;

    // and past its last waypoint, wherever it is, it is home, and its sortie ends
    flight->waypoint = -1;
    G_RunFlights();
    ck_assert(flight->home[0]);
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_DONE);

    testClients[0].ai = testClients[1].ai = testClients[2].ai = NULL;
  }
END_TEST

/**
 * @brief An airship that is brought down is lost: no seat in it is claimed, its crew does not respawn into it, and its
 * sortie ends once it has had time to fall.
 */
START_TEST(airship_shot_down_is_not_replaced)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    gameLevel.teams = true;
    gameAerodromes[0].team = &gameTeamList[TEAM_RED];

    GameInfoFlight *flight = &gameScenario.flights[0];
    Str_Copy(flight->aircraft, "zeppelin-l30", sizeof(flight->aircraft));
    flight->count = 1;
    flight->respawn = 300;

    // no player may take its seat
    flight->state = G_FLIGHT_HOLDING;
    GameClient *human = Test_Client(1, NULL, NULL);
    human->persistent.team = &gameTeamList[TEAM_RED];
    human->entity->dead = true;
    ck_assert(!G_Flight_Claim(human, -1));

    GameClient *crew = Test_Client(0, NULL, NULL);
    crew->entity->dead = true;
    gameAircraft[0].respawn = false;
    flight->crews[0] = crew;
    flight->home[0] = flight->down[0] = false;
    flight->state = G_FLIGHT_FLYING;

    gameLevel.time = 5000;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert(!gameAircraft[0].respawn);

    gameLevel.time += 150000;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_WAITING);
    ck_assert_int_eq(flight->launchTime, 155000 + 300000);
  }
END_TEST

/**
 * @brief The pilot who sets an airship of the enemy's alight scores for it, as its back breaks; one who sets their own
 * team's alight does not.
 */
START_TEST(airship_brought_down_scores_its_arsonist)
  {
    gi.BroadcastPrint = Test_BroadcastPrint;
    gameLevel.teams = true;

    for (int32_t own = 0; own < 2; own++) {
      GameClient *ship = Test_Client(0, NULL, NULL);
      GameClient *arsonist = Test_Client(1, NULL, NULL);
      ship->persistent.team = &gameTeamList[TEAM_BLUE];
      arsonist->persistent.team = &gameTeamList[own ? TEAM_BLUE : TEAM_RED];
      arsonist->persistent.objectives = 0;
      ship->entity->health = 100;
      ship->entity->dead = false;

      GameAircraftState *s = &gameAircraft[0];
      memset(s, 0, sizeof(*s));
      s->index = Pm_AircraftIndex("zeppelin-l30");
      for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {
        s->hull.burnt[i] = 1.f;
      }
      s->arsonist = arsonist->entity;

      G_RunAirship(ship, s, .025f);
      ck_assert_int_eq(arsonist->persistent.objectives, own ? 0 : G_AIRSHIP_POINTS);
    }
  }
END_TEST

/**
 * @brief A bot holds its fire while a friendly airship's hull lies in its line of fire, far beyond its enemy though it
 * may be.
 */
START_TEST(bot_holds_its_fire_for_a_friendly_airship)
  {
    const int32_t armed = Test_ArmedAircraft();

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1000.f));
    Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(150.f, 0.f, 1000.f));
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    gameLevel.time = 100000;
    p->flying = p->departed = true;
    for (int32_t i = 0; i < 2; i++) {
      testClients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, testClients[1].entity);
    ck_assert(p->fire);

    // the airship broadside behind the enemy
    Test_FlightBot(2, &gameTeamList[TEAM_RED], Pm_AircraftIndex("zeppelin-l30"), MakeVec3(420.f, 0.f, 1000.f));
    testClients[2].angles = testClients[2].entity->s.angles = MakeVec3(0.f, 90.f, 0.f);
    testClients[2].ps.pmState.velocity = MakeVec3(0.f, 20.f, 0.f);

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, testClients[1].entity);
    ck_assert(!p->fire);
  }
END_TEST

/**
 * @brief A bot far below an enemy airship climbs in a circle about it, and does not make for the start of its pass.
 */
START_TEST(bot_climbs_wide_far_below_an_airship)
  {
    const int32_t armed = Test_ArmedAircraft();

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1000.f));
    Test_FlightBot(1, &gameTeamList[TEAM_BLUE], Pm_AircraftIndex("zeppelin-l30"), MakeVec3(900.f, 0.f, 1400.f));
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    gameLevel.time = 100000;
    p->flying = p->departed = true;
    // the bot flies off to one side, the way that the circle takes it, its nose still toward the airship
    testClients[0].ps.pmState.velocity = MakeVec3(25.f, -25.f, 0.f);
    testClients[1].ps.pmState.velocity = MakeVec3(20.f, 0.f, 0.f);
    for (int32_t i = 0; i < 2; i++) {
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, testClients[1].entity);
    ck_assert(!p->aiming);
    ck_assert(!p->fire);
    ck_assert_float_gt(p->direction.z, -.1f);
    ck_assert_float_gt(fabsf(p->direction.y), .5f);
  }
END_TEST

START_TEST(flight_holds_on_its_field_before_its_roll)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    sv_maxClients->integer = TEST_CLIENTS;
    testFlightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;

    // a flight on the ground holds on its field for a minute, so that humans may claim its seats
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_HOLDING);
    ck_assert_int_eq(flight->holdUntil, 61000);
    ck_assert_int_eq(testFlightCrewsAdded, 0);

    gameLevel.time = 60999;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_HOLDING);

    // and when the hold is over, its bots take the open seats, and it takes off
    gameLevel.time = 61000;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 2);
  }
END_TEST

/**
 * @brief A flight's crews are the pilots that it names, each in one seat.
 */
START_TEST(flight_names_a_pilot_to_each_seat)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    sv_maxClients->integer = TEST_CLIENTS;
    testFlightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    Str_Copy(flight->ai, "Wenzl Udet", sizeof(flight->ai));
    flight->state = G_FLIGHT_HOLDING;
    flight->holdUntil = 0;

    G_RunFlights();
    ck_assert_int_eq(testFlightCrewsAdded, 2);
    ck_assert_ptr_eq(testFlightCrewRoster[0], &testFlightRoster[0]);
    ck_assert_ptr_eq(testFlightCrewRoster[1], &testFlightRoster[1]);
  }
END_TEST

/**
 * @brief A group that a flight names crews the seats that the pilots named before it do not.
 */
START_TEST(flight_seats_a_group_after_its_pilots)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    sv_maxClients->integer = TEST_CLIENTS;
    testFlightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    Str_Copy(flight->ai, "Wenzl airmen", sizeof(flight->ai));
    flight->state = G_FLIGHT_HOLDING;
    flight->holdUntil = 0;

    G_RunFlights();
    ck_assert_int_eq(testFlightCrewsAdded, 2);
    ck_assert_ptr_eq(testFlightCrewRoster[0], &testFlightRoster[0]);
    ck_assert_ptr_eq(testFlightCrewRoster[1], &testFlightGroup[0]);
  }
END_TEST

START_TEST(flight_draws_its_crews_from_its_team)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    sv_maxClients->integer = TEST_CLIENTS;
    gameAerodromes[0].team = &gameTeamList[TEAM_BLUE];
    testFlightCrewTeam = NULL;
    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;

    G_RunFlights();
    gameLevel.time = 61000;
    G_RunFlights();

    // no pilot is named, so one of the aerodrome's team is drawn, not one of the team that is shortest
    ck_assert_ptr_eq(testFlightCrewTeam, &gameTeamList[TEAM_BLUE]);
  }
END_TEST

START_TEST(flight_human_claims_a_seat_while_it_holds)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    gameLevel.teams = true;
    gameAerodromes[0].team = &gameTeamList[TEAM_RED];
    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->state = G_FLIGHT_HOLDING;

    GameClient *first = Test_Client(0, NULL, NULL);
    first->persistent.team = &gameTeamList[TEAM_RED];
    first->entity->dead = true;

    // a dead pilot of the flight's team claims an open seat, and is set to respawn into it
    ck_assert(G_Flight_Claim(first, -1));
    ck_assert(flight->crews[0] == first);
    ck_assert(gameAircraft[first->ps.client].respawn);

    // a second claims the next seat; a third, with no seat left, does not
    GameClient *second = Test_Client(1, NULL, NULL);
    second->persistent.team = &gameTeamList[TEAM_RED];
    second->entity->dead = true;
    ck_assert(G_Flight_Claim(second, -1));
    ck_assert(flight->crews[1] == second);

    GameClient *third = Test_Client(2, NULL, NULL);
    third->persistent.team = &gameTeamList[TEAM_RED];
    third->entity->dead = true;
    ck_assert(!G_Flight_Claim(third, -1));

    // a living pilot, who is flying elsewhere, may not claim one
    GameClient *flying = Test_Client(3, NULL, NULL);
    flying->persistent.team = &gameTeamList[TEAM_RED];
    flying->entity->dead = false;
    ck_assert(!G_Flight_Claim(flying, -1));
  }
END_TEST

START_TEST(flight_keeps_a_human_in_a_held_seat)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    sv_maxClients->integer = TEST_CLIENTS;
    testFlightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    GameClient *human = Test_Client(0, NULL, NULL);
    flight->state = G_FLIGHT_HOLDING;
    flight->crews[0] = human;
    flight->holdUntil = 0;

    // the human's seat stays theirs at take-off, and only the open seat is given a bot
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert(flight->crews[0] == human);
    ck_assert_int_eq(testFlightCrewsAdded, 1);
  }
END_TEST

START_TEST(flight_refills_a_seat_a_human_leaves)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    sv_maxClients->integer = TEST_CLIENTS;
    testFlightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    GameClient *human = Test_Client(0, NULL, NULL);
    flight->state = G_FLIGHT_FLYING;
    flight->crews[0] = human;

    // a human who leaves in the air leaves their seat to a bot at once
    G_Flight_ClientWillDisconnect(human);
    ck_assert(flight->refill[0]);

    G_RunFlights();
    ck_assert(flight->crews[0] != NULL);
    ck_assert(flight->crews[0] != human);
    ck_assert(!flight->refill[0]);
    ck_assert_int_eq(testFlightCrewsAdded, 1);
  }
END_TEST

START_TEST(flight_human_takes_over_a_bot_in_the_air)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    gameLevel.teams = true;
    gameAerodromes[0].team = &gameTeamList[TEAM_RED];
    GameInfoFlight *flight = &gameScenario.flights[0];

    static GameAi botAi;
    GameClient *bot = Test_Client(0, NULL, NULL);
    bot->ai = &botAi;
    bot->entity->dead = false;
    bot->entity->s.origin = MakeVec3(100.f, 200.f, 1500.f);
    flight->state = G_FLIGHT_FLYING;
    flight->crews[0] = bot;

    GameClient *human = Test_Client(1, NULL, NULL);
    human->persistent.team = &gameTeamList[TEAM_RED];
    human->entity->dead = true;

    // the human takes the bot's seat, and spawns where it flew, in the air
    ck_assert(G_Flight_Claim(human, bot->ps.client));
    ck_assert(flight->crews[0] == human);
    ck_assert(flight->takeOver[0]);
    ck_assert_float_eq(flight->poseOrigin[0].z, 1500.f - PM_STEP_HEIGHT);

    GameClientSpawn spawn = { 0 };
    ck_assert(G_Flight_TakeOver(human, &spawn));
    ck_assert(Vec3_Equal(spawn.origin, flight->poseOrigin[0]));
    ck_assert(!flight->takeOver[0]);
    ck_assert(!G_Flight_TakeOver(human, &spawn));

    // and hands it back where it flies: a bot takes the seat up, and drops in there
    human->entity->dead = false;
    human->entity->s.origin = MakeVec3(300.f, 400.f, 1200.f);
    ck_assert(G_Flight_Release(human));
    ck_assert(flight->crews[0] == NULL);
    ck_assert(flight->refill[0]);
    ck_assert(flight->takeOver[0]);
    ck_assert_float_eq(flight->poseOrigin[0].x, 300.f);

    // a bot's plane that is down, or a human's, is not one to take over
    bot->entity->dead = true;
    flight->crews[0] = bot;
    flight->refill[0] = false;
    flight->takeOver[0] = false;
    GameClient *another = Test_Client(2, NULL, NULL);
    another->persistent.team = &gameTeamList[TEAM_RED];
    another->entity->dead = true;
    ck_assert(!G_Flight_Claim(another, -1));
  }
END_TEST

START_TEST(flight_publishes_the_planes_a_human_may_take)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];

    static GameAi botAi;
    GameClient *first = Test_Client(0, NULL, NULL);
    GameClient *second = Test_Client(1, NULL, NULL);
    first->ai = second->ai = &botAi;
    first->entity->dead = second->entity->dead = false;
    first->entity->s.origin = second->entity->s.origin = MakeVec3(0.f, 0.f, 1000.f);

    flight->state = G_FLIGHT_FLYING;
    flight->crews[0] = first;
    flight->crews[1] = second;
    flight->waypoint = 0;

    // each plane that a bot flies in the air is published, by its client's number
    G_RunFlights();
    ck_assert_str_eq(testFlightsString, "0 1");

    // one that is down is not
    second->entity->dead = true;
    G_RunFlights();
    ck_assert_str_eq(testFlightsString, "0");

    // nor one that a human has taken over
    first->ai = NULL;
    G_RunFlights();
    ck_assert_str_eq(testFlightsString, "");
  }
END_TEST

/**
 * @brief A flight has as many crews as it asks, up to eight, and no more.
 */
START_TEST(flight_flies_up_to_eight_crews)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevelOfCount("sopwith-camel", "", 8);
    ck_assert_int_eq(gameScenario.flights[0].count, 8);
    ck_assert_int_eq(lengthof(gameScenario.flights[0].crews), 8);

    Test_FlightLevelOfCount("sopwith-camel", "", 9);
    ck_assert_int_eq(gameScenario.flights[0].count, 8);
  }
END_TEST

/**
 * @brief A flight of a field takes off when every crew has a place to stand on its team's fields, and waits for the
 * flights ahead of it to be gone when it has not: aircraft that spawn where there is no place spawn on one another.
 * If the fields have too few places for it however empty they are, waiting would mend nothing, and it takes off.
 */
START_TEST(flight_waits_for_places_on_its_field)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevelOfCount("sopwith-camel", "", 2);
    sv_maxClients->integer = TEST_CLIENTS;
    gameLevel.practice = true;

    // a field of three places, 100 m apart, and the flight's two crews
    static GameEntity spots[3];
    static GameEntity *pointers[3];
    memset(spots, 0, sizeof(spots));
    for (int32_t i = 0; i < 3; i++) {
      spots[i].s.origin = MakeVec3(1000.f + 100.f * i, 2000.f, 0.f);
      pointers[i] = &spots[i];
    }

    gameAerodromes[0].spawnPoints.count = 3;
    gameAerodromes[0].spawnPoints.spots = pointers;

    GameInfoFlight *flight = &gameScenario.flights[0];

    // two aircraft stand on two of its places: one is left, for two crews
    int32_t camel = -1;
    G_AircraftChoice("sopwith-camel", 0, &camel, NULL, 0);
    for (int32_t n = 2; n < 4; n++) {
      Test_Client(n, NULL, NULL);
      testEntities[n].solid = SOLID_BOX;
      testEntities[n].s.origin = spots[n - 2].s.origin;
      testClients[n].ps.pmState.flags = PMF_ON_GROUND;
      gameAircraft[n].index = camel;
    }

    testFlightCrewsAdded = 0;
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;
    gameLevel.time = 1000;
    G_RunFlights();

    ck_assert_int_eq(flight->state, G_FLIGHT_WAITING);
    ck_assert_int_eq(testFlightCrewsAdded, 0);
    ck_assert_int_gt(flight->launchTime, 1000);

    // they take off, and it does, once the field has the places
    testEntities[3].inUse = false;
    testClients[3].inUse = false;
    gameLevel.time = flight->launchTime;
    G_RunFlights();

    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 2);

    // and a flight that its fields could never hold takes off all the same
    Test_FlightLevelOfCount("sopwith-camel", "", 4);
    gameAerodromes[0].spawnPoints.count = 3;
    gameAerodromes[0].spawnPoints.spots = pointers;
    testClients[2].inUse = testClients[3].inUse = false;
    sv_maxClients->integer = TEST_CLIENTS;

    testFlightCrewsAdded = 0;
    gameScenario.flights[0].state = G_FLIGHT_WAITING;
    gameScenario.flights[0].launchTime = 0;
    gameLevel.time = 1000;
    G_RunFlights();

    ck_assert_int_eq(gameScenario.flights[0].state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 4);
  }
END_TEST

/**
 * @brief An aircraft that stays on its place, a human's idling there, does not hold a flight on the ground for good:
 * after a while the flight takes off with as many crews as there are places for, and the rest follow as the places clear.
 */
START_TEST(flight_takes_off_with_the_places_it_has)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevelOfCount("sopwith-camel", "", 4);
    sv_maxClients->integer = TEST_CLIENTS;
    gameLevel.practice = true;

    // a field of four places, for the flight's four crews: one by itself, and three side by side, that one aircraft
    // standing on them fills
    static GameEntity spots[4];
    static GameEntity *pointers[4];
    memset(spots, 0, sizeof(spots));
    for (int32_t i = 0; i < 4; i++) {
      spots[i].s.origin = MakeVec3(i ? 1100.f + i : 1000.f, 2000.f, 0.f);
      pointers[i] = &spots[i];
    }

    gameAerodromes[0].spawnPoints.count = 4;
    gameAerodromes[0].spawnPoints.spots = pointers;

    // and a human idling on one of them
    int32_t camel = -1;
    G_AircraftChoice("sopwith-camel", 0, &camel, NULL, 0);
    Test_Client(4, NULL, NULL);
    testEntities[4].solid = SOLID_BOX;
    testEntities[4].s.origin = spots[0].s.origin;
    testClients[4].ps.pmState.flags = PMF_ON_GROUND;
    gameAircraft[4].index = camel;

    // its crews need only fly, for this
    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->free = true;
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;

    testFlightCrewsAdded = 0;
    gameLevel.time = 1000;
    G_RunFlights();

    // it waits for the aircraft ahead of it to be gone
    ck_assert_int_eq(flight->state, G_FLIGHT_WAITING);
    ck_assert_int_eq(testFlightCrewsAdded, 0);

    // but not for good: it tries again every few seconds, and takes off with the three crews that have places
    for (int32_t tries = 0; tries < 100 && flight->state == G_FLIGHT_WAITING; tries++) {
      gameLevel.time = flight->launchTime;
      G_RunFlights();
    }

    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 3);
    ck_assert(!flight->crews[3]);
    ck_assert(flight->refill[3]);

    // one of its crews stands on the three places that are not the human's, as bots spawn: its fourth waits, with
    // no place to spawn at, and the flight flies on
    Test_Client(0, NULL, NULL);
    testEntities[0].solid = SOLID_NOT;

    Test_Client(1, NULL, NULL);
    testEntities[1].solid = SOLID_BOX;
    testEntities[1].s.origin = spots[1].s.origin;
    testClients[1].ps.pmState.flags = PMF_ON_GROUND;
    gameAircraft[1].index = camel;

    gameLevel.time += 10000;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 3);

    // and follows when the human leaves it
    testClients[4].inUse = false;
    testEntities[4].inUse = false;
    gameLevel.time += 1000;
    G_RunFlights();
    ck_assert_int_eq(testFlightCrewsAdded, 4);
    ck_assert(flight->crews[3]);
    ck_assert(!flight->refill[3]);
  }
END_TEST

/**
 * @brief A flight of a Camel's seat and a Gotha's, on a field of two places, with a human's Camel standing between
 * them, so far from each that there is room about a Camel at both, and not about a Gotha at either: G_SPAWN_ROOM of 5 m
 * beyond the half of both their wingspans.
 * @return The flight, which has not taken off.
 */
static GameInfoFlight *Test_FlightOfCamelAndGotha(void) {

  gi.EntityValue = Entity_Value;
  gi.Warn = Test_Warn;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Cbuf = Test_Cbuf;

  Test_FlightLevelOfCount("sopwith-camel gotha-g5", "", 2);
  sv_maxClients->integer = TEST_CLIENTS;
  gameLevel.practice = true;

  int32_t camel = -1, gotha = -1;
  G_AircraftChoice("sopwith-camel", 0, &camel, NULL, 0);
  G_AircraftChoice("gotha-g5", 0, &gotha, NULL, 0);

  const float camelRoom = Pm_Wingspan(Pm_Aircraft(camel)) + 5.f;
  const float gothaRoom = .5f * (Pm_Wingspan(Pm_Aircraft(gotha)) + Pm_Wingspan(Pm_Aircraft(camel))) + 5.f;
  ck_assert_float_lt(camelRoom, gothaRoom);

  const float apart = .5f * (camelRoom + gothaRoom);

  static GameEntity spots[2];
  static GameEntity *pointers[2];
  memset(spots, 0, sizeof(spots));
  spots[0].s.origin = MakeVec3(1000.f, 2000.f + apart, 0.f);
  spots[1].s.origin = MakeVec3(1000.f, 2000.f - apart, 0.f);
  pointers[0] = &spots[0];
  pointers[1] = &spots[1];

  gameAerodromes[0].spawnPoints.count = 2;
  gameAerodromes[0].spawnPoints.spots = pointers;

  Test_Client(4, NULL, NULL);
  testEntities[4].solid = SOLID_BOX;
  testEntities[4].s.origin = MakeVec3(1000.f, 2000.f, 0.f);
  testClients[4].ps.pmState.flags = PMF_ON_GROUND;
  gameAircraft[4].index = camel;

  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], camel, true), 2);
  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], gotha, true), 0);
  ck_assert_int_eq(G_SpawnPlaces(NULL, &gameAerodromes[0], gotha, false), 2);

  GameInfoFlight *flight = &gameScenario.flights[0];
  flight->free = true;
  return flight;
}

/**
 * @brief The human who stands between them leaves, which leaves room about a Gotha, and the Camel's bot is in the
 * air, away from the field, as a flight that took off leaves it.
 */
static void Test_FlightOfCamelAndGothaClears(GameInfoFlight *flight) {

  Test_Client(0, NULL, NULL);
  testEntities[0].solid = SOLID_NOT;
  flight->state = G_FLIGHT_FLYING;
  flight->home[0] = false;

  testClients[4].inUse = false;
  testEntities[4].inUse = false;
}

/**
 * @brief A flight that flies more than one type refills each seat by the places for its own aircraft: a Gotha needs more
 * room than a Camel, so that a field that has places for a Camel's seat may have none for the Gotha's.
 */
START_TEST(flight_refills_each_seat_by_the_places_of_its_own_aircraft)
  {
    GameInfoFlight *flight = Test_FlightOfCamelAndGotha();
    flight->state = G_FLIGHT_FLYING;
    flight->refill[0] = flight->refill[1] = true;

    testFlightCrewsAdded = 0;
    G_RunFlights();

    // the Camel's seat has its place, and the Gotha's waits, though two places are clear for a Camel
    ck_assert_int_eq(testFlightCrewsAdded, 1);
    ck_assert(flight->crews[0]);
    ck_assert(!flight->refill[0]);
    ck_assert(!flight->crews[1]);
    ck_assert(flight->refill[1]);

    // and takes it when there is room for a Gotha
    Test_FlightOfCamelAndGothaClears(flight);
    G_RunFlights();

    ck_assert_int_eq(testFlightCrewsAdded, 2);
    ck_assert(flight->crews[1]);
    ck_assert(!flight->refill[1]);
  }
END_TEST

/**
 * @brief A flight that flies more than one type takes off with the seats that have a place for their own aircraft, and
 * the rest follow as places clear, as for one type: a Camel's seat and a Gotha's do not take off together from two
 * places that have room for the Camel alone.
 */
START_TEST(flight_takes_off_by_the_places_of_its_own_aircraft)
  {
    GameInfoFlight *flight = Test_FlightOfCamelAndGotha();
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;

    testFlightCrewsAdded = 0;
    gameLevel.time = 1000;
    G_RunFlights();

    // it waits for the Gotha's place to clear, as one waits for any
    ck_assert_int_eq(flight->state, G_FLIGHT_WAITING);
    ck_assert_int_eq(testFlightCrewsAdded, 0);

    // but not for good: it takes off with the Camel's seat, and the Gotha's follows
    for (int32_t tries = 0; tries < 100 && flight->state == G_FLIGHT_WAITING; tries++) {
      gameLevel.time = flight->launchTime;
      G_RunFlights();
    }

    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 1);
    ck_assert(flight->crews[0]);
    ck_assert(!flight->crews[1]);
    ck_assert(flight->refill[1]);

    Test_FlightOfCamelAndGothaClears(flight);
    G_RunFlights();

    ck_assert_int_eq(testFlightCrewsAdded, 2);
    ck_assert(flight->crews[1]);
    ck_assert(!flight->refill[1]);
  }
END_TEST

/**
 * @brief A flight whose fields could never hold it, for want of a place for one of its aircraft however empty they
 * are, takes off all the same, as waiting does not mend it.
 */
START_TEST(flight_takes_off_though_one_of_its_aircraft_has_no_place)
  {
    GameInfoFlight *flight = Test_FlightOfCamelAndGotha();

    // one place, for the two seats
    gameAerodromes[0].spawnPoints.count = 1;
    testClients[4].inUse = false;
    testEntities[4].inUse = false;

    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;

    testFlightCrewsAdded = 0;
    gameLevel.time = 1000;
    G_RunFlights();

    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(testFlightCrewsAdded, 2);
  }
END_TEST

/**
 * @brief The next game, whose config strings begin empty, is told of its planes though they are the last game's,
 * as flying the same sortie twice makes them.
 */
START_TEST(flight_publishes_its_planes_again_in_the_next_game)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    static GameAi botAi;

    for (int32_t game = 0; game < 2; game++) {
      Test_FlightLevel();
      GameInfoFlight *flight = &gameScenario.flights[0];

      // the game's config strings are empty, as the server clears them
      *testFlightsString = '\0';

      GameClient *first = Test_Client(0, NULL, NULL);
      GameClient *second = Test_Client(1, NULL, NULL);
      first->ai = second->ai = &botAi;
      first->entity->dead = second->entity->dead = false;
      first->entity->s.origin = second->entity->s.origin = MakeVec3(0.f, 0.f, 1000.f);

      flight->state = G_FLIGHT_FLYING;
      flight->crews[0] = first;
      flight->crews[1] = second;
      flight->waypoint = 0;

      G_RunFlights();
      ck_assert_str_eq(testFlightsString, "0 1");
    }
  }
END_TEST

START_TEST(flight_leader_flies_its_route)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];
    GameClient *leader = Test_Client(0, NULL, NULL);
    static GameAi crewAi;
    leader->ai = &crewAi;
    leader->entity->dead = false;
    leader->inventory[AMMO_BOMBS] = 2;
    gameAircraft[leader->ps.client].bombTime = 0;

    flight->crews[0] = leader;
    flight->state = G_FLIGHT_FLYING;
    flight->waypoint = 0;

    // the leader is the flight's, and flies to its spotting waypoint, at its height
    Vec3 point;
    float altitude;
    bool bomb;
    leader->entity->s.origin = MakeVec3(-2000.f, 0.f, 1500.f);
    ck_assert(G_Flight_Leg(leader, &point, &altitude, &bomb));
    ck_assert(Vec3_Equal(point, gameScenario.waypoints[0].origin));
    ck_assert_float_eq(altitude, 1500.f);
    ck_assert(!bomb);

    // over the bombing waypoint, it bombs, within its radius
    flight->waypoint = 1;
    leader->entity->s.origin = MakeVec3(480.f, 0.f, 1500.f);
    ck_assert(G_Flight_Leg(leader, &point, &altitude, &bomb));
    ck_assert(bomb);

    // away from it, it does not
    leader->entity->s.origin = MakeVec3(0.f, 0.f, 1500.f);
    ck_assert(G_Flight_Leg(leader, &point, &altitude, &bomb));
    ck_assert(!bomb);

    // and a client that leads no flight does not fly one
    GameClient *stranger = Test_Client(1, NULL, NULL);
    ck_assert(!G_Flight_Leg(stranger, &point, &altitude, &bomb));
  }
END_TEST

/**
 * @brief Puts a bot in the air, over open country, as one that has flown a while.
 */
static GameAiPilot *Test_SceneBot(int32_t n, GameTeam *team, int32_t aircraft, const Vec3 origin) {

  memset(&gamePilots[n], 0, sizeof(gamePilots[n]));
  memset(&gameAircraft[n], 0, sizeof(gameAircraft[n]));
  testEntities[n].dead = false;

  GameAiPilot *p = Test_FlightBot(n, team, aircraft, origin);
  p->flying = p->departed = true;
  p->spawned = 1;
  testClients[n].ps.client = n;
  testClients[n].angles = testClients[n].ps.pmState.viewAngles = Vec3_Zero();
  testClients[n].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
  gameAircraft[n].elevator = gameAircraft[n].ailerons = gameAircraft[n].rudder = 1.f;

  return p;
}

/**
 * @brief Has each of the scene's bots decide, twice over, a second apart.
 */
static void Test_SceneDecides(void) {

  PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

  for (int32_t t = 0; t < 2; t++) {
    gameLevel.time += 1000;
    for (int32_t i = 1; i < TEST_CLIENTS; i++) {
      G_Ai_PrepareCommand_Aces(&testClients[i], &cmd);
      ck_assert_ptr_ne(gamePilots[i].target, &testEntities[0]);
      ck_assert_ptr_ne(gamePilots[i].leader, &testClients[0]);
    }
  }
}

/**
 * @brief A player who is loading the map is connected, and has no aircraft yet: every kind of bot decides with
 * one in the game, and none reads an aircraft that is not there. The player has the lowest number, so that every
 * look over the clients comes to them first.
 */
START_TEST(bots_decide_beside_a_player_still_loading)
  {
    const int32_t fighter = Test_ArmedAircraft();
    const int32_t crewed = Test_CrewedAircraft(fighter);
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    const int32_t zeppelin = Pm_AircraftIndex("zeppelin-l30");

    int32_t observer = -1;
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      if (observer < 0 && a->numGuns == 0 && a->crew == 2) {
        observer = i;
      }
    }
    ck_assert_int_ge(observer, 0);

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    testClients[0].inUse = true;
    testClients[0].entity = NULL;
    testClients[0].persistent.team = &gameTeamList[TEAM_BLUE];

    // a flight, an observer, and an enemy at them
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team1\" \"height\" \"1500\" }", &gameTeamList[TEAM_RED]);
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;
    gameLevel.time = 90000;

    const Vec3 far = MakeVec3(-5000.f, -5000.f, 1200.f);
    Test_SceneBot(1, &gameTeamList[TEAM_BLUE], fighter, far);
    GameAiPilot *wingman = Test_SceneBot(2, &gameTeamList[TEAM_BLUE], fighter, Vec3_Add(far, MakeVec3(-150.f, 80.f, 0.f)));
    Test_SceneBot(3, &gameTeamList[TEAM_BLUE], observer, Vec3_Add(far, MakeVec3(300.f, -500.f, 0.f)));
    Test_SceneBot(4, &gameTeamList[TEAM_RED], fighter, Vec3_Add(far, MakeVec3(900.f, 0.f, 0.f)));
    Test_SceneDecides();
    ck_assert_ptr_eq(wingman->leader, &testClients[1]);

    // a bomber at a gun, and a fighter on its way home
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    GameAiPilot *bomber = Test_SceneBot(1, &gameTeamList[TEAM_BLUE], gotha, MakeVec3(1500.f, 0.f, 800.f));
    testClients[1].inventory[AMMO_BOMBS] = 4;
    GameAiPilot *homeward = Test_SceneBot(3, &gameTeamList[TEAM_BLUE], fighter, far);
    gameAircraft[3].engine = .42f;
    Test_SceneDecides();
    ck_assert_int_eq(bomber->strike, 1);
    ck_assert_int_ne(homeward->landing, G_AI_LANDING_NONE);
    gameNumGroundGuns = 0;

    // a fighter strafing one on the ground
    GameAiPilot *strafer = Test_SceneBot(1, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(-4900.f, 4000.f, 250.f));
    testClients[1].inventory[AMMO_BOMBS] = 0;
    testClients[1].inventory[AMMO_BULLETS] = 100;
    testClients[1].angles = testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[1].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    Test_SceneBot(2, &gameTeamList[TEAM_RED], fighter, MakeVec3(-5800.f, 4000.f, 1.f));
    testClients[2].ps.pmState.flags = PMF_ON_GROUND;
    testClients[2].ps.pmState.velocity = Vec3_Zero();
    gameAircraft[2].fireTime = gameLevel.time;
    Test_SceneBot(4, &gameTeamList[TEAM_BLUE], fighter, far);
    Test_SceneDecides();
    ck_assert_ptr_eq(strafer->target, &testEntities[2]);

    // a balloon of theirs under attack, which one defends and one escorts a crew past
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gameBalloons[0].damage[4] = 10.f;
    G_Ai_ClearLevel();
    const Vec3 balloon = testBalloonEntity.s.origin;
    GameAiPilot *escort = Test_SceneBot(1, &gameTeamList[TEAM_BLUE], fighter, Vec3_Add(far, MakeVec3(-200.f, 0.f, 0.f)));
    Test_SceneBot(2, &gameTeamList[TEAM_BLUE], crewed, far);
    GameAiPilot *defender = Test_SceneBot(3, &gameTeamList[TEAM_BLUE], fighter, Vec3_Add(balloon, MakeVec3(-1500.f, 0.f, 0.f)));
    Test_SceneBot(4, &gameTeamList[TEAM_RED], fighter, Vec3_Add(balloon, MakeVec3(300.f, 0.f, 0.f)));
    Test_SceneDecides();
    ck_assert_int_eq(defender->defend, 1);
    ck_assert_int_eq(escort->escort, 3);

    // a balloon of the enemy's to hunt, and a combat air patrol
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team1\" \"height\" \"1500\" }", &gameTeamList[TEAM_RED]);
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    G_Ai_ClearLevel();
    GameAiPilot *hunter = Test_SceneBot(1, &gameTeamList[TEAM_BLUE], fighter, far);
    GameAiPilot *patroller = Test_SceneBot(2, &gameTeamList[TEAM_RED], fighter, MakeVec3(5000.f, 5000.f, 1200.f));
    Test_SceneBot(3, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(0.f, 3000.f, 1500.f));
    Test_SceneBot(4, &gameTeamList[TEAM_RED], fighter, MakeVec3(3000.f, -3000.f, 1200.f));
    static GameEntity capEntity;
    capEntity.inUse = true;
    gameNumCaps = 1;
    gameCaps[0] = (GameCap) { .ent = &capEntity, .origin = MakeVec3(0.f, 0.f, 1500.f), .radius = 1000.f, .height = 1000.f };
    Test_SceneDecides();
    ck_assert_int_eq(hunter->hunt, 1);
    ck_assert_int_eq(patroller->patrol, 1);

    // an airship, and an observer about its work, with fighters by them
    Test_SceneBot(1, &gameTeamList[TEAM_BLUE], zeppelin, MakeVec3(0.f, 3000.f, 1500.f));
    Test_SceneBot(2, &gameTeamList[TEAM_BLUE], observer, MakeVec3(3000.f, -3000.f, 1200.f));
    Test_SceneBot(3, &gameTeamList[TEAM_RED], fighter, MakeVec3(300.f, 3000.f, 1500.f));
    Test_SceneBot(4, &gameTeamList[TEAM_BLUE], fighter, far);
    Test_SceneDecides();

    // the leader and a wingman of a scripted flight
    gi.EntityValue = Entity_Value;
    gi.Cbuf = Test_Cbuf;
    Test_FlightLevel();
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    G_Ai_ClearLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];
    Test_SceneBot(1, &gameTeamList[TEAM_RED], crewed, far);
    GameAiPilot *crewman = Test_SceneBot(2, &gameTeamList[TEAM_RED], crewed, Vec3_Add(far, MakeVec3(-100.f, 50.f, 0.f)));
    flight->crews[0] = &testClients[1];
    flight->crews[1] = &testClients[2];
    flight->state = G_FLIGHT_FLYING;
    Test_SceneDecides();
    ck_assert_ptr_eq(crewman->leader, &testClients[1]);
  }
END_TEST

/**
 * @brief The wingmen of a player who leads keep their stations, and stand off only while the player is banked
 * steeply: a player has none of the course that a bot says it steers.
 */
START_TEST(bot_keeps_station_on_a_player_who_leads)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    // the bot is where its station is, behind the player and to the right
    const int32_t fighter = Test_ArmedAircraft();
    const float span = Pm_Wingspan(Pm_Aircraft(fighter));
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, MakeVec3(-2.5f * span, -4.f * span, 1000.f));
    p->flying = p->departed = true;
    p->spacing = 1.f;
    testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    Test_CloudBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 1000.f));
    testClients[1].ai = NULL;
    gamePilots[1] = (GameAiPilot) { 0 };
    testClients[1].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);

    flight->crews[0] = &testClients[1];
    flight->crews[1] = &testClients[0];
    flight->state = G_FLIGHT_FLYING;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_ptr_eq(p->leader, &testClients[1]);
    const float level = p->direction.y;
    ck_assert_float_gt(level, -.04f);

    // a gentle turn is not a break
    testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, 0.f, 30.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_float_eq_tol(p->direction.y, level, .005f);

    // banked over, the leader is given twice the room, which the bot moves out and back to
    testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, 0.f, -70.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_float_lt(p->direction.y, level - .015f);
  }
END_TEST

START_TEST(flight_advances_and_spots)
  {
    gi.EntityValue = Entity_Value;
    gi.Warn = Test_Warn;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.Cbuf = Test_Cbuf;

    Test_FlightLevel();
    GameInfoFlight *flight = &gameScenario.flights[0];
    GameClient *leader = Test_Client(0, NULL, NULL);
    static GameAi crewAi;
    leader->ai = &crewAi;
    leader->entity->dead = false;
    leader->inventory[AMMO_BOMBS] = 2;

    flight->crews[0] = leader;
    flight->state = G_FLIGHT_FLYING;
    flight->waypoint = 0;

    // at the spotting waypoint, the flight circles it for its wait, then goes on, having spotted its points
    leader->entity->s.origin = MakeVec3(0.f, 0.f, 1500.f);
    gameLevel.time = 10000;
    G_RunFlights();
    ck_assert_int_eq(flight->waypoint, 0);
    ck_assert_int_eq(flight->waitUntil, 10000 + 4000);

    gameLevel.time = 14000;
    G_RunFlights();
    ck_assert_int_eq(flight->waypoint, 1);
    ck_assert_int_eq(flight->spotted, 7);

    // the bombing waypoint is over when its bombs are gone, and the route ends there, for home
    leader->inventory[AMMO_BOMBS] = 0;
    leader->entity->s.origin = MakeVec3(500.f, 0.f, 1500.f);
    gameLevel.time = 15000;
    G_RunFlights();
    ck_assert_int_eq(flight->waypoint, -1);

    // home over its aerodrome, the leader's crew scores what it spotted, and is struck off
    leader->entity->s.origin = MakeVec3(1000.f, 2000.f, 0.f);
    G_RunFlights();
    ck_assert_int_eq(leader->persistent.objectives, 7);
    ck_assert_int_eq(flight->home[0], true);
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameFlightTests(TCase *tcase) {

  tcase_add_test(tcase, airship_is_flown_by_a_flight_alone);
  tcase_add_test(tcase, flight_parses_its_route);
  tcase_add_test(tcase, flight_without_a_target_flies_free);
  tcase_add_test(tcase, flight_flies_once_or_respawns);
  tcase_add_test(tcase, flight_lands_once_home);
  tcase_add_test(tcase, flight_reserves_its_crews_slots);
  tcase_add_test(tcase, flight_crew_evades_an_attacker);
  tcase_add_test(tcase, flight_crew_with_empty_guns_finishes_its_work);
  tcase_add_test(tcase, bot_keeps_station_on_a_player_who_leads);
  tcase_add_test(tcase, bots_decide_beside_a_player_still_loading);
  tcase_add_test(tcase, flight_respawns_a_crew_shot_down);
  tcase_add_test(tcase, flight_of_a_single_life_does_not_respawn);
  tcase_add_test(tcase, airship_flight_scores_its_bombs_once);
  tcase_add_test(tcase, airship_shot_down_is_not_replaced);
  tcase_add_test(tcase, airship_brought_down_scores_its_arsonist);
  tcase_add_test(tcase, airship_passing_by_comes_and_goes);
  tcase_add_test(tcase, bot_holds_its_fire_for_a_friendly_airship);
  tcase_add_test(tcase, bot_climbs_wide_far_below_an_airship);
  tcase_add_test(tcase, flight_holds_on_its_field_before_its_roll);
  tcase_add_test(tcase, flight_names_a_pilot_to_each_seat);
  tcase_add_test(tcase, flight_seats_a_group_after_its_pilots);
  tcase_add_test(tcase, flight_draws_its_crews_from_its_team);
  tcase_add_test(tcase, flight_human_claims_a_seat_while_it_holds);
  tcase_add_test(tcase, flight_keeps_a_human_in_a_held_seat);
  tcase_add_test(tcase, flight_refills_a_seat_a_human_leaves);
  tcase_add_test(tcase, flight_human_takes_over_a_bot_in_the_air);
  tcase_add_test(tcase, flight_publishes_the_planes_a_human_may_take);
  tcase_add_test(tcase, flight_publishes_its_planes_again_in_the_next_game);
  tcase_add_test(tcase, flight_flies_up_to_eight_crews);
  tcase_add_test(tcase, flight_waits_for_places_on_its_field);
  tcase_add_test(tcase, flight_takes_off_with_the_places_it_has);
  tcase_add_test(tcase, flight_refills_each_seat_by_the_places_of_its_own_aircraft);
  tcase_add_test(tcase, flight_takes_off_by_the_places_of_its_own_aircraft);
  tcase_add_test(tcase, flight_takes_off_though_one_of_its_aircraft_has_no_place);
  tcase_add_test(tcase, flight_leader_flies_its_route);
  tcase_add_test(tcase, flight_advances_and_spots);
}
