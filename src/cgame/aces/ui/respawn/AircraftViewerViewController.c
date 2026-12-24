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
 * @brief SliderDelegate for the light, which is the viewer's own: the time of day, where the sun stands about
 * the aircraft, and the strengths of its light and of the sky's.
 */
static void didSetLight(Slider *slider, double value) {

  AircraftViewerViewController *this = slider->delegate.self;

  if (slider == this->time) {
    this->model->hour = (float) value;
  } else if (slider == this->sunYaw) {
    this->model->sunYaw = (float) value;
  } else if (slider == this->sunlight) {
    this->model->sunlight = (float) value;
  } else if (slider == this->skylight) {
    this->model->skylight = (float) value;
  }
}

/**
 * @brief Closes the viewer, and so shows the menus that it stands over.
 */
static void dismiss(AircraftViewerViewController *self) {

  if (cgi.TopViewController() == (ViewController *) self) {
    cgi.PopViewController();
  }
}

/**
 * @brief ButtonDelegate for Pilot, which takes the pilot out of the cockpit and seats them again; for Reset, which
 * looks at the whole aircraft; for Turn, which turns it of itself again; and for Close.
 */
static void didClickButton(Button *button) {

  AircraftViewerViewController *this = button->delegate.self;

  if (button == this->pilot) {
    this->model->cockpit = !this->model->cockpit;
  } else if (button == this->reset) {
    $(this->model, reset);
  } else if (button == this->turn) {
    this->model->turning = true;
  } else if (button == this->close) {
    dismiss(this);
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
    MakeOutlet("sunYaw", &this->sunYaw),
    MakeOutlet("sunlight", &this->sunlight),
    MakeOutlet("skylight", &this->skylight),
    MakeOutlet("pilot", &this->pilot),
    MakeOutlet("reset", &this->reset),
    MakeOutlet("turn", &this->turn),
    MakeOutlet("close", &this->close)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/AircraftViewerViewController.json", outlets);
  assert(view);

  this->model->daylight = true;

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

  $(this->time, setValue, this->model->hour);
  $(this->time, formatLabel);

  $(this->sunYaw, setValue, this->model->sunYaw);
  $(this->sunlight, setValue, this->model->sunlight);
  $(this->skylight, setValue, this->model->skylight);

  Slider *lights[] = { this->time, this->sunYaw, this->sunlight, this->skylight };
  for (size_t i = 0; i < lengthof(lights); i++) {
    lights[i]->delegate.didSetValue = didSetLight;
    lights[i]->delegate.self = this;
  }

  this->pilot->delegate.didClick = didClickButton;
  this->pilot->delegate.self = this;

  this->reset->delegate.didClick = didClickButton;
  this->reset->delegate.self = this;

  this->turn->delegate.didClick = didClickButton;
  this->turn->delegate.self = self;

  this->close->delegate.didClick = didClickButton;
  this->close->delegate.self = self;

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/respawn/AircraftViewerViewController.css");
  assert(self->view->stylesheet);
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 * @remarks Escape closes the viewer. With a level loaded, it never comes here: the client takes it to return to
 * the game, and Cg_UpdateAircraftViewer closes the viewer then.
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  if (super(ViewController, self, respondToEvent, event)) {
    return true;
  }

  if (event->type == SDL_EVENT_KEY_DOWN && event->key.key == SDLK_ESCAPE) {
    dismiss((AircraftViewerViewController *) self);
    return true;
  }

  return false;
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

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;

  ((AircraftViewerViewControllerInterface *) clazz->interface)->setAircraft = setAircraft;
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
