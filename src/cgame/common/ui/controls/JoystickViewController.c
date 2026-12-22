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

#include "JoystickAxisView.h"
#include "JoystickViewController.h"

#define _Class _JoystickViewController

#pragma mark - JoystickViewController

/**
 * @brief Lists the connected devices, each by its name, and a row for each of its axes.
 */
/**
 * @brief Shows whether the axes are calibrated.
 */
static void updateCalibration(JoystickViewController *self) {

  $(self->calibrate->title, setText, self->calibrating ? "Done" : "Calibrate");
  $(self->calibrationHint->text, setText, self->calibrating ?
    "Move every axis through its whole travel, center the sticks, and press Done." :
    "Calibrate if an axis does not reach the ends of its travel.");
}

static void reloadAxes(JoystickViewController *self) {

  // the rows that were calibrating are gone, and with them what they recorded
  self->calibrating = false;
  updateCalibration(self);

  $(self->axes, removeAllSubviews);

  const int32_t count = cgi.NumJoysticks();

  if (!count) {
    Label *label = $(alloc(Label), initWithText, "No joysticks or gamepads are connected.", NULL);
    assert(label);

    $(self->axes, addSubview, (View *) label);
    release(label);
  }

  for (int32_t i = 0; i < count; i++) {

    ClientJoystickInfo info;
    if (!cgi.JoystickInfo(i, &info)) {
      continue;
    }

    Label *label = $(alloc(Label), initWithText, info.label, NULL);
    assert(label);

    $((View *) label, addClassName, "joystickName");
    $(self->axes, addSubview, (View *) label);
    release(label);

    // two axes to a row, so that a device's eight fit the page without scrolling
    View *row = NULL;

    for (int32_t j = 0; j < info.numAxes; j++) {

      if (j % 2 == 0) {
        row = (View *) $(alloc(StackView), initWithFrame, NULL);
        assert(row);

        $(row, addClassName, "axisRow");
        $(self->axes, addSubview, row);
        release(row);
      }

      JoystickAxisView *view = $(alloc(JoystickAxisView), initWithAxis, &info, j);
      assert(view);

      $(row, addSubview, (View *) view);
      release(view);
    }
  }

  $(self->axes, updateBindings, NULL);
}

/**
 * @brief ViewEnumerator for relaying an axis's motion to the rows, which each move with their own.
 */
static void relayEvent(View *view, ident data) {
  $(view, respondToEvent, (const SDL_Event *) data);
}

static void beginCalibration(View *view, ident data) {
  $((JoystickAxisView *) view, beginCalibration);
}

static void endCalibration(View *view, ident data) {
  $((JoystickAxisView *) view, endCalibration);
}

/**
 * @brief ButtonDelegate callback for the Calibrate button: begins calibrating every axis, and then
 * ends it, calibrating their bindings.
 */
static void didClickCalibrate(Button *button) {

  JoystickViewController *this = button->delegate.self;
  View *view = ((ViewController *) this)->view;

  this->calibrating = !this->calibrating;

  if (this->calibrating) {
    $(view, enumerateSelection, "JoystickAxisView", beginCalibration, NULL);
  } else {
    $(view, enumerateSelection, "JoystickAxisView", endCalibration, NULL);
  }

  updateCalibration(this);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  JoystickViewController *this = (JoystickViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("axes", &this->axes),
    MakeOutlet("calibrate", &this->calibrate),
    MakeOutlet("calibrationHint", &this->calibrationHint)
  );

  $(self->view, awakeWithResourceName, "ui/controls/JoystickViewController.json");
  $(self->view, resolve, outlets);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/controls/JoystickViewController.css");
  assert(self->view->stylesheet);

  this->calibrate->delegate.self = this;
  this->calibrate->delegate.didClick = didClickCalibrate;

  reloadAxes(this);
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 * @details The menus hand joystick and gamepad events only to the view controllers, so an axis's
 * motion is relayed to the rows here, and the devices coming and going reloads them.
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  JoystickViewController *this = (JoystickViewController *) self;

  switch (event->type) {
    case SDL_EVENT_JOYSTICK_AXIS_MOTION:
    case SDL_EVENT_GAMEPAD_AXIS_MOTION:
      $(self->view, enumerateSelection, "JoystickAxisView", relayEvent, (ident) event);
      break;
    case SDL_EVENT_JOYSTICK_ADDED:
    case SDL_EVENT_JOYSTICK_REMOVED:
    case SDL_EVENT_GAMEPAD_ADDED:
    case SDL_EVENT_GAMEPAD_REMOVED:
      reloadAxes(this);
      break;
    default:
      break;
  }

  return super(ViewController, self, respondToEvent, event);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  reloadAxes((JoystickViewController *) self);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;
}

/**
 * @fn Class *JoystickViewController::_JoystickViewController(void)
 * @memberof JoystickViewController
 */
Class *_JoystickViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "JoystickViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(JoystickViewController),
      .interfaceSize = sizeof(JoystickViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
