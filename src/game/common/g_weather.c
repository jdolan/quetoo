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

#include "g_local.h"

/**
 * @file
 * @brief The level's weather and time of day, in every game: the rain, the snow and the ash that fall
 * over it, and the sun's place in the sky, which the server decides, from its cvars over the level's
 * keys, and publishes, so that every client draws them and sees through them alike.
 *
 * A level that names a time of day, or whose server does, has its sun turned by it: the sun is where
 * the level's map aims its `light_sun` at that time, and the day turns it along its path from there,
 * at the latitude at which the path passes through where it is aimed, unless the level names one, and
 * with its north wherever the path's bearing there puts it. A level that names none keeps its sun
 * where the map aims it, and its sky as it is painted. A module whose world is built to a compass,
 * as aces's is, answers `G_DefaultSun`, and has its own day, which places the sun by the compass.
 */

enum { PRECIPITATION_RAIN, PRECIPITATION_SNOW, PRECIPITATION_ASH, NUM_PRECIPITATION_SETTINGS };

static GameWeatherSetting precipitationSettings[NUM_PRECIPITATION_SETTINGS] = {
  [PRECIPITATION_RAIN] = {
    .name = "g_rain", .key = "rain",
    .help = "How hard it rains, from 0, not at all, to 1, a downpour. \"default\" defers to the level, else 0.",
  },
  [PRECIPITATION_SNOW] = {
    .name = "g_snow", .key = "snow",
    .help = "How hard it snows, from 0, not at all, to 1, a blizzard. \"default\" defers to the level, else 0.",
  },
  [PRECIPITATION_ASH] = {
    .name = "g_ash", .key = "ash",
    .help = "How thickly ash falls, from 0, not at all, to 1, as from a burning city. \"default\" defers to the level, else 0.",
  },
};

/**
 * @brief The precipitation in effect, which `CS_PRECIPITATION` publishes.
 */
static WeatherPrecipitation precipitation;

/**
 * @brief The time of day: `g_time`, the local solar time, as `"HH:MM"`; `g_season`, which chooses the
 * day of the year; `g_timeRate`, the rate at which the day passes; and `g_moon`, the moon's phase.
 * Each defers to the level as "default": to its map list entry's `time`, `season`, `time_rate` and
 * `moon`, else to its worldspawn's, which a scenario sets as it is overlaid on it.
 */
static Cvar *g_time;
static Cvar *g_season;
static Cvar *g_timeRate;
static Cvar *g_moon;

/**
 * @brief The time of day.
 */
static struct {
  /**
   * @brief The time of day that the level requested, against which the cvars are resolved again as
   * they change, and the time of day in effect, which `CS_SUN` publishes while there is one.
   */
  WeatherSun requested, sun;

  /**
   * @brief True if the module's world is built to a compass, by which its sun is placed.
   */
  bool compass;

  /**
   * @brief True if the level has a time of day: if it names one, or its module's world has one.
   */
  bool timed;

  /**
   * @brief True if the level names its latitude, which its sun's path keeps.
   */
  bool latitude;

  /**
   * @brief True if the level names the moon's phase, which is otherwise its day's.
   */
  bool moon;

  /**
   * @brief True if the sun's path is turned through where the map aims its sun, this level.
   */
  bool anchored;

  /**
   * @brief True if `CS_SUN` publishes a time of day, which turns the sun.
   */
  bool published;
} sunState;

static struct {
  GameConfigureLevelHook ConfigureLevel;
  GameCheckCvarsHook CheckCvars;
} previous;

static bool installed;

/**
 * @see g_weather.h
 */
void G_InitWeatherSetting(GameWeatherSetting *setting) {

  setting->cvar = gi.AddCvar(setting->name, "default", CVAR_SERVER_INFO, setting->help);
  setting->cvar->modified = false;
}

/**
 * @see g_weather.h
 */
void G_ConfigureWeatherSetting(GameWeatherSetting *setting) {

  // the world is entity zero, and the level's metadata is still loaded, as the level is configured
  setting->value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, setting->builtin, &setting->requested);
}

/**
 * @see g_weather.h
 */
bool G_CheckWeatherSetting(GameWeatherSetting *setting) {

  if (!setting->cvar->modified) {
    return false;
  }

  setting->cvar->modified = false;
  setting->value = G_LevelSetting(setting->cvar, setting->requested, NULL);

  return true;
}

/**
 * @see g_weather.h
 */
const WeatherPrecipitation *G_Precipitation(void) {
  return &precipitation;
}

