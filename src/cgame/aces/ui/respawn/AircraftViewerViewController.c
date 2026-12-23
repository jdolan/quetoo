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
#include "bg_flight.h"
#include "cg_aces.h"

#include "AircraftViewerViewController.h"

#define _Class _AircraftViewerViewController

/**
 * @brief The names of the liveries of the aircraft shown, which the livery Select's options hold.
 */
static char liveries[MAX_AIRCRAFT_LIVERIES][MAX_QPATH];

/**
 * @return The time of day that `g_time` names, in hours, or noon if it names none.
 */
static double timeOfDay(void) {

  int32_t hours, minutes;
  if (sscanf(cgi.GetCvar("g_time")->string, "%d:%d", &hours, &minutes) == 2) {
    return Clampf(hours + minutes / 60.f, 0.f, 24.f);
  }

  return 12.0;
}

/**
 * @brief Offers the liveries of the aircraft, by their names, and selects the one named, or else its
 * default, which is the first.
 */
static void reloadLiveries(AircraftViewerViewController *self, int32_t aircraft, const char *livery) {

  $(self->livery, removeAllOptions);

  const int32_t count = aircraft < 0 ? 0 : Cg_EnumerateLiveries(aircraft, liveries, MAX_AIRCRAFT_LIVERIES);

  int32_t selected = 0;
  for (int32_t i = 0; i < count; i++) {
    $(self->livery, addOption, liveries[i], liveries[i]);
    if (livery && !Str_Compare(livery, liveries[i])) {
      selected = i;
    }
  }

  if (count) {
    $(self->livery, selectOptionWithValue, liveries[selected]);
  }

  $((View *) self->livery, updateBindings, NULL);
}

#pragma mark - Delegates

/**
 * @brief SelectDelegate for the aircraft, which shows it in its default livery.
 */
static void didSelectAircraft(Select *select, Option *option) {

  AircraftViewerViewController *this = select->delegate.self;

  const int32_t aircraft = (int32_t) (intptr_t) option->value;

  reloadLiveries(this, aircraft, NULL);

  $(this->model, setAircraft, Pm_Aircraft(aircraft)->name);
}

/**
 * @brief SelectDelegate for the livery.
 */
static void didSelectLivery(Select *select, Option *option) {

  AircraftViewerViewController *this = select->delegate.self;

  if (this->model->aircraft < 0) {
    return;
  }

  $(this->model, setAircraft, va("%s/%s", Pm_Aircraft(this->model->aircraft)->name, (const char *) option->value));
}

/**
 * @brief SliderDelegate for the time of day, which sets the server's, and so turns the world's sun.
 */
static void didSetTime(Slider *slider, double value) {

  const int32_t minutes = (int32_t) lround(value * 60.0) % (24 * 60);

  cgi.SetCvarString("g_time", va("%02d:%02d", minutes / 60, minutes % 60));
}

/**
 * @brief ButtonDelegate for Turn, which turns the aircraft of itself again, and for Close.
 */
static void didClickButton(Button *button) {

  AircraftViewerViewController *this = button->delegate.self;

  if (button == this->turn) {
    this->model->turning = true;
  } else if (button == this->close) {
    if (cgi.TopViewController() == (ViewController *) this) {
      cgi.PopViewController();
    }
  }
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  AircraftViewerViewController *this = (AircraftViewerViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("model", &this->model),
    MakeOutlet("aircraft", &this->aircraft),
    MakeOutlet("livery", &this->livery),
    MakeOutlet("time", &this->time),
    MakeOutlet("turn", &this->turn),
    MakeOutlet("close", &this->close)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/AircraftViewerViewController.json", outlets);
  assert(view);

  this->model->worldLighting = true;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    $(this->aircraft, addOption, Pm_Aircraft(i)->title, (ident) (intptr_t) i);
  }

  this->aircraft->delegate.didSelectOption = didSelectAircraft;
  this->aircraft->delegate.self = self;

  this->livery->delegate.didSelectOption = didSelectLivery;
  this->livery->delegate.self = self;

  // the time of day, in quarter hours, labelled as a clock reads it
  Vector *hours = $(alloc(Vector), initWithSize, sizeof(double));
  Array *labels = $(alloc(Array), initWithCapacity, 24 * 4);

  for (int32_t i = 0; i < 24 * 4; i++) {
    const double hour = i / 4.0;
    $(hours, add, (ident) &hour);

    String *label = $$(String, stringWithFormat, "%02d:%02d", i / 4, (i % 4) * 15);
    $(labels, addObject, label);
    release(label);
  }

  this->time->values = hours;
  this->time->labels = labels;

  $(this->time, setValue, timeOfDay());
  $(this->time, formatLabel);

  this->time->delegate.didSetValue = didSetTime;
  this->time->delegate.self = self;

  this->turn->delegate.didClick = didClickButton;
  this->turn->delegate.self = self;

  this->close->delegate.didClick = didClickButton;
  this->close->delegate.self = self;

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/respawn/AircraftViewerViewController.css");
  assert(self->view->stylesheet);
}

#pragma mark - AircraftViewerViewController

/**
 * @fn void AircraftViewerViewController::setAircraft(AircraftViewerViewController *self, const char *aircraft)
 * @memberof AircraftViewerViewController
 */
static void setAircraft(AircraftViewerViewController *self, const char *aircraft) {

  $((ViewController *) self, loadViewIfNeeded);

  $(self->model, setAircraft, aircraft);

  const int32_t index = self->model->aircraft;
  if (index < 0) {
    reloadLiveries(self, -1, NULL);
    return;
  }

  $(self->aircraft, selectOptionWithValue, (ident) (intptr_t) index);

  reloadLiveries(self, index, *self->model->livery ? self->model->livery : NULL);
}

/**
 * @fn void AircraftViewerViewController::update(AircraftViewerViewController *self)
 * @memberof AircraftViewerViewController
 * @details Setting the slider's value does not call its delegate, so it does not set the time back.
 */
static void update(AircraftViewerViewController *self) {
  $(self->time, setValue, timeOfDay());
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;

  ((AircraftViewerViewControllerInterface *) clazz->interface)->setAircraft = setAircraft;
  ((AircraftViewerViewControllerInterface *) clazz->interface)->update = update;
}

/**
 * @fn Class *AircraftViewerViewController::_AircraftViewerViewController(void)
 * @memberof AircraftViewerViewController
 */
Class *_AircraftViewerViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AircraftViewerViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(AircraftViewerViewController),
      .interfaceSize = sizeof(AircraftViewerViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
