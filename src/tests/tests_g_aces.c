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

Quetoo quetoo;
GameImport gi;
GameExport ge;
GameLevel gameLevel;
GameTeam gameTeamList[MAX_TEAMS];
GameItem *gameItems;
Cvar *sv_maxClients;
Cvar *sv_maxEntities;
GameAcesHooks gamePrevious;

/**
 * @see tests_g_aces.h
 */
Cvar testMaxClients = { .name = "sv_maxClients" };

/**
 * @brief The entities that the tests scan for what the bots look at: none, as no test fills the list.
 */
static Cvar testMaxEntities = { .name = "sv_maxEntities" };
static GameItem items[16];

/**
 * @see tests_g_aces.h
 */
GameClient testClients[TEST_CLIENTS];
GameEntity testEntities[TEST_CLIENTS];

/**
 * @brief The stubs of the rest of the game module.
 */
bool G_OnSameTeam(const GameClient *a, const GameClient *b) {
  return gameLevel.teams && a->persistent.team && a->persistent.team == b->persistent.team;
}

void G_UseWeapon(GameClient *cl, const GameItem *item) {
}

/**
 * @brief The rest of the module's files and the common game's, which the files under test call and
 * these tests do not reach: spawning, damage, the balloons, the engine and fire.
 */
bool G_AddClientToTeam(GameClient *cl, const char *teamName) {
  return false;
}

void G_AddSpawn(Vector **spawns, GameEntity *spot) {
}

/**
 * @see tests_g_aces.h
 */
const GameAiRoster *testRoster;
uint32_t testRosterCount;

uint32_t G_Ai_RosterCount(void) {
  return testRosterCount;
}

const GameAiRoster *G_Ai_RosterAt(uint32_t index) {
  return index < testRosterCount ? &testRoster[index] : NULL;
}

GameAiRosterFliesHook G_Ai_RosterFlies = G_Ai_RosterFlies_Aces;

GameAiDrawRosterHook G_Ai_DrawRoster;

void G_Ai_GetRosterInfo(const GameClient *cl, const GameAiRoster *entry, char *info) {

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(entry->info, "aircraft", aircraft, sizeof(aircraft));

  *info = '\0';
  InfoString_Set(info, "aircraft", aircraft);
}

void G_ReportDamage(GameClient *cl, GameAircraftState *s) {
}

int32_t G_AircraftZones(const GameEntity *target, const Vec3 point, const Vec3 dir, PMoveZone *zones) {
  return 0;
}

void G_Ai_Profile_Event(const int32_t client, const char *event, const char *fmt, ...) {
}

bool G_Ai_Profile_Recording(void) {
  return false;
}

/**
 * @see tests_g_aces.h
 */
char testCenterPrinted[MAX_TEAMS][MAX_STRING_CHARS];

void G_TeamCenterPrint(const GameTeam *team, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  vsnprintf(testCenterPrinted[team - gameTeamList], sizeof(testCenterPrinted[0]), fmt, args);
  va_end(args);
}

/**
 * @see tests_g_aces.h
 */
int32_t testClientCenterPrints;

void G_ClientCenterPrint(const GameClient *cl, const char *fmt, ...) {
  testClientCenterPrints++;
}

/**
 * @see tests_g_aces.h
 */
GameEntity testAllocatedEntities[8];
int32_t testNumAllocatedEntities;

/**
 * @see tests_g_aces.h
 */
GameEntity *G_AllocEntity(const char *classname) {

  GameEntity *ent = &testAllocatedEntities[testNumAllocatedEntities++ % lengthof(testAllocatedEntities)];
  memset(ent, 0, sizeof(*ent));

  ent->inUse = true;
  ent->classname = classname;

  return ent;
}

void G_ClientRespawn(GameClient *cl, bool voluntary) {
}

/**
 * @see tests_g_aces.h
 */
int32_t testNumKills;

void G_Kill_f(GameClient *cl) {
  testNumKills++;
}

