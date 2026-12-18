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

#pragma once

#include "shared/shared.h"

/**
 * @file
 * @brief The weather and the time of day that the server decides for a level, and that the game and
 * every client read alike. Each is a handful of numbers in a config string, and everything that
 * follows from them is a deterministic function of those numbers and of the level's time, so that
 * nothing changing need be sent: the sun's place in the sky at any moment, and the clouds.
 * @details The world is aces's: a unit is a metre, +x is east, +y is north and +z is up.
 */

/**
 * @brief The latitude, in degrees north, of the Somme, at which a level is unless it says otherwise.
 */
#define WEATHER_LATITUDE 50.f

/**
 * @brief The elevation of the sun, in degrees, at dawn and at dusk: just below the horizon, the first
 * light and the last. The day runs between them, and there is no night: past dusk, it is dawn again.
 */
#define WEATHER_DAWN_ELEVATION -2.f

/**
 * @brief The time of day, which places the sun: the server publishes it in `CS_SUN`, and the time
 * at any moment of the level follows from it.
 */
typedef struct {

  /**
   * @brief The local solar time, in hours, at `epoch`: 12 is noon, when the sun is due south. A time
   * before dawn is dawn, and one after dusk is dusk.
   */
  float time;

  /**
   * @brief How many times faster than real time the day passes: 1 is real time, and 0 holds it.
   */
  float rate;

  /**
   * @brief The day of the year, from 1, the first of January, which the sun's path follows.
   */
  int32_t day;

  /**
   * @brief The latitude, in degrees north.
   */
  float latitude;

  /**
   * @brief The level's time, in milliseconds, at which it was `time`.
   */
  uint32_t epoch;
} WeatherSun;

/**
 * @brief Noon in summer at the Somme, passing as the real day does: the time of day of a level
 * that names none.
 */
#define WEATHER_SUN_DEFAULT ((WeatherSun) { \
  .time = 12.f, .rate = 1.f, .day = 196, .latitude = WEATHER_LATITUDE, .epoch = 0 \
})

/**
 * @brief Parses a time of day, `"HH:MM"` in 24 hours, or `"HH"`, into hours.
 * @return True if the string is a time of day.
 */
bool Weather_ParseTime(const char *string, float *hours);

/**
 * @brief Parses a season, `spring`, `summer`, `autumn` (or `fall`) or `winter`, into the day of the
 * year that stands for it: the middle of its months, the fifteenth of April, July, October and
 * January.
 * @return True if the string is a season.
 */
bool Weather_ParseSeason(const char *string, int32_t *day);

/**
 * @return The name of the season the day of the year falls in.
 */
const char *Weather_SeasonName(int32_t day);

/**
 * @return The declination of the sun on the day of the year, in degrees north of the equator.
 */
float Weather_Declination(int32_t day);

/**
 * @return The direction toward the sun, a unit vector in the world, at the local solar time, in
 * hours, on the day of the year, at the latitude, in degrees north.
 */
Vec3 Weather_SunDirection(float hours, int32_t day, float latitude);

/**
 * @return The elevation of the sun above the horizon, in degrees, in the direction toward it.
 */
float Weather_SunElevation(const Vec3 direction);

/**
 * @brief Finds the times of dawn and dusk, in hours, when the sun is at `WEATHER_DAWN_ELEVATION`.
 * Where it never sets, the day is the whole of it, and where it never rises, the day is noon alone.
 */
void Weather_Daylight(const WeatherSun *sun, float *dawn, float *dusk);

/**
 * @return The local solar time, in hours, at the level's time, in milliseconds: the sun's `time`,
 * held to the daylight, and passing at its `rate` from its `epoch`. Past dusk, the next day dawns,
 * so that a day passes again and again, and the night never falls.
 */
float Weather_TimeOfDay(const WeatherSun *sun, uint32_t time);

/**
 * @brief The format of `CS_SUN`: the time, the rate, the day, the latitude and the epoch.
 */
#define WEATHER_SUN_FORMAT "%g %g %d %g %u"

/**
 * @return The sun that `CS_SUN` holds, what it does not hold as `WEATHER_SUN_DEFAULT` has it.
 */
WeatherSun Weather_ParseSun(const char *string);

/**
 * @brief The distance, in metres, that is seen through clear air: farther than any map.
 */
#define WEATHER_CLEAR_VISIBILITY 30000.f

/**
 * @brief The visibility, in metres, in a downpour and in a blizzard, at an intensity of 1. Lighter
 * rain and snow are seen through farther, the visibility growing as the intensity's power of -1.2:
 * some 5 km in a light rain, at a quarter, and 2 km in a light snow.
 */
