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
 * @brief Tests of the vehicles, the cars of trains and the vessels: `func_vehicle`, `func_train` and `func_vessel`.
 */

/**
 * @brief The entity of the level's only vehicle, and what the level's ground is: the plane `z = slope * x`, flat for
 * 0, or the surface of water, which is level.
 */
static GameEntity testVehicleEntity;
static float testVehicleSlope;

/**
 * @brief A wall in that ground, as a tree's trunk is: from `x` to `x`, `height` metres above it, if any.
 */
static float testVehicleWallFrom, testVehicleWallTo, testVehicleWallHeight;
static bool testVehicleWater;

/**
 * @brief Counts the warnings that the game gave.
 */
static int32_t testVehicleWarnings;

static void Test_VehicleWarn(const char *func, const char *fmt, ...) {
  testVehicleWarnings++;
}

/**
 * @brief The models are not in CI's aces-data, whose `vehicle.json` files are all it fetches.
 */
static bool Test_VehicleExists(const char *path) {
  return true;
}

/**
 * @return The height of the level's ground at `x`.
 */
static float Test_VehicleHeight(const float x) {

  const bool wall = x >= testVehicleWallFrom && x < testVehicleWallTo;

  return testVehicleSlope * x + (wall ? testVehicleWallHeight : 0.f);
}

/**
 * @brief A trace through a level whose ground is the plane `z = slope * x`, with a wall in it if there is one, and open
 * above it, whose ground is the surface of a river if `testVehicleWater`.
 */
static CollisionTrace Test_VehicleGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  const float above = start.z - Test_VehicleHeight(start.x);
  const float below = end.z - Test_VehicleHeight(end.x);

  if (above > 0.f && below < 0.f) {
    const float fraction = above / (above - below);
    return (CollisionTrace) {
      .fraction = fraction,
      .end = Vec3_Mix(start, end, fraction),
      .plane.normal = Vec3_Up(),
      .contents = testVehicleWater ? CONTENTS_WATER : CONTENTS_SOLID,
    };
  }

  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @return The level's only vehicle, which `spawn` stands as the entity string describes it, of the team, or NULL if it
 * was dropped, in which case `testFreed` is the entity.
 */
static GameVehicle *Test_SpawnVehicle(void (*spawn)(GameEntity *, const GameTeam *), const char *string, const GameTeam *team) {

  gi.EntityValue = Entity_Value;
  gi.Trace = Test_VehicleGround;
  gi.ModelIndex = Test_ModelIndex;
  gi.FileExists = Test_VehicleExists;
  gi.LoadFile = Fs_Load;
  gi.FreeFile = Fs_Free;
  gi.EnumerateFiles = Fs_Enumerate;
  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Warn = Test_VehicleWarn;

  testVehicleWarnings = 0;
  testFreed = NULL;

  memset(gameVehicles, 0, sizeof(gameVehicles));

  memset(&testVehicleEntity, 0, sizeof(testVehicleEntity));
  testVehicleEntity.inUse = true;
  testVehicleEntity.s.number = 21;

  List *defs = Entity_LoadAll(string);
  testVehicleEntity.def = defs->head->element;
  testVehicleEntity.classname = Entity_Value(testVehicleEntity.def, "classname")->string;
  testVehicleEntity.s.origin = Entity_Value(testVehicleEntity.def, "origin")->vec3;
  testVehicleEntity.s.angles = MakeVec3(0.f, Entity_Value(testVehicleEntity.def, "angle")->value, 0.f);

  spawn(&testVehicleEntity, team);

  testVehicleEntity.def = NULL;
  testVehicleEntity.classname = NULL;

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  return G_Vehicle(&testVehicleEntity);
}

/**
 * @brief A vehicle stands on the ground under each of its wheels: its origin at their mean height, level on flat ground,
 * and pitched, nose up, on a slope that it faces up, rolled on one that it crosses. It is its type, in a box that bullets
 * meet it by, wears its team's skin, and may be shot at and driven through.
 */
START_TEST(vehicle_stands_on_its_wheels) {

  testVehicleSlope = 0.f;
  testVehicleWater = false;

  GameVehicle *v = Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"lorry\" \"origin\" \"100 200 1\" \"angle\" \"90\" }", NULL);
  ck_assert_ptr_nonnull(v);
  ck_assert_str_eq(v->type->name, "lorry");
  ck_assert_int_gt(testVehicleEntity.s.model1, 0);
  ck_assert_int_eq(testVehicleEntity.solid, SOLID_DEAD);
  ck_assert(testVehicleEntity.takeDamage);
  ck_assert_int_eq(testVehicleEntity.health, v->type->health);
  ck_assert_int_eq(v->points, v->type->points);
  ck_assert_int_eq(testVehicleEntity.s.VEHICLE_SKIN, VEHICLE_SKIN_CIVILIAN);

  ck_assert_float_eq_tol(testVehicleEntity.s.origin.z, 0.f, .001f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.x, 0.f, .01f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.y, 90.f, .01f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.z, 0.f, .01f);

  // its box is its type's, turned to the way it faces: the lorry is longer than it is wide, and faces north
  ck_assert_float_gt(testVehicleEntity.bounds.maxs.y - testVehicleEntity.bounds.mins.y,
                     testVehicleEntity.bounds.maxs.x - testVehicleEntity.bounds.mins.x);

  // up a slope of one in five, which it faces: nose up, and the ground under the middle of its wheels
  testVehicleSlope = .2f;
  v = Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"lorry\" \"origin\" \"100 0 20\" \"angle\" \"0\" }", NULL);
  ck_assert_ptr_nonnull(v);
  ck_assert_float_eq_tol(testVehicleEntity.s.origin.z, 20.f, .001f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.x, -Degrees(atanf(.2f)), .01f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.z, 0.f, .01f);

  // across it: level in its length, and rolled
  v = Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"lorry\" \"origin\" \"100 0 20\" \"angle\" \"90\" }", NULL);
  ck_assert_ptr_nonnull(v);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.x, 0.f, .01f);
  ck_assert_float_eq_tol(fabsf(testVehicleEntity.s.angles.z), Degrees(atanf(.2f)), .01f);
} END_TEST

/**
 * @brief A class stands for one of three kinds of type, and a vehicle that is not its class's is dropped, as is one with
 * no type, or one that is not: a warning tells of each, and its entity is freed. A team's skin follows the team's id, and
 * a type that a team did not use is warned of, and stands.
 */
START_TEST(vehicle_spawn_needs_its_type) {

  testVehicleSlope = 0.f;
  testVehicleWater = false;

  ck_assert_ptr_null(Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"origin\" \"0 0 0\" }", NULL));
  ck_assert_ptr_eq(testFreed, &testVehicleEntity);
  ck_assert_int_eq(testVehicleWarnings, 1);

  ck_assert_ptr_null(Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"zeppelin\" \"origin\" \"0 0 0\" }", NULL));
  ck_assert_ptr_eq(testFreed, &testVehicleEntity);
  ck_assert_int_ge(testVehicleWarnings, 1);

  ck_assert_ptr_null(Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"../lorry\" \"origin\" \"0 0 0\" }", NULL));
  ck_assert_ptr_eq(testFreed, &testVehicleEntity);

  // a lorry is not a vessel, nor a barge a train's car
  ck_assert_ptr_null(Test_SpawnVehicle(G_func_vessel, "{ \"classname\" \"func_vessel\" \"vehicle\" \"lorry\" \"origin\" \"0 0 0\" }", NULL));
  ck_assert_ptr_eq(testFreed, &testVehicleEntity);
  ck_assert_int_eq(testVehicleWarnings, 1);

  ck_assert_ptr_null(Test_SpawnVehicle(G_func_train_Aces, "{ \"classname\" \"func_train\" \"vehicle\" \"barge\" \"origin\" \"0 0 0\" }", NULL));
  ck_assert_ptr_eq(testFreed, &testVehicleEntity);

  // the skins, by the team's id
  gameLevel.teams = true;
  Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle_team1\" \"vehicle\" \"lorry\" \"origin\" \"0 0 0\" }", &gameTeamList[TEAM_RED]);
  ck_assert_int_eq(testVehicleEntity.s.VEHICLE_SKIN, VEHICLE_SKIN_TEAM1);
  ck_assert_int_eq(testVehicleWarnings, 0);

  Test_SpawnVehicle(G_func_train_Aces, "{ \"classname\" \"func_train_team2\" \"vehicle\" \"railcar\" \"origin\" \"0 0 0\" }", &gameTeamList[TEAM_BLUE]);
  ck_assert_int_eq(testVehicleEntity.s.VEHICLE_SKIN, VEHICLE_SKIN_TEAM2);
  ck_assert_int_eq(testVehicleWarnings, 0);
} END_TEST

/**
 * @brief A vessel floats on the water's surface, level; on dry land it is warned of, and stands where it was placed.
 */
START_TEST(vessel_floats_on_the_water) {

  testVehicleSlope = 0.f;
  testVehicleWater = true;

  GameVehicle *v = Test_SpawnVehicle(G_func_vessel, "{ \"classname\" \"func_vessel\" \"vehicle\" \"barge\" \"origin\" \"10 20 .5\" \"angle\" \"30\" }", NULL);
  ck_assert_ptr_nonnull(v);
  ck_assert_float_eq_tol(testVehicleEntity.s.origin.z, 0.f, .001f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.x, 0.f, .001f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.z, 0.f, .001f);
  ck_assert_float_eq_tol(testVehicleEntity.s.angles.y, 30.f, .001f);

  // on the ground, it is on dry land, which warns once, and it stands where it was placed
  testVehicleWater = false;
  v = Test_SpawnVehicle(G_func_vessel, "{ \"classname\" \"func_vessel\" \"vehicle\" \"barge\" \"origin\" \"10 20 .5\" }", NULL);
  ck_assert_ptr_nonnull(v);
  ck_assert_int_eq(testVehicleWarnings, 1);
  ck_assert_float_eq_tol(testVehicleEntity.s.origin.z, .5f, .001f);
} END_TEST

/**
 * @brief The enemy pilot who did it the most damage is scored its points, once, when a team's vehicle is destroyed: it
 * goes up where it stood and burns, is no more to be shot, and its flames die and it is cleared away. Under half its health it
 * smokes.
 */
START_TEST(vehicle_destroyed_scores_once) {

  testVehicleSlope = 0.f;
  testVehicleWater = false;

  GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];
  blue->persistent.team = &gameTeamList[TEAM_BLUE];
  gameLevel.teams = true;
  testFriendlyFire.value = 0.f;

  GameVehicle *v = Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle_team2\" \"vehicle\" \"staff-car\" \"origin\" \"0 0 0\" \"health\" \"100\" \"points\" \"4\" }",
                                     &gameTeamList[TEAM_BLUE]);
  ck_assert_ptr_nonnull(v);
  ck_assert_int_eq(v->points, 4);

  // a bullet damages it, and is remembered; it takes the damage, and leaves none for the generic code
  GameDamage bullet = { .attacker = &testEntities[0], .damage = 40, .flags = DMG_BULLET };
  G_Vehicle_Damage(v, &bullet);
  ck_assert_int_eq(bullet.damage, 0);
  ck_assert_int_eq(testVehicleEntity.health, 60);
  ck_assert_float_eq(v->damage[0], 40.f);
  ck_assert(!v->destroyed);
  ck_assert_int_eq(red->persistent.score, 0);
  ck_assert_int_eq(testVehicleEntity.s.effects, 0);

  // under half, it smokes
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[0], .damage = 20, .flags = DMG_BULLET });
  ck_assert(testVehicleEntity.s.effects & EF_ENGINE_SMOKE);
  ck_assert(!(testVehicleEntity.s.effects & EF_ENGINE_FIRE));

  // a blast at the last destroys it: it burns, and the pilot is scored
  gameLevel.time = 5000;
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[0], .damage = 200 });
  ck_assert(v->destroyed);
  ck_assert_int_eq(v->time, 5000);
  ck_assert_int_eq(red->persistent.score, 4);
  ck_assert_int_eq(testBlast.count, 1);
  ck_assert_int_eq(testBlast.effect, AE_VEHICLE_DESTROYED);
  ck_assert_ptr_eq(testBlast.entity, &testVehicleEntity);
  ck_assert(!testVehicleEntity.takeDamage);
  ck_assert_int_eq(testVehicleEntity.solid, SOLID_NOT);
  ck_assert_int_eq(testVehicleEntity.s.VEHICLE_SKIN, VEHICLE_SKIN_WRECK);
  ck_assert(testVehicleEntity.s.effects & EF_ENGINE_FIRE);
  ck_assert_ptr_nonnull(strstr(testBroadcast, "an enemy"));
  ck_assert_ptr_nonnull(strstr(testBroadcast, v->type->title));

  // a burning one is not scored again
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(red->persistent.score, 4);

  // its flames die at half a minute, and it is cleared away at a minute
  gameLevel.time = 5000 + 30000;
  G_Vehicle_Think(&testVehicleEntity);
  ck_assert_ptr_null(testFreed);
  ck_assert(!(testVehicleEntity.s.effects & EF_ENGINE_FIRE));
  ck_assert(testVehicleEntity.s.effects & EF_ENGINE_SMOKE);
  ck_assert_int_eq(testVehicleEntity.nextThink, 5000 + 60000);

  gameLevel.time = 5000 + 60000;
  G_Vehicle_Think(&testVehicleEntity);
  ck_assert_ptr_eq(testFreed, &testVehicleEntity);
} END_TEST

