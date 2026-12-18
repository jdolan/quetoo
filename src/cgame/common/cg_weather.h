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
 * sky, once the view is prepared, before the scene is populated.
 */
void Cg_UpdateWeather(void);

/**
 * @brief Adds the rain, the snow and the ash about the eye, and their sounds.
 */
void Cg_AddWeather(void);

#endif
