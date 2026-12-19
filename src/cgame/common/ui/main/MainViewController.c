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

#include "cg_local.h"

#include "MainViewController.h"

#include "GamesViewController.h"
#include "HomeViewController.h"
#include "PlayViewController.h"
#include "SettingsViewController.h"

#include "VoteViewController.h"

#include "DialogViewController.h"

#define _Class _MainViewController

#pragma mark - Delegates

/**
 * @brief ButtonDelegate for menu navigation.
 */
static void didClickNavigateViewController(Button *button) {

  MainViewController *this = button->delegate.self;

  Class *clazz = button->delegate.data;

  if (clazz) {
    $(this, navigateToViewController, clazz);
  } else {
    Cg_Warn("Menu item does not provide a ViewController class\n");
  }
}

/**
 * @brief Shows the view controller in which a player joins the game, unless one of its kind already
 * shows.
 */
static void showTeams(MainViewController *self) {

  ViewController *viewController = Cg_TeamsViewController();
  assert(viewController);

  ViewController *topViewController = $(self->navigationViewController, topViewController);
  if (!topViewController || !$((Object *) topViewController, isKindOfClass, ((Object *) viewController)->clazz)) {
    $(self, showViewController, viewController);
  }

  release(viewController);
}

/**
 * @brief ButtonDelegate for Teams.
 */
static void didClickTeams(Button *button) {
  showTeams(button->delegate.self);
}

/**
 * @brief Quit the game.
 */
static void quit(ident data) {
  cgi.Cbuf("quit\n");
}

/**
 * @brief ButtonDelegate for Quit.
 */
static void didClickQuit(Button *button) {

  MainViewController *this = button->delegate.self;

  $(this, presentDialog, &(const Dialog) {
    .message = "Are you sure you want to quit?",
    .ok = "Yes",
    .cancel = "No",
    .okFunction = quit
  });
}

/**
 * @brief Disconnect from the current game.
 */
static void disconnect(ident data) {
  cgi.Cbuf("disconnect\n");
}

/**
 * @brief ButtonDelegate for Disconnect.
 */
static void didClickDisconnect(Button *button) {

  MainViewController *this = button->delegate.self;

  $(this, presentDialog, &(const Dialog) {
    .message = "Are you sure you want to disconnect?",
    .ok = "Yes",
    .cancel = "No",
    .okFunction = disconnect
  });
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  MainViewController *this = (MainViewController *) self;

  // what the menu shows may be kept by its owner, who must find it with no parent, not a freed one
  $(this->navigationViewController, popToRootViewController);
  $(this->navigationViewController, popViewController);

  release(this->mainView);
  release(this->navigationViewController);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  MainViewController *this = (MainViewController *) self;

  this->mainView = $(alloc(MainView), initWithFrame, NULL);
  assert(this->mainView);

  $(self, setView, (View *) this->mainView);

  $(this, primaryButton, "Home", &(const ButtonDelegate) {
    .didClick = didClickNavigateViewController,
    .self = self,
    .data = _HomeViewController()
  });

  $(this, primaryButton, "Games", &(const ButtonDelegate) {
    .didClick = didClickNavigateViewController,
    .self = self,
    .data = _GamesViewController()
  });

  $(this, primaryButton, "Play", &(const ButtonDelegate) {
    .didClick = didClickNavigateViewController,
    .self = self,
    .data = _PlayViewController()
  });

  $(this, primaryButton, "Controls", &(const ButtonDelegate) {
    .didClick = didClickNavigateViewController,
    .self = self,
    .data = Cg_ControlsViewController()
  });

  $(this, primaryButton, "Settings", &(const ButtonDelegate) {
    .didClick = didClickNavigateViewController,
    .self = self,
    .data = _SettingsViewController()
  });

  $(this, primaryButton, "Quit", &(const ButtonDelegate) {
    .didClick = didClickQuit,
    .self = self
  });

  $(this, secondaryButton, "Teams", &(const ButtonDelegate) {
    .didClick = didClickTeams,
    .self = self
  });

  $(this, secondaryButton, "Vote", &(const ButtonDelegate) {
    .didClick = didClickNavigateViewController,
    .self = self,
    .data = _VoteViewController()
  });

  $(this, secondaryButton, "Disconnect", &(const ButtonDelegate) {
    .didClick = didClickDisconnect,
    .self = self
  });

  $(self, addChildViewController, (ViewController *) this->navigationViewController);
  $(this->mainView->contentView, addSubview, this->navigationViewController->viewController.view);

  $(this, navigateToViewController, _HomeViewController());

  Cg_MainMenuDidLoad(this);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  MainViewController *this = (MainViewController *) self;

  if (cgameState.numTeams > 0) {
    const int16_t team = cgi.client->frame.ps.stats[STAT_TEAM];
    if (team == TEAM_NONE) {
      showTeams(this);
    }
  }
}

