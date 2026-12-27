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
 * @brief The brightness of the moon's disc in the night sky, enough that it blooms a little; and in the
 * day's, which it is pale against.
 */
#define CG_MOON_DISC .9f
#define CG_MOON_DISC_DAY .3f

/**
 * @brief The brightness of the halo about a full moon in the night sky, as a multiple of its disc's:
 * the air scatters its light about it, a glow that fades over some degrees, and less for a crescent,
 * whose light is less. By day it has none.
 */
#define CG_MOON_HALO .5f

/**
 * @brief The light of a full moon high in the sky, as a share of the sun's at noon, with which it lights
 * the world through the level's `light_sun` once the sun has set: far more than the real moon's, which
 * the eye adapts to, as a screen's player cannot.
 */
#define CG_MOON_LIGHT .4f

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
 * @brief The moon as the time of day places it this frame.
 */
typedef struct {

  /**
   * @brief True if the moon is in the sky: if the sun shines, and the moon has risen.
   */
  bool shines;

  /**
   * @brief The direction toward the moon, in the world, and its elevation, in degrees.
   */
  Vec3 direction;
  float elevation;

  /**
   * @brief Its age, in days since the new moon, and the share of its disc that the sun lights.
   */
  float age;
  float illumination;

  /**
   * @brief How much it lights the world, from 0 to 1, a full moon high in a clear sky, at night: none
   * by day, nor while it is down, and less as it is waning or waxing, low, or under an overcast; and
   * the color of its light, cool, and reddened low in the sky as the sun's is.
   */
  float light;
  Vec3 color;
} CGameMoon;

/**
 * @brief Takes the time of day from `CS_SUN`, from which the sun is placed at every moment of the
 * level, as the server places it, or none, and the sun stands where the map aims it.
 */
void Cg_ParseSun(void);

/**
 * @brief The light of a clear summer's day at an hour of it, for a view that no level lights: the direction toward
 * the sun, or by night the moon; the color and the strength of its light, from 0 to 1, a high sun's; and the tints
 * of the ambient light, of the sky, and of the sky's glow about the sun.
 */
typedef struct {
  Vec3 direction, color;
  float intensity;
  Vec3 ambient, sky, glow;
} CGameDaylight;

/**
 * @return The light of a clear summer's day at the hour, from 0 to 24.
 */
CGameDaylight Cg_ClearDaylight(float hours);

/**
 * @return The sun this frame.
 */
const CGameSun *Cg_Sun(void);

/**
 * @return The moon this frame.
 */
const CGameMoon *Cg_Moon(void);

/**
 * @return How dark it is this frame, from 0, by day, to 1, the dead of night, by the sun's elevation:
 * none while the sun is up, half of it at about 6 degrees below the horizon, and all of it by 12.
 */
float Cg_Darkness(void);

/**
 * @return The light of the sky this frame, as a tint of the day's: by the sun's elevation, and the moon
 * at night; white without a time of day. It is a sky of one cubemap's tint, which a family of skies
 * leaves to its layers' own colors, and lights what the sky alone lights, as a cloud's underside.
 */
Vec3 Cg_SkyLight(void);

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

/**
 * @return How hard it rains at the eye, from 0, not at all, to 1, a downpour: none above what it falls from, nor
 * beneath a roof.
 */
float Cg_RainAtEye(void);

#endif
