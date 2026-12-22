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

#include "WindArrowView.h"

#define _Class _WindArrowView

#pragma mark - View

static void render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  const WindArrowView *this = (WindArrowView *) self;
  if (this->calm) {
    return;
  }

  const SDL_Rect frame = $(self, renderFrame);

  const float cx = frame.x + .5f * frame.w, cy = frame.y + .5f * frame.h;
  const float r = .45f * Minf(frame.w, frame.h);

  // on the screen, up is the way the aircraft flies, and its right is to the right
  const Vec2 d = MakeVec2(-sinf(this->angle), -cosf(this->angle));
  const Vec2 p = MakeVec2(-d.y, d.x);

  const Vec2 tip = MakeVec2(cx + d.x * r, cy + d.y * r);
  const Vec2 tail = MakeVec2(cx - d.x * r, cy - d.y * r);
  const Vec2 base = MakeVec2(tip.x - d.x * .6f * r, tip.y - d.y * .6f * r);

  #define WIND_POINT(origin, side) ((SDL_Point) { (int) lroundf((origin).x + p.x * (side)), (int) lroundf((origin).y + p.y * (side)) })

  const SDL_Point head[] = { WIND_POINT(tip, 0.f), WIND_POINT(base, .38f * r), WIND_POINT(base, -.38f * r) };
  const SDL_Point shaft[] = { WIND_POINT(tail, .1f * r), WIND_POINT(base, .1f * r), WIND_POINT(base, -.1f * r), WIND_POINT(tail, -.1f * r) };

  #undef WIND_POINT

  $(renderer, drawPolygonFilled, shaft, 4, 0, &this->color, NULL);
  $(renderer, drawPolygonFilled, head, 3, 0, &this->color, NULL);
}

/**
 * @brief Binds the arrow's color from the computed style.
 */
static void applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  WindArrowView *this = (WindArrowView *) self;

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

Class *_WindArrowView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "WindArrowView",
      .superclass = _View(),
      .instanceSize = sizeof(WindArrowView),
      .interfaceSize = sizeof(WindArrowViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
