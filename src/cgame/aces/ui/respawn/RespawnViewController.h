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
 * @brief The most places that the chart offers to spawn at.
 */
#define CG_MAX_SPAWN_PLACES 32

/**
 * @brief A place that a pilot may choose to spawn at, in team play: an aerodrome, or a group of the air
 * starts, the spawn points of a side's that stand on no field, which the chart offers on the menu.
 */
typedef struct {

  /**
   * @brief The `spawn` setting that chooses it: the aerodrome's name, or for a group of air starts,
   * `air <x> <y>`, its middle, about which the server finds its spawn points.
   */
  char spawn[MAX_QPATH];

  /**
   * @brief What the chart labels it, and what the menu titles it once it is chosen.
   */
  char name[MAX_QPATH];
  char title[MAX_QPATH];

  /**
   * @brief Its middle, in the world.
   */
  Vec3 center;

  /**
   * @brief The team whose place it is.
   */
  int32_t team;

  /**
   * @brief True for a group of air starts, false for an aerodrome.
   */
  bool air;
} CGameSpawnPlace;

/**
 * @return The places of the level that a pilot may choose to spawn at, and their count, which are
 * found once for each level.
 */
const CGameSpawnPlace *Cg_SpawnPlaces(int32_t *count);

/**
 * @return The place the pilot has chosen to spawn at, by their `spawn` setting, if it is one of the
 * side their `team` setting names, or `NULL`.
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
   * @brief The `team` setting that the aircraft were last offered for, which offers them anew as it
   * changes, as the pilot chooses a place of the other side's.
   */
  char offeredTeam[MAX_QPATH];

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
