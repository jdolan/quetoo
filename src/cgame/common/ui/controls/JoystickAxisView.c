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

#include "JoystickAxisView.h"

#define _Class _JoystickAxisView

/**
 * @brief The value of the option that binds the axis to no function.
 */
#define FUNCTION_NONE ANALOG_TOTAL

/**
 * @brief The functions an axis may be bound to, as the Select offers them.
 */
static const struct {
  const char *title;
  ClientAnalog value;
} analogFunctions[] = {
  { "Pitch", ANALOG_PITCH },
  { "Roll", ANALOG_ROLL },
  { "Yaw", ANALOG_YAW },
  { "Throttle", ANALOG_THROTTLE },
  { "Radiator", ANALOG_RADIATOR },
  { "Mixture", ANALOG_MIXTURE },
  { "Flaps", ANALOG_FLAPS },
  { "Move forward", ANALOG_MOVE_FORWARD },
  { "Move right", ANALOG_MOVE_RIGHT },
  { "Move up", ANALOG_MOVE_UP },
  { "Look up and down", ANALOG_LOOK_PITCH },
  { "Look left and right", ANALOG_LOOK_YAW },
};

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  JoystickAxisView *this = (JoystickAxisView *) self;

  release(this->name);
  release(this->position);
  release(this->function);
  release(this->invert);

  super(Object, self, dealloc);
}

#pragma mark - View

/**
 * @see View::respondToEvent(View *, const SDL_Event *)
 * @details The axis's own motion moves its position.
 */
static bool respondToEvent(View *self, const SDL_Event *event) {

  JoystickAxisView *this = (JoystickAxisView *) self;

  bool moved = false;
  switch (event->type) {
    case SDL_EVENT_JOYSTICK_AXIS_MOTION:
      moved = !this->gamepad && event->jaxis.which == this->id && event->jaxis.axis == this->index;
      break;
    case SDL_EVENT_GAMEPAD_AXIS_MOTION:
      moved = this->gamepad && event->gaxis.which == this->id && event->gaxis.axis == this->index;
      break;
    default:
      break;
  }

  if (moved) {
    if (this->calibrating) {
      const float value = cgi.JoystickAxis(this->device, this->axis);
      this->min = Minf(this->min, value);
      this->max = Maxf(this->max, value);
    }
    $(self, updateBindings, NULL);
  }

  return super(View, self, respondToEvent, event);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  JoystickAxisView *this = (JoystickAxisView *) self;

  ClientAxisBinding binding;
  const bool bound = cgi.AxisBinding(this->device, this->axis, &binding);

  // a calibrated axis's slider spans its own travel, so that it reaches both ends
  if (!this->calibrating && bound && binding.max > binding.min) {
    this->position->min = binding.min;
    this->position->max = binding.max;
  } else {
    this->position->min = -1.0;
    this->position->max = 1.0;
  }

  $(this->position, setValue, cgi.JoystickAxis(this->device, this->axis));

  const ClientAnalog function = bound ? binding.function : FUNCTION_NONE;

  const Array *options = (Array *) this->function->options;
  for (size_t i = 0; i < options->count; i++) {
    Option *option = $(options, objectAtIndex, i);
    option->isSelected = (ClientAnalog) (intptr_t) option->value == function;
  }

  Control *invert = (Control *) this->invert;
  const ControlState state = invert->state;

  invert->state = bound && binding.invert ? ControlStateSelected : ControlStateDefault;

  if ((ControlState) invert->state != state) {
    $(invert, stateDidChange);
  }
}

#pragma mark - JoystickAxisView

/**
 * @brief Binds the axis as the row says: to the selected function, reading the way the checkbox
 * says, or to none. A binding the axis has keeps its deadzone, curve and scale.
 */
static void rebind(JoystickAxisView *self) {

  const Option *option = $(self->function, selectedOption);
  const ClientAnalog function = option ? (ClientAnalog) (intptr_t) option->value : FUNCTION_NONE;

  if (function == FUNCTION_NONE) {
    cgi.UnbindAxis(self->device, self->axis);
  } else {
    ClientAxisBinding binding;
    if (!cgi.AxisBinding(self->device, self->axis, &binding)) {
      binding = (ClientAxisBinding) {
        .deadzone = .05f,
        .curve = 1.f,
        .scale = 1.f,
        .min = self->min,
        .max = self->max,
      };
      Str_Copy(binding.device, self->device, sizeof(binding.device));
      Str_Copy(binding.axis, self->axis, sizeof(binding.axis));
    }

    binding.function = function;
    binding.invert = $((Control *) self->invert, isSelected);

    cgi.BindAxis(&binding);
  }

  $((View *) self, updateBindings, NULL);
}

