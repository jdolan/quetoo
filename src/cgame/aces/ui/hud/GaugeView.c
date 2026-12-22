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

#include "GaugeView.h"

#define _Class _GaugeView

#pragma mark - View

static void render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  const GaugeView *this = (GaugeView *) self;

  SDL_Rect frame = $(self, renderFrame);
  frame.w = (int) lroundf(frame.w * Clampf(this->fraction, 0.f, 1.f));

  if (frame.w > 0) {
    $(renderer, drawRectFilled, &frame, &this->color);
  }
}

/**
 * @brief Binds the color of what is left from the computed style.
 */
static void applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  GaugeView *this = (GaugeView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("color", InletTypeColor, &this->color, NULL)
  );

  $(self, bind, inlets, style->attributes);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return $(self, initWithFrame, NULL);
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->applyStyle = applyStyle;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->render = render;
}

Class *_GaugeView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "GaugeView",
      .superclass = _View(),
      .instanceSize = sizeof(GaugeView),
      .interfaceSize = sizeof(GaugeViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
