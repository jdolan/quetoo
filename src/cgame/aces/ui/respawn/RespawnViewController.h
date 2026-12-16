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

#include <ObjectivelyMVC.h>

#include "AircraftModelView.h"

/**
 * @file
 * @brief The respawn menu: a pilot joining, or dead, chooses on the chart where to spawn, which in team
 * play chooses their side, and then their aircraft, its livery and its loadout.
 */

/**
 * @brief A place that a pilot may choose to spawn at: an aerodrome, a field, or one aloft, where they
 * start in the air, as the server publishes it in `CS_AERODROMES`, and the chart offers it.
 */
typedef struct {

  /**
   * @brief Its name, which the chart labels it, and the `spawn` setting chooses it by.
   */
  char name[MAX_QPATH];

  /**
   * @brief What the menu titles it once it is chosen: its name, and for one aloft, its altitude.
   */
  char title[MAX_QPATH];

  /**
   * @brief The middle of its brush, in the world, which bounds its field, or its place aloft.
   */
  Vec3 center;

  /**
   * @brief The team whose place it is, or `TEAM_NONE` for one of no side's.
   */
  int32_t team;

  /**
   * @brief True for one aloft, false for a field.
   */
  bool air;

  /**
   * @brief The number of its spawn points: one with none is offered to no one.
   */
  int32_t spawns;

  /**
   * @brief The names of the aircraft it keeps, separated by spaces, or empty for all of its side's.
   */
  char aircraft[MAX_INFO_STRING_VALUE];
} CGameSpawnPlace;

/**
 * @return The level's aerodromes, which a pilot may choose to spawn at, and their count, as the server
 * publishes them; read again once they change, or the level does.
 */
const CGameSpawnPlace *Cg_SpawnPlaces(int32_t *count);

/**
 * @brief Reads the aerodromes again, as a configstring of theirs changes.
 */
void Cg_SpawnPlacesChanged(void);

/**
 * @return The place the pilot has chosen to spawn at, by their `spawn` setting, if it has spawn points
 * and is of the side their `team` setting names, or of none; or `NULL`.
 */
const CGameSpawnPlace *Cg_ChosenSpawnPlace(void);

/**
 * @brief Chooses to spawn at the place, by the `spawn` setting; and to fly for its side, by the `team`
 * setting, if that names another, which the server honours as it would any change of side.
 */
void Cg_ChooseSpawnPlace(const CGameSpawnPlace *place);

typedef struct RespawnViewController RespawnViewController;
typedef struct RespawnViewControllerInterface RespawnViewControllerInterface;

/**
 * @brief The RespawnViewController type.
 * @extends ViewController
 */
struct RespawnViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  RespawnViewControllerInterface *interface[0];

  /**
   * @brief The title of the place the pilot has chosen to spawn at.
   */
  Label *place;

  /**
   * @brief The countdown to the respawn, or what the pilot is waiting for.
   */
  Label *status;

  /**
   * @brief The aircraft the pilot's side flew, whose liveries the pilot is offered.
   */
  Select *aircraft;

  /**
   * @brief The livery of the aircraft, which sets their `skin`, as `<aircraft>/<livery>`.
   */
  Select *livery;

  /**
   * @brief The share of the tank to spawn with, which sets their `fuel`.
   */
  Select *fuel;

  /**
   * @brief The bombs to spawn with, up to what the aircraft carries, which sets their `bombs`. Its
   * row is hidden for an aircraft that carries none.
   */
  Select *bombs;

  /**
   * @brief The turning preview of the aircraft selected.
   */
  AircraftModelView *preview;

  /**
   * @brief The Spawn Button, which asks the server to respawn the pilot as soon as it may.
   */
  Button *spawn;

  /**
   * @brief The Menu Button, which leaves this for the main menu.
   */
  Button *menu;

  /**
   * @brief The `team` and `spawn` settings that the aircraft were last offered for, which offers them
   * anew as either changes, as the pilot chooses another place, which keeps its own aircraft.
   */
  char offeredTeam[MAX_QPATH];
  char offeredSpawn[MAX_QPATH];

  /**
   * @brief True once the pilot has asked to spawn.
   */
  bool requested;
};

/**
 * @brief The RespawnViewController interface.
 */
struct RespawnViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;

  /**
   * @fn void RespawnViewController::update(RespawnViewController *self)
   * @brief Updates the place chosen and the countdown, each frame the menu is up.
   * @memberof RespawnViewController
   */
  void (*update)(RespawnViewController *self);
};

/**
 * @fn Class *RespawnViewController::_RespawnViewController(void)
 * @brief The RespawnViewController archetype.
 * @return The RespawnViewController Class.
 * @memberof RespawnViewController
 */
CGAME_EXPORT Class *_RespawnViewController(void);
