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

#include <ObjectivelyMVC/ViewController.h>

/**
 * @file
 * @brief The head tracking box, which a tab of controls takes into one of its columns.
 */

typedef struct HeadTrackingViewController HeadTrackingViewController;
typedef struct HeadTrackingViewControllerInterface HeadTrackingViewControllerInterface;

/**
 * @brief The HeadTrackingViewController type.
 * @details Holds the one Box of head tracking controls that every game module's tab shares: the
 * enable checkbox, and a slider and an Invert checkbox for each of the six scalars.
 * @extends ViewController
 */
struct HeadTrackingViewController {

  /**
   * @brief The superclass.
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @protected
   */
  HeadTrackingViewControllerInterface *interface[0];
};

/**
 * @brief The HeadTrackingViewController interface.
 */
struct HeadTrackingViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;

  /**
   * @fn void HeadTrackingViewController::addToColumn(HeadTrackingViewController *self, View *column)
   * @brief Moves the head tracking Box out of this controller's view, and into the column of a tab.
   * @param column The column, which stacks its boxes.
   * @memberof HeadTrackingViewController
   */
  void (*addToColumn)(HeadTrackingViewController *self, View *column);
};

/**
 * @fn Class *HeadTrackingViewController::_HeadTrackingViewController(void)
 * @brief The HeadTrackingViewController archetype.
 * @return The HeadTrackingViewController Class.
 * @memberof HeadTrackingViewController
 */
CGAME_EXPORT Class *_HeadTrackingViewController(void);
