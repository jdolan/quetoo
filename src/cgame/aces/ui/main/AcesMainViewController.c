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

#include "cg_aces.h"

#include "AcesFlyViewController.h"
#include "AcesMainViewController.h"
#include "AcesSettingsViewController.h"

#include "FlightControlsViewController.h"
#include "GamesViewController.h"
#include "HomeViewController.h"
#include "RespawnViewController.h"
#include "VoteViewController.h"

#define _Class _AcesMainViewController

#pragma mark - Delegates

/**
 * @brief ButtonDelegate for a page of the menu: navigates to the ViewController class it carries.
 */
static void didClickNavigate(Button *button) {

  MainViewController *this = button->delegate.self;

  $(this, navigateToViewController, (Class *) button->delegate.data);
}

/**
 * @brief ButtonDelegate for Teams.
 */
static void didClickTeams(Button *button) {

  MainViewController *this = button->delegate.self;

  $(this, showTeams);
}

/**
 * @brief ButtonDelegate for Disconnect.
 */
static void didClickDisconnect(Button *button) {

  MainViewController *this = button->delegate.self;

  $(this, confirmDisconnect);
}

/**
 * @brief ButtonDelegate for Quit.
 */
static void didClickQuit(Button *button) {

  MainViewController *this = button->delegate.self;

  $(this, confirmQuit);
}

/**
 * @brief ButtonDelegate for Finish Flight, or Fly.
 */
static void didClickFly(Button *button) {
  Cg_FlyOrFinishFlight();
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 * @remarks Doped linen, with aces's emblem on it, in place of Quetoo's pictures, and aces's name in
 * place of Quetoo's logo. aces.css covers the window with the linen.
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  MainView *mainView = ((MainViewController *) self)->mainView;

  $(mainView->background, setImageWithResourceName, "ui/linen.jpg");
  $(mainView->logo, setImageWithResourceName, "ui/wordmark.png");
}

#pragma mark - MainViewController

/**
 * @see MainViewController::loadMenus(MainViewController *)
 * @remarks Home, Fly, Controls, Settings and Quit. Games shows only where the product installs other
 * games, among which aces plays as a mod: the standalone Aces installs none. The secondary menu adds
 * Finish Flight to Teams, Vote and Disconnect.
 */
static void loadMenus(MainViewController *self) {

  AcesMainViewController *this = (AcesMainViewController *) self;

  $(self, primaryButton, "Home", &(const ButtonDelegate) {
    .didClick = didClickNavigate,
    .self = self,
    .data = _HomeViewController()
  });

  static const char *games[] = { PRODUCT_DATA_GAMES };
  if (lengthof(games) > 1) {
    $(self, primaryButton, "Games", &(const ButtonDelegate) {
      .didClick = didClickNavigate,
      .self = self,
      .data = _GamesViewController()
    });
  }

  $(self, primaryButton, "Fly", &(const ButtonDelegate) {
    .didClick = didClickNavigate,
    .self = self,
    .data = _AcesFlyViewController()
  });

  $(self, primaryButton, "Controls", &(const ButtonDelegate) {
    .didClick = didClickNavigate,
    .self = self,
    .data = _FlightControlsViewController()
  });

  $(self, primaryButton, "Settings", &(const ButtonDelegate) {
    .didClick = didClickNavigate,
    .self = self,
    .data = _AcesSettingsViewController()
  });

  $(self, primaryButton, "Quit", &(const ButtonDelegate) {
    .didClick = didClickQuit,
    .self = self
  });

  $(self, secondaryButton, "Teams", &(const ButtonDelegate) {
    .didClick = didClickTeams,
    .self = self
  });

  $(self, secondaryButton, "Vote", &(const ButtonDelegate) {
    .didClick = didClickNavigate,
    .self = self,
    .data = _VoteViewController()
  });

  this->disconnect = $(self, secondaryButton, "Disconnect", &(const ButtonDelegate) {
    .didClick = didClickDisconnect,
    .self = self
  });

  this->fly = $(self, secondaryButton, "Finish Flight", &(const ButtonDelegate) {
    .didClick = didClickFly,
    .self = self
  });
}

/**
 * @see MainViewController::teamsViewController(MainViewController *)
 * @remarks A pilot joins by choosing on the chart where to spawn, which in team play chooses their
 * team: the teams menu is the respawn menu, the same from one showing to the next.
 */
static ViewController *teamsViewController(MainViewController *self) {
  return (ViewController *) retain(Cg_Respawn());
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;

  ((MainViewControllerInterface *) clazz->interface)->loadMenus = loadMenus;
  ((MainViewControllerInterface *) clazz->interface)->teamsViewController = teamsViewController;
}

/**
 * @fn Class *AcesMainViewController::_AcesMainViewController(void)
 * @memberof AcesMainViewController
 */
Class *_AcesMainViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesMainViewController",
      .superclass = _MainViewController(),
      .instanceSize = sizeof(AcesMainViewController),
      .interfaceSize = sizeof(AcesMainViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
