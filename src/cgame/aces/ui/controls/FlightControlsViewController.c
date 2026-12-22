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
#include "HeadTrackingViewController.h"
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
 * @brief Moves a Box of the adopted view into a column of the tab, so that the tab's columns stack
 * their boxes evenly, rather than the adopted view's rows starting below the tab's tallest box.
 */
static void adoptBox(View *view, const View *adopted, const char *box, const char *column) {

  View *subview = $(adopted, descendantWithIdentifier, box);
  assert(subview);

  View *superview = $(view, descendantWithIdentifier, column);
  assert(superview);

  // the old superview holds the only reference, which removing the box from it would drop
  retain(subview);

  $(subview, removeFromSuperview);
  $(superview, addSubview, subview);

  release(subview);
}

/**
 * @brief A Box of a ViewController that a tab takes into one of its columns.
 */
typedef struct {
  ViewController *adopted;
  const char *box, *column;
} FlightControlsBox;

/**
 * @return A tab's view, inflated from its JSON layout, with the tabs' stylesheet.
 */
static View *loadTab(const char *name) {

  View *view = $$(View, viewWithResourceName, name, NULL);
  assert(view);

  view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/controls/FlightControlsViewController.css");
  assert(view->stylesheet);

  return view;
}

/**
 * @brief Adds a tab of binds and cvars, which a JSON layout describes, to the tab view. Such a tab
 * needs no code of its own: a command added to aces is a row in its tab's JSON.
 * @param boxes The boxes of other ViewControllers that the tab takes into its columns.
 * @param count The number of boxes.
 */
static void addTab(TabViewController *tabViewController, const char *name, const FlightControlsBox *boxes, size_t count) {

  View *view = loadTab(name);

  for (size_t i = 0; i < count; i++) {
    $(boxes[i].adopted, loadViewIfNeeded);

    adoptBox(view, boxes[i].adopted->view, boxes[i].box, boxes[i].column);
  }

  // after the boxes are adopted, so that a bind in any of them refreshes this tab's bindings, not
  // the emptied view's it came from
  $(view, enumerateSelection, "BindTextView", setDelegate, view);

  ViewController *viewController = $(alloc(ViewController), init);
  assert(viewController);

  $(viewController, setView, view);
  release(view);

  $((ViewController *) tabViewController, addChildViewController, viewController);
  release(viewController);
}

/**
 * @brief Adds the Devices tab: the joysticks, the mouse and head tracking. The joysticks' box is the
 * common JoystickViewController's, which relays the axes' motion to its rows and reloads them as
 * devices come and go, all within its own view: so the tab's layout becomes that controller's view,
 * with the box moved into it, and the controller is the tab.
 */
static void addDevicesTab(TabViewController *tabViewController) {

  ViewController *joystick = $((ViewController *) alloc(JoystickViewController), init);
  assert(joystick);

  $(joystick, loadViewIfNeeded);

  ViewController *headTracking = $((ViewController *) alloc(HeadTrackingViewController), init);
  assert(headTracking);

  $(headTracking, loadViewIfNeeded);

  View *view = loadTab("ui/controls/DevicesTab.json");

  // the axes' rows are styled by the joystick controller's own stylesheet, which goes with them
  View *axes = $(joystick->view, descendantWithIdentifier, "joystickAxes");
  assert(axes);

  axes->stylesheet = retain(joystick->view->stylesheet);

  $(((Box *) axes)->label->text, setText, "Joysticks");

  adoptBox(view, joystick->view, "joystickAxes", "joystickRow");
  adoptBox(view, headTracking->view, "headTracking", "headTrackingColumn");

  release(headTracking);

  $(joystick, setView, view);
  release(view);

  $((ViewController *) tabViewController, addChildViewController, joystick);
  release(joystick);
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

  addTab(this->tabViewController, "ui/controls/FlightTab.json", NULL, 0);
  addTab(this->tabViewController, "ui/controls/ViewTab.json", NULL, 0);

  addDevicesTab(this->tabViewController);

  // the common communication, vote and capture boxes are the pilot's as much as a marine's, so the
  // General tab takes them into its columns rather than copying their rows
  ViewController *communication = $((ViewController *) alloc(CommunicationCaptureViewController), init);
  assert(communication);

  addTab(this->tabViewController, "ui/controls/GeneralTab.json", (const FlightControlsBox []) {
    { communication, "communication", "communicationColumn" },
    { communication, "vote", "communicationColumn" },
    { communication, "capture", "captureColumn" },
  }, 3);
  release(communication);

  ViewController *tabViewController = (ViewController *) this->tabViewController;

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