void G_ClientSpectate(GameClient *cl, bool voluntary) {
}

void G_ClientUserInfoChanged(GameClient *cl, const char *userInfo) {
}

void G_CollideAircraft(GameClient *cl) {
}

void G_ForgetTouches(const GameClient *cl) {
}

/**
 * @see tests_g_aces.h
 */
int32_t testAircraftHits;

void G_AircraftBreakWing(GameAircraftState *s, bool right) {
}

void G_AircraftHit(const GameEntity *inflictor, const Vec3 point, const Vec3 normal) {
  testAircraftHits++;
}

/**
 * @see tests_g_aces.h
 */
TestBlastEvent testBlast;

void G_AircraftBlast(const GameEntity *ent, GameAircraftEffect effect) {
  testBlast.entity = ent;
  testBlast.effect = effect;
  testBlast.count++;
}

/**
 * @see tests_g_aces.h
 */
TestCrashEvent testCrash;

void G_AircraftCrash(const Vec3 origin, const Vec3 velocity, int32_t entity) {
  testCrash.origin = origin;
  testCrash.velocity = velocity;
  testCrash.entity = entity;
  testCrash.count++;
}

/**
 * @see tests_g_aces.h
 */
bool testCrashKills;

void G_Damage(const GameDamage *damage) {

  GameEntity *target = damage->target;

  if (testCrashKills && target->client && damage->mod == MOD_FALLING && !target->dead) {
    target->dead = true;
    G_ClientLeaveBody_Aces(target->client, damage->mod, target->velocity);
  }
}

GameEntity *G_Find(GameEntity *from, ptrdiff_t field, const char *match) {
  return NULL;
}

bool G_FireWeapon(GameClient *cl) {
  return false;
}

GameEntity *testFreed;

void G_FreeEntity(GameEntity *ent) {
  testFreed = ent;
}

void G_RadiusDamage(GameEntity *inflictor, GameEntity *attacker, GameEntity *ignore, int32_t damage,
                    int32_t knockback, float radius, GameMeansOfDeath mod) {
}

GameTeam *G_RequestedTeam(const GameClient *cl) {
  return NULL;
}

GameTeam *G_TeamByName(const char *c) {

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    if (*gameTeamList[i].name && !Str_CaseCompare(gameTeamList[i].name, c)) {
      return &gameTeamList[i];
    }
  }

  return NULL;
}

GameTeam *G_SmallestTeam(void) {
  return NULL;
}

void G_SetSpawnPoints(GameSpawnPoints *points, const Vector *spawns) {
}

void G_ClientShotStats(GameClient *cl) {
}

void G_WeaponFired(GameClient *cl, uint32_t interval, uint32_t ammoNeeded) {
}

void G_SetAnimation(GameClient *cl, EntityAnimation anim, bool restart) {

  if (anim < ANIM_LEGS_WALKCR) {
    if (restart || cl->animation1Time <= gameLevel.time) {
      cl->entity->s.animation1 = anim;
      cl->animation1Time = gameLevel.time + 50;
    }
  } else {
    cl->entity->s.animation2 = anim;
  }
}

bool G_IsAnimation(GameClient *cl, EntityAnimation anim) {
  return ((anim < ANIM_LEGS_WALKCR ? cl->entity->s.animation1 : cl->entity->s.animation2) & ANIM_MASK_VALUE) == anim;
}

/**
 * @see tests_g_aces.h
 */
bool testGusts;

Vec3 G_WindAt(const Vec3 point) {
  return testGusts ? Pm_WindAt(point, 2.f) : Vec3_Zero();
}

bool G_WeatherClear(const Vec3 eye, const Vec3 point) {
  return true;
}

/**
 * @see tests_g_aces.h
 */
Vec3 testCloudCenter;
float testCloudRadius;

float G_CloudDensity(const Vec3 point) {
  return testCloudRadius > 0.f && Vec3_Distance(point, testCloudCenter) < testCloudRadius ? 1.f : 0.f;
}

