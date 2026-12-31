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
#include "cg_aces_placement.h"
#include "bg_vegetation.h"
#include "bg_hedges.h"
#include "bg_borders.h"
#include <sys/resource.h>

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
 * @brief A density above 1 packs a tile's tries closer, by its square root along each axis, so that it
 * thickens the grass; at 1 or below it leaves them, and thins them by chance. The squares stay
 * between 1 and GRASS_MAX_CELLS along each axis.
 */
START_TEST(check_Cg_GrassCells) {

  ck_assert_int_eq(Cg_GrassCells(64.f, 2.f, 1.f), 32);
  ck_assert_int_eq(Cg_GrassCells(64.f, 2.f, 4.f), 64);
  ck_assert_int_eq(Cg_GrassCells(64.f, 2.f, .25f), 32);
  ck_assert_int_eq(Cg_GrassCells(64.f, 3.5f, 1.f), 18);
  ck_assert_int_eq(Cg_GrassCells(64.f, 3.5f, 3.f), 32);
  ck_assert_int_eq(Cg_GrassCells(64.f, .1f, 100.f), GRASS_MAX_CELLS);
  ck_assert_int_eq(Cg_GrassCells(64.f, 1000.f, 1.f), 1);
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
        ck_assert(s.tint >= 0.f && s.tint < 1.f);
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

/**
 * @brief A colour map's pixels are rows from the north, and the corners and the center of its extent
 * fall on the pixels' centers, or between them.
 */
START_TEST(check_Cg_ColorMapSample) {

  // rows from the north: red and green over blue and white
  const byte rgb[] = { 255, 0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255 };
  const Vec3 colors[] = { MakeVec3(1.f, 0.f, 0.f), MakeVec3(0.f, 1.f, 0.f), MakeVec3(0.f, 0.f, 1.f), MakeVec3(1.f, 1.f, 1.f) };

  // north-west, north-east, south-west, south-east
  const float corners[][2] = { { 0.f, 1.f }, { 1.f, 1.f }, { 0.f, 0.f }, { 1.f, 0.f } };

  for (int32_t i = 0; i < 4; i++) {
    const Vec3 c = Cg_ColorMapSample(rgb, 2, 2, corners[i][0], corners[i][1]);
    ck_assert_float_eq(colors[i].x, c.x);
    ck_assert_float_eq(colors[i].y, c.y);
    ck_assert_float_eq(colors[i].z, c.z);
  }

  // the center is the mean of all four, and the middle of an edge the mean of its two
  Vec3 c = Cg_ColorMapSample(rgb, 2, 2, .5f, .5f);
  ck_assert_float_eq_tol(.5f, c.x, 1e-6f);
  ck_assert_float_eq_tol(.5f, c.y, 1e-6f);
  ck_assert_float_eq_tol(.5f, c.z, 1e-6f);

  c = Cg_ColorMapSample(rgb, 2, 2, .5f, 1.f);
  ck_assert_float_eq_tol(.5f, c.x, 1e-6f);
  ck_assert_float_eq_tol(.5f, c.y, 1e-6f);
  ck_assert_float_eq_tol(0.f, c.z, 1e-6f);

  // a quarter of the way between red and green along the north edge
  c = Cg_ColorMapSample(rgb, 2, 2, .25f, 1.f);
  ck_assert_float_eq_tol(.75f, c.x, 1e-6f);
  ck_assert_float_eq_tol(.25f, c.y, 1e-6f);

  // and it holds at its edge beyond them
  c = Cg_ColorMapSample(rgb, 2, 2, -3.f, 7.f);
  ck_assert_float_eq(1.f, c.x);
  ck_assert_float_eq(0.f, c.y);
} END_TEST

/**
 * @brief A colour map larger than its longest side is scaled down to it, in proportion, and one no
 * larger is left alone.
 */
START_TEST(check_Cg_ColorMapSize) {

  int32_t w, h;

  Cg_ColorMapSize(4096, 4096, 1024, &w, &h);
  ck_assert_int_eq(1024, w);
  ck_assert_int_eq(1024, h);

  Cg_ColorMapSize(4096, 2048, 1024, &w, &h);
  ck_assert_int_eq(1024, w);
  ck_assert_int_eq(512, h);

  Cg_ColorMapSize(100, 8000, 1024, &w, &h);
  ck_assert_int_eq(13, w);
  ck_assert_int_eq(1024, h);

  Cg_ColorMapSize(1, 5000, 1024, &w, &h);
  ck_assert_int_eq(1, w);
  ck_assert_int_eq(1024, h);

  Cg_ColorMapSize(1024, 300, 1024, &w, &h);
  ck_assert_int_eq(1024, w);
  ck_assert_int_eq(300, h);
} END_TEST

/**
 * @brief The shrunken map's pixels are the means of the pixels they cover.
 */
START_TEST(check_Cg_ColorMapShrink) {

  // 4 by 2, to 2 by 1: each result pixel is the mean of a 2 by 2 block
  const byte src[] = {
    0, 0, 0,     100, 50, 10,    200, 200, 200,  255, 255, 255,
    100, 50, 30, 200, 100, 0,    0, 0, 0,        255, 255, 255,
  };

  byte dst[2 * 1 * 3];
  Cg_ColorMapShrink(src, 4 * 3, 3, 4, 2, dst, 2, 1);

  ck_assert_int_eq(100, dst[0]);
  ck_assert_int_eq(50, dst[1]);
  ck_assert_int_eq(10, dst[2]);
  ck_assert_int_eq(178, dst[3]);
  ck_assert_int_eq(178, dst[4]);
  ck_assert_int_eq(178, dst[5]);

  // 3 by 1 to 2 by 1: the middle pixel is shared, half to each
  const byte row[] = { 0, 0, 0, 90, 90, 90, 180, 180, 180 };
  Cg_ColorMapShrink(row, 3 * 3, 3, 3, 1, dst, 2, 1);

  ck_assert_int_eq(30, dst[0]);
  ck_assert_int_eq(150, dst[3]);

  // rows padded, and pixels four bytes apart, as a decoded image's are
  const byte padded[] = { 90, 0, 0, 255, 0, 90, 0, 255, 0, 0, 90, 255, 7, 7 };
  byte one[3];
  Cg_ColorMapShrink(padded, 14, 4, 3, 1, one, 1, 1);
  ck_assert_int_eq(30, one[0]);
  ck_assert_int_eq(30, one[1]);
  ck_assert_int_eq(30, one[2]);

  // to its own size, it is itself
  byte same[sizeof(row)];
  Cg_ColorMapShrink(row, 3 * 3, 3, 3, 1, same, 3, 1);
  ck_assert(!memcmp(row, same, sizeof(row)));
} END_TEST

/**
 * @brief Grass is mown to its own heights on an aerodrome's field, by its `mins` and `maxs` or its brush's model,
 * to its very edge, and stands taller anywhere else, a hangar's ground and the ground under an air start included.
 */
START_TEST(check_Cg_GrassHeightScale) {

  List *defs = Entity_LoadAll(
    "{ \"classname\" \"func_aerodrome_team1\" \"origin\" \"1000 2000 100\" \"mins\" \"-300 -150 -5\" \"maxs\" \"300 150 25\" }\n"
    "{ \"classname\" \"func_aerodrome_team2\" \"origin\" \"-4000 0 1400\" }\n"
    "{ \"classname\" \"func_aerodrome_team2\" \"model\" \"*1\" }\n"
    "{ \"classname\" \"func_hangar\" \"origin\" \"5000 5000 100\" }\n");

  Entity *entities[8];
  int32_t n = 0;
  for (const ListNode *node = defs->head; node; node = node->next) {
    entities[n++] = node->element;
  }

  const Box3 models[2] = { Box3_Null(), MakeBox3(MakeVec3(100.f, 100.f, 0.f), MakeVec3(200.f, 300.f, 20.f)) };

  Box3 fields[8];
  const int32_t count = Vegetation_AerodromeFields(entities, n, models, 2, Entity_Value, fields, 8);
  ck_assert_int_eq(2, count);

  ck_assert_float_eq(1.f, Cg_GrassHeightScale(fields, count, MakeVec2(1000.f, 2000.f)));
  ck_assert_float_eq(1.f, Cg_GrassHeightScale(fields, count, MakeVec2(1300.f, 2150.f)));
  ck_assert_float_eq(1.f, Cg_GrassHeightScale(fields, count, MakeVec2(150.f, 200.f)));
  ck_assert_float_eq(GRASS_UNMOWN_SCALE, Cg_GrassHeightScale(fields, count, MakeVec2(1301.f, 2000.f)));
  ck_assert_float_eq(GRASS_UNMOWN_SCALE, Cg_GrassHeightScale(fields, count, MakeVec2(-4000.f, 0.f)));
  ck_assert_float_eq(GRASS_UNMOWN_SCALE, Cg_GrassHeightScale(fields, count, MakeVec2(5000.f, 5000.f)));

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

} END_TEST

/**
 * @brief Test entry point.
 */
/**
 * @brief A list of terraces is read only whole, and its terraces are ordered by model and then by cell.
 */
START_TEST(check_Cg_ParseTerraces) {

  struct {
    CGameTerracesHeader header;
    char models[2][CG_TERRACES_NAME];
    CGameTerrace terraces[4];
  } list = {
    .header = { { 'T', 'E', 'R', 'R' }, CG_TERRACES_VERSION, 2, 4 },
    .models = { "models/far.obj", "models/near.obj" },
    .terraces = {
      { .x = 600.f, .farModel = 0, .nearModel = 1 },
      { .x = 10.f, .farModel = 1, .nearModel = CG_TERRACES_NONE },
      { .x = -10.f, .farModel = 0, .nearModel = 1 },
      { .x = 20.f, .farModel = 0, .nearModel = 1 },
    },
  };

  CGameTerraces terraces;
  ck_assert(Cg_ParseTerraces(&list, sizeof(list), &terraces));
  ck_assert_int_eq(terraces.numModels, 2);
  ck_assert_int_eq(terraces.numTerraces, 4);
  ck_assert_str_eq(terraces.models + CG_TERRACES_NAME, "models/near.obj");

  CGameTerraceRef refs[4];
  ck_assert_int_eq(Cg_SortTerraces(&terraces, false, 512.f, refs), 4);
  const int32_t far[] = { 2, 3, 0, 1 };
  for (int32_t i = 0; i < 4; i++) {
    ck_assert_int_eq(refs[i].terrace, far[i]);
  }
  ck_assert_int_eq(refs[0].cx, -1);
  ck_assert_int_eq(Cg_SortTerraces(&terraces, true, 512.f, refs), 3);

  ck_assert(!Cg_ParseTerraces(&list, sizeof(list) - 1, &terraces));
  list.terraces[3].nearModel = 2;
  ck_assert(!Cg_ParseTerraces(&list, sizeof(list), &terraces));
  list.terraces[3].nearModel = 1;

  const float nowhere[] = { NAN, INFINITY, -INFINITY, 1e30f };
  float *const places[] = { &list.terraces[1].x, &list.terraces[1].y, &list.terraces[1].z };
  for (size_t i = 0; i < lengthof(places); i++) {
    const float was = *places[i];
    for (size_t j = 0; j < lengthof(nowhere); j++) {
      *places[i] = nowhere[j];
      ck_assert(!Cg_ParseTerraces(&list, sizeof(list), &terraces));
    }
    *places[i] = was;
  }
  ck_assert(Cg_ParseTerraces(&list, sizeof(list), &terraces));

  list.header.magic[0] = 'X';
  ck_assert(!Cg_ParseTerraces(&list, sizeof(list), &terraces));

} END_TEST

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

START_TEST(check_Vegetation_SplitMix) {

  uint64_t a = 12345, b = 12345;

  for (int32_t i = 0; i < 1000; i++) {
    const float r = Vegetation_SplitMix(&a);
    ck_assert_float_eq(r, Test_VegetationRandom(&b));
    ck_assert(r >= 0.f && r < 1.f);
  }
} END_TEST

/**
 * @brief A faint value is no forest: the haze that a painting leaves, which drew a third of a map's trees across
 * its open fields, is below the threshold and grows nothing, and what a density per hectare is over is what is
 * painted.
 */
START_TEST(check_Vegetation_MaskCovered) {

  // a hundred pixels: eighty of haze at 3/255, ten of forest at full, four at the threshold's edge, six empty
  byte mask[100];
  memset(mask, 3, 80);
  memset(mask + 80, 255, 10);
  memset(mask + 90, 128, 4);
  memset(mask + 94, 0, 6);

  ck_assert_float_eq_tol(.14f, Vegetation_MaskCovered(mask, 10, 10, VEGETATION_MASK_THRESHOLD), 1e-6f);

  // half is 128 of 255, and 127 is under it
  mask[90] = 127;
  ck_assert_float_eq_tol(.13f, Vegetation_MaskCovered(mask, 10, 10, VEGETATION_MASK_THRESHOLD), 1e-6f);

  // an entity's own threshold moves the edge, and nothing is forest above full
  ck_assert_float_eq_tol(.94f, Vegetation_MaskCovered(mask, 10, 10, .01f), 1e-6f);
  ck_assert_float_eq_tol(.10f, Vegetation_MaskCovered(mask, 10, 10, 1.f), 1e-6f);
  ck_assert_float_eq(0.f, Vegetation_MaskCovered(mask, 0, 0, .5f));
} END_TEST

START_TEST(check_Vegetation_MaskSample) {

  // rows from the north: the top row is 0 and 255, the bottom row 255 and 0
  const byte mask[] = { 0, 255, 255, 0 };

  ck_assert_float_eq(0.f, Vegetation_MaskSample(mask, 2, 2, 0.f, 1.f));
  ck_assert_float_eq(1.f, Vegetation_MaskSample(mask, 2, 2, 1.f, 1.f));
  ck_assert_float_eq(1.f, Vegetation_MaskSample(mask, 2, 2, 0.f, 0.f));
  ck_assert_float_eq(0.f, Vegetation_MaskSample(mask, 2, 2, 1.f, 0.f));
  ck_assert_float_eq_tol(.5f, Vegetation_MaskSample(mask, 2, 2, .5f, 1.f), 1e-6f);

  // and it holds at its edge beyond them
  ck_assert_float_eq(1.f, Vegetation_MaskSample(mask, 2, 2, -3.f, -3.f));
} END_TEST

/**
 * @brief The boxes that the vegetation keeps clear of are the level's entities', as the scenario overlays them: a
 * field's, by its `mins` and `maxs` about its origin, or by its brush's inline model, with 30 m to spare; a hangar,
 * a gun, a windsock and the player's start, by a box about each. An air start, which is aloft and has no box, and
 * anything else, stand in none.
 */
START_TEST(check_Vegetation_ScenarioBoxes) {

  List *defs = Entity_LoadAll(
    "{ \"classname\" \"worldspawn\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"origin\" \"1000 2000 100\" \"mins\" \"-300 -150 -5\" \"maxs\" \"300 150 25\" }\n"
    "{ \"classname\" \"func_aerodrome_team2\" \"origin\" \"-4000 0 1400\" }\n"
    "{ \"classname\" \"func_aerodrome_team2\" \"model\" \"*1\" }\n"
    "{ \"classname\" \"func_hangar\" \"origin\" \"1000 2200 100\" }\n"
    "{ \"classname\" \"func_artillery_team1\" \"origin\" \"0 0 0\" }\n"
    "{ \"classname\" \"func_windsock\" \"origin\" \"50 50 0\" }\n"
    "{ \"classname\" \"info_player_start\" \"origin\" \"-500 -500 0\" }\n"
    "{ \"classname\" \"info_landmark\" \"origin\" \"9000 9000 0\" }\n");

  Entity *entities[16];
  int32_t n = 0;
  for (const ListNode *node = defs->head; node; node = node->next) {
    entities[n++] = node->element;
  }

  const Box3 models[2] = { Box3_Null(), MakeBox3(MakeVec3(100.f, 100.f, 0.f), MakeVec3(200.f, 300.f, 20.f)) };

  Box3 boxes[16];
  const int32_t count = Vegetation_ScenarioBoxes(entities, n, models, 2, Entity_Value, boxes, 16);

  // the field and the air start that has no box, the brush field, the hangar, the gun, the windsock and the start
  ck_assert_int_eq(6, count);

  // the point field, with 30 m about it and VEGETATION_FIELD_RUNOUT beyond each end of its runway, its longer way
  ck_assert(Vec3_Equal(MakeVec3(420.f, 1820.f, 65.f), boxes[0].mins));
  ck_assert(Vec3_Equal(MakeVec3(1580.f, 2180.f, 155.f), boxes[0].maxs));

  // the brush field, by its model's bounds
  ck_assert(Vec3_Equal(MakeVec3(70.f, -180.f, -30.f), boxes[1].mins));
  ck_assert(Vec3_Equal(MakeVec3(230.f, 580.f, 50.f), boxes[1].maxs));

  // the hangar, 20 m about its origin
  ck_assert(Vec3_Equal(MakeVec3(980.f, 2180.f, 80.f), boxes[2].mins));

  // the start, 80 m about it
  ck_assert(Vec3_Equal(MakeVec3(-580.f, -580.f, -80.f), boxes[5].mins));

  // a short list holds back
  ck_assert_int_eq(2, Vegetation_ScenarioBoxes(entities, n, models, 2, Entity_Value, boxes, 2));

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);
} END_TEST

