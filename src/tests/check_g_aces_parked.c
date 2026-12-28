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
 * @brief Tests of the aircraft parked on the fields, `misc_aircraft`.
 */

/**
 * @brief The entity of the level's only parked aircraft.
 */
static GameEntity testParkedEntity;

/**
 * @brief Counts the warnings that the game gave.
 */
static int32_t testParkedWarnings;

static void Test_ParkedWarn(const char *func, const char *fmt, ...) {
  testParkedWarnings++;
}

/**
 * @brief A trace through a level whose ground is the plane z = 0, flat, and open above it.
 */
static CollisionTrace Test_ParkedGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  if (start.z > 0.f && end.z < 0.f) {
    const float fraction = start.z / (start.z - end.z);
    return (CollisionTrace) {
      .fraction = fraction,
      .end = Vec3_Mix(start, end, fraction),
      .plane.normal = Vec3_Up(),
    };
  }

  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @return The level's only parked aircraft, which `G_misc_aircraft` stands as the entity string describes it, of the
 * team, on flat ground, or NULL if it was dropped.
 */
static GameParkedAircraft *Test_SpawnParked(const char *string, const GameTeam *team) {

  gi.EntityValue = Entity_Value;
  gi.Trace = Test_ParkedGround;
  gi.ModelIndex = Test_ModelIndex;
  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.BroadcastPrint = Test_BroadcastPrint;
  gi.Warn = Test_ParkedWarn;

  memset(&testCrash, 0, sizeof(testCrash));
  testAircraftHits = 0;
  testParkedWarnings = 0;
  testFreed = NULL;

  memset(gameParkedAircraft, 0, sizeof(gameParkedAircraft));

  memset(&testParkedEntity, 0, sizeof(testParkedEntity));
  testParkedEntity.inUse = true;
  testParkedEntity.s.number = 17;

  List *defs = Entity_LoadAll(string);
  testParkedEntity.def = defs->head->element;
  testParkedEntity.classname = Entity_Value(testParkedEntity.def, "classname")->string;
  testParkedEntity.s.origin = Entity_Value(testParkedEntity.def, "origin")->vec3;
  testParkedEntity.s.angles = MakeVec3(0.f, Entity_Value(testParkedEntity.def, "angle")->value, 0.f);

  G_misc_aircraft(&testParkedEntity, team);

  testParkedEntity.def = NULL;
  testParkedEntity.classname = NULL;

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  return G_ParkedAircraft(&testParkedEntity);
}

/**
 * @return The entity string of a parked aircraft of the class, which the aircraft is, and `rest` adds keys to.
 */
static const char *Test_ParkedString(const char *classname, int32_t aircraft, const char *rest) {
  return va("{ \"classname\" \"%s\" \"aircraft\" \"%s\" %s }", classname, Pm_Aircraft(aircraft)->name, rest);
}

/**
 * @brief An aircraft that stands parked rests on the ground beneath its origin, on its wheels and its tail skid, at
 * its three-point attitude and its angle, and is the aircraft it names, in a box that bullets meet it by; it stands in
 * no one's way, and may be shot at.
 */
