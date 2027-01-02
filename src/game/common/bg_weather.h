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
#include "collision/cm_types.h"

/**
 * @file
 * @brief The weather and the time of day that the server decides for a level, and that the game and
 * every client read alike, in every game: the sun's place in the sky, and the moon's, and the rain,
 * the snow and the ash that fall. Each is a handful of numbers in a config string, and everything that follows from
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
 * light and the last. The night falls between dusk and dawn.
 */
#define WEATHER_DAWN_ELEVATION -2.f

/**
 * @brief The length of the moon's month, from one new moon to the next, in days.
 */
#define WEATHER_LUNATION 29.530588f

/**
 * @brief The moon's age, in days since the new moon, at noon on the first of January, by the lunar
 * calendar of 1918, the last year of the air war, which the moon's phase on each day of the year
 * follows unless a level says otherwise: its new moon fell on the 12th of January, and its full moon on
 * the 27th.
 */
#define WEATHER_MOON_EPOCH 18.29f

/**
 * @brief The time of day, which places the sun: the server publishes it in `CS_SUN`, and the time
 * at any moment of the level follows from it, and the sun's place in the world.
 */
typedef struct {

  /**
   * @brief The local solar time, in hours, at `epoch`: 12 is noon, when the sun is due south, and 0
   * midnight.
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

  /**
   * @brief The moon's age at `epoch`, in days since the new moon, from 0 to `WEATHER_LUNATION`: about
   * 7.4 is its first quarter, 14.8 full and 22.1 its last quarter. It grows a day with each day that
   * passes.
   */
  float moon;
} WeatherSun;

/**
 * @brief Noon in summer at the Somme, passing as the real day does, in a world built to a compass:
 * the time of day of an aces level that names none.
 */
#define WEATHER_SUN_DEFAULT ((WeatherSun) { \
  .time = 12.f, .rate = 1.f, .day = 196, .latitude = WEATHER_LATITUDE, .epoch = 0, .north = 90.f, \
  .moon = 6.58f \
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
 * @brief Parses a phase of the moon, `new`, `first` (its first quarter), `full` or `last` (its last
 * quarter), or its age in days since the new moon, into its age.
 * @return True if the string is a phase of the moon.
 */
bool Weather_ParseMoon(const char *string, float *age);

/**
 * @return The moon's age at noon on the day of the year, in days since the new moon, by the lunar
 * calendar of `WEATHER_MOON_EPOCH`.
 */
float Weather_MoonAgeOfDay(int32_t day);

/**
 * @return The name of the moon's phase at its age, in days: new, waxing crescent, first quarter, and
 * so on.
 */
const char *Weather_MoonPhaseName(float age);

/**
 * @return The share of the moon's disc that the sun lights, from 0, new, to 1, full, at its age.
 */
float Weather_MoonIllumination(float age);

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
 * @return The elevation of the sun above the horizon, in degrees, in the direction toward it. The
 * moon's too.
 */
float Weather_SunElevation(const Vec3 direction);

/**
 * @return The direction toward the moon, a unit vector in the sky, at the local solar time, in hours,
 * on the day of the year, at the latitude, in degrees north, at its age, in days: it lies along the
 * ecliptic as far east of the sun as its age has carried it, a full moon opposite the sun, so that it
 * rises at sunset and is due south at midnight, and a first quarter's is due south at six in the
 * evening. Its orbit's tilt to the ecliptic, of 5 degrees, is not reckoned.
 */
Vec3 Weather_MoonDirection(float hours, int32_t day, float latitude, float age);

/**
 * @brief Finds the times of dawn and dusk, in hours, when the sun is at `WEATHER_DAWN_ELEVATION`.
 * Where it never sets, the day is the whole of it, and where it never rises, the day is noon alone.
 */
void Weather_Daylight(const WeatherSun *sun, float *dawn, float *dusk);

/**
 * @return The local solar time, in hours, from 0 to 24, at the level's time, in milliseconds: the
 * sun's `time`, passing at its `rate` from its `epoch`, through the day and the night, and on into the
 * next day.
 */
float Weather_TimeOfDay(const WeatherSun *sun, uint32_t time);

/**
 * @return The moon's age, in days, at the level's time, in milliseconds: its `moon`, growing a day
 * with each day that passes from the sun's `epoch`.
 */
float Weather_MoonAge(const WeatherSun *sun, uint32_t time);

