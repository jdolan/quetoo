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

#include "CapsView.h"
#include "MarkersView.h"

#define _Class _CapsView

/**
 * @brief The dashes of a combat air patrol's rim, in points: each dash, and the gap after it; and the
 * most of them that a rim is drawn with, however large it is drawn.
 */
#define CAP_DASH 10.f
#define CAP_GAP 6.f
#define CAP_MAX_DASHES 180

/**
 * @brief The width of a combat air patrol's rim, in points.
 */
#define CAP_RIM 2.f

/**
 * @brief How opaque a combat air patrol's disc is, and its rim, of its color.
 */
#define CAP_FILL_ALPHA .16f
#define CAP_RIM_ALPHA .85f

#pragma mark - View

/**
 * @see View::applyStyle(View *, const Style *)
 */
static void applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  CapsView *this = (CapsView *) self;

  Cg_BindTeamColors(self, style, &this->teamColors);

  const Inlet inlets[] = MakeInlets(
    MakeInlet("x-aces-neutral-color", InletTypeColor, &this->neutral, NULL)
  );

  $(self, bind, inlets, style->attributes);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {

  self = $(self, initWithFrame, NULL);
  if (self) {
    ((CapsView *) self)->neutral = Colors.White;
  }

  return self;
}

/**
 * @return The color, at the opacity.
 */
static SDL_Color withAlpha(SDL_Color color, float alpha) {
  color.a = (Uint8) Clampf(color.a * alpha, 0.f, 255.f);
  return color;
}

/**
 * @brief Draws each combat air patrol that the sheet shows: its disc, and its dashed rim.
 * @see View::render(View *, Renderer *)
 */
static void render(View *self, Renderer *renderer) {

  super(View, self, render, renderer);

  const CapsView *this = (CapsView *) self;

  if (this->scale <= 0.f) {
    return;
  }

  const SDL_Rect frame = $(self, renderFrame);

  CGameCap caps[MAX_CAPS];
  const int32_t count = Cg_FindCaps(caps);

  for (int32_t i = 0; i < count; i++) {
    const CGameCap *cap = &caps[i];

    const float r = cap->radius * this->scale;
    const float cx = frame.x + (cap->origin.x - this->x) * this->scale + frame.w * .5f;
    const float cy = frame.y + (this->y - cap->origin.y) * this->scale + frame.h * .5f;

    // one wholly off the sheet, or too small to see, is not drawn
    if (r < 2.f || cx + r < frame.x || cx - r > frame.x + frame.w || cy + r < frame.y || cy - r > frame.y + frame.h) {
      continue;
    }

    SDL_Color color = this->neutral;
    Cg_TeamColor(cap->team, &this->teamColors, &color);

    // the disc, which the rounded rectangle draws, smoothed, as a circle
    const SDL_Color fill = withAlpha(color, CAP_FILL_ALPHA);
    const SDL_Rect disc = MakeRect(cx - r, cy - r, 2.f * r, 2.f * r);
    $(renderer, drawRoundedRectFilled, &disc, (int) r, &fill);

    // and its rim, dashed, its dashes as near their length as divides it evenly
    const SDL_Color rim = withAlpha(color, CAP_RIM_ALPHA);
    const float circumference = 2.f * (float) M_PI * r;
    const int32_t dashes = Clampf(floorf(circumference / (CAP_DASH + CAP_GAP)), 8.f, CAP_MAX_DASHES);
    const float step = 2.f * (float) M_PI / dashes, dash = step * CAP_DASH / (CAP_DASH + CAP_GAP);

    const float inner = r - CAP_RIM * .5f, outer = r + CAP_RIM * .5f;

    for (int32_t j = 0; j < dashes; j++) {
      const float a = j * step, b = a + dash;
      const SDL_Point points[] = {
        MakePoint(cx + inner * cosf(a), cy + inner * sinf(a)),
        MakePoint(cx + outer * cosf(a), cy + outer * sinf(a)),
        MakePoint(cx + outer * cosf(b), cy + outer * sinf(b)),
        MakePoint(cx + inner * cosf(b), cy + inner * sinf(b)),
      };
      $(renderer, drawPolygonFilled, points, lengthof(points), 0, &rim, NULL);
    }
  }
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->applyStyle = applyStyle;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->render = render;
}

/**
 * @fn Class *CapsView::_CapsView(void)
 * @memberof CapsView
 */
Class *_CapsView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "CapsView",
      .superclass = _View(),
      .instanceSize = sizeof(CapsView),
      .interfaceSize = sizeof(CapsViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
