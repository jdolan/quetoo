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

#include "cg_types.h"
#include "bg_weather.h"

#if defined(__CG_LOCAL_H__)

/**
 * @brief The brightness of the sun's disc in the sky, at noon: well beyond white, so that it blooms.
 */
#define CG_SUN_DISC 10.f

/**
 * @brief The sun as the time of day places it this frame.
 */
typedef struct {

  /**
   * @brief True if the sun shines: if the level has a `light_sun`, and a time of day, which turns it.
   */
  bool shines;

  /**
   * @brief The direction toward the sun, in the world, and its elevation, in degrees.
   */
  Vec3 direction;
  float elevation;

  /**
   * @brief How much of each of red, green and blue of the sun's light reaches the ground, through the
   * air it comes through, and how much of it lights the world, which none does once the sun is down,
   * and little under an overcast.
   */
  Vec3 transmission;
  float light;
} CGameSun;

/**
 * @brief Takes the time of day from `CS_SUN`, from which the sun is placed at every moment of the
 * level, as the server places it, or none, and the sun stands where the map aims it.
 */
void Cg_ParseSun(void);

/**
 * @return The sun this frame.
 */
const CGameSun *Cg_Sun(void);

/**
 * @brief Takes the precipitation from `CS_PRECIPITATION`: how hard it rains and snows, and how
 * thickly ash falls.
 */
void Cg_ParsePrecipitation(void);

/**
 * @return The precipitation, `CS_PRECIPITATION`.
 */
const WeatherPrecipitation *Cg_Precipitation(void);

/**
 * @return How overcast the precipitation makes the sky this frame, from 0 to 1: none above the
 * height it falls from.
 */
float Cg_Overcast(void);

/**
 * @brief Takes the weather from the config strings, as the level's media load.
 */
void Cg_LoadWeather(void);

/**
 * @brief Thickens and grays the fog to the visibility through the precipitation, and overcasts the
 * sky; and places the sun for the time of day, and colors the light, the sky and the fog by it; once
 * the view is prepared, before the scene is populated.
 */
void Cg_UpdateWeather(void);

/**
 * @brief Turns the level's sun to where the time of day places it, and adds the rain, the snow and
 * the ash about the eye, and their sounds.
 */
void Cg_AddWeather(void);

#endif
