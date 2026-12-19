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

/**
 * @see InstrumentView.h
 */
bool Cg_HasInstruments(const PlayerState *ps) {
  return !ps->stats[STAT_SPECTATOR] || ps->stats[STAT_CHASE];
}

#define _Class _InstrumentView

static const EnumName instrumentNames[] = MakeEnumNames(
  MakeEnumAlias(INSTRUMENT_AIRSPEED, airspeed),
  MakeEnumAlias(INSTRUMENT_HEADING, heading),
  MakeEnumAlias(INSTRUMENT_ALTITUDE, altitude),
  MakeEnumAlias(INSTRUMENT_BULLETS, bullets),
  MakeEnumAlias(INSTRUMENT_BOMBS, bombs),
  MakeEnumAlias(INSTRUMENT_FUEL, fuel),
  MakeEnumAlias(INSTRUMENT_RPM, rpm),
  MakeEnumAlias(INSTRUMENT_TEMPERATURE, temperature),
  MakeEnumAlias(INSTRUMENT_SCORE, score)
);

#pragma mark - View

static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  InstrumentView *this = (InstrumentView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("instrument", InletTypeEnum, &this->instrument, (ident) instrumentNames)
  );

  $(self, bind, inlets, dictionary);
}

static View *init(View *self) {
  return (View *) $((CounterView *) self, initWithCaption, NULL, COUNTER_VIEW_NO_STAT);
}

/**
 * @brief Hides the instrument while there is no aircraft to read, so that its card is not left empty.
 */
static void updateBindings(View *self, ident data) {

  if (data) {
    const bool reads = Cg_HasInstruments(&((const ClientFrame *) data)->ps);
    $(self, setVisibility, reads ? ViewVisibilityVisible : ViewVisibilityHidden);
  }

  super(View, self, updateBindings, data);
}

#pragma mark - CounterView

/**
 * @brief Reads the instrument: the airspeed in km/h, the compass heading in degrees from north,
 * the altitude in metres, the bullets or the bombs left, the fuel left in litres, the engine's
 * speed in RPM, or its temperature. The engine's health and the pilot's are never shown: a failing
 * engine shows in its speed and its heat, and a wounded pilot in how the aircraft answers them.
 */
static const char *textForFrame(CounterView *self, const ClientFrame *frame) {

  const InstrumentView *this = (InstrumentView *) self;
  const PlayerState *ps = &frame->ps;

  if (!Cg_HasInstruments(ps)) {
    return " ";
  }

  switch (this->instrument) {
    case INSTRUMENT_AIRSPEED:
      snprintf(self->text, sizeof(self->text), "%d km/h", (int32_t) lroundf(Vec3_Length(ps->pmState.velocity) * 3.6f));
      break;
    case INSTRUMENT_HEADING: {
      const int32_t heading = (int32_t) lroundf(90.f - ps->pmState.viewAngles.y);
      snprintf(self->text, sizeof(self->text), "%03d", ((heading % 360) + 360) % 360);
      break;
    }
    case INSTRUMENT_ALTITUDE:
      snprintf(self->text, sizeof(self->text), "%d m", (int32_t) lroundf(ps->pmState.origin.z));
      break;
    case INSTRUMENT_BULLETS:
      snprintf(self->text, sizeof(self->text), "%d", ps->inventory[AMMO_BULLETS]);
      break;
    case INSTRUMENT_BOMBS:
      snprintf(self->text, sizeof(self->text), "%d", ps->inventory[AMMO_BOMBS]);
      break;
    case INSTRUMENT_FUEL:
      snprintf(self->text, sizeof(self->text), "%d L", ps->inventory[AMMO_FUEL] / 10);
      break;
    case INSTRUMENT_RPM:
      snprintf(self->text, sizeof(self->text), "%d", ps->stats[STAT_ENGINE_RPM]);
      break;
    case INSTRUMENT_TEMPERATURE:
      snprintf(self->text, sizeof(self->text), "%d\u00b0C", (int32_t) lroundf(ps->stats[STAT_ENGINE_TEMPERATURE] / 10.f));
      break;
    case INSTRUMENT_SCORE:
      snprintf(self->text, sizeof(self->text), "%d", ps->stats[STAT_SCORE]);
      break;
  }

  return self->text;
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;

  ((CounterViewInterface *) clazz->interface)->textForFrame = textForFrame;
}

Class *_InstrumentView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "InstrumentView",
      .superclass = _CounterView(),
      .instanceSize = sizeof(InstrumentView),
      .interfaceSize = sizeof(InstrumentViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
