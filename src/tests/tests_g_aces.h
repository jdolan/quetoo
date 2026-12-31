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

#pragma once

#include "g_aces.h"

#include "tests_aces.h"
#include "collision/collision.h"

/**
 * @file
 * @brief The harness of the aces server module's tests: the module's own files are linked in as they are,
 * with no server and no level. `gi` is a bag of nothing, and tests_g_aces.c stubs the few functions of the
 * rest of the game module that they reach. Each check_g_aces_<subject>.c adds its tests to the test case that
 * check_g_aces.c runs.
 */

#define TEST_CLIENTS 5

/**
 * @brief The clients, none in use until `Test_Client` puts them in the game, and their entities.
 */
extern Cvar testMaxClients;
extern GameClient testClients[TEST_CLIENTS];
extern GameEntity testEntities[TEST_CLIENTS];

/**
 * @brief The roster that the draw's tests give, which is empty for the rest.
 */
extern const GameAiRoster *testRoster;
extern uint32_t testRosterCount;

/**
 * @brief The entities that the tests' guns fire, which `G_AllocEntity` hands out in turn, and how many it
 * has handed out.
 */
extern GameEntity testAllocatedEntities[8];
extern int32_t testNumAllocatedEntities;

/**
 * @brief The `kill`s that the game under test gave its clients.
 */
extern int32_t testNumKills;

/**
 * @brief True if a crash kills its pilot, and leaves their wreck, as the game's damage does: only the
 * crash tests ask it.
 */
extern bool testCrashKills;

/**
 * @brief Whether the air moves at a place, gusts and eddies and all, as the level's wind blows it.
 */
extern bool testGusts;

/**
 * @brief The test's one cloud, a sphere, none if its radius is zero.
 */
extern Vec3 testCloudCenter;
extern float testCloudRadius;

/**
 * @brief How light it is, which the tests set: the day's, unless a test says otherwise.
 */
extern float testLight;

/**
 * @brief The cvars `g_friendlyFire` and `g_cheats`.
 */
extern Cvar testFriendlyFire;
extern Cvar testCheats;

/**
 * @brief What the server last told each team on their screens, everyone, and a client, and how many times it
 * told a client anything.
 */
extern char testCenterPrinted[MAX_TEAMS][MAX_STRING_CHARS];

/**
 * @brief How many center prints have been sent to one client alone.
 */
extern int32_t testClientCenterPrints;
extern char testBroadcast[MAX_STRING_CHARS];
extern char testClientPrinted[MAX_STRING_CHARS];
extern int32_t testClientPrints;

/**
 * @brief How many configstrings were published, and the last of the flights' and of the mission's.
 */
extern int32_t testConfigStrings;
extern char testFlightsString[MAX_STRING_CHARS];
extern char testMissionString[MAX_STRING_CHARS];

/**
 * @brief The bots that the flights added, which the tests do not connect: a flight's crew is only counted.
 */
extern int32_t testFlightCrewsAdded;

/**
 * @brief The roster that a flight may name, the group that it may name, the entries that its crews were
 * given, and the team that the last was drawn for.
 */
extern const GameAiRoster testFlightRoster[2];
extern const GameAiRoster testFlightGroup[1];
extern const GameAiRoster *testFlightCrewRoster[4];
extern const GameTeam *testFlightCrewTeam;

/**
 * @brief The names that the tests give the aerodromes.
 */
extern const char *const testNames[3];

/**
 * @brief The warnings that the aerodromes gave as they spawned, and whether the one spawning bounds
 * solid ground, a field, or is aloft.
 */
extern int32_t testScenarioWarnings;
extern bool testScenarioField;

/**
 * @brief A gun on the ground's entity, and the entities that mark an artillery piece's targets.
 */
extern GameEntity testPieceEntity;
extern GameEntity testTargetEntities[3];

/**
 * @brief The level's only balloon's entity.
 */
extern GameEntity testBalloonEntity;

/**
 * @brief The crashes that the game sent, as `G_AircraftCrash` was told of them: where the last was, at what velocity,
 * whose wreck, and how many it has sent; and how many bullet hits on aircraft, `G_AircraftHit`, it was told of.
 */
typedef struct {
  Vec3 origin, velocity;
  int32_t entity;
  int32_t count;
} TestCrashEvent;

extern TestCrashEvent testCrash;
extern int32_t testAircraftHits;

