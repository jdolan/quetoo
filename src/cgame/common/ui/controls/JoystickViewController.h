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

#include <ObjectivelyMVC/Button.h>
#include <ObjectivelyMVC/Label.h>
#include <ObjectivelyMVC/ViewController.h>

/**
 * @file
 * @brief The ViewController that binds the axes of joysticks and gamepads.
 */

typedef struct JoystickViewController JoystickViewController;
typedef struct JoystickViewControllerInterface JoystickViewControllerInterface;

/**
 * @brief The JoystickViewController type.
 * @extends ViewController
 */
struct JoystickViewController {

  /**
   * @brief The superclass.
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @protected
   */
  JoystickViewControllerInterface *interface[0];

  /**
   * @brief The rows of the connected devices' axes.
   */
  View *axes;

  /**
   * @brief Begins calibrating the axes, and ends it.
   */
  Button *calibrate;

  /**
   * @brief What to do to calibrate them.
   */
  Label *calibrationHint;

  /**
   * @brief True while the axes are calibrated.
   */
  bool calibrating;
};

/**
 * @brief The JoystickViewController interface.
 */
struct JoystickViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;
};

/**
 * @fn Class *JoystickViewController::_JoystickViewController(void)
 * @brief The JoystickViewController archetype.
 * @return The JoystickViewController Class.
 * @memberof JoystickViewController
 */
CGAME_EXPORT Class *_JoystickViewController(void);
