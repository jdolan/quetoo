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
#include "ChartView.h"

/**
 * @file
 * @brief The respawn menu: a pilot joining, or dead, chooses on the chart where to spawn, which in team
 * play chooses their team, and then their aircraft, its livery and its loadout.
 */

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
   * @brief The chart, on which the pilot chooses where to spawn.
   */
  ChartView *chart;

  /**
   * @brief The title of the level: its scenario's, or else its map's.
   */
  Label *level;

  /**
   * @brief The scenario's brief: what the level is for, and how to win it. Empty where it has none.
   */
  Label *brief;

  /**
   * @brief The title of the place the pilot has chosen to spawn at.
   */
  Label *place;

  /**
   * @brief The countdown to the respawn, or what the pilot is waiting for.
   */
  Label *status;

  /**
   * @brief The aircraft the pilot's team flew, whose liveries the pilot is offered.
   */
  Select *aircraft;

  /**
   * @brief The livery of the aircraft, which sets their `aircraft`, as `<aircraft>/<livery>`.
   */
  Select *livery;

  /**
   * @brief The share of the tank to spawn with, which sets their `fuel`.
   */
  ButtonSelect *fuel;

  /**
   * @brief The bomb load to spawn with, of those the aircraft carries, which sets their `bombLoad`.
   * Its row is disabled for an aircraft that carries none.
   */
  Select *bombs;

  /**
   * @brief The turning preview of the aircraft selected.
   */
  AircraftModelView *preview;

  /**
   * @brief Leaves the pilot's team to watch, hidden while they already do.
   */
  Button *spectate;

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

  /**
   * @fn bool RespawnViewController::fly(RespawnViewController *self)
   * @brief Asks the server to spawn the pilot where, and in what, they have chosen, as soon as their
   * delay allows. The menu closes when they do.
   * @param self The RespawnViewController.
   * @return True if they asked: they have chosen where, and do not fly already.
   */
  bool (*fly)(RespawnViewController *self);
};

/**
 * @fn Class *RespawnViewController::_RespawnViewController(void)
 * @brief The RespawnViewController archetype.
 * @return The RespawnViewController Class.
 * @memberof RespawnViewController
 */
CGAME_EXPORT Class *_RespawnViewController(void);