/**
 * @brief A civilian's destruction scores for no one, and costs no one anything: it is told of as a civilian's, and counts
 * toward the objective it names, for the team of the pilot who did it.
 */
START_TEST(civilian_scores_nothing) {

  testVehicleSlope = 0.f;
  testVehicleWater = false;

  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];
  gameLevel.teams = true;

  GameVehicle *v = Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"lorry\" \"origin\" \"0 0 0\" \"health\" \"10\" \"points\" \"7\" }", NULL);
  ck_assert_ptr_nonnull(v);

  testBroadcast[0] = '\0';
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[0], .damage = 10, .flags = DMG_BULLET });

  ck_assert(v->destroyed);
  ck_assert_int_eq(red->persistent.score, 0);
  ck_assert_int_eq(red->persistent.frags, 0);
  ck_assert_ptr_nonnull(strstr(testBroadcast, "a civilian"));
  ck_assert_ptr_null(strstr(testBroadcast, "an enemy"));

  // one that an objective names counts toward it, and the objective scores its own points
  G_ResetObjectives();
  Str_Copy(gameObjectives[0].name, "Barges", sizeof(gameObjectives[0].name));
  gameObjectives[0].points = 2;
  gameObjectives[0].count = 1;
  gameNumObjectives = 1;

  v = Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"lorry\" \"origin\" \"0 0 0\" \"health\" \"10\" \"objective\" \"Barges\" }", NULL);
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[0], .damage = 10, .flags = DMG_BULLET });

  ck_assert(v->destroyed);
  ck_assert_int_eq(red->persistent.score, 0);
  ck_assert_int_eq(red->persistent.objectives, 2);
} END_TEST

/**
 * @brief It takes its own team's fire as `g_friendlyFire` allows, as a gun and a parked aircraft do: none at 0, a share at
 * one half, and at 1 the whole of it, which destroys it at a team kill's cost; the enemy's is not shielded.
 */
START_TEST(vehicle_friendly_fire) {

  testVehicleSlope = 0.f;
  testVehicleWater = false;

  GameClient *blue = Test_Client(1, NULL, NULL);
  blue->persistent.team = &gameTeamList[TEAM_BLUE];
  gameLevel.teams = true;

  const char *string = "{ \"classname\" \"func_vehicle_team2\" \"vehicle\" \"lorry\" \"origin\" \"0 0 0\" \"health\" \"100\" }";
  GameVehicle *v = Test_SpawnVehicle(G_func_vehicle, string, &gameTeamList[TEAM_BLUE]);

  testFriendlyFire.value = 0.f;
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(testVehicleEntity.health, 100);
  ck_assert(!v->destroyed);
  ck_assert_float_eq(v->damage[1], 0.f);

  testFriendlyFire.value = .5f;
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[1], .damage = 40, .flags = DMG_BULLET });
  ck_assert_int_eq(testVehicleEntity.health, 80);

  testFriendlyFire.value = 1.f;
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(v->destroyed);
  ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);
  ck_assert_ptr_nonnull(strstr(testBroadcast, "their own team's"));

  // the enemy's fire is not shielded by it
  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  testFriendlyFire.value = 0.f;
  v = Test_SpawnVehicle(G_func_vehicle, string, &gameTeamList[TEAM_BLUE]);
  G_Vehicle_Damage(v, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(v->destroyed);
} END_TEST

/**
 * @brief The generic damage code finds a vehicle by its entity, and a slot of an earlier level, whose entity is another
 * thing now, is not it.
 */
START_TEST(vehicle_is_found_by_its_entity) {

  testVehicleSlope = 0.f;
  testVehicleWater = false;

  GameVehicle *v = Test_SpawnVehicle(G_func_vehicle, "{ \"classname\" \"func_vehicle\" \"vehicle\" \"wagon\" \"origin\" \"0 0 0\" }", NULL);
  ck_assert_ptr_eq(G_Vehicle(&testVehicleEntity), v);

  GameEntity other = { .inUse = true };
  ck_assert_ptr_null(G_Vehicle(&other));

  testVehicleEntity.Think = NULL;
  ck_assert_ptr_null(G_Vehicle(&testVehicleEntity));
} END_TEST

/**
 * @brief A road of three roads that meet at a junction, in the maps tool's format: road 1 runs east from a dead end at
 * x = 0 to the junction at x = 400, road 2 north from it to a dead end at y = 200, and road 3 east to a dead end at
 * x = 600; each one chain, on the road's middle, and every road that leaves the junction starts with a corner named `j2`,
 * at its centre, and every road that arrives ends with the target `j2`.
 */
static char testRoads[1 << 21];
static size_t testRoadsLength;

/**
 * @brief The map's `_rails.ent`, or `NULL` for a map without a railway.
 */
static const char *testRails;

/**
 * @brief The map's `_rivers.ent`, or `NULL` for a map without a lane for vessels.
 */
static const char *testRivers;

/**
 * @brief The height of the corners that follow: the ground's, as the road net's are, at `testRoadsSlope` metres a metre
 * east, which is the level's own where a test sets the same slope.
 */
static float testRoadsSlope;

/**
 * @brief The `net` of the corners that follow, `rail` or `river`, or `NULL` for a road's.
 */
static const char *testRoadsNet;

/**
 * @brief The width that `Test_RoadsAdd` gives its corner, in metres; 0 names none.
 */
static float testRoadsWidth;

/**
 * @brief The `wait`, in seconds, and the `speed`, in metres a second, that `Test_RoadsAdd` gives its corner; 0 names none.
 */
static float testRoadsWait, testRoadsSpeed;

static void Test_RoadsAdd(const char *name, const char *target, float x, float y) {

  char *out = testRoads + testRoadsLength;
  const size_t room = sizeof(testRoads) - testRoadsLength;

  size_t n = (size_t) snprintf(out, room, "{ \"classname\" \"path_corner\" \"targetname\" \"%s\" ", name);

  if (*target) {
    n += (size_t) snprintf(out + n, room - n, "\"target\" \"%s\" ", target);
  }

  if (testRoadsNet) {
    n += (size_t) snprintf(out + n, room - n, "\"net\" \"%s\" ", testRoadsNet);
  }

  if (testRoadsWidth > 0.f) {
    n += (size_t) snprintf(out + n, room - n, "\"width\" \"%g\" ", testRoadsWidth);
  }

  if (testRoadsWait > 0.f) {
    n += (size_t) snprintf(out + n, room - n, "\"wait\" \"%g\" ", testRoadsWait);
  }

  if (testRoadsSpeed > 0.f) {
    n += (size_t) snprintf(out + n, room - n, "\"speed\" \"%g\" ", testRoadsSpeed);
  }

  n += (size_t) snprintf(out + n, room - n, "\"origin\" \"%g %g %g\" }\n", x, y, testRoadsSlope * x);

  testRoadsLength += n;
}

static void Test_RoadsFixture(void) {

  testRoadsLength = 0;
  testRoads[0] = '\0';
  testRoadsNet = NULL;
  testRoadsWidth = 0.f;
  testRoadsWait = testRoadsSpeed = 0.f;

  // road 1, from its dead end to the junction
  Test_RoadsAdd("r1f0", "r1f1", 0.f, 0.f);
  Test_RoadsAdd("r1f1", "r1f2", 100.f, 0.f);
  Test_RoadsAdd("r1f2", "r1f3", 200.f, 0.f);
  Test_RoadsAdd("r1f3", "r1f4", 300.f, 0.f);
  Test_RoadsAdd("r1f4", "j2", 380.f, 0.f);

  // road 2, north from the junction
  Test_RoadsAdd("j2", "r2f1", 400.f, 0.f);
  Test_RoadsAdd("r2f1", "r2f2", 400.f, 100.f);
  Test_RoadsAdd("r2f2", "", 400.f, 200.f);

  // road 3, east from it
  Test_RoadsAdd("j2", "r3f1", 400.f, 0.f);
  Test_RoadsAdd("r3f1", "r3f2", 500.f, 0.f);
  Test_RoadsAdd("r3f2", "", 600.f, 0.f);
}

/**
 * @brief The `vehicle.json` of the types that only the handling test knows: the same lorry, with the handling that the
 * suffix of its name gives it.
 */
static char testOddity[512];

static const char *Test_OddityJson(const char *name) {

  const char *handling = "", *teams = "civilian";
  if (!strcmp(name, "models/vehicles/oddity/vehicle.json")) {
    handling = ", \"radius\": 12, \"gap\": 0, \"accel\": 1.5, \"brake\": 2";
  } else if (!strcmp(name, "models/vehicles/oddity-slow/vehicle.json")) {
    handling = ", \"accel\": 0";
  } else if (!strcmp(name, "models/vehicles/oddity-varied/vehicle.json")) {
    handling = ", \"variants\": 3, \"hull\": \"hull.obj\", \"parts\": []";
    teams = "civilian entente";
  } else if (!strcmp(name, "models/vehicles/oddity-toomany/vehicle.json")) {
    handling = ", \"variants\": 9";
  } else if (!strcmp(name, "models/vehicles/oddity-central/vehicle.json")) {
    teams = "central";
  } else if (!strcmp(name, "models/vehicles/oddity-loud/vehicle.json")) {
    handling = ", \"sound\": \"vehicles/oddity\", \"hull\": \"hull.obj\", \"parts\": []";
  } else if (strcmp(name, "models/vehicles/oddity-plain/vehicle.json")) {
    return NULL;
  }

  snprintf(testOddity, sizeof(testOddity),
           "{ \"title\": \"oddity\", \"kind\": \"road\", \"served\": [1914, 1918], \"teams\": \"%s\", \"health\": 10, "
           "\"points\": 1, \"mins\": [-3, -1, 0], \"maxs\": [3, 1, 2], \"wheelbase\": 3, \"track\": 1.5, \"length\": 6, "
           "\"speed\": 5%s }", teams, handling);

  return testOddity;
}

static int64_t Test_RoadsLoadFile(const char *name, void **buffer) {

  const char *oddity = Test_OddityJson(name);
  if (oddity) {
    *buffer = testOddity;
    return (int64_t) strlen(oddity);
  }

  if (!strcmp(name, "scenarios/fixture/_roads.ent")) {
    *buffer = testRoads;
    return (int64_t) testRoadsLength;
  }

  if (testRails && !strcmp(name, "scenarios/fixture/_rails.ent")) {
    *buffer = (void *) testRails;
    return (int64_t) strlen(testRails);
  }

  if (testRivers && !strcmp(name, "scenarios/fixture/_rivers.ent")) {
    *buffer = (void *) testRivers;
    return (int64_t) strlen(testRivers);
  }

  if (!strcmp(name, "charts/fixture/teams.dat")) {
    return Test_LoadGround(name, buffer);
  }

  return Fs_Load(name, buffer);
}

static void Test_RoadsFreeFile(void *buffer) {

  if (buffer != testRoads && buffer != testRails && buffer != testRivers && buffer != testGround && buffer != testOddity) {
    Fs_Free(buffer);
  }
}

static Entity *testRoadsWorld;

static const Entity *Test_RoadsWorldspawn(void) {
  return testRoadsWorld;
}

/**
 * @brief The vehicles that the driving tests stand, up to eight, each on the entity of its own.
 */
static GameEntity testDriveEntities[8];

/**
 * @brief Sets the level up for the driving tests: flat ground, the fixture's roads, a chart of the map whose ground
 * the tests give, and no vehicles; the level's time is 10 s.
 */
static void Test_DriveSetup(void) {

  testVehicleSlope = 0.f;
  testVehicleWater = false;
  testVehicleWallFrom = testVehicleWallTo = testVehicleWallHeight = 0.f;
  testRoadsSlope = 0.f;
  testRails = testRivers = NULL;

  gi.EntityValue = Entity_Value;
  gi.Trace = Test_VehicleGround;
  gi.ModelIndex = Test_ModelIndex;
  gi.FileExists = Test_VehicleExists;
  gi.LoadFile = Test_RoadsLoadFile;
  gi.FreeFile = Test_RoadsFreeFile;
  gi.EnumerateFiles = Fs_Enumerate;
  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Warn = Test_VehicleWarn;
  gi.LoadEntities = Entity_LoadAll;
  gi.FreeEntity = Entity_Free;
  gi.Worldspawn = Test_RoadsWorldspawn;

  if (!testRoadsWorld) {
    List *world = Entity_LoadAll("{ \"classname\" \"worldspawn\" \"chart_bounds\" \"-8000 -8000 8000 8000\" }");
    testRoadsWorld = world->head->element;
    release(world);
  }

  testVehicleWarnings = 0;
  testFreed = NULL;

  memset(gameVehicles, 0, sizeof(gameVehicles));
  memset(testDriveEntities, 0, sizeof(testDriveEntities));
  memset(testAllocatedEntities, 0, sizeof(testAllocatedEntities));
  testNumAllocatedEntities = 0;

  Str_Copy(gameLevel.name, "fixture", sizeof(gameLevel.name));
  gameLevel.time = 10000;
  gameLevel.teams = false;

  // no ground is anyone's, until a test says
  memset(testGround, 0, sizeof(testGround));

  Test_RoadsFixture();
}

/**
 * @brief Reads the roads, and each vehicle that has been spawned sets off.
 */