/**
 * @brief The last structure that went up, a hangar or a vehicle, as `G_AircraftBlast` was told of it: whose it was, by which
 * effect, and how many it has sent.
 */
typedef struct {
  const GameEntity *entity;
  GameAircraftEffect effect;
  int32_t count;
} TestBlastEvent;

extern TestBlastEvent testBlast;

/**
 * @brief The entity that `G_FreeEntity` was last asked to free, which the stub frees nothing of, or `NULL`.
 */
extern GameEntity *testFreed;

/**
 * @brief The bot that `Test_FlightBot` makes of a client.
 */
extern GameAi testGameAi;

/**
 * @brief The keys of a world that has none.
 */
extern const Entity testNoKeys;

/**
 * @brief Whose ground each cell of the map is, which `Test_LoadGround` loads, and how many times it has.
 */
extern uint8_t testGround[512 * 512];
extern int32_t testGroundLoads;

/**
 * @brief The setup fixture: no client in use, and the tests' aerodromes, all open and of no team.
 */
void Test_SetUpGame(void);

/**
 * @brief What the tests give `gi`. These do nothing.
 */
void Test_LinkEntity(GameEntity *ent);
void Test_WriteByte(const int32_t c);
void Test_WriteShort(const int32_t c);
void Test_WritePosition(const Vec3 pos);
void Test_WriteDir(const Vec3 dir);
void Test_Multicast(const Vec3 org, Multicast to);
void Test_Warn(const char *func, const char *fmt, ...);

/**
 * @brief These keep what they are given: see `testClientPrinted`, `testBroadcast` and `testConfigStrings`.
 */
void Test_ClientPrint(const GameClient *cl, const int32_t level, const char *fmt, ...);
void Test_BroadcastPrint(const int32_t level, const char *fmt, ...);
void Test_SetConfigString(const int32_t index, const char *string);

/**
 * @return The one index that every model has.
 */
int32_t Test_ModelIndex(const char *name);

/**
 * @brief A hook of the common game's that does nothing.
 */
void Test_NoClientDidMove(GameClient *cl, const PMoveCmd *cmd);

/**
 * @brief A world with no BSP and no keys, but `chart_bounds` where `Test_ChartBounds` reads them, for a bot that
 * asks the map for its bounds.
 */
const CollisionBsp *Test_NoBsp(void);
const Entity *Test_NoWorldspawn(void);
const Entity *Test_ChartBounds(const Entity *entity, const char *key);

/**
 * @brief Loads `testGround`, for the map `test`, and frees it.
 */
int64_t Test_LoadGround(const char *filename, void **buffer);
void Test_FreeGround(void *buffer);

/**
 * @brief What a scenario's aerodromes ask of `gi` as they spawn: a warning is printed, and counted in
 * `testScenarioWarnings`, and the ground is solid if `testScenarioField` is set.
 */
void Test_ScenarioWarn(const char *func, const char *fmt, ...);
void Test_ScenarioSetModel(GameEntity *ent, const char *name);
void Test_ScenarioLinkEntity(GameEntity *ent);
int32_t Test_ScenarioBoxContents(const Box3 bounds);

/**
 * @brief The paths of the scenarios found.
 */
typedef struct {
  char paths[64][MAX_QPATH];
  int32_t count;
} TestScenarios;

/**
 * @brief Notes a scenario, rather than a part that scenarios are made of, whose name begins with `_`.
 */
void Test_EnumerateScenarios(const char *path, void *data);

/**
 * @brief The trace of an open world, which nothing solid stands in.
 */
CollisionTrace Test_OpenTrace(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents);

/**
 * @brief The ground, flat at z = 0: a trace stops where it crosses it, and starts solid beneath it.
 */
CollisionTrace Test_TraceGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents);

/**
 * @brief The ground, flat at z = 0, met by the box's bottom.
 */
CollisionTrace Test_TraceFloorBox(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents);

/**
 * @brief Runs a frame's thinking: each of `testAllocatedEntities` that is due thinks.
 */
void Test_RunThinks(void);

/**
 * @brief Puts the client in the game, and sets its userinfo.
 */
GameClient *Test_Client(int32_t n, const char *key, const char *value);

/**
 * @brief Puts the client in the air, of the team, at the origin, flying at the velocity.
 */
GameClient *Test_Flier(int32_t n, GameTeam *team, const Vec3 origin, const Vec3 velocity);

/**
 * @return The index of an aircraft that the team may fly, and the other may not, or -1.
 */
int32_t Test_TeamAircraft(const GameTeam *team, const GameTeam *other);