/**
 * @brief The vegetation keeps clear of the map's models, but not of a city's streets nor a railway's, which lie along the ground.
 */
START_TEST(check_Vegetation_KeepsClearOf) {

  ck_assert(Vegetation_KeepsClearOf("models/mapobjects/buildings/chapel/chapel.obj"));
  ck_assert(Vegetation_KeepsClearOf("models/mapobjects/artillery/heavy-howitzer/heavy-howitzer.obj"));
  ck_assert(!Vegetation_KeepsClearOf("models/mapobjects/streets/verdun/m3_1.obj"));
  ck_assert(!Vegetation_KeepsClearOf("models/mapobjects/rails/track/straight.obj"));

} END_TEST

START_TEST(check_Vegetation_Occupied) {

  VegetationOccupants occupants;

  // nothing stands anywhere
  Vegetation_OccupantsBuild(&occupants, NULL, 0, malloc, free);
  ck_assert(!Vegetation_Occupied(&occupants, MakeVec3(0.f, 0.f, 0.f), 100.f));
  Vegetation_OccupantsFree(&occupants, free);

  const Box3 boxes[3] = {
    MakeBox3(MakeVec3(0.f, 0.f, 0.f), MakeVec3(100.f, 50.f, 20.f)),
    MakeBox3(MakeVec3(5000.f, 5000.f, 0.f), MakeVec3(5100.f, 5100.f, 20.f)),
    MakeBox3(MakeVec3(-3000.f, 200.f, 0.f), MakeVec3(-2900.f, 300.f, 20.f)),
  };

  Vegetation_OccupantsBuild(&occupants, boxes, 3, malloc, free);

  // inside each, whatever its height
  ck_assert(Vegetation_Occupied(&occupants, MakeVec3(50.f, 25.f, 5000.f), 0.f));
  ck_assert(Vegetation_Occupied(&occupants, MakeVec3(5050.f, 5050.f, 0.f), 0.f));
  ck_assert(Vegetation_Occupied(&occupants, MakeVec3(-2950.f, 250.f, 0.f), 0.f));

  // beside one: clear without clearance, and not with it
  ck_assert(!Vegetation_Occupied(&occupants, MakeVec3(110.f, 25.f, 0.f), 0.f));
  ck_assert(Vegetation_Occupied(&occupants, MakeVec3(110.f, 25.f, 0.f), 15.f));

  // in the gaps between them, and far beyond the grid
  ck_assert(!Vegetation_Occupied(&occupants, MakeVec3(2000.f, 2000.f, 0.f), 10.f));
  ck_assert(!Vegetation_Occupied(&occupants, MakeVec3(90000.f, 0.f, 0.f), 10.f));
  ck_assert(!Vegetation_Occupied(&occupants, MakeVec3(-90000.f, 0.f, 0.f), 10.f));

  Vegetation_OccupantsFree(&occupants, free);
  ck_assert_ptr_null(occupants.boxes);
} END_TEST