static void Test_DriveStart(void) {

  G_ClearRoads();
  G_LoadRoads();
  G_InitRoads();
  G_InitVehicles();
}

/**
 * @brief Forgets the ground that an earlier test charted, which the game keeps for the level of the name: it is read
 * again when the level's name has changed, and back.
 */
static void Test_DriveGround(void) {

  Str_Copy(gameLevel.name, "other", sizeof(gameLevel.name));
  (void) G_GroundTeam(Vec3_Zero());
  Str_Copy(gameLevel.name, "fixture", sizeof(gameLevel.name));
}

/**
 * @brief Spawns a vehicle on the nth entity, from the keys that follow its class and type, which `Test_DriveSetup` and
 * `Test_DriveStart` then set driving.
 */
static GameVehicle *Test_DriveSpawn(int32_t n, const char *classname, const GameTeam *team, const char *keys) {

  GameEntity *ent = &testDriveEntities[n];

  const char *string = va("{ \"classname\" \"%s\" %s %s }", classname, strstr(keys, "\"vehicle\"") || strstr(keys, "\"consist\"") ? "" : "\"vehicle\" \"lorry\"", keys);

  *ent = (GameEntity) { .inUse = true };
  ent->s.number = 40 + n;

  List *defs = Entity_LoadAll(string);
  ent->def = defs->head->element;
  ent->classname = Entity_Value(ent->def, "classname")->string;
  ent->s.origin = Entity_Value(ent->def, "origin")->vec3;
  ent->s.angles = MakeVec3(0.f, Entity_Value(ent->def, "angle")->value, 0.f);

  if (!strcmp(classname, "func_train")) {
    G_func_train_Aces(ent, team);
  } else if (!strcmp(classname, "func_vessel")) {
    G_func_vessel(ent, team);
  } else {
    G_func_vehicle(ent, team);
  }

  // the cars of a consist, which the game allocated, shared the entity's keys, which are gone
  ent->def = NULL;
  ent->classname = NULL;

  for (int32_t i = 0; i < testNumAllocatedEntities; i++) {
    testAllocatedEntities[i].def = NULL;
    testAllocatedEntities[i].classname = NULL;
  }

  Entity_Free(defs->head->element);
  release(defs);

  return G_Vehicle(ent);
}

/**
 * @brief Runs the level's frames, 25 ms each, as the game does: each entity whose time has come thinks.
 */
static void Test_DriveFrames(int32_t frames, void (*each)(void)) {

  for (int32_t f = 0; f < frames; f++) {

    gameLevel.time += 25;

    // the vehicles that were set down, and the cars that a consist made
    for (size_t i = 0; i < lengthof(testDriveEntities) + lengthof(testAllocatedEntities); i++) {

      GameEntity *ent = i < lengthof(testDriveEntities) ? &testDriveEntities[i] : &testAllocatedEntities[i - lengthof(testDriveEntities)];
      if (ent->inUse && ent->nextThink && ent->nextThink <= gameLevel.time + 1) {
        ent->nextThink = 0;
        ent->Think(ent);
      }
    }

    if (each) {
      each();
    }
  }
}

/**
 * @return True if the place `a` leads to the place `b`, and `b` leads back.
 */
static bool Test_Linked(int32_t a, int32_t b) {

  bool there = false, back = false;

  for (int32_t i = 0; i < gameCorners[a].numLinks; i++) {
    there |= gameCorners[a].links[i] == b;
  }
  for (int32_t i = 0; i < gameCorners[b].numLinks; i++) {
    back |= gameCorners[b].links[i] == a;
  }

  return there && back;
}

/**
 * @brief The corners that the maps tool wrote are read into a table, and not spawned: a road is one chain, and each
 * corner leads to the one that it targets and to the one that targets it, so that it is driven either way. The corners
 * that share a name are one place, a junction, which the first of them is, and the roads that meet there are all its links.
 * A link to a name that is none's is warned of, once. A scenario's own corner joins the same table, with its speed, its
 * wait and its net, and its entity is freed. A level holds no more than its cap.
 */
START_TEST(road_table_links_the_corners) {

  Test_DriveSetup();

  G_ClearRoads();
  G_LoadRoads();
  G_InitRoads();

  ck_assert_int_eq(gameNumCorners, 11);
  ck_assert_int_eq(testVehicleWarnings, 0);

  // a corner of the road's middle leads to the one before it and the one after
  const int32_t f1 = G_Corner("r1f1");
  ck_assert_int_ge(f1, 0);
  ck_assert_int_eq(gameCorners[f1].numLinks, 2);
  ck_assert(Test_Linked(f1, G_Corner("r1f0")));
  ck_assert(Test_Linked(f1, G_Corner("r1f2")));
  ck_assert_float_eq(gameCorners[f1].origin.x, 100.f);
  ck_assert_float_eq(gameCorners[f1].origin.y, 0.f);
  ck_assert_int_eq(gameCorners[f1].kind, PM_VEHICLE_ROAD);

  // a dead end leads back, and only back
  const int32_t end = G_Corner("r2f2");
  ck_assert_int_eq(gameCorners[end].numLinks, 1);
  ck_assert(Test_Linked(end, G_Corner("r2f1")));

  // the junction is one place, the first of its corners, which the road that arrives names, and the two that leave lead from
  const int32_t j2 = G_Corner("j2");
  ck_assert_int_eq(gameCorners[j2].numLinks, 3);
  ck_assert(Test_Linked(j2, G_Corner("r1f4")));
  ck_assert(Test_Linked(j2, G_Corner("r2f1")));
  ck_assert(Test_Linked(j2, G_Corner("r3f1")));
  ck_assert_float_eq(gameCorners[j2].origin.x, 400.f);

  int32_t joined = 0;
  for (int32_t i = 0; i < gameNumCorners; i++) {
    if (!strcmp(gameCorners[i].name, "j2")) {
      joined++;
      ck_assert(i == j2 || gameCorners[i].numLinks == 0);
    }
  }
  ck_assert_int_eq(joined, 2);

  ck_assert_int_eq(G_Corner("nothing"), -1);
  ck_assert_int_eq(G_Corner(""), -1);

  // a scenario's own corner, by hand, whose target is none's, which warns once
  GameEntity ent = { .inUse = true };
  List *defs = Entity_LoadAll("{ \"classname\" \"path_corner\" \"targetname\" \"quay\" \"target\" \"nowhere\" \"speed\" \"2\" \"wait\" \"3\" \"net\" \"rail\" \"origin\" \"5 6 7\" }");
  ent.def = defs->head->element;
  ent.classname = "path_corner";
  ent.s.origin = MakeVec3(5.f, 6.f, 7.f);
  G_path_corner(&ent);
  Entity_Free(defs->head->element);
  release(defs);

  ck_assert_ptr_eq(testFreed, &ent);
  ck_assert_int_eq(gameNumCorners, 12);

  testVehicleWarnings = 0;
  G_InitRoads();
  ck_assert_int_eq(testVehicleWarnings, 1);

  const GameCorner *quay = &gameCorners[G_Corner("quay")];
  ck_assert_int_eq(quay->numLinks, 0);
  ck_assert_float_eq(quay->speed, 2.f);
  ck_assert_uint_eq(quay->wait, 3000);
  ck_assert_int_eq(quay->kind, PM_VEHICLE_RAIL);
  ck_assert_float_eq(quay->origin.z, 7.f);

  // sixteen thousand corners and some are a level's
  testRoadsLength = 0;
  for (int32_t i = 0; i < G_MAX_CORNERS + 6; i++) {
    Test_RoadsAdd(va("c%d", i), i + 1 < G_MAX_CORNERS ? va("c%d", i + 1) : "", (float) i, 0.f);
  }

  testVehicleWarnings = 0;
  G_ClearRoads();
  G_LoadRoads();
  G_InitRoads();

  ck_assert_int_eq(gameNumCorners, G_MAX_CORNERS);
  ck_assert_int_eq(testVehicleWarnings, 1);
  ck_assert(Test_Linked(G_Corner("c16000"), G_Corner("c16001")));
} END_TEST

/**
 * @brief A map's railway, its `_rails.ent`, joins the table of its roads, a net of its own: its corners lead to each other
 * and to no road.
 */
START_TEST(map_railway_joins_the_roads) {

  Test_DriveSetup();

  testRails = "{ \"classname\" \"path_corner\" \"targetname\" \"west1\" \"target\" \"west2\" \"net\" \"rail\" \"origin\" \"0 50 0\" }\n"
              "{ \"classname\" \"path_corner\" \"targetname\" \"west2\" \"net\" \"rail\" \"origin\" \"100 50 0\" }\n";

  G_ClearRoads();
  G_LoadRoads();
  G_InitRoads();

  ck_assert_int_eq(gameNumCorners, 13);
  ck_assert_int_eq(testVehicleWarnings, 0);

  const int32_t west1 = G_Corner("west1"), west2 = G_Corner("west2");
  ck_assert_int_ge(west1, 0);
  ck_assert_int_ge(west2, 0);
  ck_assert_int_eq(gameCorners[west1].kind, PM_VEHICLE_RAIL);
  ck_assert_int_eq(gameCorners[west1].numLinks, 1);
  ck_assert(Test_Linked(west1, west2));
  ck_assert_int_eq(gameCorners[west2].numLinks, 1);
  ck_assert(Test_Linked(west2, west1));

  ck_assert_int_eq(gameCorners[G_Corner("r1f1")].kind, PM_VEHICLE_ROAD);

} END_TEST

/**
 * @brief A map's river lane, `_rivers.ent`, is read with its roads and its railway: its corners are the water's, and are
 * chained as the others are.
 */
START_TEST(map_river_lane_is_read) {

  Test_DriveSetup();

  testRivers = "{ \"classname\" \"path_corner\" \"targetname\" \"river1\" \"target\" \"river2\" \"net\" \"river\" \"origin\" \"0 50 0\" }\n"
               "{ \"classname\" \"path_corner\" \"targetname\" \"river2\" \"net\" \"river\" \"origin\" \"100 50 0\" }\n";

  G_ClearRoads();
  G_LoadRoads();
  G_InitRoads();

  ck_assert_int_eq(gameNumCorners, 13);
  ck_assert_int_eq(testVehicleWarnings, 0);

  const int32_t river1 = G_Corner("river1"), river2 = G_Corner("river2");
  ck_assert_int_ge(river1, 0);
  ck_assert_int_ge(river2, 0);
  ck_assert_int_eq(gameCorners[river1].kind, PM_VEHICLE_WATER);
  ck_assert(Test_Linked(river1, river2));
  ck_assert(Test_Linked(river2, river1));

} END_TEST

/**
 * @brief A vehicle drives at the road's height, and stands on the ground that it finds within reach of it: up a hill that
 * the road climbs, and level past a wall that is in its way. The road's own height is its guide, and not the height that
 * it was last stood at, which would leave it ten metres inside the hill when the wall is past. One that is put a little
 * off the ground is stood on it.
 */
START_TEST(vehicle_follows_the_road_over_the_ground) {

  Test_DriveSetup();

  // a hill of one in six that the road is laid up, and a wall of 12 metres across the road, and 60 along it, as a long barn is
  testVehicleSlope = testRoadsSlope = 1.f / 6.f;
  testVehicleWallFrom = 100.f;
  testVehicleWallTo = 160.f;
  testVehicleWallHeight = 12.f;

  Test_RoadsFixture();

  GameVehicle *v = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"0 -2.5 -9\" \"target\" \"r1f1\"");
  ck_assert_ptr_nonnull(v);

  // put 9 metres into the hill, it is stood on the ground by the spawn
  ck_assert_float_eq_tol(testDriveEntities[0].s.origin.z, 0.f, .001f);
  ck_assert_int_eq(testVehicleWarnings, 0);

  Test_DriveStart();

  const GameEntity *ent = &testDriveEntities[0];

  float maxOff = 0.f, maxPitch = 0.f;
  bool onTheTrunk = false;

  for (int32_t i = 0; ent->s.origin.x < 300.f && i < 4 * 20 * 90; i++) {
    Test_DriveFrames(1, NULL);

    const float x = ent->s.origin.x;
    const float road = testRoadsSlope * x;

    maxPitch = Maxf(maxPitch, fabsf(ent->s.angles.x));

    // it is on the ground, or at the road's height where there is a wall in the way: never on top of it, nor in the hill
    if (x < 90.f || x > 170.f) {
      maxOff = Maxf(maxOff, fabsf(ent->s.origin.z - road));
    } else {
      onTheTrunk |= ent->s.origin.z > road + 6.f;
    }
  }

  ck_assert_float_ge(ent->s.origin.x, 300.f);
  ck_assert_float_lt(maxOff, .1f);
  ck_assert(!onTheTrunk);

  // nose up the hill, and no more than the hill's one in six
  ck_assert_float_lt(maxPitch, 12.f);
  ck_assert_float_ge(maxPitch, 8.f);
  ck_assert_int_eq(testVehicleWarnings, 0);
} END_TEST

/**
 * @brief A vehicle that has a corner to drive to drives the road: down its right side, a lane to the right of the
 * corners, on the ground, at its speed, and round the corners that it comes to by a curve that it steers by no faster
 * than its wheels turn.
 */