/**
 * @see g_weather.h
 */
const WeatherSun *G_Sun(void) {
  return sunState.published ? &sunState.sun : NULL;
}

/**
 * @brief Sends the precipitation to the clients, which draw it and see through it alike.
 */
static void G_PublishPrecipitation(void) {

  precipitation = (WeatherPrecipitation) {
    .rain = Clampf01(precipitationSettings[PRECIPITATION_RAIN].value),
    .snow = Clampf01(precipitationSettings[PRECIPITATION_SNOW].value),
    .ash = Clampf01(precipitationSettings[PRECIPITATION_ASH].value),
  };

  gi.SetConfigString(CS_PRECIPITATION, va(WEATHER_PRECIPITATION_FORMAT, precipitation.rain, precipitation.snow, precipitation.ash));
}

/**
 * @brief The tail of `G_DefaultSun`: a world built to no compass, and no time of day.
 */
static bool G_DefaultSun_Common(WeatherSun *sun) {
  return false;
}

GameDefaultSunHook G_DefaultSun = G_DefaultSun_Common;

/**
 * @return The time of day as `HH:MM`, in a static buffer.
 */
static const char *G_TimeString(float hours) {

  const int32_t minutes = (int32_t) lroundf(hours * 60.f);

  return va("%02d:%02d", (minutes / 60) % 24, minutes % 60);
}

/**
 * @return True if `g_time` names a time of day, which it sets the hours to.
 */
static bool G_TimeCvar(float *hours) {

  if (!*g_time->string || !Str_Compare(g_time->string, "default")) {
    return false;
  }

  if (Weather_ParseTime(g_time->string, hours)) {
    return true;
  }

  G_Warn("g_time \"%s\" is neither \"default\" nor a time of day, HH:MM\n", g_time->string);
  return false;
}

/**
 * @return The day of the year of the season: `g_season`'s, unless it is "default", else the
 * level's.
 */
static int32_t G_ResolveSeason(const char **source) {

  if (*g_season->string && Str_Compare(g_season->string, "default")) {
    int32_t day;
    if (Weather_ParseSeason(g_season->string, &day)) {
      *source = g_season->name;
      return day;
    }

    G_Warn("g_season \"%s\" is neither \"default\" nor spring, summer, autumn or winter\n", g_season->string);
  }

  return sunState.requested.day;
}

/**
 * @return The moon's age, in days: `g_moon`'s, unless it is "default", else the level's, else that of
 * the day of the year.
 */
static float G_ResolveMoon(int32_t day, const char **source) {

  if (*g_moon->string && Str_Compare(g_moon->string, "default")) {
    float age;
    if (Weather_ParseMoon(g_moon->string, &age)) {
      *source = g_moon->name;
      return age;
    }

    G_Warn("g_moon \"%s\" is neither \"default\" nor new, first, full, last or an age in days\n", g_moon->string);
  }

  if (sunState.moon) {
    return sunState.requested.moon;
  }

  *source = "the day's";
  return Weather_MoonAgeOfDay(day);
}

/**
 * @return True if the map has a `light_sun`, the first of which, as the clients turn it, is aimed
 * from where it stands toward its target, or straight down without one; and the direction toward it.
 */
static bool G_MapSun(Vec3 *direction) {

  const CollisionBsp *bsp = gi.Bsp();

  for (int32_t i = 0; i < bsp->numEntities; i++) {
    const Entity *sun = bsp->entities[i];
    if (Str_Compare(gi.EntityValue(sun, "classname")->string, "light_sun")) {
      continue;
    }

    *direction = Vec3_Up();

    const char *target = gi.EntityValue(sun, "target")->nullableString;
    if (target) {
      for (int32_t j = 0; j < bsp->numEntities; j++) {
        if (!Str_Compare(gi.EntityValue(bsp->entities[j], "targetname")->string, target)) {
          const Vec3 from = gi.EntityValue(sun, "origin")->vec3;
          const Vec3 to = gi.EntityValue(bsp->entities[j], "origin")->vec3;
          if (!Vec3_Equal(from, to)) {
            *direction = Vec3_Normalize(Vec3_Subtract(from, to));
          }
          break;
        }
      }
    }

    return true;
  }

  return false;
}

/**
 * @brief Turns the sun's path through where the map aims its sun, at the time of day in effect, once
 * a level, unless the world is built to a compass, or the map has no sun.
 */