/**
 * @brief A flat world whose ground is at 0 and whose slope is whatever `testNormal` says, for the trees to stand on.
 */
static float testNormal = 1.f;

static CollisionTrace Test_VegetationTrace(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents) {
  return (CollisionTrace) {
    .fraction = .5f,
    .end = MakeVec3(start.x, start.y, 0.f),
    .plane = { .normal = MakeVec3(0.f, sqrtf(1.f - testNormal * testNormal), testNormal) },
  };
}

/**
 * @brief A mask of 4 by 4 pixels whose east half is forest, in its green channel.
 */
static SDL_Surface *Test_VegetationSurface(const char *name) {

  static byte pixels[4 * 4 * 4];
  static SDL_Surface surface = { .w = 4, .h = 4, .pitch = 16, .pixels = pixels };

  for (int32_t i = 0; i < 16; i++) {
    pixels[i * 4 + 1] = (i % 4) >= 2 ? 255 : 0;
  }

  return !strcmp(name, "charts/test/vegetation") ? &surface : NULL;
}

static void Test_VegetationFreeSurface(SDL_Surface *surface) {
}

static void *Test_VegetationAllocate(size_t size) {
  return malloc(size);
}

/**
 * @brief Loads the trees of a level of the entities, each of a string, and places those that the density asks of
 * them.
 */