float G_CloudDepth(const Vec3 a, const Vec3 b) {

  float depth = 0.f;
  const float step = Vec3_Distance(a, b) / 64.f;

  for (int32_t i = 0; i < 64; i++) {
    if (G_CloudDensity(Vec3_Mix(a, b, (i + .5f) / 64.f)) > 0.f) {
      depth += step;
    }
  }

  return depth;
}

bool G_CloudNear(const Vec3 point, float range, Vec3 *center) {

  if (testCloudRadius > 0.f && Vec3_Distance(point, testCloudCenter) - testCloudRadius < range) {
    *center = testCloudCenter;
    return true;
  }

  return false;
}

/**
 * @see tests_g_aces.h
 */
float testLight = 1.f;

float G_Light(void) {
  return testLight;
}

bool G_CanDamage(const GameEntity *targ, const GameEntity *inflictor) {
  return true;
}

bool G_Allows(int32_t realism) {
  return true;
}

/**
 * @see tests_g_aces.h
 */
Cvar testFriendlyFire = { .name = "g_friendlyFire" };
Cvar *g_friendlyFire = &testFriendlyFire;

/**
 * @see tests_g_aces.h
 */
Cvar testCheats = { .name = "g_cheats" };
Cvar *g_cheats = &testCheats;

static Cvar aiNoTarget = { .name = "g_aiNoTarget" };
Cvar *g_aiNoTarget = &aiNoTarget;

/**
 * @brief The common game's user info hooks, which aces installs its own over, and which do nothing.
 */
static void Test_ClientWillChangeUserInfo(GameClient *cl, const char *userInfo) {
}

static void Test_ClientDidChangeUserInfo(GameClient *cl) {
}

/**
 * @see tests_g_aces.h
 */
char testClientPrinted[MAX_STRING_CHARS];
int32_t testClientPrints;

/**
 * @see tests_g_aces.h
 */
void Test_ClientPrint(const GameClient *cl, const int32_t level, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  vsnprintf(testClientPrinted, sizeof(testClientPrinted), fmt, args);
  va_end(args);

  testClientPrints++;
}

/**
 * @see tests_g_aces.h
 */
int32_t testConfigStrings;

/**
 * @see tests_g_aces.h
 */
void Test_LinkEntity(GameEntity *ent) {
}

/**
 * @see tests_g_aces.h
 */
void Test_WriteByte(const int32_t c) {
}

/**
 * @see tests_g_aces.h
 */
void Test_WritePosition(const Vec3 pos) {
}

/**
 * @see tests_g_aces.h
 */
void Test_Multicast(const Vec3 org, Multicast to) {
}

/**
 * @see tests_g_aces.h
 */
char testFlightsString[MAX_STRING_CHARS];
char testMissionString[MAX_STRING_CHARS];

/**
 * @see tests_g_aces.h
 */
void Test_SetConfigString(const int32_t index, const char *string) {
  testConfigStrings++;

  if (index == CS_FLIGHTS) {
    Str_Copy(testFlightsString, string, sizeof(testFlightsString));
  }

  if (index == CS_MISSION) {
    Str_Copy(testMissionString, string, sizeof(testMissionString));
  }
}

/**
 * @see tests_g_aces.h
 */
int32_t testFlightCrewsAdded;

/**
 * @see tests_g_aces.h
 */
const GameAiRoster testFlightRoster[2] = { { .name = "Wenzl" }, { .name = "Udet" } };
const GameAiRoster *testFlightCrewRoster[4];

GameClient *G_Ai_Add(GameClient *cl, const GameAiRoster *roster, const char *userInfo) {
  if (testFlightCrewsAdded < (int32_t) lengthof(testFlightCrewRoster)) {
    testFlightCrewRoster[testFlightCrewsAdded] = roster;
  }
  testFlightCrewsAdded++;
  return cl;
}

