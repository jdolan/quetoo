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

#include "AcesBotCollectionItemView.h"

#define _Class _AcesBotCollectionItemView

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AcesBotCollectionItemView *this = (AcesBotCollectionItemView *) self;

  release(this->card);
  release(this->name);
  release(this->aircraft);
  release(this->skill);

  super(Object, self, dealloc);
}

#pragma mark - AcesBotCollectionItemView

/**
 * @fn AcesBotCollectionItemView *AcesBotCollectionItemView::initWithFrame(AcesBotCollectionItemView *self, const SDL_Rect *frame)
 * @memberof AcesBotCollectionItemView
 */
static AcesBotCollectionItemView *initWithFrame(AcesBotCollectionItemView *self, const SDL_Rect *frame) {

  self = (AcesBotCollectionItemView *) super(CollectionItemView, self, initWithFrame, frame);
  if (self) {

    self->card = $(alloc(StackView), initWithFrame, NULL);
    assert(self->card);

    $((View *) self->card, addClassName, "botCard");

    self->name = $(alloc(Text), initWithText, NULL, NULL);
    assert(self->name);

    $((View *) self->name, addClassName, "botName");

    self->aircraft = $(alloc(Text), initWithText, NULL, NULL);
    assert(self->aircraft);

    $((View *) self->aircraft, addClassName, "botAircraft");

    self->skill = $(alloc(ProgressBar), initWithFrame, NULL);
    assert(self->skill);

    self->skill->min = 0.0;
    self->skill->max = 1.0;

    $(self->skill, setLabelFormat, "");

    $((View *) self->card, addSubview, (View *) self->name);
    $((View *) self->card, addSubview, (View *) self->aircraft);
    $((View *) self->card, addSubview, (View *) self->skill);

    $((View *) self, addSubview, (View *) self->card);
  }

  return self;
}

/**
 * @fn void AcesBotCollectionItemView::setBot(AcesBotCollectionItemView *self, const char *name, const char *aircraft, float skill)
 * @memberof AcesBotCollectionItemView
 */
static void setBot(AcesBotCollectionItemView *self, const char *name, const char *aircraft, float skill) {

  $(self->name, setText, name);
  $(self->aircraft, setText, aircraft);
  $(self->skill, setValue, skill);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((AcesBotCollectionItemViewInterface *) clazz->interface)->initWithFrame = initWithFrame;
  ((AcesBotCollectionItemViewInterface *) clazz->interface)->setBot = setBot;
}

/**
 * @fn Class *AcesBotCollectionItemView::_AcesBotCollectionItemView(void)
 * @memberof AcesBotCollectionItemView
 */
Class *_AcesBotCollectionItemView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesBotCollectionItemView",
      .superclass = _CollectionItemView(),
      .instanceSize = sizeof(AcesBotCollectionItemView),
      .interfaceSize = sizeof(AcesBotCollectionItemViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
