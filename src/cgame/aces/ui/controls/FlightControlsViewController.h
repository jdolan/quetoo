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

/**
 * @file
 * @brief The aces Controls ViewController.
 */

typedef struct FlightControlsViewController FlightControlsViewController;
typedef struct FlightControlsViewControllerInterface FlightControlsViewControllerInterface;

/**
 * @brief The FlightControlsViewController type.
 * @details Takes the place of the common ControlsViewController in aces, whose movement, weapon and
 * crosshair controls mean nothing to a pilot.
 * @extends ViewController
 */
struct FlightControlsViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  FlightControlsViewControllerInterface *interface[0];

  /**
   * @brief TabView to contain tabs.
   */
  TabViewController *tabViewController;
};

/**
 * @brief The FlightControlsViewController interface.
 */
struct FlightControlsViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;
};

/**
 * @fn Class *FlightControlsViewController::_FlightControlsViewController(void)
 * @brief The FlightControlsViewController archetype.
 * @return The FlightControlsViewController Class.
 * @memberof FlightControlsViewController
 */
CGAME_EXPORT Class *_FlightControlsViewController(void);