static Vegetation *Test_VegetationLoad(const char *entities, CollisionBsp *bsp, List **defs) {

  *defs = Entity_LoadAll(entities);

  bsp->numEntities = 0;
  bsp->entities = calloc(64, sizeof(Entity *));
  for (const ListNode *node = (*defs)->head; node; node = node->next) {
    bsp->entities[bsp->numEntities++] = node->element;
  }

  Vegetation *vegetation = Vegetation_Load(&(const VegetationImports) {
    .bsp = bsp,
    .value = Entity_Value,
    .trace = Test_VegetationTrace,
    .loadSurface = Test_VegetationSurface,
    .freeSurface = Test_VegetationFreeSurface,
    .terrainMask = "charts/test/terrain",
    .allocate = Test_VegetationAllocate,
    .deallocate = free,
  });

  for (int32_t i = 0; i < vegetation->numSpecies; i++) {
    Vegetation_Place(vegetation, &vegetation->species[i]);
  }

  return vegetation;
}

static void Test_VegetationFree(Vegetation *vegetation, CollisionBsp *bsp, List *defs) {

  Vegetation_Free(vegetation);

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);

  free(bsp->entities);
}

#define TEST_TREES \
  "{ \"classname\" \"worldspawn\" }\n" \
  "{ \"classname\" \"misc_vegetation\" \"origin\" \"0 0 100\" \"size\" \"1000 1000\" \"density\" \"%g\" " \
  "\"model\" \"models/mapobjects/trees/oak1/oak1.obj\" \"height\" \"10 20\" \"seed\" \"7\" " \
  "\"mask\" \"charts/test/vegetation\" }\n"

/**
 * @brief The trees stand where the mask grows them, on the ground below the entity's origin, as tall as the entity says,
 * as many as the density asks: a density of 1 to the hectare of the 50 that the mask covers, at twice the map's, and the same
 * level places the same trees.
 */
START_TEST(check_Vegetation_Place) {

  testNormal = 1.f;

  CollisionBsp bsp = { 0 };
  List *defs;
  Vegetation *vegetation = Test_VegetationLoad(va(TEST_TREES, 1.0), &bsp, &defs);

  ck_assert_int_eq(1, vegetation->numSpecies);

  const VegetationSpecies *species = &vegetation->species[0];
  ck_assert_int_eq(100, species->numTrees);

  for (int32_t i = 0; i < species->numTrees; i++) {
    const VegetationTree *tree = &species->trees[i];
    ck_assert_float_gt(tree->origin.x, 0.f);
    ck_assert_float_eq(0.f, tree->origin.z);
    ck_assert_float_ge(tree->height, 10.f);
    ck_assert_float_le(tree->height, 20.f);
  }

  // the same level places the same trees
  CollisionBsp again = { 0 };
  List *againDefs;
  Vegetation *twin = Test_VegetationLoad(va(TEST_TREES, 1.0), &again, &againDefs);
  ck_assert_uint_eq(Vegetation_Hash(vegetation), Vegetation_Hash(twin));

  // and placing again adds none
  Vegetation_Place(twin, &twin->species[0]);
  ck_assert_int_eq(100, twin->species[0].numTrees);
  ck_assert_uint_eq(Vegetation_Hash(vegetation), Vegetation_Hash(twin));

  Test_VegetationFree(vegetation, &bsp, defs);
  Test_VegetationFree(twin, &again, againDefs);
} END_TEST

/**
 * @brief No tree stands on a slope steeper than the entity's `max_slope`.
 */
START_TEST(check_Vegetation_Slope) {

  testNormal = .5f;

  CollisionBsp bsp = { 0 };
  List *defs;
  Vegetation *vegetation = Test_VegetationLoad(va(TEST_TREES, 1.0), &bsp, &defs);
  ck_assert_int_eq(100, vegetation->species[0].numTrees);
  Test_VegetationFree(vegetation, &bsp, defs);

  const char *steep = "{ \"classname\" \"worldspawn\" }\n"
    "{ \"classname\" \"misc_vegetation\" \"origin\" \"0 0 100\" \"size\" \"1000 1000\" \"density\" \"1\" "
    "\"model\" \"m.obj\" \"max_slope\" \"30\" \"mask\" \"charts/test/vegetation\" }\n";

  vegetation = Test_VegetationLoad(steep, &bsp, &defs);
  ck_assert_int_eq(0, vegetation->species[0].numTrees);
  Test_VegetationFree(vegetation, &bsp, defs);

  testNormal = 1.f;
} END_TEST

/**
 * @brief The trees keep clear of a model that gives its box by 2 m, of one that gives none by 25 m from its origin, and
 * of neither a city's streets nor a railway's.
 */
START_TEST(check_Vegetation_KeepsClearOfModels) {

  testNormal = 1.f;

  const char *level = "{ \"classname\" \"worldspawn\" }\n"
    "{ \"classname\" \"misc_vegetation\" \"origin\" \"0 0 100\" \"size\" \"1000 1000\" \"density\" \"20\" "
    "\"model\" \"m.obj\" \"mask\" \"charts/test/vegetation\" }\n"
    "{ \"classname\" \"misc_model\" \"model\" \"models/mapobjects/buildings/chapel/chapel.obj\" \"origin\" \"250 300 0\" "
    "\"mins\" \"-30 -10 0\" \"maxs\" \"30 10 20\" \"angles\" \"0 90 0\" }\n"
    "{ \"classname\" \"misc_model\" \"model\" \"models/mapobjects/buildings/farm/farm.obj\" \"origin\" \"250 0 0\" }\n"
    "{ \"classname\" \"misc_model\" \"model\" \"models/mapobjects/streets/verdun/m3_1.obj\" \"origin\" \"250 -300 0\" }\n";

  CollisionBsp bsp = { 0 };
  List *defs;
  Vegetation *vegetation = Test_VegetationLoad(level, &bsp, &defs);

  const VegetationSpecies *species = &vegetation->species[0];
  ck_assert_int_gt(species->numTrees, 1000);

  int32_t onStreet = 0;
  for (int32_t i = 0; i < species->numTrees; i++) {
    const Vec3 p = species->trees[i].origin;

    // the chapel's box, turned a quarter and with 2 m about it: 10 m along x and 30 m along y
    ck_assert(!(p.x > 250.f - 12.f && p.x < 250.f + 12.f && p.y > 300.f - 32.f && p.y < 300.f + 32.f));

    // the farm, which gives no box, from its origin by 25 m
    ck_assert(!(p.x > 250.f - 25.f && p.x < 250.f + 25.f && p.y > -25.f && p.y < 25.f));

    onStreet += p.x > 250.f - 25.f && p.x < 250.f + 25.f && p.y > -325.f && p.y < -275.f;
  }

  ck_assert_int_gt(onStreet, 0);

  Test_VegetationFree(vegetation, &bsp, defs);
} END_TEST

