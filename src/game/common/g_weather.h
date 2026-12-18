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

#include "g_types.h"
#include "bg_weather.h"

#if defined(__G_LOCAL_H__)

/**
 * @brief A setting of the level's weather: the rain, the snow and the ash in every game, and what a
 * module adds, as aces adds its wind and its clouds. The level requests a value from its map list
 * entry, else its worldspawn, which a scenario sets as it is overlaid on it, else the built-in, and
 * keeps it as `requested`, so that the cvar, which overrides it unless it is "default", can be
 * resolved again as it changes.
 */
typedef struct {
  const char *name;
  const char *key;
  const char *help;
  float builtin;
  Cvar *cvar;
  float requested;
  float value;
} GameWeatherSetting;

/**
 * @brief Adds the setting's cvar, "default", which defers to the level.
 */
void G_InitWeatherSetting(GameWeatherSetting *setting);

/**
 * @brief Resolves the setting for the level being configured: the cvar's, unless it is "default",
 * else the level's, else the built-in.
 */
void G_ConfigureWeatherSetting(GameWeatherSetting *setting);

/**
 * @brief Resolves the setting again if its cvar has changed.
 * @return True if it has.
 */
bool G_CheckWeatherSetting(GameWeatherSetting *setting);

/**
 * @return The precipitation in effect, which `CS_PRECIPITATION` publishes, and through which the
 * clients, and a module's bots, see no farther than its visibility.
 */
const WeatherPrecipitation *G_Precipitation(void);

/**
 * @return The time of day in effect, which `CS_SUN` publishes, from which the sun and the moon are
 * placed at every moment of the level; or `NULL` if the level has none.
 */
const WeatherSun *G_Sun(void);

/**
 * @brief Adds the weather's cvars, and installs it over the hooks it needs, once per module image.
 */
void G_Weather_Init(void);

#endif
