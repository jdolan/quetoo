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
#include "collision/cm_local.h"

#include "bg_weather.h"

Quetoo quetoo;

/**
 * @file
 * @brief Weather tests: the sun's place in the sky for the time of day, the season and the latitude,
 * the passing of the day, and what the rain, the snow and the ash hide.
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
START_TEST(check_Weather_Parse) {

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
  ck_assert_float_eq(empty.north, 90.f);

  // the north, which a string of five, as aces published it, leaves at the compass's
  ck_assert_float_eq(sun.north, 90.f);
  ck_assert_float_eq(Weather_ParseSun("12 1 196 50 0 215.5").north, 215.5f);
} END_TEST

/**
 * @brief At 50 degrees north, the sun is due south at noon, at 90 - 50 degrees plus its declination:
 * some 61 degrees high in the summer, and 30 in the autumn.
 */
START_TEST(check_Weather_SunNoon) {

  int32_t summer, autumn;
  ck_assert(Weather_ParseSeason("summer", &summer));
  ck_assert(Weather_ParseSeason("autumn", &autumn));

  const Vec3 july = Weather_SunDirection(12.f, summer, WEATHER_LATITUDE);
  const Vec3 october = Weather_SunDirection(12.f, autumn, WEATHER_LATITUDE);

  printf("the sun at noon at 50 N: in July, bearing %.1f at %.1f degrees; in October, bearing %.1f at %.1f degrees\n",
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
START_TEST(check_Weather_SunDawn) {

  WeatherSun summer = WEATHER_SUN_DEFAULT, autumn = WEATHER_SUN_DEFAULT;
  ck_assert(Weather_ParseSeason("summer", &summer.day));
  ck_assert(Weather_ParseSeason("autumn", &autumn.day));

  float dawn, dusk, autumnDawn, autumnDusk;
  Weather_Daylight(&summer, &dawn, &dusk);
  Weather_Daylight(&autumn, &autumnDawn, &autumnDusk);

  const Vec3 sunrise = Weather_SunDirection(dawn, summer.day, summer.latitude);
  const Vec3 sunset = Weather_SunDirection(dusk, summer.day, summer.latitude);
  const Vec3 autumnSunrise = Weather_SunDirection(autumnDawn, autumn.day, autumn.latitude);

  printf("dawn and dusk at 50 N: in July, %.2f to %.2f, rising at bearing %.1f and setting at %.1f; "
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
 * @brief The day passes at its rate from its epoch, through the day and the night, and on into the
 * next day. Held, it does not pass at all.
 */
START_TEST(check_Weather_TimeOfDay) {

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

  // sixty times as fast: a minute is an hour, and past dusk the night falls, and the sun sets
  sun.rate = 60.f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 60 * 1000), 11.f, .001f);

  const uint32_t toDusk = (uint32_t) ((dusk - 10.f) * 60.f * 1000.f);
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, toDusk + 60 * 1000), dusk + 1.f, .01f);
  ck_assert_float_lt(Weather_SunElevation(Weather_SunAt(&sun, toDusk + 60 * 1000)), WEATHER_DAWN_ELEVATION);

  // past midnight, the next day, and its dawn
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 15 * 60 * 1000), 1.f, .01f);
  const uint32_t toDawn = (uint32_t) ((24.f - 10.f + dawn) * 60.f * 1000.f);
  ck_assert_float_eq_tol(Weather_SunElevation(Weather_SunAt(&sun, toDawn)), WEATHER_DAWN_ELEVATION, .05f);

  // a time of night is the night's
  sun.rate = 0.f;
  sun.time = 2.f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 1000000), 2.f, .0001f);
  ck_assert_float_lt(Weather_SunElevation(Weather_SunAt(&sun, 0)), -10.f);
  sun.time = 23.f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 1000000), 23.f, .0001f);

  // held, it holds
  sun.time = 15.25f;
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 0), 15.25f, .0001f);
  ck_assert_float_eq_tol(Weather_TimeOfDay(&sun, 8 * 60 * 60 * 1000), 15.25f, .0001f);
} END_TEST

/**
 * @brief The moon: a phase or an age parses into its age; it follows the lunar calendar of 1918 on each
 * day of the year; a full moon is opposite the sun, rising as it sets and due south at midnight, and a
 * first quarter is due south at six in the evening; it ages a day with each day that passes; and the
 * sun lights none of a new moon and all of a full one.
 */
