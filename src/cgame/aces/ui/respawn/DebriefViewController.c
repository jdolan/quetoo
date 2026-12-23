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

#include "DebriefViewController.h"

#define _Class _DebriefViewController

#pragma mark - Delegates

/**
 * @brief ButtonDelegate for Continue.
 */
static void didClickContinue(Button *button) {
  Cg_EndDebrief();
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  DebriefViewController *this = (DebriefViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("result", &this->result),
    MakeOutlet("flight", &this->flight),
    MakeOutlet("points", &this->points),
    MakeOutlet("objectives", &this->objectives),
    MakeOutlet("kills", &this->kills),
    MakeOutlet("assists", &this->assists),
    MakeOutlet("continue", &this->proceed),
    MakeOutlet("scoreboard", &this->scoreboard)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/DebriefViewController.json", outlets);
  assert(view);

  this->proceed->delegate.didClick = didClickContinue;
  this->proceed->delegate.self = self;

  // the board is the HUD's, and keeps its look
  View *scoreboard = (View *) this->scoreboard;
  scoreboard->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/hud/aces/scoreboard.css");
  assert(scoreboard->stylesheet);

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/respawn/DebriefViewController.css");
  assert(self->view->stylesheet);
}

#pragma mark - DebriefViewController

/**
 * @fn void DebriefViewController::setDebrief(DebriefViewController *self, const CGameDebrief *debrief)
 * @memberof DebriefViewController
 */
static void setDebrief(DebriefViewController *self, const CGameDebrief *debrief) {

  $((ViewController *) self, loadViewIfNeeded);

  const char *result = "Flight finished";
  switch (debrief->end) {
    case FLIGHT_HOME:
      result = va("Home at %s", debrief->aerodrome);
      break;
    case FLIGHT_BEHIND_LINES:
      result = "Down behind your own lines";
      break;
    case FLIGHT_CAPTURED:
      result = "Taken prisoner";
      break;
    default:
      break;
  }

  $(self->result->text, setText, result);

  const uint32_t minutes = debrief->time / 60000;
  $(self->flight->text, setText, minutes ? va("%s, %u min aloft", debrief->aircraft, minutes)
                                         : va("%s, %u s aloft", debrief->aircraft, debrief->time / 1000));

  $(self->points->text, setText, va("%d", debrief->points));
  $(self->objectives->text, setText, va("%d", debrief->objectives));
  $(self->kills->text, setText, va("%d", debrief->kills));
  $(self->assists->text, setText, va("%d", debrief->assists));
}

/**
 * @fn void DebriefViewController::update(DebriefViewController *self)
 * @memberof DebriefViewController
 */
static void update(DebriefViewController *self) {
  $((View *) self->scoreboard, updateBindings, (ident) &cgi.client->frame);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;

  ((DebriefViewControllerInterface *) clazz->interface)->setDebrief = setDebrief;
  ((DebriefViewControllerInterface *) clazz->interface)->update = update;
}

/**
 * @fn Class *DebriefViewController::_DebriefViewController(void)
 * @memberof DebriefViewController
 */
Class *_DebriefViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "DebriefViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(DebriefViewController),
      .interfaceSize = sizeof(DebriefViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