START_TEST(vehicle_drives_the_lane) {

  Test_DriveSetup();

  GameVehicle *v = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"0 -2.5 0\" \"target\" \"r1f1\"");
  ck_assert_ptr_nonnull(v);
  Test_DriveStart();
  ck_assert(v->driving);
  ck_assert_int_gt(testDriveEntities[0].nextThink, 0);

  const GameEntity *ent = &testDriveEntities[0];

  float yaw = 0.f, maxTurn = 0.f, maxOff = 0.f, topSpeed = 0.f;
  for (int32_t i = 0; i < 4 * 20 * 45; i++) {

    const Vec3 before = ent->s.origin;
    Test_DriveFrames(1, NULL);

    // on the first road, in the lane, until it nears the junction
    if (ent->s.origin.x < 380.f) {
      maxOff = Maxf(maxOff, fabsf(ent->s.origin.y + v->lane));
    }

    maxTurn = Maxf(maxTurn, fabsf(AngleDelta(yaw, ent->s.angles.y)));
    yaw = ent->s.angles.y;
    topSpeed = Maxf(topSpeed, v->speed);

    ck_assert_float_eq_tol(ent->s.origin.z, 0.f, .001f);
    ck_assert_float_lt(Vec3_Distance(before, ent->s.origin), 1.f);
  }

  // it has gone a long way, at its type's speed, and straight
  ck_assert_float_gt(ent->s.origin.x, 400.f);
  ck_assert_float_lt(maxOff, .05f);
  ck_assert_float_le(topSpeed, v->type->speed + .001f);
  ck_assert_float_ge(topSpeed, v->type->speed - .001f);

  // however sharp the junction, it is never turned faster than its wheels turn it: 120 degrees a second, 12 in a move
  ck_assert_float_le(maxTurn, 12.5f);
} END_TEST

/**
 * @brief A quarter of a corner's `width` is how far to the right of it a vehicle drives there: a straight road of corners that
 * name 6 is driven 1.5 metres from its middle, and one that names none, 2.5.
 */
START_TEST(corner_width_sets_the_lane) {

  Test_DriveSetup();
  Test_RoadsFixture();

  testRoadsWidth = 6.f;
  Test_RoadsAdd("l0", "l1", 0.f, 0.f);
  Test_RoadsAdd("l1", "l2", 100.f, 0.f);
  Test_RoadsAdd("l2", "l3", 200.f, 0.f);
  testRoadsWidth = 0.f;
  Test_RoadsAdd("l3", "l4", 300.f, 0.f);
  Test_RoadsAdd("l4", "", 400.f, 0.f);

  GameVehicle *v = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"0 -1.5 0\" \"target\" \"l1\"");
  ck_assert_ptr_nonnull(v);
  Test_DriveStart();

  const GameEntity *ent = &testDriveEntities[0];

  float narrow = 0.f, wide = 0.f;
  for (int32_t i = 0; i < 4 * 20 * 60 && v->driving && ent->s.origin.x < 380.f; i++) {
    Test_DriveFrames(1, NULL);

    if (ent->s.origin.x > 20.f && ent->s.origin.x < 180.f) {
      narrow = Maxf(narrow, fabsf(ent->s.origin.y + 1.5f));
    }
    if (ent->s.origin.x > 340.f) {
      wide = Maxf(wide, fabsf(ent->s.origin.y + G_VEHICLE_LANE));
    }
  }

  ck_assert_float_gt(ent->s.origin.x, 340.f);
  ck_assert_float_lt(narrow, .05f);
  ck_assert_float_lt(wide, .05f);
}
END_TEST

/**
 * @brief A junction is as wide as the widest of the roads that meet it, whichever of its corners names it: a vehicle there
 * drives a quarter of that to the right.
 */
START_TEST(junction_is_as_wide_as_its_widest_road) {

  Test_DriveSetup();
  Test_RoadsFixture();

  testRoadsWidth = 6.f;
  Test_RoadsAdd("w0", "j9", 0.f, 0.f);
  Test_RoadsAdd("j9", "w1", 100.f, 0.f);
  testRoadsWidth = 8.f;
  Test_RoadsAdd("j9", "w2", 100.f, 0.f);
  testRoadsWidth = 6.f;
  Test_RoadsAdd("w1", "", 200.f, 0.f);
  testRoadsWidth = 8.f;
  Test_RoadsAdd("w2", "", 100.f, 100.f);

  G_ClearRoads();
  G_LoadRoads();
  G_InitRoads();

  ck_assert_float_eq(gameCorners[G_Corner("j9")].width, 8.f);
  ck_assert_float_eq(gameCorners[G_Corner("w0")].width, 6.f);
  ck_assert_float_eq(gameCorners[G_Corner("w2")].width, 8.f);
}
END_TEST

/**
 * @brief A vehicle that comes to a fork takes either of the roads on, and never the one that leads back the way that it
 * came, or it would turn round at every junction.
 */
START_TEST(fork_never_turns_back) {

  int32_t north = 0, east = 0, back = 0;

  for (int32_t trial = 0; trial < 32; trial++) {

    Test_DriveSetup();
    Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"300 -2.5 0\" \"target\" \"r1f4\"");
    Test_DriveStart();

    // far enough to have taken the fork, and gone some way up the road that it took
    Test_DriveFrames(4 * 20 * 18, NULL);

    const Vec3 at = testDriveEntities[0].s.origin;
    if (at.x > 410.f) {
      east++;
    } else if (at.y > 20.f) {
      north++;
    } else {
      back++;
    }
  }

  ck_assert_int_eq(back, 0);
  ck_assert_int_ge(north, 3);
  ck_assert_int_ge(east, 3);
}
END_TEST

/**
 * @brief A vehicle drives to the right of the road's middle, so that those that meet pass one another with the width of
 * two lanes between them, and neither slows: there is no sensing in it, but where they drive. Set down on the middle, it
 * steers onto its lane.
 */
START_TEST(oncoming_vehicles_pass_on_their_right) {

  Test_DriveSetup();

  GameVehicle *east = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"0 0 0\" \"target\" \"r1f1\"");
  GameVehicle *west = Test_DriveSpawn(1, "func_vehicle", NULL, "\"origin\" \"300 0 0\" \"angle\" \"180\" \"target\" \"r1f2\"");
  Test_DriveStart();

  ck_assert(east->driving);
  ck_assert(west->driving);
  ck_assert_float_eq(east->lane, G_VEHICLE_LANE);

  const GameEntity *a = &testDriveEntities[0], *b = &testDriveEntities[1];

  float closest = FLT_MAX, slowest = FLT_MAX;
  bool passed = false;

  for (int32_t i = 0; i < 4 * 20 * 14; i++) {
    Test_DriveFrames(1, NULL);

    // before the junction, which is 380 m on
    if (a->s.origin.x < 360.f) {
      closest = Minf(closest, Vec3_Distance(a->s.origin, b->s.origin));
    }

    // the two, a few seconds after they have set off
    if (i > 4 * 20 * 4 && a->s.origin.x < b->s.origin.x + 60.f) {
      slowest = Minf(slowest, Minf(east->speed, west->speed));
    }

    passed |= a->s.origin.x > b->s.origin.x;
  }

  ck_assert(passed);
  ck_assert_float_ge(closest, 4.8f);
  ck_assert_float_gt(slowest, 2.f);
}
END_TEST

/**
 * @brief A vehicle rounds the corner that its own line makes, a lane to the right of the road's: inside the corner of a
 * right turn, outside a left, and on its line down the straights between them.
 */
START_TEST(vehicle_rounds_its_own_corner) {

  Test_DriveSetup();

  // east, a right turn to the south, a left turn to the east again
  testRoadsLength = 0;
  Test_RoadsAdd("p0", "p1", 0.f, 0.f);
  Test_RoadsAdd("p1", "p2", 100.f, 0.f);
  Test_RoadsAdd("p2", "p3", 100.f, -100.f);
  Test_RoadsAdd("p3", "p4", 200.f, -100.f);
  Test_RoadsAdd("p4", "", 300.f, -100.f);

  Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"0 -2.5 0\" \"target\" \"p1\"");
  Test_DriveStart();

  const GameEntity *ent = &testDriveEntities[0];

  float maxX = -FLT_MAX, apex = FLT_MAX, southOff = 0.f, eastOff = 0.f;

  for (int32_t i = 0; i < 4 * 20 * 60 && ent->s.origin.x < 290.f; i++) {
    Test_DriveFrames(1, NULL);

    const Vec3 at = ent->s.origin;

    // inside the right turn, the road's corner is at (100, 0) and its line's at (97.5, -2.5)
    if (at.y > -12.f && at.x > 80.f && at.x < 110.f) {
      apex = Minf(apex, Vec3_Distance(at, MakeVec3(97.5f, -2.5f, 0.f)));
      maxX = Maxf(maxX, at.x);
    }

    // down the south leg, which has the west side of its road, and the east leg after it the south
    if (at.y < -12.f && at.y > -90.f) {
      southOff = Maxf(southOff, fabsf(at.x - 97.5f));
    }
    if (at.x > 115.f && at.x < 190.f) {
      eastOff = Maxf(eastOff, fabsf(at.y + 102.5f));
    }
  }

  ck_assert_float_gt(ent->s.origin.x, 250.f);
  ck_assert_float_lt(southOff, .05f);
  ck_assert_float_lt(eastOff, .05f);

  // it never goes outside the line of the road's right, nor farther from the line's corner than a curve that cuts it
  ck_assert_float_lt(maxX, 97.6f);
  ck_assert_float_gt(apex, 1.5f);
  ck_assert_float_lt(apex, 2.f);
}
END_TEST

/**
 * @brief Where a road ends, a vehicle stops, comes about on the spot, and drives back on its right, across the road.
 */
START_TEST(road_end_turns_the_vehicle_round) {

  Test_DriveSetup();

  GameVehicle *v = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"40 2.5 0\" \"angle\" \"180\" \"target\" \"r1f0\"");
  Test_DriveStart();
  ck_assert(v->driving);

  const GameEntity *ent = &testDriveEntities[0];

  float minX = FLT_MAX;
  bool turned = false;

  for (int32_t i = 0; i < 4 * 20 * 20; i++) {
    Test_DriveFrames(1, NULL);

    minX = Minf(minX, ent->s.origin.x);
    turned |= v->turning;
  }

  // it went on to the end, came about, and is on the east-bound lane now, driving east
  ck_assert(turned);
  ck_assert_float_lt(minX, 3.f);
  ck_assert_float_lt(ent->s.origin.y, 0.f);
  ck_assert_float_gt(ent->s.origin.x, 30.f);
  ck_assert_float_lt(fabsf(AngleDelta(ent->s.angles.y, 0.f)), 15.f);
}
END_TEST

/**
 * @brief A team's vehicle keeps to its team's ground, and turns round at the front, which is where the next corner is
 * the enemy's, and never goes on across it.
 */
START_TEST(team_vehicle_turns_round_at_the_front) {

  Test_DriveSetup();
  gameLevel.teams = true;
  Test_DriveGround();

  // the first team's ground to the west of x = 150, and the second's beyond it
  for (int32_t row = 0; row < 512; row++) {
    for (int32_t col = 0; col < 512; col++) {
      testGround[row * 512 + col] = col < 261 ? 1 : 2;
    }
  }
  Test_DriveGround();

  GameVehicle *v = Test_DriveSpawn(0, "func_vehicle_team1", &gameTeamList[TEAM_RED], "\"origin\" \"0 -2.5 0\" \"target\" \"r1f1\"");
  Test_DriveStart();
  ck_assert(v->driving);
  ck_assert_int_eq(v->ground, 1);

  const GameEntity *ent = &testDriveEntities[0];

  float maxX = 0.f;
  bool back = false;

  for (int32_t i = 0; i < 4 * 20 * 15; i++) {
    Test_DriveFrames(1, NULL);

    maxX = Maxf(maxX, ent->s.origin.x);
    back |= ent->s.origin.x < 90.f && ent->s.origin.y > 0.f && maxX > 90.f;
  }

  // it came up to the corner at the front, and turned round there, and drove back west in the other lane
  ck_assert_float_gt(maxX, 95.f);
  ck_assert_float_lt(maxX, 102.f);
  ck_assert(back);

  // a civilian keeps to the ground it began on: the second team's, which it does not leave
  Test_DriveSetup();
  gameLevel.teams = true;
  Test_DriveGround();
  for (int32_t row = 0; row < 512; row++) {
    for (int32_t col = 0; col < 512; col++) {
      testGround[row * 512 + col] = col < 261 ? 1 : 2;
    }
  }
  Test_DriveGround();

  // west-bound at x = 300, it comes to the corner at x = 200, whose next is on the first team's ground, and turns
  v = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"300 2.5 0\" \"angle\" \"180\" \"target\" \"r1f2\"");
  Test_DriveStart();
  ck_assert_int_eq(v->ground, 2);

  float minX = 1000.f;
  for (int32_t i = 0; i < 4 * 20 * 15; i++) {
    Test_DriveFrames(1, NULL);
    minX = Minf(minX, ent->s.origin.x);
  }

  ck_assert_float_gt(minX, 195.f);
  ck_assert_float_gt(ent->s.origin.x, 205.f);
  ck_assert_float_lt(ent->s.origin.y, 0.f);
}
END_TEST

/**
 * @brief A wreck in the road holds the vehicles behind it, which stop short of it, and go on when it is cleared away.
 */
