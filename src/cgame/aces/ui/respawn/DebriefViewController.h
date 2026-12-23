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

#include "cg_aces.h"

#include "AcesScoreboardView.h"

/**
 * @file
 * @brief The debrief: what the flight that the pilot has finished did, and the scoreboard, which they see
 * before the respawn menu, where they choose their next aircraft.
 */

typedef struct DebriefViewController DebriefViewController;
typedef struct DebriefViewControllerInterface DebriefViewControllerInterface;

/**
 * @brief The DebriefViewController type.
 * @extends ViewController
 */
struct DebriefViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  DebriefViewControllerInterface *interface[0];

  /**
   * @brief Where the flight ended.
   */
  Label *result;

  /**
   * @brief The aircraft that was flown, and how long it was aloft.
   */
  Label *flight;

  /**
   * @brief What the flight scored.
   */
  Label *points, *objectives, *kills, *assists;

  /**
   * @brief Leaves the debrief for the respawn menu.
   */
  Button *proceed;

  /**
   * @brief The scores of the match so far.
   */
  AcesScoreboardView *scoreboard;
};

/**
 * @brief The DebriefViewController interface.
 */
struct DebriefViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;

  /**
   * @fn void DebriefViewController::setDebrief(DebriefViewController *self, const CGameDebrief *debrief)
   * @brief Shows what the flight did.
   * @param self The DebriefViewController.
   * @param debrief The flight.
   * @memberof DebriefViewController
   */
  void (*setDebrief)(DebriefViewController *self, const CGameDebrief *debrief);

  /**
   * @fn void DebriefViewController::update(DebriefViewController *self)
   * @brief Updates the scoreboard, each frame the debrief is up.
   * @param self The DebriefViewController.
   * @memberof DebriefViewController
   */
  void (*update)(DebriefViewController *self);
};

/**
 * @fn Class *DebriefViewController::_DebriefViewController(void)
 * @brief The DebriefViewController archetype.
 * @return The DebriefViewController Class.
 * @memberof DebriefViewController
 */
CGAME_EXPORT Class *_DebriefViewController(void);
