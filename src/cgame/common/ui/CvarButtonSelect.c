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

#include "CvarButtonSelect.h"

#define _Class _CvarButtonSelect

#pragma mark - View

/**
 * @see View::awakeWithDictionary(View *, const Dictionary *)
 */
static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  CvarButtonSelect *this = (CvarButtonSelect *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("expectsStringValue", InletTypeBool, &this->expectsStringValue, NULL),
    MakeInlet("var", InletTypeApplicationDefined, &this->var, Cg_BindCvar)
  );

  $(self, bind, inlets, dictionary);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((CvarButtonSelect *) self, initWithVariable, NULL);
}

/**
 * @return The string value of the Option, for a variable that expects one.
 */
static const char *stringValue(const Option *option) {
  return option->value ?: option->title->text;
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  CvarButtonSelect *this = (CvarButtonSelect *) self;

  if (this->var) {
    const Array *options = this->buttonSelect.options;
    for (size_t i = 0; i < options->count; i++) {

      Option *option = $(options, objectAtIndex, i);
      if (this->expectsStringValue) {
        $(option, setSelected, !Str_Compare(stringValue(option), this->var->string));
      } else {
        $(option, setSelected, (intptr_t) option->value == this->var->integer);
      }
    }
  }
}

#pragma mark - ButtonSelect

/**
 * @see ButtonSelect::selectOption(ButtonSelect *, Option *)
 */
static void selectOption(ButtonSelect *self, Option *option) {

  super(ButtonSelect, self, selectOption, option);

  const CvarButtonSelect *this = (CvarButtonSelect *) self;

  if (option && this->var) {
    if (this->expectsStringValue) {
      cgi.SetCvarString(this->var->name, stringValue(option));
    } else {
      cgi.SetCvarInteger(this->var->name, (int32_t) (intptr_t) option->value);
    }
  }
}

#pragma mark - CvarButtonSelect

/**
 * @fn CvarButtonSelect *CvarButtonSelect::initWithVariable(CvarButtonSelect *self, Cvar *var)
 * @memberof CvarButtonSelect
 */
static CvarButtonSelect *initWithVariable(CvarButtonSelect *self, Cvar *var) {

  self = (CvarButtonSelect *) super(ButtonSelect, self, initWithFrame, NULL);
  if (self) {
    self->var = var;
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

  ((ButtonSelectInterface *) clazz->interface)->selectOption = selectOption;

  ((CvarButtonSelectInterface *) clazz->interface)->initWithVariable = initWithVariable;
}

/**
 * @fn Class *CvarButtonSelect::_CvarButtonSelect(void)
 * @memberof CvarButtonSelect
 */
Class *_CvarButtonSelect(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "CvarButtonSelect",
      .superclass = _ButtonSelect(),
      .instanceSize = sizeof(CvarButtonSelect),
      .interfaceSize = sizeof(CvarButtonSelectInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
