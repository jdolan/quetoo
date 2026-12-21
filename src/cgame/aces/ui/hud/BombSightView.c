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

#include "BombSightView.h"

#define _Class _BombSightView

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  BombSightView *this = (BombSightView *) self;

  release(this->lens);

  super(Object, self, dealloc);
}

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {

  self = $(self, initWithFrame, NULL);
  if (self) {
    BombSightView *this = (BombSightView *) self;

    this->lens = $(alloc(ImageView), initWithFrame, NULL);
    assert(this->lens);

    this->lens->color = Colors.White;

    $(self, addSubview, (View *) this->lens);
    $(self, setVisibility, ViewVisibilityHidden);
  }

  return self;
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  BombSightView *this = (BombSightView *) self;

  if (data == NULL) {
    SDL_Surface *surface = cgi.LoadSurface("pics/bombsight");
    if (surface) {
      $(this->lens, setImageWithSurface, surface);
      SDL_DestroySurface(surface);
    } else {
      Cg_Warn("Failed to load pics/bombsight\n");
    }
    return;
  }

  const bool sighting = Cg_BombSighting() && this->lens->image;

  $(self, setVisibility, sighting ? ViewVisibilityVisible : ViewVisibilityHidden);

  if (!sighting) {
    return;
  }

  // the middle of the lens, as much of it as the screen's shape allows, so that its field is round
  const SDL_Size size = $(this->lens->image, size);
  const SDL_Rect frame = self->frame;

  float w = size.w, h = size.h;
  if (frame.w > 0 && frame.h > 0) {
    const float aspect = frame.w / (float) frame.h;
    if (aspect > w / h) {
      h = w / aspect;
    } else {
      w = h * aspect;
    }
  }

  this->lens->region = (SDL_Rect) {
    .x = (int32_t) lroundf(.5f * (size.w - w)),
    .y = (int32_t) lroundf(.5f * (size.h - h)),
    .w = Maxi(1, (int32_t) lroundf(w)),
    .h = Maxi(1, (int32_t) lroundf(h)),
  };
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;
}

/**
 * @fn Class *BombSightView::_BombSightView(void)
 * @memberof BombSightView
 */
Class *_BombSightView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "BombSightView",
      .superclass = _View(),
      .instanceSize = sizeof(BombSightView),
      .interfaceSize = sizeof(BombSightViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
