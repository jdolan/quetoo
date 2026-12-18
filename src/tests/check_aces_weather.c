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

#include "tests_aces.h"
#include "bg_clouds.h"

/**
 * @file
 * @brief Aces's cloud tests: the field of cumulus that the server and every client build alike, and
 * what it hides. The sun's and the precipitation's are every game's, in check_weather.c.
 */

/**
 * @brief The fields of clouds that the tests build, which are too large for the stack.
 */
static WeatherCloudField fieldA, fieldB;

/**
 * @brief The bounds of a level 16 km across, as cappy's.
 */
#define TEST_CLOUD_BOUNDS ((Box3) { .mins = { { -8112.f, -8112.f, -64.f } }, .maxs = { { 8112.f, 8112.f, 6064.f } } })

/**
 * @brief A field of clouds is a function of its clouds and its bounds alone: built twice, it is the
 * puffs sit on its base and beneath its top, and more cover makes more clouds.
 */
START_TEST(check_Aces_WeatherCloudField) {

  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  ck_assert_float_eq(clouds.cover, .4f);
  ck_assert_float_eq(clouds.base, 1500.f);
  ck_assert_float_eq(clouds.top, 2400.f);
  ck_assert_int_eq(clouds.seed, 7);

  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldA);
  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldB);

  Test_Report("a field of 40%% cover over 16 km: %d clouds, %d puffs\n", fieldA.numClouds, fieldA.numPuffs);

  ck_assert_int_gt(fieldA.numClouds, 50);
  ck_assert_int_eq(fieldA.numClouds, fieldB.numClouds);
  ck_assert_int_eq(fieldA.numPuffs, fieldB.numPuffs);
  ck_assert(!memcmp(fieldA.cloud, fieldB.cloud, fieldA.numClouds * sizeof(fieldA.cloud[0])));
  ck_assert(!memcmp(fieldA.puffs, fieldB.puffs, fieldA.numPuffs * sizeof(fieldA.puffs[0])));

  for (int32_t i = 0; i < fieldA.numPuffs; i++) {
    const Vec4 puff = fieldA.puffs[i];
    ck_assert_float_ge(puff.z, clouds.base);
    ck_assert_float_le(puff.z, clouds.top);
  }

  // another seed, another field
  const WeatherClouds other = Weather_ParseClouds("0.4 1500 2400 8");
  Weather_BuildCloudField(&other, TEST_CLOUD_BOUNDS, &fieldB);
  ck_assert(memcmp(fieldA.puffs, fieldB.puffs, 16 * sizeof(fieldA.puffs[0])));

  // more cover, more clouds; and none, none
  const WeatherClouds overcast = Weather_ParseClouds("0.9 1500 2400 7");
  Weather_BuildCloudField(&overcast, TEST_CLOUD_BOUNDS, &fieldB);
  ck_assert_int_gt(fieldB.numClouds, fieldA.numClouds);

  const WeatherClouds clear = Weather_ParseClouds("");
  ck_assert_float_eq(clear.cover, 0.f);
  ck_assert_float_eq(clear.base, WEATHER_CLOUD_BASE);
  Weather_BuildCloudField(&clear, TEST_CLOUD_BOUNDS, &fieldB);
  ck_assert_int_eq(fieldB.numClouds, 0);
  ck_assert_int_eq(fieldB.numPuffs, 0);
} END_TEST

/**
 * @brief A cloud hides what is behind it: a line through its heart is hidden, and one that passes
 * above all the clouds' tops, or beneath their bases, is not. Within a puff, the cloud is dense;
 * far from every cloud, it is clear.
 */
START_TEST(check_Aces_WeatherCloudSight) {

  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldA);

  const WeatherCloud *cloud = &fieldA.cloud[0];
  const Vec4 heart = fieldA.puffs[cloud->firstPuff];

  // across the heart of the first cloud, from a kilometre either side of it
  const Vec3 a = Vec3_Add(heart.xyz, MakeVec3(-1000.f, 0.f, 0.f));
  const Vec3 b = Vec3_Add(heart.xyz, MakeVec3(1000.f, 0.f, 0.f));

  Test_Report("through the heart of a cloud: %.0f m of it\n", Weather_CloudDepth(&fieldA, a, b));

  ck_assert_float_gt(Weather_CloudDepth(&fieldA, a, b), WEATHER_CLOUD_OPAQUE);
  ck_assert(Weather_CloudsHide(&fieldA, a, b));
  ck_assert(Weather_CloudsHide(&fieldA, b, a));

  // above every top, and beneath every base, nothing is hidden
  const Vec3 high = MakeVec3(a.x, a.y, clouds.top + 100.f), highEnd = MakeVec3(b.x, b.y, clouds.top + 100.f);
  const Vec3 low = MakeVec3(a.x, a.y, clouds.base - 100.f), lowEnd = MakeVec3(b.x, b.y, clouds.base - 100.f);
  ck_assert_float_eq(Weather_CloudDepth(&fieldA, high, highEnd), 0.f);
  ck_assert(!Weather_CloudsHide(&fieldA, low, lowEnd));

  // a short line that ends at the cloud's edge sees into it no farther than its edge
  ck_assert_float_eq(Weather_CloudDepth(&fieldA, a, a), 0.f);

  ck_assert_float_eq(Weather_CloudDensity(&fieldA, heart.xyz, 1.f), 1.f);
  ck_assert_float_eq(Weather_CloudDensity(&fieldA, MakeVec3(a.x, a.y, clouds.base - 500.f), 1.f), 0.f);
  ck_assert_float_eq(Weather_CloudDensity(&fieldA, high, 1.f), 0.f);

  // the haze about a puff reaches beyond it, thinner
  const Vec3 edge = Vec3_Add(heart.xyz, MakeVec3(0.f, 0.f, -1.1f * heart.w));
  ck_assert_float_gt(Weather_CloudDensity(&fieldA, edge, 1.4f), Weather_CloudDensity(&fieldA, edge, 1.f));
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddWeatherTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_WeatherCloudField);
  tcase_add_test(tcase, check_Aces_WeatherCloudSight);
}
