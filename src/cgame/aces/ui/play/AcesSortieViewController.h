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

#include <ObjectivelyMVC.h>

#include "cg_aces_menu.h"

/**
 * @file
 * @brief The aces Sortie ViewController.
 */

typedef struct AcesSortieViewController AcesSortieViewController;
typedef struct AcesSortieViewControllerInterface AcesSortieViewControllerInterface;

/**
 * @brief The aerodromes that a map's sortie may have.
 */
#define SORTIE_MAX_AERODROMES 32

/**
 * @brief The flights that the Sortie tab asks for, which are all that a scenario takes, `CGAME_SCENARIO_MAX_FLIGHTS`:
 * A to D of the player's team, then A to D of the enemy's, each for one of an aerodrome of a team's four. A flight is a
 * count, an aircraft and an aerodrome, and all are optional but the player's own, which includes the player.
 */
#define SORTIE_FLIGHTS_PER_TEAM (CGAME_SCENARIO_MAX_FLIGHTS / 2)

/**
 * @brief The AcesSortieViewController type.
 * @details aces's Sortie tab: a map, its season, time and weather, the team that the player flies for, the flights
 * of each team, and the guns that the map has. It plays as a practice game, which can be paused: it copies the map's
 * the map's scenario to the write directory, rewritten to honour the choices, and starts the map with it.
 * @extends ViewController
 */
struct AcesSortieViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesSortieViewControllerInterface *interface[0];

  /**
   * @brief The map, the team that the player flies for, and the season, the time, the weather and the realism.
   */
  Select *map, *team, *season, *time, *weather, *realism;

  /**
   * @brief What the sortie includes.
   */
  ToggleSwitch *balloons, *artillery, *flak, *nests, *vehicles, *trains, *vessels;

  /**
   * @brief The flights: Flights A to D of the player's team, then of the enemy's.
   */
  struct {
    TextView *count;
    Select *aircraft, *aerodrome;
  } flights[CGAME_SCENARIO_MAX_FLIGHTS];

  /**
   * @brief The Fly Now button.
   */
  Button *fly;

  /**
   * @brief The names of the maps that the map Select offers, which its options' values borrow.
   */
  PointerArray *maps;

  /**
   * @brief The chosen map's scenario, `scenarios/<map>/<CGAME_SCENARIO_TEMPLATE>.ent`, a List of `Entity *`, and its
   * aerodromes.
   */
  List *entities;
  CGameScenarioAerodrome aerodromes[SORTIE_MAX_AERODROMES];
  size_t numAerodromes;

  /**
   * @brief True while the tab fills its own Selects, whose choices are not the player's.
   */
  bool filling;
};

/**
 * @brief The AcesSortieViewController interface.
 */
struct AcesSortieViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;
};

/**
 * @fn Class *AcesSortieViewController::_AcesSortieViewController(void)
 * @brief The AcesSortieViewController archetype.
 * @return The AcesSortieViewController Class.
 * @memberof AcesSortieViewController
 */
CGAME_EXPORT Class *_AcesSortieViewController(void);
