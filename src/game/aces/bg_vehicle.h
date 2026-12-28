/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or(at your option) any later version.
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

#include "bg_aircraft.h"

/**
 * @file
 * @brief The ground vehicles, trains and vessels of a level: each a type, `models/vehicles/<name>/vehicle.json`,
 * which the `vehicle` key of a `func_vehicle`, a `func_train` or a `func_vessel` names.
 */

/**
 * @brief The most types that a level loads.
 */
#define PM_MAX_VEHICLE_TYPES 32

/**
 * @brief What a type stands on, which is the class of entity that it may be: a road for a `func_vehicle`, a rail
 * for a `func_train` and the water for a `func_vessel`.
 */
typedef enum {
  PM_VEHICLE_ROAD,
  PM_VEHICLE_RAIL,
  PM_VEHICLE_WATER,
} PMoveVehicleKind;

/**
 * @brief Who used a type, by the bit of the team's id, the Entente's `TEAM_RED` and the Central Powers' `TEAM_BLUE`,
 * and one that no team did: a civilian's.
 */
#define PM_VEHICLE_CIVILIAN (1 << 2)

/**
 * @brief A type of vehicle, train car or vessel, as its `vehicle.json` describes it.
 */
typedef struct {
  /**
   * @brief Its directory's name, which names its model, `models/vehicles/<name>/<name>.obj`, too.
   */
  char name[MAX_QPATH];

  /**
   * @brief What it is called in the news.
   */
  char title[MAX_QPATH];

  PMoveVehicleKind kind;

  /**
   * @brief The years that it served, its first and its last, which a scenario's date is held to.
   */
  int32_t from, until;

  /**
   * @brief Who used it, by `1 << team` and `PM_VEHICLE_CIVILIAN`.
   */
  uint32_t teams;

  /**
   * @brief The damage that destroys it, and the points that destroying one of a team's scores.
   */
  int32_t health, points;

  /**
   * @brief Its box about its origin as it faces east, which shots and blasts meet it by.
   */
  Box3 bounds;

  /**
   * @brief The distance between its axles, and between its wheels, in metres: the ground it stands on is read at
   * each wheel. Zero for a vessel.
   */
  float wheelbase, track;

  /**
   * @brief Its length, bumper to bumper, in metres, which sets the gap to the one before it in a convoy.
   */
  float length;

  /**
   * @brief How fast it drives on its way, in metres a second.
   */
  float speed;
} PMoveVehicle;

/**
 * @brief Loads the type of that name, once a level: the files' `models/vehicles/<name>/vehicle.json`.
 * @return The type, or `NULL`, which `files->Warn` has told of.
 */
const PMoveVehicle *Pm_LoadVehicle(const char *name, const PMoveFiles *files);

/**
 * @brief Forgets the loaded types, as a level's are not the next's.
 */
void Pm_ClearVehicles(void);

/**
 * @return True if the team, a `TEAM_*` or `TEAM_NONE` for none, used the type.
 */
bool Pm_VehicleServes(const PMoveVehicle *v, int32_t team);

/**
 * @return The path of the type's model.
 */
const char *Pm_VehicleModel(const PMoveVehicle *v);
