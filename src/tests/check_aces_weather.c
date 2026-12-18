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
#include "bg_weather.h"

/**
 * @file
 * @brief Weather tests: the sun's place in the sky for the time of day, the season and the latitude,
 * and the passing of the day.
 */

/**
 * @return The compass bearing of the direction, in degrees clockwise from north, as a pilot reads it.
 */
static float Test_Bearing(const Vec3 dir) {

  float bearing = Degrees(atan2f(dir.x, dir.y));
  if (bearing < 0.f) {
    bearing += 360.f;
  }

  return bearing;
}

/**
 * @brief A time of day is HH:MM in 24 hours, and a season is one of the four, each the middle of its
 * months.
 */
START_TEST(check_Aces_WeatherParse) {

  float hours;
  ck_assert(Weather_ParseTime("06:30", &hours));
  ck_assert_float_eq_tol(hours, 6.5f, .0001f);
  ck_assert(Weather_ParseTime("18:45", &hours));
  ck_assert_float_eq_tol(hours, 18.75f, .0001f);
  ck_assert(Weather_ParseTime("12", &hours));
  ck_assert_float_eq_tol(hours, 12.f, .0001f);

  ck_assert(!Weather_ParseTime("25:00", &hours));
  ck_assert(!Weather_ParseTime("12:60", &hours));
  ck_assert(!Weather_ParseTime("noon", &hours));
  ck_assert(!Weather_ParseTime("12:", &hours));
  ck_assert(!Weather_ParseTime("12:00pm", &hours));
  ck_assert(!Weather_ParseTime(NULL, &hours));

  int32_t day;
  ck_assert(Weather_ParseSeason("summer", &day));
  ck_assert_int_eq(day, 196);
  ck_assert_str_eq(Weather_SeasonName(day), "summer");
  ck_assert(Weather_ParseSeason("Autumn", &day));
  ck_assert_int_eq(day, 288);
  ck_assert_str_eq(Weather_SeasonName(day), "autumn");
  ck_assert(Weather_ParseSeason("fall", &day));
  ck_assert_int_eq(day, 288);
  ck_assert(Weather_ParseSeason("winter", &day));
  ck_assert_str_eq(Weather_SeasonName(day), "winter");
  ck_assert(Weather_ParseSeason("spring", &day));
  ck_assert_str_eq(Weather_SeasonName(day), "spring");
  ck_assert(!Weather_ParseSeason("monsoon", &day));

  // the config string, and the default that fills what it does not hold
  const WeatherSun sun = Weather_ParseSun("6.5 60 288 50 1000");
  ck_assert_float_eq(sun.time, 6.5f);
  ck_assert_float_eq(sun.rate, 60.f);
  ck_assert_int_eq(sun.day, 288);
  ck_assert_float_eq(sun.latitude, 50.f);
  ck_assert_uint_eq(sun.epoch, 1000);

  const WeatherSun empty = Weather_ParseSun("");
  ck_assert_float_eq(empty.time, 12.f);
  ck_assert_float_eq(empty.rate, 1.f);
  ck_assert_int_eq(empty.day, 196);
} END_TEST

/**
 * @brief At 50 degrees north, the sun is due south at noon, at 90 - 50 degrees plus its declination:
 * some 61 degrees high in the summer, and 30 in the autumn.
 */
