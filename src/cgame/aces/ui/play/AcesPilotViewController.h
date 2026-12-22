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

#include "PlayerSetupViewController.h"

/**
 * @file
 * @brief The aces Pilot ViewController.
 */

typedef struct AcesPilotViewController AcesPilotViewController;
typedef struct AcesPilotViewControllerInterface AcesPilotViewControllerInterface;

/**
 * @brief The AcesPilotViewController type.
 * @details Quetoo's Player tab, fitted to a pilot. A pilot has no helmet, shirt or pants to color yet,
 * nor a weapon to hold in either hand: they are their name, their figure, and the color of the
 * flares they fire. The model and the skin show only where there is more than one to choose.
 * @extends PlayerSetupViewController
 */
struct AcesPilotViewController {

  /**
   * @brief The superclass.
   * @private
   */
  PlayerSetupViewController playerSetupViewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesPilotViewControllerInterface *interface[0];
};

/**
 * @brief The AcesPilotViewController interface.
 */
struct AcesPilotViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  PlayerSetupViewControllerInterface playerSetupViewControllerInterface;
};

/**
 * @fn Class *AcesPilotViewController::_AcesPilotViewController(void)
 * @brief The AcesPilotViewController archetype.
 * @return The AcesPilotViewController Class.
 * @memberof AcesPilotViewController
 */
CGAME_EXPORT Class *_AcesPilotViewController(void);