START_TEST(check_Weather_Moon) {

  float age;
  ck_assert(Weather_ParseMoon("full", &age));
  ck_assert_float_eq_tol(age, WEATHER_LUNATION * .5f, .001f);
  ck_assert(Weather_ParseMoon("New", &age));
  ck_assert_float_eq_tol(age, 0.f, .001f);
  ck_assert(Weather_ParseMoon("first", &age));
  ck_assert_str_eq(Weather_MoonPhaseName(age), "first quarter");
  ck_assert(Weather_ParseMoon("12.5", &age));
  ck_assert_float_eq_tol(age, 12.5f, .001f);
  ck_assert(!Weather_ParseMoon("blue", &age));
  ck_assert(!Weather_ParseMoon("31", &age));
  ck_assert(!Weather_ParseMoon(NULL, &age));

  // 1918: a new moon on the 12th of January, and a full moon on the 27th
  ck_assert_float_lt(Weather_MoonAgeOfDay(13), 1.f);
  ck_assert_str_eq(Weather_MoonPhaseName(Weather_MoonAgeOfDay(27)), "full");

  ck_assert_float_eq_tol(Weather_MoonIllumination(0.f), 0.f, .001f);
  ck_assert_float_eq_tol(Weather_MoonIllumination(WEATHER_LUNATION * .5f), 1.f, .001f);
  ck_assert_float_eq_tol(Weather_MoonIllumination(WEATHER_LUNATION * .25f), .5f, .001f);

  int32_t summer;
  ck_assert(Weather_ParseSeason("summer", &summer));

  // a full moon is due south at midnight, and below the horizon at noon; a first quarter's is due
  // south at six in the evening
  const float full = WEATHER_LUNATION * .5f;
  const Vec3 midnight = Weather_MoonDirection(0.f, summer, WEATHER_LATITUDE, full);
  ck_assert_float_eq_tol(Test_Bearing(midnight), 180.f, .5f);
  ck_assert_float_gt(Weather_SunElevation(midnight), 0.f);
  ck_assert_float_lt(Weather_SunElevation(Weather_MoonDirection(12.f, summer, WEATHER_LATITUDE, full)), 0.f);
  ck_assert_float_eq_tol(Test_Bearing(Weather_MoonDirection(18.f, summer, WEATHER_LATITUDE, WEATHER_LUNATION * .25f)), 180.f, .5f);

  // the summer's full moon is low, opposite the high summer sun
  ck_assert_float_lt(Weather_SunElevation(midnight), 25.f);

  // a new moon is where the sun is
  const Vec3 sun = Weather_SunDirection(15.f, summer, WEATHER_LATITUDE);
  const Vec3 newMoon = Weather_MoonDirection(15.f, summer, WEATHER_LATITUDE, 0.f);
  ck_assert_float_gt(Vec3_Dot(sun, newMoon), .999f);

  // it ages a day with each day that passes, at the day's rate, and the config string holds it, or
  // else the day's
  WeatherSun s = WEATHER_SUN_DEFAULT;
  s.moon = 10.f;
  s.rate = 24.f;
  ck_assert_float_eq_tol(Weather_MoonAge(&s, 60 * 60 * 1000), 11.f, .001f);
  ck_assert_float_eq_tol(Weather_ParseSun("23 1 196 50 0 90 14.5").moon, 14.5f, .001f);
  ck_assert_float_eq_tol(Weather_ParseSun("23 1 196 50 0 90").moon, Weather_MoonAgeOfDay(196), .001f);
} END_TEST

/**
 * @return The angle between the directions, in degrees.
 */
static float Test_Angle(const Vec3 a, const Vec3 b) {
  return Degrees(acosf(Clampf(Vec3_Dot(Vec3_Normalize(a), Vec3_Normalize(b)), -1.f, 1.f)));
}

/**
 * @brief A map built to no compass aims its sun as it likes, and the day passes through where it is
 * aimed: at the level's time, the sun is where the map aims it, its bearing turned by the north, and
 * its elevation by the latitude; and then it moves on along the day's path. Where the time cannot
 * reach the elevation, the bearing is kept, and the sun is as high as the time allows. A latitude the
 * level names is kept. And a world built to a compass, with its north at +y, is the sky itself.
 */
