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

#include "JoinServerViewController.h"

/**
 * @file
 * @brief The aces Join ViewController.
 */

typedef struct AcesJoinViewController AcesJoinViewController;
typedef struct AcesJoinViewControllerInterface AcesJoinViewControllerInterface;

/**
 * @brief The AcesJoinViewController type.
 * @details Quetoo's server browser, fitted to aces: each server by its scenario and its pilots. Every
 * aces server plays team deathmatch, in aircraft, so its game, its gameplay and its movement go.
 * @extends JoinServerViewController
 */
struct AcesJoinViewController {

  /**
   * @brief The superclass.
   * @private
   */
  JoinServerViewController joinServerViewController;

  /**
   * @brief The interface type.
   * @private
   */
  AcesJoinViewControllerInterface *interface[0];
};

/**
 * @brief The AcesJoinViewController interface.
 */
struct AcesJoinViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  JoinServerViewControllerInterface joinServerViewControllerInterface;
};

/**
 * @fn Class *AcesJoinViewController::_AcesJoinViewController(void)
 * @brief The AcesJoinViewController archetype.
 * @return The AcesJoinViewController Class.
 * @memberof AcesJoinViewController
 */
CGAME_EXPORT Class *_AcesJoinViewController(void);
