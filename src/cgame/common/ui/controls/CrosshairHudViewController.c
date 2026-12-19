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

#include "CrosshairHudViewController.h"

#define _Class _CrosshairHudViewController

#pragma mark - Crosshair selection

/**
 * @brief @c FsEnumerator for crosshair selection.
 */
static void enumerateCrosshairs(const char *path, void *data) {
  char name[MAX_QPATH];

  StripExtension(Basename(path), name, sizeof(name));

  intptr_t value = strtol(name + Str_Length("ch"), NULL, 10);
  assert(value);

  $((Select *) data, addOption, name, (ident) value);
}

/**
 * @brief Alphabetical sorting.
 */
static Order sortAlphabetical(const ident a, const ident b) {

  const char *c = ((const Option *) a)->title->text;
  const char *d = ((const Option *) b)->title->text;

  return Str_Compare(c, d) < 0 ? OrderAscending : OrderDescending;
}

/**
 * @brief @c SelectDelegate callback for crosshair selection.
 */
static void didSelectCrosshair(Select *select, Option *option) {

  CrosshairHudViewController *this = (CrosshairHudViewController *) select->delegate.self;

  $((View *) select, updateBindings, NULL);
  $((View *) this->crosshairView, updateBindings, NULL);
}

/**
 * @brief @c HueColorPickerDelegate callback for crosshair color selection.
 */
static void didPickCrosshairColor(HueColorPicker *hueColorPicker, double hue, double saturation, double value) {

  CrosshairHudViewController *this = (CrosshairHudViewController *) hueColorPicker->delegate.self;

  if (hue < 0.0) {
    cgi.SetCvarString(cg_drawCrosshairColor->name, "default");

    $(hueColorPicker->colorView->style, addColorAttribute, "background-color", &Colors.Charcoal);
    $(hueColorPicker->colorView, invalidateStyle);

    $(hueColorPicker->hueSlider->label, setText, "");
  } else {
    const SDL_Color color = $(hueColorPicker, rgbColor);
    cgi.SetCvarString(cg_drawCrosshairColor->name, MVC_RGBToHex(&color));
  }

  $((View *) this->crosshairView, updateBindings, NULL);
}

/**
 * @brief @c SliderDelegate callback for crosshair scale.
 */
static void didSetCrosshairScale(Slider *slider, double value) {

  CrosshairHudViewController *this = (CrosshairHudViewController *) slider->delegate.self;

  $((View *) this->crosshairView, updateBindings, NULL);
}

/**
 * @brief @c SliderDelegate callback for crosshair opacity.
 */
static void didSetCrosshairAlpha(Slider *slider, double value) {

  CrosshairHudViewController *this = (CrosshairHudViewController *) slider->delegate.self;

  $((View *) this->crosshairView, updateBindings, NULL);
}

/**
 * @brief @c SelectDelegate callback for crosshair health style.
 */
static void didSelectCrosshairHealth(Select *select, Option *option) {

  CrosshairHudViewController *this = (CrosshairHudViewController *) select->delegate.self;

  $((View *) this->crosshairView, updateBindings, NULL);
}

/**
 * @brief @c TextViewDelegate callback for binding keys.
 */
static void didBindKey(TextView *textView) {

  const ViewController *this = textView->delegate.self;

  $(this->view, updateBindings, NULL);
}

/**
 * @brief @c ViewEnumerator for setting the TextViewDelegate.
 */
static void setDelegate(View *view, ident data) {

  ((TextView *) view)->delegate = (TextViewDelegate) {
    .self = data,
    .didEndEditing = didBindKey
  };
}

/**
 * @brief @c FsEnumerator for HUD selection.
 */