START_TEST(parked_aircraft_rests_on_its_wheels) {

  const int32_t index = Test_ArmedAircraft();
  const PMoveAircraft *a = Pm_Aircraft(index);

  GameParkedAircraft *p = Test_SpawnParked(Test_ParkedString("misc_aircraft", index, "\"origin\" \"100 200 3\" \"angle\" \"90\""), NULL);
  ck_assert_ptr_nonnull(p);

  ck_assert_int_eq(p->aircraft, index);
  ck_assert_int_eq(testParkedEntity.s.PARKED_AIRCRAFT, index + 1);
  ck_assert_int_gt(testParkedEntity.s.model1, 0);
  ck_assert_int_eq(testParkedEntity.solid, SOLID_DEAD);
  ck_assert(testParkedEntity.takeDamage);
  ck_assert_int_eq(testParkedEntity.health, 150);
  ck_assert_int_eq(p->points, 2);
  ck_assert(!p->destroyed);
  ck_assert_float_eq(testParkedEntity.s.angles.y, 90.f);
  ck_assert_float_eq(testParkedEntity.s.angles.x, -a->groundPitch);

  // its lowest contact, a wheel or its skid, is on the ground, and nothing of them beneath it
  Vec3 forward, right, up;
  Vec3_Vectors(testParkedEntity.s.angles, &forward, &right, &up);

  const Vec3 contacts[] = {
    MakeVec3(a->wheels.x, .5f * a->track, a->wheels.z),
    MakeVec3(a->wheels.x, -.5f * a->track, a->wheels.z),
    a->skid,
  };

  float lowest = INFINITY;
  for (size_t i = 0; i < lengthof(contacts); i++) {
    lowest = Minf(lowest, testParkedEntity.s.origin.z + forward.z * contacts[i].x - right.z * contacts[i].y + up.z * contacts[i].z);
  }
  ck_assert_float_eq_tol(lowest, 0.f, .01f);
  ck_assert_float_eq(testParkedEntity.s.origin.x, 100.f);
  ck_assert_float_eq(testParkedEntity.s.origin.y, 200.f);

  // its box is its airframe's, which a bullet that strikes any part of it meets
  const Vec3 size = Box3_Size(testParkedEntity.bounds);
  ck_assert_float_gt(size.x, 3.f);
  ck_assert_float_gt(size.y, 3.f);
  ck_assert_float_gt(size.z, 1.f);

  // the keys that it takes
  p = Test_SpawnParked(Test_ParkedString("misc_aircraft", index, "\"health\" \"40\" \"points\" \"7\" \"objective\" \"raid\""), NULL);
  ck_assert_int_eq(testParkedEntity.health, 40);
  ck_assert_int_eq(testParkedEntity.maxHealth, 40);
  ck_assert_int_eq(p->points, 7);
  ck_assert_str_eq(p->objective, "raid");
} END_TEST

/**
 * @brief An aircraft that is no aircraft's, or an airship, or has no ground beneath it, is dropped or warned of.
 */
START_TEST(parked_aircraft_needs_an_aircraft) {

  ck_assert_ptr_null(Test_SpawnParked("{ \"classname\" \"misc_aircraft\" }", NULL));
  ck_assert_ptr_eq(testFreed, &testParkedEntity);

  ck_assert_ptr_null(Test_SpawnParked("{ \"classname\" \"misc_aircraft\" \"aircraft\" \"no-such-aircraft\" }", NULL));
  ck_assert_ptr_eq(testFreed, &testParkedEntity);

  int32_t airship = -1;
  for (int32_t i = 0; i < Pm_NumAircraft() && airship < 0; i++) {
    airship = Pm_Aircraft(i)->airship ? i : -1;
  }

  if (airship >= 0) {
    ck_assert_ptr_null(Test_SpawnParked(Test_ParkedString("misc_aircraft", airship, ""), NULL));
    ck_assert_ptr_eq(testFreed, &testParkedEntity);
  }

  // one that is the other team's is warned of, and stands
  gameLevel.teams = true;
  const int32_t theirs = Test_TeamAircraft(&gameTeamList[TEAM_BLUE], &gameTeamList[TEAM_RED]);
  ck_assert_int_ge(theirs, 0);

  ck_assert_ptr_nonnull(Test_SpawnParked(Test_ParkedString("misc_aircraft_team1", theirs, ""), &gameTeamList[TEAM_RED]));
  ck_assert_int_eq(testParkedWarnings, 1);

  // and one of its own is not
  const int32_t ours = Test_TeamAircraft(&gameTeamList[TEAM_RED], &gameTeamList[TEAM_BLUE]);
  ck_assert_int_ge(ours, 0);

  ck_assert_ptr_nonnull(Test_SpawnParked(Test_ParkedString("misc_aircraft_team1", ours, ""), &gameTeamList[TEAM_RED]));
  ck_assert_int_eq(testParkedWarnings, 0);
} END_TEST

/**
 * @brief A field is flat, so the ground beneath a parked aircraft is at its origin's height: one with its ground some
 * metres from it is warned of, though it stands where the ground is.
 */
