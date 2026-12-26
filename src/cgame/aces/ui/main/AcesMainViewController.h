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

#include "MainViewController.h"

/**
 * @file
 * @brief The aces main menu.
 */

typedef struct AcesMainViewController AcesMainViewController;
typedef struct AcesMainViewControllerInterface AcesMainViewControllerInterface;

/**
 * @brief The AcesMainViewController type.
 * @details aces's own main menu, which `Cg_MainViewController` returns in place of Quetoo's: Home,
 * Fly, Controls, Settings and Quit, its own Controls, the respawn menu for its teams menu, and a
 * Finish Flight button. Quetoo's MainViewController keeps the navigation, the menu bars, the dialogs
 * and the drop.
 * @extends MainViewController
 */
struct AcesMainViewController {

  /**
   * @brief The superclass.
   * @private
   */
  MainViewController mainViewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesMainViewControllerInterface *interface[0];

  /**
   * @brief The secondary menu's Finish Flight button, which reads Fly while the pilot chooses where
   * to fly. The menu retains it.
   */
  Button *fly;

  /**
   * @brief The secondary menu's Disconnect button, which a practice match has not. The menu retains it.
   */
  Button *disconnect;
};

/**
 * @brief The AcesMainViewController interface.
 */
struct AcesMainViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  MainViewControllerInterface mainViewControllerInterface;
};

/**
 * @fn Class *AcesMainViewController::_AcesMainViewController(void)
 * @brief The AcesMainViewController archetype.
 * @return The AcesMainViewController Class.
 * @memberof AcesMainViewController
 */
CGAME_EXPORT Class *_AcesMainViewController(void);
