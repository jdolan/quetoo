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

#include "BindTextView.h"

#define _Class _BindTextView

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  BindTextView *this = (BindTextView *) self;

  free(this->bind);

  super(Object, self, dealloc);
}

#pragma mark - View

/**
 * @see View::awakeWithDictionary(View *, const Dictionary *)
 */
static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  BindTextView *this = (BindTextView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("bind", InletTypeCharacters, &this->bind, NULL)
  );

  $(self, bind, inlets, dictionary);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((BindTextView *) self, initWithBind, NULL);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  BindTextView *this = (BindTextView *) self;
  if (this->bind) {

    Array *keys = $$(Array, array);
    SDL_Scancode key = SDL_SCANCODE_UNKNOWN;
    while (true) {
      key = cgi.KeyForBind(key, ((BindTextView *) this)->bind);
      if (key == SDL_SCANCODE_UNKNOWN) {
        break;
      }

      $(keys, addObject, str(cgi.KeyName(key)));
    }

    String *keyNames = $((Array *) keys, componentsJoinedByCharacters, ", ");

    $((TextView *) self, setDefaultText, keyNames->chars);

    release(keyNames);
    release(keys);

  } else {
    $((TextView *) self, setDefaultText, NULL);
  }
}

#pragma mark - Control

/**
 * @return True if the scancode is Shift, Ctrl or Alt.
 */
static bool isModifier(SDL_Scancode key) {

  switch (key) {
    case SDL_SCANCODE_LSHIFT:
    case SDL_SCANCODE_RSHIFT:
    case SDL_SCANCODE_LCTRL:
    case SDL_SCANCODE_RCTRL:
    case SDL_SCANCODE_LALT:
    case SDL_SCANCODE_RALT:
      return true;
    default:
      return false;
  }
}

/**
 * @brief Binds, or with Backspace unbinds, the captured key, then ends the capture.
 */
static void bindCapturedKey(BindTextView *this, SDL_Scancode key, int32_t mods) {

  if (key == SDL_SCANCODE_BACKSPACE) {
    key = SDL_SCANCODE_UNKNOWN;
    while (true) {
      key = cgi.KeyForBind(key, this->bind);
      if (key == SDL_SCANCODE_UNKNOWN) {
        break;
      }

      cgi.BindKey(key, NULL);
    }
  } else {
    cgi.BindKey(KEY_CHORD(key, mods), this->bind);
  }

  if (this->textView.delegate.didEndEditing) {
    this->textView.delegate.didEndEditing(&this->textView);
  }
}

/**
 * @see Control::captureEvent(Control *, const SDL_Event *)
 */
static bool captureEvent(Control *self, const SDL_Event *event) {

  BindTextView *this = (BindTextView *) self;

  if (!(self->state & ControlStateFocused)) {
    this->pendingModifier = SDL_SCANCODE_UNKNOWN;
    return super(Control, self, captureEvent, event);
  }

  // a modifier is held back until it is released, so that a later key can chord with it
  if (event->type == SDL_EVENT_KEY_UP && this->pendingModifier != SDL_SCANCODE_UNKNOWN &&
      event->key.scancode == this->pendingModifier) {
    bindCapturedKey(this, this->pendingModifier, 0);
    this->pendingModifier = SDL_SCANCODE_UNKNOWN;
    self->state &= ~ControlStateFocused;
    return true;
  }

  if (event->type == SDL_EVENT_KEY_DOWN || event->type == SDL_EVENT_MOUSE_BUTTON_DOWN) {

    SDL_Scancode key;
    SDL_Keymod held;
    if (event->type == SDL_EVENT_KEY_DOWN) {
      key = event->key.scancode;
      held = event->key.mod;
    } else {
      key = SDL_SCANCODE_MOUSE1 + (event->button.button - 1);
      held = SDL_GetModState();
    }

    if (isModifier(key)) {
      this->pendingModifier = key;
      return true;
    }

    this->pendingModifier = SDL_SCANCODE_UNKNOWN;

    if (key != SDL_SCANCODE_ESCAPE) {

      int32_t mods = 0;
      mods |= (held & SDL_KMOD_SHIFT) ? KEY_MOD_SHIFT : 0;
      mods |= (held & SDL_KMOD_CTRL) ? KEY_MOD_CTRL : 0;
      mods |= (held & SDL_KMOD_ALT) ? KEY_MOD_ALT : 0;

      bindCapturedKey(this, key, mods);
    }

    self->state &= ~ControlStateFocused;
    return true;
  }

  return super(Control, self, captureEvent, event);
}

#pragma mark - BindTextView

/**
 * @fn BindTextView *BindTextView::initWithBind(BindTextView *self, const char *bind)
 *
 * @memberof BindTextView
 */
static BindTextView *initWithBind(BindTextView *self, const char *bind) {

  self = (BindTextView *) super(TextView, self, initWithFrame, NULL);
  if (self) {

    self->bind = Str_Duplicate(bind ?: "");
    assert(self->bind);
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

  ((ControlInterface *) clazz->interface)->captureEvent = captureEvent;

  ((BindTextViewInterface *) clazz->interface)->initWithBind = initWithBind;
}

/**
 * @fn Class *BindTextView::_BindTextView(void)
 * @memberof BindTextView
 */
Class *_BindTextView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "BindTextView",
      .superclass = _TextView(),
      .instanceSize = sizeof(BindTextView),
      .interfaceSize = sizeof(BindTextViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