START_TEST(parked_aircraft_warns_of_ground_that_is_not_the_fields) {

  const int32_t index = Test_ArmedAircraft();

  GameParkedAircraft *p = Test_SpawnParked(Test_ParkedString("misc_aircraft", index, "\"origin\" \"0 0 2\""), NULL);
  ck_assert_ptr_nonnull(p);
  ck_assert_int_eq(testParkedWarnings, 0);

  p = Test_SpawnParked(Test_ParkedString("misc_aircraft", index, "\"origin\" \"0 0 9\""), NULL);
  ck_assert_ptr_nonnull(p);
  ck_assert_int_eq(testParkedWarnings, 1);

  // it stands on the ground, whatever its origin said
  const PMoveAircraft *a = Pm_Aircraft(index);
  ck_assert_float_lt(testParkedEntity.s.origin.z, 9.f);
  ck_assert_float_gt(testParkedEntity.s.origin.z, 0.f);
  ck_assert_float_lt(testParkedEntity.s.origin.z, 4.f + a->wheels.z * -1.f);
} END_TEST

/**
 * @brief An aircraft parked is destroyed when the damage reaches its health, and scores for the enemy pilot who did it
 * the most damage, once: it explodes, as an aircraft that crashes does, burns where it stood, is no more to be shot,
 * and is cleared away after it has burned.
 */
START_TEST(parked_aircraft_explodes_and_scores_once) {

  GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];
  blue->persistent.team = &gameTeamList[TEAM_BLUE];
  gameLevel.teams = true;
  testFriendlyFire.value = 0.f;

  const int32_t ours = Test_TeamAircraft(&gameTeamList[TEAM_BLUE], &gameTeamList[TEAM_RED]);
  ck_assert_int_ge(ours, 0);

  GameParkedAircraft *p = Test_SpawnParked(Test_ParkedString("misc_aircraft_team2", ours, "\"health\" \"100\" \"points\" \"3\""),
                                           &gameTeamList[TEAM_BLUE]);
  ck_assert_ptr_nonnull(p);

  // a bullet damages it, and is remembered; it takes nothing more of the damage, which no blood is shed for
  GameDamage bullet = { .attacker = &testEntities[0], .damage = 40, .flags = DMG_BULLET };
  G_ParkedAircraft_Damage(p, &bullet);
  ck_assert_int_eq(bullet.damage, 0);
  ck_assert_int_eq(testParkedEntity.health, 60);
  ck_assert_float_eq(p->damage[0], 40.f);
  ck_assert(!p->destroyed);
  ck_assert_int_eq(red->persistent.score, 0);
  ck_assert_int_eq(testAircraftHits, 1);
  ck_assert_int_eq(testCrash.count, 0);

  // a bomb's blast, at the last, destroys it: it explodes, where it stood, and the pilot is scored
  gameLevel.time = 5000;
  G_ParkedAircraft_Damage(p, &(GameDamage) { .attacker = &testEntities[0], .damage = 200, .flags = 0 });
  ck_assert(p->destroyed);
  ck_assert_int_eq(p->time, 5000);
  ck_assert_int_eq(red->persistent.score, 3);
  ck_assert(!testParkedEntity.takeDamage);
  ck_assert_int_eq(testParkedEntity.solid, SOLID_NOT);
  ck_assert(testParkedEntity.s.effects & EF_ENGINE_FIRE);
  ck_assert(testParkedEntity.s.effects & EF_CORPSE);

  // the crash is told of, as an aircraft's is, where it stood and at the entity's number, at a crash's speed
  ck_assert_int_eq(testAircraftHits, 1);
  ck_assert_int_eq(testCrash.count, 1);
  ck_assert_int_eq(testCrash.entity, testParkedEntity.s.number);
  ck_assert_float_lt(Vec3_Distance(testCrash.origin, testParkedEntity.s.origin), .01f);
  ck_assert_float_gt(Vec3_Length(testCrash.velocity), 30.f);

  ck_assert_ptr_nonnull(strstr(testBroadcast, "an enemy"));
  ck_assert_ptr_nonnull(strstr(testBroadcast, Pm_Aircraft(ours)->title));

  // a burning one is not scored again, nor damaged
  G_ParkedAircraft_Damage(p, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(red->persistent.score, 3);
  ck_assert_int_eq(testCrash.count, 1);
  ck_assert_int_eq(testAircraftHits, 1);

  // it burns where it stands, and is cleared away when it has burned
  gameLevel.time = 5000 + 29000;
  G_ParkedAircraft_Think(&testParkedEntity);
  ck_assert_ptr_null(testFreed);
  ck_assert_int_gt(testParkedEntity.nextThink, gameLevel.time);

  gameLevel.time = 5000 + 30000;
  G_ParkedAircraft_Think(&testParkedEntity);
  ck_assert_ptr_eq(testFreed, &testParkedEntity);
} END_TEST