static int32_t testNear;

static void Test_VegetationNear(const VegetationTree *tree, void *data) {
  testNear += (int32_t) tree->height;
}

/**
 * @brief Writes a borders file of the segments.
 */
static size_t Test_Borders(byte *out, const HedgeSegment *segments, int32_t count) {

  const uint32_t head[2] = { 1, (uint32_t) count };
  memcpy(out, head, sizeof(head));

  size_t at = sizeof(head);
  for (int32_t i = 0; i < count; i++) {
    const float f[4] = { segments[i].a.x, segments[i].a.y, segments[i].b.x, segments[i].b.y };
    memcpy(out + at, f, sizeof(f));
    out[at + 16] = (byte) segments[i].kind;
    at += 17;
  }

  return at;
}

/**
 * @brief A hedge is bushes a metre or so apart along its segment and a wall pieces end to end, all on the ground; a border
 * of no kind has none; and the same file places the same pieces.
 */
/**
 * @brief A ground at 0 under a sky box's ceiling, as terrainfu makes it: a brush of 16 m from 3000, with a trace from above it
 * stopping on its top, and one from inside it starting solid.
 */
static CollisionTrace Test_HedgesSkyTrace(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents) {

  if (start.z >= 3016.f) {
    return (CollisionTrace) { .fraction = (start.z - 3016.f) / (start.z - end.z), .end = MakeVec3(start.x, start.y, 3016.f),
                              .plane = { .normal = MakeVec3(0.f, 0.f, 1.f) }, .surface = SURF_SKY };
  }

  if (start.z >= 3000.f) {
    return (CollisionTrace) { .startSolid = true, .allSolid = true, .end = start };
  }

  return Test_VegetationTrace(start, end, bounds, headNode, contents);
}

/**
 * @return A hash of every piece the cells from `loX`, `loY` to `hiX`, `hiY` place, whose equal proves that two loads of a file place the same.
 */
static uint64_t Test_HedgesHash(Hedges *hedges, const HedgesImports *imports, int32_t loX, int32_t loY, int32_t hiX, int32_t hiY) {

  HedgePiece *pieces = imports->allocate(HEDGES_MAX_PIECES * sizeof(HedgePiece));
  uint64_t h = 0;

  for (int32_t y = loY; y <= hiY; y++) {
    for (int32_t x = loX; x <= hiX; x++) {
      const int32_t n = Hedges_PlaceCell(hedges, imports, x, y, pieces, HEDGES_MAX_PIECES);
      for (int32_t i = 0; i < n; i++) {
        uint32_t bits[3];
        memcpy(&bits[0], &pieces[i].origin.x, 4), memcpy(&bits[1], &pieces[i].origin.y, 4), memcpy(&bits[2], &pieces[i].origin.z, 4);
        h = Vegetation_Mix(h, bits[0] ^ ((uint64_t) bits[1] << 21) ^ ((uint64_t) bits[2] << 42) ^ (uint64_t) pieces[i].model);
      }
    }
  }

  imports->deallocate(pieces);
  return h;
}

/**
 * @brief A ground that rises one in five to the east, and a bank at x = 20 that bends it.
 */
static CollisionTrace Test_HedgesSlopeTrace(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents) {
  const float z = start.x < 20.f ? .2f * start.x : 4.f + 1.5f * (start.x - 20.f) * ((start.x - 20.f) < 4.f ? 1.f : 0.f) + ((start.x - 20.f) >= 4.f ? 6.f : 0.f);
  const float rise = start.x < 20.f ? .2f : 0.f;
  return (CollisionTrace) {
    .fraction = .5f,
    .end = MakeVec3(start.x, start.y, z),
    .plane = { .normal = Vec3_Normalize(MakeVec3(-rise, 0.f, 1.f)) },
  };
}

START_TEST(check_Hedges_WallSlope) {

  const HedgeSegment segments[] = { { MakeVec2(0.f, 0.f), MakeVec2(18.f, 0.f), HEDGE_WALL } };
  byte data[64];
  const size_t size = Test_Borders(data, segments, 1);
  const HedgesImports imports = { .trace = Test_HedgesSlopeTrace, .allocate = malloc, .deallocate = free };

  Hedges *hedges = Hedges_Load(data, size, &imports);
  HedgePiece *pieces = malloc(4096 * sizeof(HedgePiece));

  int32_t n = 0;
  for (int32_t cy = -1; cy <= 0; cy++) {
    n += Hedges_PlaceCell(hedges, &imports, 0, cy, pieces + n, 4096 - n);
  }

  ck_assert_int_ge(n, 3);

  // every piece leans with the ground: one in five rises 11.3 degrees, nose up, or down for the end turned about
  for (int32_t i = 0; i < n; i++) {
    const float expect = cosf(Radians(pieces[i].yaw)) < 0.f ? Degrees(atanf(.2f)) : -Degrees(atanf(.2f));
    ck_assert_msg(fabsf(pieces[i].pitch - expect) < .1f, "piece %d is at pitch %.2f", i, pieces[i].pitch);
  }

  free(pieces);
  Hedges_Free(hedges, &imports);
} END_TEST

/**
 * @brief A ground that is level to x = 8, and rises one in two beyond it.
 */
static CollisionTrace Test_HedgesBendTrace(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents) {
  const float rise = start.x > 8.f ? .5f : 0.f;
  return (CollisionTrace) {
    .fraction = .5f,
    .end = MakeVec3(start.x, start.y, rise * (start.x - 8.f > 0.f ? start.x - 8.f : 0.f)),
    .plane = { .normal = Vec3_Normalize(MakeVec3(-rise, 0.f, 1.f)) },
  };
}

static byte testOrchardFile[256];
static size_t testOrchardSize;

static int64_t Test_OrchardLoadFile(const char *name, void **buffer) {
  *buffer = malloc(testOrchardSize);
  memcpy(*buffer, testOrchardFile, testOrchardSize);
  return (int64_t) testOrchardSize;
}

/**
 * @brief The rows of an orchard, kind 3 of a version 2 borders file, are planted with trees from the first to the last, the
 * spacing apart, a few decimetres off the row, 4 to 5 m tall, the same for every load, and none by a version 1 file; and the
 * hedges' reader skips the rows.
 */
