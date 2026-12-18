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
 * every client read alike, in every game: the sun's place in the sky, and the rain, the snow and the
 * ash that fall. Each is a handful of numbers in a config string, and everything that follows from
 * them is a deterministic function of those numbers and of the level's time, so that nothing
 * changing need be sent: the sun's place in the sky at any moment, and how far is seen.
 * @details Distances are in metres, whatever the world's units, which a game converts to its own.
 * Directions are in the sky's, +x east, +y north and +z up, unless they are the world's, which a
 * sun's `north` turns the sky's into: in aces's world, built to a compass, they are the same.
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
 * at any moment of the level follows from it, and the sun's place in the world.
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

  /**
   * @brief The yaw of north in the world, in degrees, as an entity's angle: 90, +y, in a world built
   * to a compass, as aces's is, and in another, wherever its sun's path through where its map aims
   * its sun has it.
   */
  float north;
} WeatherSun;

/**
 * @brief Noon in summer at the Somme, passing as the real day does, in a world built to a compass:
 * the time of day of an aces level that names none.
 */
#define WEATHER_SUN_DEFAULT ((WeatherSun) { \
  .time = 12.f, .rate = 1.f, .day = 196, .latitude = WEATHER_LATITUDE, .epoch = 0, .north = 90.f \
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
 * @return The direction toward the sun, a unit vector in the sky, at the local solar time, in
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
 * @return The direction toward the sun in the world, a unit vector, at the level's time, in
 * milliseconds: its direction in the sky at the time of day then, turned so that north is the sun's
 * `north`.
 */
Vec3 Weather_SunAt(const WeatherSun *sun, uint32_t time);

/**
 * @brief Turns the sun's path through the direction toward it in the world at its `time`, which is a
 * map's sun, aimed by a map built to no compass: its `north`, so that its bearing then is the
 * direction's; and, unless the latitude is to be kept, its latitude, so that its elevation then is
 * the direction's, as nearly as the time and the season allow, the nearer of two to the Somme's. A
 * sun aimed straight down keeps its north, and one aimed lower than a degree above the horizon is
 * a degree above it.
 */
void Weather_AnchorSun(WeatherSun *sun, const Vec3 direction, bool keepLatitude);

/**
 * @brief The format of `CS_SUN`: the time, the rate, the day, the latitude, the epoch and the north.
 * An empty `CS_SUN` is no time of day, and the sun stands where the map aims it.
 */
#define WEATHER_SUN_FORMAT "%g %g %d %g %u %g"

/**
 * @return The sun that `CS_SUN` holds, what it does not hold as `WEATHER_SUN_DEFAULT` has it.
 */
WeatherSun Weather_ParseSun(const char *string);

/**
 * @brief The distance, in metres, that is seen through clear air: farther than any map.
 */
#define WEATHER_CLEAR_VISIBILITY 30000.f

/**
 * @brief The visibility, in metres, in a downpour, in a blizzard and in the thickest fall of ash, at
 * an intensity of 1. Lighter falls are seen through farther, the visibility growing as the
 * intensity's power of -1.2: some 5 km in a light rain, at a quarter, 2 km in a light snow, and 3 km
 * in a light fall of ash.
 */
#define WEATHER_RAIN_VISIBILITY 1200.f
#define WEATHER_SNOW_VISIBILITY 400.f
#define WEATHER_ASH_VISIBILITY 600.f

/**
 * @brief The precipitation, which the server publishes in `CS_PRECIPITATION`: how hard it rains, how
 * hard it snows and how thickly ash falls, each from 0, none, to 1, a downpour, a blizzard, or the
 * ash of a burning city. Rain and snow together are sleet.
 */
typedef struct {
  float rain;
  float snow;
  float ash;
} WeatherPrecipitation;

/**
 * @brief The format of `CS_PRECIPITATION`: the rain, the snow and the ash.
 */
#define WEATHER_PRECIPITATION_FORMAT "%g %g %g"

/**
 * @return The heaviest of the precipitation's falls, from 0, none, to 1.
 */
float Weather_Intensity(const WeatherPrecipitation *precipitation);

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
 * which falls from a cloud deck, to all of it in a downpour, a blizzard or the thickest ash.
 */
float Weather_Overcast(const WeatherPrecipitation *precipitation);
