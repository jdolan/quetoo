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

#include <ObjectivelyMVC/Button.h>
#include <ObjectivelyMVC/Select.h>
#include <ObjectivelyMVC/Slider.h>
#include <ObjectivelyMVC/ViewController.h>

#include "AssetView.h"

/**
 * @file
 * @brief The viewer of `viewMaterial` and `viewModel`.
 */

typedef struct ViewerViewController ViewerViewController;
typedef struct ViewerViewControllerInterface ViewerViewControllerInterface;

/**
 * @brief The ViewerViewController type.
 * @details The asset fills the screen, and a panel at its right chooses it from those that the command's glob matches, and holds
 * what the game adds for it.
 * @extends ViewController
 */
struct ViewerViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  ViewerViewControllerInterface *interface[0];

  /**
   * @brief The asset, which is a ModelView or a MaterialView.
   */
  AssetView *assetView;

  /**
   * @brief The names of the assets, each of `MAX_QPATH`, and the Select that offers them.
   */
  Vector *names;
  Select *asset;

  /**
   * @brief The names of the skins of the model shown, which are those of the `.skin` files beside it, each of `MAX_QPATH`, and the Select
   * that offers them, after the default.
   */
  Vector *skins;
  Select *skin;

  /**
   * @brief The time of day, for a model.
   */
  Slider *time;

  /**
   * @brief What the game adds for the model shown, by `Cg_PrepareModelView`.
   */
  View *controls;

  /**
   * @brief Reads the materials again; looks at the whole asset again; turns a model of itself again; and closes the viewer.
   */
  Button *reload, *reset, *turn, *close;

  /**
   * @brief The batch's list, or `NULL` if none runs, its next line, the folder that its pictures are written to, and the path of the
   * picture that is drawn, and next to be written.
   * @private
   */
  char *list, *line;
  char folder[MAX_QPATH], picture[MAX_QPATH];

  /**
   * @brief The frames drawn before the first picture, for the window to settle; the pictures written; when the batch began; and
   * whether the game quits at its end.
   * @private
   */
  int32_t frames, pictures;
  uint32_t time0;
  bool quit;
};

/**
 * @brief The ViewerViewController interface.
 */
struct ViewerViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;

  /**
   * @fn ViewerViewController *ViewerViewController::initWithModels(ViewerViewController *self, bool models)
   * @brief Initializes this viewer, of models, or of materials.
   * @memberof ViewerViewController
   */
  ViewerViewController *(*initWithModels)(ViewerViewController *self, bool models);

  /**
   * @fn void ViewerViewController::setAssets(ViewerViewController *self, Vector *names)
   * @brief Offers the assets of the names, each of `MAX_QPATH`, and shows the first.
   * @memberof ViewerViewController
   */
  void (*setAssets)(ViewerViewController *self, Vector *names);

  /**
   * @fn bool ViewerViewController::batch(ViewerViewController *self, const char *list, const char *folder, bool quit)
   * @brief Writes a picture of each asset that a file lists, a line each: its name, and, if they are given, its yaw, and the camera's
   * pitch and zoom, and for a material its light's yaw and pitch.
   * @param list A file of the game's, or any other, by its full path.
   * @param folder The folder in the write directory to write them to.
   * @param quit True to quit the game at its end.
   * @return False if the list does not load.
   * @memberof ViewerViewController
   */
  bool (*batch)(ViewerViewController *self, const char *list, const char *folder, bool quit);
};

/**
 * @fn Class *ViewerViewController::_ViewerViewController(void)
 * @brief The ViewerViewController archetype.
 * @return The ViewerViewController Class.
 * @memberof ViewerViewController
 */
CGAME_EXPORT Class *_ViewerViewController(void);
