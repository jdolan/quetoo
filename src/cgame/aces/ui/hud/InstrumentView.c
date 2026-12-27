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

#pragma mark - CounterView

/**
 * @brief Sets or clears the class on the view.
 */
static void setClassName(View *view, const char *className, bool on) {

  if (on && !$(view, hasClassName, className)) {
    $(view, addClassName, className);
  } else if (!on && $(view, hasClassName, className)) {
    $(view, removeClassName, className);
  }
}

/**
 * @brief Tints the engine's readings for the stylesheet: the RPM `rich` or `lean`, as the mixture lever sets it
 * once the engine runs, from where its smoke and its cough begin; and the temperature `hot` or `cold`, outside
 * the engine's band. Slight, and gone when the engine is right, so that a pilot reads the fault before the
 * engine is damaged by it. The other instruments have none.
 */
static void tintEngineReadings(CounterView *self, const PlayerState *ps) {

  const InstrumentView *this = (InstrumentView *) self;
  View *view = (View *) self;

  bool rich = false, lean = false, hot = false, cold = false;

  const bool own = !ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE];
  if (own && Cg_HasInstruments(ps) && ps->stats[STAT_ENGINE_RPM] > 0) {
    const PMoveAircraft *a = Pm_Aircraft(ps->stats[STAT_AIRCRAFT]);

    if (this->instrument == INSTRUMENT_RPM) {
      const float excess = Cg_OwnMixtureExcess(a);
      rich = excess > CG_SOOT_FROM;
      lean = excess < -CG_MISFIRE_LEAN_FROM;
    } else if (this->instrument == INSTRUMENT_TEMPERATURE) {
      const float temperature = ps->stats[STAT_ENGINE_TEMPERATURE] / 10.f;
      hot = temperature > a->temperatureMax;
      cold = temperature < a->temperatureMin;
    }
  }

  setClassName(view, "rich", rich);
  setClassName(view, "lean", lean);
  setClassName(view, "hot", hot);
  setClassName(view, "cold", cold);
}

/**
 * @brief Reads the instrument, in the units that the player reads: the airspeed, the compass heading in
 * degrees from north, the altitude, the bullets or the bombs left, the fuel left, the engine's speed in
 * RPM, or its temperature. The engine's health and the pilot's are never shown: a failing
 * engine shows in its speed and its heat, and a wounded pilot in how the aircraft answers them.
 */
static const char *textForFrame(CounterView *self, const ClientFrame *frame) {

  const InstrumentView *this = (InstrumentView *) self;
  const PlayerState *ps = &frame->ps;

  if (!Cg_HasInstruments(ps)) {
    return " ";
  }

  const bool imperial = Cg_ImperialUnits();

  switch (this->instrument) {
    case INSTRUMENT_AIRSPEED:
      // the speed through the air, which the aircraft flies by, and not over the ground
      Str_Copy(self->text, Cg_SpeedText(Cg_Airspeed(), imperial), sizeof(self->text));
      break;
    case INSTRUMENT_HEADING: {
      const int32_t heading = (int32_t) lroundf(90.f - ps->pmState.viewAngles.y);
      snprintf(self->text, sizeof(self->text), "%03d", ((heading % 360) + 360) % 360);
      break;
    }
    case INSTRUMENT_ALTITUDE:
      Str_Copy(self->text, Cg_HeightText(ps->pmState.origin.z, imperial), sizeof(self->text));
      break;
    case INSTRUMENT_BULLETS:
      snprintf(self->text, sizeof(self->text), "%d", ps->inventory[AMMO_BULLETS]);
      break;
    case INSTRUMENT_BOMBS:
      snprintf(self->text, sizeof(self->text), "%d", ps->inventory[AMMO_BOMBS]);
      break;
    case INSTRUMENT_FUEL:
      Str_Copy(self->text, Cg_FuelText(ps->inventory[AMMO_FUEL] / 10.f, imperial), sizeof(self->text));
      break;
    case INSTRUMENT_RPM:
      snprintf(self->text, sizeof(self->text), "%d", ps->stats[STAT_ENGINE_RPM]);
      break;
    case INSTRUMENT_TEMPERATURE:
      Str_Copy(self->text, Cg_TemperatureText(ps->stats[STAT_ENGINE_TEMPERATURE] / 10.f, imperial), sizeof(self->text));
      break;
    case INSTRUMENT_SCORE:
      snprintf(self->text, sizeof(self->text), "%d", ps->stats[STAT_SCORE]);
      break;
  }

  tintEngineReadings(self, ps);

  return self->text;
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;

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