START_TEST(wreck_holds_the_road) {

  Test_DriveSetup();

  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];
  gameLevel.teams = true;

  GameVehicle *wreck = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"150 -2.5 0\" \"health\" \"10\"");
  GameVehicle *v = Test_DriveSpawn(1, "func_vehicle", NULL, "\"origin\" \"0 -2.5 0\" \"target\" \"r1f1\"");
  Test_DriveStart();
  ck_assert(!wreck->driving);
  ck_assert(v->driving);

  G_Vehicle_Damage(wreck, &(GameDamage) { .attacker = &testEntities[0], .damage = 10, .flags = DMG_BULLET });
  ck_assert(wreck->destroyed);

  const GameEntity *ent = &testDriveEntities[1];

  // it comes up behind the wreck, and stops, a lorry's length and a gap short of it
  Test_DriveFrames(4 * 20 * 40, NULL);
  ck_assert_float_lt(ent->s.origin.x, 150.f - v->type->length - 2.f);
  ck_assert_float_gt(ent->s.origin.x, 150.f - 2.f * v->type->length - 6.f);
  ck_assert_float_lt(v->speed, .1f);

  // the wreck is cleared away
  testDriveEntities[0].inUse = false;
  Test_DriveFrames(4 * 20 * 15, NULL);
  ck_assert_float_gt(ent->s.origin.x, 200.f);
}
END_TEST

/**
 * @brief The vehicles of a convoy keep their gap to the one before: a follower that is faster than its leader slows to it,
 * and never comes closer than its length and a gap, and the leader's own speed is the convoy's.
 */
START_TEST(convoy_keeps_its_gap) {

  Test_DriveSetup();

  GameVehicle *leader = Test_DriveSpawn(0, "func_vehicle", NULL, "\"origin\" \"60 -2.5 0\" \"target\" \"r1f1\" \"group\" \"supply\" \"speed\" \"3\"");
  GameVehicle *follower = Test_DriveSpawn(1, "func_vehicle", NULL, "\"origin\" \"0 -2.5 0\" \"target\" \"r1f1\" \"group\" \"supply\"");
  Test_DriveStart();

  ck_assert_int_eq(leader->ahead, -1);
  ck_assert_int_eq(follower->ahead, (int32_t) (leader - gameVehicles));

  float closest = FLT_MAX;
  for (int32_t i = 0; i < 4 * 20 * 30; i++) {
    Test_DriveFrames(1, NULL);

    closest = Minf(closest, Vec3_Distance(testDriveEntities[0].s.origin, testDriveEntities[1].s.origin));
  }

  // bumper to bumper, with the gap that it keeps; it drives at the leader's speed, which is slower than its own
  ck_assert_float_gt(closest, leader->type->length - .5f);
  ck_assert_float_lt(follower->speed, 3.3f);
  ck_assert_float_gt(follower->speed, 2.5f);
  ck_assert_float_gt(testDriveEntities[1].s.origin.x, 60.f);
}
END_TEST

/**
 * @brief Each vehicle thinks and moves every fourth frame, and each on its own frame of the four: of four, one moves in
 * every frame, so that the server sends a quarter of them in each. Their boxes are made as they begin, and on a straight
 * road are never sent again.
 */
START_TEST(vehicles_move_every_fourth_frame) {

  Test_DriveSetup();

  for (int32_t i = 0; i < 4; i++) {
    Test_DriveSpawn(i, "func_vehicle", NULL, va("\"origin\" \"%d -2.5 0\" \"target\" \"r1f%d\"", i * 100, i + 1));
  }
  Test_DriveStart();

  Box3 bounds[4];
  Vec3 origins[4];

  // after the first few frames each has begun; then, in every frame, exactly one of the four has moved
  Test_DriveFrames(8, NULL);
  for (int32_t i = 0; i < 4; i++) {
    bounds[i] = testDriveEntities[i].bounds;
    origins[i] = testDriveEntities[i].s.origin;
  }

  int32_t moves[4] = { 0 };
  for (int32_t f = 0; f < 20; f++) {
    Test_DriveFrames(1, NULL);

    int32_t moved = 0;
    for (int32_t i = 0; i < 4; i++) {
      if (!Vec3_Equal(origins[i], testDriveEntities[i].s.origin)) {
        origins[i] = testDriveEntities[i].s.origin;
        moves[i]++;
        moved++;
      }
      ck_assert(!memcmp(&bounds[i], &testDriveEntities[i].bounds, sizeof(Box3)));
    }

    ck_assert_int_eq(moved, 1);
  }

  for (int32_t i = 0; i < 4; i++) {
    ck_assert_int_eq(moves[i], 5);
  }
}
END_TEST

/**
 * @brief A train is one marker, and not a marker a car: the cars of one kind and team that stand within the reach of the one
 * before, however long the train, are one group, and one that is cut off and left is a group of its own. A convoy of the other
 * team that passes by, or a train of another kind, is another.
 */
START_TEST(vehicles_that_stand_together_are_one_group) {

  // a train of a locomotive and four cars, 8 metres apart, along x
  const int32_t train = 1, enemy = 2, convoy = 3;

  Vec3 origins[16];
  int32_t keys[16], groups[16];
  int32_t count = 0;

  for (int32_t i = 0; i < 5; i++) {
    origins[count] = MakeVec3(1000.f + 8.f * i, 500.f, 10.f);
    keys[count++] = train;
  }

  // a car of the enemy's train that stands among them, the other team's, which is no part of the first
  origins[count] = MakeVec3(1016.f, 500.f, 10.f);
  keys[count++] = enemy;

  // a convoy of three, 10 metres apart, a kilometre off, and another of one kind and team that is far from it
  for (int32_t i = 0; i < 3; i++) {
    origins[count] = MakeVec3(5000.f + 10.f * i, 0.f, 0.f);
    keys[count++] = convoy;
  }

  origins[count] = MakeVec3(-3000.f, 0.f, 0.f);
  keys[count++] = convoy;

  ck_assert_int_eq(Pm_VehicleGroups(origins, keys, count, PM_VEHICLE_TRAIN_REACH, groups), 4);

  for (int32_t i = 0; i < 5; i++) {
    ck_assert_int_eq(groups[i], 0);
  }

  ck_assert_int_eq(groups[5], 5);
  ck_assert_int_eq(groups[6], 6);
  ck_assert_int_eq(groups[7], 6);
  ck_assert_int_eq(groups[8], 6);
  ck_assert_int_eq(groups[9], 9);

  // a chain is one group however long: each is within reach of the next, and none is of the first
  count = 0;
  for (int32_t i = 0; i < 12; i++) {
    origins[count] = MakeVec3(8.f * i, 0.f, 0.f);
    keys[count++] = train;
  }
  ck_assert_int_eq(Pm_VehicleGroups(origins, keys, count, PM_VEHICLE_TRAIN_REACH, groups), 1);

  // a car cut off from the rest, which the train drove away from, is a group of its own once it is out of reach
  origins[count - 1] = MakeVec3(8.f * 11.f + PM_VEHICLE_TRAIN_REACH + 1.f, 0.f, 0.f);
  ck_assert_int_eq(Pm_VehicleGroups(origins, keys, count, PM_VEHICLE_TRAIN_REACH, groups), 2);
  ck_assert_int_eq(groups[count - 1], count - 1);

  // the groups meet by a vehicle that stands between them, listed after both: the lower index is the group's
  Vec3 meet[3] = { MakeVec3(0.f, 0.f, 0.f), MakeVec3(50.f, 0.f, 0.f), MakeVec3(25.f, 0.f, 0.f) };
  const int32_t same[3] = { 1, 1, 1 };
  ck_assert_int_eq(Pm_VehicleGroups(meet, same, 3, PM_VEHICLE_TRAIN_REACH, groups), 1);
  ck_assert_int_eq(groups[0] + groups[1] + groups[2], 0);

  ck_assert_int_eq(Pm_VehicleGroups(meet, same, 0, PM_VEHICLE_TRAIN_REACH, groups), 0);
}
END_TEST

/**
 * @brief The client game draws a vehicle on the line through its states, which come every `PM_VEHICLE_INTERVAL`, each at the
 * time of the server's frame that it came in, a `PM_VEHICLE_DELAY` behind: the angles the short way round, a state that
 * has not changed is no new one, and one that jumps, a new entity, or one that has come back into the frame is drawn as it
 * stands, so that a demo that seeks does not smear a vehicle across the map.
 */
START_TEST(vehicle_is_drawn_between_its_states) {

  PMoveVehicleSmooth s = { 0 };
  Vec3 origin, angles;

  const Vec3 s0 = MakeVec3(10.f, 0.f, 0.f), s1 = MakeVec3(10.6f, 0.f, 0.f), s2 = MakeVec3(11.2f, 0.f, 0.f);
  const Vec3 a0 = MakeVec3(0.f, 90.f, 0.f), a1 = MakeVec3(0.f, 100.f, 0.f);

  // the first state is drawn as it is, whenever
  Pm_VehicleSmooth(&s, s0, a0, 1000, 1000, false, &origin, &angles);
  ck_assert_float_eq(origin.x, 10.f);
  ck_assert_float_eq(angles.y, 90.f);

  // the second comes an interval later; the line through them is drawn a delay behind, and before it begins, the first is
  Pm_VehicleSmooth(&s, s1, a1, 1100, 1100, false, &origin, &angles);
  ck_assert_float_eq(origin.x, 10.f);

  Pm_VehicleSmooth(&s, s1, a1, 1100, 1100 + PM_VEHICLE_DELAY - PM_VEHICLE_INTERVAL / 2, false, &origin, &angles);
  ck_assert_float_eq_tol(origin.x, 10.3f, .001f);
  ck_assert_float_eq_tol(angles.y, 95.f, .001f);

  // and it is at the state a delay after the frame that it came in
  Pm_VehicleSmooth(&s, s1, a1, 1100, 1100 + PM_VEHICLE_DELAY, false, &origin, &angles);
  ck_assert_float_eq_tol(origin.x, 10.6f, .001f);

  // after the newest it holds there, for as long as no state comes
  Pm_VehicleSmooth(&s, s1, a1, 1100, 1100 + PM_VEHICLE_DELAY + 100, false, &origin, &angles);
  ck_assert_float_eq_tol(origin.x, 10.6f, .001f);

  // the next comes; the line goes on through it
  Pm_VehicleSmooth(&s, s2, a1, 1200, 1200 + PM_VEHICLE_DELAY - PM_VEHICLE_INTERVAL / 2, false, &origin, &angles);
  ck_assert_float_eq_tol(origin.x, 10.9f, .001f);

  // no frame draws one backwards: the drawn origin only grows with the time
  float last = 0.f;
  for (uint32_t now = 1275; now < 1275 + 3 * PM_VEHICLE_INTERVAL; now += 7) {
    Pm_VehicleSmooth(&s, s2, a1, 1200, now, false, &origin, &angles);
    ck_assert_float_ge(origin.x, last);
    last = origin.x;
  }
  ck_assert_float_eq_tol(origin.x, 11.2f, .001f);

  // a yaw from 350 to 10 passes through 0, and not through 180
  s = (PMoveVehicleSmooth) { 0 };
  Pm_VehicleSmooth(&s, Vec3_Zero(), MakeVec3(0.f, 350.f, 0.f), 0, 0, false, &origin, &angles);
  Pm_VehicleSmooth(&s, MakeVec3(.6f, 0.f, 0.f), MakeVec3(0.f, 10.f, 0.f), 100, 100, false, &origin, &angles);
  Pm_VehicleSmooth(&s, MakeVec3(.6f, 0.f, 0.f), MakeVec3(0.f, 10.f, 0.f), 100, 100 + PM_VEHICLE_DELAY - 50, false, &origin, &angles);
  ck_assert_float_lt(fabsf(AngleDelta(angles.y, 0.f)), .001f);

  // a state that is not a jump is glided to; one that is, a new entity, and one that has come back into the frame are drawn
  // where they are, and so is a seek in a demo, in either direction
  s = (PMoveVehicleSmooth) { 0 };
  Pm_VehicleSmooth(&s, Vec3_Zero(), Vec3_Zero(), 0, 0, false, &origin, &angles);
  Pm_VehicleSmooth(&s, MakeVec3(PM_VEHICLE_SNAP - 1.f, 0.f, 0.f), Vec3_Zero(), 100, 100 + PM_VEHICLE_DELAY - 50, false, &origin, &angles);
  ck_assert_float_eq_tol(origin.x, (PM_VEHICLE_SNAP - 1.f) * .5f, .001f);

  Pm_VehicleSmooth(&s, MakeVec3(2000.f, 300.f, 0.f), MakeVec3(0.f, 33.f, 0.f), 200, 200, false, &origin, &angles);
  ck_assert_float_eq(origin.x, 2000.f);
  ck_assert_float_eq(angles.y, 33.f);

  Pm_VehicleSmooth(&s, MakeVec3(-500.f, 0.f, 0.f), Vec3_Zero(), 300, 300, false, &origin, &angles);
  ck_assert_float_eq(origin.x, -500.f);

  Pm_VehicleSmooth(&s, MakeVec3(-499.f, 0.f, 0.f), Vec3_Zero(), 400, 400, true, &origin, &angles);
  ck_assert_float_eq(origin.x, -499.f);

  // then it is a state like any other, and the next is glided to
  Pm_VehicleSmooth(&s, MakeVec3(-498.4f, 0.f, 0.f), Vec3_Zero(), 500, 500 + PM_VEHICLE_DELAY - 50, false, &origin, &angles);
  ck_assert_float_eq_tol(origin.x, -498.7f, .001f);

  // and so is one that is put to face the other way, as a train's car is
  Pm_VehicleSmooth(&s, MakeVec3(-498.4f, 0.f, 0.f), MakeVec3(0.f, 180.f, 0.f), 600, 600, false, &origin, &angles);
  ck_assert_float_eq(origin.x, -498.4f);
  ck_assert_float_eq(angles.y, 180.f);

  // a frame no later than the last takes the place of its state, and more states than it keeps push out the oldest
  s = (PMoveVehicleSmooth) { 0 };
  for (int32_t k = 0; k < 7; k++) {
    Pm_VehicleSmooth(&s, MakeVec3((float) k * .6f, 0.f, 0.f), Vec3_Zero(), 100 * (uint32_t) k, 100 * (uint32_t) k, false, &origin, &angles);
  }
  ck_assert_int_eq(s.count, PM_VEHICLE_HISTORY);

  Pm_VehicleSmooth(&s, MakeVec3(3.7f, 0.f, 0.f), Vec3_Zero(), 600, 600, false, &origin, &angles);
  ck_assert_int_eq(s.count, PM_VEHICLE_HISTORY);
  ck_assert_float_eq_tol(s.states[PM_VEHICLE_HISTORY - 1].origin.x, 3.7f, .001f);
}
END_TEST

