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
 * @brief A trace through a level whose ground is the plane `z = slope * x`, and open above it, whose ground is the
 * surface of a river if `testVehicleWater`.
 */
static CollisionTrace Test_VehicleGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  const float above = start.z - testVehicleSlope * start.x;
  const float below = end.z - testVehicleSlope * end.x;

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
}