START_TEST(check_Aces_WeatherSunNoon) {

  int32_t summer, autumn;
  ck_assert(Weather_ParseSeason("summer", &summer));
  ck_assert(Weather_ParseSeason("autumn", &autumn));

  const Vec3 july = Weather_SunDirection(12.f, summer, WEATHER_LATITUDE);
  const Vec3 october = Weather_SunDirection(12.f, autumn, WEATHER_LATITUDE);

  Test_Report("the sun at noon at 50 N: in July, bearing %.1f at %.1f degrees; in October, bearing %.1f at %.1f degrees\n",
              Test_Bearing(july), Weather_SunElevation(july), Test_Bearing(october), Weather_SunElevation(october));

  ck_assert_float_eq_tol(Test_Bearing(july), 180.f, .01f);
  ck_assert_float_eq_tol(Test_Bearing(october), 180.f, .01f);

  ck_assert_float_eq_tol(Weather_SunElevation(july), 40.f + Weather_Declination(summer), .01f);
  ck_assert_float_eq_tol(Weather_SunElevation(july), 61.5f, 1.f);
  ck_assert_float_eq_tol(Weather_SunElevation(october), 30.5f, 1.f);

  // it rises to its noon, and sets as it rose, in the west
  const Vec3 morning = Weather_SunDirection(9.f, summer, WEATHER_LATITUDE);
  const Vec3 evening = Weather_SunDirection(15.f, summer, WEATHER_LATITUDE);
  ck_assert_float_gt(morning.x, 0.f);
  ck_assert_float_lt(evening.x, 0.f);
  ck_assert_float_eq_tol(morning.z, evening.z, .0001f);
  ck_assert_float_lt(morning.z, july.z);
} END_TEST

/**
 * @brief The sun rises in the east and sets in the west: north of east in the summer, at about four
 * in the morning, and south of east in the autumn, at about half past six. A summer day, as on the
 * Somme in July 1916, is some sixteen hours long, and an autumn one, as in October 1918, some eleven.
 */
START_TEST(check_Aces_WeatherSunDawn) {

  WeatherSun summer = WEATHER_SUN_DEFAULT, autumn = WEATHER_SUN_DEFAULT;
  ck_assert(Weather_ParseSeason("summer", &summer.day));
  ck_assert(Weather_ParseSeason("autumn", &autumn.day));

  float dawn, dusk, autumnDawn, autumnDusk;
  Weather_Daylight(&summer, &dawn, &dusk);
  Weather_Daylight(&autumn, &autumnDawn, &autumnDusk);

  const Vec3 sunrise = Weather_SunDirection(dawn, summer.day, summer.latitude);
  const Vec3 sunset = Weather_SunDirection(dusk, summer.day, summer.latitude);
  const Vec3 autumnSunrise = Weather_SunDirection(autumnDawn, autumn.day, autumn.latitude);

  Test_Report("dawn and dusk at 50 N: in July, %.2f to %.2f, rising at bearing %.1f and setting at %.1f; "
              "in October, %.2f to %.2f, rising at bearing %.1f\n", dawn, dusk, Test_Bearing(sunrise),
              Test_Bearing(sunset), autumnDawn, autumnDusk, Test_Bearing(autumnSunrise));

  ck_assert_float_eq_tol(Weather_SunElevation(sunrise), WEATHER_DAWN_ELEVATION, .01f);
  ck_assert_float_eq_tol(Weather_SunElevation(sunset), WEATHER_DAWN_ELEVATION, .01f);

  // in the east, north of east in the summer, and south of it in the autumn
  ck_assert_float_gt(sunrise.x, 0.f);
  ck_assert_float_gt(sunrise.y, 0.f);
  ck_assert_float_gt(autumnSunrise.x, 0.f);
  ck_assert_float_lt(autumnSunrise.y, 0.f);
  ck_assert_float_lt(sunset.x, 0.f);
  ck_assert_float_eq_tol(Test_Bearing(sunrise) + Test_Bearing(sunset), 360.f, .1f);

  ck_assert_float_eq_tol(dawn, 4.f, .5f);
  ck_assert_float_eq_tol(autumnDawn, 6.5f, .5f);
  ck_assert_float_eq_tol(dusk - dawn, 16.f, 1.f);
  ck_assert_float_eq_tol(autumnDusk - autumnDawn, 11.f, 1.f);
} END_TEST

/**
 * @brief The day passes at its rate from its epoch, held between dawn and dusk; and past dusk, the
 * next day dawns. Held, it does not pass at all.
 */
