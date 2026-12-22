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

#include "AcesFlyViewController.h"

#include "AcesCampaignViewController.h"
#include "AcesCreateServerViewController.h"
#include "AcesJoinViewController.h"
#include "AcesPilotViewController.h"
#include "AcesSortieViewController.h"

#define _Class _AcesFlyViewController

#pragma mark - Private

/**
 * @brief Adds a tab of `clazz`, titled `title`. Each tab's view keeps the identifier that Quetoo's
 * stylesheets select it by, so the tab is titled for aces here, rather than by its view.
 */
static void addTab(AcesFlyViewController *self, Class *clazz, const char *title) {

  ViewController *tabViewController = (ViewController *) self->tabViewController;

  ViewController *viewController = $((ViewController *) _alloc(clazz), init);
  assert(viewController);

  $(tabViewController, addChildViewController, viewController);

  TabViewItem *tab = $(self->tabViewController, tabForViewController, viewController);
  assert(tab);

  $(tab->label->text, setText, title);

  release(viewController);
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AcesFlyViewController *this = (AcesFlyViewController *) self;

  release(this->tabViewController);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  AcesFlyViewController *this = (AcesFlyViewController *) self;

  View *view = $$(View, viewWithResourceName, "ui/play/PlayViewController.json", NULL);
  assert(view);

  $(self, setView, view);
  release(view);

  this->tabViewController = $(alloc(TabViewController), init);
  assert(this->tabViewController);

  addTab(this, _AcesSortieViewController(), "Sortie");

  size_t numLadders;
  Cg_Practice_Ladders(&numLadders);

  if (cgameInfo.practice && numLadders) {
    addTab(this, _AcesCampaignViewController(), "Campaign");
  }

  addTab(this, _AcesJoinViewController(), "Join");
  addTab(this, _AcesCreateServerViewController(), "Host");
  addTab(this, _AcesPilotViewController(), "Pilot");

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
 * @fn Class *AcesFlyViewController::_AcesFlyViewController(void)
 * @memberof AcesFlyViewController
 */
Class *_AcesFlyViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesFlyViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(AcesFlyViewController),
      .interfaceSize = sizeof(AcesFlyViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