/**
 * @brief A train's chain of rails, from its start east to a bend to the north and on to its end, and the three cars of the
 * train that stands on it: a locomotive and two box wagons.
 */
static GameVehicle *Test_TrainOnItsRail(GameVehicle *cars[3], float length) {

  testRoadsNet = "rail";
  Test_RoadsAdd("t0", "t1", 0.f, 0.f);
  Test_RoadsAdd("t1", "t2", 400.f, 0.f);
  Test_RoadsAdd("t2", "t3", 400.f, length);
  Test_RoadsAdd("t3", "", 400.f, length + 100.f);

  GameVehicle *head = Test_DriveSpawn(0, "func_train", NULL, "\"origin\" \"40 0 0\" \"target\" \"t1\" \"consist\" \"locomotive railcar railcar\"");
  Test_DriveStart();

  cars[0] = head;
  cars[1] = G_Vehicle(&testAllocatedEntities[0]);
  cars[2] = G_Vehicle(&testAllocatedEntities[1]);

  return head;
}

/**
 * @brief The keys of a consist's entity are its first car's: its health and its points are the keys', and the cars behind it
 * have their types'; a speed that the keys give is every car's, and none is the slowest car's.
 */
START_TEST(consist_keys_are_the_first_cars) {

  Test_DriveSetup();

  GameVehicle *head = Test_DriveSpawn(0, "func_train", NULL, "\"origin\" \"40 0 0\" \"consist\" \"locomotive railcar\" \"health\" \"999\" \"points\" \"9\"");
  GameVehicle *car = G_Vehicle(&testAllocatedEntities[0]);
  ck_assert_ptr_nonnull(head);
  ck_assert_ptr_nonnull(car);

  ck_assert_int_eq(head->ent->health, 999);
  ck_assert_int_eq(head->points, 9);
  ck_assert_int_eq(car->ent->health, car->type->health);
  ck_assert_int_eq(car->ent->maxHealth, car->type->health);
  ck_assert_int_eq(car->points, car->type->points);

  ck_assert_float_eq(head->cruise, car->cruise);
  ck_assert_float_eq(head->cruise, car->type->speed);

  head = Test_DriveSpawn(1, "func_train", NULL, "\"origin\" \"-400 0 0\" \"consist\" \"locomotive railcar\" \"speed\" \"7\"");
  car = G_Vehicle(&testAllocatedEntities[1]);
  ck_assert_float_eq(head->cruise, 7.f);
  ck_assert_float_eq(car->cruise, 7.f);
}
END_TEST

/**
 * @brief Runs the level for `seconds` of game time, and gives the least and the most of the bumper-to-bumper gaps of a train's
 * cars over them.
 */
static void Test_TrainGaps(GameVehicle *cars[3], int32_t seconds, float *least, float *most) {

  const GameEntity *ent[3] = { &testDriveEntities[0], &testAllocatedEntities[0], &testAllocatedEntities[1] };

  *least = FLT_MAX;
  *most = 0.f;

  for (int32_t i = 0; i < seconds * 40; i++) {
    Test_DriveFrames(1, NULL);

    for (int32_t j = 1; j < 3; j++) {
      const float gap = Vec3_Distance(ent[j - 1]->s.origin, ent[j]->s.origin) - (cars[j - 1]->type->length + cars[j]->type->length) * .5f;
      *least = Minf(*least, gap);
      *most = Maxf(*most, gap);
    }
  }
}

/**
 * @brief A train that comes to a corner with a `wait` waits there once, as one: its locomotive stops, the cars behind it come
 * up and stand, and they set off after it, none waiting of its own accord when it comes to the corner in its turn, so that the
 * train goes on in a piece, and is not left strung out, each car standing a wait of its own at the corner.
 */
START_TEST(coupled_cars_do_not_wait_at_a_corner) {

  Test_DriveSetup();

  // a station on a straight line, as a wait is: a corner that it stops at has no curve to round it
  testRoadsNet = "rail";
  Test_RoadsAdd("t0", "t1", 0.f, 0.f);
  testRoadsWait = 20.f;
  Test_RoadsAdd("t1", "t2", 200.f, 0.f);
  testRoadsWait = 0.f;
  Test_RoadsAdd("t2", "t3", 400.f, 0.f);
  Test_RoadsAdd("t3", "", 6000.f, 0.f);

  GameVehicle *cars[3];
  cars[0] = Test_DriveSpawn(0, "func_train", NULL, "\"origin\" \"40 0 0\" \"target\" \"t1\" \"consist\" \"locomotive railcar railcar\"");
  Test_DriveStart();
  cars[1] = G_Vehicle(&testAllocatedEntities[0]);
  cars[2] = G_Vehicle(&testAllocatedEntities[1]);

  // the locomotive comes to the corner, and waits there
  float least, most;
  for (int32_t i = 0; i < 60 && !cars[0]->waitUntil; i++) {
    Test_TrainGaps(cars, 1, &least, &most);
  }
  ck_assert_uint_gt(cars[0]->waitUntil, gameLevel.time);

  // the cars come up behind it and stand, and wait of themselves for nothing
  Test_TrainGaps(cars, 10, &least, &most);
  ck_assert_uint_gt(cars[0]->waitUntil, gameLevel.time);
  ck_assert_float_eq(cars[0]->speed, 0.f);
  ck_assert_float_lt(cars[1]->speed, .01f);
  ck_assert_float_lt(cars[2]->speed, .01f);
  ck_assert_uint_eq(cars[1]->waitUntil, 0);
  ck_assert_uint_eq(cars[2]->waitUntil, 0);

  // and when it sets off they follow it, each past the corner, and none has waited there: a car that had would stand a wait
  // of twenty seconds, with the train at eight metres a second, a hundred and sixty metres on, where they are a few
  while (gameLevel.time < cars[0]->waitUntil) {
    Test_TrainGaps(cars, 1, &least, &most);
  }
  for (int32_t i = 0; i < 120 && testAllocatedEntities[1].s.origin.x < 260.f; i++) {
    Test_TrainGaps(cars, 1, &least, &most);
  }
  ck_assert_float_gt(testAllocatedEntities[1].s.origin.x, 260.f);
  Test_TrainGaps(cars, 20, &least, &most);

  ck_assert_uint_eq(cars[1]->waitUntil, 0);
  ck_assert_uint_eq(cars[2]->waitUntil, 0);
  ck_assert_float_gt(cars[2]->speed, 0.f);
  ck_assert_float_lt(most, 20.f);
}
END_TEST

/**
 * @brief A train that comes through a corner of a slower speed than its own keeps its cars together: the cars behind its
 * locomotive follow it at its pace, and are not held to the speed of their own legs, so that where the locomotive drives on
 * to a leg that is faster, they are not left behind in a stretch that they never close.
 */
START_TEST(coupled_cars_keep_their_gap_where_the_speed_changes) {

  Test_DriveSetup();

  testRoadsNet = "rail";
  Test_RoadsAdd("t0", "t1", 0.f, 0.f);
  testRoadsSpeed = 3.f;
  Test_RoadsAdd("t1", "t2", 150.f, 0.f);
  testRoadsSpeed = 0.f;
  Test_RoadsAdd("t2", "t3", 300.f, 0.f);
  Test_RoadsAdd("t3", "", 3000.f, 0.f);

  GameVehicle *cars[3];
  cars[0] = Test_DriveSpawn(0, "func_train", NULL, "\"origin\" \"40 0 0\" \"target\" \"t1\" \"consist\" \"locomotive railcar railcar\"");
  Test_DriveStart();
  cars[1] = G_Vehicle(&testAllocatedEntities[0]);
  cars[2] = G_Vehicle(&testAllocatedEntities[1]);

  ck_assert_float_lt(3.f, cars[1]->type->speed);

  // it goes through the slow corner, and is on the open line again, at the pace of its slowest car, and then a good while on
  float least, most;
  Test_TrainGaps(cars, 100, &least, &most);
  Test_TrainGaps(cars, 40, &least, &most);
  ck_assert_float_gt(testDriveEntities[0].s.origin.x, 400.f);
  ck_assert_float_gt(cars[0]->speed, cars[1]->type->speed - .5f);
  ck_assert_float_gt(least, cars[1]->type->gap - .3f);
  ck_assert_float_lt(most, cars[1]->type->gap + 1.f);
}
END_TEST

/**
 * @brief A train is one entity a car, and each car keeps its gap to the one before it, in a line along the rail and
 * round the bend: it never runs into it, nor is strung out behind it, and the whole runs at the pace of the slowest.
 */
START_TEST(train_keeps_its_cars_together) {

  Test_DriveSetup();

  GameVehicle *cars[3];
  Test_TrainOnItsRail(cars, 800.f);

  ck_assert_int_eq(testNumAllocatedEntities, 2);
  ck_assert(cars[0]->consist);
  ck_assert_int_eq(cars[1]->head, (int32_t) (cars[0] - gameVehicles));
  ck_assert_int_eq(cars[2]->ahead, (int32_t) (cars[1] - gameVehicles));

  // behind the locomotive along the way that it faces, a coupling's gap from the car before; the first of them is not a car
  ck_assert_float_eq_tol(cars[1]->offset, (cars[0]->type->length + cars[1]->type->length) * .5f + cars[1]->type->gap, .01f);
  ck_assert_float_eq_tol(testAllocatedEntities[0].s.origin.x, 40.f - cars[1]->offset, .01f);

  // a train runs at the pace of its slowest car, a box wagon's, and not a locomotive's
  ck_assert_float_eq(cars[0]->cruise, cars[1]->type->speed);
  ck_assert_float_lt(cars[1]->type->speed, cars[0]->type->speed);

  const GameEntity *ent[3] = { &testDriveEntities[0], &testAllocatedEntities[0], &testAllocatedEntities[1] };

  float least = FLT_MAX, most = 0.f;
  for (int32_t i = 0; i < 4 * 20 * 80; i++) {
    Test_DriveFrames(1, NULL);

    // bumper to bumper, once they have all set off
    if (i > 4 * 20 * 6) {
      for (int32_t j = 1; j < 3; j++) {
        const float gap = Vec3_Distance(ent[j - 1]->s.origin, ent[j]->s.origin) - (cars[j - 1]->type->length + cars[j]->type->length) * .5f;
        least = Minf(least, gap);
        most = Maxf(most, gap);
      }
    }
  }

  // eighty seconds on, it has gone round the bend, all three cars, and on the rails, nowhere else
  ck_assert_float_gt(ent[0]->s.origin.y, 150.f);
  ck_assert_float_gt(ent[2]->s.origin.y, 100.f);
  ck_assert_float_gt(cars[0]->speed, cars[1]->type->speed - .5f);
  ck_assert_float_gt(least, cars[1]->type->gap - .3f);
  ck_assert_float_lt(most, cars[1]->type->gap + 1.f);
}
END_TEST

/**
 * @brief A car that is destroyed is a wreck on the rails: the cars behind it are cut off from the locomotive, and stop short of
 * it, a coupling's gap from the wreck, and the cars before it drive on. They stay where they stand, as targets, for the match,
 * when the wreck is cleared away as well: a boxcar with no engine does not roll.
 */
