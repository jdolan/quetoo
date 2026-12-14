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

#include "tests.h"
#include "cg_grass.h"

Quetoo quetoo;

/**
 * @brief Setup fixture.
 */
void setup(void) {
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {
}

/**
 * @brief The sequence misc_vegetation placed its trees by before it shared it with the grass. A map's
 * trees stand where they did only if it still draws the same numbers.
 */
static float Test_VegetationRandom(uint64_t *state) {

  uint64_t z = (*state += 0x9e3779b97f4a7c15ull);
  z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ull;
  z = (z ^ (z >> 27)) * 0x94d049bb133111ebull;
  z ^= z >> 31;

  return (float) (z >> 40) / (float) (1ull << 24);
}

START_TEST(check_Cg_SplitMix) {

  uint64_t a = 12345, b = 12345;

  for (int32_t i = 0; i < 1000; i++) {
    const float r = Cg_SplitMix(&a);
    ck_assert_float_eq(r, Test_VegetationRandom(&b));
    ck_assert(r >= 0.f && r < 1.f);
  }
} END_TEST

START_TEST(check_Cg_GrassHash) {

  // a tile comes back the same
  ck_assert_uint_eq(Cg_GrassHash(7, 3, -5), Cg_GrassHash(7, 3, -5));

  // and differs from its neighbours, its mirror and another seed's
  ck_assert_uint_ne(Cg_GrassHash(7, 3, -5), Cg_GrassHash(7, 4, -5));
  ck_assert_uint_ne(Cg_GrassHash(7, 3, -5), Cg_GrassHash(7, 3, -4));
  ck_assert_uint_ne(Cg_GrassHash(7, 3, -5), Cg_GrassHash(7, -5, 3));
  ck_assert_uint_ne(Cg_GrassHash(7, 3, -5), Cg_GrassHash(8, 3, -5));

  // no two tiles of a square of the map, across the origin, share a seed
  static uint64_t seen[16 * 16];
  int32_t n = 0;
  for (int32_t ty = -8; ty < 8; ty++) {
    for (int32_t tx = -8; tx < 8; tx++) {
      const uint64_t hash = Cg_GrassHash(1, tx, ty);
      for (int32_t i = 0; i < n; i++) {
        ck_assert_uint_ne(seen[i], hash);
      }
      seen[n++] = hash;
    }
  }
} END_TEST

START_TEST(check_Cg_GrassTile) {

  const float size = 64.f;

  ck_assert_int_eq(0, Cg_GrassTile(0.f, size));
  ck_assert_int_eq(0, Cg_GrassTile(63.9f, size));
  ck_assert_int_eq(1, Cg_GrassTile(64.f, size));
  ck_assert_int_eq(-1, Cg_GrassTile(-0.1f, size));
  ck_assert_int_eq(-1, Cg_GrassTile(-64.f, size));
  ck_assert_int_eq(-2, Cg_GrassTile(-64.1f, size));

  ck_assert_float_eq(0.f, Cg_GrassTileDistance(0, 0, size, MakeVec2(10.f, 20.f)));
  ck_assert_float_eq(36.f, Cg_GrassTileDistance(0, 0, size, MakeVec2(100.f, 20.f)));
  ck_assert_float_eq(5.f, Cg_GrassTileDistance(0, 0, size, MakeVec2(-3.f, -4.f)));
  ck_assert_float_eq(10.f, Cg_GrassTileDistance(-1, -1, size, MakeVec2(10.f, 0.f)));
} END_TEST

START_TEST(check_Cg_GrassSample) {

  const float size = 64.f;
  const int32_t cells = 32;

  for (int32_t ty = -2; ty <= 2; ty++) {
    for (int32_t tx = -2; tx <= 2; tx++) {
      for (int32_t i = 0; i < cells * cells; i++) {

        const CGameGrassSample s = Cg_GrassSample(9, tx, ty, i, cells, size);
        const CGameGrassSample again = Cg_GrassSample(9, tx, ty, i, cells, size);

        // placement is a function of the tile and the try alone
        ck_assert_float_eq(s.point.x, again.point.x);
        ck_assert_float_eq(s.point.y, again.point.y);
        ck_assert_float_eq(s.chance, again.chance);
        ck_assert_float_eq(s.yaw, again.yaw);

        // inside its own cell, so that clumps spread evenly and never leave their tile
        const float cell = size / cells;
        const float x0 = tx * size + (i % cells) * cell, y0 = ty * size + (i / cells) * cell;
        ck_assert(s.point.x >= x0 && s.point.x <= x0 + cell);
        ck_assert(s.point.y >= y0 && s.point.y <= y0 + cell);

        ck_assert(s.chance >= 0.f && s.chance < 1.f);
        ck_assert(s.yaw >= 0.f && s.yaw < 360.f);
        ck_assert(s.height >= 0.f && s.height < 1.f);
        ck_assert(s.pick >= 0.f && s.pick < 1.f);
      }
    }
  }

  // another seed, or another tile, places them differently
  const CGameGrassSample a = Cg_GrassSample(9, 0, 0, 5, cells, size);
  const CGameGrassSample b = Cg_GrassSample(10, 0, 0, 5, cells, size);
  const CGameGrassSample c = Cg_GrassSample(9, 1, 0, 5, cells, size);
  ck_assert(a.point.x != b.point.x || a.point.y != b.point.y);
  ck_assert(a.chance != c.chance);
} END_TEST

START_TEST(check_Cg_GrassDensity) {

  const int32_t cells = 32;

  int32_t previous = 0;
  for (float density = 0.f; density <= 1.f; density += .25f) {

    int32_t count = 0;
    for (int32_t i = 0; i < cells * cells; i++) {
      const CGameGrassSample s = Cg_GrassSample(3, 4, 5, i, cells, 64.f);
      if (s.chance < density) {
        count++;
      }
    }

    // a higher density keeps every clump a lower one does, and about its share of them
    ck_assert_int_ge(count, previous);
    ck_assert(fabsf(count - density * cells * cells) < .08f * cells * cells);
    previous = count;
  }
} END_TEST

START_TEST(check_Cg_GrassBudget) {

  CGameGrassBudget budget;

  // a frame's first step is always allowed, even of no time, so that the grass is built at all
  Cg_GrassBudgetBegin(&budget, 0);
  ck_assert(Cg_GrassBudgetAllows(&budget));
  Cg_GrassBudgetCharge(&budget, 10, 4);
  ck_assert(!Cg_GrassBudgetAllows(&budget));

  Cg_GrassBudgetBegin(&budget, 1000000);
  int32_t steps = 0;
  while (Cg_GrassBudgetAllows(&budget)) {
    Cg_GrassBudgetCharge(&budget, 300000, 32);
    steps++;
  }

  // steps are charged what they took, and the one that crosses the limit is the last
  ck_assert_int_eq(4, steps);
  ck_assert_int_eq(4, budget.steps);
  ck_assert_int_eq(128, budget.tries);
  ck_assert_uint_eq(1200000, budget.spent);

  // a new frame starts afresh
  Cg_GrassBudgetBegin(&budget, 1000000);
  ck_assert_uint_eq(0, budget.spent);
  ck_assert_int_eq(0, budget.tries);
  ck_assert(Cg_GrassBudgetAllows(&budget));

  // and a step that spends less than the limit leaves room for another
  Cg_GrassBudgetCharge(&budget, 999999, 1);
  ck_assert(Cg_GrassBudgetAllows(&budget));
  Cg_GrassBudgetCharge(&budget, 1, 1);
  ck_assert(!Cg_GrassBudgetAllows(&budget));
} END_TEST

START_TEST(check_Cg_GrassAhead) {

  // 60 metres a second, a second ahead
  Vec2 ahead = Cg_GrassAhead(MakeVec2(100.f, 0.f), MakeVec2(99.f, 0.f), 1.f / 60.f, 1.f, 128.f);
  ck_assert_float_eq_tol(160.f, ahead.x, .01f);
  ck_assert_float_eq_tol(0.f, ahead.y, .01f);

  // but no further than the most
  ahead = Cg_GrassAhead(MakeVec2(0.f, 0.f), MakeVec2(0.f, -50.f), 1.f / 60.f, 1.f, 128.f);
  ck_assert_float_eq_tol(128.f, ahead.y, .01f);

  // and none while the world stands still
  ahead = Cg_GrassAhead(MakeVec2(5.f, 6.f), MakeVec2(0.f, 0.f), 0.f, 1.f, 128.f);
  ck_assert_float_eq(5.f, ahead.x);
  ck_assert_float_eq(6.f, ahead.y);
} END_TEST

START_TEST(check_Cg_MaskSample) {

  // rows from the north: the top row is 0 and 255, the bottom row 255 and 0
  const byte mask[] = { 0, 255, 255, 0 };

  ck_assert_float_eq(0.f, Cg_MaskSample(mask, 2, 2, 0.f, 1.f));
  ck_assert_float_eq(1.f, Cg_MaskSample(mask, 2, 2, 1.f, 1.f));
  ck_assert_float_eq(1.f, Cg_MaskSample(mask, 2, 2, 0.f, 0.f));
  ck_assert_float_eq(0.f, Cg_MaskSample(mask, 2, 2, 1.f, 0.f));
  ck_assert_float_eq_tol(.5f, Cg_MaskSample(mask, 2, 2, .5f, 1.f), 1e-6f);

  // and it holds at its edge beyond them
  ck_assert_float_eq(1.f, Cg_MaskSample(mask, 2, 2, -3.f, -3.f));
} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_grass");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_Cg_SplitMix);
  tcase_add_test(tcase, check_Cg_GrassHash);
  tcase_add_test(tcase, check_Cg_GrassTile);
  tcase_add_test(tcase, check_Cg_GrassSample);
  tcase_add_test(tcase, check_Cg_GrassDensity);
  tcase_add_test(tcase, check_Cg_GrassBudget);
  tcase_add_test(tcase, check_Cg_GrassAhead);
  tcase_add_test(tcase, check_Cg_MaskSample);

  Suite *suite = suite_create("check_grass");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
