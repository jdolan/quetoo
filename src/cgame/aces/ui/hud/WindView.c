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

#include "InstrumentView.h"
#include "WindView.h"

#define _Class _WindView

/**
 * @brief How long, in seconds, the wind that the indicator shows takes to follow the wind at the
 * aircraft, so that gusts and turbulence do not make the arrow jitter.
 */
#define CG_WIND_SMOOTHING 1.2f

#pragma mark - View

static View *init(View *self) {

  WindView *this = (WindView *) $((CounterView *) self, initWithCaption, NULL, COUNTER_VIEW_NO_STAT);
  if (this) {

    // the arrow sits inline, before the speed, so that the wind reads as tall as the instruments beside it
    StackView *reading = $(alloc(StackView), initWithFrame, NULL);
    $((View *) reading, addClassName, "reading");

    this->arrow = (WindArrowView *) $((View *) alloc(WindArrowView), initWithFrame, NULL);

    $((View *) reading, addSubview, (View *) this->arrow);
    $((View *) reading, addSubview, (View *) this->counterView.value);
    $((View *) this, addSubview, (View *) reading);

    release(this->arrow);
    release(reading);
  }

  return (View *) this;
}

#pragma mark - CounterView

static const char *textForFrame(CounterView *self, const ClientFrame *frame) {

  WindView *this = (WindView *) self;
  const PlayerState *ps = &frame->ps;

  if (!Cg_HasInstruments(ps)) {
    this->arrow->calm = true;
    return " ";
  }

  // the wind at the aircraft's own position and height above the ground
  const Vec3 origin = ps->pmState.origin;
  const CollisionTrace ground = cgi.Trace(origin, Vec3_Fmaf(origin, -300.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  Pm_SetWindTime(cgi.client->time);
  const Vec3 wind = Pm_WindAt(origin, ground.startSolid ? 0.f : ground.fraction * 300.f);

  if (this->primed) {
    const float dt = cgi.client->frameMsec / 1000.f;
    this->wind = Vec3_Mix(this->wind, wind, 1.f - expf(-dt / CG_WIND_SMOOTHING));
  } else {
    this->wind = wind;
    this->primed = true;
  }

  const float speed = hypotf(this->wind.x, this->wind.y);

  this->arrow->calm = speed < .3f;
  if (this->arrow->calm) {
    snprintf(self->text, sizeof(self->text), "calm");
    return self->text;
  }

  // relative to its nose: the way the wind blows, less the way the aircraft points
  const float blowing = atan2f(this->wind.y, this->wind.x);
  this->arrow->angle = blowing - Radians(ps->pmState.viewAngles.y);

  snprintf(self->text, sizeof(self->text), "%d km/h", (int32_t) lroundf(speed * 3.6f));
  return self->text;
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->init = init;

  ((CounterViewInterface *) clazz->interface)->textForFrame = textForFrame;
}

Class *_WindView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "WindView",
      .superclass = _CounterView(),
      .instanceSize = sizeof(WindView),
      .interfaceSize = sizeof(WindViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
