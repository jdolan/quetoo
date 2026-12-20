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
 * @brief Settings ViewController.
 */

typedef struct SettingsViewController SettingsViewController;
typedef struct SettingsViewControllerInterface SettingsViewControllerInterface;

/**
 * @brief The SettingsViewController type.
 * @extends ViewController
 */
struct SettingsViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  SettingsViewControllerInterface *interface[0];

  /**
   * @brief The TabViewController holding the Graphics and Sound tabs.
   */
  TabViewController *tabViewController;

  /**
   * @brief The quality preset Select.
   */
  Select *quality;

  /**
   * @brief The bloom Slider.
   */
  Slider *bloom;

  /**
   * @brief Borrowed quality slider outlets: shadows, parallax, self-shadow, portals/reflections.
   */
  Slider *effects[4];

  Slider *shadowResolution;
  Slider *lightingDistance;

  /**
   * @brief The grass density Slider, whose values are `cg_grassDensity`.
   */
  Slider *grassDensity;

  /**
   * @brief The trees' density Slider, whose values are `cg_vegetationDensity`.
   */
  Slider *vegetationDensity;

  Slider *voiceThreshold;
};

/**
 * @brief The SettingsViewController interface.
 */
struct SettingsViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;
};

/**
 * @fn Class *SettingsViewController::_SettingsViewController(void)
 * @brief The SettingsViewController archetype.
 * @return The SettingsViewController Class.
 * @memberof SettingsViewController
 */
CGAME_EXPORT Class *_SettingsViewController(void);