#define WEATHER_RAIN_VISIBILITY 1200.f
#define WEATHER_SNOW_VISIBILITY 400.f

/**
 * @brief The precipitation, which the server publishes in `CS_PRECIPITATION`: how hard it rains and
 * how hard it snows, each from 0, none, to 1, a downpour or a blizzard. Both together are sleet.
 */
typedef struct {
  float rain;
  float snow;
} WeatherPrecipitation;

/**
 * @brief The format of `CS_PRECIPITATION`: the rain and the snow.
 */
#define WEATHER_PRECIPITATION_FORMAT "%g %g"

/**
 * @return The precipitation that `CS_PRECIPITATION` holds, none where it holds nothing, each of its
 * intensities held to 0 to 1.
 */
WeatherPrecipitation Weather_ParsePrecipitation(const char *string);

/**
 * @return The visibility, in metres, through the precipitation: the distance at which it hides
 * what is behind it, as a meteorologist's visibility, `WEATHER_CLEAR_VISIBILITY` with none.
 */
float Weather_Visibility(const WeatherPrecipitation *precipitation);

/**
 * @return How overcast the sky is, from 0 to 1, with the precipitation: half, in the lightest of it,
 * which falls from a cloud deck, to all of it in a downpour or a blizzard.
 */
float Weather_Overcast(const WeatherPrecipitation *precipitation);

/**
 * @brief The cloud banks, which the server publishes in `CS_CLOUDS`: cumulus, whose flat bases are at
 * one altitude and whose tops reach no higher than another, over a share of the level. The field of
 * clouds follows from them, the same on the server and every client.
 */
typedef struct {

  /**
   * @brief The share of the level's ground that the clouds cover, from 0, none, to 1, all of it.
   */
  float cover;

  /**
   * @brief The altitudes, in metres, of the clouds' bases, and of the highest of their tops.
   */
  float base, top;

  /**
   * @brief The seed of the field, from which every cloud's place and shape follows.
   */
  int32_t seed;
} WeatherClouds;

/**
 * @brief The format of `CS_CLOUDS`: the cover, the base, the top and the seed.
 */
#define WEATHER_CLOUDS_FORMAT "%g %g %g %d"

/**
 * @brief The altitudes, in metres, of the clouds' bases and tops, unless the level says otherwise.
 */
#define WEATHER_CLOUD_BASE 1500.f
#define WEATHER_CLOUD_TOP 2400.f

/**
 * @brief The most clouds and puffs in a field.
 */
#define WEATHER_MAX_CLOUDS 512
#define WEATHER_MAX_PUFFS 8192

/**
 * @brief The distance, in metres, through cloud beyond which nothing is seen: within a cumulus, one
 * sees some tens of metres.
 */
#define WEATHER_CLOUD_OPAQUE 40.f

/**
 * @brief A cloud: a cluster of puffs, each a sphere of vapor, about its centre, its base flat on the
 * field's base, and the bounds of them all.
 */
typedef struct {
  Vec3 center;
  float radius;
  float height;
  Box3 bounds;
  int32_t firstPuff;
  int32_t numPuffs;
} WeatherCloud;

/**
 * @brief A field of clouds: each cloud, and the puffs of each, as spheres, their centres and radii.
 */
typedef struct {
  WeatherClouds clouds;
  Box3 bounds;
  WeatherCloud cloud[WEATHER_MAX_CLOUDS];
  int32_t numClouds;
  Vec4 puffs[WEATHER_MAX_PUFFS];
  int32_t numPuffs;
} WeatherCloudField;

/**
 * @return The clouds that `CS_CLOUDS` holds, none where it holds nothing.
 */
WeatherClouds Weather_ParseClouds(const char *string);

/**
 * @brief Builds the field of the clouds over the bounds, the world's: a deterministic function of the
 * clouds and the bounds, from its own generator, with no random state, so that the server and every
 * client build the same field.
 */
void Weather_BuildCloudField(const WeatherClouds *clouds, const Box3 bounds, WeatherCloudField *field);

/**
 * @return The distance, in metres, that the segment runs through the cores of the field's puffs.
 */
float Weather_CloudDepth(const WeatherCloudField *field, const Vec3 a, const Vec3 b);

/**
 * @return True if the clouds hide one end of the segment from the other: if it runs through more
 * than `WEATHER_CLOUD_OPAQUE` of them.
 */
bool Weather_CloudsHide(const WeatherCloudField *field, const Vec3 a, const Vec3 b);

/**
 * @return The density of the clouds at the point, from 0, clear air, to 1, deep within a puff, whose
 * vapor thins out to `reach` times its radius: 1 for the puff itself, and more for the haze about it.
 */
float Weather_CloudDensity(const WeatherCloudField *field, const Vec3 point, float reach);
