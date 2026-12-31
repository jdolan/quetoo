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

/*
 * The game's `g_aces_damage.c` is included below, for what it defines that the stubs of the other tests do too, under other names:
 * they are renamed before any header declares them.
 */
#define G_CollideAircraft Real_G_CollideAircraft
#define G_ForgetTouches Real_G_ForgetTouches
#define G_AircraftBreakWing Real_G_AircraftBreakWing
#define G_ReportDamage Real_G_ReportDamage
#define G_AircraftZones Real_G_AircraftZones
#define G_AircraftHit Real_G_AircraftHit
#define G_AircraftBlast Real_G_AircraftBlast
#define G_AircraftCrash Real_G_AircraftCrash
#define G_LocateDamage_Aces Real_G_LocateDamage_Aces
#define G_NearTrees Test_NearTrees
#define G_TreeTop Test_TreeTop

#include "tests_g_aces.h"

/**
 * @file
 * @brief Tests of an aircraft that strikes a tree: its trunk and its crown. They run the game's own
 * `g_aces_damage.c`, which the other tests stub, by including it here under other names for what it
 * defines in common with the stubs, and giving it a tree of the test's for `G_NearTrees` to find.
 */

static VegetationTree testTree;

/**
 * @brief The world, which a trunk is struck as, in the game's table of entities.
 */
static GameEntity testWorld;

static float Test_TreeTop(void) {
  return testTree.origin.z + testTree.height;
}

static void Test_NearTrees(const Vec3 point, float radius, VegetationNearFunc func, void *data) {
  func(&testTree, data);
}

#include "g_aces_damage.c"

/**
 * @brief Puts a client's aircraft in the air at the point, flying along x at the speed, and the tree of the test where it stands.
 */
static GameClient *Test_TreeFlier(int32_t index, const Vec3 origin, float speed, const VegetationTree *tree) {

  GameClient *cl = Test_Client(0, NULL, NULL);
  const PMoveAircraft *a = Pm_Aircraft(index);

  gameAircraft[cl->ps.client] = (GameAircraftState) { .index = index, .airframe = 1.f, .engine = 1.f, .elevator = 1.f, .ailerons = 1.f, .rudder = 1.f };

  cl->ps.pmState = (PMoveState) { .type = PM_NORMAL, .origin = origin, .velocity = MakeVec3(speed, 0.f, 0.f) };
  cl->ps.pmState.params.bounds = a->bounds;
  cl->entity->s.origin = origin;
  cl->entity->velocity = cl->ps.pmState.velocity;

  G_ForgetTouches(NULL);
  gameLevel.time = 10000;
  testTree = *tree;
  ge.entities[0] = &testWorld;

  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.WriteDir = Test_WriteDir;
  gi.Multicast = Test_Multicast;

  return cl;
}

/**
 * @brief An aircraft that flies into a tall tree's crown, above its trunk, loses some of its airframe and some of its speed
 * in the frame that it is in, and its parts and its pilot are none the worse; one that is slower than a touch, or higher than
 * the tree, or a crown's width off, is none the worse at all.
 */
START_TEST(aircraft_is_slowed_in_a_crown) {

  Test_ForEachAeroplane(i) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    // a tree whose crown is a ball 14 m about a point 26 m up, and whose trunk ends 20 m up
    const VegetationTree tree = { .origin = MakeVec3(0.f, 0.f, 0.f), .height = 40.f };
    const Vec3 inside = MakeVec3(0.f, 0.f, .9f * tree.height);

    GameClient *cl = Test_TreeFlier(i, inside, 40.f, &tree);
    GameAircraftState *s = &gameAircraft[cl->ps.client];

    G_CollideAircraft(cl);

    ck_assert_msg(s->airframe < 1.f, "%s loses none of its airframe in a crown", a->name);
    ck_assert_msg(cl->ps.pmState.velocity.x < 40.f && cl->ps.pmState.velocity.x > 30.f, "%s is at %.1f m/s in a crown, from 40", a->name,
                  cl->ps.pmState.velocity.x);
    ck_assert_int_eq(0, G_LostSurfaces(s));
    ck_assert_int_eq(0, s->killTime);

    // slower than a touch
    cl = Test_TreeFlier(i, inside, PM_COLLISION_TOUCH - 1.f, &tree);
    G_CollideAircraft(cl);
    ck_assert_float_eq(1.f, gameAircraft[cl->ps.client].airframe);
    ck_assert_float_eq(PM_COLLISION_TOUCH - 1.f, cl->ps.pmState.velocity.x);

    // above the highest treetop, no box is made
    cl = Test_TreeFlier(i, MakeVec3(0.f, 0.f, tree.height + a->radius + 1.f), 40.f, &tree);
    G_CollideAircraft(cl);
    ck_assert_float_eq(1.f, gameAircraft[cl->ps.client].airframe);
    ck_assert_float_eq(40.f, cl->ps.pmState.velocity.x);

    // beyond a crown's width and its own
    cl = Test_TreeFlier(i, MakeVec3(0.f, a->radius + 15.f, .9f * tree.height), 40.f, &tree);
    G_CollideAircraft(cl);
    ck_assert_float_eq(1.f, gameAircraft[cl->ps.client].airframe);
    ck_assert_float_eq(40.f, cl->ps.pmState.velocity.x);
  }
} END_TEST

/**
 * @brief An aircraft that flies fast into a tree's trunk is struck by it as it would be by another aircraft's fuselage, at that
 * speed: it loses what a collision at that speed costs, and half its speed; and it is told once for each time that it meets
 * the tree, not for each frame that it is in it.
 */
START_TEST(aircraft_strikes_a_trunk) {

  Test_ForEachAeroplane(i) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    const VegetationTree tree = { .origin = MakeVec3(0.f, 0.f, 0.f), .height = 30.f };

    // as fast as any flew, through the middle of the trunk, where the aircraft's middle is
    GameClient *cl = Test_TreeFlier(i, MakeVec3(0.f, 0.f, 4.f), 80.f, &tree);
    GameAircraftState *s = &gameAircraft[cl->ps.client];

    G_CollideAircraft(cl);

    ck_assert_msg(s->collision.time == gameLevel.time, "%s is not struck by a trunk at 80 m/s", a->name);
    ck_assert_float_lt(cl->ps.pmState.velocity.x, 80.f * .5f + .01f);

    // the next frame, in the same tree, is the same strike
    const uint32_t struck = s->collision.time;
    const float slowed = cl->ps.pmState.velocity.x;
    gameLevel.time += QUETOO_TICK_MILLIS;
    G_CollideAircraft(cl);
    ck_assert_float_eq(slowed, cl->ps.pmState.velocity.x);
    ck_assert_int_eq(struck, s->collision.time);
  }
} END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameTreeTests(TCase *tcase) {

  tcase_add_test(tcase, aircraft_is_slowed_in_a_crown);
  tcase_add_test(tcase, aircraft_strikes_a_trunk);
}