/**
 * @brief One that no team owns scores for any pilot, and is told of as an aircraft, and not an enemy's.
 */
START_TEST(parked_aircraft_of_no_team_scores_for_anyone) {

  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];
  gameLevel.teams = true;

  const int32_t index = Test_ArmedAircraft();

  GameParkedAircraft *p = Test_SpawnParked(Test_ParkedString("misc_aircraft", index, "\"health\" \"10\""), NULL);
  G_ParkedAircraft_Damage(p, &(GameDamage) { .attacker = &testEntities[0], .damage = 10, .flags = DMG_BULLET });

  ck_assert(p->destroyed);
  ck_assert_int_eq(red->persistent.score, 2);
  ck_assert_ptr_null(strstr(testBroadcast, "an enemy"));
} END_TEST

/**
 * @brief It takes its own team's fire as `g_friendlyFire` allows, as a balloon and a gun do: none at 0, which costs the
 * pilot nothing, a share at one half, and at 1 the whole of it, which destroys it, at a team kill's cost.
 */
START_TEST(parked_aircraft_friendly_fire) {

  GameClient *blue = Test_Client(1, NULL, NULL);
  blue->persistent.team = &gameTeamList[TEAM_BLUE];
  gameLevel.teams = true;

  const int32_t ours = Test_TeamAircraft(&gameTeamList[TEAM_BLUE], &gameTeamList[TEAM_RED]);
  ck_assert_int_ge(ours, 0);

  GameParkedAircraft *p = Test_SpawnParked(Test_ParkedString("misc_aircraft_team2", ours, "\"health\" \"100\""), &gameTeamList[TEAM_BLUE]);

  testFriendlyFire.value = 0.f;
  G_ParkedAircraft_Damage(p, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(testParkedEntity.health, 100);
  ck_assert(!p->destroyed);
  ck_assert_float_eq(p->damage[1], 0.f);
  ck_assert_int_eq(blue->persistent.score, 0);

  testFriendlyFire.value = .5f;
  G_ParkedAircraft_Damage(p, &(GameDamage) { .attacker = &testEntities[1], .damage = 40, .flags = DMG_BULLET });
  ck_assert_int_eq(testParkedEntity.health, 80);
  ck_assert(!p->destroyed);

  testFriendlyFire.value = 1.f;
  G_ParkedAircraft_Damage(p, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(p->destroyed);
  ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);
  ck_assert_ptr_nonnull(strstr(testBroadcast, "their own team's"));

  // the enemy's fire is not shielded by it
  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  testFriendlyFire.value = 0.f;
  p = Test_SpawnParked(Test_ParkedString("misc_aircraft_team2", ours, "\"health\" \"100\""), &gameTeamList[TEAM_BLUE]);
  G_ParkedAircraft_Damage(p, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert(p->destroyed);
} END_TEST

/**
 * @brief What the generic damage code knows of a parked aircraft is the damage that it consumes: none is left of it.
 */
START_TEST(parked_aircraft_is_found_by_its_entity) {

  GameParkedAircraft *p = Test_SpawnParked(Test_ParkedString("misc_aircraft", Test_ArmedAircraft(), ""), NULL);
  ck_assert_ptr_eq(G_ParkedAircraft(&testParkedEntity), p);

  GameEntity other = { .inUse = true };
  ck_assert_ptr_null(G_ParkedAircraft(&other));

  // a slot of an earlier level, whose entity is another thing now, is not it
  testParkedEntity.Think = NULL;
  ck_assert_ptr_null(G_ParkedAircraft(&testParkedEntity));
} END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameParkedTests(TCase *tcase) {

  tcase_add_test(tcase, parked_aircraft_rests_on_its_wheels);
  tcase_add_test(tcase, parked_aircraft_needs_an_aircraft);
  tcase_add_test(tcase, parked_aircraft_warns_of_ground_that_is_not_the_fields);
  tcase_add_test(tcase, parked_aircraft_explodes_and_scores_once);
  tcase_add_test(tcase, parked_aircraft_of_no_team_scores_for_anyone);
  tcase_add_test(tcase, parked_aircraft_friendly_fire);
  tcase_add_test(tcase, parked_aircraft_is_found_by_its_entity);
}