/**
 * @return The index of an aircraft with guns.
 */
int32_t Test_ArmedAircraft(void);

/**
 * @return The index of an aircraft that carries a crew, that the armed aircraft's pilot can keep company with.
 */
int32_t Test_CrewedAircraft(int32_t fighter);

/**
 * @brief Puts a bot in the air, flying east at the height, on the team, and returns its pilot.
 */
GameAiPilot *Test_CloudBot(int32_t n, GameTeam *team, int32_t aircraft, const Vec3 origin);

/**
 * @brief A bot in the air for the flight and escort rules.
 */
GameAiPilot *Test_FlightBot(int32_t n, GameTeam *team, int32_t aircraft, const Vec3 origin);

/**
 * @brief Makes the bot of the client one that has flown from its start, heading west, its aircraft whole.
 */
void Test_Heading(int32_t n, GameAiPilot *p);

/**
 * @return The level's only gun, which `Spawn` stands as the entity string describes it, of the team, at
 * the origin.
 */
GameGroundGun *Test_SpawnGun(const char *string, void (*Spawn)(GameEntity *ent, const GameTeam *team), const GameTeam *team);

/**
 * @return The level's only balloon, which `G_func_balloon` stands as the entity string describes it, of the
 * team, in the open air.
 */
GameBalloon *Test_SpawnBalloon(const char *string, const GameTeam *team);

/**
 * @brief Adds the tests of where a pilot starts, in what aircraft, and how they change it, in check_g_aces_spawn.c, to
 * the test case.
 */
void Test_AddGameSpawnTests(TCase *tcase);

/**
 * @brief Adds the tests of who a match's bots are, in check_g_aces_roster.c, to the test case.
 */
void Test_AddGameRosterTests(TCase *tcase);

/**
 * @brief Adds the tests of the scenarios, in check_g_aces_scenario.c, to the test case.
 */
void Test_AddGameScenarioTests(TCase *tcase);

/**
 * @brief Adds the tests of who is credited with what, in check_g_aces_score.c, to the test case.
 */
void Test_AddGameScoreTests(TCase *tcase);

/**
 * @brief Adds the tests of the engine, its switches and the pilot at them, in check_g_aces_engine.c, to the test case.
 */
void Test_AddGameEngineTests(TCase *tcase);

/**
 * @brief Adds the tests of an aircraft's loadout, bombs and gunners, in check_g_aces_weapon.c, to the test case.
 */
void Test_AddGameWeaponTests(TCase *tcase);

/**
 * @brief Adds the tests of the guns and searchlights on the ground, in check_g_aces_ground_guns.c, to the test case.
 */
void Test_AddGameGroundGunTests(TCase *tcase);

/**
 * @brief Adds the tests of the balloons, in check_g_aces_balloon.c, to the test case.
 */
void Test_AddGameBalloonTests(TCase *tcase);

/**
 * @brief Adds the tests of the aircraft parked on the fields, in check_g_aces_parked.c, to the test case.
 */
void Test_AddGameParkedTests(TCase *tcase);

/**
 * @brief Adds the tests of the vehicles, the cars of trains and the vessels, in check_g_aces_vehicle.c, to the test case.
 */
void Test_AddGameVehicleTests(TCase *tcase);

/**
 * @brief Adds the tests of crashes and their wrecks, in check_g_aces_wreck.c, to the test case.
 */
void Test_AddGameWreckTests(TCase *tcase);

/**
 * @brief Adds the tests of an aircraft that strikes a tree.
 */
void Test_AddGameTreeTests(TCase *tcase);

/**
 * @brief Adds the tests of how the bots fight, in check_g_aces_ai.c, to the test case.
 */
void Test_AddGameAiTests(TCase *tcase);

/**
 * @brief Adds the tests of how the bots go home and land, in check_g_aces_ai_landing.c, to the test case.
 */
void Test_AddGameLandingTests(TCase *tcase);

/**
 * @brief Adds the tests of the scripted flights and the airships, in check_g_aces_flight.c, to the test case.
 */
void Test_AddGameFlightTests(TCase *tcase);

/**
 * @brief Adds the tests of what a match is won by, in check_g_aces_objective.c, to the test case.
 */
void Test_AddGameObjectiveTests(TCase *tcase);

/**
 * @brief Adds the tests of the missions, in check_g_aces_mission.c, to the test case.
 */
void Test_AddGameMissionTests(TCase *tcase);