START_TEST(check_Weather_AnchorSun) {

  int32_t summer, winter;
  ck_assert(Weather_ParseSeason("summer", &summer));
  ck_assert(Weather_ParseSeason("winter", &winter));

  const struct {
    float time;
    int32_t day;
    Vec3 direction;
  } aims[] = {
    { 12.f, summer, { { 1.f, 2.f, 3.f } } },
    { 12.f, winter, { { -3.f, .5f, 1.f } } },
    { 17.f, summer, { { -1.f, -1.f, .5f } } },
    { 7.f, winter, { { .2f, -1.f, .25f } } },
    { 9.5f, summer, { { 0.f, 1.f, 1.f } } },
  };

  for (size_t i = 0; i < lengthof(aims); i++) {
    WeatherSun sun = WEATHER_SUN_DEFAULT;
    sun.time = aims[i].time;
    sun.day = aims[i].day;
    sun.epoch = 5000;

    Weather_AnchorSun(&sun, aims[i].direction, false);

    const Vec3 at = Weather_SunAt(&sun, sun.epoch);
    printf("aimed at %.0f degrees at %.1f on day %d: latitude %.1f, north %.1f, %.3f degrees off\n",
           Weather_SunElevation(Vec3_Normalize(aims[i].direction)), sun.time, sun.day, sun.latitude,
           sun.north, Test_Angle(at, aims[i].direction));

    ck_assert_float_lt(Test_Angle(at, aims[i].direction), .05f);
    ck_assert_float_le(fabsf(sun.latitude), 80.f);
  }

  // the day passes on from there: an afternoon sun sinks, and turns west of where it was aimed
  WeatherSun sun = WEATHER_SUN_DEFAULT;
  sun.time = 15.f;
  sun.rate = 60.f;
  Weather_AnchorSun(&sun, MakeVec3(1.f, 0.f, 1.f), false);

  const Vec3 aimed = Weather_SunAt(&sun, 0);
  const Vec3 later = Weather_SunAt(&sun, 60 * 1000);
  ck_assert_float_lt(Test_Angle(aimed, MakeVec3(1.f, 0.f, 1.f)), .05f);
  ck_assert_float_gt(Test_Angle(aimed, later), 5.f);
  ck_assert_float_lt(later.z, aimed.z);

  // sixty degrees at six in the morning in winter is beyond reach: the bearing is kept, and the sun is
  // as high as it can be at six, the declination's few degrees
  WeatherSun dawn = WEATHER_SUN_DEFAULT;
  dawn.time = 6.f;
  dawn.day = winter;
  const Vec3 high = MakeVec3(0.f, -1.f, sqrtf(3.f));
  Weather_AnchorSun(&dawn, high, false);

  const Vec3 dawnAt = Weather_SunAt(&dawn, 0);
  ck_assert_float_eq_tol(atan2f(dawnAt.y, dawnAt.x), atan2f(high.y, high.x), .001f);
  ck_assert_float_lt(Weather_SunElevation(dawnAt), 60.f);

  // a latitude the level names is kept, and the bearing still turned to the map's
  WeatherSun kept = WEATHER_SUN_DEFAULT;
  kept.latitude = 30.f;
  const Vec3 west = MakeVec3(-1.f, 0.f, 1.f);
  Weather_AnchorSun(&kept, west, true);

  const Vec3 keptAt = Weather_SunAt(&kept, 0);
  ck_assert_float_eq(kept.latitude, 30.f);
  ck_assert_float_eq_tol(atan2f(keptAt.y, keptAt.x), atan2f(west.y, west.x), .001f);

  // a sun aimed straight down is noon's, and keeps the north
  WeatherSun down = WEATHER_SUN_DEFAULT;
  Weather_AnchorSun(&down, Vec3_Up(), false);
  ck_assert_float_eq(down.north, 90.f);

  // the compass's north leaves the sky as it is
  const WeatherSun compass = WEATHER_SUN_DEFAULT;
  ck_assert_float_lt(Test_Angle(Weather_SunAt(&compass, 0), Weather_SunDirection(12.f, compass.day, compass.latitude)), .001f);
} END_TEST

/**
 * @brief Rain, snow and ash hide the distance: a downpour beyond 1.2 km, a light rain beyond some 5 km,
 * a blizzard beyond 400 m, and the thickest ash beyond 600 m, while clear air hides nothing a map
 * holds. They overcast the sky.
 */
