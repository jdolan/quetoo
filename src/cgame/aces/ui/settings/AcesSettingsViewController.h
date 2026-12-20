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

#include "SettingsViewController.h"

/**
 * @file
 * @brief The aces Settings ViewController.
 */

typedef struct AcesSettingsViewController AcesSettingsViewController;
typedef struct AcesSettingsViewControllerInterface AcesSettingsViewControllerInterface;

/**
 * @brief The AcesSettingsViewController type.
 * @details Quetoo's Graphics and Sound tabs, with the Graphics tab fitted to a pilot. The field of
 * view leaves it for Controls › View, beside the zoom that it works with, so that its View box is
 * the picture. The other pilots' liveries join its quality, and the grass and the trees take a box
 * of their own, beneath its lighting and effects.
 * @extends SettingsViewController
 */
struct AcesSettingsViewController {

  /**
   * @brief The superclass.
   * @private
   */
  SettingsViewController settingsViewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesSettingsViewControllerInterface *interface[0];
};

/**
 * @brief The AcesSettingsViewController interface.
 */
struct AcesSettingsViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  SettingsViewControllerInterface settingsViewControllerInterface;
};

/**
 * @fn Class *AcesSettingsViewController::_AcesSettingsViewController(void)
 * @brief The AcesSettingsViewController archetype.
 * @return The AcesSettingsViewController Class.
 * @memberof AcesSettingsViewController
 */
CGAME_EXPORT Class *_AcesSettingsViewController(void);