static void G_AnchorSun(void) {

  if (sunState.compass || sunState.anchored) {
    return;
  }

  sunState.anchored = true;

  Vec3 direction;
  if (!G_MapSun(&direction)) {
    return;
  }

  Weather_AnchorSun(&sunState.sun, direction, sunState.latitude);

  gi.Print("  sun: ^2%s^7, the map's, at %.0f degrees north, with north at a yaw of %.0f\n",
           G_TimeString(sunState.sun.time), sunState.sun.latitude, sunState.sun.north);
}

/**
 * @brief Sends the time of day to the clients, from which they place the sun for as long as it holds;
 * or none, and the sun stands where the map aims it.
 */
static void G_PublishSun(void) {

  const WeatherSun *sun = &sunState.sun;

  if (sunState.published) {
    gi.SetConfigString(CS_SUN, va(WEATHER_SUN_FORMAT, sun->time, sun->rate, sun->day, sun->latitude, sun->epoch, sun->north, sun->moon));
  } else {
    gi.SetConfigString(CS_SUN, "");
  }
}

/**
 * @brief Resolves the time of day that the level requests: the module's day, if its world has one;
 * over it the level's map list entry's, else its worldspawn's, `time`, `season`, `time_rate` and
 * `latitude`; and then the cvars over them. Its time is the time now, as the level is configured.
 */
static void G_ConfigureSun(void) {

  WeatherSun sun = WEATHER_SUN_DEFAULT;

  sunState.compass = G_DefaultSun(&sun);
  sunState.timed = sunState.compass;
  sunState.latitude = false;
  sunState.moon = false;
  sunState.anchored = false;

  const char *timeSource = "built-in", *seasonSource = "built-in", *moonSource = "built-in";
  const char *source;

  const char *time = G_LevelString("time", &source);
  if (time) {
    if (Weather_ParseTime(time, &sun.time)) {
      timeSource = source;
      sunState.timed = true;
    } else {
      G_Warn("The %s's time \"%s\" is not a time of day, HH:MM\n", source, time);
    }
  }

  const char *season = G_LevelString("season", &source);
  if (season) {
    if (Weather_ParseSeason(season, &sun.day)) {
      seasonSource = source;
    } else {
      G_Warn("The %s's season \"%s\" is not spring, summer, autumn or winter\n", source, season);
    }
  }

  const char *latitude = G_LevelString("latitude", &source);
  if (latitude) {
    sun.latitude = Clampf(strtof(latitude, NULL), -80.f, 80.f);
    sunState.latitude = true;
  }

  const char *rate = G_LevelString("time_rate", &source);
  if (rate) {
    sun.rate = Clampf(strtof(rate, NULL), 0.f, INT16_MAX);
  }

  const char *moon = G_LevelString("moon", &source);
  if (moon) {
    if (Weather_ParseMoon(moon, &sun.moon)) {
      moonSource = source;
      sunState.moon = true;
    } else {
      G_Warn("The %s's moon \"%s\" is not new, first, full, last or an age in days\n", source, moon);
    }
  }

  sunState.requested = sun;

  // the server's over the level's
  float hours;
  const bool named = G_TimeCvar(&hours);
  if (named) {
    sun.time = hours;
    timeSource = g_time->name;
  }

  sun.day = G_ResolveSeason(&seasonSource);
  sun.rate = G_LevelSetting(g_timeRate, sunState.requested.rate, NULL);
  sun.moon = G_ResolveMoon(sun.day, &moonSource);
  sun.epoch = gameLevel.time;

  sunState.sun = sun;
  sunState.published = sunState.timed || named;

  if (sunState.published) {
    G_AnchorSun();

    gi.Print("  time: ^2%s^7 (%s)\n", G_TimeString(Weather_TimeOfDay(&sunState.sun, gameLevel.time)), timeSource);
    gi.Print("  season: ^2%s^7 (%s)\n", Weather_SeasonName(sunState.sun.day), seasonSource);
    gi.Print("  moon: ^2%s^7, %.1f days old (%s)\n", Weather_MoonPhaseName(sunState.sun.moon), sunState.sun.moon, moonSource);
  } else {
    gi.Print("  time: ^2none^7, the sun as the map aims it\n");
  }

  G_PublishSun();
}

/**
 * @brief Resolves the time of day again as its cvars change, from the time it is now: a new time of
 * day takes effect at once, and a new season or rate from now on. A level that names no time of day
 * has one while `g_time` names one, from which its sun's path is turned through where the map aims it.
 */