const GameAiRoster *G_Ai_FindRoster(const char *name) {

  for (size_t i = 0; i < lengthof(testFlightRoster); i++) {
    if (!strcmp(testFlightRoster[i].name, name)) {
      return &testFlightRoster[i];
    }
  }

  return NULL;
}

bool G_Ai_RosterInGame(const GameAiRoster *entry);

/**
 * @see tests_g_aces.h
 */
const GameAiRoster testFlightGroup[1] = { { .name = "Sgt Hughes", .group = "airmen" } };

const GameAiRoster *G_Ai_FindGroupRoster(const char *group) {

  for (size_t i = 0; i < lengthof(testFlightGroup); i++) {
    if (!strcmp(testFlightGroup[i].group, group) && !G_Ai_RosterInGame(&testFlightGroup[i])) {
      return &testFlightGroup[i];
    }
  }

  return NULL;
}

bool G_Ai_RosterInGame(const GameAiRoster *entry) {

  for (int32_t i = 0; i < testFlightCrewsAdded && i < (int32_t) lengthof(testFlightCrewRoster); i++) {
    if (testFlightCrewRoster[i] == entry) {
      return true;
    }
  }

  G_ForEachClient(cl, {
    if (cl->ai && cl->ai->roster == entry) {
      return true;
    }
  });

  return false;
}

/**
 * @see tests_g_aces.h
 */
const GameTeam *testFlightCrewTeam;

const GameAiRoster *G_Ai_GetRoster(const GameClient *cl, const GameTeam *team, char *info) {
  testFlightCrewTeam = team;
  return NULL;
}

bool G_Ai_IsAllowed(const GameAiRoster *entry) {
  return true;
}

/**
 * @see tests_g_aces.h
 */
char testBroadcast[MAX_STRING_CHARS];

/**
 * @see tests_g_aces.h
 */
void Test_BroadcastPrint(const int32_t level, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  vsnprintf(testBroadcast, sizeof(testBroadcast), fmt, args);
  va_end(args);
}

static void Test_ScoreKill(GameClient *cl, GameEntity *killer, uint32_t mod) {
  if (killer && killer->client) {
    killer->client->persistent.frags += killer->client == cl ? -1 : 1;
  }
}

/**
 * @see tests_g_aces.h
 */
const char *const testNames[3] = { "Bertangles", "Vert-Galant", "Lille" };

static void Test_Debug(const DebugFlags debug, const char *func, const char *fmt, ...) {
}

static GameEntity spawnSpots[3];
static GameEntity *spawnPointers[3][1];

/**
 * @see tests_g_aces.h
 */
void Test_SetUpGame(void) {

  static Cvar aiSortie = { .name = "g_aiSortie" };
  g_aiSortie = &aiSortie;

  static Cvar vehicleLog = { .name = "g_vehicleLog" };
  g_vehicleLog = &vehicleLog;

  memset(&gi, 0, sizeof(gi));
  gi.Debug = Test_Debug;
  memset(&gameLevel, 0, sizeof(gameLevel));
  memset(testClients, 0, sizeof(testClients));
  memset(testEntities, 0, sizeof(testEntities));
  memset(gameAircraft, 0, sizeof(gameAircraft));
  memset(gamePilots, 0, sizeof(gamePilots));
  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  memset(gameBalloons, 0, sizeof(gameBalloons));
  memset(gameTeamList, 0, sizeof(gameTeamList));

  testLight = 1.f;
  testCloudRadius = 0.f;
  testNumAllocatedEntities = 0;
  memset(testAllocatedEntities, 0, sizeof(testAllocatedEntities));
  testCrashKills = false;
  memset(&testBlast, 0, sizeof(testBlast));

  gameTeamList[TEAM_RED].id = TEAM_RED;
  gameTeamList[TEAM_BLUE].id = TEAM_BLUE;

  testMaxClients.integer = TEST_CLIENTS;
  sv_maxClients = &testMaxClients;
  sv_maxEntities = &testMaxEntities;

  gameItems = items;
  gamePrevious.ClientScoreKill = Test_ScoreKill;
  gamePrevious.ClientWillChangeUserInfo = Test_ClientWillChangeUserInfo;
  gamePrevious.ClientDidChangeUserInfo = Test_ClientDidChangeUserInfo;

  testCheats.integer = 0;
  *testClientPrinted = '\0';
  testClientPrints = 0;
  *testBroadcast = '\0';

  memset(gameCaps, 0, sizeof(gameCaps));
  gameNumCaps = 0;

  memset(&gameScenario, 0, sizeof(gameScenario));

  for (int32_t i = 0; i < TEST_CLIENTS; i++) {
    testClients[i].ps.client = i;
    testClients[i].entity = &testEntities[i];
    testEntities[i].client = &testClients[i];
    ge.clients[i] = &testClients[i];
  }

  gameNumAerodromes = lengthof(testNames);

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    GameAerodrome *a = &gameAerodromes[i];
    Str_Copy(a->name, testNames[i], sizeof(a->name));

    spawnPointers[i][0] = &spawnSpots[i];
    a->spawnPoints.count = 1;
    a->spawnPoints.spots = spawnPointers[i];
  }
}

