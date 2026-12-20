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

#include "CvarSlider.h"

#define _Class _CvarSlider

/**
 * @return The label format that shows a value of the given step as it is, with as many decimals as
 * the step has, or `NULL` for a slider without one, which keeps the Slider's.
 */
static const char *labelFormatForStep(double step) {

  if (step >= 1.0) {
    return "%g";
  }

  if (step > 0.0) {
    int32_t decimals = 1;
    while (decimals < 6 && fabs(step * pow(10.0, decimals) - round(step * pow(10.0, decimals))) > 1e-6) {
      decimals++;
    }

    return va("%%.%df", decimals);
  }

  return NULL;
}

#pragma mark - View

/**
 * @see View::awakeWithDictionary(View *, const Dictionary *)
 * @details A layout's own `labelFormat`, which may carry a unit, wins over the step's.
 */
static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  CvarSlider *this = (CvarSlider *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("var", InletTypeApplicationDefined, &this->var, Cg_BindCvar)
  );

  $(self, bind, inlets, dictionary);

  if (!$(dictionary, objectForKeyPath, "labelFormat")) {
    const char *labelFormat = labelFormatForStep(this->slider.step);
    if (labelFormat) {
      $((Slider *) this, setLabelFormat, labelFormat);
    }
  }
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((CvarSlider *) self, initWithVariable, NULL, 0.0, 0.0, 0.0);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  CvarSlider *this = (CvarSlider *) self;

  if (this->var) {
    $((Slider *) this, setValue, this->var->value);
  }
}

#pragma mark - Slider

/**
 * @see Slider::setValue(Slider *, double)
 */
static void setValue(Slider *self, double value) {

  const double previous = self->value;

  super(Slider, self, setValue, value);

  // write what the Slider actually settled on, not the requested value: it may have been
  // clamped to min/max, or snapped to an entry of a non-linear `values` table. Writing only
  // on a change also spares CVAR_DEVELOPER variables a rejection notice on every refresh.

  const CvarSlider *this = (CvarSlider *) self;
  if (this->var && self->value != previous) {
    cgi.SetCvarValue(this->var->name, self->value);
  }
}

#pragma mark - CvarSlider

/**
 * @fn CvarSlider *CvarSlider::initWithVariable(CvarSlider *self, Cvar *var, double min, double max, double step)
 *
 * @memberof CvarSlider
 */
static CvarSlider *initWithVariable(CvarSlider *self, Cvar *var, double min, double max, double step) {

  self = (CvarSlider *) super(Slider, self, initWithFrame, NULL);
  if (self) {

    self->var = var;

    Slider *this = (Slider *) self;

    this->min = min;
    this->max = max;
    this->step = step;
    this->snapToStep = true;

    const char *labelFormat = labelFormatForStep(step);
    if (labelFormat) {
      $(this, setLabelFormat, labelFormat);
    }
  }

  return self;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;

  ((SliderInterface *) clazz->interface)->setValue = setValue;

  ((CvarSliderInterface *) clazz->interface)->initWithVariable = initWithVariable;
}

/**
 * @fn Class *CvarSlider::_CvarSlider(void)
 * @memberof CvarSlider
 */
Class *_CvarSlider(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "CvarSlider",
      .superclass = _Slider(),
      .instanceSize = sizeof(CvarSlider),
      .interfaceSize = sizeof(CvarSliderInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