/**
 * @brief SelectDelegate callback.
 */
static void didSelectFunction(Select *select, Option *option) {
  rebind(select->delegate.self);
}

/**
 * @brief CheckboxDelegate callback.
 */
static void didToggleInvert(Checkbox *checkbox) {
  rebind(checkbox->delegate.self);
}

/**
 * @fn JoystickAxisView *JoystickAxisView::initWithAxis(JoystickAxisView *self, const ClientJoystickInfo *info, int32_t index)
 * @memberof JoystickAxisView
 */
/**
 * @fn void JoystickAxisView::beginCalibration(JoystickAxisView *self)
 * @memberof JoystickAxisView
 */
static void beginCalibration(JoystickAxisView *self) {

  self->calibrating = true;
  self->min = self->max = cgi.JoystickAxis(self->device, self->axis);

  $((View *) self, updateBindings, NULL);
}

/**
 * @fn void JoystickAxisView::endCalibration(JoystickAxisView *self)
 * @memberof JoystickAxisView
 */
static void endCalibration(JoystickAxisView *self) {

  if (!self->calibrating) {
    return;
  }

  self->calibrating = false;

  // an axis left alone, or barely moved, keeps the calibration it had
  if (self->max - self->min < .5f) {
    self->min = self->max = 0.f;
  } else {
    ClientAxisBinding binding;
    if (cgi.AxisBinding(self->device, self->axis, &binding)) {
      binding.min = self->min;
      binding.max = self->max;
      cgi.BindAxis(&binding);
    }
  }

  $((View *) self, updateBindings, NULL);
}

static JoystickAxisView *initWithAxis(JoystickAxisView *self, const ClientJoystickInfo *info, int32_t index) {

  self = (JoystickAxisView *) super(StackView, self, initWithFrame, NULL);
  if (self) {

    self->id = info->id;
    self->gamepad = info->gamepad;
    self->index = index;

    Str_Copy(self->device, info->name, sizeof(self->device));
    Str_Copy(self->axis, info->axes[index], sizeof(self->axis));

    self->name = $(alloc(Label), initWithText, info->gamepad ? self->axis : va("Axis %s", self->axis), NULL);
    assert(self->name);

    $((View *) self->name, addClassName, "axisName");
    $((View *) self, addSubview, (View *) self->name);

    self->position = $(alloc(Slider), initWithFrame, NULL);
    assert(self->position);

    self->position->min = -1.0;
    self->position->max = 1.0;
    $(self->position, setLabelFormat, "%0.2f");

    // it shows where the axis is, and is not moved by hand
    ((Control *) self->position)->state = ControlStateDisabled;

    $((View *) self, addSubview, (View *) self->position);

    self->function = $(alloc(Select), initWithFrame, NULL);
    assert(self->function);

    $(self->function, addOption, "None", (ident) (intptr_t) FUNCTION_NONE);
    for (size_t i = 0; i < lengthof(analogFunctions); i++) {
      $(self->function, addOption, analogFunctions[i].title, (ident) (intptr_t) analogFunctions[i].value);
    }

    self->function->delegate = (SelectDelegate) {
      .self = self,
      .didSelectOption = didSelectFunction,
    };

    $((View *) self, addSubview, (View *) self->function);

    self->invert = $(alloc(Checkbox), initWithFrame, NULL);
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

  ((ViewInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;

  ((JoystickAxisViewInterface *) clazz->interface)->initWithAxis = initWithAxis;
  ((JoystickAxisViewInterface *) clazz->interface)->beginCalibration = beginCalibration;
  ((JoystickAxisViewInterface *) clazz->interface)->endCalibration = endCalibration;
}

/**
 * @fn Class *JoystickAxisView::_JoystickAxisView(void)
 * @memberof JoystickAxisView
 */
Class *_JoystickAxisView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "JoystickAxisView",
      .superclass = _StackView(),
      .instanceSize = sizeof(JoystickAxisView),
      .interfaceSize = sizeof(JoystickAxisViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
