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

#include "AcesPilotViewController.h"

#define _Class _AcesPilotViewController

#pragma mark - Private

/**
 * @brief Hides the row of `select` where it offers no choice.
 */
static void hideWithoutChoice(Select *select) {

  if (((Array *) select->options)->count < 2) {
    $(((View *) select)->superview, setVisibility, ViewVisibilityHidden);
  }
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  PlayerSetupViewController *this = (PlayerSetupViewController *) self;

  // a pilot has no weapon to hold in either hand
  $(((View *) this->hand)->superview, setVisibility, ViewVisibilityHidden);

  // the shirt and pants colors are a pilot's coat and breeches
  const Input *coat = (Input *) ((View *) this->shirtColorPicker)->superview;
  $(coat->label->text, setText, "Coat");

  const Input *breeches = (Input *) ((View *) this->pantsColorPicker)->superview;
  $(breeches->label->text, setText, "Breeches");

  // there is one pilot, in one skin, until there are more
  hideWithoutChoice(this->modelSelect);
  hideWithoutChoice(this->skinSelect);

  // the box of their name and their model is the pilot's, as the tab is: the name's row is in its
  // content view
  const Box *pilot = (Box *) ((View *) this->name)->superview->superview->superview;
  assert($((Object *) pilot, isKindOfClass, _Box()));

  $(pilot->label->text, setText, "Pilot");

  // which leaves the one row in a box that is not about combat: it is the flares they fire, and the
  // row's own label says what of them it picks
  const Box *combat = (Box *) $(self->view, descendantWithIdentifier, "combat");
  assert(combat);

  $(combat->label->text, setText, "Flares");

  const Input *effects = (Input *) ((View *) this->effectsColorPicker)->superview;
  $(effects->label->text, setText, "Color");
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
}

/**
 * @fn Class *AcesPilotViewController::_AcesPilotViewController(void)
 * @memberof AcesPilotViewController
 */
Class *_AcesPilotViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesPilotViewController",
      .superclass = _PlayerSetupViewController(),
      .instanceSize = sizeof(AcesPilotViewController),
      .interfaceSize = sizeof(AcesPilotViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
