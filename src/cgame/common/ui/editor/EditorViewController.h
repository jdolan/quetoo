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

#include "EntityViewController.h"
#include "MaterialViewController.h"
#include "StageViewController.h"

#include <ObjectivelyMVC.h>

/**
 * @file
 * @brief The EditorViewController.
 */

typedef struct EditorViewController EditorViewController;
typedef struct EditorViewControllerInterface EditorViewControllerInterface;

/**
 * @brief The EditorViewController type.
 * @extends ViewController
 * @ingroup
 */
struct EditorViewController {

  /**
   * @brief The superclass.
   */
  ViewController viewController;

  /**
   * @brief The interface type. @private
   */
  EditorViewControllerInterface *interface[0];

  /**
   * @brief TabViewController containing the editor tabs.
   */
  TabViewController *tabViewController;

  /**
   * @brief The EntityViewController.
   */
  EntityViewController *entityViewController;

  /**
   * @brief The MaterialViewController.
   */
  MaterialViewController *materialViewController;

  /**
   * @brief The StageViewController.
   */
  StageViewController *stageViewController;

  /**
   * @brief The Save button.
   */
  Button *save;

  /**
   * @brief The parts of a scenario that the level's map has, files of `scenarios/<map>/` that begin with an
   * underscore, to import into the scenario being edited.
   */
  Select *part;

  /**
   * @brief The Import button, which imports the part selected.
   */
  Button *import;
};

/**
 * @brief The EditorViewController interface.
 */
struct EditorViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;
};

/**
 * @fn Class *EditorViewController::_EditorViewController(void)
 * @brief The EditorViewController archetype.
 * @return The EditorViewController Class.
 * @memberof EditorViewController
 */
extern Class *_EditorViewController(void);
