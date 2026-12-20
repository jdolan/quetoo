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

#include <ObjectivelyMVC/ViewController.h>
#include <ObjectivelyMVC/NavigationViewController.h>

#include "DialogViewController.h"
#include "MainView.h"

/**
 * @file
 *
 * @brief The MainViewController.
 */

typedef struct MainViewController MainViewController;
typedef struct MainViewControllerInterface MainViewControllerInterface;

/**
 * @brief The MainViewController type.
 * @extends ViewController
 * @ingroup ViewControllers
 */
struct MainViewController {

  /**
   * @brief The superclass.
   * @private
   */
  ViewController viewController;

  /**
   * @brief The interface type.
   * @private
   */
  MainViewControllerInterface *interface[0];

  /**
   * @brief The MainView.
   */
  MainView *mainView;

  /**
   * @brief The NavigationViewController.
   */
  NavigationViewController *navigationViewController;

};

/**
 * @brief The MainViewController interface.
 */
struct MainViewControllerInterface {

  /**
   * @brief The superclass interface.
   */
  ViewControllerInterface viewControllerInterface;

  /**
   * @fn MainViewController *MainViewController::init(MainViewController *self)
   * @brief Initializes this ViewController.
   * @return The initialized MainViewController, or `NULL` on error.
   * @memberof MainViewController
   */
  MainViewController *(*init)(MainViewController *self);

  /**
   * @fn void MainViewController::confirmDisconnect(MainViewController *self)
   * @brief Asks whether to leave the game, and leaves it if the player says yes.
   * @param self The MainViewController.
   * @memberof MainViewController
   */
  void (*confirmDisconnect)(MainViewController *self);

  /**
   * @fn void MainViewController::confirmQuit(MainViewController *self)
   * @brief Asks whether to quit, and quits if the player says yes.
   * @param self The MainViewController.
   * @memberof MainViewController
   */
  void (*confirmQuit)(MainViewController *self);

  /**
   * @fn void MainViewController::loadMenus(MainViewController *self)
   * @brief Adds the buttons of the primary and secondary menus, as the view loads.
   * @param self The MainViewController.
   * @remarks Quetoo's menu by default. A game whose menus differ subclasses MainViewController and
   * builds its own here, with `primaryButton` and `secondaryButton`.
   * @memberof MainViewController
   */
  void (*loadMenus)(MainViewController *self);

  /**
   * @fn void MainViewController::navigateToViewController(MainViewController *self, Class *clazz)
   * @brief Navigates to an instance of the ViewController `clazz`.
   * @param self The MainViewController.
   * @param clazz The ViewController Class.
   * @memberof MainViewController
   */
  void (*navigateToViewController)(MainViewController *self, Class *clazz);

  /**
   * @fn void MainViewController::presentDialog(MainViewController *self, const Dialog *dialog)
   * @brief Presents `dialog`, unless one is already showing.
   * @param self The MainViewController.
   * @param dialog The Dialog. Its strings MUST outlive the dialog.
   * @remarks A dialog asks a question, and a second copy of the question does not make it a
   * better one.
   * @memberof MainViewController
   */
  void (*presentDialog)(MainViewController *self, const Dialog *dialog);

  /**
   * @fn Button *MainViewController::primaryButton(const MainViewController *self, const char *title, const ButtonDelegate *delegate)
   * @brief Adds a Button to the primary menu.
   * @param self The MainViewController.
   * @param title The title text.
   * @param delegate The ButtonDelegate.
   * @return The Button, which the menu retains.
   * @memberof MainViewController
   */
  Button *(*primaryButton)(MainViewController *self, const char *title, const ButtonDelegate *delegate);

  /**
   * @fn Button *MainViewController::secondaryButton(const MainViewController *self, const char *title, const ButtonDelegate *delegate)
   * @brief Adds a Button to the secondary menu.
   * @param self The MainViewController.
   * @param title The title text.
   * @param delegate The ButtonDelegate.
   * @return The Button, which the menu retains.
   * @memberof MainViewController
   */
  Button *(*secondaryButton)(MainViewController *self, const char *title, const ButtonDelegate *delegate);

  /**
   * @fn void MainViewController::showTeams(MainViewController *self)
   * @brief Shows the view controller in which a player joins the game, unless one of its kind
   * already shows.
   * @param self The MainViewController.
   * @memberof MainViewController
   */
  void (*showTeams)(MainViewController *self);

  /**
   * @fn void MainViewController::showViewController(MainViewController *self, ViewController *viewController)
   * @brief Shows `viewController` between the menus, in place of what they showed.
   * @param self The MainViewController.
   * @param viewController The ViewController, which the menu retains while it shows it.
   * @remarks For a ViewController that its owner keeps from one showing to the next, where
   * `navigateToViewController` makes a new one each time.
   * @memberof MainViewController
   */
  void (*showViewController)(MainViewController *self, ViewController *viewController);

  /**
   * @fn ViewController *MainViewController::teamsViewController(MainViewController *self)
   * @brief The view controller in which a player joins the game: the Teams button shows it, and the
   * menu shows it to a player of no team in team play.
   * @param self The MainViewController.
   * @return A reference, which the caller releases. A subclass may keep its own and return it
   * retained, so that it is the same from one showing to the next.
   * @remarks A new TeamsViewController by default.
   * @memberof MainViewController
   */
  ViewController *(*teamsViewController)(MainViewController *self);
};

/**
 * @fn Class *MainViewController::_MainViewController(void)
 * @brief The MainViewController archetype.
 * @return The MainViewController Class.
 * @memberof MainViewController
 */
CGAME_EXPORT Class *_MainViewController(void);
