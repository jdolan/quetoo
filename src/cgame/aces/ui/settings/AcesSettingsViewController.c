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

#include "AcesSettingsViewController.h"

#define _Class _AcesSettingsViewController

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/settings/AcesSettingsViewController.css");
  assert(self->view->stylesheet);

  // the field of view is in Controls › View, so what is left of the View box is the picture
  View *fieldOfView = $(self->view, descendantWithIdentifier, "fieldOfView");
  assert(fieldOfView);

  $(fieldOfView, removeFromSuperview);

  Box *viewSettings = (Box *) $(self->view, descendantWithIdentifier, "viewSettings");
  assert(viewSettings);

  $(viewSettings->label->text, setText, "Picture");

  // the other pilots' liveries take video memory, as the quality settings do
  Box *qualitySettings = (Box *) $(self->view, descendantWithIdentifier, "qualitySettings");
  assert(qualitySettings);

  $((View *) qualitySettings->contentView, awakeWithResourceName, "ui/settings/LiverySettings.json");

  View *lightingColumn = $(self->view, descendantWithIdentifier, "lightingColumn");
  assert(lightingColumn);

  View *vegetation = $$(View, viewWithResourceName, "ui/settings/VegetationSettings.json", NULL);
  assert(vegetation);

  $(lightingColumn, addSubview, vegetation);
  release(vegetation);

  // how far the buildings, the trees and the grass are drawn, which costs the most frames on a big map
  View *distance = $$(View, viewWithResourceName, "ui/settings/DistanceSettings.json", NULL);
  assert(distance);

  $(lightingColumn, addSubview, distance);
  release(distance);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
}

/**
 * @fn Class *AcesSettingsViewController::_AcesSettingsViewController(void)
 * @memberof AcesSettingsViewController
 */
Class *_AcesSettingsViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesSettingsViewController",
      .superclass = _SettingsViewController(),
      .instanceSize = sizeof(AcesSettingsViewController),
      .interfaceSize = sizeof(AcesSettingsViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