/**
 * @return The direction toward the sun in the world, a unit vector, at the level's time, in
 * milliseconds: its direction in the sky at the time of day then, turned so that north is the sun's
 * `north`.
 */
Vec3 Weather_SunAt(const WeatherSun *sun, uint32_t time);

/**
 * @return The direction toward the moon in the world, a unit vector, at the level's time, in
 * milliseconds, turned so that north is the sun's `north`, as the sun's is.
 */
Vec3 Weather_MoonAt(const WeatherSun *sun, uint32_t time);

/**
 * @brief The light of a full moon high in a clear sky, as a share of the day's, as `Weather_Light`
 * reckons it.
 */
#define WEATHER_MOONLIGHT .35f

/**
 * @return How light it is out of doors at the level's time, in milliseconds, under an overcast from 0
 * to 1, by which a pilot sees, from 0 to 1: 1 while the sun is up, falling through the twilight to the
 * night's, which is the moon's, as much as it is up, and full, and clear of the overcast, up to
 * `WEATHER_MOONLIGHT`, and none in the dark of the moon.
 */
float Weather_Light(const WeatherSun *sun, uint32_t time, float overcast);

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
 * @brief The format of `CS_SUN`: the time, the rate, the day, the latitude, the epoch, the north and
 * the moon's age. An empty `CS_SUN` is no time of day, and the sun stands where the map aims it.
 */
#define WEATHER_SUN_FORMAT "%g %g %d %g %u %g %g"

/**
 * @return The sun that `CS_SUN` holds, what it does not hold as `WEATHER_SUN_DEFAULT` has it, but the
 * moon's age, which the day's is where it does not hold one.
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
 * @brief The heaviest that each of the precipitation's falls may be: 1 is a downpour, a blizzard or the
 * ash of a burning city, and as many times that fall as the intensity has beyond it.
 */
#define WEATHER_MAX_INTENSITY 3.f

/**
 * @brief The precipitation, which the server publishes in `CS_PRECIPITATION`: how hard it rains, how
 * hard it snows and how thickly ash falls, each from 0, none, through 1, a downpour, a blizzard, or the
 * ash of a burning city, to `WEATHER_MAX_INTENSITY`. Rain and snow together are sleet.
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
 * @return The intensity, held to 0 to `WEATHER_MAX_INTENSITY`.
 */
float Weather_ClampIntensity(float intensity);

/**
 * @return The heaviest of the precipitation's falls, from 0, none, to `WEATHER_MAX_INTENSITY`.
 */
float Weather_Intensity(const WeatherPrecipitation *precipitation);

/**
 * @return The precipitation that `CS_PRECIPITATION` holds, none where it holds nothing, each of its
 * intensities held to 0 to `WEATHER_MAX_INTENSITY`.
 */
WeatherPrecipitation Weather_ParsePrecipitation(const char *string);

/**
 * @return The visibility, in metres, through the precipitation: the distance at which it hides
 * what is behind it, as a meteorologist's visibility, `WEATHER_CLEAR_VISIBILITY` with none.
 */
float Weather_Visibility(const WeatherPrecipitation *precipitation);

/**
 * @return How overcast the sky is, from 0 to 1, with the precipitation: half, in the lightest of it,
 * which falls from a cloud deck, to all of it in a downpour, a blizzard or the ash of a
 * burning city, or in anything heavier.
 */
float Weather_Overcast(const WeatherPrecipitation *precipitation);

/**
 * @brief A trace against the world alone, as `gi.BoxTrace` and `cgi.BoxTrace` are.
 */
typedef CollisionTrace (*WeatherTrace)(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents);

/**
 * @brief Finds the span of the vertical through the point in which the precipitation falls: from the
 * sky above it, past any roof between them, down to the first surface beneath the sky, or the water.
 * @param Trace The trace.
 * @param point The point, in world units.
 * @param bounds The world's bounds.
 * @param step How far into a roof to look again, for what is above it.
 * @param sky The height of the sky, if it is open.
 * @param ground The height of what the precipitation lands on, if the sky is open.
 * @return True if the sky is open above the vertical. It is not where there is none above, as outside
 * the world, where there is nothing beneath it to fall on, or where a roof meets the sky, as where one
 * sky brush lies over several openings and over the ceiling between them.
 */
bool Weather_TraceSky(WeatherTrace Trace, const Vec3 point, const Box3 bounds, float step, float *sky, float *ground);
