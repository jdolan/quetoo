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

#include <ObjectivelyMVC/Input.h>

#include "HeadTrackingAxisView.h"

#define _Class _HeadTrackingAxisView

/**
 * @brief The slider's range, which is how far a head tracking scalar can scale a pose.
 */
#define MAGNITUDE_MAX 3.0

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  HeadTrackingAxisView *this = (HeadTrackingAxisView *) self;

  release(this->magnitude);
  release(this->invert);

  super(Object, self, dealloc);
}

#pragma mark - Delegates

/**
 * @brief Writes the variable from the slider and the checkbox: the slider's magnitude, negated if
 * the checkbox is selected.
 */
static void writeVariable(const HeadTrackingAxisView *self) {

  if (self->refreshing || !self->var) {
    return;
  }

  const float magnitude = (float) self->magnitude->value;
  const float value = $((Control *) self->invert, isSelected) ? -magnitude : magnitude;

  if (value != self->var->value) {
    cgi.SetCvarValue(self->var->name, value);
  }
}

/**
 * @brief SliderDelegate callback.
 */
static void didSetMagnitude(Slider *slider, double value) {
  writeVariable(slider->delegate.self);
}

/**
 * @brief CheckboxDelegate callback.
 */
static void didToggleInvert(Checkbox *checkbox) {
  writeVariable(checkbox->delegate.self);
}

#pragma mark - View

/**
 * @see View::awakeWithDictionary(View *, const Dictionary *)
 */
static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  HeadTrackingAxisView *this = (HeadTrackingAxisView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("var", InletTypeApplicationDefined, &this->var, Cg_BindCvar)
  );

  $(self, bind, inlets, dictionary);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((HeadTrackingAxisView *) self, initWithVariable, NULL);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  HeadTrackingAxisView *this = (HeadTrackingAxisView *) self;

  this->refreshing = true;

  super(View, self, updateBindings, data);

  if (this->var) {

    // zero has no sign: the checkbox keeps what it had, so that Invert survives a slider at 0
    if (this->var->value != 0.f) {
      Control *invert = (Control *) this->invert;
      const ControlState state = invert->state;

      invert->state = this->var->value < 0.f ? ControlStateSelected : ControlStateDefault;

      if ((ControlState) invert->state != state) {
        $(invert, stateDidChange);
      }
    }

    $(this->magnitude, setValue, fabs(this->var->value));
  }

  this->refreshing = false;
}

#pragma mark - HeadTrackingAxisView

/**
 * @fn HeadTrackingAxisView *HeadTrackingAxisView::initWithVariable(HeadTrackingAxisView *self, Cvar *var)
 * @memberof HeadTrackingAxisView
 */
static HeadTrackingAxisView *initWithVariable(HeadTrackingAxisView *self, Cvar *var) {

  self = (HeadTrackingAxisView *) super(StackView, self, initWithFrame, NULL);
  if (self) {

    self->var = var;

    self->magnitude = $(alloc(Slider), initWithFrame, NULL);
    assert(self->magnitude);

    self->magnitude->min = 0.0;
    self->magnitude->max = MAGNITUDE_MAX;
    self->magnitude->step = 0.05;
    self->magnitude->snapToStep = true;
    $(self->magnitude, setLabelFormat, "%.2f");

    self->magnitude->delegate = (SliderDelegate) {
      .self = self,
      .didSetValue = didSetMagnitude,
    };

    $((View *) self, addSubview, (View *) self->magnitude);

    self->invert = (Checkbox *) $(alloc(ToggleSwitch), initWithFrame, NULL);
    assert(self->invert);

    self->invert->delegate = (CheckboxDelegate) {
      .self = self,
      .didToggle = didToggleInvert,
    };

    Input *input = $(alloc(Input), initWithFrame, NULL);
    assert(input);

    Label *label = $(alloc(Label), initWithText, "Invert", NULL);
    assert(label);

    $(input, setLabel, label);
    $(input, setControl, (Control *) self->invert);

    $((View *) self, addSubview, (View *) input);

    release(label);
    release(input);
  }

  return self;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;

  ((HeadTrackingAxisViewInterface *) clazz->interface)->initWithVariable = initWithVariable;
}

/**
 * @fn Class *HeadTrackingAxisView::_HeadTrackingAxisView(void)
 * @memberof HeadTrackingAxisView
 */
Class *_HeadTrackingAxisView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "HeadTrackingAxisView",
      .superclass = _StackView(),
      .instanceSize = sizeof(HeadTrackingAxisView),
      .interfaceSize = sizeof(HeadTrackingAxisViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