START_TEST(check_Vegetation_Orchards) {

  // two rows: 40 m at 10 m, which is 5 trees, and 25 m, which is round(2.5) + 1 = 4; and a hedge, which is no orchard
  const HedgeSegment rows[] = {
    { MakeVec2(0.f, 0.f), MakeVec2(40.f, 0.f), (HedgeKind) 3 },
    { MakeVec2(0.f, 30.f), MakeVec2(0.f, 55.f), (HedgeKind) 3 },
    { MakeVec2(0.f, 100.f), MakeVec2(50.f, 100.f), HEDGE_BUSHES },
  };

  const uint32_t head[2] = { 2, 3 };
  const float spacing = 10.f;
  memcpy(testOrchardFile, head, 8);
  memcpy(testOrchardFile + 8, &spacing, 4);
  size_t at = 12;
  for (int32_t i = 0; i < 3; i++) {
    const float f[4] = { rows[i].a.x, rows[i].a.y, rows[i].b.x, rows[i].b.y };
    memcpy(testOrchardFile + at, f, 16);
    testOrchardFile[at + 16] = (byte) rows[i].kind;
    at += 17;
  }
  testOrchardSize = at;

  uint64_t hashes[2] = { 0, 0 };
  for (int32_t pass = 0; pass < 2; pass++) {

    List *defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" }\n");
    CollisionBsp bsp = { .entities = calloc(4, sizeof(Entity *)) };
    for (const ListNode *node = defs->head; node; node = node->next) {
      bsp.entities[bsp.numEntities++] = node->element;
    }

    Vegetation *woods = Vegetation_Load(&(const VegetationImports) {
      .bsp = &bsp,
      .value = Entity_Value,
      .trace = Test_VegetationTrace,
      .terrainMask = "",
      .borders = "charts/test/borders.dat",
      .loadFile = Test_OrchardLoadFile,
      .freeFile = free,
      .allocate = Test_VegetationAllocate,
      .deallocate = free,
    });

    ck_assert_int_eq(woods->numSpecies, 1);
    VegetationSpecies *species = &woods->species[0];
    ck_assert_int_eq(Vegetation_Count(species), 9);

    Vegetation_Place(woods, species);
    ck_assert_int_eq(species->numTrees, 9);

    for (int32_t i = 0; i < species->numTrees; i++) {
      const VegetationTree *tree = &species->trees[i];
      ck_assert_float_eq(0.f, tree->origin.z);
      ck_assert_float_ge(tree->height, VEGETATION_ORCHARD_HEIGHT_MIN);
      ck_assert_float_le(tree->height, VEGETATION_ORCHARD_HEIGHT_MAX);
      // a tree stands within its stray of a row's line
      const bool onFirst = fabsf(tree->origin.y) <= VEGETATION_ORCHARD_STRAY + .001f;
      const bool onSecond = fabsf(tree->origin.x) <= VEGETATION_ORCHARD_STRAY + .001f;
      ck_assert_msg(onFirst || onSecond, "a tree at %.2f %.2f stands off the rows", tree->origin.x, tree->origin.y);
    }

    // the first row's trees run from its first to its last, 10 m apart
    ck_assert_float_le(fabsf(species->trees[0].origin.x), VEGETATION_ORCHARD_STRAY + .001f);
    ck_assert_float_le(fabsf(species->trees[4].origin.x - 40.f), VEGETATION_ORCHARD_STRAY + .001f);

    // placing again adds none
    Vegetation_Place(woods, species);
    ck_assert_int_eq(species->numTrees, 9);

    hashes[pass] = Vegetation_Hash(woods);

    Vegetation_Free(woods);
    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);
    free(bsp.entities);
  }

  ck_assert_uint_eq(hashes[0], hashes[1]);
  ck_assert_uint_ne(hashes[0], 0);

  // the hedges' reader takes the file, and its hedge, and none of the rows
  const HedgesImports imports = { .trace = Test_VegetationTrace, .allocate = malloc, .deallocate = free };
  Hedges *hedges = Hedges_Load(testOrchardFile, testOrchardSize, &imports);
  ck_assert_ptr_nonnull(hedges);
  ck_assert_float_eq_tol(hedges->metres, 50.f, .01f);
  Hedges_Free(hedges, &imports);

  // a version 1 file has no orchard spacing, and so no orchard
  testOrchardFile[0] = 1;
  memmove(testOrchardFile + 8, testOrchardFile + 12, testOrchardSize - 12);
  testOrchardSize -= 4;

  List *defs = Entity_LoadAll("{ \"classname\" \"worldspawn\" }\n");
  CollisionBsp bsp = { .entities = calloc(4, sizeof(Entity *)) };
  for (const ListNode *node = defs->head; node; node = node->next) {
    bsp.entities[bsp.numEntities++] = node->element;
  }
  Vegetation *woods = Vegetation_Load(&(const VegetationImports) {
    .bsp = &bsp, .value = Entity_Value, .trace = Test_VegetationTrace, .terrainMask = "", .borders = "x",
    .loadFile = Test_OrchardLoadFile, .freeFile = free, .allocate = Test_VegetationAllocate, .deallocate = free,
  });
  ck_assert_int_eq(woods->numSpecies, 0);
  Vegetation_Free(woods);
  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(defs);
  free(bsp.entities);
} END_TEST

START_TEST(check_Hedges_Plants) {

  for (HedgeModel model = 0; model < HEDGE_NUM_MODELS; model++) {
    const bool wall = model == HEDGE_MODEL_WALL1 || model == HEDGE_MODEL_WALL2 || model == HEDGE_MODEL_WALL3 ||
                      model == HEDGE_MODEL_WALL4 || model == HEDGE_MODEL_WALL_END || model == HEDGE_MODEL_WALL_HALF;
    ck_assert_msg(Hedges_IsPlant(model) == !wall, "model %d: a hedge sways, and a stone wall stands still", model);
  }
} END_TEST

START_TEST(check_Hedges_WallBend) {

  // 22 m: two ends and two pieces of 9 m, the first of which spans the bend
  const HedgeSegment segments[] = { { MakeVec2(0.f, 0.f), MakeVec2(22.f, 0.f), HEDGE_WALL } };
  byte data[64];
  const size_t size = Test_Borders(data, segments, 1);
  const HedgesImports imports = { .trace = Test_HedgesBendTrace, .allocate = malloc, .deallocate = free };

  Hedges *hedges = Hedges_Load(data, size, &imports);
  HedgePiece *pieces = malloc(4096 * sizeof(HedgePiece));

  int32_t n = 0;
  for (int32_t cy = -1; cy <= 0; cy++) {
    n += Hedges_PlaceCell(hedges, &imports, 0, cy, pieces + n, 4096 - n);
  }

  int32_t halves = 0, whole = 0;
  for (int32_t i = 0; i < n; i++) {
    if (pieces[i].model == HEDGE_MODEL_WALL_HALF) {
      halves++;
      // near full height: a half is of its own model, and no more than a fifth longer than it
      ck_assert_float_ge(pieces[i].scale, .95f);
      ck_assert_float_le(pieces[i].scale, 1.25f);
    } else if (pieces[i].model != HEDGE_MODEL_WALL_END) {
      whole++;
      ck_assert_float_ge(pieces[i].scale, .95f);
    }
  }

  // the piece over the bend is two halves, and the one beyond it, on the slope, is whole
  ck_assert_int_eq(halves, 2);
  ck_assert_int_eq(whole, 1);

  free(pieces);
  Hedges_Free(hedges, &imports);
} END_TEST

static CollisionTrace Test_HedgesWorldTrace(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents) {
  return Cm_BoxTrace(start, end, bounds, headNode, contents);
}

/**
 * @brief What the placing costs on a real map: `HEDGES_BENCH_ROOT` is a folder holding maps/<name>.bsp, `HEDGES_BENCH_MAP` its
 * name, and `HEDGES_BENCH_BORDERS` the map's borders.dat. Prints the time to place every cell, the dearest cell, and the time
 * to place the 7 by 7 cells (448 m, as the client places within 400 m) around the busiest one, as a respawn would.
 */
