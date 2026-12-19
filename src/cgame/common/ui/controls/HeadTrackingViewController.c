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

#include "HeadTrackingViewController.h"

#define _Class _HeadTrackingViewController

#pragma mark - HeadTrackingViewController

/**
 * @fn void HeadTrackingViewController::addToColumn(HeadTrackingViewController *self, View *column)
 * @memberof HeadTrackingViewController
 */
static void addToColumn(HeadTrackingViewController *self, View *column) {

  $((ViewController *) self, loadViewIfNeeded);

  View *box = $(((ViewController *) self)->view, descendantWithIdentifier, "headTracking");
  assert(box);

  // the old superview holds the only reference, which removing the box from it would drop
  retain(box);

  $(box, removeFromSuperview);
  $(column, addSubview, box);

  release(box);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  $(self->view, awakeWithResourceName, "ui/controls/HeadTrackingViewController.json");
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;

  ((HeadTrackingViewControllerInterface *) clazz->interface)->addToColumn = addToColumn;
}

/**
 * @fn Class *HeadTrackingViewController::_HeadTrackingViewController(void)
 * @memberof HeadTrackingViewController
 */
Class *_HeadTrackingViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "HeadTrackingViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(HeadTrackingViewController),
      .interfaceSize = sizeof(HeadTrackingViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
