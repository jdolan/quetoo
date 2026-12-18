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
 * @brief The level's weather, in every game: the rain, the snow and the ash that fall over it, which
 * the server decides, from its cvars over the level's keys, and publishes, so that every client draws
 * them and sees through them alike.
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
 * @brief Resolves the weather that the level requests, and publishes it: none unless the level, or
 * the server, says otherwise.
 */
static void G_ConfigureLevel_Weather(void) {

  previous.ConfigureLevel();

  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    G_ConfigureWeatherSetting(&precipitationSettings[i]);
  }

  G_PublishPrecipitation();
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

  return previous.CheckCvars();
}

/**
 * @see g_weather.h
 */
void G_Weather_Init(void) {

  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    G_InitWeatherSetting(&precipitationSettings[i]);
  }

  if (!installed) {
    installed = true;

    previous.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Weather;

    previous.CheckCvars = G_CheckCvars;
    G_CheckCvars = G_CheckCvars_Weather;
  }
}