START_TEST(check_Weather_Precipitation) {

  const WeatherPrecipitation clear = Weather_ParsePrecipitation("");
  const WeatherPrecipitation light = Weather_ParsePrecipitation("0.25 0");
  const WeatherPrecipitation downpour = Weather_ParsePrecipitation("1 0");
  const WeatherPrecipitation blizzard = Weather_ParsePrecipitation("0 1");
  const WeatherPrecipitation sleet = Weather_ParsePrecipitation("0.5 0.5");
  const WeatherPrecipitation rain = Weather_ParsePrecipitation("0.5 0");
  const WeatherPrecipitation excess = Weather_ParsePrecipitation("9 -1 2");
  const WeatherPrecipitation ash = Weather_ParsePrecipitation("0 0 1");
  const WeatherPrecipitation lightAsh = Weather_ParsePrecipitation("0 0 0.25");
  const WeatherPrecipitation two = Weather_ParsePrecipitation("0.5 0.25");

  printf("visibility: clear %.0f m, light rain %.0f m, downpour %.0f m, blizzard %.0f m, sleet %.0f m, "
         "ash %.0f m, light ash %.0f m\n", Weather_Visibility(&clear), Weather_Visibility(&light),
         Weather_Visibility(&downpour), Weather_Visibility(&blizzard), Weather_Visibility(&sleet),
         Weather_Visibility(&ash), Weather_Visibility(&lightAsh));

  ck_assert_float_eq(Weather_Visibility(&clear), WEATHER_CLEAR_VISIBILITY);
  ck_assert_float_eq_tol(Weather_Visibility(&downpour), 1200.f, 60.f);
  ck_assert_float_eq_tol(Weather_Visibility(&light), 5200.f, 500.f);
  ck_assert_float_eq_tol(Weather_Visibility(&blizzard), 400.f, 10.f);
  ck_assert_float_lt(Weather_Visibility(&sleet), Weather_Visibility(&rain));

  // heavier than a downpour, up to a limit, hides more of the distance, and overcasts the sky no more
  ck_assert_float_eq(excess.rain, WEATHER_MAX_INTENSITY);
  ck_assert_float_eq(excess.snow, 0.f);
  ck_assert_float_eq(excess.ash, 2.f);
  ck_assert_float_lt(Weather_Visibility(&excess), Weather_Visibility(&downpour));
  ck_assert_float_gt(Weather_Visibility(&excess), 100.f);
  ck_assert_float_eq(Weather_Overcast(&excess), 1.f);

  // a string of two, as aces's servers sent before the ash, falls no ash
  ck_assert_float_eq(two.rain, .5f);
  ck_assert_float_eq(two.snow, .25f);
  ck_assert_float_eq(two.ash, 0.f);

  // ash hides the distance between rain and snow, and overcasts the sky as they do
  ck_assert_float_eq_tol(Weather_Visibility(&ash), 600.f, 15.f);
  ck_assert_float_eq_tol(Weather_Visibility(&lightAsh), 3000.f, 500.f);
  ck_assert_float_eq(Weather_Overcast(&ash), 1.f);
  ck_assert_float_eq(Weather_Intensity(&ash), 1.f);
  ck_assert_float_eq(Weather_Intensity(&sleet), .5f);
  ck_assert_float_eq(Weather_Intensity(&clear), 0.f);

  ck_assert_float_eq(Weather_Overcast(&clear), 0.f);
  ck_assert_float_gt(Weather_Overcast(&light), .5f);
  ck_assert_float_eq(Weather_Overcast(&downpour), 1.f);
} END_TEST

/**
 * @brief A box of the world that `Test_BoxTrace` traces against.
 */
typedef struct {
  Box3 bounds;
  int32_t contents, surface;
} TestBox;

static const TestBox *boxes;
static size_t numBoxes;

/**
 * @brief Traces against the boxes, each a brush, clipped as the collision library clips the world's.
 */
static CollisionTrace Test_BoxTrace(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };
  bool startSolid = false;

  for (size_t i = 0; i < numBoxes; i++) {
    if (!(boxes[i].contents & contents)) {
      continue;
    }

    CollisionPlane planes[6];
    CollisionBrushSide sides[6];
    for (int32_t j = 0; j < 6; j++) {
      Vec3 normal = Vec3_Zero();
      normal.xyz[j / 2] = j & 1 ? -1.f : 1.f;
      planes[j] = Cm_Plane(normal, j & 1 ? -boxes[i].bounds.mins.xyz[j / 2] : boxes[i].bounds.maxs.xyz[j / 2]);
      sides[j] = (CollisionBrushSide) { .plane = &planes[j], .contents = boxes[i].contents, .surface = boxes[i].surface };
    }

    const CollisionBrush brush = {
      .contents = boxes[i].contents, .brushSides = sides, .numBrushSides = lengthof(sides), .bounds = boxes[i].bounds,
    };

    const CollisionTrace tr = Cm_TraceToBrush(start, end, &brush);
    startSolid |= tr.startSolid;

    if (tr.allSolid) {
      return tr;
    }

    if (tr.fraction < trace.fraction) {
      trace = tr;
    }
  }

  trace.startSolid = startSolid;
  return trace;
}

