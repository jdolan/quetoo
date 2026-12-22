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

#include "ConsumableView.h"

#define _Class _ConsumableView

#pragma mark - View

static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  ConsumableView *this = (ConsumableView *) self;

  bool gauge = false;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("gauge", InletTypeBool, &gauge, NULL)
  );

  $(self, bind, inlets, dictionary);

  if (gauge && this->gauge == NULL) {
    this->gauge = (GaugeView *) $((View *) alloc(GaugeView), initWithFrame, NULL);

    $(self, addSubview, (View *) this->gauge);
    release(this->gauge);
  }
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return super(View, self, init);
}

/**
 * @brief Fills the gauge with what is left of the aircraft's full load: the bullets that all of its
 * guns hold, the bombs that it can carry, or the fuel that its tank holds, of which the pilot may have
 * taken only some.
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  if (data == NULL) {
    return;
  }

  ConsumableView *this = (ConsumableView *) self;
  const PlayerState *ps = &((const ClientFrame *) data)->ps;

  const int32_t index = ps->stats[STAT_AIRCRAFT];
  const PMoveAircraft *a = index >= 0 && index < Pm_NumAircraft() ? Pm_Aircraft(index) : NULL;

  int32_t count = 0, capacity = 0;

  switch (this->instrumentView.instrument) {
    case INSTRUMENT_BULLETS:
      count = ps->inventory[AMMO_BULLETS];
      capacity = a ? a->bullets * a->numGuns : 0;
      break;
    case INSTRUMENT_BOMBS:
      count = ps->inventory[AMMO_BOMBS];
      // the largest of its loads: a smaller load, or a half, reads as a share of it
      capacity = a ? Pm_MaxBombs(a) : 0;
      break;
    case INSTRUMENT_FUEL:
      // in decilitres, as the inventory counts it
      count = ps->inventory[AMMO_FUEL];
      capacity = a ? (int32_t) lroundf(a->fuel * 10.f) : 0;
      break;
    default:
      break;
  }

  if (this->gauge) {
    this->gauge->fraction = capacity > 0 ? Clampf(count / (float) capacity, 0.f, 1.f) : 0.f;
  }

  const bool empty = count <= 0;

  if (empty != $(self, hasClassName, "empty")) {
    if (empty) {
      $(self, addClassName, "empty");
    } else {
      $(self, removeClassName, "empty");
    }
  }
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {
  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;
}

Class *_ConsumableView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "ConsumableView",
      .superclass = _InstrumentView(),
      .instanceSize = sizeof(ConsumableView),
      .interfaceSize = sizeof(ConsumableViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