static void G_CheckSun(void) {

  if (!g_time->modified && !g_season->modified && !g_timeRate->modified && !g_moon->modified) {
    return;
  }

  const char *source = NULL;
  float hours;

  const bool named = G_TimeCvar(&hours);
  const bool published = sunState.timed || named;

  WeatherSun *sun = &sunState.sun;

  // a level with no time of day, before and after, has nothing to tell
  if (!published && !sunState.published) {
    g_time->modified = g_season->modified = g_timeRate->modified = g_moon->modified = false;
    return;
  }

  // the moon as it is now, unless its phase, or the season that gives it, is changed
  const int32_t day = sun->day;
  sun->moon = Weather_MoonAge(sun, gameLevel.time);

  if (g_time->modified || !sunState.published) {
    sun->time = named ? hours : sunState.requested.time;
  } else {
    sun->time = Weather_TimeOfDay(sun, gameLevel.time);
  }

  sun->day = G_ResolveSeason(&source);
  sun->rate = G_LevelSetting(g_timeRate, sunState.requested.rate, NULL);
  sun->epoch = gameLevel.time;

  if (g_moon->modified || sun->day != day) {
    sun->moon = G_ResolveMoon(sun->day, &source);
  }

  g_time->modified = g_season->modified = g_timeRate->modified = g_moon->modified = false;

  sunState.published = published;

  if (published) {
    G_AnchorSun();
  }

  G_PublishSun();

  if (published) {
    gi.BroadcastPrint(PRINT_HIGH, "The time is now %s, in %s, under a %s moon, the day passing at %g times its real pace\n",
                      G_TimeString(Weather_TimeOfDay(sun, gameLevel.time)), Weather_SeasonName(sun->day),
                      Weather_MoonPhaseName(sun->moon), sun->rate);
  } else {
    gi.BroadcastPrint(PRINT_HIGH, "The sun now stands where the map aims it\n");
  }
}

/**
 * @brief Resolves the weather and the time of day that the level requests, and publishes them: none
 * unless the level, or the server, says otherwise.
 */
static void G_ConfigureLevel_Weather(void) {

  previous.ConfigureLevel();

  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    G_ConfigureWeatherSetting(&precipitationSettings[i]);
  }

  G_PublishPrecipitation();

  G_ConfigureSun();
}

/**
 * @brief Resolves the weather again as its cvars change, and publishes it.
 */
static bool G_CheckCvars_Weather(void) {

  bool precipitationChanged = false;
  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    precipitationChanged |= G_CheckWeatherSetting(&precipitationSettings[i]);
  }

  if (precipitationChanged) {
    G_PublishPrecipitation();

    gi.BroadcastPrint(PRINT_HIGH, "It now rains at %g, snows at %g and rains ash at %g, seen through to %.0f m\n",
                      precipitation.rain, precipitation.snow, precipitation.ash, Weather_Visibility(&precipitation));
  }

  G_CheckSun();

  return previous.CheckCvars();
}

/**
 * @see g_weather.h
 */
void G_Weather_Init(void) {

  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    G_InitWeatherSetting(&precipitationSettings[i]);
  }

  g_time = gi.AddCvar("g_time", "default", CVAR_SERVER_INFO, "The time of day, the local solar time as HH:MM, at which the sun is due south at 12:00, which turns the level's sun along the day's path, and sets it at night. \"default\" defers to the level, else none, and the sun stands where the map aims it.");
  g_time->modified = false;

  g_season = gi.AddCvar("g_season", "default", CVAR_SERVER_INFO, "The season, which sets the sun's path: spring, summer, autumn or winter. \"default\" defers to the level, else summer.");
  g_season->modified = false;

  g_timeRate = gi.AddCvar("g_timeRate", "default", CVAR_SERVER_INFO, "The rate at which the day passes, as a multiple of the real day's, through the night and into the next day: 0 holds the time of day. \"default\" defers to the level, else 1.");
  g_timeRate->modified = false;

  g_moon = gi.AddCvar("g_moon", "default", CVAR_SERVER_INFO, "The moon's phase: new, first (its first quarter), full or last (its last quarter), or its age in days since the new moon, up to 29.5. \"default\" defers to the level, else the phase of the season's day, by the lunar calendar of 1918.");
  g_moon->modified = false;

  if (!installed) {
    installed = true;

    previous.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Weather;

    previous.CheckCvars = G_CheckCvars;
    G_CheckCvars = G_CheckCvars_Weather;
  }
}