START_TEST(check_Hedges_BenchReal) {

  const char *root = getenv("HEDGES_BENCH_ROOT"), *map = getenv("HEDGES_BENCH_MAP"), *borders = getenv("HEDGES_BENCH_BORDERS");
  if (!root || !map || !borders) {
    return;
  }

  Fs_Init(FS_AUTO_LOAD_ARCHIVES);
  Fs_AddToSearchPath(root);
  const char *folders = getenv("HEDGES_BENCH_DATA"); // the game's folders, for the materials, colon apart
  if (folders) {
    char *copy = strdup(folders);
    for (char *p = strtok(copy, ":"); p; p = strtok(NULL, ":")) {
      Fs_AddToSearchPath(p);
    }
    free(copy);
  }
  char name[MAX_QPATH];
  Str_Format(name, sizeof(name), "maps/%s.bsp", map);
  Cm_LoadModel(name, NULL);

  FILE *f = fopen(borders, "rb");
  ck_assert_ptr_nonnull(f);
  fseek(f, 0, SEEK_END);
  const long size = ftell(f);
  fseek(f, 0, SEEK_SET);
  byte *data = malloc(size);
  ck_assert_int_eq(1, fread(data, size, 1, f));
  fclose(f);

  const HedgesImports imports = { .trace = Test_HedgesWorldTrace, .allocate = malloc, .deallocate = free };
  Hedges *hedges = Hedges_Load(data, size, &imports);
  ck_assert_ptr_nonnull(hedges);

  HedgePiece *pieces = malloc(4096 * sizeof(HedgePiece));
  int64_t total = 0;
  double worst = 0.0, sum = 0.0;
  int32_t cells = 0, busiest = 0, bx = 0, by = 0;
  float zmin = 1e9f, zmax = -1e9f;

  const uint64_t start = SDL_GetTicksNS();
  for (int32_t cy = -128; cy < 128; cy++) {
    for (int32_t cx = -128; cx < 128; cx++) {
      const uint64_t t0 = SDL_GetTicksNS();
      const int32_t n = Hedges_PlaceCell(hedges, &imports, cx, cy, pieces, 4096);
      const double ms = (SDL_GetTicksNS() - t0) / 1e6;
      if (n) {
        cells++;
        total += n;
        sum += ms;
        worst = Maxf(worst, ms);
        for (int32_t i = 0; i < n; i++) {
          zmin = Minf(zmin, pieces[i].origin.z), zmax = Maxf(zmax, pieces[i].origin.z);
        }
        if (n > busiest) {
          busiest = n, bx = cx, by = cy;
        }
      }
    }
  }
  const double all = (SDL_GetTicksNS() - start) / 1e6;

  const uint64_t burst = SDL_GetTicksNS();
  int32_t around = 0;
  for (int32_t cy = by - 3; cy <= by + 3; cy++) {
    for (int32_t cx = bx - 3; cx <= bx + 3; cx++) {
      around += Hedges_PlaceCell(hedges, &imports, cx, cy, pieces, 4096);
    }
  }

  printf("HEDGES BENCH %s: %" PRId64 " pieces in %d cells, all placed in %.0f ms (%.2f ms a cell, worst %.1f ms); "
         "the 49 cells around the busiest (%d pieces) place %d pieces in %.1f ms; pieces stand from z %.1f to %.1f\n",
         map, total, cells, sum, sum / Maxi(cells, 1), worst, busiest, around, (SDL_GetTicksNS() - burst) / 1e6, zmin, zmax);
  (void) all;

  free(pieces);
  free(data);
  Hedges_Free(hedges, &imports);
} END_TEST

START_TEST(check_Hedges_Sky) {

  const HedgeSegment segments[] = {
    { MakeVec2(0.f, 0.f), MakeVec2(40.f, 0.f), HEDGE_BUSHES },
    { MakeVec2(0.f, 20.f), MakeVec2(40.f, 20.f), HEDGE_WALL },
  };

  byte data[64];
  const size_t size = Test_Borders(data, segments, 2);
  const HedgesImports imports = { .trace = Test_HedgesSkyTrace, .allocate = malloc, .deallocate = free };

  Hedges *hedges = Hedges_Load(data, size, &imports);
  HedgePiece *pieces = malloc(4096 * sizeof(HedgePiece));

  int32_t placed = 0;
  {
    for (int32_t cy = -1; cy <= 0; cy++) {
      for (int32_t cx = 0; cx <= 0; cx++) {
        const int32_t n = Hedges_PlaceCell(hedges, &imports, cx, cy, pieces, 4096);
        for (int32_t i = 0; i < n; i++) {
          ck_assert_msg(pieces[i].origin.z == 0.f, "a piece stands at %.1f, on the sky and not the ground", pieces[i].origin.z);
        }
        placed += n;
      }
    }
  }

  ck_assert_int_gt(placed, 40);

  free(pieces);
  Hedges_Free(hedges, &imports);
} END_TEST

START_TEST(check_Hedges_Place) {

  const HedgeSegment segments[] = {
    { MakeVec2(0.f, 0.f), MakeVec2(100.f, 0.f), HEDGE_BUSHES },
    { MakeVec2(0.f, 50.f), MakeVec2(80.f, 50.f), HEDGE_WALL },
    { MakeVec2(0.f, 90.f), MakeVec2(100.f, 90.f), HEDGE_NONE },
  };

  byte data[128];
  const size_t size = Test_Borders(data, segments, 3);

  const HedgesImports imports = { .trace = Test_VegetationTrace, .allocate = malloc, .deallocate = free };

  Hedges *hedges = Hedges_Load(data, size, &imports);
  ck_assert_ptr_nonnull(hedges);

  int32_t bushes = 0, walls = 0, ends = 0;
  HedgePiece *pieces = malloc(4096 * sizeof(HedgePiece));

  // the cells that hold the lines
  for (int32_t cy = -1; cy <= 1; cy++) {
    for (int32_t cx = -1; cx <= 1; cx++) {
      const int32_t n = Hedges_PlaceCell(hedges, &imports, cx, cy, pieces, 4096);
      for (int32_t i = 0; i < n; i++) {
        const HedgePiece *p = &pieces[i];
        ck_assert_float_eq(0.f, p->origin.z);
        ck_assert_msg(p->origin.y < 1.f || fabsf(p->origin.y - 50.f) < .1f, "piece off its line at %.2f", p->origin.y);
        ck_assert_float_eq(0.f, p->pitch);
        if (p->model >= HEDGE_MODEL_HEDGE1 && p->model <= HEDGE_MODEL_HEDGE3) {
          bushes++;
        } else if (p->model == HEDGE_MODEL_WALL_END) {
          ends++;
        } else {
          walls++;
        }
      }
    }
  }

  // 100 m of pieces 1.0 to 1.2 m apart
  ck_assert_int_ge(bushes, 83);
  ck_assert_int_le(bushes, 101);
  // 80 m less two ends of 2 m, in pieces of 8 m: 9 or 10 of them
  ck_assert_int_ge(walls, 9);
  ck_assert_int_le(walls, 10);
  ck_assert_int_eq(ends, 2);

  // the same file places the same pieces, and a cell places the same whatever else is placed
  const uint64_t hash = Test_HedgesHash(hedges, &imports, -1, -1, 1, 1);
  Hedges *again = Hedges_Load(data, size, &imports);
  ck_assert_uint_eq(hash, Test_HedgesHash(again, &imports, -1, -1, 1, 1));
  ck_assert_uint_ne(hash, 0);

  free(pieces);
  Hedges_Free(hedges, &imports);
  Hedges_Free(again, &imports);

  // a file of another version has none
  data[0] = 2;
  ck_assert_ptr_null(Hedges_Load(data, size, &imports));
} END_TEST