START_TEST(check_Aces_WeatherTimeOfDay) {

  WeatherSun sun = WEATHER_SUN_DEFAULT;

  float dawn, dusk;
  Weather_Daylight(&sun, &dawn, &dusk);

  // real time: an hour of the level is an hour of the day
  sun.time = 10.f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 0), 10.f, .0001f);
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 60 * 60 * 1000), 11.f, .0001f);

  // from its epoch, and not before it
  sun.epoch = 30 * 60 * 1000;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 0), 10.f, .0001f);
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 90 * 60 * 1000), 11.f, .0001f);
  sun.epoch = 0;

  // sixty times as fast: a minute is an hour, and past dusk the next day dawns
  sun.rate = 60.f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 60 * 1000), 11.f, .001f);

  const uint32_t toDusk = (uint32_t) ((dusk - 10.f) * 60.f * 1000.f);
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, toDusk - 1000), dusk - 1.f / 60.f, .01f);
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, toDusk + 60 * 1000), dawn + 1.f, .01f);

  // a time of night is dawn, or dusk, whichever it is nearer in the day
  sun.rate = 0.f;
  sun.time = 2.f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 1000000), dawn, .0001f);
  sun.time = 23.f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 1000000), dusk, .0001f);

  // held, it holds
  sun.time = 15.25f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 0), 15.25f, .0001f);
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 8 * 60 * 60 * 1000), 15.25f, .0001f);
} END_TEST

/**
 * @brief Rain and snow hide the distance: a downpour beyond 1.2 km, a light rain beyond some 5 km,
 * and a blizzard beyond 400 m, while clear air hides nothing a map holds. They overcast the sky.
 */
START_TEST(check_Aces_WeatherPrecipitation) {

  const WeatherPrecipitation clear = Weather_ParsePrecipitation("");
  const WeatherPrecipitation light = Weather_ParsePrecipitation("0.25 0");
  const WeatherPrecipitation downpour = Weather_ParsePrecipitation("1 0");
  const WeatherPrecipitation blizzard = Weather_ParsePrecipitation("0 1");
  const WeatherPrecipitation sleet = Weather_ParsePrecipitation("0.5 0.5");
  const WeatherPrecipitation rain = Weather_ParsePrecipitation("0.5 0");
  const WeatherPrecipitation excess = Weather_ParsePrecipitation("3 -1");

  Test_Report("visibility: clear %.0f m, light rain %.0f m, downpour %.0f m, blizzard %.0f m, sleet %.0f m\n",
              Weather_Visibility(&clear), Weather_Visibility(&light), Weather_Visibility(&downpour),
              Weather_Visibility(&blizzard), Weather_Visibility(&sleet));

  ck_assert_float_eq(Weather_Visibility(&clear), WEATHER_CLEAR_VISIBILITY);
  ck_assert_float_eq_tol(Weather_Visibility(&downpour), 1200.f, 60.f);
  ck_assert_float_eq_tol(Weather_Visibility(&light), 5200.f, 500.f);
  ck_assert_float_eq_tol(Weather_Visibility(&blizzard), 400.f, 10.f);
  ck_assert_float_lt(Weather_Visibility(&sleet), Weather_Visibility(&rain));

  ck_assert_float_eq(excess.rain, 1.f);
  ck_assert_float_eq(excess.snow, 0.f);

  ck_assert_float_eq(Weather_Overcast(&clear), 0.f);
  ck_assert_float_gt(Weather_Overcast(&light), .5f);
  ck_assert_float_eq(Weather_Overcast(&downpour), 1.f);
} END_TEST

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

  tcase_add_test(tcase, check_Aces_WeatherParse);
  tcase_add_test(tcase, check_Aces_WeatherSunNoon);
  tcase_add_test(tcase, check_Aces_WeatherSunDawn);
  tcase_add_test(tcase, check_Aces_WeatherTimeOfDay);
  tcase_add_test(tcase, check_Aces_WeatherPrecipitation);
  tcase_add_test(tcase, check_Aces_WeatherCloudField);
  tcase_add_test(tcase, check_Aces_WeatherCloudSight);
}