static void enumerateHuds(const char *path, void *data) {

  Select *select = data;

  FsStat stat;
  if (cgi.StatFile(path, &stat)) {

    if (stat.type == FS_DIRECTORY) {

      const char *name = Basename(path);

      for (size_t i = 0; i < select->options->count; i++) {
        Option *option = $(select->options, objectAtIndex, i);
        if (!Str_Compare(option->title->text, name)) {
          return;
        }
      }

      $(select, addOption, name, NULL);
    }
  }
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  $(self->view, awakeWithResourceName, "ui/controls/CrosshairHudViewController.json");

  CrosshairHudViewController *this = (CrosshairHudViewController *) self;

  Slider *crosshairScale;
  Slider *crosshairAlpha;
  Select *time;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("crosshairSelect", &this->crosshair),
    MakeOutlet("crosshairColor", &this->crosshairColorPicker),
    MakeOutlet("crosshairAlpha", &crosshairAlpha),
    MakeOutlet("crosshairScale", &crosshairScale),
    MakeOutlet("crosshairHealth", &this->crosshairHealth),
    MakeOutlet("crosshairView", &this->crosshairView),
    MakeOutlet("hudSelect", &this->hud),
    MakeOutlet("timeSelect", &time)
  );

  $(self->view, resolve, outlets);

  self->view->stylesheet = $(alloc(Stylesheet), initWithResourceName, "ui/controls/CrosshairHudViewController.css");
  assert(self->view->stylesheet);

  $(self->view, enumerateSelection, "BindTextView", setDelegate, self);

  this->crosshair->comparator = sortAlphabetical;

  $(this->crosshair, addOption, "None", (ident) 0);
  cgi.EnumerateFiles("pics/ch*", enumerateCrosshairs, this->crosshair);

  this->crosshair->delegate.self = this;
  this->crosshair->delegate.didSelectOption = didSelectCrosshair;

  crosshairScale->delegate.self = this;
  crosshairScale->delegate.didSetValue = didSetCrosshairScale;

  crosshairAlpha->delegate.self = this;
  crosshairAlpha->delegate.didSetValue = didSetCrosshairAlpha;

  // TODO: Add an enum for the crosshair health options, and iterate it here
  $(this->crosshairHealth, addOption, "None", (ident) CROSSHAIR_HEALTH_NONE);
  $(this->crosshairHealth, addOption, "red / white", (ident) CROSSHAIR_HEALTH_RED_WHITE);
  $(this->crosshairHealth, addOption, "red / white / green", (ident) CROSSHAIR_HEALTH_RED_WHITE_GREEN);
  $(this->crosshairHealth, addOption, "red / yellow / white", (ident) CROSSHAIR_HEALTH_RED_YELLOW_WHITE);
  $(this->crosshairHealth, addOption, "red / yellow / white / green", (ident) CROSSHAIR_HEALTH_RED_YELLOW_WHITE_GREEN);
  $(this->crosshairHealth, addOption, "white / green", (ident) CROSSHAIR_HEALTH_WHITE_GREEN);

  this->crosshairHealth->delegate.self = this;
  this->crosshairHealth->delegate.didSelectOption = didSelectCrosshairHealth;

  this->crosshairColorPicker->delegate.self = this;
  this->crosshairColorPicker->delegate.didPickColor = didPickCrosshairColor;

  $(time, addOption, "Off", (ident) 0);
  $(time, addOption, "Count down", (ident) 1);
  $(time, addOption, "Count up", (ident) 2);

  this->hud->comparator = sortAlphabetical;
  cgi.EnumerateFiles("ui/hud/*", enumerateHuds, this->hud);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 */
static void viewWillAppear(ViewController *self) {

  super(ViewController, self, viewWillAppear);

  CrosshairHudViewController *this = (CrosshairHudViewController *) self;

  const SDL_Color color = MVC_HexToRGBA(cg_drawCrosshairColor->string);
  if (color.r || color.g || color.b) {
    $(this->crosshairColorPicker, setRGBColor, &color);
  } else {
    $(this->crosshairColorPicker, setColor, -1.0, 1.0, 1.0);
    didPickCrosshairColor(this->crosshairColorPicker, -1.0, 1.0, 1.0);
  }

  $(this->crosshair, selectOptionWithValue, (ident) ((size_t) cg_drawCrosshair->integer));
  $(this->crosshairHealth, selectOptionWithValue, (ident) ((size_t) cg_drawCrosshairHealth->integer));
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
 * @fn Class *CrosshairHudViewController::_CrosshairHudViewController(void)
 * @memberof CrosshairHudViewController
 */
Class *_CrosshairHudViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "CrosshairHudViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(CrosshairHudViewController),
      .interfaceSize = sizeof(CrosshairHudViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}
#undef _Class