/**
 * @see tests_g_aces.h
 */
GameClient *Test_Client(int32_t n, const char *key, const char *value) {

  GameClient *cl = &testClients[n];
  cl->inUse = true;
  testEntities[n].inUse = true;

  if (key) {
    ck_assert(InfoString_Set(cl->persistent.userInfo, key, value));
  }

  return cl;
}

/**
 * @see tests_g_aces.h
 */
int32_t Test_TeamAircraft(const GameTeam *team, const GameTeam *other) {

  Test_ForEachAeroplane(i) {
    if (Pm_AircraftAllowed(i, team->id) && !Pm_AircraftAllowed(i, other->id)) {
      return i;
    }
  }

  return -1;
}

/**
 * @see tests_g_aces.h
 */
int32_t testScenarioWarnings;
bool testScenarioField;

/**
 * @see tests_g_aces.h
 */
void Test_ScenarioWarn(const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  fprintf(stderr, "%s: ", func);
  vfprintf(stderr, fmt, args);
  va_end(args);

  testScenarioWarnings++;
}

/**
 * @see tests_g_aces.h
 */
void Test_ScenarioSetModel(GameEntity *ent, const char *name) {
}

/**
 * @see tests_g_aces.h
 */
void Test_ScenarioLinkEntity(GameEntity *ent) {
}

/**
 * @see tests_g_aces.h
 */
int32_t Test_ScenarioBoxContents(const Box3 bounds) {
  return testScenarioField ? CONTENTS_SOLID : 0;
}

/**
 * @see tests_g_aces.h
 */
void Test_EnumerateScenarios(const char *path, void *data) {

  TestScenarios *scenarios = data;

  if (Cm_ScenarioKind(Basename(path)) != SCENARIO_PART) {
    ck_assert_int_lt(scenarios->count, 64);
    Str_Copy(scenarios->paths[scenarios->count++], path, MAX_QPATH);
  }
}

/**
 * @see tests_g_aces.h
 */
GameEntity testPieceEntity;
GameEntity testTargetEntities[3];

/**
 * @see tests_g_aces.h
 */