START_TEST(wrecked_car_holds_the_cars_behind) {

  Test_DriveSetup();

  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  GameVehicle *cars[3];
  Test_TrainOnItsRail(cars, 800.f);

  Test_DriveFrames(4 * 20 * 15, NULL);
  ck_assert_float_gt(testDriveEntities[0].s.origin.x, 100.f);

  const Vec3 wreck = testAllocatedEntities[0].s.origin;
  G_Vehicle_Damage(cars[1], &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(cars[1]->destroyed);

  Test_DriveFrames(4 * 20 * 40, NULL);

  // the locomotive has gone on, and the car behind the wreck has stopped short of it, a coupling's gap from it
  ck_assert_float_gt(Vec3_Distance(testDriveEntities[0].s.origin, wreck), 100.f);
  ck_assert_float_lt(cars[2]->speed, .1f);

  const float gap = Vec3_Distance(wreck, testAllocatedEntities[1].s.origin) - cars[1]->type->length;
  ck_assert_float_gt(gap, 0.f);
  ck_assert_float_lt(gap, cars[2]->type->gap + 1.f);

  // it has no engine: it stands, and does not drive again, whether the wreck is there or not
  ck_assert(cars[2]->stranded);
  ck_assert(!cars[2]->driving);
  ck_assert(!cars[0]->stranded);

  const Vec3 stands = testAllocatedEntities[1].s.origin;

  Test_DriveFrames(4 * 20 * 40, NULL);
  ck_assert_float_lt(cars[2]->speed, .1f);

  testAllocatedEntities[0].inUse = false;
  Test_DriveFrames(4 * 20 * 40, NULL);
  ck_assert_float_lt(cars[2]->speed, .1f);
  ck_assert_float_lt(Vec3_Distance(stands, testAllocatedEntities[1].s.origin), .1f);

  // and it is still a target: destroying it leaves a wreck of its own
  G_Vehicle_Damage(cars[2], &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(cars[2]->destroyed);
}
END_TEST

/**
 * @brief A locomotive that is destroyed leaves every car behind it cut off: they all stop, and none drives on.
 */
START_TEST(destroyed_locomotive_strands_its_train) {

  Test_DriveSetup();

  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  GameVehicle *cars[3];
  Test_TrainOnItsRail(cars, 800.f);

  Test_DriveFrames(4 * 20 * 15, NULL);
  ck_assert_float_gt(cars[1]->speed, 1.f);

  G_Vehicle_Damage(cars[0], &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(cars[0]->destroyed);

  Test_DriveFrames(4 * 20 * 20, NULL);

  ck_assert(cars[1]->stranded);
  ck_assert(cars[2]->stranded);
  ck_assert_float_lt(cars[1]->speed, .1f);
  ck_assert_float_lt(cars[2]->speed, .1f);

  // however long the wreck of the locomotive stands, or after it is cleared away
  testDriveEntities[0].inUse = false;
  const Vec3 first = testAllocatedEntities[0].s.origin, second = testAllocatedEntities[1].s.origin;
  Test_DriveFrames(4 * 20 * 60, NULL);
  ck_assert_float_lt(Vec3_Distance(first, testAllocatedEntities[0].s.origin), .1f);
  ck_assert_float_lt(Vec3_Distance(second, testAllocatedEntities[1].s.origin), .1f);

  // the cars do not overlap
  const float gap = Vec3_Distance(testAllocatedEntities[0].s.origin, testAllocatedEntities[1].s.origin) - cars[1]->type->length;
  ck_assert_float_gt(gap, 0.f);
}
END_TEST

/**
 * @brief A consist of more than `G_MAX_CARS` cars, or of more than 255 characters, is cut short, and says so once: one of
 * sixteen cars, or of a short string, says nothing.
 */
START_TEST(long_consist_is_warned_of) {

  Test_DriveSetup();

  Test_DriveSpawn(0, "func_train", NULL, "\"origin\" \"0 0 0\" \"consist\" \"locomotive railcar railcar railcar\"");
  ck_assert_int_eq(testVehicleWarnings, 0);

  Test_DriveSetup();

  // sixteen cars, which is the most there are, and no more
  char cars[256] = "locomotive";
  for (int32_t i = 1; i < 16; i++) {
    Str_Append(cars, " railcar", sizeof(cars));
  }
  Test_DriveSpawn(0, "func_train", NULL, va("\"origin\" \"0 0 0\" \"consist\" \"%s\"", cars));
  ck_assert_int_eq(testVehicleWarnings, 0);

  Test_DriveSetup();

  // a seventeenth is left off, with a warning
  Str_Append(cars, " railcar", sizeof(cars));
  Test_DriveSpawn(0, "func_train", NULL, va("\"origin\" \"0 0 0\" \"consist\" \"%s\"", cars));
  ck_assert_int_eq(testVehicleWarnings, 1);

  Test_DriveSetup();

  // and a string of more than 255 characters is cut off there, with a warning, whatever the cars that are left of it
  char padded[400];
  memset(padded, ' ', sizeof(padded));
  padded[sizeof(padded) - 1] = '\0';
  memcpy(padded, "locomotive", 10);
  memcpy(padded + 300, "railcar", 7);
  Test_DriveSpawn(0, "func_train", NULL, va("\"origin\" \"0 0 0\" \"consist\" \"%s\"", padded));
  ck_assert_int_eq(testVehicleWarnings, 1);
}
END_TEST

/**
 * @brief Runs the frames until the train has come to the end of its line, and no more than `seconds` of them.
 */
static void Test_TrainToTheEnd(const GameVehicle *head, int32_t seconds) {

  for (int32_t i = 0; i < 40 * seconds && head->waitUntil <= gameLevel.time; i++) {
    Test_DriveFrames(1, NULL);
  }

  ck_assert_uint_gt(head->waitUntil, gameLevel.time);
  ck_assert_float_eq(head->speed, 0.f);
}

/**
 * @brief A train stands for two minutes where its rail ends, and goes back: its cars stay where they stand, its locomotive is
 * at the other end of them, facing the other way, and it does the same at the other end of its line, and so for the match. A
 * lone wagon does too, on the spot.
 */
START_TEST(train_goes_back_and_forth) {

  Test_DriveSetup();

  GameVehicle *cars[3];
  Test_TrainOnItsRail(cars, 100.f);

  const GameEntity *loco = &testDriveEntities[0], *first = &testAllocatedEntities[0], *second = &testAllocatedEntities[1];

  Test_TrainToTheEnd(cars[0], 120);

  // at the end of its rail, facing as it was going, the locomotive first and the wagons in a line behind it
  ck_assert_float_eq_tol(loco->s.origin.x, 400.f, .1f);
  ck_assert_float_eq_tol(loco->s.origin.y, 200.f, .1f);
  ck_assert_float_eq_tol(AngleDelta(loco->s.angles.y, 90.f), 0.f, 2.f);

  // it stands there for two minutes
  Test_DriveFrames(40 * 119, NULL);
  ck_assert_float_eq_tol(loco->s.origin.y, 200.f, .1f);
  ck_assert_float_gt(loco->s.origin.y, first->s.origin.y);
  ck_assert_float_gt(first->s.origin.y, second->s.origin.y);

  const Vec3 stood[2] = { first->s.origin, second->s.origin };

  // buffer to buffer, or near it, and not one in another
  for (int32_t i = 1; i < 3; i++) {
    const float apart = Vec3_Distance(cars[i - 1]->ent->s.origin, cars[i]->ent->s.origin) -
                        (cars[i - 1]->type->length + cars[i]->type->length) * .5f;
    ck_assert_float_gt(apart, 0.f);
    ck_assert_float_lt(apart, cars[i]->type->gap + 1.f);
  }

  // the locomotive is put on at the other end, a coupling's gap past the last wagon, and the wagons have not moved
  for (int32_t i = 0; i < 40 * 2 && loco->s.origin.y > 199.f; i++) {
    Test_DriveFrames(1, NULL);
  }
  ck_assert_float_lt(Vec3_Distance(first->s.origin, stood[0]), .1f);
  ck_assert_float_lt(Vec3_Distance(second->s.origin, stood[1]), .1f);
  ck_assert_float_eq_tol(second->s.origin.y - loco->s.origin.y,
                         (cars[0]->type->length + cars[2]->type->length) * .5f + cars[2]->type->gap, .1f);

  for (int32_t i = 0; i < 3; i++) {
    ck_assert(cars[i]->driving);
    ck_assert_float_eq_tol(AngleDelta(cars[i]->ent->s.angles.y, -90.f), 0.f, 2.f);
  }

  // the wagon that was last is behind it, and the one that was first is the last
  ck_assert_int_eq(cars[2]->ahead, (int32_t) (cars[0] - gameVehicles));
  ck_assert_int_eq(cars[1]->ahead, (int32_t) (cars[2] - gameVehicles));

  // it runs back, round the bends, its wagons after it, to the other end of the line
  Test_TrainToTheEnd(cars[0], 120);
  ck_assert_float_lt(Vec3_Length(loco->s.origin), .1f);
  ck_assert_float_eq_tol(AngleDelta(loco->s.angles.y, 180.f), 0.f, 2.f);
  ck_assert_float_lt(second->s.origin.x, first->s.origin.x);

  // and there it does the same: it is back where it was first
  Test_DriveFrames(40 * 125, NULL);
  ck_assert_float_gt(loco->s.origin.x, first->s.origin.x);
  ck_assert_float_gt(first->s.origin.x, second->s.origin.x);

  Test_TrainToTheEnd(cars[0], 120);
  ck_assert_float_eq_tol(loco->s.origin.y, 200.f, .1f);

  // a lone wagon turns about where it stands
  Test_DriveSetup();
  testRoadsNet = "rail";
  Test_RoadsAdd("t0", "t1", 0.f, 0.f);
  Test_RoadsAdd("t1", "", 100.f, 0.f);

  GameVehicle *wagon = Test_DriveSpawn(0, "func_train", NULL, "\"origin\" \"40 0 0\" \"vehicle\" \"railcar\" \"target\" \"t1\"");
  Test_DriveStart();

  Test_TrainToTheEnd(wagon, 60);
  ck_assert_float_eq_tol(testDriveEntities[0].s.origin.x, 100.f, .1f);
  Test_DriveFrames(40 * 119, NULL);
  ck_assert_float_eq_tol(testDriveEntities[0].s.origin.x, 100.f, .1f);

  Test_DriveFrames(40 * 2, NULL);
  Test_TrainToTheEnd(wagon, 60);
  ck_assert_float_eq_tol(testDriveEntities[0].s.origin.x, 0.f, .1f);
}
END_TEST

/**
 * @brief A train that has lost a car on the way has the car that was cut off by it on again when it goes back, or it would
 * come to it on the line, and stand there for the match.
 */
START_TEST(train_goes_back_with_the_cars_it_has_left) {

  Test_DriveSetup();

  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  GameVehicle *cars[3];
  Test_TrainOnItsRail(cars, 100.f);

  Test_DriveFrames(40 * 15, NULL);
  G_Vehicle_Damage(cars[1], &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(cars[1]->destroyed);

  Test_TrainToTheEnd(cars[0], 120);
  ck_assert(cars[2]->stranded);

  // the wreck is cleared away, and the locomotive goes back
  testAllocatedEntities[0].inUse = false;
  Test_DriveFrames(40 * 122, NULL);

  ck_assert(!cars[2]->stranded);
  ck_assert_int_eq(cars[2]->ahead, (int32_t) (cars[0] - gameVehicles));

  const float apart = Vec3_Distance(testDriveEntities[0].s.origin, testAllocatedEntities[1].s.origin);
  ck_assert_float_eq_tol(apart, (cars[0]->type->length + cars[2]->type->length) * .5f + cars[2]->type->gap, 1.f);

  // and to the other end of the line, with nothing in its way
  Test_TrainToTheEnd(cars[0], 120);
  ck_assert_float_lt(Vec3_Length(testDriveEntities[0].s.origin), .1f);
}
END_TEST

/**
 * @brief A tow on a river: the tug and the barge it tows sail at the tug's pace or the barge's, whichever is the slower,
 * keep the towline's length between them, bob as they make way, and a barge that is destroyed goes down by the head,
 * listing, over twenty seconds, while the tug sails on.
 */
START_TEST(tow_bobs_and_a_destroyed_vessel_sinks) {

  Test_DriveSetup();
  testVehicleWater = true;

  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  testRoadsNet = "river";
  Test_RoadsAdd("w0", "w1", 0.f, 0.f);
  Test_RoadsAdd("w1", "w2", 600.f, 0.f);
  Test_RoadsAdd("w2", "", 600.f, 400.f);

  GameVehicle *tug = Test_DriveSpawn(0, "func_vessel", NULL, "\"origin\" \"60 0 0\" \"target\" \"w1\" \"consist\" \"tug barge\"");
  Test_DriveStart();
  GameVehicle *barge = G_Vehicle(&testAllocatedEntities[0]);

  ck_assert(tug->consist);
  ck_assert_float_eq(tug->cruise, barge->type->speed);

  // it bobs and rolls a little, as it makes way, and no more than a little
  float heave = 0.f, roll = 0.f;
  for (int32_t i = 0; i < 4 * 20 * 40; i++) {
    Test_DriveFrames(1, NULL);

    heave = Maxf(heave, fabsf(testAllocatedEntities[0].s.origin.z));
    roll = Maxf(roll, fabsf(testAllocatedEntities[0].s.angles.z));
  }

  ck_assert_float_gt(heave, .02f);
  ck_assert_float_lt(heave, .1f);
  ck_assert_float_gt(roll, .3f);
  ck_assert_float_lt(roll, 1.2f);
  ck_assert_float_gt(barge->speed, 1.f);

  // the barge is destroyed, and goes down over twenty seconds, bows first and listing, to well under the water, and lies there
  G_Vehicle_Damage(barge, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(barge->destroyed);

  Test_DriveFrames(4 * 20 * 10, NULL);
  const float half = testAllocatedEntities[0].s.origin.z;
  ck_assert_float_lt(half, -.3f);

  Test_DriveFrames(4 * 20 * 12, NULL);
  const float height = barge->type->bounds.maxs.z - barge->type->bounds.mins.z;
  ck_assert_float_lt(testAllocatedEntities[0].s.origin.z, -.5f * height);
  ck_assert_float_gt(fabsf(testAllocatedEntities[0].s.angles.z), 5.f);

  Test_DriveFrames(4 * 20 * 5, NULL);
  ck_assert_float_lt(testAllocatedEntities[0].s.origin.z, -.5f * height);

  // and the tug sails on
  ck_assert_float_gt(tug->speed, .5f);
}
END_TEST

/**
 * @brief A long vessel is hit where it lies: its box is its hull's, turned to its heading, and not a square of its length,
 * and it is made again only as its heading goes on to another step, and not as it turns by every degree.
 */
START_TEST(long_vessel_is_hit_where_it_lies) {

  Test_DriveSetup();
  testVehicleWater = true;

  GameVehicle *barge = Test_DriveSpawn(0, "func_vessel", NULL, "\"origin\" \"0 0 0\" \"vehicle\" \"barge\"");
  ck_assert_float_lt(testDriveEntities[0].bounds.maxs.y - testDriveEntities[0].bounds.mins.y, 8.f);
  ck_assert_float_gt(testDriveEntities[0].bounds.maxs.x - testDriveEntities[0].bounds.mins.x, 36.f);

  barge = Test_DriveSpawn(1, "func_vessel", NULL, "\"origin\" \"0 100 0\" \"angle\" \"90\" \"vehicle\" \"barge\"");
  ck_assert_float_gt(testDriveEntities[1].bounds.maxs.y - testDriveEntities[1].bounds.mins.y, 36.f);
  ck_assert_float_lt(testDriveEntities[1].bounds.maxs.x - testDriveEntities[1].bounds.mins.x, 8.f);

  // under way round a quarter turn, it is made again at each step of its heading, and no oftener
  Test_DriveSetup();
  testVehicleWater = true;

  testRoadsNet = "river";
  Test_RoadsAdd("w0", "w1", 0.f, 0.f);
  Test_RoadsAdd("w1", "w2", 300.f, 0.f);
  Test_RoadsAdd("w2", "w3", 300.f, 300.f);
  Test_RoadsAdd("w3", "", 300.f, 400.f);

  barge = Test_DriveSpawn(0, "func_vessel", NULL, "\"origin\" \"40 0 0\" \"vehicle\" \"barge\" \"target\" \"w1\"");
  Test_DriveStart();

  Box3 last = testDriveEntities[0].bounds;
  int32_t changes = 0;

  for (int32_t i = 0; i < 4 * 20 * 240; i++) {
    Test_DriveFrames(1, NULL);

    if (memcmp(&last, &testDriveEntities[0].bounds, sizeof(Box3))) {
      last = testDriveEntities[0].bounds;
      changes++;
    }
  }

  ck_assert_float_gt(testDriveEntities[0].s.origin.y, 150.f);
  ck_assert_float_gt(last.maxs.y - last.mins.y, 36.f);
  ck_assert_float_lt(last.maxs.x - last.mins.x, 12.f);
  ck_assert_int_ge(changes, 5);
  ck_assert_int_le(changes, 9);
  (void) barge;
}
END_TEST

/**
 * @brief How a vehicle handles is its kind's, unless its file says: a lorry rounds a corner in a few metres, a train in
 * eighty, and a barge in forty; and a file that gives a handling that cannot be driven is refused.
 */
START_TEST(handling_is_the_kinds_unless_the_file_says) {

  Test_DriveSetup();
  Pm_ClearVehicles();

  const PMoveFiles files = {
    .LoadFile = gi.LoadFile,
    .FreeFile = gi.FreeFile,
    .EnumerateFiles = gi.EnumerateFiles,
    .Warn = gi.Warn,
  };

  const PMoveVehicle *lorry = Pm_LoadVehicle("lorry", &files);
  const PMoveVehicle *train = Pm_LoadVehicle("locomotive", &files);
  const PMoveVehicle *barge = Pm_LoadVehicle("barge", &files);
  ck_assert_ptr_nonnull(lorry);
  ck_assert_ptr_nonnull(train);
  ck_assert_ptr_nonnull(barge);

  ck_assert_float_eq(lorry->radius, 5.f);
  ck_assert_float_eq(train->radius, 80.f);
  ck_assert_float_eq(barge->radius, 40.f);
  ck_assert_float_lt(train->accel, lorry->accel);
  ck_assert_float_lt(barge->accel, train->accel);
  ck_assert_float_gt(barge->gap, lorry->gap);

  // a file that names a handling has it, and the rest are its kind's
  const PMoveVehicle *oddity = Pm_LoadVehicle("oddity", &files);
  ck_assert_ptr_nonnull(oddity);
  ck_assert_float_eq(oddity->radius, 12.f);
  ck_assert_float_eq(oddity->gap, 0.f);
  ck_assert_float_eq(oddity->accel, 1.5f);
  ck_assert_float_eq(oddity->brake, 2.f);

  const PMoveVehicle *plain = Pm_LoadVehicle("oddity-plain", &files);
  ck_assert_ptr_nonnull(plain);
  ck_assert_float_eq(plain->radius, lorry->radius);
  ck_assert_float_eq(plain->brake, lorry->brake);

  // a vehicle that cannot speed up cannot be driven
  ck_assert_ptr_null(Pm_LoadVehicle("oddity-slow", &files));
}
END_TEST

/**
 * @brief A type names the sound that it makes as it runs, which the game reads past, and has none if its file names none; and
 * it is heard as far as its kind carries, loud at its side and dying away to nothing at its range, a locomotive's farther than
 * a lorry's.
 */
START_TEST(type_names_the_sound_that_it_makes) {

  Test_DriveSetup();
  Pm_ClearVehicles();

  const PMoveFiles files = {
    .LoadFile = gi.LoadFile,
    .FreeFile = gi.FreeFile,
    .EnumerateFiles = gi.EnumerateFiles,
    .Warn = gi.Warn,
  };

  const PMoveVehicle *plain = Pm_LoadVehicle("oddity-plain", &files);
  const PMoveVehicle *loud = Pm_LoadVehicle("oddity-loud", &files);
  ck_assert_ptr_nonnull(plain);
  ck_assert_ptr_nonnull(loud);
  ck_assert_str_eq(plain->sound, "");
  ck_assert_str_eq(loud->sound, "vehicles/oddity");

  // by its kind: a lorry's idle is not heard as far as a train's chuffs, or a ship's engine
  const PMoveVehicle *lorry = Pm_LoadVehicle("lorry", &files);
  const PMoveVehicle *train = Pm_LoadVehicle("locomotive", &files);
  const PMoveVehicle *barge = Pm_LoadVehicle("barge", &files);
  ck_assert_ptr_nonnull(lorry);
  ck_assert_ptr_nonnull(train);
  ck_assert_ptr_nonnull(barge);

  ck_assert_float_gt(Pm_VehicleSoundRange(train), Pm_VehicleSoundRange(barge));
  ck_assert_float_gt(Pm_VehicleSoundRange(barge), Pm_VehicleSoundRange(lorry));

  const PMoveVehicle *types[] = { lorry, train, barge };

  for (size_t i = 0; i < lengthof(types); i++) {
    const float range = Pm_VehicleSoundRange(types[i]);

    // loud at its side, and louder than at any distance; no louder than full
    const float near = Pm_VehicleSoundGain(types[i], 0.f);
    ck_assert_float_gt(near, .1f);
    ck_assert_float_le(near, 1.f);
    ck_assert_float_eq(Pm_VehicleSoundGain(types[i], -5.f), near);

    // it dies away with the distance, and the square of what is left of the range
    float last = near;
    for (float d = range / 10.f; d < range; d += range / 10.f) {
      const float gain = Pm_VehicleSoundGain(types[i], d);
      ck_assert_float_lt(gain, last);
      ck_assert_float_gt(gain, 0.f);
      last = gain;
    }
    ck_assert_float_eq_tol(Pm_VehicleSoundGain(types[i], .5f * range), .25f * near, 1e-6f);

    // and is none at the range, and beyond it
    ck_assert_float_eq(Pm_VehicleSoundGain(types[i], range), 0.f);
    ck_assert_float_eq(Pm_VehicleSoundGain(types[i], 10.f * range), 0.f);
  }

  // what a lorry's range is to a lorry, a train has still at
  ck_assert_float_eq(Pm_VehicleSoundGain(lorry, Pm_VehicleSoundRange(lorry)), 0.f);
  ck_assert_float_gt(Pm_VehicleSoundGain(train, Pm_VehicleSoundRange(lorry)), .05f);
}
END_TEST

/**
 * @brief A type has the skins of the teams that used it, and a wreck's, and no more, and may come in a few other bodies, up to
 * a limit; and a file's wheels and hull are the client game's, and the game reads past them.
 */
START_TEST(type_has_the_skins_of_its_teams) {

  Test_DriveSetup();
  Pm_ClearVehicles();

  const PMoveFiles files = {
    .LoadFile = gi.LoadFile,
    .FreeFile = gi.FreeFile,
    .EnumerateFiles = gi.EnumerateFiles,
    .Warn = gi.Warn,
  };

  // a civilian's has the model as it stands, and a wreck's
  const PMoveVehicle *plain = Pm_LoadVehicle("oddity-plain", &files);
  ck_assert_ptr_nonnull(plain);
  ck_assert(!Pm_VehicleHasSkin(plain, 1));
  ck_assert(!Pm_VehicleHasSkin(plain, 2));
  ck_assert(Pm_VehicleHasSkin(plain, 3));
  ck_assert_int_eq(plain->variants, 0);

  // the Entente's is its own, and not the Central Powers'; and the file's bodies are counted
  const PMoveVehicle *varied = Pm_LoadVehicle("oddity-varied", &files);
  ck_assert_ptr_nonnull(varied);
  ck_assert(Pm_VehicleHasSkin(varied, 1));
  ck_assert(!Pm_VehicleHasSkin(varied, 2));
  ck_assert(Pm_VehicleHasSkin(varied, 3));
  ck_assert_int_eq(varied->variants, 3);

  const PMoveVehicle *central = Pm_LoadVehicle("oddity-central", &files);
  ck_assert_ptr_nonnull(central);
  ck_assert(!Pm_VehicleHasSkin(central, 1));
  ck_assert(Pm_VehicleHasSkin(central, 2));

  // more bodies than the client game keeps are refused
  ck_assert_ptr_null(Pm_LoadVehicle("oddity-toomany", &files));
}
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameVehicleTests(TCase *tcase) {

  tcase_add_test(tcase, vehicle_stands_on_its_wheels);
  tcase_add_test(tcase, vehicle_spawn_needs_its_type);
  tcase_add_test(tcase, vessel_floats_on_the_water);
  tcase_add_test(tcase, vehicle_destroyed_scores_once);
  tcase_add_test(tcase, civilian_scores_nothing);
  tcase_add_test(tcase, vehicle_friendly_fire);
  tcase_add_test(tcase, vehicle_is_found_by_its_entity);
  tcase_add_test(tcase, road_table_links_the_corners);
  tcase_add_test(tcase, map_railway_joins_the_roads);
  tcase_add_test(tcase, map_river_lane_is_read);
  tcase_add_test(tcase, vehicle_drives_the_lane);
  tcase_add_test(tcase, corner_width_sets_the_lane);
  tcase_add_test(tcase, junction_is_as_wide_as_its_widest_road);
  tcase_add_test(tcase, vehicle_follows_the_road_over_the_ground);
  tcase_add_test(tcase, fork_never_turns_back);
  tcase_add_test(tcase, oncoming_vehicles_pass_on_their_right);
  tcase_add_test(tcase, vehicle_rounds_its_own_corner);
  tcase_add_test(tcase, road_end_turns_the_vehicle_round);
  tcase_add_test(tcase, team_vehicle_turns_round_at_the_front);
  tcase_add_test(tcase, wreck_holds_the_road);
  tcase_add_test(tcase, convoy_keeps_its_gap);
  tcase_add_test(tcase, consist_keys_are_the_first_cars);
  tcase_add_test(tcase, train_keeps_its_cars_together);
  tcase_add_test(tcase, coupled_cars_do_not_wait_at_a_corner);
  tcase_add_test(tcase, coupled_cars_keep_their_gap_where_the_speed_changes);
  tcase_add_test(tcase, wrecked_car_holds_the_cars_behind);
  tcase_add_test(tcase, destroyed_locomotive_strands_its_train);
  tcase_add_test(tcase, long_consist_is_warned_of);
  tcase_add_test(tcase, train_goes_back_and_forth);
  tcase_add_test(tcase, train_goes_back_with_the_cars_it_has_left);
  tcase_add_test(tcase, tow_bobs_and_a_destroyed_vessel_sinks);
  tcase_add_test(tcase, long_vessel_is_hit_where_it_lies);
  tcase_add_test(tcase, handling_is_the_kinds_unless_the_file_says);
  tcase_add_test(tcase, type_has_the_skins_of_its_teams);
  tcase_add_test(tcase, type_names_the_sound_that_it_makes);
  tcase_add_test(tcase, vehicles_move_every_fourth_frame);
  tcase_add_test(tcase, vehicle_is_drawn_between_its_states);
  tcase_add_test(tcase, vehicles_that_stand_together_are_one_group);
}