/**
 * @brief Rain falls only where the sky is open above. One sky brush lies over a room, and meets its
 * ceiling, which has an opening: it rains through the opening, to the floor or the pool, and not
 * beneath the ceiling. Where the sky is higher than the roof, it rains on the roof.
 */
START_TEST(check_Weather_TraceSky) {

  const Box3 bounds = MakeBox3(MakeVec3(-512.f, -512.f, -16.f), MakeVec3(512.f, 512.f, 304.f));

  const TestBox world[] = {
    { MakeBox3(MakeVec3(-512.f, -512.f, -16.f), MakeVec3(512.f, 512.f, 0.f)), CONTENTS_SOLID, 0 },
    { MakeBox3(MakeVec3(-512.f, -512.f, 272.f), MakeVec3(256.f, 512.f, 304.f)), CONTENTS_SOLID, SURF_SKY },
    { MakeBox3(MakeVec3(-512.f, -512.f, 256.f), MakeVec3(-64.f, 512.f, 272.f)), CONTENTS_SOLID, 0 }, // a ceiling
    { MakeBox3(MakeVec3(64.f, -512.f, 256.f), MakeVec3(128.f, 512.f, 272.f)), CONTENTS_SOLID, 0 }, // and across the opening
    { MakeBox3(MakeVec3(128.f, -512.f, 128.f), MakeVec3(192.f, 512.f, 144.f)), CONTENTS_SOLID, 0 }, // a roof, lower than the sky
    { MakeBox3(MakeVec3(0.f, -512.f, 0.f), MakeVec3(64.f, 512.f, 32.f)), CONTENTS_WATER, 0 },
    { MakeBox3(MakeVec3(256.f, -512.f, 256.f), MakeVec3(512.f, 512.f, 304.f)), CONTENTS_SOLID, 0 }, // no sky at all
  };

  boxes = world;
  numBoxes = lengthof(world);
  collisionBsp.traceEpsilon = TRACE_EPSILON; // as a map sets it as it loads

  const struct {
    float x, z;
    bool open;
    float ground;
  } points[] = {
    { -32.f, 48.f, true, 0.f },
    { 32.f, 48.f, true, 32.f },
    { -256.f, 48.f, false, 0.f },
    { 96.f, 48.f, false, 0.f },
    { 160.f, 48.f, true, 144.f },
    { 160.f, 200.f, true, 144.f },
    { 224.f, 48.f, true, 0.f },
    { 384.f, 48.f, false, 0.f },
  };

  for (size_t i = 0; i < lengthof(points); i++) {
    float sky, ground;
    const bool open = Weather_TraceSky(Test_BoxTrace, MakeVec3(points[i].x, 0.f, points[i].z), bounds, 2.f, &sky, &ground);

    ck_assert_msg(open == points[i].open, "x %g: open %d", points[i].x, open);
    if (open) {
      ck_assert_float_eq_tol(sky, 272.f, .2f);
      ck_assert_float_eq_tol(ground, points[i].ground, .2f);
    }
  }
} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  TCase *tcase = tcase_create("check_weather");
  tcase_add_test(tcase, check_Weather_Parse);
  tcase_add_test(tcase, check_Weather_SunNoon);
  tcase_add_test(tcase, check_Weather_SunDawn);
  tcase_add_test(tcase, check_Weather_TimeOfDay);
  tcase_add_test(tcase, check_Weather_Moon);
  tcase_add_test(tcase, check_Weather_AnchorSun);
  tcase_add_test(tcase, check_Weather_Precipitation);
  tcase_add_test(tcase, check_Weather_TraceSky);

  Suite *suite = suite_create("check_weather");
  suite_add_tcase(suite, tcase);

  SRunner *runner = srunner_create(suite);

  srunner_run_all(runner, CK_VERBOSE);
  int32_t failed = srunner_ntests_failed(runner);

  srunner_free(runner);
  return failed;
}