CollisionTrace Test_OpenTrace(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {
  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @see tests_g_aces.h
 */
GameAiPilot *Test_CloudBot(int32_t n, GameTeam *team, int32_t aircraft, const Vec3 origin) {

  GameClient *cl = Test_Client(n, NULL, NULL);
  gi.Trace = Test_OpenTrace;
  gameLevel.teams = true;

  cl->persistent.team = team;
  cl->ps.pmState.type = PM_NORMAL;
  cl->ps.pmState.flags = 0;
  cl->entity->s.origin = origin;
  cl->entity->health = cl->entity->maxHealth = 100;
  cl->inventory[AMMO_FUEL] = INT16_MAX;
  cl->inventory[AMMO_BULLETS] = Pm_Aircraft(aircraft)->bullets * Pm_Aircraft(aircraft)->numGuns;

  GameAircraftState *s = &gameAircraft[n];
  s->index = aircraft;
  s->engine = s->airframe = 1.f;

  GameAiPilot *p = &gamePilots[n];
  p->direction = MakeVec3(1.f, 0.f, 0.f);
  p->throttle = .7f;

  return p;
}

/**
 * @see tests_g_aces.h
 */
int32_t Test_ArmedAircraft(void) {

  Test_ForEachAeroplane(i) {
    if (Pm_Aircraft(i)->numGuns > 0) {
      return i;
    }
  }

  ck_abort_msg("no armed aircraft");
  return -1;
}

/**
 * @see tests_g_aces.h
 */
int32_t Test_CrewedAircraft(int32_t fighter) {

  const PMoveAircraft *a = Pm_Aircraft(fighter);

  Test_ForEachAeroplane(i) {
    const PMoveAircraft *b = Pm_Aircraft(i);
    if (b->numSeats > 1 && Pm_FormationSpeed(Minf(a->maxSpeed, b->maxSpeed), Maxf(a->stallSpeed, b->stallSpeed)) > 0.f) {
      return i;
    }
  }

  ck_abort_msg("no crewed aircraft");
  return -1;
}

/**
 * @see tests_g_aces.h
 */
GameAi testGameAi;

/**
 * @see tests_g_aces.h
 */
GameAiPilot *Test_FlightBot(int32_t n, GameTeam *team, int32_t aircraft, const Vec3 origin) {

  GameAiPilot *p = Test_CloudBot(n, team, aircraft, origin);
  testClients[n].ai = &testGameAi;
  testGameAi.personality.aggression = .72f;

  return p;
}

/**
 * @see tests_g_aces.h
 */
const Entity testNoKeys = { .string = "" };

/**
 * @see tests_g_aces.h
 */
const Entity *Test_NoWorldspawn(void) {
  return &testNoKeys;
}

/**
 * @see tests_g_aces.h
 */
const CollisionBsp *Test_NoBsp(void) {
  return NULL;
}

static const Entity chartBounds = { .string = "-8000 -8000 8000 8000" };

/**
 * @see tests_g_aces.h
 */
const Entity *Test_ChartBounds(const Entity *entity, const char *key) {
  return strcmp(key, "chart_bounds") ? &testNoKeys : &chartBounds;
}

/**
 * @see tests_g_aces.h
 */
uint8_t testGround[512 * 512];
int32_t testGroundLoads;

/**
 * @see tests_g_aces.h
 */
int64_t Test_LoadGround(const char *filename, void **buffer) {
  if (strcmp(filename, "charts/fixture/teams.dat")) {
    return -1;
  }

  testGroundLoads++;
  *buffer = testGround;
  return sizeof(testGround);
}

/**
 * @see tests_g_aces.h
 */
void Test_FreeGround(void *buffer) {
}

/**
 * @see tests_g_aces.h
 */
int32_t Test_ModelIndex(const char *name) {
  return 1;
}

/**
 * @see tests_g_aces.h
 */
void Test_WriteDir(const Vec3 dir) {
}

/**
 * @see tests_g_aces.h
 */
void Test_WriteShort(const int32_t c) {
}

/**
 * @see tests_g_aces.h
 */
void Test_Warn(const char *func, const char *fmt, ...) {
}

static void Test_Print(const char *fmt, ...) {
}

/**
 * @see tests_g_aces.h
 */
GameGroundGun *Test_SpawnGun(const char *string, void (*Spawn)(GameEntity *ent, const GameTeam *team), const GameTeam *team) {

  gi.EntityValue = Entity_Value;
  gi.Trace = Test_OpenTrace;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.WriteDir = Test_WriteDir;
  gi.Multicast = Test_Multicast;
  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Warn = Test_Warn;
  gi.Print = Test_Print;

  memset(gameGroundGuns, 0, sizeof(gameGroundGuns));
  gameNumGroundGuns = 0;

  memset(&testPieceEntity, 0, sizeof(testPieceEntity));
  testPieceEntity.inUse = true;

  List *defs = Entity_LoadAll(string);
  const Entity *def = defs->head->element;

  testPieceEntity.def = def;
  testPieceEntity.classname = Entity_Value(def, "classname")->string;
  testPieceEntity.model = Entity_Value(def, "model")->nullableString;
  testPieceEntity.spawnFlags = Entity_Value(def, "spawnflags")->integer;

  Spawn(&testPieceEntity, team);

  testPieceEntity.def = NULL;
  testPieceEntity.classname = NULL;
  testPieceEntity.model = NULL;

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  ck_assert_int_eq(gameNumGroundGuns, 1);
  return &gameGroundGuns[0];
}

/**
 * @see tests_g_aces.h
 */
GameClient *Test_Flier(int32_t n, GameTeam *team, const Vec3 origin, const Vec3 velocity) {

  GameClient *cl = Test_Client(n, NULL, NULL);
  cl->persistent.team = team;
  cl->ps.pmState.type = PM_NORMAL;
  cl->ps.pmState.velocity = velocity;
  cl->entity->s.origin = origin;

  return cl;
}

/**
 * @see tests_g_aces.h
 */
CollisionTrace Test_TraceGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  if (start.z < 0.f) {
    tr.startSolid = true;
    tr.fraction = 0.f;
    tr.end = start;
  } else if (end.z < 0.f) {
    tr.fraction = start.z / (start.z - end.z);
    tr.end = Vec3_Mix(start, end, tr.fraction);
  }

  return tr;
}

/**
 * @see tests_g_aces.h
 */
CollisionTrace Test_TraceFloorBox(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {
  return Test_TraceFloor(start, end, bounds);
}

/**
 * @see tests_g_aces.h
 */
void Test_NoClientDidMove(GameClient *cl, const PMoveCmd *cmd) {
}

/**
 * @see tests_g_aces.h
 */
void Test_RunThinks(void) {

  for (size_t j = 0; j < lengthof(testAllocatedEntities); j++) {
    GameEntity *e = &testAllocatedEntities[j];
    if (e->inUse && e->Think && e->nextThink && e->nextThink <= gameLevel.time) {
      e->nextThink = 0;
      e->Think(e);
    }
  }
}

/**
 * @see tests_g_aces.h
 */
GameEntity testBalloonEntity;

/**
 * @see tests_g_aces.h
 */
GameBalloon *Test_SpawnBalloon(const char *string, const GameTeam *team) {

  gi.EntityValue = Entity_Value;
  gi.Trace = Test_OpenTrace;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Warn = Test_Warn;

  memset(gameBalloons, 0, sizeof(gameBalloons));

  memset(&testBalloonEntity, 0, sizeof(testBalloonEntity));
  testBalloonEntity.inUse = true;

  List *defs = Entity_LoadAll(string);
  testBalloonEntity.def = defs->head->element;
  testBalloonEntity.classname = Entity_Value(testBalloonEntity.def, "classname")->string;

  G_func_balloon(&testBalloonEntity, team);

  testBalloonEntity.def = NULL;
  testBalloonEntity.classname = NULL;

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  GameBalloon *b = G_Balloon(&testBalloonEntity);
  ck_assert_ptr_nonnull(b);
  return b;
}

/**
 * @see tests_g_aces.h
 */
void Test_Heading(int32_t n, GameAiPilot *p) {

  p->flying = p->departed = true;
  testClients[n].angles = testClients[n].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
  testClients[n].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
  gameAircraft[n].elevator = gameAircraft[n].ailerons = gameAircraft[n].rudder = 1.f;
}
