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

#include "AcesPlayerViewController.h"

#define _Class _AcesPlayerViewController

#pragma mark - Delegates

/**
 * @brief HueColorPickerDelegate callback for flare color selection. A hue below zero is the
 * default.
 */
static void didPickFlareColor(HueColorPicker *hueColorPicker, double hue, double saturation, double value) {

  AcesPlayerViewController *this = hueColorPicker->delegate.self;

  if (hue < 0.0) {
    cgi.SetCvarString(cg_color->name, "default");

    $(this->flareColorPicker->colorView->style, addColorAttribute, "background-color", &Colors.Charcoal);
    $(this->flareColorPicker->colorView, invalidateStyle);

    $(this->flareColorPicker->hueSlider->label, setText, "");
  } else {
    cgi.SetCvarInteger(cg_color->name, (int32_t) hueColorPicker->hue);
  }
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  AcesPlayerViewController *this = (AcesPlayerViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("name", &this->name),
    MakeOutlet("flare", &this->flareColorPicker)
  );

  $(self->view, awakeWithResourceName, "ui/play/AcesPlayerViewController.json");
  $(self->view, resolve, outlets);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/play/AcesPlayerViewController.css");
  assert(self->view->stylesheet);

  this->flareColorPicker->delegate.self = this;
  this->flareColorPicker->delegate.didPickColor = didPickFlareColor;
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  AcesPlayerViewController *this = (AcesPlayerViewController *) self;

  if (Str_Compare(cg_color->string, "default")) {
    $(this->flareColorPicker, setColor, cg_color->integer, 1.0, 1.0);
  } else {
    $(this->flareColorPicker, setColor, -1.0, 1.0, 1.0);
    didPickFlareColor(this->flareColorPicker, -1.0, 1.0, 1.0);
  }
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;
}

/**
 * @fn Class *AcesPlayerViewController::_AcesPlayerViewController(void)
 * @memberof AcesPlayerViewController
 */
Class *_AcesPlayerViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesPlayerViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(AcesPlayerViewController),
      .interfaceSize = sizeof(AcesPlayerViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
