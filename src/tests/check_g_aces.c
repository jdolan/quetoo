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

#include "tests_aces.h"
#include "collision/collision.h"

/**
 * @file
 * @brief The aces server module's pilots: where they spawn, in what, with what loadout, and who is
 * credited with downing whom. The module's own files are linked in as they are, with no server and no
 * level; `gi` is a bag of nothing, and the few functions of the rest of the game module that they
 * reach, `G_OnSameTeam` and `G_UseWeapon` among them, are stubbed here, as check_g_race.c stubs its
 * own.
 */

Quetoo quetoo;
GameImport gi;
GameExport ge;
GameLevel gameLevel;
GameTeam gameTeamList[MAX_TEAMS];
GameItem *gameItems;
Cvar *sv_maxClients;
Cvar *sv_maxEntities;
GameAcesHooks gamePrevious;

static Cvar maxClients = { .name = "sv_maxClients" };
static GameItem items[16];

#define TEST_CLIENTS 5

static GameClient clients[TEST_CLIENTS];
static GameEntity entities[TEST_CLIENTS];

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
 * @brief The roster that the draw's tests give, which is empty for the rest.
 */
static const GameAiRoster *testRoster;
static uint32_t testRosterCount;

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
 * @brief What each team was last told on their screens.
 */
static char centerPrinted[MAX_TEAMS][MAX_STRING_CHARS];

void G_TeamCenterPrint(const GameTeam *team, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  vsnprintf(centerPrinted[team - gameTeamList], sizeof(centerPrinted[0]), fmt, args);
  va_end(args);
}

/**
 * @brief The entities that the tests' guns fire, which G_AllocEntity hands out in turn, and how many it
 * has handed out.
 */
static GameEntity allocatedEntities[8];
static int32_t numAllocatedEntities;

GameEntity *G_AllocEntity(const char *classname) {

  GameEntity *ent = &allocatedEntities[numAllocatedEntities++ % lengthof(allocatedEntities)];
  memset(ent, 0, sizeof(*ent));

  ent->inUse = true;
  ent->classname = classname;

  return ent;
}

void G_ClientRespawn(GameClient *cl, bool voluntary) {
}

/**
 * @brief The `kill`s that the game under test gave its clients.
 */
static int32_t numKills;

void G_Kill_f(GameClient *cl) {
  numKills++;
}

void G_ClientSpectate(GameClient *cl, bool voluntary) {
}

void G_ClientUserInfoChanged(GameClient *cl, const char *userInfo) {
}

void G_CollideAircraft(GameClient *cl) {
}

void G_ForgetTouches(const GameClient *cl) {
}

static int32_t aircraftHits;

void G_AircraftHit(const GameEntity *inflictor, const Vec3 point, const Vec3 normal) {
  aircraftHits++;
}

/**
 * @brief True if a crash kills its pilot, and leaves their wreck, as the game's damage does: only the
 * crash tests ask it.
 */
static bool crashKills;

void G_Damage(const GameDamage *damage) {

  GameEntity *target = damage->target;

  if (crashKills && target->client && damage->mod == MOD_FALLING && !target->dead) {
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

void G_FreeEntity(GameEntity *ent) {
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
 * @brief Whether the air moves at a place, gusts and eddies and all, as the level's wind blows it.
 */
static bool testGusts;

Vec3 G_WindAt(const Vec3 point) {
  return testGusts ? Pm_WindAt(point, 2.f) : Vec3_Zero();
}

bool G_WeatherClear(const Vec3 eye, const Vec3 point) {
  return true;
}

/**
 * @brief The test's one cloud, a sphere, none if its radius is zero.
 */
static Vec3 testCloudCenter;
static float testCloudRadius;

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
 * @brief How light it is, which the tests set: the day's, unless a test says otherwise.
 */
static float light = 1.f;

float G_Light(void) {
  return light;
}

bool G_CanDamage(const GameEntity *targ, const GameEntity *inflictor) {
  return true;
}

bool G_Allows(int32_t realism) {
  return true;
}

static Cvar friendlyFire = { .name = "g_friendlyFire" };
Cvar *g_friendlyFire = &friendlyFire;

static Cvar cheats = { .name = "g_cheats" };
Cvar *g_cheats = &cheats;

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
 * @brief What the server last told a client, and how many times it told them anything.
 */
static char clientPrinted[MAX_STRING_CHARS];
static int32_t clientPrints;

static void Test_ClientPrint(const GameClient *cl, const int32_t level, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  vsnprintf(clientPrinted, sizeof(clientPrinted), fmt, args);
  va_end(args);

  clientPrints++;
}

/**
 * @brief What an artillery piece's destruction calls of `gi`: it links its entity, tells the clients of
 * it, publishes itself, and the credit is announced. The configstrings published are counted.
 */
static int32_t configStrings;

static void Test_LinkEntity(GameEntity *ent) {
}

static void Test_WriteByte(const int32_t c) {
}

static void Test_WritePosition(const Vec3 pos) {
}

static void Test_Multicast(const Vec3 org, Multicast to) {
}

static char flightsString[MAX_STRING_CHARS];
static char missionString[MAX_STRING_CHARS];

static void Test_SetConfigString(const int32_t index, const char *string) {
  configStrings++;

  if (index == CS_FLIGHTS) {
    Str_Copy(flightsString, string, sizeof(flightsString));
  }

  if (index == CS_MISSION) {
    Str_Copy(missionString, string, sizeof(missionString));
  }
}

/**
 * @brief The bots that the flights added, and the roster entries that they were asked for, which the
 * tests do not connect: a flight's crew is only counted.
 */
static int32_t flightCrewsAdded;

/**
 * @brief The roster that a flight may name, and the entries that its crews were given.
 */
static const GameAiRoster flightRoster[] = { { .name = "Wenzl" }, { .name = "Udet" } };
static const GameAiRoster *flightCrewRoster[4];

GameClient *G_Ai_Add(GameClient *cl, const GameAiRoster *roster, const char *userInfo) {
  if (flightCrewsAdded < (int32_t) lengthof(flightCrewRoster)) {
    flightCrewRoster[flightCrewsAdded] = roster;
  }
  flightCrewsAdded++;
  return cl;
}

const GameAiRoster *G_Ai_FindRoster(const char *name) {

  for (size_t i = 0; i < lengthof(flightRoster); i++) {
    if (!strcmp(flightRoster[i].name, name)) {
      return &flightRoster[i];
    }
  }

  return NULL;
}

bool G_Ai_RosterInGame(const GameAiRoster *entry);

/**
 * @brief The group that a flight may name.
 */
static const GameAiRoster flightGroup[] = { { .name = "Sgt Hughes", .group = "airmen" } };

const GameAiRoster *G_Ai_FindGroupRoster(const char *group) {

  for (size_t i = 0; i < lengthof(flightGroup); i++) {
    if (!strcmp(flightGroup[i].group, group) && !G_Ai_RosterInGame(&flightGroup[i])) {
      return &flightGroup[i];
    }
  }

  return NULL;
}

bool G_Ai_RosterInGame(const GameAiRoster *entry) {

  for (int32_t i = 0; i < flightCrewsAdded && i < (int32_t) lengthof(flightCrewRoster); i++) {
    if (flightCrewRoster[i] == entry) {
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

static const GameTeam *flightCrewTeam;

const GameAiRoster *G_Ai_GetRoster(const GameClient *cl, const GameTeam *team, char *info) {
  flightCrewTeam = team;
  return NULL;
}

bool G_Ai_IsAllowed(const GameAiRoster *entry) {
  return true;
}

/**
 * @brief What the server last told everyone.
 */
static char broadcast[MAX_STRING_CHARS];

static void Test_BroadcastPrint(const int32_t level, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  vsnprintf(broadcast, sizeof(broadcast), fmt, args);
  va_end(args);
}

static void Test_ScoreKill(GameClient *cl, GameEntity *killer, uint32_t mod) {
  if (killer && killer->client) {
    killer->client->persistent.frags += killer->client == cl ? -1 : 1;
  }
}

/**
 * @brief The names that the tests give the aerodromes.
 */
static const char *const names[] = { "Bertangles", "Vert-Galant", "Lille" };

static void Test_Debug(const DebugFlags debug, const char *func, const char *fmt, ...) {
}

static GameEntity spawnSpots[3];
static GameEntity *spawnPointers[3][1];

/**
 * @brief Setup fixture: four clients, none in use, and the roster's aerodromes, all open and of no
 * team.
 */
static void setup(void) {

  memset(&gi, 0, sizeof(gi));
  gi.Debug = Test_Debug;
  memset(&gameLevel, 0, sizeof(gameLevel));
  memset(clients, 0, sizeof(clients));
  memset(entities, 0, sizeof(entities));
  memset(gameAircraft, 0, sizeof(gameAircraft));
  memset(gamePilots, 0, sizeof(gamePilots));
  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  memset(gameBalloons, 0, sizeof(gameBalloons));
  memset(gameTeamList, 0, sizeof(gameTeamList));

  light = 1.f;
  testCloudRadius = 0.f;
  numAllocatedEntities = 0;
  memset(allocatedEntities, 0, sizeof(allocatedEntities));
  crashKills = false;

  gameTeamList[TEAM_RED].id = TEAM_RED;
  gameTeamList[TEAM_BLUE].id = TEAM_BLUE;

  maxClients.integer = TEST_CLIENTS;
  sv_maxClients = &maxClients;

  gameItems = items;
  gamePrevious.ClientScoreKill = Test_ScoreKill;
  gamePrevious.ClientWillChangeUserInfo = Test_ClientWillChangeUserInfo;
  gamePrevious.ClientDidChangeUserInfo = Test_ClientDidChangeUserInfo;

  cheats.integer = 0;
  *clientPrinted = '\0';
  clientPrints = 0;
  *broadcast = '\0';

  memset(gameCaps, 0, sizeof(gameCaps));
  gameNumCaps = 0;

  memset(&gameScenario, 0, sizeof(gameScenario));

  for (int32_t i = 0; i < TEST_CLIENTS; i++) {
    clients[i].ps.client = i;
    clients[i].entity = &entities[i];
    entities[i].client = &clients[i];
    ge.clients[i] = &clients[i];
  }

  gameNumAerodromes = lengthof(names);

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    GameAerodrome *a = &gameAerodromes[i];
    Str_Copy(a->name, names[i], sizeof(a->name));

    spawnPointers[i][0] = &spawnSpots[i];
    a->spawnPoints.count = 1;
    a->spawnPoints.spots = spawnPointers[i];
  }
}

/**
 * @brief Puts the client in the game, and sets its userinfo.
 */
static GameClient *Test_Client(int32_t n, const char *key, const char *value) {

  GameClient *cl = &clients[n];
  cl->inUse = true;
  entities[n].inUse = true;

  if (key) {
    ck_assert(InfoString_Set(cl->persistent.userInfo, key, value));
  }

  return cl;
}

/**
 * @return The index of an aircraft that the team may fly, and the other may not, or -1.
 */
static int32_t Test_TeamAircraft(const GameTeam *team, const GameTeam *other) {

  Test_ForEachAeroplane(i) {
    if (Pm_AircraftAllowed(i, team->id) && !Pm_AircraftAllowed(i, other->id)) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief A pilot who spawned earlier in the same frame holds their spawn point, though their movement is
 * not yet PM_NORMAL, which only their first move makes it: the next pilot is given another point, rather
 * than spawned into them.
 */
START_TEST(spawn_point_taken_this_frame) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[1].s.origin = MakeVec3(500.f, 0.f, 1000.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  GameClient *first = Test_Client(0, NULL, NULL);
  first->ps.pmState.type = PM_DEAD;
  entities[0].solid = SOLID_BOX;
  entities[0].s.origin = spots[0].s.origin;

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], 0, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }
} END_TEST

/**
 * @brief A pilot who spawned earlier in the same frame stands where G_ClientSpawn put them, the step
 * height above their spawn point, facing as the point faces, which their entity's angles do not yet: the
 * next pilot, in an aircraft whose wingspan is less than that height, is still given another point. At a
 * level's start every bot spawns in one frame, and two fighters given one point collided as they arrived.
 */
START_TEST(spawn_point_taken_this_frame_lifted) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[0].s.angles = MakeVec3(0.f, 180.f, 0.f);
  spots[1].s.origin = MakeVec3(500.f, 0.f, 1000.f);
  spots[1].s.angles = MakeVec3(0.f, 180.f, 0.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  // the smallest aircraft there is, whose wingspan the step height exceeds by more than the room
  int32_t index = 0;
  for (int32_t i = 1; i < Pm_NumAircraft(); i++) {
    if (Pm_Wingspan(Pm_Aircraft(i)) < Pm_Wingspan(Pm_Aircraft(index))) {
      index = i;
    }
  }
  ck_assert_float_lt(Pm_Wingspan(Pm_Aircraft(index)), PM_STEP_HEIGHT - 5.f);

  GameClient *first = Test_Client(0, NULL, NULL);
  first->ps.pmState.type = PM_DEAD;
  first->ps.pmState.flags = PMF_TIME_TELEPORT;
  first->ps.pmState.viewAngles = spots[0].s.angles;
  gameAircraft[0].index = index;
  entities[0].solid = SOLID_BOX;
  entities[0].s.origin = Vec3_Fmaf(spots[0].s.origin, PM_STEP_HEIGHT, Vec3_Up());

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], index, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }
} END_TEST

/**
 * @brief A pilot who spawned a moment ago, and has flown a little way at the height that they were lifted
 * to, still holds their spawn point: the next is lifted to the same height, and would spawn into them.
 */
START_TEST(spawn_point_taken_a_moment_ago) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[1].s.origin = MakeVec3(500.f, 0.f, 1000.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  const int32_t index = Pm_AircraftIndex("sopwith-camel");
  ck_assert_int_ge(index, 0);

  GameClient *first = Test_Client(0, NULL, NULL);
  first->ps.pmState.type = PM_NORMAL;
  gameAircraft[0].index = index;
  entities[0].solid = SOLID_BOX;
  entities[0].s.origin = MakeVec3(2.f, 0.f, 1000.f + PM_STEP_HEIGHT);
  entities[0].velocity = MakeVec3(50.f, 0.f, 0.f);

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], index, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }
} END_TEST

/**
 * @brief A spawn point that an aircraft flying through is about to pass is not clear, though it is far
 * from it now: the pilot is given the one that it will not pass, every time; and with none clear, the
 * spawn is still given, along the one that is clearest.
 */
START_TEST(spawn_point_in_the_way) {

  GameEntity spots[2];
  memset(spots, 0, sizeof(spots));
  GameEntity *pointers[] = { &spots[0], &spots[1] };
  spots[0].s.origin = MakeVec3(0.f, 0.f, 1000.f);
  spots[1].s.origin = MakeVec3(0.f, 500.f, 1000.f);

  gameAerodromes[0].spawnPoints.count = lengthof(pointers);
  gameAerodromes[0].spawnPoints.spots = pointers;

  // an aircraft 60 m behind the first point, flying at it at 100 m/s
  Test_Client(0, NULL, NULL);
  entities[0].solid = SOLID_BOX;
  entities[0].s.origin = MakeVec3(-60.f, 0.f, 1000.f);
  entities[0].velocity = MakeVec3(100.f, 0.f, 0.f);

  GameClient *next = Test_Client(1, NULL, NULL);

  for (int32_t i = 0; i < 32; i++) {
    GameClientSpawn spawn;
    memset(&spawn, 0, sizeof(spawn));

    ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], 0, &spawn), &gameAerodromes[0]);
    ck_assert(Vec3_Equal(spawn.origin, spots[1].s.origin));
  }

  // with it in the way of the only point there is, that is given anyway
  gameNumAerodromes = 1;
  gameAerodromes[0].spawnPoints.count = 1;
  spots[1].s.origin = spots[0].s.origin;

  GameClientSpawn spawn;
  memset(&spawn, 0, sizeof(spawn));
  ck_assert_ptr_eq(G_SpawnChoice(next, &gameAerodromes[0], 0, &spawn), &gameAerodromes[0]);
  ck_assert(Vec3_Equal(spawn.origin, spots[0].s.origin));
} END_TEST

/**
 * @brief A pilot's `spawn` setting names an aerodrome, whatever its case, and gets it.
 */
START_TEST(spawn_names_aerodrome)
  {
    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      const GameClient *cl = Test_Client(0, "spawn", names[i]);
      ck_assert_ptr_eq(&gameAerodromes[i], G_SpawnAerodrome(cl));
    }

    const GameClient *cl = Test_Client(0, "spawn", "LILLE");
    ck_assert_ptr_eq(&gameAerodromes[2], G_SpawnAerodrome(cl));
  }
END_TEST

/**
 * @brief `any`, a name that is none's, or no setting at all, is any of the aerodromes that are open,
 * and an aerodrome with no spawn point is never one.
 */
START_TEST(spawn_any_is_an_open_aerodrome)
  {
    gameAerodromes[1].spawnPoints.count = 0;

    const char *settings[] = { "any", "Nowhere", NULL };

    for (size_t s = 0; s < lengthof(settings); s++) {
      memset(clients[0].persistent.userInfo, 0, sizeof(clients[0].persistent.userInfo));
      const GameClient *cl = settings[s] ? Test_Client(0, "spawn", settings[s]) : Test_Client(0, NULL, NULL);

      bool seen[3] = { 0 };
      for (int32_t i = 0; i < 100; i++) {
        const GameAerodrome *a = G_SpawnAerodrome(cl);
        ck_assert_ptr_nonnull(a);
        ck_assert_ptr_ne(&gameAerodromes[1], a);
        seen[a - gameAerodromes] = true;
      }

      ck_assert(seen[0] && seen[2]);
    }

    // the one that is named is not open
    const GameClient *cl = Test_Client(0, "spawn", names[1]);
    ck_assert_ptr_ne(&gameAerodromes[1], G_SpawnAerodrome(cl));
  }
END_TEST

/**
 * @brief A level with no aerodrome open has none to spawn at.
 */
START_TEST(spawn_none_open)
  {
    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      gameAerodromes[i].spawnPoints.count = 0;
    }

    ck_assert_ptr_null(G_SpawnAerodrome(Test_Client(0, "spawn", names[0])));
    ck_assert_ptr_null(G_SpawnAerodrome(Test_Client(1, NULL, NULL)));
  }
END_TEST

/**
 * @brief In team play, a pilot spawns at their own team's aerodromes and those of no team's, whatever
 * their `spawn` setting names.
 */
START_TEST(spawn_team_play)
  {
    gameLevel.teams = true;

    gameAerodromes[0].team = &gameTeamList[TEAM_RED];
    gameAerodromes[1].team = &gameTeamList[TEAM_BLUE];

    GameClient *cl = Test_Client(0, "spawn", names[1]);
    cl->persistent.team = &gameTeamList[TEAM_RED];

    // the other team's is not open to them
    for (int32_t i = 0; i < 50; i++) {
      ck_assert_ptr_ne(&gameAerodromes[1], G_SpawnAerodrome(cl));
    }

    // their own is
    Test_Client(0, "spawn", names[0]);
    ck_assert_ptr_eq(&gameAerodromes[0], G_SpawnAerodrome(cl));

    // and so is the one of no team's
    Test_Client(0, "spawn", names[2]);
    ck_assert_ptr_eq(&gameAerodromes[2], G_SpawnAerodrome(cl));

    // outside team play, all are
    gameLevel.teams = false;
    Test_Client(0, "spawn", names[1]);
    ck_assert_ptr_eq(&gameAerodromes[1], G_SpawnAerodrome(cl));
  }
END_TEST

/**
 * @brief A pilot flies the aircraft that their `aircraft` names, if the aerodrome keeps it.
 */
START_TEST(spawn_aircraft_is_asked)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);

    Test_ForEachAeroplane(i) {
      char aircraft[MAX_QPATH];
      Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(i)->name);

      const GameClient *cl = Test_Client(0, "aircraft", aircraft);
      ck_assert_int_eq(i, G_AircraftIndex(cl));
      ck_assert_int_eq(i, G_SpawnAircraft(cl, &gameAerodromes[0]));
      ck_assert_int_eq(i, G_SpawnAircraft(cl, NULL));
    }
  }
END_TEST

static void Test_PrepareSpawn(GameClient *cl, GameClientSpawn *spawn) {
}

/**
 * @brief An aircraft that a pilot is given starts with no wakes laid: those of the aircraft before it ended
 * where it flew, and would be closed from there, as a long streak that others fly through.
 */
START_TEST(spawn_aircraft_clears_wakes)
  {
    GameClient *cl = Test_Client(0, "aircraft", va("%s/default", Pm_Aircraft(0)->name));

    GameAircraftState *s = &gameAircraft[cl->ps.client];
    s->wakes[0][0].t1 = s->wakes[0][1].t1 = 123456;
    s->wakes[1][1].end = MakeVec3(9000.f, 0.f, 0.f);

    GameClientSpawn spawn = { 0 };
    gamePrevious.PrepareSpawn = Test_PrepareSpawn;
    G_PrepareSpawn_Aces(cl, &spawn);
    gamePrevious.PrepareSpawn = NULL;

    for (int32_t p = 0; p < MAX_AIRCRAFT_PROPELLERS; p++) {
      for (int32_t w = 0; w < 2; w++) {
        ck_assert_int_eq(0, s->wakes[p][w].t1);
        ck_assert(Vec3_Equal(Vec3_Zero(), s->wakes[p][w].end));
      }
    }
  }
END_TEST

/**
 * @brief A dead engine windmills with the air through its propeller, not the ground under it: a wreck that drifts
 * with a gale turns down, and one that falls through still air at the same ground speed turns up.
 */
START_TEST(wreck_windmills_with_the_air)
  {
    const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("sopwith-camel"));
    const Vec3 gale = MakeVec3(30.f, 0.f, 0.f);

    float drifting = 0.f, falling = 0.f;
    for (int32_t i = 0; i < 400; i++) {
      drifting = G_WreckWindmill(a, drifting, gale, gale, .05f);
      falling = G_WreckWindmill(a, falling, gale, Vec3_Zero(), .05f);
    }

    ck_assert_float_lt(drifting, 1.f);
    ck_assert_float_gt(falling, 100.f);
  }
END_TEST

/**
 * @brief A pilot's client info ends with the aircraft they fly, in the livery their `aircraft` asks
 * for if it is of that aircraft, and else in its default; a spectator's names none.
 */
START_TEST(client_info_is_the_aircraft)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 1);

    char info[MAX_INFO_STRING_STRING];

    GameClient *cl = Test_Client(0, "aircraft", va("%s/red", Pm_Aircraft(1)->name));
    gameAircraft[0].index = 1;

    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/red", Pm_Aircraft(1)->name), info);

    // the aircraft they fly, not the one they ask for, which waits for their next spawn
    gameAircraft[0].index = 0;
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/default", Pm_Aircraft(0)->name), info);

    // a livery is a name, and not a way out of the aircraft's directory
    Test_Client(0, "aircraft", va("%s/../red", Pm_Aircraft(0)->name));
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/default", Pm_Aircraft(0)->name), info);

    // a bot flies the livery its roster entry names, as a player the one they chose, and so does a crew
    // whose seat names its aircraft alone; else it flies the default
    GameAiRoster entry = { .name = "Udet" };
    InfoString_Set(entry.info, "aircraft", va("%s/blue", Pm_Aircraft(1)->name));
    struct GameAi bot = { .roster = &entry };
    cl->ai = &bot;
    gameAircraft[0].index = 1;
    Test_Client(0, "aircraft", va("%s/red", Pm_Aircraft(1)->name));
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/red", Pm_Aircraft(1)->name), info);

    Test_Client(0, "aircraft", Pm_Aircraft(1)->name);
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/blue", Pm_Aircraft(1)->name), info);

    InfoString_Set(entry.info, "aircraft", va("%s/blue", Pm_Aircraft(0)->name));
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq(va("\\%s/default", Pm_Aircraft(1)->name), info);
    cl->ai = NULL;

    cl->persistent.spectator = true;
    G_ClientInfo_Aces(cl, cl->persistent.userInfo, info, sizeof(info));
    ck_assert_str_eq("\\", info);
  }
END_TEST

/**
 * @brief An aircraft that the aerodrome does not keep is not flown from it: the pilot is given an armed
 * one that it does, the first for a player, and one of them for a bot.
 */
START_TEST(spawn_aircraft_is_kept)
  {
    // an aerodrome that keeps only the second aircraft
    ck_assert_int_gt(Pm_NumAircraft(), 2);
    const int32_t kept = 1;
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(kept)->name, sizeof(gameAerodromes[0].aircraft));

    char aircraft[MAX_QPATH];
    Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(0)->name);

    GameClient *cl = Test_Client(0, "aircraft", aircraft);

    const int32_t spawned = G_SpawnAircraft(cl, &gameAerodromes[0]);
    ck_assert_int_eq(kept, spawned);

    struct GameAi bot;
    cl->ai = &bot;
    for (int32_t i = 0; i < 20; i++) {
      ck_assert_int_eq(kept, G_SpawnAircraft(cl, &gameAerodromes[0]));
    }
  }
END_TEST

/**
 * @brief A bot whose own machines the field does not keep crews its two-seater while fewer than one in
 * four of the bots fly one, and otherwise flies its armed aircraft, as a player does.
 */
START_TEST(bot_crews_two_seater)
  {
    int32_t twoSeater = -1, armed = -1, asked = -1;
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      if (twoSeater < 0 && a->numGuns == 0 && a->crew == 2) {
        twoSeater = i;
      } else if (armed < 0 && a->numGuns > 0) {
        armed = i;
      } else if (asked < 0) {
        asked = i;
      }
    }
    ck_assert_int_ge(twoSeater, 0);
    ck_assert_int_ge(armed, 0);
    ck_assert_int_ge(asked, 0);

    Str_Format(gameAerodromes[0].aircraft, sizeof(gameAerodromes[0].aircraft), "%s %s", Pm_Aircraft(armed)->name,
               Pm_Aircraft(twoSeater)->name);

    struct GameAi bots[4];
    GameClient *cl = Test_Client(0, "aircraft", va("%s/default", Pm_Aircraft(asked)->name));
    cl->ai = &bots[0];

    // alone, it crews the two-seater
    ck_assert_int_eq(twoSeater, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // with three other bots, one of them in a two-seater, it flies the armed aircraft
    for (int32_t i = 1; i < 4; i++) {
      Test_Client(i, NULL, NULL)->ai = &bots[i];
      gameAircraft[i].index = i == 1 ? twoSeater : armed;
    }
    for (int32_t i = 0; i < 20; i++) {
      ck_assert_int_eq(armed, G_SpawnAircraft(cl, &gameAerodromes[0]));
    }

    // and with none of them in one, it crews it
    gameAircraft[1].index = armed;
    ck_assert_int_eq(twoSeater, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // a player is given the armed one
    cl->ai = NULL;
    ck_assert_int_eq(armed, G_SpawnAircraft(cl, &gameAerodromes[0]));
  }
END_TEST

/**
 * @brief In team play, a pilot is not given an aircraft that the other team flew.
 */
START_TEST(spawn_aircraft_is_the_teams)
  {
    gameLevel.teams = true;

    GameTeam *entente = &gameTeamList[TEAM_RED];
    const GameTeam *central = &gameTeamList[TEAM_BLUE];

    const int32_t theirs = Test_TeamAircraft(central, entente);
    const int32_t ours = Test_TeamAircraft(entente, central);
    ck_assert_int_ge(theirs, 0);
    ck_assert_int_ge(ours, 0);

    char aircraft[MAX_QPATH];
    Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(theirs)->name);

    GameClient *cl = Test_Client(0, "aircraft", aircraft);
    cl->persistent.team = entente;

    const int32_t spawned = G_SpawnAircraft(cl, NULL);
    ck_assert_int_ne(theirs, spawned);
    ck_assert(Pm_AircraftAllowed(spawned, entente->id));

    // and the one they asked for, if it is theirs
    Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(ours)->name);
    Test_Client(0, "aircraft", aircraft);
    ck_assert_int_eq(ours, G_SpawnAircraft(cl, NULL));
  }
END_TEST

/**
 * @brief The level offers a team the aircraft that one of its open aerodromes keeps, and no other team's,
 * and a roster entry flies where its own aircraft is offered: the order that the level's bots are drawn
 * in, the entries that fly their own first, hangs on it.
 */
START_TEST(roster_flies_where_offered)
  {
    gameLevel.teams = true;

    GameTeam *entente = &gameTeamList[TEAM_RED];
    GameTeam *central = &gameTeamList[TEAM_BLUE];

    const int32_t ours = Test_TeamAircraft(entente, central);
    const int32_t theirs = Test_TeamAircraft(central, entente);
    ck_assert_int_ge(ours, 0);
    ck_assert_int_ge(theirs, 0);

    // the Entente's field keeps one aircraft, the Central Powers' another
    gameAerodromes[0].team = entente;
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(ours)->name, sizeof(gameAerodromes[0].aircraft));
    gameAerodromes[1].team = central;
    Str_Copy(gameAerodromes[1].aircraft, Pm_Aircraft(theirs)->name, sizeof(gameAerodromes[1].aircraft));
    gameAerodromes[2].spawnPoints.count = 0;

    ck_assert(G_AircraftOffered(entente, ours));
    ck_assert(G_AircraftOffered(central, theirs));
    ck_assert(!G_AircraftOffered(entente, theirs));
    ck_assert(!G_AircraftOffered(central, ours));

    GameAiRoster entry;
    memset(&entry, 0, sizeof(entry));

    // with or without its livery, an entry flies where its aircraft is offered, and not elsewhere
    InfoString_Set(entry.info, "aircraft", va("%s/livery", Pm_Aircraft(ours)->name));
    ck_assert(G_Ai_RosterFlies_Aces(&entry, entente));
    ck_assert(!G_Ai_RosterFlies_Aces(&entry, central));

    InfoString_Set(entry.info, "aircraft", Pm_Aircraft(ours)->name);
    ck_assert(G_Ai_RosterFlies_Aces(&entry, entente));

    // one that names none, or none that there is, is as good as any
    InfoString_Delete(entry.info, "aircraft");
    ck_assert(G_Ai_RosterFlies_Aces(&entry, entente));
    InfoString_Set(entry.info, "aircraft", "nonesuch/default");
    ck_assert(G_Ai_RosterFlies_Aces(&entry, central));

    // an aerodrome with no spawn point offers nothing, and one that keeps all, all its team's
    gameAerodromes[0].spawnPoints.count = 0;
    ck_assert(!G_AircraftOffered(entente, ours));
    gameAerodromes[0].spawnPoints.count = 1;
    Str_Copy(gameAerodromes[0].aircraft, PM_AIRCRAFT_ALL, sizeof(gameAerodromes[0].aircraft));
    ck_assert(G_AircraftOffered(entente, ours));
    ck_assert(!G_AircraftOffered(entente, theirs));
  }
END_TEST

/**
 * @brief An `aircraft` names one aircraft, or several in the order preferred, each with its livery or
 * without; a name that is none's, or a livery that is not a name, is read as such.
 */
START_TEST(aircraft_choices)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);

    const char *first = Pm_Aircraft(0)->name;
    const char *second = Pm_Aircraft(1)->name;

    char choices[MAX_INFO_STRING_VALUE];
    Str_Format(choices, sizeof(choices), "  %s/red  nonesuch %s %s/../x ", first, second, first);

    int32_t index;
    char livery[MAX_QPATH];

    ck_assert(G_AircraftChoice(choices, 0, &index, livery, sizeof(livery)));
    ck_assert_int_eq(0, index);
    ck_assert_str_eq("red", livery);

    ck_assert(G_AircraftChoice(choices, 1, &index, livery, sizeof(livery)));
    ck_assert_int_eq(-1, index);

    ck_assert(G_AircraftChoice(choices, 2, &index, livery, sizeof(livery)));
    ck_assert_int_eq(1, index);
    ck_assert_str_eq("", livery);

    ck_assert(G_AircraftChoice(choices, 3, &index, livery, sizeof(livery)));
    ck_assert_int_eq(0, index);
    ck_assert_str_eq("", livery);

    ck_assert(!G_AircraftChoice(choices, 4, &index, livery, sizeof(livery)));
    ck_assert(!G_AircraftChoice("", 0, &index, livery, sizeof(livery)));
  }
END_TEST

/**
 * @brief A pilot of several machines flies the first that the aerodrome keeps, in the order they are
 * written, and a bot spawns at an aerodrome that keeps one of them if there is one, any of those at
 * random, and else anywhere that is open.
 */
START_TEST(bot_prefers_its_machines)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);

    struct GameAi bot;
    GameClient *cl = Test_Client(0, "aircraft", va("%s/x %s/y", Pm_Aircraft(0)->name, Pm_Aircraft(1)->name));
    cl->ai = &bot;

    // both are kept: the first written
    ck_assert_int_eq(0, G_SpawnAircraft(cl, NULL));
    ck_assert_int_eq(0, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // only the second is
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(1)->name, sizeof(gameAerodromes[0].aircraft));
    ck_assert_int_eq(1, G_SpawnAircraft(cl, &gameAerodromes[0]));

    // one field keeps the second, another the first, and the third keeps neither, or has no room to
    Str_Copy(gameAerodromes[1].aircraft, Pm_Aircraft(0)->name, sizeof(gameAerodromes[1].aircraft));
    Str_Copy(gameAerodromes[2].aircraft, Pm_Aircraft(2)->name, sizeof(gameAerodromes[2].aircraft));

    bool seen[3] = { 0 };
    for (int32_t i = 0; i < 200; i++) {
      seen[G_SpawnAerodrome(cl) - gameAerodromes] = true;
    }
    ck_assert(seen[0] && seen[1] && !seen[2]);

    // only one keeps either: that one, every time
    Str_Copy(gameAerodromes[0].aircraft, Pm_Aircraft(2)->name, sizeof(gameAerodromes[0].aircraft));
    for (int32_t i = 0; i < 100; i++) {
      ck_assert_ptr_eq(&gameAerodromes[1], G_SpawnAerodrome(cl));
    }

    // none does: it spawns, anywhere, and flies what the field keeps
    Str_Copy(gameAerodromes[1].aircraft, Pm_Aircraft(2)->name, sizeof(gameAerodromes[1].aircraft));
    memset(seen, 0, sizeof(seen));
    for (int32_t i = 0; i < 300; i++) {
      const GameAerodrome *a = G_SpawnAerodrome(cl);
      ck_assert_ptr_nonnull(a);
      seen[a - gameAerodromes] = true;
      ck_assert_int_eq(2, G_SpawnAircraft(cl, a));
    }
    ck_assert(seen[0] && seen[1] && seen[2]);
  }
END_TEST

/**
 * @brief cappy's worldspawn, as its map has it: no aerodrome. Each scenario defines its own, fields and air starts
 * alike, as points, with an origin and no brush.
 */
static const char *const cappyAerodromes =
  "{ \"classname\" \"worldspawn\" \"message\" \"Cappy\" }\n";

#define MAX_CAPPY_AERODROMES 10

/**
 * @brief cappy's scenarios, and the aircraft that each of its aerodromes keeps in each, in the order that the
 * scenario's file defines them: the aircraft of each team that flew over the Somme in that quarter, in
 * chronological order from the summer of 1915 to the autumn of 1918. A scenario's aerodromes are its own: it
 * flies from some of the map's fields, and an air start of each team's.
 */
static const struct {
  const char *scenario;
  const char *kept[MAX_CAPPY_AERODROMES];
} cappyScenarios[] = {
  {
    .scenario = "multiplayer-summer-1915",
    .kept = {
      "bristol-scout airco-dh2", // Air start near Chuignes
      "fokker-e3", // Air start near Dompierre
      "bristol-scout airco-dh2 caudron-g3", // Allonville
      "fokker-e3 albatros-b2", // Bernes
    },
  },
  {
    .scenario = "multiplayer-winter-1917",
    .kept = {
      "nieuport-17 spad-s7 airco-dh2 raf-be12 sopwith-triplane caudron-g4 sopwith-strutter sopwith-pup", // Bertangles
      "nieuport-17 spad-s7 airco-dh2 raf-be12 sopwith-triplane sopwith-pup", // Air start near Chuignes
      "albatros-d3 albatros-d1 halberstadt-d3 rumpler-c4 albatros-c3 albatros-b2 aeg-g4", // Cappy
      "albatros-d3 albatros-d1 halberstadt-d3", // Air start near Dompierre
      "nieuport-17 spad-s7 airco-dh2 sopwith-triplane sopwith-pup", // Allonville
      "raf-be12 caudron-g4 airco-dh2 sopwith-strutter", // Vert Galant
      "nieuport-17 spad-s7 sopwith-triplane sopwith-pup", // Villers-Bretonneux
      "albatros-d3 albatros-d1 halberstadt-d3", // Bernes
      "rumpler-c4 albatros-c3 albatros-b2 albatros-d1", // Peronne
      "albatros-d3 halberstadt-d3 albatros-b2", // Cartigny
    },
  },
  {
    .scenario = "multiplayer-autumn-1917",
    .kept = {
      "raf-se5a sopwith-camel spad-s13 spad-s7 sopwith-triplane breguet-14 sopwith-strutter sopwith-pup", // Bertangles
      "raf-se5a sopwith-camel spad-s13 spad-s7 sopwith-triplane sopwith-pup", // Air start near Chuignes
      "albatros-d5 albatros-d3 pfalz-d3 fokker-dr1 rumpler-c4 albatros-b2 gotha-g5 aeg-g4 staaken-r6", // Cappy
      "albatros-d5 albatros-d3 pfalz-d3 fokker-dr1", // Air start near Dompierre
      "raf-se5a sopwith-camel spad-s13 spad-s7 sopwith-triplane sopwith-pup", // Vert Galant
      "albatros-d5 albatros-d3 pfalz-d3 fokker-dr1", // Peronne
    },
  },
};

/**
 * @brief The warnings that the aerodromes gave as they spawned, and whether the one spawning bounds
 * solid ground, a field, or is aloft.
 */
static int32_t scenarioWarnings;
static bool scenarioField;

static void Test_ScenarioWarn(const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);
  fprintf(stderr, "%s: ", func);
  vfprintf(stderr, fmt, args);
  va_end(args);

  scenarioWarnings++;
}

static void Test_ScenarioSetModel(GameEntity *ent, const char *name) {
}

static void Test_ScenarioLinkEntity(GameEntity *ent) {
}

static int32_t Test_ScenarioBoxContents(const Box3 bounds) {
  return scenarioField ? CONTENTS_SOLID : 0;
}

/**
 * @brief Spawns cappy's aerodromes with the scenario's entities overlaid on the map's, as the server
 * and its clients load them.
 * @return False if the scenario is not in ACES_DATA.
 */
static bool Test_SpawnScenario(const char *scenario) {

  char path[MAX_QPATH];
  ck_assert(Cm_ScenarioPath("maps/cappy.bsp", scenario, path, sizeof(path)));

  char *string;
  if (Fs_Load(path, (void **) &string) <= 0) {
    return false;
  }

  List *defs = Entity_LoadAll(cappyAerodromes);
  Entity_Overlay(defs, string, path);
  Fs_Free(string);

  gi.EntityValue = Entity_Value;
  gi.Warn = Test_ScenarioWarn;
  gi.SetModel = Test_ScenarioSetModel;
  gi.LinkEntity = Test_ScenarioLinkEntity;
  gi.BoxContents = Test_ScenarioBoxContents;

  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  gameNumAerodromes = 0;
  scenarioWarnings = 0;

  static GameEntity ents[MAX_CAPPY_AERODROMES];
  memset(ents, 0, sizeof(ents));

  // the aerodromes, after the worldspawn, among the balloons that a scenario may set
  int32_t i = 0;
  for (const ListNode *node = defs->head->next; node; node = node->next) {
    const Entity *def = node->element;

    if (Str_CompareN(Entity_Value(def, "classname")->string, "func_aerodrome", 14)) {
      continue;
    }

    ck_assert_int_lt(i, MAX_CAPPY_AERODROMES);
    GameEntity *ent = &ents[i++];
    ent->def = def;
    ent->classname = Entity_Value(def, "classname")->string;
    ent->model = Entity_Value(def, "model")->nullableString;
    ent->s.origin = Entity_Value(def, "origin")->vec3;
    ent->s.number = i;

    scenarioField = Str_CompareN(Entity_Value(def, "targetname")->string, "air_", 4) != 0;
    G_func_aerodrome(ent);
  }

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  return true;
}

/**
 * @brief An aerodrome that keeps no aircraft is idle, and is no aerodrome of the level: the map carries every field
 * that its scenarios might use, and a scenario sets the aircraft of those it flies from. A point, which has an origin
 * and no brush, is an aerodrome aloft.
 */
START_TEST(scenario_idles_aerodrome)
{
  List *defs = Entity_LoadAll(cappyAerodromes);
  Entity_Overlay(defs,
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Bertangles\" \"targetname\" \"bertangles\" \"origin\" \"-6800 3300 520\" "
    "\"mins\" \"-300 -150 -5\" \"maxs\" \"300 150 25\" \"aircraft\" \"sopwith-camel\" }\n"
    "{ \"classname\" \"func_aerodrome_team2\" \"name\" \"Cappy\" \"targetname\" \"cappy\" \"origin\" \"6600 1300 420\" "
    "\"mins\" \"-300 -150 -5\" \"maxs\" \"300 150 25\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Air start\" \"targetname\" \"air\" \"origin\" \"-4000 0 1400\" \"aircraft\" \"sopwith-camel\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Ground\" \"targetname\" \"ground\" \"origin\" \"-7000 3000 500\" "
    "\"mins\" \"-400 -150 -10\" \"maxs\" \"400 150 30\" \"aircraft\" \"sopwith-camel\" }\n",
    "test");

  gi.EntityValue = Entity_Value;
  gi.Warn = Test_ScenarioWarn;
  gi.SetModel = Test_ScenarioSetModel;
  gi.LinkEntity = Test_ScenarioLinkEntity;
  gi.BoxContents = Test_ScenarioBoxContents;

  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  gameNumAerodromes = 0;
  scenarioWarnings = 0;
  scenarioField = true;

  static GameEntity ents[5];
  memset(ents, 0, sizeof(ents));

  int32_t i = 0;
  for (const ListNode *node = defs->head->next; node; node = node->next) {
    const Entity *def = node->element;
    ck_assert_int_lt(i, 5);
    GameEntity *ent = &ents[i++];
    ent->def = def;
    ent->classname = Entity_Value(def, "classname")->string;
    ent->model = Entity_Value(def, "model")->nullableString;
    ent->targetName = Entity_Value(def, "targetname")->nullableString;
    ent->s.origin = Entity_Value(def, "origin")->vec3;
    ent->s.number = i;
    G_func_aerodrome(ent);
  }

  // Bertangles, the point aloft and the field that a point bounds, which keep aircraft; Cappy keeps none, and is idle
  ck_assert_int_eq(3, gameNumAerodromes);
  ck_assert_str_eq("Bertangles", gameAerodromes[0].name);
  ck_assert(!gameAerodromes[0].air);
  ck_assert_str_eq("Air start", gameAerodromes[1].name);
  ck_assert(gameAerodromes[1].air);
  ck_assert(gameAerodromes[1].point);
  ck_assert_str_eq("Ground", gameAerodromes[2].name);
  ck_assert(!gameAerodromes[2].air);
  ck_assert(gameAerodromes[2].point);
  ck_assert(Vec3_Equal(MakeVec3(-7400.f, 2850.f, 490.f), gameAerodromes[2].entity->absBounds.mins));
  ck_assert(Vec3_Equal(MakeVec3(-6600.f, 3150.f, 530.f), gameAerodromes[2].entity->absBounds.maxs));
  ck_assert_int_eq(0, scenarioWarnings);

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);
}
END_TEST

/**
 * @brief Cappy's sortie, which the Sortie menu rewrites for each flight, is a sandbox: each of its aerodromes, fields and
 * air starts alike, keeps every aircraft of its team, with no warning, and it flies a bomber raid from every field, along
 * waypoints that exist, which the enemy's field ends.
 */
START_TEST(sortie_keeps_every_aircraft_and_raids_from_every_field)
  {
    gameLevel.teams = true;

    if (!Test_SpawnScenario("sortie-template")) {
      fprintf(stderr, "sortie_keeps_every_aircraft_and_raids_from_every_field: SKIPPED: it is not in ACES_DATA\n");
      return;
    }

    ck_assert_int_eq(0, scenarioWarnings);
    ck_assert_int_eq(10, gameNumAerodromes);

    int32_t fields = 0;
    for (int32_t a = 0; a < gameNumAerodromes; a++) {
      const GameAerodrome *aerodrome = &gameAerodromes[a];
      ck_assert_ptr_nonnull(aerodrome->team);
      fields += aerodrome->air ? 0 : 1;

      Test_ForEachAeroplane(i) {
        ck_assert_msg(!Pm_AircraftAllowed(i, aerodrome->team->id) || Pm_AircraftKept(aerodrome->aircraft, i),
                      "%s does not keep an aircraft of its team: %s", aerodrome->name, Pm_Aircraft(i)->name);
      }
    }
    ck_assert_int_eq(8, fields);

    char path[MAX_QPATH];
    ck_assert(Cm_ScenarioPath("maps/cappy.bsp", "sortie-template", path, sizeof(path)));

    char *string;
    ck_assert_int_gt(Fs_Load(path, (void **) &string), 0);
    List *defs = Entity_LoadAll(string);
    Fs_Free(string);

    // a flight from each field, along a route of two waypoints, the first of which targets the second
    int32_t flights = 0;
    for (const ListNode *node = defs->head; node; node = node->next) {
      const Entity *flight = node->element;
      if (Str_Compare(Entity_Value(flight, "classname")->string, "info_flight")) {
        continue;
      }
      flights++;

      const Entity *front = NULL, *target = NULL;
      for (const ListNode *other = defs->head; other; other = other->next) {
        const Entity *e = other->element;
        if (!Str_Compare(Entity_Value(e, "targetname")->string, Entity_Value(flight, "target")->string)) {
          front = e;
        }
      }
      ck_assert_ptr_nonnull(front);

      for (const ListNode *other = defs->head; other; other = other->next) {
        const Entity *e = other->element;
        if (!Str_Compare(Entity_Value(e, "targetname")->string, Entity_Value(front, "target")->string)) {
          target = e;
        }
      }
      ck_assert_ptr_nonnull(target);
      ck_assert_int_ne(0, Entity_Value(target, "spawnflags")->integer & 1);
    }
    ck_assert_int_eq(8, flights);

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);
  }
END_TEST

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
static void Test_EnumerateScenarios(const char *path, void *data) {

  TestScenarios *scenarios = data;

  if (Cm_ScenarioKind(Basename(path)) != SCENARIO_PART) {
    ck_assert_int_lt(scenarios->count, 64);
    Str_Copy(scenarios->paths[scenarios->count++], path, MAX_QPATH);
  }
}

/**
 * @brief Each flight of each scenario takes off from an aerodrome that the scenario has, and that keeps
 * aircraft: a flight that names another never flies, and a level only warns of it.
 */
START_TEST(scenario_flights_have_their_aerodromes)
  {
    gi.EntityValue = Entity_Value;

    static TestScenarios scenarios;
    scenarios.count = 0;

    const char *maps[] = { "argonne", "cappy", "flanders", "grappa", "london", "st-mihiel", "verdun", "vosges" };
    for (size_t i = 0; i < lengthof(maps); i++) {
      char pattern[MAX_QPATH];
      snprintf(pattern, sizeof(pattern), "scenarios/%s/*.ent", maps[i]);
      Fs_Enumerate(pattern, Test_EnumerateScenarios, &scenarios);
    }

    if (scenarios.count == 0) {
      fprintf(stderr, "scenario_flights_have_their_aerodromes: SKIPPED: there are no scenarios in ACES_DATA\n");
      return;
    }

    int32_t missing = 0;
    for (int32_t i = 0; i < scenarios.count; i++) {
      char *string;
      ck_assert_int_gt(Fs_Load(scenarios.paths[i], (void **) &string), 0);
      List *defs = Entity_LoadAll(string);
      Fs_Free(string);

      for (const ListNode *node = defs->head; node; node = node->next) {
        const Entity *flight = node->element;
        if (Str_Compare(Entity_Value(flight, "classname")->string, "info_flight")) {
          continue;
        }

        const char *aerodrome = Entity_Value(flight, "aerodrome")->string;
        bool found = false;

        for (const ListNode *other = defs->head; other && !found; other = other->next) {
          const Entity *e = other->element;
          found = !strncmp(Entity_Value(e, "classname")->string, "func_aerodrome", strlen("func_aerodrome")) &&
                  !Str_CaseCompare(Entity_Value(e, "name")->string, aerodrome) &&
                  Entity_Value(e, "aircraft")->nullableString;
        }

        if (!found) {
          fprintf(stderr, "%s: %s takes off from %s, which is not an aerodrome of the scenario\n", scenarios.paths[i],
                  Entity_Value(flight, "name")->string, aerodrome);
          missing++;
        }
      }

      for (const ListNode *node = defs->head; node; node = node->next) {
        Entity_Free(node->element);
      }
      release(defs);
    }

    ck_assert_int_eq(0, missing);
  }
END_TEST

/**
 * @brief As many clients as a full match, for the draw's tests.
 */
#define TEST_CROWD 40

static GameClient crowd[TEST_CROWD];
static struct GameAi crowdBots[TEST_CROWD];

static const GameAiRoster *Test_PreviousDraw(const GameClient *cl, const GameTeam *team, char *info) {
  return NULL;
}

/**
 * @brief The war's two teams, and a full server's clients, none in use.
 */
static void Test_Crowd(void) {

  gameLevel.teams = true;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));
  gamePrevious.DrawRoster = Test_PreviousDraw;

  memset(crowd, 0, sizeof(crowd));
  memset(crowdBots, 0, sizeof(crowdBots));
  for (int32_t i = 0; i < TEST_CROWD; i++) {
    crowd[i].ps.client = i;
    ge.clients[i] = &crowd[i];
  }
  maxClients.integer = TEST_CROWD;
}

/**
 * @brief Draws the bot of the client, for the team, and connects it.
 * @return Its roster entry, with the aircraft of its user info in `aircraft`.
 */
static const GameAiRoster *Test_Draw(int32_t i, const GameTeam *team, char *aircraft, size_t size) {

  char info[MAX_INFO_STRING_STRING] = "";
  const GameAiRoster *entry = G_Ai_DrawRoster_Aces(&crowd[i], team, info);

  if (entry) {
    crowdBots[i].roster = entry;
    crowd[i].ai = &crowdBots[i];
    crowd[i].inUse = true;
    InfoString_Get(info, "aircraft", aircraft, size);
  }

  return entry;
}

/**
 * @brief Adds a pilot of the team to the tests' roster.
 */
static void Test_Pilot(GameAiRoster *entry, const char *name, const GameTeam *team, const char *group,
                       const char *aircraft) {

  memset(entry, 0, sizeof(*entry));
  Str_Copy(entry->name, name, sizeof(entry->name));
  Str_Copy(entry->team, team->name, sizeof(entry->team));
  Str_Copy(entry->group, group, sizeof(entry->group));
  if (aircraft) {
    InfoString_Set(entry->info, "aircraft", aircraft);
  }
}

/**
 * @brief A match's bots are airmen of the groups at its front, but for one named ace a team in a small match,
 * who flies a livery of their own where one of the team's named has one; a named pilot who flies already is
 * that ace. A level's `aces` names the pilots whom the aces are of; a mission draws none.
 */
START_TEST(match_draws_airmen_and_an_ace_a_team)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);
    Test_Crowd();

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    const char *ours = Pm_Aircraft(Test_TeamAircraft(entente, central))->name;
    const char *theirs = Pm_Aircraft(Test_TeamAircraft(central, entente))->name;

    gameAerodromes[0].team = entente;
    Str_Copy(gameAerodromes[0].aircraft, ours, sizeof(gameAerodromes[0].aircraft));
    gameAerodromes[1].team = central;
    Str_Copy(gameAerodromes[1].aircraft, theirs, sizeof(gameAerodromes[1].aircraft));
    gameNumAerodromes = 2;

    static GameAiRoster roster[7];
    Test_Pilot(&roster[0], "Liveried", entente, "", va("%s/red", ours));
    Test_Pilot(&roster[1], "Plain", entente, "", ours);
    Test_Pilot(&roster[2], "Theirs", central, "", theirs);
    Test_Pilot(&roster[3], "Sgt One", entente, "airmen-britain", NULL);
    Test_Pilot(&roster[4], "Sgt Two", entente, "airmen-usa", NULL);
    Test_Pilot(&roster[5], "Gefr One", central, "airmen-germany", NULL);
    Test_Pilot(&roster[6], "Gefr Two", central, "airmen-germany", NULL);
    testRoster = roster;
    testRosterCount = lengthof(roster);

    static GameEntity world;
    List *defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" \"airmen\" \"airmen-britain airmen-germany\" }");
    world.def = defs->head->element;
    ge.entities[0] = &world;
    gi.EntityValue = Entity_Value;

    char aircraft[MAX_INFO_STRING_VALUE];
    for (int32_t trial = 0; trial < 20; trial++) {
      Test_Crowd();
      G_Ai_InitDraw();

      // each team's ace comes with the first of their team, one that players can tell apart before another
      ck_assert_ptr_eq(&roster[0], Test_Draw(0, entente, aircraft, sizeof(aircraft)));
      ck_assert_str_eq(va("%s/red", ours), aircraft);
      ck_assert_ptr_eq(&roster[2], Test_Draw(1, central, aircraft, sizeof(aircraft)));

      // then airmen of the groups at the front, and those of another once none of them is free
      ck_assert_ptr_eq(&roster[3], Test_Draw(2, entente, aircraft, sizeof(aircraft)));
      ck_assert_ptr_eq(&roster[4], Test_Draw(3, entente, aircraft, sizeof(aircraft)));
      ck_assert_ptr_null(Test_Draw(4, entente, aircraft, sizeof(aircraft)));
    }

    // a named pilot who flies already is their team's ace, and no other's
    Test_Crowd();
    G_Ai_InitDraw();
    crowdBots[0].roster = &roster[1];
    crowd[0].ai = &crowdBots[0];
    crowd[0].inUse = true;
    ck_assert_ptr_eq(&roster[3], Test_Draw(1, entente, aircraft, sizeof(aircraft)));
    ck_assert_ptr_eq(&roster[2], Test_Draw(2, central, aircraft, sizeof(aircraft)));

    // a level's `aces` names the ace, though no field keeps their aircraft; a team it names none of has none
    static GameAiRoster listed[3];
    Test_Pilot(&listed[0], "Elsewhere", entente, "", theirs);
    listed[1] = roster[2];
    listed[2] = roster[5];
    testRoster = listed;
    testRosterCount = lengthof(listed);
    Entity_Free(defs->head->element);
    release(defs);
    defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" \"aces\" \"Elsewhere\" }");
    world.def = defs->head->element;
    Test_Crowd();
    G_Ai_InitDraw();
    ck_assert_ptr_eq(&listed[0], Test_Draw(0, entente, aircraft, sizeof(aircraft)));
    ck_assert_ptr_eq(&listed[2], Test_Draw(1, central, aircraft, sizeof(aircraft)));

    testRoster = NULL;
    testRosterCount = 0;
    Entity_Free(defs->head->element);
    release(defs);
  }
END_TEST

/**
 * @brief Roughly one bot in eight of a team is an ace: one up to eleven of them, two from twelve, and three from
 * twenty, those with liveries of their own first.
 */
START_TEST(one_bot_in_eight_is_an_ace)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 2);
    Test_Crowd();

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    const char *ours = Pm_Aircraft(Test_TeamAircraft(entente, central))->name;

    gameAerodromes[0].team = entente;
    Str_Copy(gameAerodromes[0].aircraft, ours, sizeof(gameAerodromes[0].aircraft));
    gameNumAerodromes = 1;

    static GameAiRoster roster[32];
    for (int32_t i = 0; i < (int32_t) lengthof(roster); i++) {
      const bool named = i < 4;
      Test_Pilot(&roster[i], va("%s %d", named ? "Ace" : "Sgt", i), entente, named ? "" : "airmen-britain",
                 named ? va(i == 3 ? "%s" : "%s/red", ours) : NULL);
    }
    testRoster = roster;
    testRosterCount = lengthof(roster);

    static GameEntity world;
    List *defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" }");
    world.def = defs->head->element;
    ge.entities[0] = &world;
    gi.EntityValue = Entity_Value;
    G_Ai_InitDraw();

    int32_t aces = 0;
    for (int32_t i = 0; i < 24; i++) {
      char aircraft[MAX_INFO_STRING_VALUE];
      const GameAiRoster *entry = Test_Draw(i, entente, aircraft, sizeof(aircraft));
      ck_assert_ptr_nonnull(entry);

      if (!*entry->group) {
        aces++;
        ck_assert_ptr_ne(&roster[3], entry);
      }

      ck_assert_int_eq(i + 1 < 12 ? 1 : i + 1 < 20 ? 2 : 3, aces);
    }

    testRoster = NULL;
    testRosterCount = 0;
    Entity_Free(defs->head->element);
    release(defs);
  }
END_TEST

/**
 * @brief Over every match of the roster of aces-data, a full server of 16 a team draws airmen of the groups
 * that its front names, and two named aces a team, of the pilots that its `aces` names, or as many as it names of
 * the team.
 */
START_TEST(matches_draw_airmen_and_an_ace_a_team)
  {
    char *string;
    if (Fs_Load("ai.lst", (void **) &string) <= 0) {
      fprintf(stderr, "matches_draw_airmen_and_an_ace_a_team: SKIPPED: there is no roster in ACES_DATA\n");
      return;
    }

    static GameAiRoster roster[512];
    uint32_t count = 0;
    List *pilots = Entity_LoadAll(string);
    Fs_Free(string);
    for (const ListNode *node = pilots->head; node; node = node->next) {
      const Entity *e = node->element;
      GameAiRoster *entry = &roster[count];
      memset(entry, 0, sizeof(*entry));
      Str_Copy(entry->name, Entity_Value(e, "name")->string, sizeof(entry->name));
      Str_Copy(entry->team, Entity_Value(e, "team")->string, sizeof(entry->team));
      Str_Copy(entry->group, Entity_Value(e, "group")->string, sizeof(entry->group));
      InfoString_Set(entry->info, "aircraft", Entity_Value(e, "aircraft")->string);
      if (*entry->name) {
        ck_assert_int_lt(++count, lengthof(roster));
      }
    }
    testRoster = roster;
    testRosterCount = count;

    static TestScenarios matches;
    matches.count = 0;
    const char *maps[] = { "argonne", "cappy", "flanders", "grappa", "london", "st-mihiel", "verdun", "vosges" };
    for (size_t m = 0; m < lengthof(maps); m++) {
      char pattern[MAX_QPATH];
      snprintf(pattern, sizeof(pattern), "scenarios/%s/multiplayer-*.ent", maps[m]);
      Fs_Enumerate(pattern, Test_EnumerateScenarios, &matches);
    }

    gi.EntityValue = Entity_Value;

    for (int32_t s = 0; s < matches.count; s++) {
      ck_assert_int_gt(Fs_Load(matches.paths[s], (void **) &string), 0);
      List *defs = Entity_LoadAll(string);
      Fs_Free(string);

      static GameEntity world;
      world.def = defs->head->element;
      ge.entities[0] = &world;
      const char *airmen = Entity_Value(world.def, "airmen")->string;
      const char *aces = Entity_Value(world.def, "aces")->string;
      ck_assert_msg(*airmen && *aces, "%s names no airmen, or no aces", matches.paths[s]);

      // how many of each team the match names, each of whom the roster has
      int32_t listed[2] = { 0, 0 };
      char names[MAX_STRING_CHARS];
      Str_Copy(names, aces, sizeof(names));
      char *save;
      for (char *name = Str_Tokenize(names, " ", &save); name; name = Str_Tokenize(NULL, " ", &save)) {
        if (!Str_CaseCompare(name, "none")) {
          continue;
        }
        const GameAiRoster *ace = NULL;
        for (uint32_t r = 0; r < count; r++) {
          if (!Str_CaseCompare(roster[r].name, name)) {
            ace = &roster[r];
          }
        }
        ck_assert_msg(ace && !*ace->group, "%s: %s is no named pilot of the roster", matches.paths[s], name);
        listed[!Str_CaseCompare(ace->team, "Central Powers")]++;
      }

      gameNumAerodromes = 0;
      for (const ListNode *node = defs->head->next; node; node = node->next) {
        const Entity *def = node->element;
        const char *classname = Entity_Value(def, "classname")->string;
        if (Str_CompareN(classname, "func_aerodrome", 14)) {
          continue;
        }
        ck_assert_int_lt(gameNumAerodromes, MAX_AERODROMES);
        GameAerodrome *field = &gameAerodromes[gameNumAerodromes++];
        memset(field, 0, sizeof(*field));
        field->team = Str_Find(classname, "team2") ? &gameTeamList[TEAM_BLUE] : &gameTeamList[TEAM_RED];
        field->spawnPoints.count = 1;
        Str_Copy(field->aircraft, Entity_Value(def, "aircraft")->string, sizeof(field->aircraft));
      }

      for (int32_t trial = 0; trial < 8; trial++) {
        Test_Crowd();
        G_Ai_InitDraw();

        int32_t named[2] = { 0, 0 };
        for (int32_t i = 0; i < 32; i++) {
          const GameTeam *team = &gameTeamList[i & 1 ? TEAM_BLUE : TEAM_RED];
          char aircraft[MAX_INFO_STRING_VALUE];
          const GameAiRoster *entry = Test_Draw(i, team, aircraft, sizeof(aircraft));

          ck_assert_msg(entry, "%s: a team ran out of airmen at %d", matches.paths[s], i);
          ck_assert_str_eq(entry->team, team->name);
          if (*entry->group) {
            ck_assert_msg(Str_Find(airmen, entry->group), "%s: %s is of %s, not of %s",
                          matches.paths[s], entry->name, entry->group, airmen);
          } else {
            ck_assert_msg(Str_Find(aces, entry->name), "%s: %s is not of its aces", matches.paths[s], entry->name);
            named[i & 1]++;
          }
        }
        ck_assert_msg(named[0] == Mini(listed[0], 2) && named[1] == Mini(listed[1], 2), "%s drew %d and %d aces",
                      matches.paths[s], named[0], named[1]);
      }

      for (const ListNode *node = defs->head; node; node = node->next) {
        Entity_Free(node->element);
      }
      release(defs);
    }

    ck_assert_int_gt(matches.count, 0);

    for (const ListNode *node = pilots->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(pilots);
    testRoster = NULL;
    testRosterCount = 0;
  }
END_TEST

/**
 * @brief Each of cappy's scenarios sets what each of its aerodromes keeps, for its quarter, with no
 * warning: each aircraft one of the aerodrome's team's. Each team's field keeps all that its air
 * start does, and its two-seaters or bombers besides, which take off and climb; its air start keeps
 * armed aircraft only. Players and bots
 * alike spawn in an aircraft that their aerodrome keeps, whatever their `aircraft` asks for.
 */
START_TEST(scenario_aircraft_sets)
  {
    gameLevel.teams = true;

    for (size_t m = 0; m < lengthof(cappyScenarios); m++) {

      if (!Test_SpawnScenario(cappyScenarios[m].scenario)) {
        fprintf(stderr, "scenario_aircraft_sets: SKIPPED %s: it is not in ACES_DATA\n", cappyScenarios[m].scenario);
        continue;
      }

      ck_assert_int_eq(0, scenarioWarnings);
      int32_t numAerodromes = 0;
      while (numAerodromes < MAX_CAPPY_AERODROMES && cappyScenarios[m].kept[numAerodromes]) {
        numAerodromes++;
      }
      ck_assert_int_eq(numAerodromes, gameNumAerodromes);

      for (int32_t a = 0; a < numAerodromes; a++) {
        const GameAerodrome *aerodrome = &gameAerodromes[a];
        const char *kept = cappyScenarios[m].kept[a];

        ck_assert_str_eq(kept, aerodrome->aircraft);
        ck_assert(aerodrome->air == !Str_CompareN(aerodrome->name, "Air start", 9));
        ck_assert_ptr_nonnull(aerodrome->team);

        Test_ForEachAeroplane(i) {
          if (Pm_AircraftKept(kept, i)) {
            ck_assert_msg(Pm_AircraftAllowed(i, aerodrome->team->id), "%s keeps %s, of the other team",
                          aerodrome->name, Pm_Aircraft(i)->name);
            ck_assert_msg(!aerodrome->air || Pm_Aircraft(i)->numGuns > 0, "%s keeps %s, which is unarmed",
                          aerodrome->name, Pm_Aircraft(i)->name);
          }
        }
      }

      // each team's air start keeps what its fields keep, and its fields keep two-seaters or bombers besides
      for (int32_t air = 0; air < numAerodromes; air++) {
        if (!gameAerodromes[air].air) {
          continue;
        }

        int32_t more = 0;
        Test_ForEachAeroplane(i) {
          const bool airKeeps = Pm_AircraftKept(cappyScenarios[m].kept[air], i);
          bool fieldsKeep = false;

          for (int32_t f = 0; f < numAerodromes; f++) {
            if (gameAerodromes[f].air || gameAerodromes[f].team != gameAerodromes[air].team) {
              continue;
            }
            if (Pm_AircraftKept(cappyScenarios[m].kept[f], i)) {
              fieldsKeep = true;
              if (!airKeeps) {
                // what a field keeps beyond its air start's fighters is its two-seaters, armed or not
                ck_assert_msg(Pm_Aircraft(i)->crew > 1 || Pm_Aircraft(i)->numGuns == 0,
                              "%s is kept by a field alone, and is a single-seat fighter", Pm_Aircraft(i)->name);
                more++;
              }
            }
          }

          ck_assert_msg(!airKeeps || fieldsKeep, "%s keeps %s, which no field of its team does",
                        gameAerodromes[air].name, Pm_Aircraft(i)->name);
        }
        ck_assert_int_gt(more, 0);
      }

      for (int32_t a = 0; a < numAerodromes; a++) {
        GameAerodrome *aerodrome = &gameAerodromes[a];

        // an aircraft of the aerodrome's team, which it does not keep
        int32_t unkept = -1;
        for (int32_t i = 0; i < Pm_NumAircraft() && unkept < 0; i++) {
          if (Pm_AircraftAllowed(i, aerodrome->team->id) && !Pm_AircraftKept(aerodrome->aircraft, i)) {
            unkept = i;
          }
        }
        ck_assert_int_ge(unkept, 0);

        char aircraft[MAX_QPATH];
        Str_Format(aircraft, sizeof(aircraft), "%s/default", Pm_Aircraft(unkept)->name);

        GameClient *cl = Test_Client(0, "aircraft", aircraft);
        cl->persistent.team = (GameTeam *) aerodrome->team;
        cl->ai = NULL;

        const int32_t flown = G_SpawnAircraft(cl, aerodrome);
        ck_assert(Pm_AircraftKept(aerodrome->aircraft, flown));

        // a bot, alone, crews the field's two-seater, and never a bomber
        struct GameAi bot;
        cl->ai = &bot;
        for (int32_t i = 0; i < 50; i++) {
          const int32_t spawned = G_SpawnAircraft(cl, aerodrome);
          ck_assert_msg(Pm_AircraftKept(aerodrome->aircraft, spawned), "a bot at %s flies %s",
                        aerodrome->name, Pm_Aircraft(spawned)->name);
          ck_assert_msg(Pm_Aircraft(spawned)->numGuns > 0 || Pm_Aircraft(spawned)->crew == 2, "a bot at %s flies %s",
                        aerodrome->name, Pm_Aircraft(spawned)->name);
        }
        cl->ai = NULL;
      }
    }
  }
END_TEST

/**
 * @brief The loadout that the respawn menu sets clamps: a tank is never empty and never more than
 * full, and the bombs are none, for 0, or one of the aircraft's loads, its first for a load it has not.
 * The aircraft weighs what its load does, by the type of its bombs.
 */
START_TEST(loadout_clamps)
  {
    int32_t index = -1;
    Test_ForEachAeroplane(i) {
      if (Pm_Aircraft(i)->numBombLoads > 3) {
        index = i;
        break;
      }
    }
    ck_assert_int_ge(index, 0);

    const PMoveAircraft *a = Pm_Aircraft(index);
    const int16_t full = (int16_t) lroundf(a->fuel * 10.f);

    GameClient *cl = Test_Client(0, NULL, NULL);
    gameAircraft[0].index = index;

    // no setting: a full tank and the first load
    G_InitInventory_Aces(cl);
    ck_assert_int_eq(full, cl->inventory[AMMO_FUEL]);
    ck_assert_int_eq(a->bombLoads[0].count, cl->inventory[AMMO_BOMBS]);
    ck_assert_ptr_eq(a->bombLoads[0].bomb, gameAircraft[0].bomb);

    char last[8];
    Str_Format(last, sizeof(last), "%d", a->numBombLoads);

    const struct {
      const char *fuel, *bombLoad;
      int16_t expectFuel;
      int32_t expectLoad;
    } cases[] = {
      { "50", "2", (int16_t) lroundf(a->fuel * 5.f), 1 },
      { "75", last, (int16_t) lroundf(a->fuel * 7.5f), a->numBombLoads - 1 },
      { "0", "0", (int16_t) lroundf(a->fuel * .1f), -1 },
      { "-20", "-1", (int16_t) lroundf(a->fuel * .1f), 0 },
      { "100", "99999", full, 0 },
      { "250", "none", full, 0 },
      { "99999999999999999999", "99999999999999999999", full, 0 },
      { "-99999999999999999999", "-99999999999999999999", (int16_t) lroundf(a->fuel * .1f), 0 },
    };

    for (size_t i = 0; i < lengthof(cases); i++) {
      memset(cl->persistent.userInfo, 0, sizeof(cl->persistent.userInfo));
      ck_assert(InfoString_Set(cl->persistent.userInfo, "fuel", cases[i].fuel));
      ck_assert(InfoString_Set(cl->persistent.userInfo, "bombLoad", cases[i].bombLoad));

      G_InitInventory_Aces(cl);
      ck_assert_msg(cl->inventory[AMMO_FUEL] == cases[i].expectFuel, "fuel %s: %d, not %d", cases[i].fuel,
                    cl->inventory[AMMO_FUEL], cases[i].expectFuel);

      const PMoveBombLoad *load = cases[i].expectLoad < 0 ? NULL : &a->bombLoads[cases[i].expectLoad];
      ck_assert_msg(cl->inventory[AMMO_BOMBS] == (load ? load->count : 0), "bombLoad %s: %d bombs, not %d",
                    cases[i].bombLoad, cl->inventory[AMMO_BOMBS], load ? load->count : 0);
      ck_assert_ptr_eq(gameAircraft[0].bomb, load ? load->bomb : NULL);
    }

    // it weighs its bombs by their type: a load of one type weighs as much more as its bombs do
    for (int32_t i = 0; i < a->numBombLoads; i++) {
      char value[8];
      Str_Format(value, sizeof(value), "%d", i + 1);
      ck_assert(InfoString_Set(cl->persistent.userInfo, "bombLoad", value));

      G_InitInventory_Aces(cl);
      G_WriteAircraftStats(cl);

      const PMoveBombLoad *load = &a->bombLoads[i];
      const float fuel = cl->inventory[AMMO_FUEL] / 10.f;
      const float empty = Pm_AircraftMass(a, fuel, cl->inventory[AMMO_BULLETS], 0.f);
      ck_assert_int_eq(cl->ps.stats[STAT_MASS], (int16_t) lroundf(empty + load->count * load->bomb->mass));
    }

    // a bot sets none, whatever its settings say
    struct GameAi bot;
    cl->ai = &bot;
    G_InitInventory_Aces(cl);
    ck_assert_int_eq(full, cl->inventory[AMMO_FUEL]);
    ck_assert_int_eq(a->bombLoads[0].count, cl->inventory[AMMO_BOMBS]);
  }
END_TEST

/**
 * @brief A gunner killed in flight is carried as a death in the pilot's legs' sequence, each of the two
 * gunners' on his own, and the pilot's torso sits on.
 */
START_TEST(gunner_killed_in_flight_dies)
  {
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    const PMoveAircraft *a = Pm_Aircraft(gotha);

    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->entity->s.model1 = MODEL_CLIENT;
    cl->entity->s.animation1 = ANIM_TORSO_STAND1;
    gameAircraft[0].index = gotha;
    gameAircraft[0].gunners[0].health = gameAircraft[0].gunners[1].health = PM_GUNNER_HEALTH;

    G_ClientAnimation_Aces(cl);
    ck_assert_int_eq(cl->entity->s.AIRCRAFT_GUNNERS, ANIM_LEGS_IDLECR);

    // the rear gunner is killed: his death rides in the legs, and the pilot sits on
    gameAircraft[0].gunners[1].health = 0.f;
    G_ClientAnimation_Aces(cl);
    ck_assert(Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 1)));
    ck_assert(!Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 0)));
    ck_assert(G_IsAnimation(cl, ANIM_TORSO_STAND1));

    gameAircraft[0].gunners[0].health = 0.f;
    G_ClientAnimation_Aces(cl);
    ck_assert(Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 0)));
    ck_assert(Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 1)));

    cl->entity->s.model1 = 0;
  }
END_TEST

/**
 * @brief A pilot sits at ease, and keeps a wave: his head shows where he looks, so the game gives him no
 * glances of its own.
 */
START_TEST(pilot_sits_at_ease)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->entity->s.model1 = MODEL_CLIENT;
    cl->entity->s.animation1 = ANIM_TORSO_STAND1;
    cl->entity->s.animation2 = ANIM_LEGS_JUMP1;
    cl->animation1Time = 0;
    for (int32_t m = 0; m < MAX_AIRCRAFT_MOUNTS; m++) {
      gameAircraft[0].gunners[m].health = PM_GUNNER_HEALTH;
    }

    gameLevel.time = 1000;
    G_ClientAnimation_Aces(cl);
    ck_assert(G_IsAnimation(cl, ANIM_LEGS_IDLECR));
    ck_assert(G_IsAnimation(cl, ANIM_TORSO_STAND1));

    G_SetAnimation(cl, ANIM_TORSO_GESTURE, true);
    gameLevel.time += 60000;
    G_ClientAnimation_Aces(cl);
    ck_assert(G_IsAnimation(cl, ANIM_TORSO_GESTURE));

    cl->entity->s.model1 = 0;
  }
END_TEST

/**
 * @brief The pilot who did the most damage to the aircraft is credited with downing it, though another
 * struck the blow; and with no damage done, the one who struck it is.
 */
START_TEST(kill_credit_goes_to_the_most_damage)
  {
    GameClient *victim = Test_Client(0, NULL, NULL);
    Test_Client(1, NULL, NULL);
    Test_Client(2, NULL, NULL);

    ck_assert_ptr_eq(&entities[2], G_ClientKiller_Aces(victim, &entities[2], 0));

    gameAircraft[0].damage[1] = 30.f;
    gameAircraft[0].damage[2] = 10.f;
    ck_assert_ptr_eq(&entities[1], G_ClientKiller_Aces(victim, &entities[2], 0));

    // the victim's own damage to itself is no credit
    gameAircraft[0].damage[0] = 500.f;
    ck_assert_ptr_eq(&entities[1], G_ClientKiller_Aces(victim, &entities[2], 0));

    // and a pilot who has left is none's
    entities[1].inUse = false;
    ck_assert_ptr_eq(&entities[2], G_ClientKiller_Aces(victim, NULL, 0));
  }
END_TEST

/**
 * @brief The killer scores a kill's points and a frag, and every other pilot who damaged the aircraft
 * an assist's.
 */
START_TEST(kill_and_assist_credit)
  {
    GameClient *victim = Test_Client(0, NULL, NULL);
    GameClient *killer = Test_Client(1, NULL, NULL);
    GameClient *helper = Test_Client(2, NULL, NULL);
    GameClient *bystander = Test_Client(3, NULL, NULL);

    gameAircraft[0].damage[1] = 30.f;
    gameAircraft[0].damage[2] = 10.f;

    G_ClientScoreKill_Aces(victim, &entities[1], 0);

    ck_assert_int_eq(1, killer->persistent.frags);
    ck_assert_int_eq(G_KILL_POINTS, killer->persistent.score);
    ck_assert_int_eq(0, killer->persistent.assists);

    ck_assert_int_eq(0, helper->persistent.frags);
    ck_assert_int_eq(G_ASSIST_POINTS, helper->persistent.score);
    ck_assert_int_eq(1, helper->persistent.assists);

    ck_assert_int_eq(0, bystander->persistent.score);
    ck_assert_int_eq(0, bystander->persistent.assists);
    ck_assert_int_eq(0, victim->persistent.score);
  }
END_TEST

/**
 * @brief A pilot whose fire struck their own teammate earns no assist for an enemy's downing them.
 */
START_TEST(no_assist_against_a_teammate)
  {
    gameLevel.teams = true;

    GameClient *victim = Test_Client(0, NULL, NULL), *friendly = Test_Client(1, NULL, NULL);
    GameClient *killer = Test_Client(2, NULL, NULL), *helper = Test_Client(3, NULL, NULL);

    victim->persistent.team = friendly->persistent.team = &gameTeamList[TEAM_RED];
    killer->persistent.team = helper->persistent.team = &gameTeamList[TEAM_BLUE];

    gameAircraft[0].damage[1] = 10.f;
    gameAircraft[0].damage[2] = 30.f;
    gameAircraft[0].damage[3] = 10.f;

    G_ClientScoreKill_Aces(victim, &entities[2], 0);

    ck_assert_int_eq(G_KILL_POINTS, killer->persistent.score);
    ck_assert_int_eq(1, helper->persistent.assists);
    ck_assert_int_eq(0, friendly->persistent.assists);
    ck_assert_int_eq(0, friendly->persistent.score);
  }
END_TEST

/**
 * @brief Downing a teammate costs the pilot what a kill earns, and earns the others nothing; and a
 * pilot who is the cause of their own death scores as the game's default does.
 */
START_TEST(kill_credit_team_and_self)
  {
    gameLevel.teams = true;

    GameClient *victim = Test_Client(0, NULL, NULL);
    GameClient *friendly = Test_Client(1, NULL, NULL);
    GameClient *helper = Test_Client(2, NULL, NULL);

    victim->persistent.team = friendly->persistent.team = &gameTeamList[TEAM_RED];
    helper->persistent.team = &gameTeamList[TEAM_BLUE];

    gameAircraft[0].damage[2] = 10.f;

    G_ClientScoreKill_Aces(victim, &entities[1], 0);

    ck_assert_int_eq(-1, friendly->persistent.frags);
    ck_assert_int_eq(-G_KILL_POINTS, friendly->persistent.score);
    ck_assert_int_eq(0, helper->persistent.score);
    ck_assert_int_eq(0, helper->persistent.assists);

    // a suicide, and a death with no killer at all, are the previous hook's to score
    G_ClientScoreKill_Aces(victim, &entities[0], 0);
    ck_assert_int_eq(-1, victim->persistent.frags);

    G_ClientScoreKill_Aces(victim, NULL, 0);
    ck_assert_int_eq(-1, victim->persistent.frags);
  }
END_TEST

static GameResult posted[TEST_CLIENTS * 2];
static size_t numPosted, posts;

static void Test_PostResults(const GameResult *results, size_t resultsLen) {

  ck_assert_uint_le(resultsLen, lengthof(posted));
  memcpy(posted, results, resultsLen * sizeof(*results));

  numPosted = resultsLen;
  posts++;
}

static void Test_NoClientHook(GameClient *cl) {
}

/**
 * @brief A match's results are its human pilots', once: those in it as it ends, and those who left it, or went to
 * spectate, before. A bot has none, nor has one who never flew, or has no guid, and the next match starts with none.
 */
START_TEST(results_are_posted_once)
  {
    gi.PostResults = Test_PostResults;
    gamePrevious.ClientWillDisconnect = Test_NoClientHook;
    gamePrevious.ClientWillResetStats = Test_NoClientHook;
    posts = 0;

    Str_Copy(gameLevel.name, "cappy", sizeof(gameLevel.name));
    Str_Copy(gameTeamList[TEAM_BLUE].name, "Entente", sizeof(gameTeamList[TEAM_BLUE].name));

    G_ClearResults();

    static const char *const pilots[TEST_CLIENTS] = { "Hawker", "Udet", "Idle", "Leaver", "Nobody" };
    for (int32_t i = 0; i < TEST_CLIENTS; i++) {
      GameClient *cl = Test_Client(i, NULL, NULL);
      cl->persistent.team = &gameTeamList[TEAM_BLUE];
      Str_Copy(cl->persistent.netName, pilots[i], sizeof(cl->persistent.netName));
      if (i != 4) {
        Str_Copy(cl->persistent.guid, pilots[i], sizeof(cl->persistent.guid));
      }
      if (i != 2) {
        cl->persistent.flightTime = 61500;
      }
    }

    GameAi ai = { 0 };
    clients[1].ai = &ai;

    clients[0].persistent.score = 17;
    clients[0].persistent.objectives = 4;
    clients[0].persistent.frags = 2;
    clients[0].persistent.assists = 3;
    clients[0].persistent.deaths = 1;

    // one leaves the match, and one goes to spectate and comes back to fly again
    G_ClientWillDisconnect_Aces(&clients[3]);
    clients[3].inUse = false;

    G_ClientWillResetStats_Aces(&clients[0]);
    clients[0].persistent.score = 5;

    G_PostResults();
    ck_assert_uint_eq(posts, 1);
    ck_assert_uint_eq(numPosted, 3);
    ck_assert_str_eq(posted[0].player, "Leaver");

    const GameResult *r = &posted[1];
    ck_assert_str_eq(r->player, "Hawker");
    ck_assert_str_eq(r->playerGuid, "Hawker");
    ck_assert_str_eq(r->level, "cappy");
    ck_assert_str_eq(r->team, "Entente");
    ck_assert_int_eq(r->points, 17);
    ck_assert_int_eq(r->objectives, 4);
    ck_assert_int_eq(r->frags, 2);
    ck_assert_int_eq(r->assists, 3);
    ck_assert_int_eq(r->deaths, 1);
    ck_assert_int_eq(r->duration, 61);

    ck_assert_str_eq(posted[2].player, "Hawker");
    ck_assert_int_eq(posted[2].points, 5);

    // through the intermission, no more are sent, and one who leaves it adds none to the next match
    G_PostResults();
    G_ClientWillDisconnect_Aces(&clients[0]);
    clients[0].inUse = false;
    ck_assert_uint_eq(posts, 1);

    G_ClearResults();
    G_PostResults();
    ck_assert_uint_eq(posts, 2);
    ck_assert_uint_eq(numPosted, 0);
  }
END_TEST

/**
 * @brief The stats name what brings an aircraft down as a pilot would.
 */
START_TEST(weapons_have_their_own_names)
  {
    ck_assert_str_eq(G_WeaponName_Aces(MOD_MACHINEGUN), "Machine gun");
    ck_assert_str_eq(G_WeaponName_Aces(MOD_FIREBALL), "Fire");
    ck_assert_str_eq(G_WeaponName_Aces(MOD_FALLING), "Crash");
    ck_assert_str_eq(G_WeaponName_Aces(MOD_EXPLOSIVE | MOD_FRIENDLY_FIRE), "Explosion");
  }
END_TEST

/**
 * @brief A client is flying if it is connected, with an aircraft in the world that is alive and moves
 * as one: not one mid-disconnect, nor one that is dead, nor one that is spectating.
 */
START_TEST(is_flying)
  {
    GameClient *cl = &clients[0];

    ck_assert(!G_IsFlying(cl));

    Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    ck_assert(G_IsFlying(cl));

    // a client that is leaving: in use, but with no entity left
    cl->entity = NULL;
    ck_assert(!G_IsFlying(cl));
    cl->entity = &entities[0];

    entities[0].inUse = false;
    ck_assert(!G_IsFlying(cl));
    entities[0].inUse = true;

    entities[0].dead = true;
    ck_assert(!G_IsFlying(cl));
    entities[0].dead = false;

    cl->ps.pmState.type = PM_SPECTATOR;
    ck_assert(!G_IsFlying(cl));
    cl->ps.pmState.type = PM_NORMAL;

    cl->inUse = false;
    ck_assert(!G_IsFlying(cl));
  }
END_TEST

/**
 * @brief A stopped engine is stopped for good: it delivers no power however the pilot works the
 * throttle and the mixture, or sets the magnetos, its propeller winds down, and it is not heard.
 */
START_TEST(engine_stopped_for_good)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    cl->inventory[AMMO_FUEL] = 1000;

    GameAircraftState *s = &gameAircraft[0];
    const PMoveAircraft *a = Pm_Aircraft(s->index);

    s->engine = s->power = 1.f;
    s->rpm = a->rpm;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);

    PMoveControls controls = { .throttle = 1.f };
    controls.mixture = Pm_IdealMixture(a, 0.f);

    G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
    ck_assert(s->power > 0.f);

    G_StopEngine(cl, s);
    ck_assert_float_eq(0.f, s->power);
    ck_assert_float_eq(0.f, s->engine);
    ck_assert_int_eq(EF_ENGINE_OUT, entities[0].s.effects & EF_ENGINE_STATE);

    // a swap within the settling time that a swapped engine runs on, and a pilot hard at work to
    // restart it, changes nothing
    gameLevel.time = 1000;
    s->swapTime = gameLevel.time;

    for (int32_t i = 0; i < 1000; i++) {
      G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(0.f, s->power);
      ck_assert_float_eq(0.f, s->engine);
    }

    G_WriteAircraftStats(cl);
    ck_assert_int_eq(0, cl->ps.stats[STAT_ENGINE_POWER]);
    ck_assert_int_eq(0, cl->ps.stats[STAT_ENGINE_HEALTH]);
  }
END_TEST

/**
 * @brief Negative g starves an engine of its fuel: it falters, and stops, and is told to every client
 * as a lean engine is, so that it coughs; at positive g again it catches by itself, the pilot's levers
 * as they were, and gives its full power. A light push, held, does neither, nor does a roll through
 * inverted.
 */
START_TEST(engine_starves_under_negative_g)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    cl->inventory[AMMO_FUEL] = 1000;

    GameAircraftState *s = &gameAircraft[0];
    const PMoveAircraft *a = Pm_Aircraft(s->index);

    s->engine = s->power = 1.f;
    s->rpm = a->rpm;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
    s->starved = 0.f;

    // the radiator open, as an engine that stands still at full throttle, a big one's, would otherwise heat past its
    // working temperature, and fall short of its full power for that, not for starving
    PMoveControls controls = { .throttle = 1.f, .radiator = 1.f };
    controls.mixture = Pm_IdealMixture(a, 0.f);

    // a light push, held, does nothing
    for (int32_t i = 0; i < 1000; i++) {
      G_RunEngine(cl, s, &controls, true, -.25f, G_Airspeed(cl), .01f);
    }
    ck_assert_float_eq(0.f, s->starved);
    ck_assert_float_eq(1.f, s->power);

    // nor does a second and a half inverted, a roll through it
    for (int32_t i = 0; i < 150; i++) {
      G_RunEngine(cl, s, &controls, true, -1.f, G_Airspeed(cl), .01f);
    }
    ck_assert_float_eq(1.f, s->power);

    for (int32_t i = 0; i < 200; i++) {
      G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
    }
    ck_assert_float_eq(0.f, s->starved);

    // held inverted, it falters, coughing, and stops within a few seconds
    float falters = 0.f, stops = 0.f;
    for (int32_t i = 1; i <= 800 && !stops; i++) {
      G_RunEngine(cl, s, &controls, true, -1.f, G_Airspeed(cl), .01f);
      if (!falters && s->power < 1.f) {
        falters = i * .01f;
        G_WriteAircraftStats(cl);
        ck_assert_int_gt(cl->ps.stats[STAT_ENGINE_STARVED], 0);
      }
      if (!stops && s->power <= 0.f) {
        stops = i * .01f;
      }
    }

    ck_assert(falters > 1.5f && falters < stops);
    ck_assert(stops > 3.5f && stops < 6.5f);
    ck_assert_float_eq(1.f, s->engine);

    // it is not heard firing, and runs on nothing, until the g is positive again
    for (int32_t i = 0; i < 100; i++) {
      G_RunEngine(cl, s, &controls, true, -1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(0.f, s->power);
    }

    float catches = 0.f, recovers = 0.f;
    for (int32_t i = 1; i <= 500 && !recovers; i++) {
      G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .01f);
      if (!catches && s->power > 0.f) {
        catches = i * .01f;
      }
      if (!recovers && s->power >= 1.f) {
        recovers = i * .01f;
      }
    }

    ck_assert(catches > .5f && catches < 2.f);
    ck_assert(recovers >= catches && recovers < 3.f);
    ck_assert_float_eq(1.f, s->engine);
  }
END_TEST

/**
 * @brief An engine that arrives stopped, on a field, starts only when its pilot switches its magnetos
 * on: not from their client's first commands, which carry the view's angles, whose yaw reads as an
 * open throttle, and no buttons; nor from the throttle opened with the magnetos off.
 */
START_TEST(engine_starts_by_its_magnetos)
  {
    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState.type = PM_NORMAL;
    cl->inventory[AMMO_FUEL] = 1000;

    // the Albatros's Mercedes sets its own mixture, so no lever but the throttle stops it catching
    GameAircraftState *s = &gameAircraft[0];
    s->index = Pm_AircraftIndex("albatros-d5");
    ck_assert_int_ge(s->index, 0);

    const PMoveAircraft *a = Pm_Aircraft(s->index);
    ck_assert(a->autoMixture);

    // as a spawn on a field leaves it
    s->engine = 1.f;
    s->power = s->rpm = 0.f;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
    s->swapTime = 0;
    s->controls = (PMoveControls) { .mixture = Pm_IdealMixture(a, 0.f), .radiator = .5f };
    s->ignition = s->magnetos = false;

    // the view turned 90 degrees, which would read as the throttle wide open
    const PMoveCmd view = { .msec = 10, .angles = MakeVec3(0.f, 90.f, 0.f) };
    ck_assert_float_eq(0.f, Pm_Controls(&view).throttle);

    for (int32_t i = 0; i < 100; i++) {
      G_TakeControls(s, &view);
      G_RunEngine(cl, s, &s->controls, s->ignition, 1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(0.f, s->controls.throttle);
      ck_assert(!s->ignition);
      ck_assert_float_eq(0.f, s->power);
    }

    // the pilot opens the throttle, the magnetos off
    PMoveCmd cmd = { .msec = 10 };
    Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = Pm_IdealMixture(a, 0.f) }, &cmd);
    ck_assert(cmd.buttons & BUTTON_CONTROLS);

    for (int32_t i = 0; i < 100; i++) {
      G_TakeControls(s, &cmd);
      G_RunEngine(cl, s, &s->controls, s->ignition, 1.f, G_Airspeed(cl), .01f);
      ck_assert_float_eq(1.f, s->controls.throttle);
      ck_assert_float_eq(0.f, s->power);
    }

    // and switches them on
    G_SetSwitches(cl, true, false);
    G_TakeControls(s, &cmd);
    G_RunEngine(cl, s, &s->controls, s->ignition, 1.f, G_Airspeed(cl), .01f);
    ck_assert(s->ignition);
    ck_assert(s->power > 0.f);
  }
END_TEST

/**
 * @return The temperature, in degrees, that the aircraft's engine settles to at the altitude at full
 * throttle, flying at its climbing speed, the mixture ideal, and the radiator worked as a bot works it.
 */
static float Test_EngineTemperature(int32_t index, float altitude) {

  GameClient *cl = Test_Client(0, NULL, NULL);
  cl->ps.pmState.type = PM_NORMAL;
  cl->inventory[AMMO_FUEL] = 30000;

  GameAircraftState *s = &gameAircraft[0];
  s->index = index;
  const PMoveAircraft *a = Pm_Aircraft(index);

  s->engine = s->power = 1.f;
  s->rpm = a->rpm;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);

  entities[0].s.origin = MakeVec3(0.f, 0.f, altitude);
  entities[0].velocity = MakeVec3(Pm_ClimbSpeed(a, altitude), 0.f, 0.f);

  const float middle = .5f * (a->temperatureMin + a->temperatureMax);
  const float range = a->temperatureMax - a->temperatureMin;

  for (int32_t i = 0; i < 6000; i++) {
    const PMoveControls controls = {
      .throttle = 1.f,
      .mixture = Pm_IdealMixture(a, altitude),
      .radiator = Clampf(.5f + 2.f * (s->temperature - middle) / range, 0.f, 1.f),
    };
    G_RunEngine(cl, s, &controls, true, 1.f, G_Airspeed(cl), .1f);
    s->engine = 1.f;
  }

  return s->temperature;
}

/**
 * @brief An engine is cooled by the air that flows past it, which thins with the height as its power
 * does: climbing at full throttle, every engine stays warm enough for its working band from the
 * ground to three kilometres, where the bots cruise and most fights are, a rotary's spinning
 * cylinders, which have no radiator to close, as well as an inline's, and runs no hotter for the
 * height. Higher, a rotary whose power falls away faster than the density law's, as its ceiling has
 * it, makes less heat, and its pilot leans it to keep it warm.
 */
START_TEST(engine_holds_its_band_at_height)
  {
    const float altitudes[] = { 0.f, 1500.f, 3000.f };

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      float temperatures[lengthof(altitudes)];
      for (size_t h = 0; h < lengthof(altitudes); h++) {
        temperatures[h] = Test_EngineTemperature(i, altitudes[h]);
      }

      Test_Report("%s: climbing at full throttle, its engine runs at %.0f degrees at sea level, %.0f at 1.5 km and %.0f at 3 km, "
                  "in a band of %.0f to %.0f\n", a->name, temperatures[0], temperatures[1], temperatures[2], a->temperatureMin, a->temperatureMax);

      for (size_t h = 0; h < lengthof(altitudes); h++) {
        ck_assert_float_ge(temperatures[h], a->temperatureMin);
        ck_assert_float_le(temperatures[h], temperatures[0]);
      }
    }
  }
END_TEST

/**
 * @brief The command that a test last passed on to Quetoo's handler.
 */
static const char *previousCommand;

static bool Test_HandleClientCommand(GameClient *cl, const char *cmd) {
  previousCommand = cmd;
  return false;
}

static int32_t Test_Argc(void) {
  return 1;
}

/**
 * @brief Each of aces's commands reaches its own handler: respawn, which the respawn menu's Fly sends,
 * latches a dead pilot's respawn, and says nothing; release and claim answer a pilot who has no flight's
 * plane to hand back or to take; give is refused; and any other command is Quetoo's.
 */
START_TEST(client_commands_reach_their_handlers) {

  gi.ClientPrint = Test_ClientPrint;
  gi.Argc = Test_Argc;
  gamePrevious.HandleClientCommand = Test_HandleClientCommand;

  GameClient *cl = Test_Client(0, NULL, NULL);
  entities[0].dead = true;

  ck_assert(G_HandleClientCommand_Aces(cl, "respawn"));
  ck_assert(gameAircraft[0].respawn);
  ck_assert_int_eq(clientPrints, 0);
  ck_assert_ptr_null(previousCommand);

  ck_assert(G_HandleClientCommand_Aces(cl, "release"));
  ck_assert_str_eq(clientPrinted, "You are not flying a flight's plane\n");

  ck_assert(G_HandleClientCommand_Aces(cl, "claim"));
  ck_assert_ptr_nonnull(strstr(clientPrinted, "No seat to claim"));
  ck_assert_ptr_null(previousCommand);

  // give is refused, and never reaches Quetoo's, which would fill the pilot's inventory
  ck_assert(G_HandleClientCommand_Aces(cl, "give"));
  ck_assert_str_eq(clientPrinted, "There is nothing to give in Aces\n");
  ck_assert_ptr_null(previousCommand);

  ck_assert(!G_HandleClientCommand_Aces(cl, "say"));
  ck_assert_str_eq(previousCommand, "say");
} END_TEST

/**
 * @brief The argument of the switch command a test sends.
 */
static const char *switchArgument;

static int32_t Test_SwitchArgc(void) {
  return 2;
}

static const char *Test_SwitchArgv(int32_t n) {
  return n == 1 ? switchArgument : "";
}

/**
 * @brief A pilot's switches, which the server holds, are set by their commands, and reach the flight
 * model by their stats at once: the magnetos on and off, and the auto-level engaged and released, each
 * leaving the other as it was. A pilot who is not flying sets neither.
 */
START_TEST(switch_commands_set_the_stats) {

  gi.Argc = Test_SwitchArgc;
  gi.Argv = Test_SwitchArgv;
  gamePrevious.HandleClientCommand = Test_HandleClientCommand;

  GameClient *cl = Test_Client(0, NULL, NULL);
  cl->ps.pmState.type = PM_NORMAL;
  entities[0].dead = false;

  GameAircraftState *s = &gameAircraft[0];
  memset(s, 0, sizeof(*s));

  switchArgument = "1";
  ck_assert(G_HandleClientCommand_Aces(cl, "setMagnetos"));
  ck_assert(s->magnetos);
  ck_assert_int_eq(1, cl->ps.stats[STAT_MAGNETOS]);
  ck_assert_int_eq(0, cl->ps.stats[STAT_AUTO_LEVEL]);

  ck_assert(G_HandleClientCommand_Aces(cl, "setAutoLevel"));
  ck_assert(s->autoLevel);
  ck_assert_int_eq(1, cl->ps.stats[STAT_AUTO_LEVEL]);
  ck_assert_int_eq(1, cl->ps.stats[STAT_MAGNETOS]);

  switchArgument = "0";
  ck_assert(G_HandleClientCommand_Aces(cl, "setMagnetos"));
  ck_assert(!s->magnetos);
  ck_assert_int_eq(0, cl->ps.stats[STAT_MAGNETOS]);
  ck_assert_int_eq(1, cl->ps.stats[STAT_AUTO_LEVEL]);

  ck_assert(G_HandleClientCommand_Aces(cl, "setAutoLevel"));
  ck_assert(!s->autoLevel);
  ck_assert_int_eq(0, cl->ps.stats[STAT_AUTO_LEVEL]);

  // a dead pilot's are left as they are, and the command is still aces's own
  entities[0].dead = true;
  switchArgument = "1";
  ck_assert(G_HandleClientCommand_Aces(cl, "setMagnetos"));
  ck_assert(!s->magnetos);
  ck_assert_int_eq(0, cl->ps.stats[STAT_MAGNETOS]);
  entities[0].dead = false;
} END_TEST

/**
 * @brief Puts the client in the aircraft of the index, flying in the air with its engine running, as
 * it is after a fight: shot up and burning, its tanks low and its guns empty, and its pilot with a
 * score.
 */
static GameClient *Test_Flying(int32_t index) {

  gi.LinkEntity = Test_LinkEntity;
  gi.ClientPrint = Test_ClientPrint;

  GameClient *cl = Test_Client(0, "aircraft", va("%s/default", Pm_Aircraft(index)->name));
  cl->ps.pmState.type = PM_NORMAL;
  cl->ps.pmState.flags = 0;

  entities[0].s.origin = cl->ps.pmState.origin = MakeVec3(100.f, 200.f, 1000.f);
  entities[0].velocity = cl->ps.pmState.velocity = MakeVec3(40.f, 5.f, -2.f);
  cl->ps.pmState.viewAngles = MakeVec3(-5.f, 30.f, 10.f);

  const PMoveAircraft *a = Pm_Aircraft(index);

  GameAircraftState *s = &gameAircraft[0];
  s->index = index;
  s->engine = s->power = .3f;
  s->rpm = .9f * a->rpm;
  s->temperature = a->temperatureMax + 20.f;
  s->airframe = .4f;
  s->elevator = 0.f;
  s->strain[0] = 5.f;
  s->fire = true;
  s->damage[1] = 30.f;

  cl->inventory[AMMO_FUEL] = 10;
  cl->inventory[AMMO_BULLETS] = 0;

  cl->persistent.score = 12;
  cl->persistent.frags = 3;

  return cl;
}

/**
 * @brief Applies the client's user info with the aircraft that it asks for changed, between the hooks
 * that aces installs, as the common game's G_ClientUserInfoChanged does.
 */
static void Test_AskAircraft(GameClient *cl, const char *aircraft) {

  char userInfo[sizeof(cl->persistent.userInfo)];
  Str_Copy(userInfo, cl->persistent.userInfo, sizeof(userInfo));
  ck_assert(InfoString_Set(userInfo, "aircraft", aircraft));

  G_ClientWillChangeUserInfo_Aces(cl, userInfo);
  Str_Copy(cl->persistent.userInfo, userInfo, sizeof(cl->persistent.userInfo));
  G_ClientDidChangeUserInfo_Aces(cl);
}

/**
 * @brief With cheats enabled, a pilot who asks for another aircraft in the air is swapped into it, in
 * place: where they were, at their attitude and speed, whole, with their tanks and guns full and their
 * engine running at the share of its rated speed that the last one's ran. No one dies, and no one
 * scores. Its engine runs on for a moment whatever the pilot's levers, which were set for the last one
 * until the client hears of the new one; and then as any does.
 */
START_TEST(aircraft_swap_in_flight)
  {
    // one whose mixture is the pilot's to set, and another to swap it in for
    int32_t to = -1;
    for (int32_t i = 0; i < Pm_NumAircraft() && to < 0; i++) {
      if (!Pm_Aircraft(i)->autoMixture) {
        to = i;
      }
    }
    ck_assert_int_ge(to, 0);
    const int32_t from = to ? 0 : 1;

    cheats.integer = 1;
    gameLevel.time = 60000;

    GameClient *cl = Test_Flying(from);

    const Vec3 origin = entities[0].s.origin;
    const Vec3 velocity = cl->ps.pmState.velocity;
    const Vec3 attitude = cl->ps.pmState.viewAngles;

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(to)->name));

    const GameAircraftState *s = &gameAircraft[0];
    const PMoveAircraft *a = Pm_Aircraft(to);

    // the aircraft they fly, which the movement and the client read from the statistics
    ck_assert_int_eq(to, s->index);
    ck_assert_int_eq(to, cl->ps.stats[STAT_AIRCRAFT]);

    ck_assert(Vec3_Equal(origin, entities[0].s.origin));
    ck_assert(Vec3_Equal(velocity, cl->ps.pmState.velocity));
    ck_assert(Vec3_Equal(attitude, cl->ps.pmState.viewAngles));
    ck_assert(!(cl->ps.pmState.flags & PMF_TIME_TELEPORT));

    ck_assert_float_eq(1.f, s->engine);
    ck_assert_float_eq(1.f, s->airframe);
    ck_assert_float_eq(1.f, s->elevator);
    ck_assert_float_eq(0.f, s->strain[0]);
    ck_assert_float_eq(0.f, s->damage[1]);
    ck_assert(!s->fire);
    ck_assert_float_eq(1.f, s->power);
    ck_assert_float_eq_tol(Minf(.9f * a->rpm, a->rpmMax), s->rpm, .01f);
    ck_assert_float_le(s->temperature, a->temperatureMax);

    ck_assert_int_eq(lroundf(a->fuel * 10.f), cl->inventory[AMMO_FUEL]);
    ck_assert_int_eq(a->bullets * a->numGuns, cl->inventory[AMMO_BULLETS]);

    for (int32_t i = 0; i < a->numMounts; i++) {
      ck_assert_int_eq(a->mounts[i].gunType->drum, s->gunners[i].rounds);
      ck_assert_int_eq(PM_GUNNER_ROUNDS, s->gunners[i].rounds + s->gunners[i].spare);
    }

    ck_assert(!entities[0].dead);
    ck_assert_int_eq(12, cl->persistent.score);
    ck_assert_int_eq(3, cl->persistent.frags);

    ck_assert_str_eq(va("You are flying the %s\n", a->title), clientPrinted);

    // starved of fuel by a mixture set for the last one, it runs on as it settles
    const PMoveControls controls = { .throttle = 1.f, .mixture = 0.f };
    ck_assert_float_eq(0.f, Pm_MixtureEfficiency(a, &controls, origin.z));

    G_RunEngine(cl, &gameAircraft[0], &controls, true, 1.f, G_Airspeed(cl), .01f);
    ck_assert_float_gt(gameAircraft[0].power, 0.f);

    gameLevel.time += 2000;
    G_RunEngine(cl, &gameAircraft[0], &controls, true, 1.f, G_Airspeed(cl), .01f);
    ck_assert_float_eq(0.f, gameAircraft[0].power);
  }
END_TEST

/**
 * @brief No pilot is swapped into another aircraft but where cheats are allowed, alone on the server or
 * with `g_cheats`, and they are told that it waits for their next flight; nor into one of the other
 * team's, nor one that is none's; nor is a bot, nor a pilot who is not flying. A livery alone is no
 * other aircraft.
 */
START_TEST(aircraft_swap_needs_cheats)
  {
    ck_assert_int_gt(Pm_NumAircraft(), 1);

    const char *other = va("%s/default", Pm_Aircraft(1)->name);

    GameClient *cl = Test_Flying(0);
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(0, gameAircraft[0].index);
    ck_assert_float_eq(.3f, gameAircraft[0].engine);
    ck_assert_str_eq(va("Cheats are disabled: you will fly the %s on your next flight\n", Pm_Aircraft(1)->title), clientPrinted);

    // alone on the server, they may
    maxClients.integer = 1;
    cl = Test_Flying(0);
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(1, gameAircraft[0].index);
    maxClients.integer = TEST_CLIENTS;

    cheats.integer = 1;

    cl = Test_Flying(0);
    clientPrints = 0;
    Test_AskAircraft(cl, va("%s/red", Pm_Aircraft(0)->name));
    ck_assert_float_eq(.3f, gameAircraft[0].engine);
    ck_assert_int_eq(0, clientPrints);

    cl = Test_Flying(0);
    Test_AskAircraft(cl, "nothing/default");
    ck_assert_int_eq(0, gameAircraft[0].index);
    ck_assert_str_eq("There is no aircraft nothing\n", clientPrinted);

    struct GameAi bot;
    cl = Test_Flying(0);
    cl->ai = &bot;
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(0, gameAircraft[0].index);
    cl->ai = NULL;

    cl = Test_Flying(0);
    entities[0].dead = true;
    Test_AskAircraft(cl, other);
    ck_assert_int_eq(0, gameAircraft[0].index);
    entities[0].dead = false;

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    const int32_t ours = Test_TeamAircraft(entente, central), theirs = Test_TeamAircraft(central, entente);
    ck_assert_int_ge(ours, 0);
    ck_assert_int_ge(theirs, 0);

    gameLevel.teams = true;
    cl = Test_Flying(ours);
    cl->persistent.team = entente;
    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(theirs)->name));
    ck_assert_int_eq(ours, gameAircraft[0].index);
  }
END_TEST

/**
 * @brief On the ground, a swap keeps a stopped engine stopped, and a running one running. At rest, the
 * new aircraft is set on its own gear by the movement, as one spawned on a field is; rolling, it rolls
 * on at its speed, its gear as low as the last one's.
 */
START_TEST(aircraft_swap_on_the_ground)
  {
    // the aircraft that stands lowest on its gear, and the one that stands highest
    int32_t low = 0, high = 0;
    for (int32_t i = 1; i < Pm_NumAircraft(); i++) {
      if (Pm_Aircraft(i)->wheels.z > Pm_Aircraft(low)->wheels.z) {
        low = i;
      }
      if (Pm_Aircraft(i)->wheels.z < Pm_Aircraft(high)->wheels.z) {
        high = i;
      }
    }
    ck_assert_int_ne(low, high);

    cheats.integer = 1;

    // at rest, its engine stopped
    GameClient *cl = Test_Flying(low);
    cl->ps.pmState.flags = PMF_ON_GROUND;
    entities[0].velocity = cl->ps.pmState.velocity = Vec3_Zero();
    gameAircraft[0].power = gameAircraft[0].rpm = 0.f;

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(high)->name));
    ck_assert_int_eq(high, gameAircraft[0].index);
    ck_assert_float_eq(0.f, gameAircraft[0].power);
    ck_assert_float_eq(0.f, gameAircraft[0].rpm);
    ck_assert_float_eq(1.f, gameAircraft[0].engine);
    ck_assert_int_eq(EF_ENGINE_OUT, entities[0].s.effects & EF_ENGINE_STATE);
    ck_assert(cl->ps.pmState.flags & PMF_TIME_TELEPORT);

    // at rest, its engine idling
    cl = Test_Flying(low);
    cl->ps.pmState.flags = PMF_ON_GROUND;
    entities[0].velocity = cl->ps.pmState.velocity = Vec3_Zero();
    gameAircraft[0].rpm = .3f * Pm_Aircraft(low)->rpm;

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(high)->name));
    ck_assert_float_eq(1.f, gameAircraft[0].power);
    ck_assert_float_eq_tol(.3f * Pm_Aircraft(high)->rpm, gameAircraft[0].rpm, .01f);

    // rolling, on its wheels with its tail up
    cl = Test_Flying(low);
    cl->ps.pmState.flags = PMF_ON_GROUND;
    entities[0].velocity = cl->ps.pmState.velocity = MakeVec3(20.f, 0.f, 0.f);
    cl->ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);

    const float ground = Test_GearHeight(Pm_Aircraft(low), entities[0].s.origin, cl->ps.pmState.viewAngles);

    Test_AskAircraft(cl, va("%s/default", Pm_Aircraft(high)->name));
    ck_assert_int_eq(high, gameAircraft[0].index);
    ck_assert(!(cl->ps.pmState.flags & PMF_TIME_TELEPORT));
    ck_assert(Vec3_Equal(MakeVec3(20.f, 0.f, 0.f), cl->ps.pmState.velocity));
    ck_assert_float_eq_tol(ground, Test_GearHeight(Pm_Aircraft(high), entities[0].s.origin, cl->ps.pmState.viewAngles), .001f);
    ck_assert_float_gt(entities[0].s.origin.z, 1000.f);
    ck_assert(Vec3_Equal(entities[0].s.origin, cl->ps.pmState.origin));
  }
END_TEST

/**
 * @brief A piece of artillery's entity, and the entities that mark its targets.
 */
static GameEntity pieceEntity;
static GameEntity targetEntities[3];

/**
 * @return The level's only artillery piece, a field gun of the team, scoring the points, whole.
 */
static GameGroundGun *Test_Artillery(const GameTeam *team, int32_t points) {

  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;

  configStrings = 0;
  friendlyFire.value = 0.f;
  gameLevel.teams = true;

  memset(&pieceEntity, 0, sizeof(pieceEntity));
  pieceEntity.inUse = true;
  pieceEntity.takeDamage = true;

  memset(gameGroundGuns, 0, sizeof(gameGroundGuns));
  gameNumGroundGuns = 1;

  GameGroundGun *a = &gameGroundGuns[0];
  a->ent = &pieceEntity;
  a->piece = Pm_Artillery(PM_ARTILLERY_LIGHT_GUN);
  a->team = team;
  a->points = points;
  a->rate = a->piece->rate;
  a->firing = true;

  pieceEntity.health = pieceEntity.maxHealth = a->piece->health;

  return a;
}

/**
 * @brief A machine gun's crew swing it as a mount swung by hand goes: no faster than its limit, slow to start
 * and to stop, and without passing the lead.
 */
START_TEST(nest_swings_at_the_rate_its_mount_allows)
  {
    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_RED], 3);
    GameEntity *ent = a->ent;

    ent->s.angles.y = 0.f;
    a->yawRate = a->elevation = a->elevationRate = 0.f;
    gameLevel.time = 10000;
    ent->timestamp = gameLevel.time;

    // a lead at right angles to the barrel: the first tick turns it hardly at all, for it must take up its swing
    const Vec3 lead = MakeVec3(0.f, 1.f, 0.f);
    float previous = 0.f, most = 0.f;

    gameLevel.time += 50;
    G_Nest_Aim(a, lead);
    ck_assert_float_lt(ent->s.angles.y, 1.f);
    previous = ent->s.angles.y;

    for (int32_t i = 1; i < 20; i++) {
      gameLevel.time += 50;
      G_Nest_Aim(a, lead);
      most = Maxf(most, ent->s.angles.y - previous);
      previous = ent->s.angles.y;
    }

    // after a second, it has swung 40 degrees a second at most, and is the less for the start it took
    ck_assert_float_le(ent->s.angles.y, 40.f);
    ck_assert_float_gt(ent->s.angles.y, 15.f);
    ck_assert_float_le(most, 40.f * .05f + .01f);

    // and it comes to rest on the lead, and does not pass it
    float highest = 0.f;
    for (int32_t i = 0; i < 100; i++) {
      gameLevel.time += 50;
      G_Nest_Aim(a, lead);
      highest = Maxf(highest, ent->s.angles.y);
    }

    ck_assert_float_le(highest, 90.01f);
    ck_assert_float_ge(ent->s.angles.y, 89.f);
    ck_assert_float_le(fabsf(a->yawRate), 1.f);

    // the barrel rises to a lead above it, at the least of the elevation's limit
    a->elevation = 0.f;
    for (int32_t i = 0; i < 100; i++) {
      gameLevel.time += 50;
      G_Nest_Aim(a, Vec3_Normalize(MakeVec3(0.f, 1.f, 1.f)));
    }
    ck_assert_float_ge(a->elevation, 44.f);
    ck_assert_float_le(a->elevation, 45.01f);
    ck_assert_float_eq(a->ent->s.angles.x, -a->elevation);
  }
END_TEST

/**
 * @brief An aircraft that crosses close by outruns the gun, and one that crosses far off does not.
 */
START_TEST(nest_loses_an_aircraft_that_crosses_close)
  {
    static const float offsets[] = { 25.f, 300.f };
    float worst[2] = { 0.f, 0.f };

    for (int32_t n = 0; n < 2; n++) {
      GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_RED], 3);
      GameEntity *ent = a->ent;
      ent->s.origin = Vec3_Zero();
      a->yawRate = a->elevation = a->elevationRate = 0.f;

      // it flies past the nest, at 40 m/s, from 80 m of it on one side to 80 m on the other
      gameLevel.time = 10000;
      for (float t = -2.f; t <= 2.f; t += .05f) {
        const Vec3 aircraft = MakeVec3(40.f * t, offsets[n], 0.f);
        const Vec3 dir = Vec3_Normalize(aircraft);

        if (t == -2.f) {
          ent->s.angles.y = Degrees(atan2f(dir.y, dir.x));
          ent->timestamp = gameLevel.time;
        }

        gameLevel.time += 50;
        G_Nest_Aim(a, dir);

        const float off = Degrees(acosf(Clampf(Vec3_Dot(G_Nest_Barrel(a), dir), -1.f, 1.f)));
        worst[n] = Maxf(worst[n], off);
      }
    }

    // close by, it is swept away from the barrel by more than the crew lose an aircraft at, and far off it is not
    ck_assert_float_gt(worst[0], 30.f);
    ck_assert_float_lt(worst[1], 5.f);
  }
END_TEST

/**
 * @brief A piece fires at its target alone, again and again; or, if its target is of an entity team, at
 * each of the team's members in turn, from its target on, and around again.
 */
START_TEST(artillery_cycles_its_targets)
  {
    memset(targetEntities, 0, sizeof(targetEntities));

    GameEntity *a = &targetEntities[0], *b = &targetEntities[1], *c = &targetEntities[2];

    // alone, it is its only target
    const GameEntity *targets[G_MAX_ARTILLERY_TARGETS];
    ck_assert_int_eq(G_Artillery_Targets(b, targets, lengthof(targets)), 1);
    ck_assert_ptr_eq(targets[0], b);

    // chained, as G_InitEntityTeams chains a team: a, the master, then b, then c
    a->team = b->team = c->team = "line";
    a->teamMaster = b->teamMaster = c->teamMaster = a;
    a->teamNext = b;
    b->teamNext = c;
    b->flags = c->flags = FL_TEAM_SLAVE;

    ck_assert_int_eq(G_Artillery_Targets(b, targets, lengthof(targets)), 3);
    ck_assert_ptr_eq(targets[0], b);
    ck_assert_ptr_eq(targets[1], c);
    ck_assert_ptr_eq(targets[2], a);

    ck_assert_int_eq(G_Artillery_Targets(a, targets, lengthof(targets)), 3);
    ck_assert_ptr_eq(targets[0], a);
    ck_assert_ptr_eq(targets[1], b);
    ck_assert_ptr_eq(targets[2], c);

    // no more than it has room for
    ck_assert_int_eq(G_Artillery_Targets(c, targets, 2), 2);
    ck_assert_ptr_eq(targets[0], c);
    ck_assert_ptr_eq(targets[1], a);

    // and it fires at them in turn, round and round
    GameGroundGun *piece = Test_Artillery(NULL, 3);
    const int32_t count = G_Artillery_Targets(b, targets, lengthof(targets));
    for (int32_t i = 0; i < count; i++) {
      piece->targets[piece->numTargets++].ent = targets[i];
    }

    const GameEntity *order[] = { b, c, a, b, c, a, b };
    for (size_t i = 0; i < lengthof(order); i++) {
      ck_assert_ptr_eq(G_Artillery_NextTarget(piece)->ent, order[i]);
    }

    piece->numTargets = 0;
    ck_assert_ptr_null(G_Artillery_NextTarget(piece));
  }
END_TEST

/**
 * @brief An enemy piece is destroyed when its health is gone, by bullets or a blast, and scores once: its
 * points to the pilot who did it the most damage, and an assist's to another who damaged it. It is published
 * destroyed, takes no more damage, and scores no more.
 */
START_TEST(artillery_destroyed_scores_once)
  {
    GameClient *first = Test_Client(0, NULL, NULL), *second = Test_Client(1, NULL, NULL);
    first->persistent.team = second->persistent.team = &gameTeamList[TEAM_RED];

    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_BLUE], 3);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 150, .flags = DMG_BULLET });
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[1], .damage = 20, .flags = DMG_BULLET });
    ck_assert(!a->destroyed);
    ck_assert_int_eq(pieceEntity.health, a->piece->health - 170);

    // the generic radius damage does not reach it: G_GroundGun_Blast does
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 200, .flags = DMG_RADIUS });
    ck_assert(!a->destroyed);
    ck_assert_int_eq(pieceEntity.health, a->piece->health - 170);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 100, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert(!G_GroundGun_IsStanding(a));
    ck_assert(!pieceEntity.takeDamage);
    ck_assert(pieceEntity.s.effects & EF_CORPSE);
    ck_assert_int_eq(configStrings, 1);

    ck_assert_int_eq(first->persistent.score, 3);
    ck_assert_int_eq(second->persistent.score, G_ASSIST_POINTS);
    ck_assert_int_eq(second->persistent.assists, 1);
    ck_assert_int_eq(gameTeamList[TEAM_RED].frags, 3 + G_ASSIST_POINTS);

    // destroyed, it scores no more
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[1], .damage = 500, .flags = DMG_BULLET });
    ck_assert_int_eq(first->persistent.score, 3);
    ck_assert_int_eq(second->persistent.score, G_ASSIST_POINTS);
    ck_assert_int_eq(configStrings, 1);
  }
END_TEST

/**
 * @brief A piece scores its own `points`, as a mission author sets them, and its own team's fire does it
 * no damage, but as g_friendlyFire allows, which then costs a team kill's points.
 */
START_TEST(artillery_points_and_friendly_fire)
  {
    GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
    red->persistent.team = &gameTeamList[TEAM_RED];
    blue->persistent.team = &gameTeamList[TEAM_BLUE];

    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_BLUE], 12);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[1], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(!a->destroyed);
    ck_assert_int_eq(pieceEntity.health, a->piece->health);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert_int_eq(red->persistent.score, 12);
    ck_assert_int_eq(blue->persistent.score, 0);

    // with friendly fire, a piece of the pilot's own team can be destroyed, at a team kill's cost
    a = Test_Artillery(&gameTeamList[TEAM_BLUE], 12);
    friendlyFire.value = 1.f;

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[1], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);
    ck_assert_int_eq(blue->persistent.frags, -1);

    // but an enemy who damaged it is credited, though its own team struck the blow
    a = Test_Artillery(&gameTeamList[TEAM_BLUE], 12);
    friendlyFire.value = 1.f;

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 50, .flags = DMG_BULLET });
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[1], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert_int_eq(red->persistent.score, 24);
    ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);
  }
END_TEST

/**
 * @brief Bullets from an enemy send the crew of the piece they strike under cover for a minute, and the
 * crews of their team's pieces within 40 m; a piece further off, their own team's bullets and a bomb's
 * blast scatter no one; and each strafing run keeps them down a minute longer.
 */
static GameEntity coverEntities[2];

START_TEST(artillery_cover)
  {
    GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
    red->persistent.team = &gameTeamList[TEAM_RED];
    blue->persistent.team = &gameTeamList[TEAM_BLUE];

    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_BLUE], 3);
    pieceEntity.s.origin = Vec3_Zero();

    const Vec3 origins[] = { MakeVec3(25.f, 0.f, 0.f), MakeVec3(200.f, 0.f, 0.f) };
    for (int32_t i = 0; i < 2; i++) {
      memset(&coverEntities[i], 0, sizeof(coverEntities[i]));
      coverEntities[i].inUse = true;
      coverEntities[i].s.origin = origins[i];
      gameGroundGuns[1 + i] = *a;
      gameGroundGuns[1 + i].ent = &coverEntities[i];
    }
    gameNumGroundGuns = 3;

    GameGroundGun *near = &gameGroundGuns[1], *far = &gameGroundGuns[2];

    gameLevel.time = 10000;

    // a bomb's blast reaches it by G_GroundGun_Blast, and scatters no one here
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 10, .flags = DMG_RADIUS });
    ck_assert(!G_GroundGun_IsUnderCover(a));

    // nor do their own team's bullets
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[1], .damage = 10, .flags = DMG_BULLET });
    ck_assert(!G_GroundGun_IsUnderCover(a));

    // an enemy's do, and the crew beside them
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 10, .flags = DMG_BULLET });
    ck_assert(G_GroundGun_IsUnderCover(a));
    ck_assert(G_GroundGun_IsUnderCover(near));
    ck_assert(!G_GroundGun_IsUnderCover(far));
    ck_assert(!a->destroyed);

    // for a minute after the last
    gameLevel.time = 50000;
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &entities[0], .damage = 10, .flags = DMG_BULLET });

    gameLevel.time = 100000;
    ck_assert(G_GroundGun_IsUnderCover(a));

    gameLevel.time = 110000;
    ck_assert(!G_GroundGun_IsUnderCover(a));
    ck_assert(!G_GroundGun_IsUnderCover(near));

    gameNumGroundGuns = 0;
  }
END_TEST

/**
 * @brief A balloon, or anything else destroyed, scores by the damage done it as a piece does: its points to
 * the enemy pilot who did it the most damage, an assist's to the other enemies who damaged it, nothing to its
 * own team's, and nothing to anyone if no pilot damaged it; and destroyed by its own team alone, a team
 * kill's cost to the one who did it.
 */
START_TEST(destruction_scores_by_damage)
  {
    GameClient *a = Test_Client(0, NULL, NULL), *b = Test_Client(1, NULL, NULL), *c = Test_Client(2, NULL, NULL);
    a->persistent.team = b->persistent.team = &gameTeamList[TEAM_RED];
    c->persistent.team = &gameTeamList[TEAM_BLUE];
    gameLevel.teams = true;
    gi.BroadcastPrint = Test_BroadcastPrint;

    float damage[MAX_CLIENTS] = { 0.f };
    bool own;

    ck_assert_ptr_null(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 3, NULL, &own));

    damage[0] = 40.f;
    damage[1] = 90.f;
    damage[2] = 10.f;

    ck_assert_ptr_eq(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 5, c, &own), b);
    ck_assert(!own);
    ck_assert_int_eq(b->persistent.score, 5);
    ck_assert_int_eq(a->persistent.score, G_ASSIST_POINTS);
    ck_assert_int_eq(c->persistent.score, 0); // its own team's damage, and blow, earn nothing, and cost nothing

    // the most damage, if it is its own team's, is not credited, and does not take the enemy's credit
    damage[2] = 500.f;
    ck_assert_ptr_eq(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 5, c, &own), b);
    ck_assert_int_eq(b->persistent.score, 10);
    ck_assert_int_eq(c->persistent.score, 0);

    // destroyed by its own team alone, it costs the one who dealt the blow a team kill's points
    memset(damage, 0, sizeof(damage));
    damage[2] = 500.f;
    ck_assert_ptr_eq(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 5, c, &own), c);
    ck_assert(own);
    ck_assert_int_eq(c->persistent.score, -G_KILL_POINTS);

    // and a thing of no team's is any pilot's to destroy
    memset(damage, 0, sizeof(damage));
    damage[2] = 1.f;
    ck_assert_ptr_eq(G_ScoreDestruction(damage, NULL, 3, c, &own), c);
    ck_assert(!own);
    ck_assert_int_eq(c->persistent.score, -G_KILL_POINTS + 3);
  }
END_TEST

/**
 * @brief The trace of an open world, which nothing solid stands in.
 */
static CollisionTrace Test_OpenTrace(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {
  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @brief Puts a bot in the air, flying east at the height, on the team, and returns its pilot.
 */
static GameAiPilot *Test_CloudBot(int32_t n, GameTeam *team, int32_t aircraft, const Vec3 origin) {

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
 * @return The index of an aircraft with guns.
 */
static int32_t Test_ArmedAircraft(void) {

  Test_ForEachAeroplane(i) {
    if (Pm_Aircraft(i)->numGuns > 0) {
      return i;
    }
  }

  ck_abort_msg("no armed aircraft");
  return -1;
}

/**
 * @brief A bot flies clear of a cloud that lies across its course, and not at all out of its way for clear sky.
 */
START_TEST(bot_skirts_a_cloud_across_its_course)
  {
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1000.f));

    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_eq(p->direction.x, 1.f);

    testCloudCenter = MakeVec3(600.f, 0.f, 1000.f);
    testCloudRadius = 200.f;

    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_lt(p->direction.x, .99f);
    ck_assert_float_eq(G_CloudDepth(MakeVec3(0.f, 0.f, 1000.f), Vec3_Fmaf(MakeVec3(0.f, 0.f, 1000.f), 900.f, p->direction)), 0.f);

    // it keeps the side that it turned to, rather than dither across the cloud's face
    const float side = p->direction.y;
    p->direction = MakeVec3(1.f, 0.f, 0.f);
    G_Ai_Clouds(&clients[0], p);
    ck_assert(p->direction.y * side > 0.f);

    // and a wingman holds its leader's company, and does not turn from one
    GameAiPilot *w = Test_CloudBot(1, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1000.f));
    w->leader = &clients[0];
    G_Ai_Clouds(&clients[1], w);
    ck_assert_float_eq(w->direction.x, 1.f);
  }
END_TEST

/**
 * @return The index of an aircraft that carries a crew, that the armed aircraft's pilot can keep company with.
 */
static int32_t Test_CrewedAircraft(int32_t fighter) {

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

static GameAi testGameAi;

/**
 * @brief A bot in the air for the flight and escort rules.
 */
static GameAiPilot *Test_FlightBot(int32_t n, GameTeam *team, int32_t aircraft, const Vec3 origin) {

  GameAiPilot *p = Test_CloudBot(n, team, aircraft, origin);
  clients[n].ai = &testGameAi;
  testGameAi.personality.aggression = .72f;

  return p;
}

/**
 * @brief A flight's leader alone chooses a bomber or observation plane to escort, one that no other leader
 * has, and holds it; its wingmen follow their leader, and no fighter flies on the escorted aircraft.
 */
START_TEST(bot_leader_escorts_a_crew)
  {
    const int32_t fighter = Test_ArmedAircraft();
    const int32_t crewed = Test_CrewedAircraft(fighter);

    GameAiPilot *bomber = Test_FlightBot(0, &gameTeamList[TEAM_RED], crewed, MakeVec3(0.f, 0.f, 1000.f));
    GameAiPilot *leader = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-1000.f, 0.f, 1000.f));
    GameAiPilot *wingman = Test_FlightBot(2, &gameTeamList[TEAM_RED], fighter, MakeVec3(-1100.f, 0.f, 1000.f));

    // a fighter does not fly on the bomber: a lone one with no other fighter to lead it has no leader
    G_Ai_UpdateFlight(&clients[1], leader);
    ck_assert_ptr_null(leader->leader);

    G_Ai_UpdateEscort(&clients[1], leader);
    ck_assert_int_eq(leader->escort, 1);

    // the second fighter joins the one that escorts, and leaves the choice to it
    G_Ai_UpdateFlight(&clients[2], wingman);
    ck_assert_ptr_eq(wingman->leader, &clients[1]);
    G_Ai_UpdateEscort(&clients[2], wingman);
    ck_assert_int_eq(wingman->escort, 0);

    // and both stay as they are, thought after thought
    for (int32_t i = 0; i < 3; i++) {
      G_Ai_UpdateFlight(&clients[1], leader);
      G_Ai_UpdateEscort(&clients[1], leader);
      G_Ai_UpdateFlight(&clients[2], wingman);
      ck_assert_ptr_null(leader->leader);
      ck_assert_int_eq(leader->escort, 1);
      ck_assert_ptr_eq(wingman->leader, &clients[1]);
    }

    // another leader does not take a bomber that has its escort
    GameAiPilot *other = Test_FlightBot(3, &gameTeamList[TEAM_RED], fighter, MakeVec3(-200.f, 0.f, 1000.f));
    G_Ai_UpdateEscort(&clients[3], other);
    ck_assert_int_eq(other->escort, 0);

    // and one that begins to fly home gives the bomber up to it
    leader->landing = 1;
    G_Ai_UpdateEscort(&clients[3], other);
    ck_assert_int_eq(other->escort, 1);

    // the escort goes with the bomber's flight as its lead passes to another
    *wingman = (GameAiPilot) { 0 };
    Test_FlightBot(2, &gameTeamList[TEAM_RED], crewed, MakeVec3(100.f, 0.f, 1000.f));
    bomber->leader = &clients[2];
    G_Ai_UpdateEscort(&clients[3], other);
    ck_assert_int_eq(other->escort, 3);
    bomber->leader = NULL;

    // the bomber itself escorts nothing
    G_Ai_UpdateEscort(&clients[0], bomber);
    ck_assert_int_eq(bomber->escort, 0);
  }
END_TEST

/**
 * @brief A bot notices what lies behind its tail or under its wings only as it glances there, as often and as
 * far as its awareness bids, or as that one fires from close by, and keeps it in mind for a while. What lies
 * ahead it sees at once, and a crew with a gunner alive misses nothing.
 */
START_TEST(bot_looks_behind_by_its_awareness)
  {
    int32_t scout = -1, gunship = -1;
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      if (scout < 0 && a->numGuns > 0 && a->numMounts == 0) {
        scout = i;
      }
      if (gunship < 0 && a->numMounts > 0) {
        gunship = i;
      }
    }
    ck_assert_int_ge(scout, 0);
    ck_assert_int_ge(gunship, 0);

    // a bot of no awareness glances in the first 600 ms of every ten seconds
    const struct {
      const char *name;
      float awareness, x, z;
      uint32_t time, fired;
      bool gunner, dead, seen;
    } cases[] = {
      { "ahead", 0.f, 200.f, 0.f, 5000, 0, false, false, true },
      { "behind, not looking", 0.f, -200.f, 0.f, 5000, 0, false, false, false },
      { "behind, glancing", 0.f, -200.f, 0.f, 10100, 0, false, false, true },
      { "behind, glancing, too far to make out", 0.f, -400.f, 0.f, 10100, 0, false, false, false },
      { "behind an ace", 1.f, -400.f, 0.f, 5000, 0, false, false, true },
      { "underneath, not looking", 0.f, 0.f, -200.f, 5000, 0, false, false, false },
      { "behind, firing", 0.f, -200.f, 0.f, 5000, 4500, false, false, true },
      { "behind, having fired a while ago", 0.f, -200.f, 0.f, 5000, 2000, false, false, false },
      { "behind a gunner", 0.f, -200.f, 0.f, 5000, 0, true, false, true },
      { "behind a dead gunner", 0.f, -200.f, 0.f, 5000, 0, true, true, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], cases[c].gunner ? gunship : scout,
                                     MakeVec3(0.f, 0.f, 1000.f));
      Test_CloudBot(1, &gameTeamList[TEAM_BLUE], scout, MakeVec3(cases[c].x, 0.f, 1000.f + cases[c].z));

      GameAi bot = { .personality = { .awareness = cases[c].awareness } };
      clients[0].ai = &bot;
      gameAircraft[0].gunners[0].health = cases[c].gunner && !cases[c].dead ? PM_GUNNER_HEALTH : 0.f;
      gameAircraft[1].fireTime = cases[c].fired;
      memset(p->noticed, 0, sizeof(p->noticed));
      gameLevel.time = cases[c].time;

      ck_assert_msg((G_Ai_SelectTarget(&clients[0], p) == clients[1].entity) == cases[c].seen, "%s", cases[c].name);
      clients[0].ai = NULL;
    }

    // one that it has noticed it keeps in mind for eight seconds
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], scout, MakeVec3(0.f, 0.f, 1000.f));
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], scout, MakeVec3(-200.f, 0.f, 1000.f));

    GameAi bot = { .personality = { .awareness = 0.f } };
    clients[0].ai = &bot;
    gameAircraft[1].fireTime = 0;
    memset(p->noticed, 0, sizeof(p->noticed));

    gameLevel.time = 10100;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[0], p), clients[1].entity);
    gameLevel.time = 15100;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[0], p), clients[1].entity);
    gameLevel.time = 19100;
    ck_assert_ptr_null(G_Ai_SelectTarget(&clients[0], p));
    clients[0].ai = NULL;
  }
END_TEST

/**
 * @brief In a cloud a bot holds its fire and its bombs, and the longer it is there, the further it strays.
 */
START_TEST(bot_is_lost_in_a_cloud)
  {
    testCloudCenter = MakeVec3(0.f, 0.f, 1000.f);
    testCloudRadius = 400.f;

    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), testCloudCenter);
    p->fire = p->bomb = true;

    gameLevel.time = 1000;
    G_Ai_Clouds(&clients[0], p);
    ck_assert(!p->fire);
    ck_assert(!p->bomb);
    ck_assert_int_ne(p->cloudSince, 0);

    // it has only just gone in, and keeps its course, so far as it can find the way out
    const Vec3 east = MakeVec3(1.f, 0.f, 0.f);
    ck_assert_float_gt(Vec3_Dot(Vec3_Normalize(p->direction), east), .9f);

    // and later it is off it, and its nose is down, at some moment
    float most = 0.f, lowest = 0.f;
    for (int32_t t = 0; t < 40; t++) {
      gameLevel.time = 17000 + t * 500;
      p->direction = east;
      G_Ai_Clouds(&clients[0], p);
      most = Maxf(most, acosf(Clampf(Vec3_Dot(Vec3_Normalize(p->direction), east), -1.f, 1.f)));
      lowest = Minf(lowest, p->direction.z);
    }

    ck_assert_float_gt(most, Radians(25.f));
    ck_assert_float_lt(lowest, -.05f);

    // out of the cloud, it is itself again
    Vec3 clear = MakeVec3(5000.f, 0.f, 1000.f);
    clients[0].entity->s.origin = clear;
    p->direction = east;
    G_Ai_Clouds(&clients[0], p);
    ck_assert_int_eq(p->cloudSince, 0);
    ck_assert_float_eq(p->direction.x, 1.f);
  }
END_TEST

/**
 * @brief A bot hit with an armed enemy on its tail breaks for a cloud, for a few seconds, and does not
 * again for a good while. A bot hit with no enemy near does not.
 */
START_TEST(bot_breaks_for_a_cloud_only_when_chased)
  {
    testCloudCenter = MakeVec3(0.f, 3000.f, 1000.f);
    testCloudRadius = 300.f;

    const int32_t armed = Test_ArmedAircraft();
    const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f);

    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, origin);
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(-300.f, 0.f, 1000.f));

    const Vec3 east = MakeVec3(1.f, 0.f, 0.f);

    gameLevel.time = 5000;
    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_eq(p->direction.x, 1.f);

    // hit, with the enemy on its tail, it turns for the cloud, to the north
    clients[0].entity->health = 70;
    gameLevel.time += 100;
    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_gt(p->direction.y, .8f);
    ck_assert_float_eq(p->throttle, 1.f);

    // but only for a few seconds, and then it is let go, and is not drawn back for a good while
    gameLevel.time += 6000;
    p->direction = east;
    clients[0].entity->health = 40;
    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_eq(p->direction.y, 0.f);

    gameLevel.time += 20000;
    clients[0].entity->health = 20;
    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_eq(p->direction.y, 0.f);

    // and with the enemy far off, a hit sends it nowhere
    clients[1].entity->s.origin = MakeVec3(-5000.f, 0.f, 1000.f);
    gameLevel.time += 60000;
    p->direction = east;
    clients[0].entity->health = 10;
    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_eq(p->direction.y, 0.f);

    // near again, once its cooldown is done, and hit again, it breaks again
    clients[1].entity->s.origin = MakeVec3(-300.f, 0.f, 1000.f);
    clients[0].entity->health = 5;
    G_Ai_Clouds(&clients[0], p);
    ck_assert_float_gt(p->direction.y, .8f);
  }
END_TEST

/**
 * @brief A world with no keys, for a bot that asks the map for its bounds.
 */
static const Entity noKeys = { .string = "" };

static const Entity *Test_NoWorldspawn(void) {
  return &noKeys;
}

static const Entity *Test_NoKey(const Entity *entity, const char *key) {
  return &noKeys;
}

static const CollisionBsp *Test_NoBsp(void) {
  return NULL;
}

/**
 * @brief A bot with an enemy on its tail, firing at it, looks back at it, as its pilot's head shows others.
 */
START_TEST(bot_looks_back_at_its_tail)
  {
    const int32_t armed = Test_ArmedAircraft();
    const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f);

    Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, origin);
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(-100.f, 10.f, 1000.f));
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_NoKey;
    gi.Bsp = Test_NoBsp;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    gameAircraft[1].fireTime = gameLevel.time;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    const Vec3 look = Pm_Look(clients[0].angles, cmd.muzzle);
    ck_assert_float_gt(fabsf(look.y), 170.f);
  }
END_TEST

static CollisionTrace Test_TraceGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents);

/**
 * @brief A novice fighter pilot with an enemy on its tail, nose on it, high up, panics now and then, and holds the
 * stick back for a moment; an ace in the same place keeps its head, and so does a novice with the enemy ahead of it,
 * or looking away, or low down, or a bomber's.
 */
START_TEST(novice_panics_under_the_guns)
  {
    const int32_t armed = Test_ArmedAircraft();
    int32_t bomber = -1;
    Test_ForEachAeroplane(i) {
      if (Pm_Aircraft(i)->numGuns == 0 && bomber < 0) {
        bomber = i;
      }
    }
    ck_assert_int_ge(bomber, 0);

    const struct {
      const char *name;
      float skill, enemyX, enemyYaw, height;
      int32_t aircraft;
      bool panics;
    } cases[] = {
      { "a novice with an enemy on its tail", 0.f, -100.f, 0.f, 1500.f, armed, true },
      { "an ace with an enemy on its tail", .9f, -100.f, 0.f, 1500.f, armed, false },
      { "a pilot of today's lowest skill", .45f, -100.f, 0.f, 1500.f, armed, false },
      { "a novice with the enemy ahead, facing it", 0.f, 100.f, 180.f, 1500.f, armed, false },
      { "a novice with the enemy on its tail, looking away", 0.f, -100.f, 180.f, 1500.f, armed, false },
      { "a novice low down", 0.f, -100.f, 0.f, 200.f, armed, false },
      { "a novice bomber's pilot", 0.f, -100.f, 0.f, 1500.f, bomber, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], cases[c].aircraft, MakeVec3(0.f, 0.f, cases[c].height));
      Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(cases[c].enemyX, 10.f, cases[c].height));
      clients[1].ps.pmState.viewAngles = MakeVec3(0.f, cases[c].enemyYaw, 0.f);
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_NoKey;
      gi.Bsp = Test_NoBsp;

      GameAi bot = { .personality = { .skill = cases[c].skill } };
      clients[0].ai = &bot;
      clients[0].inventory[AMMO_BULLETS] = INT16_MAX;
      gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
      gi.Trace = cases[c].height < 1000.f ? Test_TraceGround : Test_OpenTrace;

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time = 5000;
      p->panicUntil = p->panicCheck = 0;

      int32_t panics = 0;
      for (int32_t i = 0; i < 600; i++) {
        gameLevel.time += 100;
        G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
        panics += p->panicUntil == gameLevel.time + 1500;
      }
      clients[0].ai = NULL;

      ck_assert_msg((panics > 0) == cases[c].panics, "%s: %d panics", cases[c].name, panics);
    }
  }
END_TEST

static CollisionTrace Test_TraceGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents);

static const Entity chartBounds = { .string = "-8000 -8000 8000 8000" };

static const Entity *Test_ChartBounds(const Entity *entity, const char *key) {
  return strcmp(key, "chart_bounds") ? &noKeys : &chartBounds;
}

/**
 * @brief A bot low by the map's edge, as one just off a field beside it is, turns for the middle as it climbs
 * away from the ground; one low in the middle climbs straight ahead.
 */
START_TEST(bot_climbs_away_from_the_edge)
  {
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;

    for (int32_t i = 0; i < 2; i++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(i ? 0.f : -7800.f, -1000.f, 60.f));
      gi.Trace = Test_TraceGround;
      clients[0].ai = &ai;
      clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
      clients[0].ps.pmState.velocity = MakeVec3(-30.f, 0.f, 0.f);
      p->departed = true;
      p->direction = MakeVec3(-1.f, 0.f, 0.f);

      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

      if (i) {
        ck_assert_float_lt(fabsf(p->direction.y), .01f);
      } else {
        ck_assert_float_gt(fabsf(p->direction.y), .1f);
      }
    }
  }
END_TEST

static uint8_t testGround[512 * 512];
static int32_t testGroundLoads;

static int64_t Test_LoadGround(const char *filename, void **buffer) {
  if (strcmp(filename, "charts/test/teams.dat")) {
    return -1;
  }

  testGroundLoads++;
  *buffer = testGround;
  return sizeof(testGround);
}

static void Test_FreeGround(void *buffer) {
}

static void Test_NoStats(GameClient *cl) {
}

/**
 * @brief The numbers and the name of the debrief that was last sent.
 */
static int32_t debriefed[8], numDebriefed;
static char debriefedAt[MAX_QPATH];

static void Test_WriteDebrief(const int32_t c) {
  if (numDebriefed < (int32_t) lengthof(debriefed)) {
    debriefed[numDebriefed++] = c;
  }
}

static void Test_WriteDebriefString(const char *s) {
  Str_Copy(debriefedAt, s, sizeof(debriefedAt));
}

static void Test_UnicastDebrief(const GameClient *cl, const bool reliable) {
  ck_assert(reliable);
}

/**
 * @brief A flight that ends at a field of the pilot's team scores 2, elsewhere on their ground 1, and on the
 * enemy's or in no man's land takes them prisoner; one of less than 2 minutes counts for nothing.
 */
START_TEST(landing_scores_where_it_ends)
  {
    const int32_t armed = Test_ArmedAircraft();
    Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, Vec3_Zero());
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.LoadFile = Test_LoadGround;
    gi.FreeFile = Test_FreeGround;
    Str_Copy(gameLevel.name, "test", sizeof(gameLevel.name));
    gameNumAerodromes = 0;

    // chart_bounds runs from -8000 to 8000: the west is team 1's, the east team 2's, and between them no man's land
    for (int32_t row = 0; row < 512; row++) {
      for (int32_t col = 0; col < 512; col++) {
        testGround[row * 512 + col] = col < 240 ? 1 : col < 272 ? 0 : 2;
      }
    }

    GameClient *cl = &clients[0];
    cl->persistent.score = 0;
    cl->persistent.captured = 0;
    gameAircraft[0].sortie.flightTime = 1000;

    cl->entity->s.origin = MakeVec3(-4000.f, 0.f, 0.f);
    cl->persistent.flightTime = 1000 + 119999;
    ck_assert(!G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 0);

    cl->persistent.flightTime = 1000 + 120000;
    ck_assert(G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 1);

    static GameEntity field;
    field.absBounds = MakeBox3(MakeVec3(-4100.f, -100.f, 0.f), MakeVec3(-3900.f, 100.f, 10.f));
    gameAerodromes[0] = (GameAerodrome) { .entity = &field, .team = &gameTeamList[TEAM_RED] };
    gameNumAerodromes = 1;
    ck_assert(G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 3);

    // the enemy's field is no home: it lies on whatever ground it does
    gameAerodromes[0].team = &gameTeamList[TEAM_BLUE];
    ck_assert(G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 4);

    for (int32_t i = 0; i < 2; i++) {
      cl->entity->s.origin = MakeVec3(i ? 4000.f : 0.f, 3000.f, 0.f);
      ck_assert(G_ScoreLanding(cl));
    }
    ck_assert_int_eq(cl->persistent.score, 4);
    ck_assert_int_eq(cl->persistent.captured, 2);

    // beyond the chart, nothing is known
    cl->entity->s.origin = MakeVec3(9000.f, 0.f, 0.f);
    ck_assert(!G_ScoreLanding(cl));
    ck_assert_int_eq(testGroundLoads, 1);

    gameNumAerodromes = 0;
  }
END_TEST

/**
 * @brief A bot hunts an enemy aircraft that it sees, but leaves one that burns to burn, and hunts it again
 * if a dive blows its fire out.
 */
START_TEST(bot_leaves_a_burning_aircraft)
  {
    const int32_t armed = Test_ArmedAircraft();
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1000.f));
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(300.f, 0.f, 1000.f));

    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[0], p), &entities[1]);

    gameAircraft[1].fire = true;
    ck_assert_ptr_null(G_Ai_SelectTarget(&clients[0], p));

    gameAircraft[1].fire = false;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[0], p), &entities[1]);
  }
END_TEST

static int32_t Test_ModelIndex(const char *name) {
  return 1;
}

static void Test_WriteDir(const Vec3 dir) {
}

static void Test_WriteShort(const int32_t c) {
}

static void Test_Cbuf(const char *text) {
}

static void Test_Warn(const char *func, const char *fmt, ...) {
}

static void Test_Print(const char *fmt, ...) {
}

/**
 * @brief No ground, anywhere.
 */
static CollisionTrace Test_TraceNothing(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip,
                               const int32_t contents) {
  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @brief Ground that rises 1 m in 10 toward the east, level with 300 m under x = 100.
 */
static CollisionTrace Test_TraceSlope(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip,
                             const int32_t contents) {
  return (CollisionTrace) { .fraction = .5f, .end = MakeVec3(start.x, start.y, 300.f + (start.x - 100.f) / 10.f) };
}

/**
 * @brief A hangar on a slope stands on the highest ground under its footprint, and is solid down to the lowest.
 */
START_TEST(hangar_slope)
{
  gi.EntityValue = Entity_Value;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.Trace = Test_TraceSlope;

  List *defs = Entity_LoadAll("{ \"classname\" \"misc_hangar\" \"origin\" \"100 200 300\" }\n");

  GameEntity ent = { .inUse = true, .s.origin = MakeVec3(100.f, 200.f, 300.f) };
  ent.def = defs->head->element;
  ent.classname = "misc_hangar";

  G_misc_hangar(&ent);
  ck_assert_float_eq_tol(301.497f, ent.s.origin.z, .01f);
  ck_assert_float_eq_tol(-2.994f, ent.bounds.mins.z, .01f);
  ck_assert_float_eq_tol(8.1f, ent.bounds.maxs.z, .01f);

  Entity_Free(defs->head->element);
  release(defs);
}
END_TEST

/**
 * @brief A hangar is a solid box that does not turn, about its footprint turned to its angle: the footprint's
 * own at 0 and 180 degrees, and across it at 90 and 270.
 */
START_TEST(hangar_box)
{
  gi.EntityValue = Entity_Value;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.Trace = Test_TraceNothing;

  const float angles[] = { 0.f, 90.f, 180.f, 270.f };
  for (size_t i = 0; i < lengthof(angles); i++) {

    List *defs = Entity_LoadAll("{ \"classname\" \"misc_hangar\" \"origin\" \"100 200 300\" }\n");

    GameEntity ent = { .inUse = true };
    ent.def = defs->head->element;
    ent.classname = "misc_hangar";
    ent.s.angles = MakeVec3(0.f, angles[i], 0.f);

    G_misc_hangar(&ent);
    ck_assert_int_eq(SOLID_BOX, ent.solid);
    ck_assert_int_ne(0, ent.s.model1);

    const bool across = i & 1;
    ck_assert_float_eq_tol(across ? 11.36f : 14.97f, ent.bounds.maxs.x, .01f);
    ck_assert_float_eq_tol(across ? 14.97f : 11.36f, ent.bounds.maxs.y, .01f);
    ck_assert_float_eq_tol(0.f, ent.bounds.mins.z, .01f);
    ck_assert_float_eq_tol(8.1f, ent.bounds.maxs.z, .01f);

    Entity_Free(defs->head->element);
    release(defs);
  }
}
END_TEST

/**
 * @return The level's only gun, which `Spawn` stands as the entity string describes it, of the team, at
 * the origin.
 */
static GameGroundGun *Test_SpawnGun(const char *string, void (*Spawn)(GameEntity *ent, const GameTeam *team), const GameTeam *team) {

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

  memset(&pieceEntity, 0, sizeof(pieceEntity));
  pieceEntity.inUse = true;

  List *defs = Entity_LoadAll(string);
  const Entity *def = defs->head->element;

  pieceEntity.def = def;
  pieceEntity.classname = Entity_Value(def, "classname")->string;
  pieceEntity.model = Entity_Value(def, "model")->nullableString;
  pieceEntity.spawnFlags = Entity_Value(def, "spawnflags")->integer;

  Spawn(&pieceEntity, team);

  pieceEntity.def = NULL;
  pieceEntity.classname = NULL;
  pieceEntity.model = NULL;

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  ck_assert_int_eq(gameNumGroundGuns, 1);
  return &gameGroundGuns[0];
}

/**
 * @brief Puts the client in the air, of the team, at the origin, flying at the velocity.
 */
static GameClient *Test_Flier(int32_t n, GameTeam *team, const Vec3 origin, const Vec3 velocity) {

  GameClient *cl = Test_Client(n, NULL, NULL);
  cl->persistent.team = team;
  cl->ps.pmState.type = PM_NORMAL;
  cl->ps.pmState.velocity = velocity;
  cl->entity->s.origin = origin;

  return cl;
}

/**
 * @brief A pilot who finishes a flight leaves their aircraft, but not their team: they are on the scoreboard,
 * with their score, their health and no death, until they choose their next aircraft. One who still flies, or
 * rolls too fast, dies of it; and one who has finished already can not.
 */
START_TEST(finished_flight_keeps_its_pilot)
  {
    gi.ClientPrint = Test_ClientPrint;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteDebrief;
    gi.WriteShort = Test_WriteDebrief;
    gi.WriteLong = Test_WriteDebrief;
    gi.WriteString = Test_WriteDebriefString;
    gi.Unicast = Test_UnicastDebrief;
    gamePrevious.WriteStats = Test_NoStats;
    gameLevel.teams = true;
    numDebriefed = 0;

    GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    GameEntity *ent = cl->entity;

    ent->health = 80;
    ent->solid = SOLID_BOX;
    ent->s.model1 = MODEL_CLIENT;
    ent->takeDamage = true;

    // they had scored before this flight, which was of 3 minutes, and shot down two
    cl->persistent.score = 7;
    cl->persistent.frags = 3;
    cl->persistent.assists = 2;
    cl->persistent.objectives = 5;
    cl->persistent.flightTime = 60000 + 180000;
    cl->persistent.deaths = 0;
    gameAircraft[0].sortie.flightTime = 60000;
    gameAircraft[0].sortie.score = 4;
    gameAircraft[0].sortie.kills = 1;
    gameAircraft[0].sortie.assists = 2;
    gameAircraft[0].sortie.objectives = 5;

    static GameEntity field;
    field.absBounds = MakeBox3(MakeVec3(-100.f, -100.f, 0.f), MakeVec3(100.f, 100.f, 10.f));
    gameAerodromes[0] = (GameAerodrome) { .entity = &field, .team = &gameTeamList[TEAM_RED] };
    Str_Copy(gameAerodromes[0].name, "Vert Galant", sizeof(gameAerodromes[0].name));
    gameNumAerodromes = 1;

    // in the air, and on the ground at 40 km/h, it is as `kill`, but one who has lost points in it gains none
    cl->persistent.score = 2;
    cl->ps.pmState.flags = 0;
    G_FinishFlight(cl);
    ck_assert_int_eq(cl->persistent.score, 2);
    cl->persistent.score = 7;

    for (int32_t i = 0; i < 2; i++) {
      cl->ps.pmState.flags = i ? PMF_ON_GROUND : 0;
      cl->ps.pmState.velocity = MakeVec3(i ? 40.f / 3.6f : 0.f, 0.f, 0.f);

      numKills = 0;
      G_FinishFlight(cl);
      ck_assert_int_eq(numKills, 1);
      ck_assert(!G_IsBetweenFlights(cl));
      ck_assert_int_eq(numDebriefed, 0);

      // it forfeits the 3 points of this flight, and none of those before it
      ck_assert_int_eq(cl->persistent.score, 4);
      cl->persistent.score = 7;
    }

    // on the ground, at 25 km/h
    cl->ps.pmState.flags = PMF_ON_GROUND;
    cl->ps.pmState.velocity = MakeVec3(25.f / 3.6f, 0.f, 0.f);
    G_FinishFlight(cl);
    ck_assert_int_eq(numKills, 1);
    ck_assert(G_IsBetweenFlights(cl));
    ck_assert(!G_IsFlying(cl));
    ck_assert(!cl->persistent.spectator);
    ck_assert_ptr_eq(cl->persistent.team, &gameTeamList[TEAM_RED]);
    ck_assert_int_eq(cl->persistent.score, 9);
    ck_assert_int_eq(cl->persistent.deaths, 0);
    ck_assert(cl->showScores);

    // they are told of this flight alone, its landing's 2 points with it
    const int32_t debrief[] = { SV_CMD_DEBRIEF, FLIGHT_HOME, 180000, 5, 0, 2, 0, false };
    ck_assert_int_eq(numDebriefed, (int32_t) lengthof(debrief));
    ck_assert_mem_eq(debriefed, debrief, sizeof(debrief));
    ck_assert_str_eq(debriefedAt, "Vert Galant");

    // no aircraft is left to see, to strike or to shoot
    ck_assert_int_eq(ent->s.model1, 0);
    ck_assert_int_eq(ent->solid, SOLID_NOT);
    ck_assert(!ent->takeDamage);

    // their health tells the client game that they did not die
    G_WriteStats_Aces(cl);
    ck_assert_int_eq(cl->ps.stats[STAT_HEALTH], 80);

    G_FinishFlight(cl);
    ck_assert_str_eq(clientPrinted, "You are not flying\n");
    ck_assert_int_eq(numDebriefed, (int32_t) lengthof(debrief));

    gameNumAerodromes = 0;
  }
END_TEST

/**
 * @brief The tail of the `ClientWillDisconnect` chain.
 */
static void Test_WillDisconnect(GameClient *cl) {
}

/**
 * @brief Only an aircraft off the ground is in the air: not one on it, nor a dead pilot's, nor a player who is
 * still loading the level, who has no entity, whatever the last level left in their state. A gun of no team's has
 * every one for an enemy.
 */
START_TEST(airborne_needs_an_aircraft)
  {
    gameLevel.teams = true;

    GameTeam *red = &gameTeamList[TEAM_RED], *blue = &gameTeamList[TEAM_BLUE];
    GameClient *cl = Test_Flier(0, red, Vec3_Zero(), Vec3_Zero());
    ck_assert(G_IsAirborne(cl));
    ck_assert(G_IsAirborneEnemy(blue, cl));
    ck_assert(G_IsAirborneEnemy(NULL, cl));
    ck_assert(!G_IsAirborneEnemy(red, cl));

    cl->ps.pmState.flags |= PMF_ON_GROUND;
    ck_assert(G_IsFlying(cl));
    ck_assert(!G_IsAirborne(cl));
    ck_assert(!G_IsAirborneEnemy(blue, cl));
    cl->ps.pmState.flags &= ~PMF_ON_GROUND;

    cl->entity->dead = true;
    ck_assert(!G_IsAirborne(cl));
    cl->entity->dead = false;

    cl->entity = NULL;
    ck_assert(!G_IsAirborne(cl));
    ck_assert(!G_IsAirborneEnemy(blue, cl));
  }
END_TEST

/**
 * @brief A pilot who leaves takes the credit for what they damaged with them, whatever it was, so that whoever has
 * their number next is credited with none of it.
 */
START_TEST(leaver_takes_their_credit)
  {
    gamePrevious.ClientWillDisconnect = Test_WillDisconnect;

    GameClient *cl = Test_Flier(1, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());

    gameAircraft[0].damage[1] = gameAerodromes[2].damage[1] = gameBalloons[3].damage[1] = gameGroundGuns[4].damage[1] = 50.f;
    gameAerodromes[2].damage[0] = 20.f;

    G_ClientWillDisconnect_Aces(cl);

    ck_assert_float_eq(gameAircraft[0].damage[1], 0.f);
    ck_assert_float_eq(gameAerodromes[2].damage[1], 0.f);
    ck_assert_float_eq(gameBalloons[3].damage[1], 0.f);
    ck_assert_float_eq(gameGroundGuns[4].damage[1], 0.f);
    ck_assert_float_eq(gameAerodromes[2].damage[0], 20.f);
  }
END_TEST

/**
 * @brief The tail of the `ClientWillThink` chain.
 */
static void Test_WillThink(GameClient *cl, const PMoveCmd *cmd) {
}

/**
 * @brief A player who dies is told of their flight, and of who shot them down. With a single life, they are told
 * that it was their last, and do not fly again, though the bots do; without, they do as ever.
 */
START_TEST(single_life_is_flown_once)
  {
    gi.WriteByte = Test_WriteDebrief;
    gi.WriteShort = Test_WriteDebrief;
    gi.WriteLong = Test_WriteDebrief;
    gi.WriteString = Test_WriteDebriefString;
    gi.Unicast = Test_UnicastDebrief;
    gamePrevious.ClientWillThink = Test_WillThink;
    gameLevel.teams = true;
    gameLevel.time = 200000;

    GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Zero(), Vec3_Zero());
    Str_Copy(enemy->persistent.netName, "Voss", sizeof(enemy->persistent.netName));

    cl->persistent.frags = 1;
    cl->persistent.flightTime = 90000;
    cl->entity->dead = enemy->entity->dead = true;
    cl->respawnTime = enemy->respawnTime = gameLevel.time;

    // of their own doing, and with lives to spare: Fly takes them back up
    numDebriefed = 0;
    G_Debrief(cl, FLIGHT_KILLED);
    const int32_t crash[] = { SV_CMD_DEBRIEF, FLIGHT_KILLED, 90000, 0, 0, 1, 0, false };
    ck_assert_int_eq(numDebriefed, (int32_t) lengthof(crash));
    ck_assert_mem_eq(debriefed, crash, sizeof(crash));
    ck_assert_str_eq(debriefedAt, "");

    const PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameAircraft[0].respawn = true;
    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_uint_eq(cl->respawnTime, gameLevel.time);
    ck_assert(cl->latchedButtons & BUTTON_ATTACK);

    // shot down, in their only life
    gameLevel.singleLife = true;
    gameAircraft[0].damage[1] = 50.f;
    cl->latchedButtons = 0;
    numDebriefed = 0;
    G_Debrief(cl, FLIGHT_KILLED);
    ck_assert_int_eq(debriefed[lengthof(crash) - 1], true);
    ck_assert_str_eq(debriefedAt, "Voss");

    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_uint_eq(cl->respawnTime, UINT32_MAX);
    ck_assert(!(cl->latchedButtons & BUTTON_ATTACK));

    // the bot who fell with them flies again
    static GameAi ai;
    enemy->ai = &ai;
    G_ClientWillThink_Aces(enemy, &cmd);
    ck_assert_uint_eq(enemy->respawnTime, gameLevel.time);
  }
END_TEST

/**
 * @brief An anti-aircraft gun stands as an artillery piece does, and is one: of its team, with its keys or
 * its piece's, published by its role, and scored and destroyed alike.
 */
START_TEST(aaa_stands_as_artillery)
  {
    gameLevel.teams = true;
    configStrings = 0;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team2\" \"name\" \"Flak\" \"points\" \"4\" }", G_func_flak,
                                     &gameTeamList[TEAM_BLUE]);

    ck_assert_ptr_eq(G_GroundGun(&pieceEntity), a);
    ck_assert_int_eq(a->piece->role, ARTILLERY_FLAK);
    ck_assert_ptr_eq(a->team, &gameTeamList[TEAM_BLUE]);
    ck_assert_str_eq(a->name, "Flak");
    ck_assert_int_eq(a->points, 4);
    ck_assert_float_eq(a->rate, 15.f);
    ck_assert_float_eq(a->range, 4000.f);
    ck_assert_int_eq(pieceEntity.health, 250);
    ck_assert_int_eq(pieceEntity.solid, SOLID_BOX);
    ck_assert(a->firing);

    // its keys, and START_OFF
    a = Test_SpawnGun("{ \"classname\" \"func_flak\" \"rate\" \"20\" \"range\" \"2500\" \"health\" \"400\" \"spawnflags\" \"1\" }",
                      G_func_flak, NULL);
    ck_assert_ptr_null(a->team);
    ck_assert_float_eq(a->rate, 20.f);
    ck_assert_float_eq(a->range, 2500.f);
    ck_assert(!a->firing);

    // destroyed, it scores as a piece does: its points to the enemy who did it the most damage
    GameClient *red = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    a = Test_SpawnGun("{ \"classname\" \"func_flak_team2\" }", G_func_flak, &gameTeamList[TEAM_BLUE]);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = red->entity, .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert(!G_GroundGun_IsStanding(a));
    ck_assert_int_eq(red->persistent.score, 3);
  }
END_TEST

/**
 * @brief An anti-aircraft gun engages the enemy in the air within its range, beyond its nearest, and none
 * of its own team's, nor one on the ground; its crew lays on it for a few seconds before they fire, and
 * fires a shell on its fuse, leading it; and it engages nothing beyond its range.
 */
START_TEST(aaa_engages_the_enemy_in_the_air)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" \"range\" \"3000\" }", G_func_flak,
                                     &gameTeamList[TEAM_RED]);

    Test_Flier(0, &gameTeamList[TEAM_RED], MakeVec3(1500.f, 0.f, 1500.f), MakeVec3(50.f, 0.f, 0.f));
    GameClient *grounded = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(1000.f, 0.f, 0.f), Vec3_Zero());
    grounded->ps.pmState.flags |= PMF_ON_GROUND;
    Test_Flier(2, &gameTeamList[TEAM_BLUE], MakeVec3(200.f, 0.f, 150.f), MakeVec3(50.f, 0.f, 0.f));
    GameClient *enemy = Test_Flier(3, &gameTeamList[TEAM_BLUE], MakeVec3(2000.f, 500.f, 1500.f), MakeVec3(0.f, 50.f, 0.f));

    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
    ck_assert_int_eq(numAllocatedEntities, 0);

    // it lays on it, and then fires
    ck_assert_uint_ge(a->nextFire, gameLevel.time + 2000);
    gameLevel.time = a->nextFire;
    G_Antiaircraft_Think(a);

    ck_assert_int_eq(numAllocatedEntities, 1);
    const GameEntity *shell = &allocatedEntities[0];
    ck_assert_ptr_eq(shell->owner, &pieceEntity);
    ck_assert_ptr_nonnull(shell->Think);
    ck_assert_float_gt(shell->wait, 1.f);
    ck_assert_float_lt(shell->wait, a->piece->fuse);
    ck_assert_float_eq_tol(Vec3_Length(shell->velocity), a->piece->velocity, .1f);
    ck_assert_float_gt(shell->velocity.z, 0.f);
    ck_assert_uint_gt(a->nextFire, gameLevel.time + 3000);

    // the gun turned toward it
    ck_assert_float_gt(pieceEntity.s.angles.y, 0.f);

    // beyond its range, it engages nothing
    enemy->entity->s.origin = MakeVec3(5000.f, 0.f, 1500.f);
    gameLevel.time = a->nextFire;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_null(a->aircraft);
    ck_assert_int_eq(numAllocatedEntities, 1);

    // and a gun of no team's engages any aircraft
    a = Test_SpawnGun("{ \"classname\" \"func_flak\" }", G_func_flak, NULL);
    enemy->entity->s.origin = MakeVec3(3500.f, 0.f, 1500.f);
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, clients[0].entity);
  }
END_TEST

/**
 * @brief No gun on the ground engages an aircraft of a flight that only passes by.
 */
START_TEST(aaa_lets_a_passing_flight_by)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" \"range\" \"3000\" }", G_func_flak,
                                     &gameTeamList[TEAM_RED]);
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(1500.f, 0.f, 1500.f), MakeVec3(0.f, 20.f, 0.f));
    static GameAi bot;
    enemy->ai = &bot;

    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->crews[0] = enemy;
    flight->count = 1;
    gameScenario.numFlights = 1;

    flight->passing = true;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_null(a->aircraft);

    // one that does not pass by, they engage
    flight->passing = false;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
  }
END_TEST

/**
 * @brief An anti-aircraft gun's crew holds their fire while an aircraft of their own team's is within 400 m
 * of the enemy they engage, as their bursts would fall among them, and fires once it is clear.
 */
START_TEST(aaa_holds_fire_near_its_own)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" \"range\" \"3000\" }", G_func_flak,
                                     &gameTeamList[TEAM_RED]);

    const Vec3 origin = MakeVec3(2000.f, 500.f, 1500.f);
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], origin, MakeVec3(0.f, 50.f, 0.f));
    GameClient *friendly = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Add(origin, MakeVec3(0.f, -300.f, 0.f)),
                                      MakeVec3(0.f, 50.f, 0.f));

    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);

    // laid, it would fire, but its own are on the enemy's tail
    gameLevel.time = a->nextFire;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
    ck_assert_int_eq(numAllocatedEntities, 0);

    // clear of it, it fires at once
    friendly->entity->s.origin = Vec3_Add(origin, MakeVec3(0.f, -1200.f, 0.f));
    G_Antiaircraft_Think(a);
    ck_assert_int_eq(numAllocatedEntities, 1);
  }
END_TEST

/**
 * @brief An anti-aircraft gun sees an aircraft by day as far as it reaches, and at night as far as the
 * moon lights it, or farther if it burns.
 */
START_TEST(aaa_sees_by_the_light)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" }", G_func_flak, &gameTeamList[TEAM_RED]);
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(1500.f, 0.f, 1500.f), MakeVec3(0.f, 50.f, 0.f));

    light = 0.f;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_null(a->aircraft);

    gameAircraft[enemy->ps.client].fire = true;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);

    gameAircraft[enemy->ps.client].fire = false;
    light = 1.f;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
  }
END_TEST

/**
 * @brief Runs a searchlight for the seconds, as the aircraft flies by.
 * @return The share of the time that its beam was on the aircraft.
 */
static float Test_Searchlight(GameClient *cl, float seconds) {

  int32_t lit = 0, ticks = (int32_t) (seconds * 20.f);

  for (int32_t i = 0; i < ticks; i++) {
    gameLevel.time += 50;
    cl->entity->s.origin = Vec3_Fmaf(cl->entity->s.origin, .05f, cl->ps.pmState.velocity);
    pieceEntity.Think(&pieceEntity);
    lit += G_SearchlightLit(cl);
  }

  return lit / (float) ticks;
}

/**
 * @brief The music that the level has set.
 */
static char musicStrings[MAX_MUSICS][MAX_STRING_CHARS];

static void Test_SetMusicString(const int32_t index, const char *string) {

  ck_assert_int_ge(index, CS_MUSICS);
  ck_assert_int_lt(index, CS_MUSICS + MAX_MUSICS);
  ck_assert_str_eq(musicStrings[index - CS_MUSICS], "");

  Str_Copy(musicStrings[index - CS_MUSICS], string, MAX_STRING_CHARS);
}

/**
 * @brief The Entente has six tracks, and the Central Powers three.
 */
static void Test_EnumerateMusic(const char *pattern, FsEnumerator func, void *data) {

  const bool entente = !strcmp(pattern, "music/aces/entente/*.ogg");
  ck_assert(entente || !strcmp(pattern, "music/aces/central/*.ogg"));

  for (int32_t i = 0; i < (entente ? 6 : 3); i++) {
    func(va("music/aces/%s/%d.ogg", entente ? "entente" : "central", i), data);
  }
}

/**
 * @brief A level that names no music has as many of a team's tracks as it has room for, each once, and one that names its
 * own keeps it.
 */
START_TEST(level_music_is_shared_by_the_teams)
  {
    gi.EnumerateFiles = Test_EnumerateMusic;
    gi.SetConfigString = Test_SetMusicString;

    memset(musicStrings, 0, sizeof(musicStrings));
    *gameLevel.music = '\0';

    G_LevelMusic();

    int32_t entente = 0, central = 0;
    for (int32_t i = 0; i < MAX_MUSICS; i++) {

      entente += Str_HasPrefix(musicStrings[i], GAME_ENTENTE_MUSIC);
      central += Str_HasPrefix(musicStrings[i], GAME_CENTRAL_MUSIC);

      for (int32_t j = 0; j < i; j++) {
        ck_assert(!*musicStrings[i] || strcmp(musicStrings[i], musicStrings[j]));
      }
    }

    ck_assert_int_eq(entente, MAX_MUSICS / 2);
    ck_assert_int_eq(central, 3);

    memset(musicStrings, 0, sizeof(musicStrings));
    Str_Copy(gameLevel.music, "aces/central/0", sizeof(gameLevel.music));

    G_LevelMusic();
    ck_assert_str_eq(musicStrings[0], "");

    *gameLevel.music = '\0';
  }
END_TEST

/**
 * @brief By night a searchlight finds an enemy aircraft that its crew hear, and holds it as it flies by, so that a gun
 * sees it as by day; it lights none of its own team's, and by day it is out.
 */
START_TEST(searchlight_finds_and_holds)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;
    gi.EntityValue = Entity_Value;
    gi.Trace = Test_OpenTrace;
    gi.LinkEntity = Test_LinkEntity;
    gi.ModelIndex = Test_ModelIndex;
    gi.Warn = Test_Warn;

    List *defs = Entity_LoadAll("{ \"classname\" \"misc_searchlight_team1\" }");
    const Entity *def = defs->head->element;

    const Vec3 start = MakeVec3(1500.f, -2500.f, 2000.f), velocity = MakeVec3(0.f, 45.f, 0.f);

    for (int32_t own = 0; own <= 1; own++) {
      for (int32_t day = 0; day <= 1; day++) {
        G_ClearSearchlights();

        memset(&pieceEntity, 0, sizeof(pieceEntity));
        pieceEntity.inUse = true;
        pieceEntity.def = def;
        G_misc_searchlight(&pieceEntity, &gameTeamList[TEAM_RED]);

        GameClient *cl = Test_Flier(1, &gameTeamList[own ? TEAM_RED : TEAM_BLUE], start, velocity);
        gameAircraft[cl->ps.client].litTime = 0;
        light = day ? 1.f : 0.f;

        const float found = Test_Searchlight(cl, 45.f), held = Test_Searchlight(cl, 30.f);

        if (own || day) {
          ck_assert_float_eq(found + held, 0.f);
        } else {
          ck_assert_float_gt(found, 0.f);
          ck_assert_float_gt(held, .9f);
        }

        ck_assert_int_eq(pieceEntity.s.trail, day ? TRAIL_NONE : TRAIL_SEARCHLIGHT);
      }
    }

    G_ClearSearchlights();
    Entity_Free(defs->head->element);
    release(defs);
  }
END_TEST

/**
 * @brief A gun's fire damages an aircraft of its own team's as g_friendlyFire allows, and every other
 * aircraft, and every aircraft in a game without teams, wholly.
 */
START_TEST(aaa_spares_its_own)
  {
    gameLevel.teams = true;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" }", G_func_flak, &gameTeamList[TEAM_RED]);
    GameClient *red = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    GameClient *blue = Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Zero(), Vec3_Zero());

    friendlyFire.value = 0.f;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, red->entity), 0.f);
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, blue->entity), 1.f);

    friendlyFire.value = .5f;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, red->entity), .5f);

    gameLevel.teams = false;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, red->entity), 1.f);

    // what is no gun's fire is not its to spare
    gameLevel.teams = true;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(blue->entity, red->entity), 1.f);
  }
END_TEST

/**
 * @brief Thinks the gun until it rests, at the times it asks to, and no more than `most` times.
 * @return The rounds it fired.
 */
static int32_t Test_ThinkUntilRest(GameGroundGun *a, int32_t most) {

  const int32_t fired = numAllocatedEntities;

  for (int32_t i = 0; i < most; i++) {
    gameLevel.time = Maxi(gameLevel.time, pieceEntity.nextThink);
    G_Antiaircraft_Think(a);

    if (!a->burst.rounds) {
      break;
    }
  }

  return numAllocatedEntities - fired;
}

/**
 * @brief Puts the crew's error in the burst that has just begun at nothing, and their view of the target's speed
 * right, which they draw at random, so that the burst's rounds go where the lead sends them: the test is of what
 * the gun does with the burst, not of what they miss by.
 */
static void Test_PinBurst(GameGroundGun *a) {
  a->burst.errorRight = a->burst.errorUp = 0.f;
  a->burst.leadScale = 1.f;
}

/**
 * @brief A burst's error turns its aim to the right and upward of whichever way it points, abeam as well as
 * astern: about the aircraft's own axes, a gunner who fired abeam would have had no error but his error up.
 */
START_TEST(burst_errs_whichever_way_it_points)
  {
    const Vec3 dirs[] = {
      MakeVec3(-1.f, 0.f, 0.f), MakeVec3(0.f, 1.f, 0.f), MakeVec3(0.f, -1.f, 0.f), MakeVec3(-.6f, .6f, .5f),
    };

    for (size_t i = 0; i < lengthof(dirs); i++) {
      const Vec3 dir = Vec3_Normalize(dirs[i]);

      const Vec3 right = G_TurnedDir(dir, .05f, 0.f), up = G_TurnedDir(dir, 0.f, .05f);
      ck_assert_float_eq_tol(acosf(Vec3_Dot(dir, right)), .05f, .001f);
      ck_assert_float_eq_tol(acosf(Vec3_Dot(dir, up)), .05f, .001f);
      ck_assert_float_eq_tol(right.z, dir.z, .001f);
      ck_assert_float_gt(up.z, dir.z);
    }
  }
END_TEST

/**
 * @brief The trace of ground that lies at a height of nothing.
 */
static CollisionTrace Test_GroundTrace(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };
  if (start.z > 0.f && end.z < 0.f) {
    tr.fraction = start.z / (start.z - end.z);
    tr.end = Vec3_Mix(start, end, tr.fraction);
  }

  return tr;
}

/**
 * @brief A machine gun nest near the front, with no aircraft to fire at, fires bursts across it at ground level,
 * and one that stands far behind it does not; nor do its bullets harm the enemy's guns.
 */
START_TEST(machine_gun_nest_fires_across_the_front)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest,
                                     &gameTeamList[TEAM_RED]);

    gi.Trace = Test_GroundTrace;
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.LoadFile = Test_LoadGround;
    gi.FreeFile = Test_FreeGround;
    Str_Copy(gameLevel.name, "test", sizeof(gameLevel.name));

    // the enemy's ground begins 500 m to the east
    for (int32_t i = 0; i < (int32_t) sizeof(testGround); i++) {
      testGround[i] = i % 512 < 240 ? 1 : i % 512 < 272 ? 0 : 2;
    }

    int32_t bursts = 0;
    const int32_t fired = numAllocatedEntities;

    for (int32_t i = 0; i < 4000 && bursts < 3; i++) {
      gameLevel.time = Maxi(gameLevel.time + 1, pieceEntity.nextThink);

      const bool sweeping = a->sweeping;
      const int32_t rounds = numAllocatedEntities;
      G_Antiaircraft_Think(a);

      if (sweeping && numAllocatedEntities > rounds) {
        const GameEntity *bullet = &allocatedEntities[(numAllocatedEntities - 1) % lengthof(allocatedEntities)];
        const Vec3 dir = Vec3_Normalize(bullet->velocity);
        ck_assert_float_gt(dir.x, .7f);
        ck_assert_float_lt(fabsf(dir.z), .1f);
      }

      bursts += sweeping && !a->sweeping;
    }

    ck_assert_int_eq(bursts, 3);
    ck_assert_int_ge(numAllocatedEntities - fired, 30);

    // one whose enemy is 4 km off keeps quiet
    a = Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);
    gi.Trace = Test_GroundTrace;
    gi.EntityValue = Test_ChartBounds;
    pieceEntity.s.origin = MakeVec3(-3500.f, 0.f, 0.f);

    for (int32_t i = 0; i < 1000; i++) {
      gameLevel.time = Maxi(gameLevel.time + 1, pieceEntity.nextThink);
      G_Antiaircraft_Think(a);
      ck_assert(!a->sweeping);
    }

    // and a nest's bullets do the enemy's guns no harm
    const int16_t health = pieceEntity.health;
    GameDamage dmg = { .target = &pieceEntity, .attacker = &pieceEntity, .damage = 10, .flags = DMG_BULLET };
    G_GroundGun_Damage(a, &dmg);
    ck_assert_int_eq(pieceEntity.health, health);
    ck_assert_uint_eq(a->coverTime, 0);
  }
END_TEST

/**
 * @brief A machine gun nest is a gun on the ground of its own role: its crew takes a moment to open fire on
 * an enemy that they have just seen, then fires a burst of bullets at it, each an aircraft gun's, at their
 * rate, and rests; they load a fresh belt when theirs is spent; and they hold their fire when one of their
 * own team's flies into the line of fire.
 */
START_TEST(machine_gun_nest_fires_bursts)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest,
                                     &gameTeamList[TEAM_RED]);

    ck_assert_int_eq(a->piece->role, ARTILLERY_MACHINE_GUN);
    ck_assert_float_eq(a->range, 700.f);
    ck_assert_float_eq(a->rate, 500.f);
    ck_assert_int_eq(a->rounds, 250);
    ck_assert_int_eq(pieceEntity.health, 150);

    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(300.f, 0.f, 150.f), MakeVec3(0.f, 50.f, 0.f));

    // it sees the enemy, and takes a moment to open fire
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
    ck_assert_int_eq(a->burst.rounds, 0);
    ck_assert_uint_gt(pieceEntity.nextThink, gameLevel.time);

    // its crew swing their gun onto it as they take that moment, and open fire
    for (int32_t i = 0; i < 100 && !a->burst.rounds; i++) {
      gameLevel.time = pieceEntity.nextThink;
      G_Antiaircraft_Think(a);
    }

    const int32_t burst = a->burst.rounds;
    ck_assert_int_ge(burst, 10);
    ck_assert_int_le(burst, 25);
    Test_PinBurst(a);

    // it fires the burst at its rate, an aircraft gun's bullets, and rests
    const uint32_t opened = gameLevel.time;
    ck_assert_int_eq(Test_ThinkUntilRest(a, 100), burst);
    ck_assert_int_eq(a->rounds, 250 - burst);
    ck_assert_uint_ge(gameLevel.time - opened, (uint32_t) ((burst - 1) * 60000.f / a->rate) - 1);
    ck_assert_uint_ge(a->restTime, gameLevel.time + 1000);

    const GameEntity *bullet = &allocatedEntities[(numAllocatedEntities - 1) % lengthof(allocatedEntities)];
    ck_assert_ptr_eq(bullet->owner, &pieceEntity);
    ck_assert_float_eq_tol(Vec3_Length(bullet->velocity), PM_BULLET_SPEED, .1f);
    ck_assert_int_eq(bullet->damage, 10);

    // its belt spent, its crew loads another
    a->rounds = 3;
    gameLevel.time = a->restTime;
    G_Antiaircraft_Think(a);
    ck_assert_int_gt(a->burst.rounds, 0);
    Test_PinBurst(a);
    ck_assert_int_eq(Test_ThinkUntilRest(a, 100), 3);
    ck_assert_int_eq(a->rounds, 250);
    ck_assert_uint_ge(a->restTime, gameLevel.time + a->piece->reload);

    // one of their own in the line of fire, they hold it
    Test_Flier(0, &gameTeamList[TEAM_RED], MakeVec3(150.f, 0.f, 75.f), MakeVec3(0.f, 50.f, 0.f));

    gameLevel.time = a->restTime;
    G_Antiaircraft_Think(a);
    ck_assert_int_gt(a->burst.rounds, 0);
    Test_PinBurst(a);
    ck_assert_int_eq(Test_ThinkUntilRest(a, 100), 0);
  }
END_TEST

/**
 * @brief The ground, flat at z = 0: a trace stops where it crosses it, and starts solid beneath it.
 */
static CollisionTrace Test_TraceGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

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
 * @brief A bomb is reckoned to fall as a dropped one falls, from beneath the fuselage: ahead along the
 * aircraft's track, by about its speed for the time it falls, a little less for its drag, onto the ground
 * beneath that. Over nothing, it strikes nothing.
 */
START_TEST(bomb_impact)
  {
    gi.Trace = Test_TraceGround;

    GameClient *cl = Test_Client(0, NULL, NULL);
    entities[0].s.origin = MakeVec3(100.f, 200.f, 400.f);
    cl->angles = Vec3_Zero();
    cl->ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);

    Vec3 impact;
    ck_assert(G_BombImpact(cl, &impact));

    const float fall = sqrtf(2.f * 399.3f / PM_GRAVITY);
    ck_assert_float_eq_tol(impact.z, 0.f, .01f);
    ck_assert_float_eq_tol(impact.y, 200.f, .01f);
    ck_assert(impact.x > 100.5f + .85f * 40.f * fall);
    ck_assert(impact.x < 100.5f + 1.05f * 40.f * fall);

    // and a faster one throws it further
    cl->ps.pmState.velocity = MakeVec3(60.f, 0.f, 0.f);

    Vec3 further;
    ck_assert(G_BombImpact(cl, &further));
    ck_assert(further.x > impact.x + 15.f * fall);

    gi.Trace = Test_OpenTrace;
    ck_assert(!G_BombImpact(cl, &impact));
  }
END_TEST

/**
 * @brief The second trigger fires the Bristol Scout's side Lewis, and not its first, along the angle
 * that it is mounted at, 29 degrees to the left, from the bullets that the first shares: as fast as
 * the Lewis fires, and not once they are gone. Let go, it fires no more.
 */
START_TEST(second_trigger_fires_the_side_lewis)
  {
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteByte;
    gi.WriteShort = Test_WriteShort;
    gi.WritePosition = Test_WritePosition;
    gi.Multicast = Test_Multicast;

    GameClient *cl = Test_Client(0, NULL, NULL);
    GameAircraftState *s = &gameAircraft[0];
    memset(s, 0, sizeof(*s));

    s->index = Pm_AircraftIndex("bristol-scout");
    ck_assert_int_ge(s->index, 0);

    const PMoveAircraft *a = Pm_Aircraft(s->index);
    ck_assert_int_eq(a->numGuns, 2);
    ck_assert_int_eq(a->gunTriggers[1], 2);

    // level, nose along x, at rest, so that a bullet's velocity is its own along the gun
    cl->entity->s.origin = MakeVec3(0.f, 0.f, 1000.f);
    cl->angles = Vec3_Zero();
    cl->ps.pmState.velocity = Vec3_Zero();
    cl->inventory[AMMO_BULLETS] = 2;
    cl->buttons = BUTTON_ATTACK2;
    cl->latchedButtons = 0;

    gameLevel.time = 10000;
    numAllocatedEntities = 0;

    G_FireGuns(cl);
    ck_assert_int_eq(1, cl->inventory[AMMO_BULLETS]);
    ck_assert_int_eq(1, numAllocatedEntities);

    const GameEntity *bullet = &allocatedEntities[0];
    const Vec3 dir = Vec3_Normalize(bullet->velocity);
    ck_assert_float_eq_tol(Degrees(atan2f(dir.y, dir.x)), 29.3f, 1.f);
    ck_assert_float_lt(fabsf(Degrees(asinf(dir.z))), 2.f);

    // from its own muzzle, on the left of the cockpit
    ck_assert(Vec3_Equal(bullet->s.origin, Vec3_Add(cl->entity->s.origin, a->guns[1])));

    // not again until the Lewis's interval has passed
    G_FireGuns(cl);
    ck_assert_int_eq(1, cl->inventory[AMMO_BULLETS]);

    gameLevel.time += a->gunTypes[1]->interval;
    G_FireGuns(cl);
    ck_assert_int_eq(0, cl->inventory[AMMO_BULLETS]);
    ck_assert_int_eq(2, numAllocatedEntities);

    // none, with the bullets gone
    gameLevel.time += a->gunTypes[1]->interval;
    G_FireGuns(cl);
    ck_assert_int_eq(2, numAllocatedEntities);

    // nor, let go
    cl->inventory[AMMO_BULLETS] = 10;
    cl->buttons = 0;
    gameLevel.time += a->gunTypes[1]->interval;
    G_FireGuns(cl);
    ck_assert_int_eq(10, cl->inventory[AMMO_BULLETS]);
    ck_assert_int_eq(2, numAllocatedEntities);
  }
END_TEST

/**
 * @brief A press of the release drops a stick of the pilot's salvo, a bomb each 150 ms, and a press while
 * it falls adds none; the next stick may follow 500 ms after the last bomb, and stops when the bombs run
 * out; and a salvo that is no 1, 2, 4 or 8 reads as the one below it.
 */
START_TEST(bomb_salvo)
  {
    gi.LinkEntity = Test_LinkEntity;

    GameClient *cl = Test_Client(0, "salvo", "4");
    GameAircraftState *s = &gameAircraft[0];
    memset(s, 0, sizeof(*s));

    cl->inventory[AMMO_BOMBS] = 6;
    gameLevel.time = 10000;

    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 5);
    ck_assert_int_eq(s->salvo, 3);

    for (int32_t i = 0; i < 3; i++) {
      gameLevel.time += 150;
      cl->latchedButtons |= BUTTON_ATTACK3;
      G_DropBomb(cl, s);
    }
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 2);
    ck_assert_int_eq(s->salvo, 0);

    // too soon after the stick, a press does nothing
    gameLevel.time += 150;
    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 2);

    // then a stick of four from the two that are left
    gameLevel.time += 500;
    cl->latchedButtons |= BUTTON_ATTACK3;
    for (int32_t i = 0; i < 4; i++) {
      G_DropBomb(cl, s);
      gameLevel.time += 150;
    }
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 0);
    ck_assert_int_eq(s->salvo, 0);

    // a salvo of 6 is a salvo of 4, and of 100, 8
    ck_assert(InfoString_Set(cl->persistent.userInfo, "salvo", "6"));
    cl->inventory[AMMO_BOMBS] = 20;
    gameLevel.time += 1000;
    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(s->salvo, 3);

    s->salvo = 0;
    ck_assert(InfoString_Set(cl->persistent.userInfo, "salvo", "100"));
    gameLevel.time += 1000;
    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(s->salvo, 7);
  }
END_TEST

/**
 * @brief A bomb falls as the type of its aircraft's load, which its entity carries to its blast and to
 * the client's model of it; and the bombs of an aircraft armed with none are the first type's.
 */
START_TEST(bomb_carries_its_type)
  {
    gi.LinkEntity = Test_LinkEntity;

    GameClient *cl = Test_Client(0, NULL, NULL);
    GameAircraftState *s = &gameAircraft[0];
    memset(s, 0, sizeof(*s));

    const PMoveBomb *types[] = { NULL, Pm_FindBomb("112lb"), Pm_FindBomb("1650lb") };

    for (size_t i = 0; i < lengthof(types); i++) {
      s->bomb = types[i];
      cl->inventory[AMMO_BOMBS] = 1;
      gameLevel.time += 1000;

      cl->latchedButtons |= BUTTON_ATTACK3;
      G_DropBomb(cl, s);
      ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 0);

      const GameEntity *bomb = &allocatedEntities[(numAllocatedEntities - 1) % lengthof(allocatedEntities)];
      ck_assert(bomb->s.effects & EF_BOMB);
      ck_assert_ptr_eq(Pm_Bomb((int32_t) bomb->s.data), types[i] ?: Pm_Bomb(0));
    }
  }
END_TEST

/**
 * @brief The common game's obituary, which aces defers to for every death that no gun on the ground dealt.
 */
static void Test_FormatObituary(const GameClient *cl, const GameEntity *attacker, uint32_t mod, char *obituary, size_t size) {
  Str_Copy(obituary, "common", size);
}

/**
 * @brief A pilot whom a gun on the ground killed is told of by the gun, by what it is for, and whose, or by
 * its name: one that flew into a field piece's barrage, or that it shelled on the ground; one that flak,
 * "Archie", brought down; one that a machine gun cut down; one whom their own team's guns killed; and one
 * that an enemy pilot had shot up, who is credited with the death, as finished by the gun. A death whose
 * blow was no gun's is the common game's.
 */
START_TEST(artillery_obituary)
  {
    gamePrevious.FormatObituary = Test_FormatObituary;
    gameLevel.teams = true;

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    Str_Copy(entente->name, "Entente", sizeof(entente->name));
    Str_Copy(central->name, "Central Powers", sizeof(central->name));

    GameClient *udet = Test_Client(0, NULL, NULL), *bishop = Test_Client(1, NULL, NULL);
    Str_Copy(udet->persistent.netName, "Udet", sizeof(udet->persistent.netName));
    Str_Copy(bishop->persistent.netName, "Bishop", sizeof(bishop->persistent.netName));
    udet->persistent.team = central;
    bishop->persistent.team = entente;

    char obituary[MAX_PRINT_MSG];

    gameAircraft[0].blow = &entities[1];
    G_FormatObituary_Aces(udet, &entities[1], MOD_MACHINEGUN, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "common");

    // the Entente's field gun
    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_artillery_team1\" }", G_func_artillery, entente);
    gameAircraft[0].blow = gameAircraft[1].blow = &pieceEntity;

    G_FormatObituary_Aces(udet, &pieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet flew into a barrage from an Entente field gun :explosive:");

    udet->ps.pmState.flags |= PMF_ON_GROUND;
    G_FormatObituary_Aces(udet, &pieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet was shelled on the ground by an Entente field gun :explosive:");
    udet->ps.pmState.flags &= ~PMF_ON_GROUND;

    G_FormatObituary_Aces(udet, &entities[1], MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet, shot up by Bishop, was finished by an Entente field gun :explosive:");

    Str_Copy(a->name, "Chuignes battery", sizeof(a->name));
    G_FormatObituary_Aces(udet, &pieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet flew into a barrage from the Chuignes battery :explosive:");

    G_FormatObituary_Aces(bishop, &pieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop flew into a barrage from their own team's Chuignes battery :explosive:");

    // the Central Powers' anti-aircraft gun
    Test_SpawnGun("{ \"classname\" \"func_flak_team2\" }", G_func_flak, central);

    G_FormatObituary_Aces(bishop, &pieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop was brought down by Archie, a Central Powers anti-aircraft gun :explosive:");

    G_FormatObituary_Aces(bishop, &entities[0], MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop, shot up by Udet, was finished by Archie, a Central Powers anti-aircraft gun :explosive:");

    // a machine gun of no team's
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest\" }", G_func_machine_gun_nest, NULL);

    G_FormatObituary_Aces(bishop, &pieceEntity, MOD_MACHINEGUN, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop was cut down by a machine gun :machinegun:");

    bishop->ps.pmState.flags |= PMF_ON_GROUND;
    G_FormatObituary_Aces(bishop, &pieceEntity, MOD_MACHINEGUN, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop was cut down on the ground by a machine gun :machinegun:");
  }
END_TEST

/**
 * @brief The crashes that the game sent: where the last was, at what velocity, whose wreck, and how
 * many it has sent.
 */
static struct {
  Vec3 origin, velocity;
  int32_t entity;
  int32_t count;
} testCrash;

void G_AircraftCrash(const Vec3 origin, const Vec3 velocity, int32_t entity) {
  testCrash.origin = origin;
  testCrash.velocity = velocity;
  testCrash.entity = entity;
  testCrash.count++;
}

/**
 * @brief The ground, flat at z = 0, met by the box's bottom.
 */
static CollisionTrace Test_TraceFloorBox(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {
  return Test_TraceFloor(start, end, bounds);
}

static void Test_NoClientDidMove(GameClient *cl, const PMoveCmd *cmd) {
}

/**
 * @brief Runs a frame's thinking: each entity that is due thinks.
 */
static void Test_RunThinks(void) {

  for (size_t j = 0; j < lengthof(allocatedEntities); j++) {
    GameEntity *e = &allocatedEntities[j];
    if (e->inUse && e->Think && e->nextThink && e->nextThink <= gameLevel.time) {
      e->nextThink = 0;
      e->Think(e);
    }
  }
}

/**
 * @brief A lake, 50 metres deep, over the ground at z = 0: a trace that liquid stops ends at its surface.
 */
#define TEST_LAKE 50.f

static CollisionTrace Test_TraceLake(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  if ((contents & CONTENTS_MASK_LIQUID) && start.z >= TEST_LAKE && end.z < TEST_LAKE) {
    const float fraction = (start.z - TEST_LAKE) / (start.z - end.z);
    return (CollisionTrace) { .fraction = fraction, .end = Vec3_Mix(start, end, fraction), .contents = CONTENTS_WATER };
  }

  return Test_TraceGround(start, end, bounds, skip, contents);
}

static int32_t Test_LakeContents(const Vec3 point) {
  return point.z < TEST_LAKE ? CONTENTS_WATER : CONTENTS_NONE;
}

static int32_t Test_DryContents(const Vec3 point) {
  return CONTENTS_NONE;
}

/**
 * @brief The last byte and the last position written to the clients.
 */
static int32_t lastByte;
static Vec3 lastPosition;

static void Test_WriteLastByte(const int32_t c) {
  lastByte = c;
}

static void Test_WriteLastPosition(const Vec3 pos) {
  lastPosition = pos;
}

/**
 * @brief A bomb that falls into a lake bursts at its surface, not on its bed, and tells the clients that it
 * throws up no earth, as one that falls on the ground does; and it is reckoned to strike where it bursts.
 */
START_TEST(bomb_bursts_on_water)
  {
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteLastByte;
    gi.WritePosition = Test_WriteLastPosition;
    gi.Multicast = Test_Multicast;

    const struct {
      CollisionTrace (*Trace)(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents);
      int32_t (*PointContents)(const Vec3 point);
      float surface;
      bool earth;
    } falls[] = {
      { Test_TraceLake, Test_LakeContents, TEST_LAKE, false },
      { Test_TraceGround, Test_DryContents, 0.f, true },
    };

    for (size_t i = 0; i < lengthof(falls); i++) {
      gi.Trace = falls[i].Trace;
      gi.PointContents = falls[i].PointContents;

      GameClient *cl = Test_Client(0, NULL, NULL);
      entities[0].s.origin = MakeVec3(0.f, 0.f, 300.f);
      cl->angles = Vec3_Zero();
      cl->ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      cl->inventory[AMMO_BOMBS] = 1;

      GameAircraftState *s = &gameAircraft[0];
      memset(s, 0, sizeof(*s));

      Vec3 impact;
      ck_assert(G_BombImpact(cl, &impact));
      ck_assert_float_eq_tol(impact.z, falls[i].surface, .01f);

      gameLevel.time += 1000;
      cl->latchedButtons |= BUTTON_ATTACK3;
      G_DropBomb(cl, s);

      lastByte = -1;
      for (int32_t j = 0; j < 1000 && lastByte == -1; j++) {
        gameLevel.time += QUETOO_TICK_MILLIS;
        Test_RunThinks();
      }

      ck_assert_int_eq(lastByte, falls[i].earth);
      ck_assert_float_eq_tol(lastPosition.z, falls[i].surface, .01f);
      ck_assert_float_eq_tol(lastPosition.x, impact.x, 2.f);
    }
  }
END_TEST

/**
 * @brief Where and how an aircraft struck the ground: the time of the frame that first carries its
 * wreck, its velocity as the move that crashed it began, where that move left it, and the time of the
 * frame that carries its crash, or 0.
 */
typedef struct {
  uint32_t impact;
  Vec3 velocity, origin;
  uint32_t sent;
} Test_Crash;

/**
 * @brief Flies the client's aircraft into flat ground at z = 0, under water to the height `water`, or
 * none at -FLT_MAX, as the server moves it, a command a frame, and runs the frames until the game sends
 * its crash, or for `most` frames.
 * @return True if it crashed.
 */
static bool Test_FlyIntoGround(GameClient *cl, int32_t index, float speed, float pitch, float altitude, float water,
                               int32_t most, Test_Crash *crash) {

  GameEntity *ent = cl->entity;
  GameAircraftState *s = &gameAircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(index);

  Test_Flood(water);

  gi.Trace = Test_TraceFloorBox;
  gi.PointContents = Test_PointContents;
  gi.BoxContents = Test_BoxContents;
  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.WriteDir = Test_WriteDir;
  gi.Multicast = Test_Multicast;
  gamePrevious.ClientDidMove = Test_NoClientDidMove;
  crashKills = true;
  memset(&testCrash, 0, sizeof(testCrash));
  memset(crash, 0, sizeof(*crash));

  *s = (GameAircraftState) {
    .index = index,
    .rpm = a->rpm,
    .temperature = .5f * (a->temperatureMin + a->temperatureMax),
    .engine = 1.f,
    .power = 1.f,
    .elevator = 1.f,
    .ailerons = 1.f,
    .rudder = 1.f,
    .airframe = 1.f,
    .magnetos = true,
  };

  cl->inventory[AMMO_FUEL] = 1000;
  cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
  cl->ps.pmState.params.gravity = PM_GRAVITY;
  cl->ps.pmState.params.bounds = a->bounds;
  cl->ps.pmState.viewAngles = MakeVec3(pitch, 0.f, 0.f);

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);
  cl->ps.pmState.velocity = Vec3_Scale(forward, speed);

  ent->s.origin = MakeVec3(0.f, 0.f, altitude);
  ent->s.angles = cl->ps.pmState.viewAngles;
  ent->bounds = Box3fv(Vec3_Scale(Vec3_One(), 2.f * a->radius));
  ent->dead = false;
  G_WriteAircraftStats(cl);

  gameLevel.time = 1000;

  for (int32_t i = 0; i < most && !crash->sent; i++) {

    // the pilot's command, which the server runs as it arrives, between frames
    if (!ent->dead) {
      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = Pm_IdealMixture(a, 0.f), .radiator = 1.f }, &cmd);

      PMove pm = { 0 };
      pm.s = cl->ps.pmState;
      pm.s.origin = ent->s.origin;
      pm.cmd = cmd;
      pm.stats = cl->ps.stats;
      pm.bounds = a->bounds;
      pm.Trace = Test_TraceFloor;
      pm.PointContents = Test_PointContents;
      pm.BoxContents = Test_BoxContents;

      const Vec3 before = pm.s.velocity;

      Pm_SetWindTime(gameLevel.time);
      Pm_Move(&pm);

      cl->ps.pmState = pm.s;
      ent->s.origin = pm.s.origin;
      ent->s.angles = pm.s.viewAngles;
      ent->velocity = pm.s.velocity;

      G_ClientDidMove_Aces(cl, &cmd);

      if (ent->dead) {
        crash->impact = gameLevel.time + QUETOO_TICK_MILLIS;
        crash->velocity = before;
        crash->origin = pm.s.origin;
      }
    }

    // the frame, which runs what thinks, and carries what was sent since the last
    gameLevel.time += QUETOO_TICK_MILLIS;

    Test_RunThinks();

    if (testCrash.count) {
      crash->sent = gameLevel.time;
    }
  }

  return crash->impact != 0;
}

/**
 * @brief Every client sees how an aircraft's engine runs on its mixture: the game carries its
 * Pm_MixtureExcess, in twentieths, while the engine runs, positive rich and negative lean, and none
 * once it stops.
 */
START_TEST(engine_mixture_is_sent)
  {
    gi.Trace = Test_TraceFloorBox;
    gi.PointContents = Test_PointContents;
    gi.BoxContents = Test_BoxContents;
    Test_Flood(-FLT_MAX);
    gi.LinkEntity = Test_LinkEntity;
    gamePrevious.ClientDidMove = Test_NoClientDidMove;

    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
    cl->inventory[AMMO_FUEL] = 1000;

    GameEntity *ent = cl->entity;
    ent->s.origin = MakeVec3(0.f, 0.f, 1000.f);

    GameAircraftState *s = &gameAircraft[0];
    s->index = Pm_AircraftIndex("spad-s7");
    ck_assert_int_ge(s->index, 0);

    const PMoveAircraft *a = Pm_Aircraft(s->index);
    ck_assert(!a->autoMixture);

    s->engine = s->power = 1.f;
    s->rpm = a->rpm;
    s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
    s->swapTime = 0;
    s->magnetos = true;

    const float ideal = Pm_IdealMixture(a, ent->s.origin.z);
    const float levers[] = { ideal, ideal + .25f, ideal - .25f };

    for (size_t i = 0; i < lengthof(levers); i++) {
      PMoveCmd cmd = { .msec = 10 };
      Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = levers[i], .radiator = 1.f }, &cmd);

      // the pilot looks up and to the left, which the aircraft carries beside its mixture
      cmd.muzzle = Pm_LookPoint(MakeVec3(1.f, 1.f, 1.f));

      G_ClientDidMove_Aces(cl, &cmd);
      ck_assert(s->power > 0.f);

      const float excess = Pm_MixtureExcess(a, &s->controls, ent->s.origin.z);
      ck_assert_float_eq_tol(ent->s.AIRCRAFT_MIXTURE, roundf(excess * 20.f) / 20.f, .0001f);

      const Vec3 look = Pm_Look(cl->angles, cmd.muzzle);
      ck_assert_float_gt(look.x, 20.f);
      ck_assert_float_eq_tol(ent->s.AIRCRAFT_LOOK.x, look.x, PM_LOOK_STEP);
      ck_assert_float_eq_tol(ent->s.AIRCRAFT_LOOK.y, look.y, PM_LOOK_STEP);
    }

    ck_assert_float_lt(ent->s.AIRCRAFT_MIXTURE, -.5f);

    G_StopEngine(cl, s);

    PMoveCmd cmd = { .msec = 10 };
    Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = ideal + .25f, .radiator = 1.f }, &cmd);
    G_ClientDidMove_Aces(cl, &cmd);
    ck_assert_float_eq(ent->s.AIRCRAFT_MIXTURE, 0.f);
  }
END_TEST

/**
 * @brief An aircraft that flies into the ground crashes where it strikes, at the velocity it struck
 * at, and the game sends its crash with the first frame that carries its wreck there. It once sent it
 * only once the wreck, stopped dead where the aircraft's propeller or nose met the ground, its middle
 * 1.6 to 7.8 m above it, had fallen from rest until its middle was half a metre from the ground: 425 to
 * 1175 ms late, and half a metre up.
 */
START_TEST(crash_sent_at_impact)
  {
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      const float pitches[] = { 15.f, 30.f, 60.f };
      for (size_t p = 0; p < lengthof(pitches); p++) {
        GameClient *cl = Test_Client(0, NULL, NULL);

        Test_Crash crash;
        ck_assert_msg(Test_FlyIntoGround(cl, i, 42.f, pitches[p], 8.f, -FLT_MAX, 1000, &crash), "%s did not crash", a->name);
        ck_assert_msg(crash.sent, "%s crashed, but no crash was sent", a->name);

        Test_Report("%s, %.0f degrees nose down at 42 m/s: struck with its middle %.2f m up, at %.1f m/s; its crash is sent "
                    "%u ms after the frame that carries its wreck, from %.2f m up, at %.1f m/s\n", a->name, pitches[p],
                    crash.origin.z, Vec3_Length(crash.velocity), crash.sent - crash.impact, testCrash.origin.z,
                    Vec3_Length(testCrash.velocity));

        ck_assert_int_eq(crash.sent, crash.impact);
        ck_assert_int_eq(testCrash.count, 1);
        ck_assert_int_eq(testCrash.entity, cl->corpse->s.number);
        ck_assert_float_lt(Vec3_Distance(testCrash.origin, crash.origin), .01f);
        ck_assert_float_lt(Vec3_Distance(testCrash.velocity, crash.velocity), .01f);
      }
    }
  }
END_TEST

/**
 * @brief A wreck that crashed skids on a little, its wings and tail torn away, and settles onto the
 * ground, where it lies on the lowest of what is left of it, not on its middle, nor in the air where its
 * propeller or nose struck; and burns, without crashing again.
 */
START_TEST(crash_wreck_settles)
  {
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      GameClient *cl = Test_Client(0, NULL, NULL);

      Test_Crash crash;
      ck_assert(Test_FlyIntoGround(cl, i, 42.f, 30.f, 8.f, -FLT_MAX, 1000, &crash));

      GameEntity *wreck = cl->corpse;
      ck_assert_ptr_nonnull(wreck);

      for (int32_t j = 0; j < 200; j++) {
        gameLevel.time += QUETOO_TICK_MILLIS;
        Test_RunThinks();
      }

      // it lies on the lowest of it, whose middle is above the ground: no higher than it struck, but for
      // a nose that dug a few centimetres deeper into the ground than the move met it, which rises out
      const float lowest = wreck->s.origin.z + wreck->bounds.mins.z;

      const float skid = wreck->s.origin.x - crash.origin.x;

      Test_Report("%s: struck with its middle %.2f m up, and skids %.1f m, to lie with it %.2f m up, its lowest point "
                  "%.3f m up\n", a->name, crash.origin.z, skid, wreck->s.origin.z, lowest);

      ck_assert_msg(fabsf(lowest) < .01f, "%s lies with its lowest point %.3f m up", a->name, lowest);
      ck_assert_float_gt(skid, 2.f);
      ck_assert_float_lt(skid, 25.f);
      ck_assert_float_gt(wreck->s.origin.z, .1f);
      ck_assert_float_lt(wreck->s.origin.z, crash.origin.z + .25f);
      ck_assert(Vec3_Equal(wreck->velocity, Vec3_Zero()));
      ck_assert(wreck->s.effects & EF_ENGINE_FIRE);
      ck_assert_int_eq(testCrash.count, 1);
    }
  }
END_TEST

/**
 * @brief An aircraft that flies into water 10 m deep crashes where it strikes the water, not the ground
 * beneath it, and its wreck does not burn, nor skid on, but sinks, a metre a second at most, to lie on
 * the bottom.
 */
START_TEST(crash_wreck_sinks)
  {
    const float water = 10.f;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      GameClient *cl = Test_Client(0, NULL, NULL);

      Test_Crash crash;
      ck_assert(Test_FlyIntoGround(cl, i, 42.f, 30.f, water + 8.f, water, 1000, &crash));
      ck_assert_msg(crash.origin.z > water, "%s struck with its middle %.2f m up, under the water", a->name, crash.origin.z);
      ck_assert_int_eq(testCrash.count, 1);

      GameEntity *wreck = cl->corpse;
      ck_assert_ptr_nonnull(wreck);
      ck_assert(!(wreck->s.effects & EF_ENGINE_FIRE));

      const Vec3 struck = wreck->s.origin;

      int32_t frames = 0;
      for (; frames < 1000 && (frames == 0 || !Vec3_Equal(wreck->velocity, Vec3_Zero())); frames++) {
        const float z = wreck->s.origin.z;

        gameLevel.time += QUETOO_TICK_MILLIS;
        Test_RunThinks();

        ck_assert_float_ge(wreck->s.origin.z - z, -1.f * QUETOO_TICK_SECONDS - .001f);
        ck_assert(!(wreck->s.effects & EF_ENGINE_FIRE));
      }

      const float lowest = wreck->s.origin.z + wreck->bounds.mins.z;

      Test_Report("%s: struck the water with its middle %.2f m up, and sinks for %.1f s, to lie with its lowest point "
                  "%.3f m up\n", a->name, crash.origin.z, frames * QUETOO_TICK_SECONDS, lowest);

      ck_assert_msg(fabsf(lowest) < .01f, "%s lies with its lowest point %.3f m up", a->name, lowest);
      ck_assert_float_lt(Vec2_Distance(Vec3_XY(wreck->s.origin), Vec3_XY(struck)), .01f);
      ck_assert_int_eq(testCrash.count, 1);
    }
  }
END_TEST

/**
 * @brief A roof, 40 m up, under everything astern of x = -30, over the ground at z = 0: a trace stops where
 * it meets either, and starts solid beneath them.
 */
#define TEST_ROOF 40.f

static float Test_RoofAt(const Vec3 p) {
  return p.x < -30.f ? TEST_ROOF : 0.f;
}

static CollisionTrace Test_TraceRoof(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  // a box is felt at the foot of its two ends and its middle, as a hull of its length lies on a roof
  const Vec3 feet[] = {
    MakeVec3(bounds.mins.x, 0.f, bounds.mins.z),
    MakeVec3(.5f * (bounds.mins.x + bounds.maxs.x), 0.f, bounds.mins.z),
    MakeVec3(bounds.maxs.x, 0.f, bounds.mins.z)
  };

  for (size_t j = 0; j < lengthof(feet); j++) {

    if (start.z + feet[j].z < Test_RoofAt(Vec3_Add(start, feet[j]))) {
      tr.startSolid = true;
      tr.fraction = 0.f;
      tr.end = start;
      return tr;
    }

    for (int32_t i = 1; i <= 64; i++) {
      const float t = i / 64.f;
      const Vec3 p = Vec3_Add(Vec3_Mix(start, end, t), feet[j]);
      if (p.z < Test_RoofAt(p) && (i - 1) / 64.f < tr.fraction) {
        tr.fraction = (i - 1) / 64.f;
        tr.end = Vec3_Mix(start, end, tr.fraction);
        tr.plane.normal = Vec3_Up();
        break;
      }
    }
  }

  return tr;
}

/**
 * @brief A dead airship's hull comes down onto what its keel meets first, and lies on that, as the whole of
 * a hull of two hundred metres does: with its stern low, on a roof that is under its stern alone, and not
 * through it, onto the ground under its middle.
 */
START_TEST(airship_wreck_lies_on_a_roof_under_its_stern)
  {
    const int32_t zeppelin = Pm_AircraftIndex("zeppelin-l30");
    ck_assert_int_ge(zeppelin, 0);
    const PMoveAircraft *a = Pm_Aircraft(zeppelin);

    GameClient *cl = Test_Client(0, NULL, NULL);
    GameAircraftState *s = &gameAircraft[cl->ps.client];

    Test_Flood(-FLT_MAX);
    gi.Trace = Test_TraceRoof;
    gi.PointContents = Test_PointContents;
    gi.BoxContents = Test_BoxContents;
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteByte;
    gi.WriteShort = Test_WriteShort;
    gi.WritePosition = Test_WritePosition;
    gi.WriteDir = Test_WriteDir;
    gi.Multicast = Test_Multicast;
    gamePrevious.ClientDidMove = Test_NoClientDidMove;

    // its gas is out, as a hull that has broken has lost it: it comes down, and does not float on
    *s = (GameAircraftState) { .index = zeppelin, .engine = 1.f, .airframe = 1.f, .hull = { .leaked = 1.f } };

    cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
    cl->inventory[AMMO_FUEL] = 1000;

    GameEntity *ent = cl->entity;
    ent->s.origin = MakeVec3(0.f, 0.f, 1000.f);
    ent->s.angles = Vec3_Zero();
    ent->bounds = Box3fv(Vec3_Scale(Vec3_One(), 2.f * a->radius));
    ent->dead = true;
    G_WriteAircraftStats(cl);

    memset(&testCrash, 0, sizeof(testCrash));
    G_ClientLeaveBody_Aces(cl, MOD_FALLING, Vec3_Zero());

    GameEntity *wreck = cl->corpse;
    ck_assert_ptr_nonnull(wreck);

    // its pilot is in a SPAD before the hull is down, and the hull is the airship that it was
    const int32_t spad = Pm_AircraftIndex("spad-s7");
    ck_assert_int_ge(spad, 0);

    for (int32_t j = 0; j < 10 * QUETOO_TICK_RATE; j++) {
      gameLevel.time += QUETOO_TICK_MILLIS;
      Test_RunThinks();
    }

    ck_assert_float_gt(wreck->s.origin.z, 100.f);
    s->index = spad;

    // and on to rest
    for (int32_t j = 0; j < 120 * QUETOO_TICK_RATE; j++) {
      gameLevel.time += QUETOO_TICK_MILLIS;
      Test_RunThinks();
    }

    // the lowest of its keel, at the stern and at the nose, as it lies
    Vec3 forward, right, up;
    Vec3_Vectors(wreck->s.angles, &forward, &right, &up);

    float lowest = FLT_MAX, ground = 0.f;
    for (int32_t i = 0; i < a->numHitBoxes; i++) {
      if (a->hitZones[i] != PM_ZONE_GAS) {
        continue;
      }
      for (int32_t k = 0; k <= 8; k++) {
        const float x = Mixf(a->hitBoxes[i].mins.x, a->hitBoxes[i].maxs.x, k / 8.f);
        const Vec3 p = MakeVec3(x, 0.f, a->hitBoxes[i].mins.z);
        const Vec3 at = Vec3_Add(Vec3_Add(Vec3_Fmaf(wreck->s.origin, p.x, forward), Vec3_Scale(up, p.z)), Vec3_Scale(right, -p.y));
        const float margin = at.z - Test_RoofAt(at);
        if (margin < lowest) {
          lowest = margin;
          ground = Test_RoofAt(at);
        }
      }
    }

    Test_Report("zeppelin-l30: its wreck lies with its middle %.1f m up, its lowest point %.2f m above the %.0f m under it, "
                "pitched %.1f degrees\n", wreck->s.origin.z, lowest, ground, wreck->s.angles.x);

    // none of it is in the roof, and its stern, which is lowest, lies on it: not 40 m up in the air, nor through
    ck_assert_float_gt(lowest, -2.f);
    ck_assert_float_lt(lowest, 3.f);
    ck_assert_float_gt(wreck->s.origin.z, 20.f);
  }
END_TEST

/**
 * @brief The entity of the level's only balloon.
 */
static GameEntity balloonEntity;

/**
 * @return The level's only balloon, which `G_misc_balloon` stands as the entity string describes it, of the
 * team, in the open air.
 */
static GameBalloon *Test_SpawnBalloon(const char *string, const GameTeam *team) {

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

  memset(&balloonEntity, 0, sizeof(balloonEntity));
  balloonEntity.inUse = true;

  List *defs = Entity_LoadAll(string);
  balloonEntity.def = defs->head->element;
  balloonEntity.classname = Entity_Value(balloonEntity.def, "classname")->string;

  G_misc_balloon(&balloonEntity, team);

  balloonEntity.def = NULL;
  balloonEntity.classname = NULL;

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  GameBalloon *b = G_Balloon(&balloonEntity);
  ck_assert_ptr_nonnull(b);
  return b;
}

/**
 * @brief A balloon's box, which bullets meet it by, is its envelope and basket turned as it hangs, and
 * kept to the world's axes: long along x when it points along x, and along y when it points along y.
 */
START_TEST(balloon_bounds_turn_with_its_heading) {

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon\" \"angle\" \"0\" }", NULL);
  ck_assert_float_eq(b->heading, 0.f);

  Vec3 size = Box3_Size(balloonEntity.bounds);
  ck_assert_float_gt(size.x, 1.5f * size.y);

  b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon\" \"angle\" \"90\" }", NULL);
  ck_assert_float_eq(b->heading, 90.f);

  size = Box3_Size(balloonEntity.bounds);
  ck_assert_float_gt(size.y, 1.5f * size.x);

  // it hangs, and bounds, about its origin as it sways
  gameLevel.time = 5000;
  G_Balloon_Think(&balloonEntity);
  size = Box3_Size(balloonEntity.bounds);
  ck_assert_float_gt(size.y, 1.5f * size.x);
  ck_assert_int_eq(b->state, G_BALLOON_HANGING);
} END_TEST

/**
 * @brief A balloon burns when its health is gone, and scores for the enemy pilot who did it the most damage,
 * once: its tether burns through, it is no more to be shot, and it falls, burning, after its burn.
 */
START_TEST(balloon_burns_and_scores_once) {

  GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];
  blue->persistent.team = &gameTeamList[TEAM_BLUE];
  gameLevel.teams = true;
  friendlyFire.value = 0.f;

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"health\" \"100\" \"points\" \"7\" }",
                                     &gameTeamList[TEAM_BLUE]);
  ck_assert_int_eq(b->points, 7);
  ck_assert_int_eq(balloonEntity.health, 100);

  // a bullet damages it and does not burn it, and is remembered
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[0], .damage = 40, .flags = DMG_BULLET });
  ck_assert_int_eq(balloonEntity.health, 60);
  ck_assert_int_eq(b->state, G_BALLOON_HANGING);
  ck_assert_float_eq(b->damage[0], 40.f);
  ck_assert_int_eq(red->persistent.score, 0);

  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[0], .damage = 60, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);
  ck_assert_int_eq(balloonEntity.solid, SOLID_NOT);
  ck_assert(!balloonEntity.takeDamage);
  ck_assert_int_eq(red->persistent.score, 7);

  // a burning balloon is not scored again
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(red->persistent.score, 7);

  // and falls, still burning, once it has burned
  gameLevel.time = 4000;
  b->time = 0;
  G_Balloon_Think(&balloonEntity);
  ck_assert_int_eq(b->state, G_BALLOON_FALLING);
} END_TEST

/**
 * @brief A balloon shot down on its way up burns where it caught, short of its height, and does not leap
 * up to its height to fall from there.
 */
START_TEST(balloon_burns_where_it_caught) {

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon\" \"health\" \"100\" }", NULL);

  // half a minute into its haul, it is some hundreds of metres short of its height
  b->state = G_BALLOON_RISING;
  b->time = 0;
  gameLevel.time = 30000;
  G_Balloon_Think(&balloonEntity);
  ck_assert_int_eq(b->state, G_BALLOON_RISING);

  const float caught = balloonEntity.s.origin.z;
  ck_assert_float_lt(caught, b->rest.z - 500.f);

  Test_Client(0, NULL, NULL);
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[0], .damage = 100, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);

  // it sways a metre or two as it burns, and no more
  for (uint32_t t = 0; t < 3000; t += QUETOO_TICK_MILLIS) {
    gameLevel.time = 30000 + t;
    G_Balloon_Think(&balloonEntity);
    ck_assert_int_eq(b->state, G_BALLOON_BURNING);
    ck_assert_float_lt(fabsf(balloonEntity.s.origin.z - caught), 4.f);
  }

  // and falls from there
  gameLevel.time = 34000;
  G_Balloon_Think(&balloonEntity);
  ck_assert_int_eq(b->state, G_BALLOON_FALLING);
  ck_assert_float_lt(balloonEntity.s.origin.z, caught + 4.f);
} END_TEST

/**
 * @brief A balloon takes its own team's fire as `g_friendlyFire` allows, as a gun and an aircraft do: none
 * at 0, which costs the pilot nothing, and a share at one half; and at 1, the whole of it, which burns it,
 * at a team kill's cost.
 */
START_TEST(balloon_friendly_fire) {

  GameClient *blue = Test_Client(1, NULL, NULL);
  blue->persistent.team = &gameTeamList[TEAM_BLUE];
  gameLevel.teams = true;

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"health\" \"100\" }", &gameTeamList[TEAM_BLUE]);

  friendlyFire.value = 0.f;
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(balloonEntity.health, 100);
  ck_assert_int_eq(b->state, G_BALLOON_HANGING);
  ck_assert_float_eq(b->damage[1], 0.f);
  ck_assert_int_eq(blue->persistent.score, 0);

  friendlyFire.value = .5f;
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[1], .damage = 40, .flags = DMG_BULLET });
  ck_assert_int_eq(balloonEntity.health, 80);
  ck_assert_int_eq(b->state, G_BALLOON_HANGING);

  friendlyFire.value = 1.f;
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);
  ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);

  // the enemy's fire is not shielded by it
  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  friendlyFire.value = 0.f;
  b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"health\" \"100\" }", &gameTeamList[TEAM_BLUE]);
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &entities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);
} END_TEST

/**
 * @brief A bot with a balloon abeam and overhead, inside its turn, flies on and climbs rather than circle
 * under it, and turns back for its pass once it is out, and level with it.
 */
START_TEST(bot_attacks_a_balloon_in_passes)
  {
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const Vec3 balloon = balloonEntity.s.origin;
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(),
                                    Vec3_Add(balloon, MakeVec3(0.f, -100.f, -200.f)));
    p->flying = p->departed = true;
    clients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_ptr_eq(p->target, &balloonEntity);
    ck_assert_float_gt(p->direction.x, .9f);
    ck_assert(p->away);

    clients[0].entity->s.origin = Vec3_Add(balloon, MakeVec3(0.f, -700.f, 20.f));
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 270.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(0.f, -40.f, 0.f);

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(!p->away);
    ck_assert_float_gt(p->direction.y, .9f);
  }
END_TEST

/**
 * @brief Ground that rises 1 m in 5 to the east of x = 200, and lies flat before it.
 */
static CollisionTrace Test_TraceHillEast(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip,
                             const int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  for (int32_t i = 0; i <= 4096; i++) {
    const Vec3 p = Vec3_Mix(start, end, i / 4096.f);
    if (p.z < Maxf(p.x - 200.f, 0.f) / 5.f) {
      tr.fraction = i / 4096.f;
      tr.end = p;
      break;
    }
  }

  return tr;
}

/**
 * @brief A bot that climbs out from its take-off turns away from ground that rises faster than it climbs,
 * once its wingtips are clear of the ground, and holds its heading until then.
 */
START_TEST(bot_climbs_out_away_from_a_hill)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t index = Pm_AircraftIndex("handley-page-o400");
    ck_assert_int_ge(index, 0);

    // just off the ground, climbing toward the hill
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], index, MakeVec3(0.f, 0.f, 30.f));
    gi.Trace = Test_TraceHillEast;
    gameAircraft[0].power = 1.f;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(-8.f, 0.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(29.f, 0.f, 1.5f);
    p->runway = MakeVec3(1.f, 0.f, 0.f);
    p->flying = true;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    // still climbing out, turned from the hill
    ck_assert(!p->departed);
    ck_assert_float_gt(fabsf(p->direction.y), .2f);

    // low down, it does not bank for the hill, which would put a wingtip into the ground
    clients[0].entity->s.origin.z = 3.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_float_lt(fabsf(p->direction.y), .01f);
  }
END_TEST

/**
 * @brief A bot flying low turns away from a hill ahead that rises faster than it climbs as soon as it is
 * below its clearance, while it still has room to turn gently.
 */
START_TEST(bot_turns_early_from_a_hill)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t index = Pm_AircraftIndex("gotha-g5");
    ck_assert_int_ge(index, 0);

    // below its clearance, but more than half way up to it, flying toward the hill
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], index, MakeVec3(0.f, 0.f, 100.f));
    gi.Trace = Test_TraceHillEast;
    gameAircraft[0].power = 1.f;
    clients[0].angles = clients[0].ps.pmState.viewAngles = Vec3_Zero();
    clients[0].ps.pmState.velocity = MakeVec3(30.f, 0.f, 0.f);
    p->flying = true;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_float_gt(fabsf(p->direction.y), .2f);
  }
END_TEST

/**
 * @brief The bots of a field take off along runways alike in a gusty wind: each turns into the level's
 * mean wind, and not into the gust where it stands, which turned their runs into each other.
 */
START_TEST(bots_of_a_field_take_off_alike)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1.f));
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 186.f, 0.f);
    clients[0].ps.pmState.flags |= PMF_ON_GROUND;
    gameAircraft[0].power = 1.f;
    gi.Trace = Test_TraceGround;

    Pm_SetWind(&(PMoveWind) { .speed = 4.f, .angle = 0.f, .gust = 2.f, .turbulence = 1.2f });
    Pm_SetWindTime(0);

    // each place on the field has its own gust
    testGusts = true;
    Vec3 runway = Vec3_Zero();
    for (int32_t i = 0; i < 8; i++) {
      clients[0].entity->s.origin = MakeVec3(i * 37.f, i * 53.f, 1.f);
      p->runway = Vec3_Zero();

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

      ck_assert_float_gt(Vec3_Length(p->runway), .9f);
      if (i == 0) {
        runway = p->runway;
      }
      ck_assert_float_lt(Vec3_Distance(p->runway, runway), .001f);
    }

    testGusts = false;
    Pm_SetWind(NULL);
  }
END_TEST

/**
 * @brief A bot with only its guns strafes a field gun in passes: it runs in low and throttled back until the gun
 * lies at its angle of dive below it, dives on it, pulls out close to it, and flies out before it comes round.
 */
START_TEST(bot_strafes_a_field_gun_in_passes)
  {
    Test_SpawnGun("{ \"classname\" \"func_artillery_team1\" }", G_func_artillery, &gameTeamList[TEAM_RED]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 150.f));
    p->flying = p->departed = true;
    clients[0].inventory[AMMO_BULLETS] = 100;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    // far out, it runs in at its height, throttled back
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_ptr_eq(p->target, &pieceEntity);
    ck_assert(!p->diving);
    ck_assert_float_lt(p->direction.x, -.9f);

    // within the distance that it flies out to, it throttles back
    clients[0].entity->s.origin = MakeVec3(750.f, 0.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert_float_lt(p->throttle, .5f);

    // the gun at its angle of dive below it, but far off its nose, it turns for it rather than dive
    clients[0].entity->s.origin = MakeVec3(600.f, 0.f, 150.f);
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(0.f, 40.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert(!p->away);
    ck_assert_float_lt(p->direction.x, -.9f);

    // with the gun at its angle of dive below it, and near its nose, it dives on it, its guns on it, shallow
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(p->diving);
    ck_assert(p->aiming);
    ck_assert_float_lt(p->direction.z, -.15f);
    ck_assert_float_gt(p->direction.z, -.35f);
    ck_assert_float_lt(p->throttle, .5f);

    // close to it, it pulls out
    clients[0].entity->s.origin = MakeVec3(100.f, 0.f, 25.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(p->away);
    ck_assert(!p->diving);

    // past it, it flies on
    clients[0].entity->s.origin = MakeVec3(-500.f, 0.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(p->away);
    ck_assert_float_lt(p->direction.x, -.9f);

    // and far enough out, it comes round
    clients[0].entity->s.origin = MakeVec3(-1100.f, 0.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(!p->away);

    // too high above the gun to dive at it, it flies out, to come in lower
    clients[0].entity->s.origin = MakeVec3(-300.f, 0.f, 250.f);
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 0.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(p->away);
    ck_assert(!p->diving);
    ck_assert_float_gt(p->direction.x, .9f);

    // and on, past where a level pass would turn back, until a dive from its height can reach the gun
    clients[0].entity->s.origin = MakeVec3(900.f, 0.f, 250.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(p->away);
    ck_assert_float_gt(p->direction.x, .9f);

    // far enough out for its height, it comes round
    clients[0].entity->s.origin = MakeVec3(2400.f, 0.f, 500.f);
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(!p->away);
    ck_assert(!p->diving);

    // far out above its dive, it does not dive yet: so long a dive would carry it past its speed
    clients[0].entity->s.origin = MakeVec3(2000.f, 0.f, 500.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert(!p->away);

    // near, but steeply above the gun, it flies out again
    clients[0].entity->s.origin = MakeVec3(900.f, 0.f, 400.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert(p->away);

    // and near, at its angle of dive, it dives on it
    p->away = false;
    clients[0].entity->s.origin = MakeVec3(900.f, 0.f, 250.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(p->diving);
    ck_assert_float_lt(p->direction.z, -.15f);
  }
END_TEST

/**
 * @brief A bot holds the gun that it strikes while it may strike it, though another comes nearer, as the other gun
 * of its battery does as it flies past; and with that gun destroyed, it strikes the other.
 */
START_TEST(bot_holds_the_gun_that_it_strikes)
  {
    Test_SpawnGun("{ \"classname\" \"func_artillery_team1\" }", G_func_artillery, &gameTeamList[TEAM_RED]);

    static GameEntity other;
    other = pieceEntity;
    other.s.origin = MakeVec3(0.f, 200.f, 0.f);
    other.absBounds = MakeBox3(other.s.origin, other.s.origin);
    gameGroundGuns[1] = gameGroundGuns[0];
    gameGroundGuns[1].ent = &other;
    gameNumGroundGuns = 2;

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 50.f, 150.f));
    p->flying = p->departed = true;
    clients[0].inventory[AMMO_BULLETS] = 100;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->strike, 1);

    clients[0].entity->s.origin = MakeVec3(1500.f, 150.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->strike, 1);
    ck_assert_ptr_eq(p->target, &pieceEntity);

    gameGroundGuns[0].destroyed = true;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->strike, 2);
    ck_assert_ptr_eq(p->target, &other);

    // on its way home, it strikes none
    p->landing = G_AI_LANDING_CIRCLE;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->strike, 0);
    ck_assert_ptr_null(p->target);
  }
END_TEST

/**
 * @brief A bot strafes an enemy's aircraft on the ground that it comes upon, once its pilot has had a
 * minute to get away and it stands, or it has fired: not one that has just spawned, or that rolls, and not
 * where three of its team already do. A player who is still loading the map has no aircraft to strafe.
 */
START_TEST(bot_strafes_an_aircraft_on_the_ground)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_CloudBot(1, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1.f));
    clients[1].ps.pmState.flags = PMF_ON_GROUND;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(900.f, 0.f, 250.f));
    p->flying = p->departed = true;
    clients[0].inventory[AMMO_BULLETS] = 100;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    // a player who is loading the map is connected, and has no entity yet
    clients[4].inUse = true;
    clients[4].entity = NULL;

    // it has just spawned, and is let alone
    gameLevel.time = 30000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_null(p->target);

    // it rolls, and is let alone, however long ago it spawned
    clients[1].ps.pmState.velocity = MakeVec3(10.f, 0.f, 0.f);
    gameLevel.time = 90000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_null(p->target);

    // it has fired, and is not
    gameAircraft[1].fireTime = 89000;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, &entities[1]);

    // it stands, having spawned long ago, and the bot dives on it
    p->target = NULL;
    gameAircraft[1].fireTime = 0;
    clients[1].ps.pmState.velocity = Vec3_Zero();
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, &entities[1]);
    ck_assert(p->diving);
    ck_assert_float_lt(p->direction.z, -.15f);

    // turned for home in mid-dive, it gives the aircraft up, and its dive
    p->landing = G_AI_LANDING_CIRCLE;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_null(p->target);
    ck_assert(!p->diving);
    p->landing = G_AI_LANDING_NONE;

    // as does a wingman on its way home, whose leader strafes it
    Test_FlightBot(2, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(950.f, 0.f, 260.f));
    gamePilots[2].target = &entities[1];
    p->leader = &clients[2];
    p->landing = G_AI_LANDING_CIRCLE;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_null(p->target);
    ck_assert(!p->diving);
    p->landing = G_AI_LANDING_NONE;
    p->leader = NULL;
    clients[2].inUse = false;
    gamePilots[2].target = NULL;

    // once it is off the ground, it is fought as any enemy in the air
    clients[1].ps.pmState.flags = 0;
    clients[1].entity->s.origin = MakeVec3(0.f, 0.f, 200.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, &entities[1]);
    ck_assert(!p->diving);

    // and three of its team on that field are enough
    clients[4].entity = &entities[4];
    clients[1].ps.pmState.flags = PMF_ON_GROUND;
    clients[1].entity->s.origin = MakeVec3(0.f, 0.f, 1.f);
    for (int32_t i = 2; i < 5; i++) {
      Test_FlightBot(i, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(-6000.f, i * 1000.f, 1000.f))->target = &entities[1];
    }
    p->target = NULL;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_null(p->target);
  }
END_TEST

/**
 * @brief A bot turns for home while it has the fuel to get there.
 */
START_TEST(bot_goes_home_low_on_fuel)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 1000.f));
    p->flying = p->departed = true;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    // with most of an hour in its tank, it goes on
    const PMoveAircraft *a = Pm_Aircraft(gameAircraft[0].index);
    const float burn = 10.f * a->powerplant->fuelBurn * a->power / 3600.f;
    clients[0].inventory[AMMO_FUEL] = (int32_t) (burn * 3000.f);
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_int_eq(p->landing, G_AI_LANDING_NONE);

    // with little more than it needs to get home, it turns for it
    clients[0].inventory[AMMO_FUEL] = (int32_t) (burn * 200.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
  }
END_TEST

/**
 * @brief A damaged bot turns for home however low over the ground it is, while it climbs away from it.
 */
START_TEST(bot_turns_home_when_low)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 60.f));
    gi.Trace = Test_TraceGround;
    p->flying = p->departed = true;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
    gameAircraft[0].engine = .42f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
    ck_assert_float_gt(p->direction.z, 0.f);
  }
END_TEST

/**
 * @brief Makes the bot of the client one that has flown from its start, heading west, its aircraft whole.
 */
static void Test_Heading(int32_t n, GameAiPilot *p) {

  p->flying = p->departed = true;
  clients[n].angles = clients[n].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
  clients[n].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
  gameAircraft[n].elevator = gameAircraft[n].ailerons = gameAircraft[n].rudder = 1.f;
}

/**
 * @brief A bot with a round left to its guns fights on; with none, it turns for home, and turns on no enemy at
 * its elbow.
 */
START_TEST(bot_goes_home_with_empty_guns)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t se5a = Pm_AircraftIndex("raf-se5a");
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], se5a, MakeVec3(1500.f, 0.f, 1000.f));
    Test_Heading(0, p);

    Test_Flier(1, &gameTeamList[TEAM_RED], MakeVec3(1300.f, 0.f, 1000.f), MakeVec3(-40.f, 0.f, 0.f));
    gameAircraft[1].index = se5a;
    clients[1].entity->health = 100;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    clients[0].inventory[AMMO_BULLETS] = 1;
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_int_eq(p->landing, G_AI_LANDING_NONE);
    ck_assert_ptr_eq(p->target, clients[1].entity);

    clients[0].inventory[AMMO_BULLETS] = 0;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
    ck_assert_ptr_null(p->target);
  }
END_TEST

/**
 * @brief A two-seater with no round left to its pilot goes home, though its gunner lives; a bomber, whose pilot
 * has no gun, is not sent home.
 */
START_TEST(bot_with_a_gunner_goes_home_with_empty_guns)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t strutter = Pm_AircraftIndex("sopwith-strutter");
    ck_assert_int_gt(Pm_Aircraft(strutter)->numGuns, 0);
    ck_assert_int_gt(Pm_Aircraft(strutter)->numMounts, 0);

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], strutter, MakeVec3(1500.f, 0.f, 1000.f));
    Test_Heading(0, p);
    clients[0].inventory[AMMO_BULLETS] = 0;
    gameAircraft[0].gunners[0].health = PM_GUNNER_HEALTH;

    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    GameAiPilot *bomber = Test_FlightBot(1, &gameTeamList[TEAM_BLUE], gotha, MakeVec3(1500.f, 2000.f, 1000.f));
    Test_Heading(1, bomber);
    ck_assert_int_eq(clients[1].inventory[AMMO_BULLETS], 0);

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    G_Ai_PrepareCommand_Aces(&clients[1], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
    ck_assert_int_eq(bomber->landing, G_AI_LANDING_NONE);
  }
END_TEST

/**
 * @brief A fighter with empty guns and bombs aboard flies to bomb an enemy's gun, as a bomber does, and goes
 * home once there is none to bomb.
 */
START_TEST(bot_with_empty_guns_bombs_before_it_goes_home)
  {
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Pm_AircraftIndex("raf-se5a"), MakeVec3(1500.f, 0.f, 500.f));
    Test_Heading(0, p);
    clients[0].inventory[AMMO_BULLETS] = 0;
    clients[0].inventory[AMMO_BOMBS] = 4;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->landing, G_AI_LANDING_NONE);
    ck_assert_int_eq(p->strike, 1);
    ck_assert_ptr_eq(p->target, &pieceEntity);

    gameNumGroundGuns = 0;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
  }
END_TEST

/**
 * @brief A fighter bot with bombs aboard that an enemy attacks, by hitting it or by firing from its tail, lets
 * them go; it holds them over its own side of the lines, and near the ground; and a two-seater keeps its own.
 */
START_TEST(bot_drops_its_bombs_when_attacked)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;
    gi.LoadFile = Test_LoadGround;
    gi.FreeFile = Test_FreeGround;
    Str_Copy(gameLevel.name, "test", sizeof(gameLevel.name));

    // the west is team 1's, and the east team 2's
    for (int32_t row = 0; row < 512; row++) {
      for (int32_t col = 0; col < 512; col++) {
        testGround[row * 512 + col] = col < 256 ? 1 : 2;
      }
    }

    const struct {
      const char *aircraft;
      float x, z;
      bool hit, tail, drops;
    } cases[] = {
      { "raf-se5a", 3000.f, 1000.f, false, false, false },
      { "raf-se5a", 3000.f, 1000.f, true, false, true },
      { "raf-se5a", 3000.f, 1000.f, false, true, true },
      { "raf-se5a", -3000.f, 1000.f, true, false, false },
      { "raf-se5a", 3000.f, 30.f, true, false, false },
      { "sopwith-strutter", 3000.f, 1000.f, true, false, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Pm_AircraftIndex(cases[c].aircraft),
                                      MakeVec3(cases[c].x, 0.f, cases[c].z));
      memset(p, 0, sizeof(*p));
      Test_Heading(0, p);
      gi.Trace = Test_TraceGround;
      clients[0].inventory[AMMO_BOMBS] = 4;
      clients[0].buttons = 0;
      memset(gameAircraft[0].damage, 0, sizeof(gameAircraft[0].damage));
      gameAircraft[0].damage[1] = cases[c].hit ? 10.f : 0.f;

      gameLevel.time = 10000 + (uint32_t) c * 1000;

      // behind it, as it flies west, with its nose on it, and firing, so that its tracers tell of it
      if (cases[c].tail) {
        Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(cases[c].x + 100.f, 0.f, cases[c].z), MakeVec3(-40.f, 0.f, 0.f));
        clients[1].angles = clients[1].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
        gameAircraft[1].index = Pm_AircraftIndex("fokker-d7");
        gameAircraft[1].fireTime = gameLevel.time;
      }

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

      ck_assert_msg(!!(cmd.buttons & BUTTON_ATTACK3) == cases[c].drops, "case %d: buttons %d", (int32_t) c, cmd.buttons);

      if (cases[c].tail) {
        clients[1].inUse = false;
      }
    }

    clients[0].ai = NULL;
  }
END_TEST

/**
 * @brief A bot on its way home is in no flight and hunts nothing, however often it decides, and no teammate
 * counts on it: a damaged wingman does not go on holding a place in its flight, or one of the two that may hunt
 * a balloon.
 */
START_TEST(bot_going_home_leads_follows_and_answers_nothing)
  {
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const Vec3 start = Vec3_Add(balloonEntity.s.origin, MakeVec3(-5000.f, 0.f, 0.f));
    const int32_t fighter = Test_ArmedAircraft();

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, start);
    GameAiPilot *leader = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, Vec3_Add(start, MakeVec3(100.f, 100.f, 0.f)));

    for (int32_t i = 0; i < 2; i++) {
      gamePilots[i].flying = gamePilots[i].departed = true;
      clients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    // the balloon is too far to be seen, and no flare lights it
    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    // its engine is hit, and it was flying on the other, and hunting
    gameAircraft[0].engine = .42f;
    p->leader = &clients[1];
    p->hunt = 1;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;

    for (int32_t i = 0; i < 3; i++) {
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
      G_Ai_PrepareCommand_Aces(&clients[1], &cmd);

      ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
      ck_assert_ptr_null(p->leader);
      ck_assert_int_eq(p->hunt, 0);
      ck_assert_int_eq(p->patrol, 0);
      ck_assert_int_eq(p->escort, 0);
      ck_assert_int_eq(p->defend, 0);
      ck_assert_int_eq(p->strike, 0);

      // and the whole one hunts, flying on no one that goes home
      ck_assert_ptr_null(leader->leader);
      ck_assert_int_eq(leader->hunt, 1);

      gameLevel.time += 1000;
    }
  }
END_TEST

/**
 * @brief No more than two living bots hunt a balloon, and those that defend one already answer for it before
 * one that is a little nearer.
 */
START_TEST(bots_share_out_the_balloons)
  {
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    // the balloon is too far to be seen, and no flare lights it
    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const Vec3 start = Vec3_Add(balloonEntity.s.origin, MakeVec3(-5000.f, 0.f, 0.f));
    const int32_t fighter = Test_ArmedAircraft();

    for (int32_t i = 1; i < 3; i++) {
      Test_FlightBot(i, &gameTeamList[TEAM_RED], fighter, Vec3_Add(start, MakeVec3(0.f, 500.f * i, 0.f)))->hunt = 1;
    }

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, start);
    p->flying = p->departed = true;
    clients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->hunt, 0);

    // the two are shot down, and keep no place in the hunt while they wait to fly again
    for (int32_t i = 1; i < 3; i++) {
      clients[i].entity->dead = true;
      G_Ai_PrepareCommand_Aces(&clients[i], &cmd);
    }

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->hunt, 1);

    for (int32_t i = 1; i < 3; i++) {
      clients[i].entity->dead = false;
    }

    // its own balloon, which an enemy has damaged, and which two others farther from it already defend
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team1\" \"height\" \"1500\" }", &gameTeamList[TEAM_RED]);
    gameBalloons[0].damage[3] = 10.f;
    Test_FlightBot(3, &gameTeamList[TEAM_BLUE], fighter, Vec3_Add(balloonEntity.s.origin, MakeVec3(300.f, 0.f, 0.f)));

    for (int32_t i = 0; i < 3; i++) {
      clients[i].entity->s.origin = Vec3_Add(balloonEntity.s.origin, MakeVec3(i ? -2000.f : -1500.f, 300.f * i, 0.f));
      gamePilots[i].defend = i ? 1 : 0;
      gamePilots[i].hunt = 0;
    }

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->defend, 0);

    // and with them gone, it answers
    gamePilots[1].defend = gamePilots[2].defend = 0;
    clients[1].entity->s.origin = clients[2].entity->s.origin = Vec3_Add(balloonEntity.s.origin, MakeVec3(-3900.f, 2000.f, 0.f));
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->defend, 1);
  }
END_TEST

static const Entity wideChartBounds = { .string = "-30000 -30000 30000 30000" };

static const Entity *Test_WideChartBounds(const Entity *entity, const char *key) {
  return strcmp(key, "chart_bounds") ? &noKeys : &wideChartBounds;
}

/**
 * @brief A new level forgets the last one's edge: a bot near it turns for the middle, and in a wider level of
 * the same name it flies on.
 */
START_TEST(bot_forgets_the_last_level_edge)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(-7700.f, -1000.f, 1000.f));
    p->flying = p->departed = true;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
    p->waypoint = MakeVec3(-20000.f, -1000.f, 0.f);

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_float_gt(p->direction.x, -.99f);

    gi.EntityValue = Test_WideChartBounds;
    G_Ai_ClearLevel();

    p->direction = MakeVec3(-1.f, 0.f, 0.f);
    p->waypoint = MakeVec3(-20000.f, -1000.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_float_lt(p->direction.x, -.99f);
  }
END_TEST

/**
 * @brief A bot low over the ground holds its bank to what its aircraft turns at without sinking, a heavy
 * bomber gently; high above it, it banks as it likes.
 */
START_TEST(bot_banks_gently_near_the_ground)
  {
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;

    for (int32_t i = 0; i < 2; i++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(0.f, 0.f, i ? 1000.f : 60.f));
      gi.Trace = Test_TraceGround;
      clients[0].ai = &ai;
      clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
      clients[0].ps.pmState.velocity = MakeVec3(-30.f, 0.f, 0.f);
      p->departed = true;

      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

      if (i) {
        // high above it, it banks as its crew does, which a bomber's is gently, and no more than that
        ck_assert_float_eq_tol(p->bankLimit, Radians(30.f), 1e-5f);
      } else {
        ck_assert_float_gt(p->bankLimit, 0.f);
        ck_assert_float_lt(p->bankLimit, Radians(45.f));
      }
    }
  }
END_TEST

/**
 * @brief A trace that meets a hill ahead of a bot, high above open ground: it hits whatever goes forward along x
 * from where it starts, and nothing that goes down.
 */
static CollisionTrace Test_TraceHillAhead(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {
  return (CollisionTrace) { .fraction = end.x > start.x + 10.f ? .5f : 1.f, .end = end };
}

/**
 * @brief The pilot of an aircraft with a crew banks it no further than its crew's limit, which is less the
 * more of them there are, and wider as it turns from an enemy on its tail or the ground; a scout's pilot is
 * not limited, nor is a heavy fighter's, which a bot flies as one, and the key is all that tells it from the
 * two-seater that is not.
 */
START_TEST(bot_banks_a_crew_gently)
  {
    const int32_t scout = Pm_AircraftIndex("sopwith-camel");
    const int32_t twoSeater = Pm_AircraftIndex("albatros-c3");
    const int32_t bomber = Pm_AircraftIndex("gotha-g5");
    ck_assert_int_ge(scout, 0);
    ck_assert_int_ge(twoSeater, 0);
    ck_assert_int_ge(bomber, 0);

    PMoveAircraft *heavy = (PMoveAircraft *) Pm_Aircraft(twoSeater);
    const bool kept = heavy->heavyFighter;

    const struct {
      const char *name;
      int32_t aircraft;
      bool heavyFighter;
      float height, enemyX;
      float bank;
      bool urgent, clearing, hill;
    } cases[] = {
      { "a scout", scout, false, 1500.f, 0.f, 0.f, false, false, false },
      { "a scout with an enemy on its tail", scout, false, 1500.f, -100.f, 0.f, false, false, false },
      { "a two-seater", twoSeater, false, 1500.f, 0.f, 45.f, false, false, false },
      { "a two-seater with an enemy on its tail", twoSeater, false, 1500.f, -100.f, 60.f, false, false, false },
      { "a two-seater with an enemy ahead of it", twoSeater, false, 1500.f, 100.f, 45.f, false, false, false },
      { "a heavy fighter", twoSeater, true, 1500.f, 0.f, 0.f, false, false, false },
      { "a heavy fighter with an enemy on its tail", twoSeater, true, 1500.f, -100.f, 0.f, false, false, false },
      { "a bomber", bomber, false, 1500.f, 0.f, 30.f, false, false, false },
      { "a bomber with an enemy on its tail", bomber, false, 1500.f, -100.f, 45.f, false, false, false },
      { "a two-seater turning from the ground", twoSeater, false, 100.f, 0.f, 90.f, false, true, false },
      { "a two-seater turning from a hill ahead", twoSeater, false, 1200.f, 0.f, 0.f, false, true, true },
      { "a bomber turning from a hill ahead", bomber, false, 1200.f, 0.f, 0.f, false, true, true },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      heavy->heavyFighter = cases[c].heavyFighter;

      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], cases[c].aircraft, MakeVec3(0.f, 0.f, cases[c].height));
      const int32_t armed = Test_ArmedAircraft();
      if (cases[c].enemyX) {
        Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(cases[c].enemyX, 10.f, cases[c].height));
        clients[1].ps.pmState.viewAngles = MakeVec3(0.f, cases[c].enemyX < 0.f ? 0.f : 180.f, 0.f);
      } else {
        Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(50000.f, 50000.f, 1500.f));
      }
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_NoKey;
      gi.Bsp = Test_NoBsp;
      gi.Trace = cases[c].hill ? Test_TraceHillAhead : cases[c].height < 1000.f ? Test_TraceGround : Test_OpenTrace;
      clients[0].ps.pmState.velocity = MakeVec3(60.f, 0.f, 0.f);

      GameAi bot = { .personality = { .skill = .9f } };
      clients[0].ai = &bot;
      clients[0].inventory[AMMO_BULLETS] = INT16_MAX;
      gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

      // its gunners are alive, and watch its tail
      for (int32_t i = 0; i < Pm_Aircraft(cases[c].aircraft)->numMounts; i++) {
        gameAircraft[0].gunners[i].health = 100.f;
      }

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time = 5000;
      p->nextDecision = 0;
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
      clients[0].ai = NULL;

      ck_assert_msg(p->urgent == cases[c].urgent, "%s: urgent is %d", cases[c].name, p->urgent);
      ck_assert_msg(p->clearing == cases[c].clearing, "%s: clearing is %d", cases[c].name, p->clearing);

      // near the ground, the ground's limit may be the lesser
      if (cases[c].bank == 0.f) {
        ck_assert_msg(p->bankLimit == 0.f, "%s: banks to %g degrees", cases[c].name, Degrees(p->bankLimit));
      } else if (cases[c].height < 1000.f) {
        ck_assert_msg(p->bankLimit > 0.f && p->bankLimit <= Radians(cases[c].bank) + 1e-5f,
                      "%s: banks to %g degrees", cases[c].name, Degrees(p->bankLimit));
      } else {
        ck_assert_msg(fabsf(p->bankLimit - Radians(cases[c].bank)) < 1e-5f, "%s: banks to %g degrees, not %g",
                      cases[c].name, Degrees(p->bankLimit), cases[c].bank);
      }
    }

    heavy->heavyFighter = kept;
  }
END_TEST

/**
 * @brief Readies the client's bot to fly the aircraft over flat ground at z = 0, from `origin`, along +y at
 * `speed`, with its engine, its controls and its airframe whole, and nothing on its mind.
 */
static GameAiPilot *Test_LandingBot(int32_t aircraft, const Vec3 origin, float speed) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft);
  static GameAi ai;

  memset(&gamePilots[0], 0, sizeof(gamePilots[0]));
  GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], aircraft, origin);
  p->flying = p->departed = true;

  GameClient *cl = &clients[0];
  cl->ai = &ai;
  cl->inventory[AMMO_FUEL] = 1000;
  cl->entity->dead = false;
  cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
  cl->ps.pmState.params.gravity = PM_GRAVITY;
  cl->ps.pmState.params.bounds = a->bounds;
  cl->angles = cl->ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
  cl->ps.pmState.velocity = MakeVec3(0.f, speed, 0.f);

  gameAircraft[0] = (GameAircraftState) {
    .index = aircraft,
    .rpm = a->rpm,
    .temperature = .5f * (a->temperatureMin + a->temperatureMax),
    .engine = 1.f,
    .power = 1.f,
    .elevator = 1.f,
    .ailerons = 1.f,
    .rudder = 1.f,
    .airframe = 1.f,
    .magnetos = true,
  };

  return p;
}

/**
 * @brief Flies the client's bot over flat ground, a command a frame, as the server moves it, until it is down
 * and still, or has crashed, or ten minutes have gone.
 * @return True if it is down and whole.
 */
static bool Test_BotComesDown(const PMoveAircraft *a) {

  GameClient *cl = &clients[0];

  gi.Trace = Test_TraceGround;
  gi.PointContents = Test_PointContents;
  gi.BoxContents = Test_BoxContents;
  Test_Flood(-FLT_MAX);

  G_WriteAircraftStats(cl);
  cl->ps.stats[STAT_HEALTH] = cl->entity->health;
  gameLevel.time = 10000;

  for (int32_t i = 0; i < 900 * 1000 / QUETOO_TICK_MILLIS; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(cl, &cmd);

    PMove pm = {
      .s = cl->ps.pmState,
      .cmd = cmd,
      .stats = cl->ps.stats,
      .bounds = a->bounds,
      .Trace = Test_TraceFloor,
      .PointContents = Test_PointContents,
      .BoxContents = Test_BoxContents,
    };
    pm.s.origin = cl->entity->s.origin;

    Pm_SetWindTime(gameLevel.time);
    Pm_Move(&pm);

    cl->ps.pmState = pm.s;
    cl->entity->s.origin = pm.s.origin;
    cl->entity->s.angles = pm.s.viewAngles;
    cl->entity->velocity = pm.s.velocity;

    if (pm.s.flags & PMF_CRASHED) {
      return false;
    }
    if ((pm.s.flags & PMF_ON_GROUND) && Vec3_Length(pm.s.velocity) < 3.f) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Every aeroplane whose engine stops at 300 m over flat ground comes down on it whole.
 */
START_TEST(bot_comes_down_whole_with_a_dead_engine)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      Test_LandingBot(i, MakeVec3(0.f, -6000.f, 300.f), Pm_ClimbSpeed(a, 300.f));
      gameAircraft[0].engine = gameAircraft[0].power = 0.f;

      ck_assert_msg(Test_BotComesDown(a), "%s did not come down whole", a->name);
    }
  }
END_TEST

/**
 * @brief Every aeroplane with its elevator half shot away, on its final, lands whole.
 */
START_TEST(bot_lands_with_a_damaged_elevator)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      GameAiPilot *p = Test_LandingBot(i, MakeVec3(0.f, -1200.f, 105.f), 1.35f * a->stallSpeed);
      gameAircraft[0].elevator = .4f;

      p->landing = G_AI_LANDING_FINAL;
      p->approach = MakeVec3(0.f, 1.f, 0.f);
      p->touchdown = Vec3_Zero();

      ck_assert_msg(Test_BotComesDown(a), "%s did not land whole", a->name);
    }
  }
END_TEST

/**
 * @brief Flat ground, and a hangar in the way of a run over it toward the west.
 */
static CollisionTrace Test_TraceHangarWest(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = Test_TraceGround(start, end, bounds, skip, contents);

  if (start.z == end.z && end.x < start.x) {
    tr.fraction = .5f;
    tr.end = Vec3_Mix(start, end, tr.fraction);
  }

  return tr;
}

/**
 * @brief With no wind, a bot lands from the side it comes on, unless its final would then start off the map, as
 * from that side of a field near the edge, or a hangar would stand in the way of its roll out: it lands the other way.
 */
START_TEST(bot_lands_from_within_the_map)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameEntity field;
    field = (GameEntity) { .inUse = true };
    memset(gameAerodromes, 0, sizeof(gameAerodromes));
    gameAerodromes[0].entity = &field;
    gameNumAerodromes = 1;

    // in the middle of the map, and by its eastern edge, coming on each from the east
    const float middles[] = { 0.f, 6500.f };
    for (int32_t i = 0; i < 2; i++) {
      field.absBounds = MakeBox3(MakeVec3(middles[i] - 400.f, -100.f, 0.f), MakeVec3(middles[i] + 400.f, 100.f, 10.f));

      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(middles[i] + 700.f, 0.f, 800.f));
      memset(p, 0, sizeof(*p));
      gi.Trace = Test_TraceGround;

      ck_assert(G_Ai_LandHome(&clients[0]));
      ck_assert_float_eq(p->approach.x, i ? 1.f : -1.f);
      ck_assert_float_gt((p->touchdown.x - middles[i]) * p->approach.x, -400.f);
    }

    // coming from the east again, but with a hangar at the western end
    field.absBounds = MakeBox3(MakeVec3(-400.f, -100.f, 0.f), MakeVec3(400.f, 100.f, 10.f));
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(700.f, 0.f, 800.f));
    memset(p, 0, sizeof(*p));
    gi.Trace = Test_TraceHangarWest;

    ck_assert(G_Ai_LandHome(&clients[0]));
    ck_assert_float_eq(p->approach.x, 1.f);

    clients[0].ai = NULL;
  }
END_TEST

/**
 * @brief The height of the ground that `Test_TraceTerrain` traces.
 */
static float (*testTerrain)(float x, float y);

/**
 * @brief The ground at the heights of `testTerrain`: a trace stops near where it goes beneath it.
 */
static CollisionTrace Test_TraceTerrain(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  for (int32_t i = 0; i <= 8000; i++) {
    const Vec3 point = Vec3_Mix(start, end, i / 8000.f);
    if (point.z < testTerrain(point.x, point.y)) {
      tr.startSolid = i == 0;
      tr.fraction = i / 8000.f;
      tr.end = point;
      break;
    }
  }

  return tr;
}

/**
 * @brief A hill in the way of a final from the east, and another from the west too, about the first field.
 */
static float Test_HillEast(float x, float y) {
  return x > 600.f && x < 1500.f && y < 1000.f ? 200.f : 0.f;
}

static float Test_HillsBoth(float x, float y) {
  return fabsf(x) > 600.f && fabsf(x) < 1500.f && y < 1000.f ? 200.f : 0.f;
}

/**
 * @brief A hill in the way of a final from the east, and a shed at the east end of the first field, where a
 * landing from the west would roll into it.
 */
static float Test_HillAndShed(float x, float y) {
  return x > 330.f && x < 390.f && y < 1000.f ? 30.f : Test_HillEast(x, y);
}

/**
 * @brief The east end of the first field standing a little above the rest, as a sloping field does, which a
 * glide from the east meets as it flares.
 */
static float Test_RisingEnd(float x, float y) {
  return x > 340.f && x < 600.f && y < 1000.f ? 10.f : 0.f;
}

/**
 * @brief Ground that stands too high to come down to a final 1.8 km out, but not one 2.4 km out.
 */
static float Test_Highlands(float x, float y) {
  return fabsf(x) > 1500.f ? 80.f : 0.f;
}

/**
 * @brief A bot lands at a field from where its final is clear of the ground: from the other end of its runway,
 * or at another field, rather than into a hill; further out, where the ground stands high; and where no field
 * has a clear one, at the nearest all the same. It does not turn about to roll out into a shed.
 */
START_TEST(bot_keeps_its_final_clear_of_the_ground)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameEntity fields[2];
    fields[0] = (GameEntity) { .inUse = true, .absBounds = MakeBox3(MakeVec3(-400.f, -100.f, 0.f), MakeVec3(400.f, 100.f, 10.f)) };
    fields[1] = (GameEntity) { .inUse = true, .absBounds = MakeBox3(MakeVec3(-400.f, 2900.f, 0.f), MakeVec3(400.f, 3100.f, 10.f)) };
    memset(gameAerodromes, 0, sizeof(gameAerodromes));
    gameAerodromes[0].entity = &fields[0];
    gameAerodromes[1].entity = &fields[1];

    // it comes from the east, and would land from there; with each, how many fields there are, the field it
    // takes, the heading of its approach, and how far out its final starts
    static const struct {
      float (*terrain)(float x, float y);
      int32_t numFields, field;
      float heading, range;
    } cases[] = {
      { Test_HillEast, 2, 0, 1.f, 1800.f },
      { Test_HillsBoth, 2, 1, -1.f, 1800.f },
      { Test_HillsBoth, 1, 0, -1.f, 1800.f },
      { Test_Highlands, 2, 0, -1.f, 2400.f },
      { Test_RisingEnd, 2, 0, -1.f, 1800.f },
      { Test_HillAndShed, 2, 1, -1.f, 1800.f },
      { Test_HillAndShed, 1, 0, -1.f, 1800.f },
    };

    for (size_t i = 0; i < lengthof(cases); i++) {
      gameNumAerodromes = cases[i].numFields;
      testTerrain = cases[i].terrain;

      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(700.f, 0.f, 800.f));
      memset(p, 0, sizeof(*p));
      gi.Trace = Test_TraceTerrain;

      ck_assert(G_Ai_LandHome(&clients[0]));
      ck_assert_float_eq_tol(p->touchdown.y, cases[i].field * 3000.f, 1.f);
      ck_assert_float_eq(p->approach.x, cases[i].heading);
      ck_assert_float_eq_tol(p->finalRange, cases[i].range, 1.f);
    }

    clients[0].ai = NULL;
  }
END_TEST

/**
 * @brief A bot sent home from high over its field turns out to its approach, comes down, and lands, whatever it
 * flies, the heavy bombers too.
 */
START_TEST(bot_lands_from_over_its_field)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      GameAiPilot *p = Test_LandingBot(i, MakeVec3(600.f, 0.f, 1200.f), 1.5f * a->stallSpeed);

      p->landing = G_AI_LANDING_JOIN;
      p->approach = MakeVec3(0.f, 1.f, 0.f);
      p->touchdown = Vec3_Zero();
      p->finalRange = 1800.f;

      ck_assert_msg(Test_BotComesDown(a), "%s did not land whole", a->name);
    }
  }
END_TEST

/**
 * @brief A bot that comes to its field from far out, and fast, slows before its final, and so stops on it, with
 * its rounds aboard, as one that goes home more often has them than not.
 */
START_TEST(bot_slows_before_its_final)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    // from far out and to one side, and from nearer, higher and faster still
    static const float starts[][4] = { { 900.f, -3500.f, 500.f, 2.f }, { 0.f, -2600.f, 600.f, 2.5f } };

    for (size_t s = 0; s < lengthof(starts); s++) {
      Test_ForEachAeroplane(i) {
        const PMoveAircraft *a = Pm_Aircraft(i);
        GameAiPilot *p = Test_LandingBot(i, MakeVec3(starts[s][0], starts[s][1], starts[s][2]),
                                         starts[s][3] * a->stallSpeed);

        p->landing = G_AI_LANDING_JOIN;
        p->approach = MakeVec3(0.f, 1.f, 0.f);
        p->touchdown = Vec3_Zero();
        p->finalRange = 1800.f;

        ck_assert_msg(Test_BotComesDown(a), "%s did not land whole", a->name);

        // a field is 750 m, and it touches down aiming well in along it
        const float past = Vec3_Dot(clients[0].entity->s.origin, p->approach);
        ck_assert_msg(past < 650.f, "%s stopped %.0f m past its aim point", a->name, past);
      }
    }
  }
END_TEST

/**
 * @brief A bot whose engine stops over flat ground glides down to land on it ahead, rather than flying on.
 */
START_TEST(bot_glides_down_with_a_dead_engine)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 300.f));
    gi.Trace = Test_TraceGround;
    clients[0].ai = &ai;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
    // at its climbing speed, faster than which it would hold its height a while to slow
    clients[0].ps.pmState.velocity = MakeVec3(0.f, Pm_ClimbSpeed(Pm_Aircraft(Test_ArmedAircraft()), 300.f), 0.f);
    gameAircraft[0].engine = 0.f;
    p->flying = p->departed = true;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert(p->forced);
    ck_assert_int_eq(p->landing, G_AI_LANDING_FINAL);
    ck_assert_float_gt(p->touchdown.y, 1000.f);
    ck_assert_float_lt(fabsf(p->touchdown.z), 2.f);
    ck_assert_float_lt(p->direction.z, 0.f);
  }
END_TEST

/**
 * @brief A bot whose engine is too weak to hold its aircraft up, with no field to glide to, puts down where it
 * can; one whose engine holds it up flies on.
 */
START_TEST(bot_puts_down_too_weak_to_stay_up)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;

    for (int32_t i = 0; i < 2; i++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(0.f, 0.f, 200.f));
      gi.Trace = Test_TraceGround;
      clients[0].ai = &ai;
      clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
      clients[0].ps.pmState.velocity = MakeVec3(0.f, Pm_ClimbSpeed(Pm_Aircraft(gotha), 200.f), 0.f);
      gameAircraft[0].engine = i ? 1.f : .45f;
      p->flying = p->departed = true;
      p->forced = false;
      p->landing = G_AI_LANDING_NONE;

      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

      ck_assert_int_eq(p->forced, i == 0);
    }
  }
END_TEST

/**
 * @brief A bot on its way home comes down below the deck as it nears its field, so as to turn onto its final,
 * rather than circle there too high to land.
 */
START_TEST(bot_comes_down_as_it_nears_home)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    // its final starts 1.8 km west of where it touches down, and it is a kilometre north of there, at the deck
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(-1800.f, 1000.f, 600.f));
    p->flying = p->departed = true;
    p->landing = G_AI_LANDING_JOIN;
    p->touchdown = Vec3_Zero();
    p->approach = MakeVec3(1.f, 0.f, 0.f);
    p->finalRange = 1800.f;
    gi.Trace = Test_TraceGround;
    clients[0].ps.pmState.origin = clients[0].entity->s.origin;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 270.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(0.f, -40.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_float_lt(p->direction.z, -.02f);
  }
END_TEST

/**
 * @brief A bot down with no fuel gives up its aircraft, as a pilot may, once it has sat a while with no enemy
 * near: no one is credited, and it counts no death.
 */
START_TEST(bot_gives_up_a_stranded_aircraft)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;
    gi.LinkEntity = Test_LinkEntity;
    gi.BroadcastPrint = Test_BroadcastPrint;

    Test_CloudBot(1, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(300.f, 0.f, 200.f));

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1.f));
    p->flying = p->departed = true;
    clients[0].ps.pmState.flags = PMF_ON_GROUND;
    clients[0].inventory[AMMO_FUEL] = 0;
    clients[0].persistent.deaths = 0;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    // with an enemy near, it sits, however long
    for (gameLevel.time = 10000; gameLevel.time <= 60000; gameLevel.time += 5000) {
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
      ck_assert(!G_IsBetweenFlights(&clients[0]));
    }

    // with none, after a while, it gives it up
    clients[1].entity->s.origin = MakeVec3(5000.f, 0.f, 200.f);
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert(!G_IsBetweenFlights(&clients[0]));

    gameLevel.time += 31000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert(G_IsBetweenFlights(&clients[0]));
    ck_assert_int_eq(clients[0].persistent.deaths, 0);
  }
END_TEST

/**
 * @brief A bot bombs the enemy's machine guns with bombs aboard, a fighter and a bomber alike, and never
 * strafes them: with its bombs gone, it leaves them.
 */
START_TEST(bot_bombs_a_nest_and_never_strafes_it)
  {
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 300.f));
    p->flying = p->departed = true;
    clients[0].inventory[AMMO_BULLETS] = 100;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->strike, 0);

    clients[0].inventory[AMMO_BOMBS] = 4;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->strike, 1);
    ck_assert_ptr_eq(p->target, &pieceEntity);

    clients[0].inventory[AMMO_BOMBS] = 0;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_int_eq(p->strike, 0);
    ck_assert_ptr_null(p->target);

    // a bomber, whose pilot has no gun, finds it, too, though it is no battery
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    GameAiPilot *bomber = Test_FlightBot(1, &gameTeamList[TEAM_BLUE], gotha, MakeVec3(1500.f, 0.f, 500.f));
    bomber->flying = bomber->departed = true;
    clients[1].inventory[AMMO_BOMBS] = 6;
    clients[1].angles = clients[1].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[1].ps.pmState.velocity = MakeVec3(-30.f, 0.f, 0.f);
    gameAircraft[1].elevator = gameAircraft[1].ailerons = gameAircraft[1].rudder = 1.f;

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[1], &cmd);

    ck_assert_int_eq(bomber->strike, 1);
    ck_assert_ptr_eq(bomber->target, &pieceEntity);
  }
END_TEST

/**
 * @brief A bot comes to a balloon that hangs low within a machine gun nest's reach across the line between
 * them, rather than over the nest; to one that hangs above the nest's reach, it flies straight.
 */
START_TEST(bot_comes_to_a_low_balloon_clear_of_a_nest)
  {
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"150\" }", &gameTeamList[TEAM_BLUE]);
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team2\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const Vec3 balloon = balloonEntity.s.origin;
    pieceEntity.s.origin = MakeVec3(balloon.x + 300.f, balloon.y, 0.f);
    pieceEntity.absBounds = MakeBox3(pieceEntity.s.origin, pieceEntity.s.origin);

    // from beyond the nest, and a little to one side of the line, it flies for that side
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(),
                                    Vec3_Add(balloon, MakeVec3(1000.f, 100.f, 100.f)));
    p->flying = p->departed = true;
    clients[0].angles = clients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_ptr_eq(p->target, &balloonEntity);
    ck_assert_float_gt(p->direction.y, .3f);

    // with the nest gone, it flies for the balloon
    gameGroundGuns[0].destroyed = true;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_float_lt(p->direction.x, -.9f);
  }
END_TEST

/**
 * @brief A bot keeps a balloon that is its target though it can not see it, as when it flies out from it
 * by night; an enemy that it sees takes it off the balloon, and so do the balloon's burning and a
 * distance that it could not see it from by day.
 */
START_TEST(bot_keeps_a_balloon_that_it_loses_sight_of)
  {
    GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t armed = Test_ArmedAircraft();
    const Vec3 balloon = balloonEntity.s.origin;
    const Vec3 origin = Vec3_Add(balloon, MakeVec3(0.f, -700.f, 0.f));
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, origin);
    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[0], p), &balloonEntity);

    // night falls, with no flares alight, and it sees no farther than 240 m: one that had not the balloon
    // has it no longer
    static Cvar noEntities;
    sv_maxEntities = &noEntities;
    light = 0.f;
    ck_assert_ptr_null(G_Ai_SelectTarget(&clients[0], p));
    p->target = &balloonEntity;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[0], p), &balloonEntity);

    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, Vec3_Add(origin, MakeVec3(150.f, 0.f, 0.f)));
    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[0], p), &entities[1]);
    gameAircraft[1].fire = true;

    clients[0].entity->s.origin = Vec3_Add(balloon, MakeVec3(0.f, -3500.f, 0.f));
    ck_assert_ptr_null(G_Ai_SelectTarget(&clients[0], p));
    clients[0].entity->s.origin = origin;

    b->state = G_BALLOON_BURNING;
    ck_assert_ptr_null(G_Ai_SelectTarget(&clients[0], p));
  }
END_TEST

/**
 * @brief A wingman far below its leader climbs toward it no more steeply than its aircraft holds its
 * speed, rather than pitching straight up at it, and stalling.
 */
START_TEST(bot_rejoins_within_its_climb)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t fighter = Test_ArmedAircraft();
    GameAiPilot *leader = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 2000.f));
    GameAiPilot *p = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-100.f, 60.f, 1000.f));
    leader->flying = leader->departed = p->flying = p->departed = true;
    clients[0].ps.pmState.velocity = clients[1].ps.pmState.velocity = MakeVec3(25.f, 0.f, 0.f);
    clients[1].ps.pmState.origin = clients[1].entity->s.origin;
    gameAircraft[1].elevator = gameAircraft[1].ailerons = gameAircraft[1].rudder = 1.f;
    gameAircraft[1].power = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[1], &cmd);

    const PMoveAircraft *a = Pm_Aircraft(fighter);
    const float speed = Pm_ClimbSpeed(a, 1000.f);
    const float limit = Pm_ClimbLimit(&clients[1].ps.pmState, Vec3_Zero(), speed, Pm_ClimbRate(a, 1000.f, speed, 1.f, 1.f));

    ck_assert_ptr_eq(p->leader, &clients[0]);
    ck_assert_float_le(p->direction.z, sinf(limit) + .001f);
  }
END_TEST

/**
 * @brief Flown past the most that its surfaces stand, through the air, an aircraft's controls flutter and tear,
 * which the ground speed of a tail wind does not. And a bot near that speed eases its engine.
 */
START_TEST(flutter_comes_of_airspeed)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t fighter = Test_ArmedAircraft();
    const PMoveAircraft *a = Pm_Aircraft(fighter);
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 1000.f));
    p->flying = p->departed = true;

    testGusts = true;
    Pm_SetWind(&(PMoveWind) { .speed = 20.f });
    const Vec3 origin = clients[0].entity->s.origin;
    const Vec3 wind = G_WindAt(origin);
    ck_assert_float_gt(Vec3_Length(wind), 5.f);
    const Vec3 downwind = Vec3_Normalize(wind);

    GameAircraftState *s = &gameAircraft[0];
    s->elevator = s->ailerons = s->rudder = 1.f;

    // faster over the ground than its limit, downwind, but not through the air
    clients[0].entity->velocity = Vec3_Fmaf(wind, a->vne - 2.f, downwind);
    ck_assert_float_gt(Vec3_Length(clients[0].entity->velocity), a->vne);
    G_RunAirframe(s, G_Airspeed(&clients[0]), 1.f);
    ck_assert_float_eq(s->elevator, 1.f);
    ck_assert_float_eq(s->ailerons, 1.f);
    ck_assert_float_eq(s->rudder, 1.f);

    clients[0].entity->velocity = Vec3_Fmaf(wind, a->vne + 5.f, downwind);
    G_RunAirframe(s, G_Airspeed(&clients[0]), 1.f);
    ck_assert_float_lt(s->elevator, 1.f);
    ck_assert_float_lt(s->ailerons, 1.f);
    ck_assert_float_lt(s->rudder, 1.f);

    // nor does the tail wind blow a fire out, but the dive does, given long enough
    s->fire = true;
    clients[0].entity->velocity = Vec3_Fmaf(wind, .8f * a->vne, downwind);
    ck_assert_float_gt(Vec3_Length(clients[0].entity->velocity), .85f * a->vne);
    G_RunFire(&clients[0], s, G_Airspeed(&clients[0]), 2.f);
    ck_assert(s->fire);

    clients[0].entity->velocity = Vec3_Fmaf(wind, .9f * a->vne, downwind);
    G_RunFire(&clients[0], s, G_Airspeed(&clients[0]), 2.f);
    ck_assert(!s->fire);
    ck_assert(!clients[0].entity->dead);
    s->engine = 1.f;
    s->burns = 0.f;

    clients[0].ps.pmState.velocity = Vec3_Fmaf(wind, .95f * a->vne, downwind);
    clients[0].ps.pmState.origin = origin;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_float_lt(Pm_Controls(&cmd).throttle, .3f);

    testGusts = false;
    Pm_SetWind(NULL);
  }
END_TEST

/**
 * @brief A wingman left far above its leader comes down to it no more steeply than it would after an
 * enemy, and near its never-exceed speed not at all, its throttle closed, and turning gently.
 */
START_TEST(bot_rejoins_within_its_dive)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t fighter = Test_ArmedAircraft();
    GameAiPilot *leader = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 1000.f));
    GameAiPilot *p = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-100.f, 60.f, 2500.f));
    leader->flying = leader->departed = p->flying = p->departed = true;
    clients[0].ps.pmState.velocity = clients[1].ps.pmState.velocity = MakeVec3(25.f, 0.f, 0.f);
    clients[1].ps.pmState.origin = clients[1].entity->s.origin;
    gameAircraft[1].elevator = gameAircraft[1].ailerons = gameAircraft[1].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&clients[1], &cmd);

    ck_assert_ptr_eq(p->leader, &clients[0]);
    ck_assert_float_lt(p->direction.z, -.5f);
    ck_assert_float_ge(p->direction.z, -.71f);

    // at that speed, and crossing its leader's heading
    clients[1].ps.pmState.velocity = MakeVec3(0.f, Pm_Aircraft(fighter)->vne, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[1], &cmd);

    ck_assert_float_ge(p->direction.z, -.01f);
    ck_assert_float_eq(p->throttle, 0.f);
    ck_assert_float_gt(p->direction.y / Vec2_Length(Vec3_XY(p->direction)), .96f);
  }
END_TEST

/**
 * @return A way that the aircraft's first gun bears on well within its arcs, the aircraft flying level
 * along x, so that its space is the world's.
 */
static Vec3 Test_GunnerDirection(const PMoveAircraft *a) {

  Vec3 dir = Vec3_Zero();
  bool found = false;
  for (int32_t yaw = 180; yaw < 540 && !found; yaw += 15) {
    for (int32_t pitch = -45; pitch <= 45 && !found; pitch += 15) {
      found = true;
      for (int32_t j = 0; j < 5 && found; j++) {
        const float dy = j == 1 ? 10.f : j == 2 ? -10.f : 0.f, dp = j == 3 ? 10.f : j == 4 ? -10.f : 0.f;
        Vec3 d;
        Vec3_Vectors(MakeVec3(pitch + dp, yaw + dy, 0.f), &d, NULL, NULL);
        found = Pm_MountBears(a, 0, d);
        if (j == 0) {
          dir = d;
        }
      }
    }
  }
  ck_assert(found);

  return dir;
}

/**
 * @brief A gunner with no enemy aircraft to engage fires on an enemy balloon that his gun bears on, in
 * range: one in the air, and not his own team's; and he leaves it for an enemy aircraft.
 */
START_TEST(gunner_engages_balloons_when_free) {

  gameLevel.teams = true;

  int32_t index = -1;
  for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->numMounts && a->mounts[0].gunType) {
      index = i;
    }
  }
  ck_assert_int_ge(index, 0);
  const PMoveAircraft *a = Pm_Aircraft(index);

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"misc_balloon\" \"height\" \"500\" }", &gameTeamList[TEAM_BLUE]);

  const Vec3 dir = Test_GunnerDirection(a);

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Fmaf(balloonEntity.s.origin, -200.f, dir), MakeVec3(40.f, 0.f, 0.f));
  gameAircraft[0].index = index;
  gameAircraft[0].gunners[0] = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = a->mounts[0].gunType->drum };
  const GameGunner *g = &gameAircraft[0].gunners[0];

  // he sees it, and takes a moment to react to it
  gameLevel.time = 10000;
  G_RunGunners(cl);
  ck_assert_ptr_eq(g->target, &balloonEntity);
  ck_assert_int_eq(g->burst.rounds, 0);

  // then, turned to face it, opens fire, and follows it through his burst
  for (int32_t i = 0; i < 2000 / QUETOO_TICK_MILLIS && !g->burst.rounds; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;
    G_RunGunners(cl);
  }
  ck_assert_int_gt(g->burst.rounds, 0);

  gameAircraft[0].gunners[0].nextFire = gameLevel.time + 1000;
  G_RunGunners(cl);
  ck_assert_int_gt(g->burst.rounds, 0);
  ck_assert_ptr_eq(g->target, &balloonEntity);

  // until it is alight
  b->state = G_BALLOON_BURNING;
  G_RunGunners(cl);
  ck_assert_int_eq(g->burst.rounds, 0);
  ck_assert_ptr_null(g->target);

  // his own team's he leaves be
  b->state = G_BALLOON_HANGING;
  b->team = &gameTeamList[TEAM_RED];
  gameAircraft[0].gunners[0].restTime = 0;
  G_RunGunners(cl);
  ck_assert_ptr_null(g->target);

  // and an enemy aircraft, though further off, comes first
  b->team = &gameTeamList[TEAM_BLUE];
  const GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Fmaf(cl->entity->s.origin, 300.f, dir), Vec3_Zero());
  gameAircraft[1].index = index;
  G_RunGunners(cl);
  ck_assert_ptr_eq(g->target, enemy->entity);
} END_TEST

/**
 * @brief A gunner fires only the way he faces: one who has reacted to his target, but faces the nose,
 * holds his fire until he has turned to it, at `PM_GUNNER_TURN`.
 */
START_TEST(gunner_faces_before_he_fires) {

  gameLevel.teams = true;

  int32_t index = -1;
  for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->numMounts && a->mounts[0].gunType && Pm_MountSeat(a, 0) != -1 &&
        a->seats[Pm_MountSeat(a, 0)].stance == PM_STANCE_STANDING) {
      index = i;
    }
  }
  ck_assert_int_ge(index, 0);
  const PMoveAircraft *a = Pm_Aircraft(index);

  Test_SpawnBalloon("{ \"classname\" \"misc_balloon\" \"height\" \"500\" }", &gameTeamList[TEAM_BLUE]);

  const Vec3 dir = Test_GunnerDirection(a);
  const float face = Pm_GunnerFace(a, 0, Pm_Bearing(dir));
  ck_assert_float_gt(fabsf(face), 2.f * PM_GUNNER_FACING);

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Fmaf(balloonEntity.s.origin, -200.f, dir), MakeVec3(40.f, 0.f, 0.f));
  gameAircraft[0].index = index;

  // he has reacted to it already, but faces the nose
  gameAircraft[0].gunners[0] = (GameGunner) {
    .health = PM_GUNNER_HEALTH,
    .rounds = a->mounts[0].gunType->drum,
    .target = &balloonEntity,
  };
  const GameGunner *g = &gameAircraft[0].gunners[0];

  gameLevel.time = 10000;
  for (int32_t i = 0; i < 4000 / QUETOO_TICK_MILLIS && !g->burst.rounds; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;
    G_RunGunners(cl);
  }

  // he opens fire facing it, and not before he could have turned to it
  ck_assert_int_gt(g->burst.rounds, 0);
  ck_assert(Pm_GunnerIsFacing(g->yaw, face));

  const float turn = 1000.f * (fabsf(face) - PM_GUNNER_FACING) / PM_GUNNER_TURN;
  ck_assert_float_ge(gameLevel.time - 10000.f, turn - QUETOO_TICK_MILLIS);
} END_TEST

/**
 * @brief A gunner fires what is in his drum, and then what is left for another, and no more: his gun is
 * silent, though his target is still before it.
 */
START_TEST(gunner_runs_out_of_rounds) {

  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;

  gameLevel.teams = true;

  int32_t index = -1;
  for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->numMounts && a->mounts[0].gunType) {
      index = i;
    }
  }
  ck_assert_int_ge(index, 0);
  const PMoveAircraft *a = Pm_Aircraft(index);

  Test_SpawnBalloon("{ \"classname\" \"misc_balloon\" \"height\" \"500\" }", &gameTeamList[TEAM_BLUE]);

  const Vec3 origin = Vec3_Fmaf(balloonEntity.s.origin, -200.f, Test_GunnerDirection(a));
  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], origin, Vec3_Zero());
  gameAircraft[0].index = index;
  gameAircraft[0].gunners[0] = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = 3, .spare = 5 };
  const GameGunner *g = &gameAircraft[0].gunners[0];

  gameLevel.time = 10000;

  int32_t fired = 0;
  uint32_t changed = 0, last = 0;
  for (int32_t i = 0; i < 60000 / QUETOO_TICK_MILLIS; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;

    const int32_t left = g->rounds + g->spare;
    G_RunGunners(cl);

    if (g->rounds + g->spare < left) {
      ck_assert_int_eq(left - 1, g->rounds + g->spare);
      fired++;
      last = gameLevel.time;
    }

    if (fired == 3 && !changed) {
      changed = gameLevel.time;
      ck_assert_int_eq(5, g->rounds);
      ck_assert_int_eq(0, g->spare);
    } else if (fired == 4) {
      ck_assert_uint_ge(last, changed + a->mounts[0].gunType->reload);
    }
  }

  ck_assert_int_eq(8, fired);
  ck_assert_int_eq(0, g->rounds);
  ck_assert_int_eq(0, g->burst.rounds);
  ck_assert_ptr_null(g->target);
} END_TEST

/**
 * @brief A gunner with a second gun within his reach, as a bomber's in its belly, is one man: he serves the gun that
 * bears, one at a time, from one supply of rounds, and with him dead neither fires.
 */
START_TEST(gunner_serves_two_guns) {

  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.Trace = Test_OpenTrace;

  gameLevel.teams = true;

  // the Gotha, whose rear gunner is given a gun that fires down and back
  const int32_t index = Pm_AircraftIndex("gotha-g5");
  ck_assert_int_ge(index, 0);
  PMoveAircraft *a = (PMoveAircraft *) Pm_Aircraft(index);

  a->numMounts = 3;
  a->mounts[2] = (PMoveMount) {
    .gunType = a->mounts[1].gunType,
    .gun = Vec3_Fmaf(a->seats[2].origin, -.4f, Vec3_Up()),
    .bearingMin = 120.f, .bearingMax = 180.f, .elevationMin = -80.f, .elevationMax = -30.f,
  };

  ck_assert_int_eq(0, Pm_MountGunner(a, 0));
  ck_assert_int_eq(1, Pm_MountGunner(a, 1));
  ck_assert_int_eq(1, Pm_MountGunner(a, 2));

  // one out of his reach is his only if it names his seat
  a->mounts[2].gun = Vec3_Fmaf(a->seats[2].origin, -1.1f, Vec3_Up());
  ck_assert_int_eq(-1, Pm_MountSeat(a, 2));
  a->mounts[2].seat = 2;
  ck_assert_int_eq(2, Pm_MountSeat(a, 2));
  ck_assert_int_eq(1, Pm_MountGunner(a, 2));

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], MakeVec3(0.f, 0.f, 3000.f), Vec3_Zero());
  gameAircraft[0].index = index;

  // an enemy behind, above, and then below
  const Vec3 behind[] = { MakeVec3(-150.f, 0.f, 80.f), MakeVec3(-100.f, 0.f, -120.f) };

  for (int32_t k = 0; k < 2; k++) {
    Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Add(cl->entity->s.origin, behind[k]), Vec3_Zero());
    gameAircraft[1].index = index;

    memset(gameAircraft[0].gunners, 0, sizeof(gameAircraft[0].gunners));
    GameGunner *g = &gameAircraft[0].gunners[1];
    *g = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = 20, .spare = 0, .mount = 1 };

    gameLevel.time = 10000;
    int32_t fired = 0;

    for (int32_t i = 0; i < 20000 / QUETOO_TICK_MILLIS; i++) {
      gameLevel.time += QUETOO_TICK_MILLIS;

      const int32_t left = g->rounds;
      G_RunGunners(cl);
      if (g->rounds < left) {
        ck_assert_int_eq(left - 1, g->rounds);
        ck_assert_int_eq(k ? 2 : 1, g->mount);
        fired++;
      }
    }

    ck_assert_int_eq(20, fired);
    ck_assert_int_eq(0, gameAircraft[0].gunners[2].burst.rounds);

    // killed, he serves neither
    *g = (GameGunner) { .rounds = 20, .mount = 1 };
    for (int32_t i = 0; i < 5000 / QUETOO_TICK_MILLIS; i++) {
      gameLevel.time += QUETOO_TICK_MILLIS;
      G_RunGunners(cl);
    }
    ck_assert_int_eq(20, g->rounds);
  }
} END_TEST

/**
 * @brief An objective scores the pilot and their team; the team that reaches the objective limit wins,
 * and the team's state carries its objectives and the limit after its points.
 */
START_TEST(objective_score_and_limit)
  {
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));

    GameClient *pilot = Test_Client(0, NULL, NULL);
    pilot->persistent.team = &gameTeamList[TEAM_RED];

    G_ScoreObjective(pilot, 3);
    ck_assert_int_eq(pilot->persistent.objectives, 3);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 3);
    ck_assert_int_eq(gameTeamList[TEAM_BLUE].objectives, 0);

    // the team's alone, as a combat air patrol scores it
    G_ScoreTeamObjective(&gameTeamList[TEAM_RED], 5);
    ck_assert_int_eq(pilot->persistent.objectives, 3);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 8);

    // no limit, no winner
    ck_assert(!G_CheckWinner_Aces());

    gameLevel.objectiveLimit = 10;
    ck_assert(!G_CheckWinner_Aces());

    char state[64];
    gameTeamList[TEAM_RED].frags = 34;
    G_FormatTeamState_Aces(&gameTeamList[TEAM_RED], state, sizeof(state));
    ck_assert_str_eq(state, "8:34 points, 10 to win");

    // at the limit the match is won, and flown on
    G_ScoreObjective(pilot, 2);
    ck_assert(!G_CheckWinner_Aces());
    ck_assert(gameLevel.decided);
    ck_assert_str_eq(broadcast, "Objective limit hit: the Entente win. One minute left\n");

    // the points still decide a match at their own limit
    gameLevel.decided = false;
    gameLevel.objectiveLimit = 0;
    gameLevel.scoreLimit = 30;
    ck_assert(!G_CheckWinner_Aces());
    ck_assert(gameLevel.decided);
    ck_assert_str_eq(broadcast, "Score limit hit: the Entente win. One minute left\n");
  }
END_TEST

/**
 * @brief A match that is won is flown on for a minute, by the clock, whatever time it had left: each team is told
 * who won, and what is left to it; what is scored then is the pilot's, and does not change the result.
 */
START_TEST(last_minute_of_a_match) {

  gi.BroadcastPrint = Test_BroadcastPrint;

  gameLevel.teams = true;
  gameLevel.numTeams = 2;
  gameLevel.objectiveLimit = 10;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));

  GameClient *loser = Test_Client(0, NULL, NULL);
  loser->persistent.team = &gameTeamList[TEAM_BLUE];

  static const int32_t limits[] = { 0, 1800000, 510000 };

  for (size_t i = 0; i < lengthof(limits); i++) {
    gameLevel.time = 500000;
    gameLevel.timeLimit = limits[i];
    gameLevel.decided = false;

    gameTeamList[TEAM_RED].objectives = 10;
    gameTeamList[TEAM_BLUE].objectives = 9;
    gameTeamList[TEAM_BLUE].frags = 20;
    loser->persistent.objectives = 0;

    ck_assert(!G_CheckWinner_Aces());
    ck_assert_int_eq(gameLevel.timeLimit, 560000);
    ck_assert_str_eq(centerPrinted[TEAM_RED], "The Entente win!\nOne minute left: stay alive");
    ck_assert_str_eq(centerPrinted[TEAM_BLUE], "The Entente win!\nOne minute left: get even");

    // the losers pass the limit too, and too late
    gameLevel.time += 30000;
    G_ScoreObjective(loser, 5);
    G_ScorePoints(loser, 5);
    ck_assert(!G_CheckWinner_Aces());
    ck_assert_int_eq(loser->persistent.objectives, 5);
    ck_assert_int_eq(gameTeamList[TEAM_BLUE].objectives, 9);
    ck_assert_int_eq(gameTeamList[TEAM_BLUE].frags, 20);

    // it ends a frame before the clock would, which announces a time limit
    gameLevel.time = 560000 - 2 * QUETOO_TICK_MILLIS;
    ck_assert(!G_CheckWinner_Aces());
    gameLevel.time += QUETOO_TICK_MILLIS;
    ck_assert(G_CheckWinner_Aces());
  }
} END_TEST

/**
 * @brief At the time limit, the team ahead on objectives wins, where the level plays for them, the
 * points breaking a tie; and without objectives, the team ahead on points.
 */
START_TEST(time_limit_winner)
  {
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
    Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));

    gameTeamList[TEAM_RED].frags = 40;
    gameTeamList[TEAM_BLUE].frags = 25;

    G_AnnounceTimeLimit();
    ck_assert_str_eq(broadcast, "The Entente win on points, 40 to 25\n");

    gameTeamList[TEAM_BLUE].objectives = 10;
    gameTeamList[TEAM_RED].objectives = 5;

    G_AnnounceTimeLimit();
    ck_assert_str_eq(broadcast, "The Central Powers win on objectives, 10 to 5\n");

    gameTeamList[TEAM_RED].objectives = 10;
    G_AnnounceTimeLimit();
    ck_assert_str_eq(broadcast, "The Entente win on points, 40 to 25\n");

    gameTeamList[TEAM_BLUE].frags = 40;
    G_AnnounceTimeLimit();
    ck_assert_str_eq(broadcast, "The match is drawn\n");
  }
END_TEST

/**
 * @brief The level's only combat air patrol, Proyart, 1 km about its origin and 1 km tall, 1.5 km up,
 * scoring 5 a minute, of two teams in play.
 */
static GameCap *Test_Cap(void) {

  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;

  gameLevel.teams = true;
  gameLevel.numTeams = 2;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));

  static GameEntity capEntity;
  memset(&capEntity, 0, sizeof(capEntity));
  capEntity.inUse = true;

  gameNumCaps = 1;

  GameCap *cap = &gameCaps[0];
  cap->ent = &capEntity;
  Str_Copy(cap->name, "Proyart", sizeof(cap->name));
  cap->origin = MakeVec3(0.f, 0.f, 1500.f);
  cap->radius = 1000.f;
  cap->height = 1000.f;
  cap->points = 5;

  return cap;
}

/**
 * @brief Runs the combat air patrol's ticks for the milliseconds.
 */
static void Test_RunCap(GameCap *cap, uint32_t millis) {

  for (uint32_t t = 0; t < millis; t += QUETOO_TICK_MILLIS) {
    gameLevel.time += QUETOO_TICK_MILLIS;
    G_Cap_Think(cap->ent);
  }
}

/**
 * @brief A func_cap is a cylinder about its origin, its radius across the ground and half its height
 * above and below; with no keys, 1 km across and 1 km tall, scoring 5 a minute.
 */
/**
 * @brief A scripted flight's route, as its entities spawn: a flight takes off from bertangles, flies a spotting
 * waypoint, then bombs one, and goes home. The entities are read, and the route resolved as the level configures.
 */
static void Test_FlightLevelOf(const char *aircraft, const char *keys) {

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
    "\"aircraft\" \"%s\"\n\"count\" \"2\"\n\"delay\" \"30\"\n\"respawn\" \"-1\"\n%s}\n", aircraft, keys));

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
    clients[0].ai = &crewAi;
    clients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    p->origin = MakeVec3(0.f, 5000.f, 0.f); // where its flight began, to its north
    flight->crews[0] = &clients[0];
    flight->state = G_FLIGHT_FLYING;

    // the enemy is astern, its nose on it, where the rear gunner sees it
    for (int32_t i = 0; i < Pm_Aircraft(gotha)->numMounts; i++) {
      gameAircraft[0].gunners[i].health = PM_GUNNER_HEALTH;
    }
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(-300.f, 0.f, 1000.f));
    clients[1].ps.pmState.viewAngles = Vec3_Zero();

    clients[0].inventory[AMMO_BOMBS] = 10;
    ck_assert(!G_Ai_UpdateEvade(&clients[0], p, 0.f));

    clients[0].inventory[AMMO_BOMBS] = 0;
    ck_assert(G_Ai_UpdateEvade(&clients[0], p, 0.f));
    ck_assert_float_gt(p->direction.y, .1f);

    // the enemy gone, it breaks away a little longer, and then flies on
    clients[1].entity->s.origin = MakeVec3(0.f, 8000.f, 1000.f);
    gameLevel.time += 10000;
    ck_assert(!G_Ai_UpdateEvade(&clients[0], p, 0.f));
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

      flight->crews[0] = &clients[0];
      flight->crews[1] = &clients[1];
      flight->state = G_FLIGHT_FLYING;
      G_Flight_Home(flight, &clients[0]);
      G_Flight_Home(flight, &clients[1]);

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
      clients[1].entity->dead = true;
      gameLevel.frameNum = 1;
      G_Ai_PrepareCommand_Aces(&clients[1], &cmd);
      ck_assert_int_eq(cmd.buttons & BUTTON_ATTACK, 0);
      clients[1].entity->dead = false;

      // one comes to rest, and leaves, while the other is still on its way down
      ck_assert(G_Flight_Landed(&clients[0]));
      ck_assert_ptr_null(flight->crews[0]);
      ck_assert_int_eq(testKicks, 1);
      G_RunFlights();
      ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);

      // the other is shot down on the way, and the sortie ends
      clients[1].entity->dead = true;
      G_RunFlights();
      ck_assert_int_eq(flight->state, G_FLIGHT_DONE);
      ck_assert_int_eq(testKicks, 2);
    }

    clients[0].ai = clients[1].ai = NULL;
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
      clients[0].inventory[AMMO_BULLETS] = 0;
      clients[0].inventory[AMMO_BOMBS] = cases[c].bombs;

      flight->crews[0] = &clients[0];
      flight->state = G_FLIGHT_FLYING;
      flight->spotted = cases[c].spotted;
      flight->waypoint = cases[c].at == 0 ? flight->route :
        cases[c].at == 1 ? gameScenario.waypoints[flight->route].next : -1;

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time = 10000;
      G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

      ck_assert_msg((p->landing == G_AI_LANDING_NONE) == cases[c].flies, "case %d: landing %d", (int32_t) c, p->landing);
    }

    clients[0].ai = NULL;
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
    flightCrewsAdded = 0;
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(flightCrewsAdded, 1);

    gi.EntityValue = Test_ChartBounds;
    const int32_t fighter = Test_ArmedAircraft();
    Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Pm_AircraftIndex("zeppelin-l30"), MakeVec3(100.f, 0.f, 1500.f));
    GameAiPilot *enemy = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-100.f, 0.f, 1500.f));
    GameAiPilot *friendly = Test_FlightBot(2, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(100.f, 200.f, 1500.f));
    flight->crews[0] = &clients[0];
    flight->state = G_FLIGHT_FLYING;

    GameClientSpawn spawn = { .angles = { .y = 90.f } };
    ck_assert(G_Flight_ComesIn(&clients[0], &spawn));
    ck_assert_float_eq(spawn.origin.x, 0.f);
    ck_assert_float_eq(spawn.origin.z, 1500.f);
    ck_assert_float_eq_tol(spawn.angles.y, 0.f, .01f);
    ck_assert(!G_Flight_ComesIn(&clients[1], &spawn));

    ck_assert_ptr_ne(G_Ai_SelectTarget(&clients[1], enemy), clients[0].entity);
    G_Ai_UpdateEscort(&clients[2], friendly);
    ck_assert_int_eq(friendly->escort, 0);

    // one that does not pass by is hunted
    flight->passing = false;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&clients[1], enemy), clients[0].entity);
    flight->passing = true;

    // and past its last waypoint, wherever it is, it is home, and its sortie ends
    flight->waypoint = -1;
    G_RunFlights();
    ck_assert(flight->home[0]);
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_DONE);

    clients[0].ai = clients[1].ai = clients[2].ai = NULL;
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
      clients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, clients[1].entity);
    ck_assert(p->fire);

    // the airship broadside behind the enemy
    Test_FlightBot(2, &gameTeamList[TEAM_RED], Pm_AircraftIndex("zeppelin-l30"), MakeVec3(420.f, 0.f, 1000.f));
    clients[2].angles = clients[2].entity->s.angles = MakeVec3(0.f, 90.f, 0.f);
    clients[2].ps.pmState.velocity = MakeVec3(0.f, 20.f, 0.f);

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, clients[1].entity);
    ck_assert(!p->fire);
  }
END_TEST

/**
 * @brief A pilot's aggression, which its roster entry gives it, is how far off it fires.
 */
START_TEST(bot_fires_as_far_off_as_its_aggression)
  {
    const int32_t armed = Test_ArmedAircraft();

    // beyond the range at which the cautious fire, and within that at which the reckless do
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1000.f));
    Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(340.f, 0.f, 1000.f));
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    gameLevel.time = 100000;
    p->flying = p->departed = true;
    for (int32_t i = 0; i < 2; i++) {
      clients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    testGameAi.personality.aggression = 0.f;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, clients[1].entity);
    ck_assert(!p->fire);

    testGameAi.personality.aggression = 1.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, clients[1].entity);
    ck_assert(p->fire);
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
    clients[0].ps.pmState.velocity = MakeVec3(25.f, -25.f, 0.f);
    clients[1].ps.pmState.velocity = MakeVec3(20.f, 0.f, 0.f);
    for (int32_t i = 0; i < 2; i++) {
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_ptr_eq(p->target, clients[1].entity);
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
    flightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;

    // a flight on the ground holds on its field for a minute, so that humans may claim its seats
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_HOLDING);
    ck_assert_int_eq(flight->holdUntil, 61000);
    ck_assert_int_eq(flightCrewsAdded, 0);

    gameLevel.time = 60999;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_HOLDING);

    // and when the hold is over, its bots take the open seats, and it takes off
    gameLevel.time = 61000;
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert_int_eq(flightCrewsAdded, 2);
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
    flightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    Str_Copy(flight->ai, "Wenzl Udet", sizeof(flight->ai));
    flight->state = G_FLIGHT_HOLDING;
    flight->holdUntil = 0;

    G_RunFlights();
    ck_assert_int_eq(flightCrewsAdded, 2);
    ck_assert_ptr_eq(flightCrewRoster[0], &flightRoster[0]);
    ck_assert_ptr_eq(flightCrewRoster[1], &flightRoster[1]);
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
    flightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    Str_Copy(flight->ai, "Wenzl airmen", sizeof(flight->ai));
    flight->state = G_FLIGHT_HOLDING;
    flight->holdUntil = 0;

    G_RunFlights();
    ck_assert_int_eq(flightCrewsAdded, 2);
    ck_assert_ptr_eq(flightCrewRoster[0], &flightRoster[0]);
    ck_assert_ptr_eq(flightCrewRoster[1], &flightGroup[0]);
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
    flightCrewTeam = NULL;
    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->state = G_FLIGHT_WAITING;
    flight->launchTime = 0;

    G_RunFlights();
    gameLevel.time = 61000;
    G_RunFlights();

    // no pilot is named, so one of the aerodrome's team is drawn, not one of the team that is shortest
    ck_assert_ptr_eq(flightCrewTeam, &gameTeamList[TEAM_BLUE]);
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
    flightCrewsAdded = 0;
    GameInfoFlight *flight = &gameScenario.flights[0];
    GameClient *human = Test_Client(0, NULL, NULL);
    flight->state = G_FLIGHT_HOLDING;
    flight->crews[0] = human;
    flight->holdUntil = 0;

    // the human's seat stays theirs at take-off, and only the open seat is given a bot
    G_RunFlights();
    ck_assert_int_eq(flight->state, G_FLIGHT_FLYING);
    ck_assert(flight->crews[0] == human);
    ck_assert_int_eq(flightCrewsAdded, 1);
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
    flightCrewsAdded = 0;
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
    ck_assert_int_eq(flightCrewsAdded, 1);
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
    ck_assert_str_eq(flightsString, "0 1");

    // one that is down is not
    second->entity->dead = true;
    G_RunFlights();
    ck_assert_str_eq(flightsString, "0");

    // nor one that a human has taken over
    first->ai = NULL;
    G_RunFlights();
    ck_assert_str_eq(flightsString, "");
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
  entities[n].dead = false;

  GameAiPilot *p = Test_FlightBot(n, team, aircraft, origin);
  p->flying = p->departed = true;
  p->spawned = 1;
  clients[n].ps.client = n;
  clients[n].angles = clients[n].ps.pmState.viewAngles = Vec3_Zero();
  clients[n].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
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
      G_Ai_PrepareCommand_Aces(&clients[i], &cmd);
      ck_assert_ptr_ne(gamePilots[i].target, &entities[0]);
      ck_assert_ptr_ne(gamePilots[i].leader, &clients[0]);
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

    clients[0].inUse = true;
    clients[0].entity = NULL;
    clients[0].persistent.team = &gameTeamList[TEAM_BLUE];

    // a flight, an observer, and an enemy at them
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team1\" \"height\" \"1500\" }", &gameTeamList[TEAM_RED]);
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
    ck_assert_ptr_eq(wingman->leader, &clients[1]);

    // a bomber at a gun, and a fighter on its way home
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    GameAiPilot *bomber = Test_SceneBot(1, &gameTeamList[TEAM_BLUE], gotha, MakeVec3(1500.f, 0.f, 800.f));
    clients[1].inventory[AMMO_BOMBS] = 4;
    GameAiPilot *homeward = Test_SceneBot(3, &gameTeamList[TEAM_BLUE], fighter, far);
    gameAircraft[3].engine = .42f;
    Test_SceneDecides();
    ck_assert_int_eq(bomber->strike, 1);
    ck_assert_int_ne(homeward->landing, G_AI_LANDING_NONE);
    gameNumGroundGuns = 0;

    // a fighter strafing one on the ground
    GameAiPilot *strafer = Test_SceneBot(1, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(-4900.f, 4000.f, 250.f));
    clients[1].inventory[AMMO_BOMBS] = 0;
    clients[1].inventory[AMMO_BULLETS] = 100;
    clients[1].angles = clients[1].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    clients[1].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    Test_SceneBot(2, &gameTeamList[TEAM_RED], fighter, MakeVec3(-5800.f, 4000.f, 1.f));
    clients[2].ps.pmState.flags = PMF_ON_GROUND;
    clients[2].ps.pmState.velocity = Vec3_Zero();
    gameAircraft[2].fireTime = gameLevel.time;
    Test_SceneBot(4, &gameTeamList[TEAM_BLUE], fighter, far);
    Test_SceneDecides();
    ck_assert_ptr_eq(strafer->target, &entities[2]);

    // a balloon of theirs under attack, which one defends and one escorts a crew past
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gameBalloons[0].damage[4] = 10.f;
    G_Ai_ClearLevel();
    const Vec3 balloon = balloonEntity.s.origin;
    GameAiPilot *escort = Test_SceneBot(1, &gameTeamList[TEAM_BLUE], fighter, Vec3_Add(far, MakeVec3(-200.f, 0.f, 0.f)));
    Test_SceneBot(2, &gameTeamList[TEAM_BLUE], crewed, far);
    GameAiPilot *defender = Test_SceneBot(3, &gameTeamList[TEAM_BLUE], fighter, Vec3_Add(balloon, MakeVec3(-1500.f, 0.f, 0.f)));
    Test_SceneBot(4, &gameTeamList[TEAM_RED], fighter, Vec3_Add(balloon, MakeVec3(300.f, 0.f, 0.f)));
    Test_SceneDecides();
    ck_assert_int_eq(defender->defend, 1);
    ck_assert_int_eq(escort->escort, 3);

    // a balloon of the enemy's to hunt, and a combat air patrol
    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team1\" \"height\" \"1500\" }", &gameTeamList[TEAM_RED]);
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
    flight->crews[0] = &clients[1];
    flight->crews[1] = &clients[2];
    flight->state = G_FLIGHT_FLYING;
    Test_SceneDecides();
    ck_assert_ptr_eq(crewman->leader, &clients[1]);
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
    clients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    Test_CloudBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 1000.f));
    clients[1].ai = NULL;
    gamePilots[1] = (GameAiPilot) { 0 };
    clients[1].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);

    flight->crews[0] = &clients[1];
    flight->crews[1] = &clients[0];
    flight->state = G_FLIGHT_FLYING;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);

    ck_assert_ptr_eq(p->leader, &clients[1]);
    const float level = p->direction.y;
    ck_assert_float_gt(level, -.04f);

    // a gentle turn is not a break
    clients[1].ps.pmState.viewAngles = MakeVec3(0.f, 0.f, 30.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_float_eq_tol(p->direction.y, level, .005f);

    // banked over, the leader is given twice the room, which the bot moves out and back to
    clients[1].ps.pmState.viewAngles = MakeVec3(0.f, 0.f, -70.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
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

START_TEST(brief_keeps_its_new_lines)
  {
    // a scenario's brief runs over several lines, which its \n escapes make; the respawn menu shows them
    List *defs = Entity_LoadAll("{\n\"classname\" \"worldspawn\"\n\"brief\" \"Hold the air.\nTen minutes wins.\"\n}\n");
    const Entity *def = defs->head->element;

    ck_assert_str_eq(Entity_Value(def, "brief")->nullableString, "Hold the air.\nTen minutes wins.");

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);
  }
END_TEST

START_TEST(cap_spawns_as_a_cylinder)
  {
    gi.EntityValue = Entity_Value;
    gi.SetConfigString = Test_SetConfigString;
    gi.Warn = Test_Warn;

    configStrings = 0;

    List *defs = Entity_LoadAll("{\n\"classname\" \"func_cap\"\n\"origin\" \"100 200 1500\"\n}\n"
                                "{\n\"classname\" \"func_cap\"\n\"name\" \"Proyart\"\n\"origin\" \"0 0 2000\"\n"
                                "\"radius\" \"1500\"\n\"height\" \"600\"\n\"points\" \"2\"\n}\n");

    static GameEntity ents[2];
    memset(ents, 0, sizeof(ents));

    int32_t i = 0;
    for (const ListNode *node = defs->head; node; node = node->next, i++) {
      ents[i].def = node->element;
      ents[i].inUse = true;
      ents[i].classname = Entity_Value(node->element, "classname")->string;
      ents[i].s.origin = Entity_Value(node->element, "origin")->vec3;
      G_func_cap(&ents[i]);
    }

    ck_assert_int_eq(gameNumCaps, 2);
    ck_assert_int_eq(configStrings, 2);

    const GameCap *a = &gameCaps[0], *b = &gameCaps[1];
    ck_assert_ptr_eq(G_Cap(&ents[0]), a);
    ck_assert(ents[0].Think == G_Cap_Think);

    ck_assert_float_eq(a->radius, 1000.f);
    ck_assert_float_eq(a->height, 1000.f);
    ck_assert_str_eq(a->name, "");

    ck_assert_str_eq(b->name, "Proyart");
    ck_assert_float_eq(b->radius, 1500.f);
    ck_assert_float_eq(b->height, 600.f);

    // the floor is half the height below the origin, and the ceiling half above
    ck_assert(G_Cap_Contains(a, MakeVec3(100.f, 200.f, 1001.f)));
    ck_assert(!G_Cap_Contains(a, MakeVec3(100.f, 200.f, 999.f)));
    ck_assert(G_Cap_Contains(a, MakeVec3(100.f, 200.f, 1999.f)));
    ck_assert(!G_Cap_Contains(a, MakeVec3(100.f, 200.f, 2001.f)));
    ck_assert(G_Cap_Contains(a, MakeVec3(1090.f, 200.f, 1500.f)));
    ck_assert(!G_Cap_Contains(a, MakeVec3(800.f, 950.f, 1500.f)));

    ck_assert(!G_Cap_Contains(b, MakeVec3(0.f, 0.f, 1690.f)));
    ck_assert(G_Cap_Contains(b, MakeVec3(1400.f, 0.f, 2290.f)));

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);
  }
END_TEST

/**
 * @brief The team with more aircraft in a combat air patrol holds it; a tie, or an empty one, is no
 * one's; and an aircraft on the ground, or outside its cylinder, or dead, does not count.
 */
START_TEST(cap_held_by_the_greater_number)
  {
    GameCap *cap = Test_Cap();

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

    ck_assert_ptr_null(G_Cap_Holder(cap));

    GameClient *a = Test_Flier(0, entente, MakeVec3(100.f, 0.f, 1500.f), Vec3_Zero());
    ck_assert_ptr_eq(G_Cap_Holder(cap), entente);

    GameClient *b = Test_Flier(1, central, MakeVec3(-300.f, 200.f, 1200.f), Vec3_Zero());
    ck_assert_ptr_null(G_Cap_Holder(cap));

    GameClient *c = Test_Flier(2, central, MakeVec3(0.f, -900.f, 1900.f), Vec3_Zero());
    ck_assert_ptr_eq(G_Cap_Holder(cap), central);

    // above its ceiling, or beyond its radius, an aircraft is not in it
    c->entity->s.origin = MakeVec3(0.f, 0.f, 2100.f);
    ck_assert_ptr_null(G_Cap_Holder(cap));

    c->entity->s.origin = MakeVec3(1100.f, 0.f, 1500.f);
    ck_assert_ptr_null(G_Cap_Holder(cap));

    // nor on the ground within it, nor dead
    c->entity->s.origin = MakeVec3(0.f, 0.f, 1500.f);
    c->ps.pmState.flags |= PMF_ON_GROUND;
    ck_assert_ptr_null(G_Cap_Holder(cap));

    c->ps.pmState.flags &= ~PMF_ON_GROUND;
    ck_assert_ptr_eq(G_Cap_Holder(cap), central);

    b->entity->dead = true;
    ck_assert_ptr_null(G_Cap_Holder(cap));

    a->entity->dead = true;
    ck_assert_ptr_eq(G_Cap_Holder(cap), central);
  }
END_TEST

/**
 * @brief A team that holds a combat air patrol every moment of a minute scores its points, and so does
 * each of its pilots in it; the moment it changes hands, or is tied, the minute begins again. Everyone
 * is told when a team takes it, and when a minute scores. Its hold is published as it passes.
 */
START_TEST(cap_scores_a_minute_unbroken)
  {
    GameCap *cap = Test_Cap();

    // a minute counts toward the objective the patrol names, which scores its points
    G_ResetObjectives();
    Str_Copy(gameObjectives[0].name, "Patrol", sizeof(gameObjectives[0].name));
    gameObjectives[0].points = 5;
    gameObjectives[0].count = 100;
    gameNumObjectives = 1;
    Str_Copy(cap->objective, "Patrol", sizeof(cap->objective));

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

    GameClient *a = Test_Flier(0, entente, MakeVec3(100.f, 0.f, 1500.f), Vec3_Zero());
    GameClient *b = Test_Flier(1, entente, MakeVec3(5000.f, 0.f, 1500.f), Vec3_Zero());

    gameLevel.time = 1000;

    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_eq(cap->holder, entente);
    ck_assert_str_eq(broadcast, "The Entente hold the Proyart CAP\n");

    // most of a minute, then a tie: the hold begins again
    Test_RunCap(cap, 50000);
    ck_assert_int_eq(entente->objectives, 0);

    GameClient *c = Test_Flier(2, central, MakeVec3(-200.f, 0.f, 1500.f), Vec3_Zero());
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_null(cap->holder);

    // and a moment later the Entente have it back, which they are not told again
    *broadcast = '\0';
    c->entity->s.origin = MakeVec3(-5000.f, 0.f, 1500.f);
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_eq(cap->holder, entente);
    ck_assert_str_eq(broadcast, "");

    Test_RunCap(cap, 59000);
    ck_assert_int_eq(entente->objectives, 0);

    configStrings = 0;
    Test_RunCap(cap, 1000);
    ck_assert_int_eq(entente->objectives, 5);
    ck_assert_int_eq(a->persistent.objectives, 5);
    ck_assert_int_eq(b->persistent.objectives, 0);
    ck_assert_int_eq(central->objectives, 0);
    ck_assert_str_eq(broadcast, "The Entente held the Proyart CAP for a minute: 5 points, 5 objective points\n");
    ck_assert_int_ge(configStrings, 1);

    // and the next minute scores again
    Test_RunCap(cap, 60000);
    ck_assert_int_eq(entente->objectives, 10);
    ck_assert_int_eq(a->persistent.objectives, 10);

    // the other team takes it: its hold is its own, from the moment it took it
    c->entity->s.origin = MakeVec3(-200.f, 0.f, 1500.f);
    Test_Flier(3, central, MakeVec3(200.f, 0.f, 1500.f), Vec3_Zero());
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_eq(cap->holder, central);
    ck_assert_str_eq(broadcast, "The Central Powers hold the Proyart CAP\n");

    Test_RunCap(cap, 59000);
    ck_assert_int_eq(central->objectives, 0);
    Test_RunCap(cap, 1000);
    ck_assert_int_eq(central->objectives, 5);
    ck_assert_int_eq(c->persistent.objectives, 5);
    ck_assert_int_eq(entente->objectives, 10);
  }
END_TEST

/**
 * @brief The enemy's bombs on a field of a team's close it, once their damage reaches its health: none
 * spawns at it, and the pilot who did it the most damage scores its objective points. Its own team's bombs,
 * and those that burst beyond a blast of it, do it no damage. Once it is repaired, it is open again, whole.
 */
START_TEST(aerodrome_bombed_closes_and_reopens)
  {
    gi.SetConfigString = Test_SetConfigString;
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

    // Bertangles, the Entente's field, 400 m by 200 m, and a bomb's worth less than six of its health
    static GameEntity fields[3];
    memset(fields, 0, sizeof(fields));

    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      fields[i].inUse = true;
      fields[i].s.number = 100 + i;
      gameAerodromes[i].entity = &fields[i];
    }

    GameAerodrome *bertangles = &gameAerodromes[0];
    bertangles->team = entente;
    bertangles->maxHealth = bertangles->health = 1100;
    bertangles->points = 5;

    // it counts toward the objective it names, which scores that objective's points
    G_ResetObjectives();
    Str_Copy(gameObjectives[0].name, "Mission", sizeof(gameObjectives[0].name));
    gameObjectives[0].points = 2;
    gameObjectives[0].count = 10;
    gameNumObjectives = 1;
    Str_Copy(bertangles->objective, "Mission", sizeof(bertangles->objective));
    bertangles->repair = 180000;
    fields[0].absBounds = MakeBox3(MakeVec3(-200.f, -100.f, 0.f), MakeVec3(200.f, 100.f, 50.f));

    GameClient *udet = Test_Client(0, NULL, NULL);
    GameClient *goering = Test_Client(1, NULL, NULL);
    GameClient *ball = Test_Client(2, "spawn", "Bertangles");
    udet->persistent.team = goering->persistent.team = central;
    ball->persistent.team = entente;
    Str_Copy(udet->persistent.netName, "Udet", sizeof(udet->persistent.netName));

    static GameEntity bomb;
    memset(&bomb, 0, sizeof(bomb));

    // its own team's bomb does it no damage, nor one that bursts beyond a blast of its edge
    bomb.s.origin = MakeVec3(0.f, 0.f, 10.f);
    G_Aerodrome_Blast(&bomb, &entities[2], 200, 30.f);
    ck_assert_int_eq(bertangles->health, 1100);

    bomb.s.origin = MakeVec3(240.f, 0.f, 10.f);
    G_Aerodrome_Blast(&bomb, &entities[0], 200, 30.f);
    ck_assert_int_eq(bertangles->health, 1100);

    // one that bursts just beyond its edge, some of it; on it, the whole of it
    bomb.s.origin = MakeVec3(215.f, 0.f, 10.f);
    G_Aerodrome_Blast(&bomb, &entities[1], 200, 30.f);
    ck_assert_int_eq(bertangles->health, 1000);

    bomb.s.origin = MakeVec3(-50.f, 20.f, 10.f);
    for (int32_t i = 0; i < 4; i++) {
      G_Aerodrome_Blast(&bomb, &entities[0], 200, 30.f);
    }
    ck_assert_int_eq(bertangles->health, 200);
    ck_assert(!G_Aerodrome_IsClosed(bertangles));
    ck_assert_ptr_eq(G_SpawnAerodrome(ball), bertangles);

    configStrings = 0;
    G_Aerodrome_Blast(&bomb, &entities[1], 200, 30.f);
    ck_assert(G_Aerodrome_IsClosed(bertangles));
    ck_assert_int_eq(configStrings, 1);
    ck_assert_str_eq(broadcast, "Bertangles is bombed out by Udet, and closed for 3 minutes\n");

    // Udet did the most damage, and is credited with it, and his team
    // its points are the destruction's, to the frag score, and its objective points the objective's
    ck_assert_int_eq(udet->persistent.score, 5);
    ck_assert_int_eq(udet->persistent.objectives, 2);
    ck_assert_int_eq(goering->persistent.objectives, 0);
    ck_assert_int_eq(central->objectives, 2);
    ck_assert_int_eq(entente->objectives, 0);

    // closed, no one spawns at it, and it takes no more damage
    ck_assert_ptr_ne(G_SpawnAerodrome(ball), bertangles);
    G_Aerodrome_Blast(&bomb, &entities[0], 200, 30.f);
    ck_assert_int_eq(udet->persistent.objectives, 2);

    // repaired, it is open again, whole, and its damage forgotten
    gameLevel.time += 179000;
    G_RunAerodromes();
    ck_assert(G_Aerodrome_IsClosed(bertangles));

    gameLevel.time += 1000;
    G_RunAerodromes();
    ck_assert(!G_Aerodrome_IsClosed(bertangles));
    ck_assert_int_eq(bertangles->health, 1100);
    ck_assert_float_eq(bertangles->damage[0], 0.f);
    ck_assert_str_eq(broadcast, "Bertangles is repaired, and open again\n");
    ck_assert_ptr_eq(G_SpawnAerodrome(ball), bertangles);
  }
END_TEST

/**
 * @brief A `func_objective` spawns as its name, its points and its count; a member names it by its
 * `objective` key, and the level counts each objective's members when it is configured, by default.
 */
START_TEST(objective_spawns_and_counts_its_members)
  {
    gi.EntityValue = Entity_Value;
    gi.SetConfigString = Test_SetConfigString;
    gi.Warn = Test_Warn;

    configStrings = 0;
    memset(gameCaps, 0, sizeof(gameCaps));
    gameNumCaps = 0;
    G_ResetObjectives();

    List *defs = Entity_LoadAll("{\n\"classname\" \"func_objective\"\n\"name\" \"Mission\"\n\"points\" \"2\"\n}\n"
                                "{\n\"classname\" \"func_cap\"\n\"name\" \"Proyart\"\n\"origin\" \"0 0 2000\"\n"
                                "\"objective\" \"Mission\"\n}\n"
                                "{\n\"classname\" \"func_cap\"\n\"origin\" \"500 0 2000\"\n\"objective\" \"Nowhere\"\n}\n");

    static GameEntity ents[3];
    memset(ents, 0, sizeof(ents));

    int32_t i = 0;
    for (const ListNode *node = defs->head; node; node = node->next, i++) {
      ents[i].def = node->element;
      ents[i].inUse = true;
      ents[i].classname = Entity_Value(node->element, "classname")->string;
      ents[i].s.origin = Entity_Value(node->element, "origin")->vec3;

      if (!Str_Compare(ents[i].classname, "func_objective")) {
        G_func_objective(&ents[i]);
      } else {
        G_func_cap(&ents[i]);
      }
    }

    ck_assert_int_eq(gameNumObjectives, 1);
    ck_assert_str_eq(gameObjectives[0].name, "Mission");
    ck_assert_int_eq(gameObjectives[0].points, 2);
    ck_assert_int_eq(gameObjectives[0].count, 0);

    ck_assert_str_eq(gameCaps[0].objective, "Mission");
    ck_assert_str_eq(gameCaps[1].objective, "Nowhere");

    // one member names Mission, so it is completed by one event, and the other names nothing the level has
    G_InitObjectives();
    ck_assert_int_eq(gameObjectives[0].count, 1);

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);

    G_ResetObjectives();
    ck_assert_int_eq(gameNumObjectives, 0);
  }
END_TEST

/**
 * @brief A team completes an objective with the count of its members' events, announced once; each event
 * scores the objective's points to the pilot who made it, if any, and to the team; and an event of an
 * objective that no one has is nothing.
 */
START_TEST(objective_completed_by_a_team)
  {
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
    gameTeamList[TEAM_RED].objectives = 0;
    gameTeamList[TEAM_BLUE].objectives = 0;

    G_ResetObjectives();
    Str_Copy(gameObjectives[0].name, "Mission", sizeof(gameObjectives[0].name));
    gameObjectives[0].points = 2;
    gameObjectives[0].count = 2;
    gameNumObjectives = 1;

    GameClient *pilot = Test_Client(0, NULL, NULL);
    pilot->persistent.team = &gameTeamList[TEAM_RED];

    // a pilot's event scores the pilot, and the team
    G_Objective_Event("Mission", pilot->persistent.team, pilot);
    ck_assert_int_eq(gameObjectives[0].progress[TEAM_RED], 1);
    ck_assert_int_eq(pilot->persistent.objectives, 2);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 2);
    ck_assert_ptr_eq(gameObjectives[0].winner, NULL);

    // a team's event alone scores the team, and completes it, once
    broadcast[0] = '\0';
    G_Objective_Event("Mission", &gameTeamList[TEAM_RED], NULL);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 4);
    ck_assert_ptr_eq(gameObjectives[0].winner, &gameTeamList[TEAM_RED]);
    ck_assert_str_eq(broadcast, "The Entente complete the Mission objective\n");

    broadcast[0] = '\0';
    G_Objective_Event("Mission", &gameTeamList[TEAM_BLUE], NULL);
    ck_assert_int_eq(gameObjectives[0].progress[TEAM_BLUE], 1);
    ck_assert_ptr_eq(gameObjectives[0].winner, &gameTeamList[TEAM_RED]);
    ck_assert_str_eq(broadcast, "");

    // one that no objective has is nothing
    G_Objective_Event("Nowhere", &gameTeamList[TEAM_RED], NULL);
    G_Objective_Event("", &gameTeamList[TEAM_RED], NULL);
    ck_assert_int_eq(gameObjectives[0].progress[TEAM_RED], 2);

    G_ResetObjectives();
  }
END_TEST

/**
 * @brief A combat air patrol that names no objective still scores its points: each pilot of the holding team
 * in it scores them, as a kill does, and the team with them, and no objective points at all.
 */
START_TEST(cap_scores_points_without_an_objective)
  {
    GameCap *cap = Test_Cap();

    G_ResetObjectives();
    cap->objective[0] = '\0';

    GameTeam *entente = &gameTeamList[TEAM_RED];
    GameClient *a = Test_Flier(0, entente, MakeVec3(100.f, 0.f, 1500.f), Vec3_Zero());
    GameClient *b = Test_Flier(1, entente, MakeVec3(5000.f, 0.f, 1500.f), Vec3_Zero());

    gameLevel.time = 1000;
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    *broadcast = '\0';

    Test_RunCap(cap, 60000);
    ck_assert_int_eq(a->persistent.score, 5);
    // b is outside the patrol, and scores nothing
    ck_assert_int_eq(b->persistent.score, 0);
    ck_assert_int_eq(entente->frags, 5);
    ck_assert_int_eq(a->persistent.objectives, 0);
    ck_assert_int_eq(entente->objectives, 0);
    ck_assert_str_eq(broadcast, "The Entente held the Proyart CAP for a minute: 5 points\n");
  }
END_TEST

/**
 * @brief Where the level plays for no objectives, a team's card shows its points, and no text beneath.
 */
START_TEST(team_card_shows_points_without_objectives)
  {
    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    gameLevel.objectiveLimit = 0;
    gameNumCaps = 0;
    gameNumObjectives = 0;

    gameTeamList[TEAM_RED].frags = 34;
    gameTeamList[TEAM_RED].objectives = 0;
    gameTeamList[TEAM_BLUE].objectives = 0;

    G_ForEachClient(cl, {
      cl->persistent.objectives = 0;
    });

    char state[64];
    G_FormatTeamState_Aces(&gameTeamList[TEAM_RED], state, sizeof(state));
    ck_assert_str_eq(state, "34:");
  }
END_TEST

/**
 * @brief Test entry point.
 */
/**
 * @brief Reads a mission of the worldspawn's keys, whose player, a pilot of the Entente, is in the air.
 * @return The player.
 */
static GameClient *Test_Mission(const char *keys) {

  static GameEntity world;
  memset(&world, 0, sizeof(world));

  List *defs = Entity_LoadAll(va("{ \"classname\" \"worldspawn\" %s }", keys));
  world.def = defs->head->element;
  ge.entities[0] = &world;

  gi.EntityValue = Entity_Value;
  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Warn = Test_ScenarioWarn;

  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  gameLevel.teams = true;
  gameLevel.numTeams = 2;

  gameAerodromes[0].team = &gameTeamList[TEAM_RED];
  Str_Copy(gameAerodromes[0].aircraft, "airco-dh2 nieuport-11", sizeof(gameAerodromes[0].aircraft));

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());

  G_InitMission();

  return cl;
}

/**
 * @return The value of the key in the published mission.
 */
static const char *Test_MissionValue(const char *key) {

  static char value[MAX_INFO_STRING_VALUE];
  InfoString_Get(missionString, key, value, sizeof(value));

  return value;
}

/**
 * @return True for the one livery that the tests' Airco DH.2 has.
 */
static bool Test_LiveryExists(const char *path) {
  return !Str_Compare(path, "models/aircraft/airco-dh2/rfc.skin");
}

/**
 * @brief Loads a campaign mission's scenario as the server does, its aerodromes, flights, routes, objectives and
 * patrols alike, and reads its rules for a player of its team, who is in the air.
 * @return The player.
 */
static GameClient *Test_Campaign(const char *path, const char *map) {

  char *string;
  ck_assert_msg(Fs_Load(path, (void **) &string) > 0, "%s is in the campaign, but not in ACES_DATA", path);

  List *defs = Entity_LoadAll(va("{ \"classname\" \"worldspawn\" \"message\" \"%s\" }\n", map));
  Entity_Overlay(defs, string, path);
  Fs_Free(string);

  setup();

  gi.EntityValue = Entity_Value;
  gi.Warn = Test_ScenarioWarn;
  gi.SetModel = Test_ScenarioSetModel;
  gi.LinkEntity = Test_ScenarioLinkEntity;
  gi.BoxContents = Test_ScenarioBoxContents;
  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.FileExists = Fs_Exists;

  memset(&gameScenario, 0, sizeof(gameScenario));
  gameNumAerodromes = 0;
  G_ResetObjectives();
  scenarioWarnings = 0;
  *missionString = '\0';

  gameLevel.teams = true;
  gameLevel.numTeams = 2;
  gameLevel.singleLife = true;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));

  static GameEntity world, ents[128];
  memset(&world, 0, sizeof(world));
  memset(ents, 0, sizeof(ents));
  world.def = defs->head->element;
  ge.entities[0] = &world;

  size_t n = 0;
  for (const ListNode *node = defs->head->next; node; node = node->next) {
    const Entity *def = node->element;
    const char *classname = Entity_Value(def, "classname")->string;

    void (*spawn)(GameEntity *) = NULL;
    if (!Str_CompareN(classname, "func_aerodrome", strlen("func_aerodrome"))) {
      spawn = G_func_aerodrome;
      scenarioField = Entity_Value(def, "mins")->nullableString != NULL;
    } else if (!Str_Compare(classname, "info_waypoint")) {
      spawn = G_info_waypoint;
    } else if (!Str_Compare(classname, "info_flight")) {
      spawn = G_info_flight;
    } else if (!Str_Compare(classname, "func_objective")) {
      spawn = G_func_objective;
    } else if (!Str_Compare(classname, "func_cap")) {
      spawn = G_func_cap;
    } else {
      continue;
    }

    ck_assert_uint_lt(n, lengthof(ents));
    GameEntity *ent = &ents[n++];
    ent->def = def;
    ent->classname = classname;
    ent->inUse = true;
    ent->model = Entity_Value(def, "model")->nullableString;
    ent->s.origin = Entity_Value(def, "origin")->vec3;
    ent->s.number = (int32_t) n;
    spawn(ent);
  }

  G_InitFlights();

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());

  G_InitMission();

  return cl;
}

/**
 * @brief Each mission of each campaign can be won by its own rules. The level loads it without a warning; its
 * player has a field and an aircraft of their team; each of its flights has an aerodrome, a route and aircraft
 * of its team; and a player who does all that it asks, shoots down what it asks, meets its objective, and comes
 * home, its escort with them, wins it, and not before.
 */
START_TEST(campaign_missions_can_be_won)
  {
    char *list;
    if (Fs_Load("practice-britain.lst", (void **) &list) <= 0) {
      fprintf(stderr, "campaign_missions_can_be_won: SKIPPED: there is no campaign in ACES_DATA\n");
      return;
    }

    static char missions[64][2][64];
    size_t count = 0;
    char map[64] = "";

    char *lines = NULL;
    for (char *line = strtok_r(list, "\n", &lines); line; line = strtok_r(NULL, "\n", &lines)) {
      char key[64] = "", value[64] = "";
      if (sscanf(line, " %63s %63s", key, value) != 2) {
        continue;
      }
      if (!Str_Compare(key, "name")) {
        Str_Copy(map, value, sizeof(map));
      } else if (!Str_Compare(key, "scenario")) {
        ck_assert_uint_lt(count, lengthof(missions));
        Str_Copy(missions[count][0], map, sizeof(map));
        Str_Copy(missions[count][1], value, sizeof(value));
        count++;
      }
    }
    Fs_Free(list);
    ck_assert_uint_gt(count, 0);

    for (size_t i = 0; i < count; i++) {
      char path[MAX_QPATH];
      ck_assert(Cm_ScenarioPath(va("maps/%s.bsp", missions[i][0]), missions[i][1], path, sizeof(path)));

      GameClient *cl = Test_Campaign(path, missions[i][0]);

      ck_assert_msg(!scenarioWarnings, "%s: the level warns", path);

      // G_LevelOption takes no setting above INT16_MAX, a date for a cloud_seed among them
      for (const Entity *pair = ge.entities[0]->def; pair; pair = pair->next) {
        ck_assert_msg(!(pair->parsed & ENTITY_FLOAT) || pair->value <= INT16_MAX,
                      "%s: the worldspawn's %s is %s, above %d", path, pair->key, pair->string, INT16_MAX);
      }

      ck_assert_msg(G_MissionTeam() == &gameTeamList[TEAM_RED], "%s: it is no mission of the Entente", path);
      ck_assert_msg(*Test_MissionValue("field"), "%s: the player has no field", path);
      ck_assert_msg(!Str_Compare(Test_MissionValue("livery"), Entity_Value(ge.entities[0]->def, "mission_livery")->string),
                    "%s: the player is not in the mission's livery", path);

      int32_t aircraft;
      ck_assert_msg(G_AircraftChoice(Test_MissionValue("aircraft"), 0, &aircraft, NULL, 0) &&
                    Pm_AircraftAllowed(aircraft, TEAM_RED), "%s: the player has no aircraft", path);

      for (int32_t f = 0; f < gameScenario.numFlights; f++) {
        const GameInfoFlight *flight = &gameScenario.flights[f];
        ck_assert_msg(flight->state == G_FLIGHT_WAITING, "%s: %s never flies", path, flight->name);

        char types[sizeof(flight->aircraft)], *type = NULL;
        Str_Copy(types, flight->aircraft, sizeof(types));
        for (char *word = strtok_r(types, " ", &type); word; word = strtok_r(NULL, " ", &type)) {
          char livery[MAX_QPATH];
          ck_assert_msg(G_AircraftChoice(word, 0, &aircraft, livery, sizeof(livery)), "%s: no %s", path, word);
          // an airship is no one's to choose, but a flight's to fly, and the Germans' alone
          ck_assert_msg(Pm_Aircraft(aircraft)->airship ? flight->aerodrome->team->id == TEAM_BLUE
                                                       : Pm_AircraftAllowed(aircraft, flight->aerodrome->team->id),
                        "%s: %s may not fly the %s", path, flight->name, word);
          ck_assert_msg(!*livery || !Str_Compare(livery, "default") ||
                        Fs_Exists(va("models/aircraft/%s/%s.skin", Pm_AircraftModel(Pm_Aircraft(aircraft)), livery)),
                        "%s: %s asks for %s, which has no such livery", path, flight->name, word);
        }
      }

      const Entity *world = ge.entities[0]->def;
      ck_assert_msg(!G_CheckMission(), "%s: won before it begins", path);

      const char *objective = Entity_Value(world, "mission_objective")->string;
      for (int32_t o = 0; *objective && o < gameNumObjectives; o++) {
        if (!Str_Compare(gameObjectives[o].name, objective)) {
          for (int32_t e = 0; e < Maxi(1, gameObjectives[o].count); e++) {
            G_Objective_Event(objective, &gameTeamList[TEAM_RED], cl);
          }
        }
      }

      cl->persistent.frags = Entity_Value(world, "mission_downs")->integer;

      const char *escort = Entity_Value(world, "mission_escort")->string;
      for (int32_t f = 0; *escort && f < gameScenario.numFlights; f++) {
        GameInfoFlight *flight = &gameScenario.flights[f];
        if (!Str_Compare(flight->name, escort)) {
          for (int32_t c = 0; c < flight->count; c++) {
            flight->home[c] = true;
          }
        }
      }

      G_MissionFlightEnded(cl, FLIGHT_HOME);

      ck_assert_msg(G_CheckMission(), "%s: it is not won: %s", path, missionString);
      ck_assert_msg(!Str_Compare(Test_MissionValue("won"), "1"), "%s: it is not won: %s", path, missionString);
    }
  }
END_TEST

/**
 * @brief A mission's `mission_livery` is published, for the client games to choose for its player; one that the
 * aircraft has not is warned of, and its default chosen instead.
 */
START_TEST(mission_names_a_livery) {

  gameLevel.singleLife = true;
  gi.FileExists = Test_LiveryExists;
  scenarioWarnings = 0;

  Test_Mission("\"mission_team\" \"Entente\" \"mission_livery\" \"rfc\"");
  ck_assert_str_eq(Test_MissionValue("livery"), "rfc");
  ck_assert_int_eq(scenarioWarnings, 0);

  Test_Mission("\"mission_team\" \"Entente\" \"mission_livery\" \"nungesser\"");
  ck_assert_str_eq(Test_MissionValue("livery"), "default");
  ck_assert_int_eq(scenarioWarnings, 1);

  Test_Mission("\"mission_team\" \"Entente\"");
  ck_assert_str_eq(Test_MissionValue("livery"), "");

} END_TEST

/**
 * @brief A mission is a single life's: without, the level is a match as ever.
 */
START_TEST(mission_is_a_single_life) {

  Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");

  ck_assert_ptr_null(G_MissionTeam());
  ck_assert_str_eq(missionString, "");

} END_TEST

/**
 * @brief A mission finds its team before the level has counted its teams, as it has not where neither its map
 * list entry nor its worldspawn says how many there are.
 */
START_TEST(mission_finds_its_team_uncounted) {

  Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");

  gameLevel.singleLife = true;
  gameLevel.numTeams = -1;
  G_InitMission();

  ck_assert_ptr_eq(G_MissionTeam(), &gameTeamList[TEAM_RED]);

} END_TEST

/**
 * @brief A mission is won by its player's victories, whatever any team scores; the client games are told what
 * the player flies, and where from.
 */
START_TEST(mission_wins_by_its_downs) {

  gameLevel.singleLife = true;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"2\"");

  ck_assert_ptr_eq(G_MissionTeam(), &gameTeamList[TEAM_RED]);
  ck_assert_str_eq(Test_MissionValue("aircraft"), "airco-dh2");
  ck_assert_str_eq(Test_MissionValue("field"), gameAerodromes[0].name);
  ck_assert_str_eq(Test_MissionValue("won"), "");

  gameLevel.scoreLimit = 1;
  gameTeamList[TEAM_BLUE].frags = 100;
  cl->persistent.frags = 1;
  ck_assert(!G_CheckWinner_Aces());

  // it is won, and the player has a last minute to fly
  cl->persistent.frags = 2;
  ck_assert(!G_CheckWinner_Aces());
  ck_assert(gameLevel.decided);
  ck_assert_str_eq(Test_MissionValue("won"), "1");
  ck_assert_str_eq(centerPrinted[TEAM_RED], "Mission accomplished");

  // which their flight's end cuts short, and does not lose them the mission
  G_MissionFlightEnded(cl, FLIGHT_KILLED);
  ck_assert(G_CheckWinner_Aces());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  // one that is won as they land is over at once
  gameLevel.decided = false;
  cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"2\" \"mission_home\" \"1\"");
  cl->persistent.frags = 2;
  ck_assert(!G_CheckWinner_Aces());
  ck_assert(!gameLevel.decided);
  G_MissionFlightEnded(cl, FLIGHT_HOME);
  ck_assert(G_CheckWinner_Aces());

} END_TEST

/**
 * @brief The player's one flight ends once, however it ends: what of their own part is undone then is never
 * done, and nothing after wins the mission. A mission that ends at home is won by landing there alone.
 */
START_TEST(mission_ends_with_the_flight) {

  static const GameFlightEnd ends[] = {
    FLIGHT_HOME, FLIGHT_BEHIND_LINES, FLIGHT_FINISHED, FLIGHT_CAPTURED, FLIGHT_KILLED
  };

  gameLevel.singleLife = true;

  for (size_t i = 0; i < lengthof(ends); i++) {

    // the victory still to be had as the flight ends
    GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\" \"mission_home\" \"1\"");
    cl->persistent.frags = 0;
    G_MissionFlightEnded(cl, ends[i]);
    ck_assert(!G_CheckMission());

    cl->persistent.frags = 1;
    ck_assert(!G_CheckMission());
    ck_assert_str_eq(Test_MissionValue("won"), "0");

    // and had as it ends, with home asked
    cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\" \"mission_home\" \"1\"");
    cl->persistent.frags = 1;
    ck_assert(!G_CheckMission());

    G_MissionFlightEnded(cl, ends[i]);
    ck_assert(G_CheckMission() == (ends[i] == FLIGHT_HOME));
    ck_assert_str_eq(Test_MissionValue("won"), ends[i] == FLIGHT_HOME ? "1" : "0");
  }

} END_TEST

/**
 * @brief A mission's objective is met by the player's own progress toward it, or, where a patrol or a field
 * counts toward it, by their team's.
 */
START_TEST(mission_wins_by_its_objective) {

  gameLevel.singleLife = true;

  memset(gameObjectives, 0, sizeof(gameObjectives));
  gameNumObjectives = 1;
  Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
  gameObjectives[0].count = 2;

  const char *keys = "\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"";
  GameClient *cl = Test_Mission(keys);

  // a wingman's balloons are not the player's
  GameClient *wingman = Test_Flier(1, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
  wingman->ai = (ident) wingman;
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], wingman);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], wingman);
  ck_assert(!G_CheckMission());

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], cl);
  ck_assert(!G_CheckMission());

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], cl);
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  // a patrol held counts toward it: the team's progress, which outlasts the player's flight, wins it
  gameNumCaps = 1;
  Str_Copy(gameCaps[0].objective, "Balloon Bust", sizeof(gameCaps[0].objective));
  gameObjectives[0].progress[TEAM_RED] = 0;

  cl = Test_Mission(keys);
  G_MissionFlightEnded(cl, FLIGHT_HOME);
  ck_assert(!G_CheckMission());

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  ck_assert(G_CheckMission());
  gameNumCaps = 0;

  // as does a flight's crew lost, which nobody is credited with
  memset(&gameScenario, 0, sizeof(gameScenario));
  gameScenario.numFlights = 1;
  Str_Copy(gameScenario.flights[0].objective, "Balloon Bust", sizeof(gameScenario.flights[0].objective));
  gameObjectives[0].progress[TEAM_RED] = 0;

  Test_Mission(keys);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  ck_assert(G_CheckMission());

  gameNumObjectives = 0;
  memset(&gameScenario, 0, sizeof(gameScenario));

} END_TEST

/**
 * @brief The enemy completes nothing in a mission: it tells no one, and leaves the player's team to meet it.
 */
START_TEST(mission_objective_is_only_its_teams) {

  gameLevel.singleLife = true;

  memset(gameObjectives, 0, sizeof(gameObjectives));
  gameNumObjectives = 1;
  Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
  gameObjectives[0].count = 1;

  Test_Mission("\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"");

  broadcast[0] = '\0';
  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_BLUE], NULL);
  ck_assert_int_eq(gameObjectives[0].progress[TEAM_BLUE], 1);
  ck_assert_ptr_null(gameObjectives[0].winner);
  ck_assert_str_eq(broadcast, "");

  G_Objective_Event("Balloon Bust", &gameTeamList[TEAM_RED], NULL);
  ck_assert_ptr_eq(gameObjectives[0].winner, &gameTeamList[TEAM_RED]);
  ck_assert_str_eq(broadcast, "The Entente complete the Balloon Bust objective\n");

  gameNumObjectives = 0;

} END_TEST

/**
 * @brief Where only the player's own progress toward the objective counts, the mission keeps what counts toward it
 * to them; where the team's does, it keeps nothing.
 */
START_TEST(mission_keeps_its_targets_for_the_player) {

  gameLevel.singleLife = true;

  memset(gameObjectives, 0, sizeof(gameObjectives));
  gameNumObjectives = 1;
  Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
  gameObjectives[0].count = 1;

  const char *keys = "\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"";
  Test_Mission(keys);

  ck_assert(G_MissionKeeps(&gameTeamList[TEAM_RED], "Balloon Bust"));
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_BLUE], "Balloon Bust"));
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_RED], ""));

  gameNumCaps = 1;
  Str_Copy(gameCaps[0].objective, "Balloon Bust", sizeof(gameCaps[0].objective));
  Test_Mission(keys);
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_RED], "Balloon Bust"));
  gameNumCaps = 0;

  // a level that is no mission keeps nothing
  Test_Mission("");
  ck_assert(!G_MissionKeeps(NULL, ""));
  ck_assert(!G_MissionKeeps(&gameTeamList[TEAM_RED], "Balloon Bust"));

  gameNumObjectives = 0;

} END_TEST

/**
 * @brief A bot of a mission's team does not hunt a balloon that only its player's own burning counts.
 */
START_TEST(bots_leave_a_missions_balloon_to_its_player)
  {
    gameLevel.singleLife = true;

    memset(gameObjectives, 0, sizeof(gameObjectives));
    gameNumObjectives = 1;
    Str_Copy(gameObjectives[0].name, "Balloon Bust", sizeof(gameObjectives[0].name));
    gameObjectives[0].count = 1;
    Test_Mission("\"mission_team\" \"Entente\" \"mission_objective\" \"Balloon Bust\"");

    // the field that the mission's helper gives the team stands nowhere, and the bot's alarms would look for it
    gameAerodromes[0].team = NULL;

    Test_SpawnBalloon("{ \"classname\" \"misc_balloon_team2\" \"height\" \"1500\" \"objective\" \"Balloon Bust\" }",
                      &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const Vec3 start = Vec3_Add(balloonEntity.s.origin, MakeVec3(-5000.f, 0.f, 0.f));
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), start);
    p->flying = p->departed = true;
    clients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_int_eq(p->hunt, 0);

    // and in a match, it does
    gameLevel.singleLife = false;
    gi.EntityValue = Entity_Value;
    G_InitMission();
    gi.EntityValue = Test_ChartBounds;

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&clients[0], &cmd);
    ck_assert_int_eq(p->hunt, 1);

    gameNumObjectives = 0;
  }
END_TEST

/**
 * @brief A mission still open at the time limit is lost, and one already decided stays as it is.
 */
START_TEST(mission_is_lost_out_of_time) {

  gameLevel.singleLife = true;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");

  G_AnnounceTimeLimit();
  ck_assert_str_eq(Test_MissionValue("won"), "0");
  ck_assert_str_eq(Test_MissionValue("reason"), "out of time");

  cl->persistent.frags = 1;
  ck_assert(!G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "0");

  cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_downs\" \"1\"");
  cl->persistent.frags = 1;
  ck_assert(G_CheckMission());

  G_AnnounceTimeLimit();
  ck_assert_str_eq(Test_MissionValue("won"), "1");
  ck_assert_str_eq(Test_MissionValue("reason"), "");

} END_TEST

/**
 * @brief A mission's flights are not to be claimed: its player flies their own aircraft.
 */
START_TEST(mission_keeps_its_flights) {

  memset(&gameScenario, 0, sizeof(gameScenario));
  gameScenario.numFlights = 1;
  gameScenario.flights[0].aerodrome = &gameAerodromes[0];
  gameScenario.flights[0].count = 1;
  gameScenario.flights[0].state = G_FLIGHT_HOLDING;

  gameLevel.singleLife = true;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\"");
  cl->persistent.team = &gameTeamList[TEAM_RED];
  cl->entity->dead = true;

  ck_assert(!G_Flight_Claim(cl, -1));
  ck_assert_ptr_null(gameScenario.flights[0].crews[0]);

  memset(&gameScenario, 0, sizeof(gameScenario));

} END_TEST

/**
 * @brief An escort is won once enough of its flight gets home, all of it unless the mission says fewer, and lost,
 * ending the level, once too few are left who can, though their crews fly again.
 */
START_TEST(mission_escorts_a_flight) {

  GameInfoFlight *flight = &gameScenario.flights[0];
  memset(&gameScenario, 0, sizeof(gameScenario));
  gameScenario.numFlights = 1;
  Str_Copy(flight->name, "the Quirks", sizeof(flight->name));
  flight->aerodrome = &gameAerodromes[0];
  flight->count = 3;

  gameLevel.singleLife = true;
  GameClient *home = Test_Mission("\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\"");
  ck_assert(!G_CheckMission());

  // the player home before their charges: nothing is decided, and the client games are told what is still out
  G_MissionFlightEnded(home, FLIGHT_HOME);
  ck_assert(!G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "");
  ck_assert_str_eq(Test_MissionValue("escort"), "the Quirks");

  flight->home[0] = flight->home[1] = true;
  ck_assert(!G_CheckMission());

  flight->home[2] = true;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  // one of them shot down is lost, though its crew is back in the air, and home, by the time the rest are
  memset(flight->home, 0, sizeof(flight->home));
  Test_Mission("\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\"");
  flight->down[0] = true;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "0");

  // as it is where the player had yet to join
  flight->down[0] = false;
  GameClient *cl = Test_Mission("\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\"");
  cl->persistent.spectator = true;
  flight->down[0] = true;
  ck_assert(!G_CheckMission());

  flight->down[0] = false;
  cl->persistent.spectator = false;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "0");

  // of which two must get home
  const char *keys = "\"mission_team\" \"Entente\" \"mission_escort\" \"the Quirks\" \"mission_escort_home\" \"2\"";
  flight->down[0] = false;
  Test_Mission(keys);
  flight->down[0] = true;
  ck_assert(!G_CheckMission());
  flight->down[0] = false;

  flight->home[0] = flight->home[1] = true;
  ck_assert(!G_CheckMission());

  flight->home[2] = true;
  ck_assert(G_CheckMission());
  ck_assert_str_eq(Test_MissionValue("won"), "1");

  memset(&gameScenario, 0, sizeof(gameScenario));

} END_TEST

int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  const char *data = getenv("ACES_DATA") ?: ACES_DATA_DEFAULT;
  if (!Test_LoadAircraft(data)) {
    fprintf(stderr, "check_g_aces: the aircraft in %s did not all load: set ACES_DATA to aces-data's target/aces\n", data);

    // a checkout of Quetoo alone has no aces-data to fly, which skips the suite, as automake's 77 says;
    // CI fetches it, and fails without it
    return getenv("CI") ? 1 : 77;
  }

  TCase *tcase = tcase_create("check_g_aces");
  tcase_add_checked_fixture(tcase, setup, NULL);
  tcase_set_timeout(tcase, 60);

  tcase_add_test(tcase, spawn_point_taken_a_moment_ago);
  tcase_add_test(tcase, spawn_point_in_the_way);
  tcase_add_test(tcase, spawn_names_aerodrome);
  tcase_add_test(tcase, spawn_point_taken_this_frame);
  tcase_add_test(tcase, spawn_point_taken_this_frame_lifted);
  tcase_add_test(tcase, spawn_any_is_an_open_aerodrome);
  tcase_add_test(tcase, spawn_none_open);
  tcase_add_test(tcase, spawn_team_play);
  tcase_add_test(tcase, spawn_aircraft_is_asked);
  tcase_add_test(tcase, client_info_is_the_aircraft);
  tcase_add_test(tcase, spawn_aircraft_is_kept);
  tcase_add_test(tcase, bot_crews_two_seater);
  tcase_add_test(tcase, spawn_aircraft_is_the_teams);
  tcase_add_test(tcase, airship_is_flown_by_a_flight_alone);
  tcase_add_test(tcase, roster_flies_where_offered);
  tcase_add_test(tcase, match_draws_airmen_and_an_ace_a_team);
  tcase_add_test(tcase, one_bot_in_eight_is_an_ace);
  tcase_add_test(tcase, matches_draw_airmen_and_an_ace_a_team);
  tcase_add_test(tcase, aircraft_choices);
  tcase_add_test(tcase, spawn_aircraft_clears_wakes);
  tcase_add_test(tcase, wreck_windmills_with_the_air);
  tcase_add_test(tcase, bot_prefers_its_machines);
  tcase_add_test(tcase, scenario_flights_have_their_aerodromes);
  tcase_add_test(tcase, scenario_aircraft_sets);
  tcase_add_test(tcase, sortie_keeps_every_aircraft_and_raids_from_every_field);
  tcase_add_test(tcase, scenario_idles_aerodrome);
  tcase_add_test(tcase, hangar_box);
  tcase_add_test(tcase, hangar_slope);
  tcase_add_test(tcase, loadout_clamps);
  tcase_add_test(tcase, kill_credit_goes_to_the_most_damage);
  tcase_add_test(tcase, gunner_killed_in_flight_dies);
  tcase_add_test(tcase, pilot_sits_at_ease);
  tcase_add_test(tcase, kill_and_assist_credit);
  tcase_add_test(tcase, no_assist_against_a_teammate);
  tcase_add_test(tcase, kill_credit_team_and_self);
  tcase_add_test(tcase, results_are_posted_once);
  tcase_add_test(tcase, weapons_have_their_own_names);
  tcase_add_test(tcase, is_flying);
  tcase_add_test(tcase, engine_stopped_for_good);
  tcase_add_test(tcase, engine_starves_under_negative_g);
  tcase_add_test(tcase, engine_starts_by_its_magnetos);
  tcase_add_test(tcase, engine_mixture_is_sent);
  tcase_add_test(tcase, engine_holds_its_band_at_height);
  tcase_add_test(tcase, aircraft_swap_in_flight);
  tcase_add_test(tcase, aircraft_swap_needs_cheats);
  tcase_add_test(tcase, aircraft_swap_on_the_ground);
  tcase_add_test(tcase, artillery_cycles_its_targets);
  tcase_add_test(tcase, nest_swings_at_the_rate_its_mount_allows);
  tcase_add_test(tcase, nest_loses_an_aircraft_that_crosses_close);
  tcase_add_test(tcase, bot_leader_escorts_a_crew);
  tcase_add_test(tcase, bot_looks_behind_by_its_awareness);
  tcase_add_test(tcase, bot_skirts_a_cloud_across_its_course);
  tcase_add_test(tcase, bot_is_lost_in_a_cloud);
  tcase_add_test(tcase, bot_breaks_for_a_cloud_only_when_chased);
  tcase_add_test(tcase, bot_looks_back_at_its_tail);
  tcase_add_test(tcase, novice_panics_under_the_guns);
  tcase_add_test(tcase, bot_fires_as_far_off_as_its_aggression);
  tcase_add_test(tcase, bot_leaves_a_burning_aircraft);
  tcase_add_test(tcase, artillery_destroyed_scores_once);
  tcase_add_test(tcase, artillery_points_and_friendly_fire);
  tcase_add_test(tcase, artillery_cover);
  tcase_add_test(tcase, second_trigger_fires_the_side_lewis);
  tcase_add_test(tcase, bomb_salvo);
  tcase_add_test(tcase, bomb_carries_its_type);
  tcase_add_test(tcase, bomb_bursts_on_water);
  tcase_add_test(tcase, balloon_bounds_turn_with_its_heading);
  tcase_add_test(tcase, balloon_burns_and_scores_once);
  tcase_add_test(tcase, balloon_burns_where_it_caught);
  tcase_add_test(tcase, balloon_friendly_fire);
  tcase_add_test(tcase, gunner_engages_balloons_when_free);
  tcase_add_test(tcase, gunner_faces_before_he_fires);
  tcase_add_test(tcase, gunner_runs_out_of_rounds);
  tcase_add_test(tcase, gunner_serves_two_guns);
  tcase_add_test(tcase, destruction_scores_by_damage);
  tcase_add_test(tcase, aaa_stands_as_artillery);
  tcase_add_test(tcase, aaa_engages_the_enemy_in_the_air);
  tcase_add_test(tcase, aaa_holds_fire_near_its_own);
  tcase_add_test(tcase, aaa_lets_a_passing_flight_by);
  tcase_add_test(tcase, aaa_sees_by_the_light);
  tcase_add_test(tcase, level_music_is_shared_by_the_teams);
  tcase_add_test(tcase, searchlight_finds_and_holds);
  tcase_add_test(tcase, aaa_spares_its_own);
  tcase_add_test(tcase, burst_errs_whichever_way_it_points);
  tcase_add_test(tcase, machine_gun_nest_fires_bursts);
  tcase_add_test(tcase, machine_gun_nest_fires_across_the_front);
  tcase_add_test(tcase, bomb_impact);
  tcase_add_test(tcase, artillery_obituary);
  tcase_add_test(tcase, crash_sent_at_impact);
  tcase_add_test(tcase, crash_wreck_settles);
  tcase_add_test(tcase, airship_wreck_lies_on_a_roof_under_its_stern);
  tcase_add_test(tcase, crash_wreck_sinks);
  tcase_add_test(tcase, objective_score_and_limit);
  tcase_add_test(tcase, last_minute_of_a_match);
  tcase_add_test(tcase, time_limit_winner);
  tcase_add_test(tcase, cap_spawns_as_a_cylinder);
  tcase_add_test(tcase, cap_held_by_the_greater_number);
  tcase_add_test(tcase, cap_scores_a_minute_unbroken);
  tcase_add_test(tcase, aerodrome_bombed_closes_and_reopens);
  tcase_add_test(tcase, objective_spawns_and_counts_its_members);
  tcase_add_test(tcase, objective_completed_by_a_team);
  tcase_add_test(tcase, team_card_shows_points_without_objectives);
  tcase_add_test(tcase, cap_scores_points_without_an_objective);
  tcase_add_test(tcase, brief_keeps_its_new_lines);
  tcase_add_test(tcase, client_commands_reach_their_handlers);
  tcase_add_test(tcase, switch_commands_set_the_stats);
  tcase_add_test(tcase, flight_parses_its_route);
  tcase_add_test(tcase, flight_without_a_target_flies_free);
  tcase_add_test(tcase, flight_flies_once_or_respawns);
  tcase_add_test(tcase, flight_lands_once_home);
  tcase_add_test(tcase, flight_reserves_its_crews_slots);
  tcase_add_test(tcase, flight_crew_evades_an_attacker);
  tcase_add_test(tcase, bot_climbs_away_from_the_edge);
  tcase_add_test(tcase, bot_attacks_a_balloon_in_passes);
  tcase_add_test(tcase, bot_climbs_out_away_from_a_hill);
  tcase_add_test(tcase, bot_turns_early_from_a_hill);
  tcase_add_test(tcase, bots_of_a_field_take_off_alike);
  tcase_add_test(tcase, bot_strafes_a_field_gun_in_passes);
  tcase_add_test(tcase, bot_holds_the_gun_that_it_strikes);
  tcase_add_test(tcase, bot_strafes_an_aircraft_on_the_ground);
  tcase_add_test(tcase, bot_goes_home_low_on_fuel);
  tcase_add_test(tcase, bot_gives_up_a_stranded_aircraft);
  tcase_add_test(tcase, bot_comes_down_as_it_nears_home);
  tcase_add_test(tcase, bot_turns_home_when_low);
  tcase_add_test(tcase, bot_goes_home_with_empty_guns);
  tcase_add_test(tcase, bot_with_a_gunner_goes_home_with_empty_guns);
  tcase_add_test(tcase, bot_with_empty_guns_bombs_before_it_goes_home);
  tcase_add_test(tcase, flight_crew_with_empty_guns_finishes_its_work);
  tcase_add_test(tcase, bot_drops_its_bombs_when_attacked);
  tcase_add_test(tcase, bot_going_home_leads_follows_and_answers_nothing);
  tcase_add_test(tcase, bot_keeps_station_on_a_player_who_leads);
  tcase_add_test(tcase, bots_share_out_the_balloons);
  tcase_add_test(tcase, bots_leave_a_missions_balloon_to_its_player);
  tcase_add_test(tcase, bot_forgets_the_last_level_edge);
  tcase_add_test(tcase, bots_decide_beside_a_player_still_loading);
  tcase_add_test(tcase, bot_banks_gently_near_the_ground);
  tcase_add_test(tcase, bot_banks_a_crew_gently);
  tcase_add_test(tcase, bot_comes_down_whole_with_a_dead_engine);
  tcase_add_test(tcase, bot_lands_with_a_damaged_elevator);
  tcase_add_test(tcase, bot_lands_from_over_its_field);
  tcase_add_test(tcase, bot_slows_before_its_final);
  tcase_add_test(tcase, bot_lands_from_within_the_map);
  tcase_add_test(tcase, bot_keeps_its_final_clear_of_the_ground);
  tcase_add_test(tcase, bot_glides_down_with_a_dead_engine);
  tcase_add_test(tcase, bot_puts_down_too_weak_to_stay_up);
  tcase_add_test(tcase, bot_bombs_a_nest_and_never_strafes_it);
  tcase_add_test(tcase, bot_comes_to_a_low_balloon_clear_of_a_nest);
  tcase_add_test(tcase, bot_keeps_a_balloon_that_it_loses_sight_of);
  tcase_add_test(tcase, bot_rejoins_within_its_climb);
  tcase_add_test(tcase, bot_rejoins_within_its_dive);
  tcase_add_test(tcase, flutter_comes_of_airspeed);
  tcase_add_test(tcase, landing_scores_where_it_ends);
  tcase_add_test(tcase, finished_flight_keeps_its_pilot);
  tcase_add_test(tcase, single_life_is_flown_once);
  tcase_add_test(tcase, mission_names_a_livery);
  tcase_add_test(tcase, mission_is_a_single_life);
  tcase_add_test(tcase, mission_finds_its_team_uncounted);
  tcase_add_test(tcase, mission_wins_by_its_downs);
  tcase_add_test(tcase, mission_ends_with_the_flight);
  tcase_add_test(tcase, mission_wins_by_its_objective);
  tcase_add_test(tcase, mission_objective_is_only_its_teams);
  tcase_add_test(tcase, mission_keeps_its_targets_for_the_player);
  tcase_add_test(tcase, mission_keeps_its_flights);
  tcase_add_test(tcase, mission_escorts_a_flight);
  tcase_add_test(tcase, mission_is_lost_out_of_time);
  tcase_add_test(tcase, campaign_missions_can_be_won);
  tcase_add_test(tcase, airborne_needs_an_aircraft);
  tcase_add_test(tcase, leaver_takes_their_credit);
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
  tcase_add_test(tcase, flight_leader_flies_its_route);
  tcase_add_test(tcase, flight_advances_and_spots);

  Suite *suite = suite_create("check_g_aces");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();

  return failed;
}
