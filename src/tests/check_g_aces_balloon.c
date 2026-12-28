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
 * @brief Tests of the observation balloons.
 */

/**
 * @brief A balloon's box, which bullets meet it by, is its envelope and basket turned as it hangs, and
 * kept to the world's axes: long along x when it points along x, and along y when it points along y.
 */
START_TEST(balloon_bounds_turn_with_its_heading) {

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"func_balloon\" \"angle\" \"0\" }", NULL);
  ck_assert_float_eq(b->heading, 0.f);

  Vec3 size = Box3_Size(testBalloonEntity.bounds);
  ck_assert_float_gt(size.x, 1.5f * size.y);

  b = Test_SpawnBalloon("{ \"classname\" \"func_balloon\" \"angle\" \"90\" }", NULL);
  ck_assert_float_eq(b->heading, 90.f);

  size = Box3_Size(testBalloonEntity.bounds);
  ck_assert_float_gt(size.y, 1.5f * size.x);

  // it hangs, and bounds, about its origin as it sways
  gameLevel.time = 5000;
  G_Balloon_Think(&testBalloonEntity);
  size = Box3_Size(testBalloonEntity.bounds);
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
  testFriendlyFire.value = 0.f;

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"health\" \"100\" \"points\" \"7\" }",
                                     &gameTeamList[TEAM_BLUE]);
  ck_assert_int_eq(b->points, 7);
  ck_assert_int_eq(testBalloonEntity.health, 100);

  // a bullet damages it and does not burn it, and is remembered
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[0], .damage = 40, .flags = DMG_BULLET });
  ck_assert_int_eq(testBalloonEntity.health, 60);
  ck_assert_int_eq(b->state, G_BALLOON_HANGING);
  ck_assert_float_eq(b->damage[0], 40.f);
  ck_assert_int_eq(red->persistent.score, 0);

  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[0], .damage = 60, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);
  ck_assert_int_eq(testBalloonEntity.solid, SOLID_NOT);
  ck_assert(!testBalloonEntity.takeDamage);
  ck_assert_int_eq(red->persistent.score, 7);

  // a burning balloon is not scored again
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(red->persistent.score, 7);

  // and falls, still burning, once it has burned
  gameLevel.time = 4000;
  b->time = 0;
  G_Balloon_Think(&testBalloonEntity);
  ck_assert_int_eq(b->state, G_BALLOON_FALLING);
} END_TEST

/**
 * @brief A balloon shot down on its way up burns where it caught, short of its height, and does not leap
 * up to its height to fall from there.
 */
START_TEST(balloon_burns_where_it_caught) {

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"func_balloon\" \"health\" \"100\" }", NULL);

  // half a minute into its haul, it is some hundreds of metres short of its height
  b->state = G_BALLOON_RISING;
  b->time = 0;
  gameLevel.time = 30000;
  G_Balloon_Think(&testBalloonEntity);
  ck_assert_int_eq(b->state, G_BALLOON_RISING);

  const float caught = testBalloonEntity.s.origin.z;
  ck_assert_float_lt(caught, b->rest.z - 500.f);

  Test_Client(0, NULL, NULL);
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[0], .damage = 100, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);

  // it sways a metre or two as it burns, and no more
  for (uint32_t t = 0; t < 3000; t += QUETOO_TICK_MILLIS) {
    gameLevel.time = 30000 + t;
    G_Balloon_Think(&testBalloonEntity);
    ck_assert_int_eq(b->state, G_BALLOON_BURNING);
    ck_assert_float_lt(fabsf(testBalloonEntity.s.origin.z - caught), 4.f);
  }

  // and falls from there
  gameLevel.time = 34000;
  G_Balloon_Think(&testBalloonEntity);
  ck_assert_int_eq(b->state, G_BALLOON_FALLING);
  ck_assert_float_lt(testBalloonEntity.s.origin.z, caught + 4.f);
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

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"health\" \"100\" }", &gameTeamList[TEAM_BLUE]);

  testFriendlyFire.value = 0.f;
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(testBalloonEntity.health, 100);
  ck_assert_int_eq(b->state, G_BALLOON_HANGING);
  ck_assert_float_eq(b->damage[1], 0.f);
  ck_assert_int_eq(blue->persistent.score, 0);

  testFriendlyFire.value = .5f;
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[1], .damage = 40, .flags = DMG_BULLET });
  ck_assert_int_eq(testBalloonEntity.health, 80);
  ck_assert_int_eq(b->state, G_BALLOON_HANGING);

  testFriendlyFire.value = 1.f;
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);
  ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);

  // the enemy's fire is not shielded by it
  GameClient *red = Test_Client(0, NULL, NULL);
  red->persistent.team = &gameTeamList[TEAM_RED];

  testFriendlyFire.value = 0.f;
  b = Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"health\" \"100\" }", &gameTeamList[TEAM_BLUE]);
  G_Balloon_Damage(b, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
  ck_assert_int_eq(b->state, G_BALLOON_BURNING);
} END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameBalloonTests(TCase *tcase) {

  tcase_add_test(tcase, balloon_bounds_turn_with_its_heading);
  tcase_add_test(tcase, balloon_burns_and_scores_once);
  tcase_add_test(tcase, balloon_burns_where_it_caught);
  tcase_add_test(tcase, balloon_friendly_fire);
}
