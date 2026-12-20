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

#include "CvarToggleSwitch.h"

#define _Class _CvarToggleSwitch

#pragma mark - View

/**
 * @see View::awakeWithDictionary(View *, const Dictionary *)
 */
static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  CvarToggleSwitch *this = (CvarToggleSwitch *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("var", InletTypeApplicationDefined, &this->var, Cg_BindCvar)
  );

  $(self, bind, inlets, dictionary);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((CvarToggleSwitch *) self, initWithVariable, NULL);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  Control *this = (Control *) self;

  const ControlState state = this->state;

  const Cvar *var = ((CvarToggleSwitch *) self)->var;
  if (var) {

    this->state = var->value ? ControlStateSelected : ControlStateDefault;

    if ((ControlState) this->state != state) {
      $(this, stateDidChange);
    }
  }
}

#pragma mark - CvarToggleSwitch

/**
 * @brief CheckboxDelegate.
 */
void cvarToggleSwitchDidToggle(Checkbox *checkbox) {

  const CvarToggleSwitch *this = (CvarToggleSwitch *) checkbox;

  if (this->var) {
    cgi.SetCvarInteger(this->var->name, $((Control *) this, isSelected));
  }
}

/**
 * @fn CvarToggleSwitch *CvarToggleSwitch::initWithVariable(CvarToggleSwitch *self, Cvar *var)
 *
 * @memberof CvarToggleSwitch
 */
static CvarToggleSwitch *initWithVariable(CvarToggleSwitch *self, Cvar *var) {

  self = (CvarToggleSwitch *) super(ToggleSwitch, self, initWithFrame, NULL);
  if (self) {

    self->var = var;

    self->toggleSwitch.checkbox.delegate.didToggle = cvarToggleSwitchDidToggle;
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

  ((CvarToggleSwitchInterface *) clazz->interface)->initWithVariable = initWithVariable;
}

/**
 * @fn Class *CvarToggleSwitch::_CvarToggleSwitch(void)
 * @memberof CvarToggleSwitch
 */
Class *_CvarToggleSwitch(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "CvarToggleSwitch",
      .superclass = _ToggleSwitch(),
      .instanceSize = sizeof(CvarToggleSwitch),
      .interfaceSize = sizeof(CvarToggleSwitchInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class

