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
 * @brief The measures that the player reads, in metric or in imperial units. The game's own are metric
 * throughout, and only what is shown is converted. These use nothing of the client game's, so that
 * `check_aces` links them.
 */

/**
 * @brief The units that `cg_units` picks.
 */
typedef enum {
  /**
   * @brief Those of the nation that built the aircraft: imperial for Britain and the United States.
   */
  CG_UNITS_AIRCRAFT,

  CG_UNITS_METRIC,
  CG_UNITS_IMPERIAL
} CGameUnits;

/**
 * @return The speed, given in metres per second: in kilometres an hour, or miles an hour.
 */
const char *Cg_SpeedText(float speed, bool imperial);

/**
 * @return The height, given in metres: in metres, or feet.
 */
const char *Cg_HeightText(float height, bool imperial);

/**
 * @return The distance, given in metres: in metres and, from one, in kilometres; or in yards and, from
 * half of one, in miles.
 */
const char *Cg_DistanceText(float distance, bool imperial);

/**
 * @return The fuel, given in litres: in litres, or imperial gallons.
 */
const char *Cg_FuelText(float fuel, bool imperial);

/**
 * @return The temperature, given in degrees Celsius: in those, or in degrees Fahrenheit.
 */
const char *Cg_TemperatureText(float temperature, bool imperial);