/**
 * @brief The time and the memory of placing the hedges of a map as large as Cappy's, against a real map's collision
 * model, when `HEDGES_BENCH_BSP` names a BSP file: 560 km of hedge in segments of 400 m, some 470,000 bushes.
 */
START_TEST(check_Hedges_Bench) {

  const bool mock = getenv("HEDGES_BENCH_MOCK") != NULL;
  if (!mock) {
    return;
  }

  const float half = 8112.f;
  const int32_t count = 1400;
  byte *data = malloc(8 + count * 17);
  const uint32_t head[2] = { 1, (uint32_t) count };
  memcpy(data, head, 8);
  srand(1);
  for (int32_t i = 0; i < count; i++) {
    const float x = (rand() / (float) RAND_MAX * 2.f - 1.f) * half, y = (rand() / (float) RAND_MAX * 2.f - 1.f) * half;
    const float a = rand() / (float) RAND_MAX * 6.28f;
    const float v[4] = { x, y, x + 400.f * cosf(a), y + 400.f * sinf(a) };
    memcpy(data + 8 + i * 17, v, 16);
    data[8 + i * 17 + 16] = HEDGE_BUSHES;
  }

  const HedgesImports imports = { .trace = Test_VegetationTrace, .allocate = malloc, .deallocate = free };

  struct rusage before, after;
  getrusage(RUSAGE_SELF, &before);
  const uint64_t start = SDL_GetTicksNS();
  Hedges *hedges = Hedges_Load(data, 8 + count * 17, &imports);
  const uint64_t loaded = SDL_GetTicksNS() - start;
  getrusage(RUSAGE_SELF, &after);

  // every cell of the map, as a flight over all of it would place them
  HedgePiece *pieces = malloc(4096 * sizeof(HedgePiece));
  int64_t total = 0;
  int32_t most = 0;
  const uint64_t placing = SDL_GetTicksNS();
  for (int32_t cy = -32; cy < 32; cy++) {
    for (int32_t cx = -32; cx < 32; cx++) {
      const int32_t n = Hedges_PlaceCell(hedges, &imports, cx, cy, pieces, 4096);
      total += n;
      most = Maxi(most, n);
    }
  }
  const uint64_t ns = SDL_GetTicksNS() - placing;

  printf("HEDGES BENCH: %d runs read in %.1f ms, peak resident grew %.1f MB; %" PRId64 " pieces placed in %.1f ms, at most %d to a cell\n",
         hedges->numRuns, loaded / 1e6, (after.ru_maxrss - before.ru_maxrss) / 1048576.0, total, ns / 1e6, most);
} END_TEST

/**
 * @brief The grid finds the trees about a point, and those a crown's reach from it, and none that stand
 * further off, by the cell: a tree in each corner of a wide world, and the point by one of them.
 */
START_TEST(check_Vegetation_Near) {

  VegetationSpecies species[2] = { { .numTrees = 2 }, { .numTrees = 1 } };
  species[0].trees = (VegetationTree[]) { { .origin = { -2000.f, -1500.f, 0.f }, .height = 10.f },
                                          { .origin = { 3000.f, 2500.f, 0.f }, .height = 20.f } };
  species[1].trees = (VegetationTree[]) { { .origin = { -1990.f, -1490.f, 0.f }, .height = 30.f } };

  Vegetation vegetation = { .imports = { .allocate = malloc, .deallocate = free }, .species = species, .numSpecies = 2 };

  // before it is made, nothing is near
  testNear = 0;
  Vegetation_Near(&vegetation, MakeVec3(-2000.f, -1500.f, 5.f), 10.f, Test_VegetationNear, NULL);
  ck_assert_int_eq(0, testNear);

  Vegetation_Index(&vegetation);

  // about the west corner: its two trees, of both species, and not the far one
  Vegetation_Near(&vegetation, MakeVec3(-2000.f, -1500.f, 5.f), 10.f, Test_VegetationNear, NULL);
  ck_assert_int_eq(40, testNear);

  // about the far one alone
  testNear = 0;
  Vegetation_Near(&vegetation, MakeVec3(3000.f, 2500.f, 5.f), 10.f, Test_VegetationNear, NULL);
  ck_assert_int_eq(20, testNear);

  // beyond the world, and in the middle of it, there are none
  testNear = 0;
  Vegetation_Near(&vegetation, MakeVec3(9000.f, 9000.f, 5.f), 10.f, Test_VegetationNear, NULL);
  Vegetation_Near(&vegetation, MakeVec3(500.f, 500.f, 5.f), 10.f, Test_VegetationNear, NULL);
  ck_assert_int_eq(0, testNear);

  Vegetation_Unindex(&vegetation);
} END_TEST

int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_aces_placement");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_Cg_GrassHash);
  tcase_add_test(tcase, check_Cg_GrassTile);
  tcase_add_test(tcase, check_Cg_GrassSample);
  tcase_add_test(tcase, check_Cg_GrassDensity);
  tcase_add_test(tcase, check_Cg_GrassCells);
  tcase_add_test(tcase, check_Cg_GrassAhead);
  tcase_add_test(tcase, check_Cg_ColorMapSample);
  tcase_add_test(tcase, check_Cg_ColorMapSize);
  tcase_add_test(tcase, check_Cg_ColorMapShrink);
  tcase_add_test(tcase, check_Cg_GrassHeightScale);
  tcase_add_test(tcase, check_Cg_ParseTerraces);
  tcase_add_test(tcase, check_Vegetation_SplitMix);
  tcase_add_test(tcase, check_Vegetation_KeepsClearOf);
  tcase_add_test(tcase, check_Vegetation_MaskSample);
  tcase_add_test(tcase, check_Vegetation_MaskCovered);
  tcase_add_test(tcase, check_Vegetation_ScenarioBoxes);
  tcase_add_test(tcase, check_Vegetation_Occupied);
  tcase_add_test(tcase, check_Vegetation_Place);
  tcase_add_test(tcase, check_Vegetation_Near);
  tcase_add_test(tcase, check_Vegetation_Slope);
  tcase_add_test(tcase, check_Vegetation_KeepsClearOfModels);
  tcase_add_test(tcase, check_Hedges_Place);
  tcase_add_test(tcase, check_Hedges_Sky);
  tcase_add_test(tcase, check_Hedges_BenchReal);
  tcase_add_test(tcase, check_Hedges_WallSlope);
  tcase_add_test(tcase, check_Hedges_WallBend);
  tcase_add_test(tcase, check_Hedges_Plants);
  tcase_add_test(tcase, check_Vegetation_Orchards);
  tcase_add_test(tcase, check_Hedges_Bench);

  Suite *suite = suite_create("check_aces_placement");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
