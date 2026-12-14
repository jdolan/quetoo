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

#include "FlightControlsViewController.h"

#include "CommunicationCaptureViewController.h"
#include "JoystickViewController.h"

#define _Class _FlightControlsViewController

#pragma mark - Delegates

/**
 * @brief TextViewDelegate callback for binding keys. The delegate's self is the tab's View.
 */
static void didBindKey(TextView *textView) {

  $((View *) textView->delegate.self, updateBindings, NULL);
}

/**
 * @brief ViewEnumerator for setting the TextViewDelegate on BindTextViews.
 */
static void setDelegate(View *view, ident data) {

  ((TextView *) view)->delegate = (TextViewDelegate) {
    .self = data,
    .didEndEditing = didBindKey
  };
}

#pragma mark - FlightControlsViewController

/**
 * @brief Adds a tab of binds and cvars, which a JSON layout describes, to the tab view. Such a tab
 * needs no code of its own: a command added to aces, such as the planned `+attack2` and
 * `+attack3`, is a row in its tab's JSON.
 */
static void addTab(TabViewController *tabViewController, const char *name) {

  View *view = $$(View, viewWithResourceName, name, NULL);
  assert(view);

  view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/controls/FlightControlsViewController.css");
  assert(view->stylesheet);

  $(view, enumerateSelection, "BindTextView", setDelegate, view);

  ViewController *viewController = $(alloc(ViewController), init);
  assert(viewController);

  $(viewController, setView, view);
  release(view);

  $((ViewController *) tabViewController, addChildViewController, viewController);
  release(viewController);
}

#pragma mark - Object

static void dealloc(Object *self) {

  FlightControlsViewController *this = (FlightControlsViewController *) self;

  release(this->tabViewController);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  FlightControlsViewController *this = (FlightControlsViewController *) self;

  // the panel is the common menu's: a bare Panel that holds the tabs
  View *view = $$(View, viewWithResourceName, "ui/controls/ControlsViewController.json", NULL);
  assert(view);

  $(self, setView, view);
  release(view);

  this->tabViewController = $(alloc(TabViewController), init);
  assert(this->tabViewController);

  addTab(this->tabViewController, "ui/controls/FlightTab.json");
  addTab(this->tabViewController, "ui/controls/EngineTab.json");
  addTab(this->tabViewController, "ui/controls/WeaponsTab.json");
  addTab(this->tabViewController, "ui/controls/ViewTab.json");

  // chat and joysticks are as much a pilot's as a marine's, so the common tabs serve as they are
  ViewController *viewController, *tabViewController = (ViewController *) this->tabViewController;

  viewController = $((ViewController *) alloc(CommunicationCaptureViewController), init);
  $(tabViewController, addChildViewController, viewController);
  release(viewController);

  viewController = $((ViewController *) alloc(JoystickViewController), init);
  $(tabViewController, addChildViewController, viewController);
  release(viewController);

  $(self, addChildViewController, tabViewController);
  $((View *) ((Panel *) view)->contentView, addSubview, tabViewController->view);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
}

/**
 * @fn Class *FlightControlsViewController::_FlightControlsViewController(void)
 * @memberof FlightControlsViewController
 */
Class *_FlightControlsViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "FlightControlsViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(FlightControlsViewController),
      .interfaceSize = sizeof(FlightControlsViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