#pragma mark - MainViewController

/**
 * @fn MainViewController *MainViewController::init(MainViewController *self)
 *
 * @memberof MainViewController
 */
static MainViewController *init(MainViewController *self) {

  self = (MainViewController *) super(ViewController, self, init);
  if (self) {
    self->navigationViewController = $(alloc(NavigationViewController), init);
    assert(self->navigationViewController);
  }
  return self;
}

/**
 * @fn void MainViewController::navigateToViewController(MainViewController *self, Class *clazz)
 * @memberof MainViewController
 */
static void navigateToViewController(MainViewController *self, Class *clazz) {

  assert(clazz);

  ViewController *topViewController = $(self->navigationViewController, topViewController);
  if (topViewController && $((Object *) topViewController, isKindOfClass, clazz)) {
    return;
  }

  ViewController *viewController = $((ViewController *) _alloc(clazz), init);
  $(self, showViewController, viewController);
  release(viewController);
}

/**
 * @fn void MainViewController::presentDialog(MainViewController *self, const Dialog *dialog)
 * @memberof MainViewController
 */
static void presentDialog(MainViewController *self, const Dialog *dialog) {

  const Array *children = (Array *) ((ViewController *) self)->childViewControllers;
  for (size_t i = 0; i < children->count; i++) {
    if ($((Object *) children->elements[i], isKindOfClass, _DialogViewController())) {
      return;
    }
  }

  ViewController *viewController = (ViewController *) $(alloc(DialogViewController), initWithDialog, dialog);
  $((ViewController *) self, addChildViewController, viewController);
  release(viewController);
}

/**
 * @fn void MainViewController::primaryButton(MainViewController *self, const char *title, const ButtonDelegate *delegate)
 * @memberof MainViewController
 */
static Button *primaryButton(MainViewController *self, const char *title, const ButtonDelegate *delegate) {

  Button *button = $(alloc(Button), initWithTitle, title);
  assert(button);

  button->control.view.identifier = Str_Duplicate(title);
  assert(button->control.view.identifier);

  button->delegate = *delegate;

  $((View *) self->mainView->primaryMenu, addSubview, (View *) button);
  release(button);

  return button;
}

/**
 * @fn Button *MainViewController::secondaryButton(MainViewController *self, const char *title, const ButtonDelegate *delegate)
 * @memberof MainViewController
 */
static Button *secondaryButton(MainViewController *self, const char *title, const ButtonDelegate *delegate) {

  Button *button = $(alloc(Button), initWithTitle, title);
  assert(button);

  button->delegate = *delegate;

  $((View *) self->mainView->secondaryMenu, addSubview, (View *) button);
  release(button);

  return button;
}

/**
 * @fn void MainViewController::showViewController(MainViewController *self, ViewController *viewController)
 * @memberof MainViewController
 */
static void showViewController(MainViewController *self, ViewController *viewController) {

  assert(viewController);

  if ($(self->navigationViewController, topViewController) == viewController) {
    return;
  }

  ViewController *that = retain(viewController);

  $(self->navigationViewController, popToRootViewController);
  $(self->navigationViewController, popViewController);

  $(self->navigationViewController, pushViewController, viewController);

  release(that);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;

  ((MainViewControllerInterface *) clazz->interface)->init = init;
  ((MainViewControllerInterface *) clazz->interface)->navigateToViewController = navigateToViewController;
  ((MainViewControllerInterface *) clazz->interface)->presentDialog = presentDialog;
  ((MainViewControllerInterface *) clazz->interface)->primaryButton = primaryButton;
  ((MainViewControllerInterface *) clazz->interface)->secondaryButton = secondaryButton;
  ((MainViewControllerInterface *) clazz->interface)->showViewController = showViewController;
}

/**
 * @fn Class *MainViewController::_MainViewController(void)
 * @memberof MainViewController
 */
Class *_MainViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "MainViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(MainViewController),
      .interfaceSize = sizeof(MainViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
