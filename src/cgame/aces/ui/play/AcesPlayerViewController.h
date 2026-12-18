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
 * @brief The aces Player ViewController.
 */

typedef struct AcesPlayerViewController AcesPlayerViewController;
typedef struct AcesPlayerViewControllerInterface AcesPlayerViewControllerInterface;

/**
 * @brief The AcesPlayerViewController type.
 * @details Takes the place of the common PlayerSetupViewController in aces, whose player models,
 * skins and colors mean nothing to a pilot, who is drawn as the aircraft they fly. A pilot has a
 * name, and the color of the flare that they fire.
 * @extends ViewController
 */
struct AcesPlayerViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesPlayerViewControllerInterface *interface[0];

  /**
   * @brief The pilot's name.
   */
  TextView *name;

  /**
   * @brief The HueColorPicker for the color of the pilot's flare.
   */
  HueColorPicker *flareColorPicker;
};

/**
 * @brief The AcesPlayerViewController interface.
 */
struct AcesPlayerViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;
};

/**
 * @fn Class *AcesPlayerViewController::_AcesPlayerViewController(void)
 * @brief The AcesPlayerViewController archetype.
 * @return The AcesPlayerViewController Class.
 * @memberof AcesPlayerViewController
 */
CGAME_EXPORT Class *_AcesPlayerViewController(void);
