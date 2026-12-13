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

#include "cl_local.h"

/**
 * @file
 * @brief Joysticks and gamepads. Their buttons and hats are keys, and are bound as any key is.
 * Their axes are bound to analog functions with `bindAxis`, each with its own deadzone, curve,
 * scale and inversion. The client moves and looks by the functions as it does by the keys, and
 * the client game reads the rest, such as a vehicle's controls, from `cl.analog`.
 * @details A gamepad is any device that SDL maps to its standard layout, and its buttons are the
 * `Pad` keys, whichever gamepad presses them. Any other joystick is numbered by its name, in order,
 * so that its buttons keep their numbers as devices come and go, and its axes are bound by its
 * name, so that a stick, a throttle and pedals keep theirs.
 */

/**
 * @brief The axes that may be bound.
 */
#define MAX_AXIS_BINDINGS 32

/**
 * @brief The devices that may be connected at once.
 */
#define MAX_DEVICES 8

/**
 * @brief The device name that binds the axes of whichever gamepad is connected.
 */
#define GAMEPAD "gamepad"

/**
 * @brief An axis bound to an analog function.
 */
typedef struct {
  /**
   * @brief `GAMEPAD`, or a joystick's name.
   */
  char device[MAX_QPATH];

  /**
   * @brief A gamepad axis's name, such as `leftx`, or a joystick axis's number, from 0.
   */
  char axis[MAX_QPATH];

  /**
   * @brief The function the axis is bound to.
   */
  ClientAnalog function;

  /**
   * @brief The fraction of the axis's travel, about its rest, that is read as none.
   */
  float deadzone;

  /**
   * @brief The exponent of the response: 1 is linear, and more is finer about the middle.
   */
  float curve;

  /**
   * @brief The multiple of the response.
   */
  float scale;

  /**
   * @brief True if the axis reads the other way.
   */
  bool invert;
} ClientAxisBinding;

/**
 * @brief A connected joystick, which may be a gamepad.
 */
typedef struct {
  SDL_Joystick *joystick;
  SDL_Gamepad *gamepad;
  const char *name;
} ClientJoystick;

static struct {
  ClientAxisBinding bindings[MAX_AXIS_BINDINGS];
  int32_t numBindings;

  ClientJoystick devices[MAX_DEVICES];
  int32_t numDevices;
} module;

/**
 * @brief The names of the analog functions, as `bindAxis` takes them.
 */
static const char *analogNames[ANALOG_TOTAL] = {
  [ANALOG_MOVE_FORWARD] = "moveForward",
  [ANALOG_MOVE_RIGHT] = "moveRight",
  [ANALOG_MOVE_UP] = "moveUp",
  [ANALOG_LOOK_PITCH] = "lookPitch",
  [ANALOG_LOOK_YAW] = "lookYaw",
  [ANALOG_PITCH] = "pitch",
  [ANALOG_ROLL] = "roll",
  [ANALOG_YAW] = "yaw",
  [ANALOG_THROTTLE] = "throttle",
};

/**
 * @brief Sends a pad or joystick key's change of state, as a key event.
 */
static void Cl_JoystickKey(SDL_Scancode key, bool down) {

  if (cls.keyState.down[key] == down) {
    return;
  }

  const SDL_Event event = {
    .key = {
      .type = down ? SDL_EVENT_KEY_DOWN : SDL_EVENT_KEY_UP,
      .scancode = key,
      .key = SDL_SCANCODE_TO_KEYCODE(key),
    }
  };

  Cl_KeyEvent(&event);
  Cl_UpdateKeyState(&event);
}

/**
 * @brief Releases every pad and joystick key, as their devices are closed.
 */
static void Cl_ReleaseJoystickKeys(void) {

  for (SDL_Scancode key = (SDL_Scancode) SDL_SCANCODE_PAD1; key < MAX_KEYS; key++) {
    Cl_JoystickKey(key, false);
  }
}

/**
 * @brief Orders joysticks by name, and gamepads after them.
 */
static int32_t Cl_RefreshJoysticks_comparator(const void *a, const void *b) {

  const ClientJoystick *ja = a, *jb = b;

  if (!ja->gamepad != !jb->gamepad) {
    return ja->gamepad ? 1 : -1;
  }

  return Str_CaseCompare(ja->name, jb->name);
}

/**
 * @brief Closes the devices, and opens those connected now.
 */
static void Cl_RefreshJoysticks(void) {

  Cl_ReleaseJoystickKeys();

  for (int32_t i = 0; i < module.numDevices; i++) {
    ClientJoystick *device = &module.devices[i];
    if (device->gamepad) {
      SDL_CloseGamepad(device->gamepad);
    } else {
      SDL_CloseJoystick(device->joystick);
    }
  }

  module.numDevices = 0;

  int32_t count = 0;
  SDL_JoystickID *ids = SDL_GetJoysticks(&count);
  if (!ids) {
    Com_Warn("Failed to enumerate joysticks: %s\n", SDL_GetError());
    return;
  }

  for (int32_t i = 0; i < count && module.numDevices < MAX_DEVICES; i++) {
    ClientJoystick *device = &module.devices[module.numDevices];
    memset(device, 0, sizeof(*device));

    if (SDL_IsGamepad(ids[i])) {
      device->gamepad = SDL_OpenGamepad(ids[i]);
      device->joystick = device->gamepad ? SDL_GetGamepadJoystick(device->gamepad) : NULL;
    } else {
      device->joystick = SDL_OpenJoystick(ids[i]);
    }

    if (!device->joystick) {
      Com_Warn("Failed to open joystick %d: %s\n", ids[i], SDL_GetError());
      continue;
    }

    device->name = SDL_GetJoystickName(device->joystick) ?: "Joystick";
    module.numDevices++;
  }

  SDL_free(ids);

  qsort(module.devices, module.numDevices, sizeof(ClientJoystick), Cl_RefreshJoysticks_comparator);

  for (int32_t i = 0; i < module.numDevices; i++) {
    const ClientJoystick *device = &module.devices[i];
    if (device->gamepad) {
      Com_Print("Gamepad: %s\n", device->name);
    } else {
      Com_Print("Joy %d: %s (%d axes, %d buttons, %d hats)\n", i + 1, device->name,
                SDL_GetNumJoystickAxes(device->joystick),
                SDL_GetNumJoystickButtons(device->joystick),
                SDL_GetNumJoystickHats(device->joystick));
    }
  }
}

/**
 * @brief Opens and closes devices as they come and go.
 */
void Cl_JoystickEvent(const SDL_Event *event) {

  switch (event->type) {
    case SDL_EVENT_JOYSTICK_ADDED:
    case SDL_EVENT_JOYSTICK_REMOVED:
    case SDL_EVENT_GAMEPAD_ADDED:
    case SDL_EVENT_GAMEPAD_REMOVED:
      Cl_RefreshJoysticks();
      break;
    default:
      break;
  }
}

/**
 * @return The device that the binding names, or NULL if it is not connected.
 */
static const ClientJoystick *Cl_AxisBindingDevice(const ClientAxisBinding *b) {

  const bool gamepad = !Str_CaseCompare(b->device, GAMEPAD);

  for (int32_t i = 0; i < module.numDevices; i++) {
    const ClientJoystick *device = &module.devices[i];
    if (gamepad ? device->gamepad != NULL : !Str_CaseCompare(b->device, device->name)) {
      return device;
    }
  }

  return NULL;
}

/**
 * @brief Reads a bound axis, and adds its response to its function.
 */
static void Cl_UpdateAxisBinding(const ClientAxisBinding *b) {

  const ClientJoystick *device = Cl_AxisBindingDevice(b);
  if (!device) {
    return;
  }

  float value;
  bool unipolar = false;

  if (device->gamepad && !Str_CaseCompare(b->device, GAMEPAD)) {
    const SDL_GamepadAxis axis = SDL_GetGamepadAxisFromString(b->axis);
    if (axis == SDL_GAMEPAD_AXIS_INVALID) {
      return;
    }
    value = SDL_GetGamepadAxis(device->gamepad, axis) / (float) SDL_JOYSTICK_AXIS_MAX;
    unipolar = axis == SDL_GAMEPAD_AXIS_LEFT_TRIGGER || axis == SDL_GAMEPAD_AXIS_RIGHT_TRIGGER;
  } else {
    const int32_t axis = (int32_t) strtol(b->axis, NULL, 10);
    if (axis < 0 || axis >= SDL_GetNumJoystickAxes(device->joystick)) {
      return;
    }
    value = SDL_GetJoystickAxis(device->joystick, axis) / (float) SDL_JOYSTICK_AXIS_MAX;
  }

  value = Clampf(value, -1.f, 1.f);

  if (b->invert) {
    value = unipolar ? 1.f - value : -value;
  }

  const float deadzone = Clampf(b->deadzone, 0.f, .99f);

  // a throttle rests at its end, and reads from 0 to 1 across its whole travel
  if (b->function == ANALOG_THROTTLE) {
    if (!unipolar) {
      value = (value + 1.f) * .5f;
    }
    value = Maxf(0.f, value - deadzone) / (1.f - deadzone);
    value = powf(value, Maxf(b->curve, .01f));
  } else {
    const float magnitude = Maxf(0.f, fabsf(value) - deadzone) / (1.f - deadzone);
    value = copysignf(powf(magnitude, Maxf(b->curve, .01f)), value);
  }

  cl.analog.value[b->function] += value * b->scale;
  cl.analog.bound[b->function] = true;
}

/**
 * @brief Sends the pad and joystick keys that have changed since the last frame, and reads the
 * bound axes into `cl.analog`.
 */
void Cl_UpdateJoysticks(void) {

  memset(&cl.analog, 0, sizeof(cl.analog));

  if (!module.numDevices) {
    return;
  }

  bool pad[SDL_GAMEPAD_BUTTON_COUNT + 2] = { false };
  int32_t joy = 0;

  for (int32_t i = 0; i < module.numDevices; i++) {
    const ClientJoystick *device = &module.devices[i];

    if (device->gamepad) {
      for (int32_t b = 0; b < SDL_GAMEPAD_BUTTON_COUNT; b++) {
        pad[b] |= SDL_GetGamepadButton(device->gamepad, (SDL_GamepadButton) b);
      }

      // a trigger is a key when it is pulled half way
      const int16_t pulled = SDL_JOYSTICK_AXIS_MAX / 2;
      pad[SDL_GAMEPAD_BUTTON_COUNT + 0] |= SDL_GetGamepadAxis(device->gamepad, SDL_GAMEPAD_AXIS_LEFT_TRIGGER) > pulled;
      pad[SDL_GAMEPAD_BUTTON_COUNT + 1] |= SDL_GetGamepadAxis(device->gamepad, SDL_GAMEPAD_AXIS_RIGHT_TRIGGER) > pulled;
    } else if (joy < MAX_JOYSTICKS) {
      const SDL_Scancode first = SDL_SCANCODE_JOY1 + joy * JOYSTICK_KEYS;

      const int32_t buttons = Mini(SDL_GetNumJoystickButtons(device->joystick), MAX_JOYSTICK_BUTTONS);
      for (int32_t b = 0; b < buttons; b++) {
        Cl_JoystickKey(first + b, SDL_GetJoystickButton(device->joystick, b));
      }

      const uint8_t hat = SDL_GetNumJoystickHats(device->joystick) ? SDL_GetJoystickHat(device->joystick, 0) : SDL_HAT_CENTERED;
      Cl_JoystickKey(first + MAX_JOYSTICK_BUTTONS + 0, hat & SDL_HAT_UP);
      Cl_JoystickKey(first + MAX_JOYSTICK_BUTTONS + 1, hat & SDL_HAT_DOWN);
      Cl_JoystickKey(first + MAX_JOYSTICK_BUTTONS + 2, hat & SDL_HAT_LEFT);
      Cl_JoystickKey(first + MAX_JOYSTICK_BUTTONS + 3, hat & SDL_HAT_RIGHT);

      joy++;
    }
  }

  for (int32_t b = 0; b < (int32_t) lengthof(pad); b++) {
    Cl_JoystickKey(SDL_SCANCODE_PAD1 + b, pad[b]);
  }

  for (int32_t i = 0; i < module.numBindings; i++) {
    Cl_UpdateAxisBinding(&module.bindings[i]);
  }

  // the axes rest while the console, chat or a menu has the keys, as the keys do
  if (cls.keyState.dest != KEY_GAME) {
    memset(cl.analog.value, 0, sizeof(cl.analog.value));
  }
}

/**
 * @return The binding of the device's axis, or NULL.
 */
static ClientAxisBinding *Cl_AxisBinding(const char *device, const char *axis) {

  for (int32_t i = 0; i < module.numBindings; i++) {
    ClientAxisBinding *b = &module.bindings[i];
    if (!Str_CaseCompare(b->device, device) && !Str_CaseCompare(b->axis, axis)) {
      return b;
    }
  }

  return NULL;
}

/**
 * @brief Prints the binding, as the command that binds it.
 */
static void Cl_PrintAxisBinding(const ClientAxisBinding *b) {
  Com_Print("bindAxis \"%s\" %s %s deadzone %g curve %g scale %g invert %d\n",
            b->device, b->axis, analogNames[b->function], b->deadzone, b->curve, b->scale, b->invert);
}

/**
 * @brief Binds an axis of a device to an analog function, with the attributes that follow it.
 */
static void Cl_BindAxis_f(void) {

  if (Cmd_Argc() < 3) {
    Com_Print("Usage: %s <device> <axis> [function [deadzone <d>] [curve <c>] [scale <s>] [invert <0|1>]]\n", Cmd_Argv(0));
    Com_Print("  device: \"" GAMEPAD "\", or a joystick's name, which axisList prints\n");
    Com_Print("  axis: a gamepad axis (leftx, lefty, rightx, righty, lefttrigger, righttrigger), or a joystick axis's number\n");
    Com_Print("  function:");
    for (int32_t i = 0; i < ANALOG_TOTAL; i++) {
      Com_Print(" %s", analogNames[i]);
    }
    Com_Print("\n");
    return;
  }

  const char *device = Cmd_Argv(1);
  const char *axis = Cmd_Argv(2);

  ClientAxisBinding *b = Cl_AxisBinding(device, axis);

  if (Cmd_Argc() == 3) {
    if (b) {
      Cl_PrintAxisBinding(b);
    } else {
      Com_Print("\"%s\" %s is not bound\n", device, axis);
    }
    return;
  }

  int32_t function;
  for (function = 0; function < ANALOG_TOTAL; function++) {
    if (!Str_CaseCompare(Cmd_Argv(3), analogNames[function])) {
      break;
    }
  }

  if (function == ANALOG_TOTAL) {
    Com_Print("\"%s\" isn't an analog function\n", Cmd_Argv(3));
    return;
  }

  ClientAxisBinding binding = {
    .function = (ClientAnalog) function,
    .deadzone = .1f,
    .curve = 1.f,
    .scale = 1.f,
  };

  Str_Copy(binding.device, device, sizeof(binding.device));
  Str_Copy(binding.axis, axis, sizeof(binding.axis));

  for (int32_t i = 4; i < Cmd_Argc(); i += 2) {
    const char *key = Cmd_Argv(i);
    const char *value = Cmd_Argv(i + 1);

    if (!*value) {
      Com_Print("%s has no value\n", key);
      return;
    }

    if (!Str_CaseCompare(key, "deadzone")) {
      binding.deadzone = strtof(value, NULL);
    } else if (!Str_CaseCompare(key, "curve")) {
      binding.curve = strtof(value, NULL);
    } else if (!Str_CaseCompare(key, "scale")) {
      binding.scale = strtof(value, NULL);
    } else if (!Str_CaseCompare(key, "invert")) {
      binding.invert = strtol(value, NULL, 10) != 0;
    } else {
      Com_Print("\"%s\" isn't an axis attribute: deadzone, curve, scale or invert\n", key);
      return;
    }
  }

  if (!b) {
    if (module.numBindings == MAX_AXIS_BINDINGS) {
      Com_Print("No more than %d axes may be bound\n", MAX_AXIS_BINDINGS);
      return;
    }
    b = &module.bindings[module.numBindings++];
  }

  *b = binding;
}

/**
 * @brief Unbinds an axis of a device.
 */
static void Cl_UnbindAxis_f(void) {

  if (Cmd_Argc() != 3) {
    Com_Print("Usage: %s <device> <axis>\n", Cmd_Argv(0));
    return;
  }

  ClientAxisBinding *b = Cl_AxisBinding(Cmd_Argv(1), Cmd_Argv(2));
  if (!b) {
    Com_Print("\"%s\" %s is not bound\n", Cmd_Argv(1), Cmd_Argv(2));
    return;
  }

  *b = module.bindings[--module.numBindings];
}

/**
 * @brief Unbinds every axis.
 */
static void Cl_UnbindAllAxes_f(void) {
  module.numBindings = 0;
}

/**
 * @brief Prints the connected devices, with the names to bind their axes by, and the bindings.
 */
static void Cl_AxisList_f(void) {

  if (!module.numDevices) {
    Com_Print("No joysticks or gamepads are connected\n");
  }

  int32_t joy = 0;
  for (int32_t i = 0; i < module.numDevices; i++) {
    const ClientJoystick *device = &module.devices[i];
    if (device->gamepad) {
      Com_Print("\"%s\": a gamepad, bound as \"" GAMEPAD "\"\n", device->name);
    } else {
      Com_Print("\"%s\": Joy %d, %d axes\n", device->name, ++joy, SDL_GetNumJoystickAxes(device->joystick));
    }
  }

  for (int32_t i = 0; i < module.numBindings; i++) {
    Cl_PrintAxisBinding(&module.bindings[i]);
  }
}

/**
 * @brief Writes the axis bindings to the configuration. Unbinding them all first keeps a default
 * binding the player removed from returning.
 */
void Cl_WriteAxisBindings(File *f) {

  Fs_Print(f, "unbindAllAxes\n");

  for (int32_t i = 0; i < module.numBindings; i++) {
    const ClientAxisBinding *b = &module.bindings[i];
    Fs_Print(f, "bindAxis \"%s\" %s %s deadzone %g curve %g scale %g invert %d\n",
             b->device, b->axis, analogNames[b->function], b->deadzone, b->curve, b->scale, b->invert);
  }
}

/**
 * @brief Initializes joystick and gamepad support, and registers the commands that bind their
 * axes, which the configuration runs.
 */
void Cl_InitJoysticks(void) {

  memset(&module, 0, sizeof(module));

  Cmd_Add("bindAxis", Cl_BindAxis_f, CMD_CLIENT, "Bind a joystick or gamepad axis to an analog function.");
  Cmd_Add("unbindAxis", Cl_UnbindAxis_f, CMD_CLIENT, "Unbind a joystick or gamepad axis.");
  Cmd_Add("unbindAllAxes", Cl_UnbindAllAxes_f, CMD_CLIENT, "Unbind every joystick and gamepad axis.");
  Cmd_Add("axisList", Cl_AxisList_f, CMD_CLIENT, "List the connected joysticks and gamepads, and the bound axes.");

  if (!SDL_InitSubSystem(SDL_INIT_GAMEPAD)) {
    Com_Warn("Failed to initialize joysticks and gamepads: %s\n", SDL_GetError());
    return;
  }

  Cl_RefreshJoysticks();
}

/**
 * @brief Closes the devices and shuts down joystick and gamepad support.
 */
void Cl_ShutdownJoysticks(void) {

  if (!SDL_WasInit(SDL_INIT_GAMEPAD)) {
    return;
  }

  for (int32_t i = 0; i < module.numDevices; i++) {
    ClientJoystick *device = &module.devices[i];
    if (device->gamepad) {
      SDL_CloseGamepad(device->gamepad);
    } else {
      SDL_CloseJoystick(device->joystick);
    }
  }

  module.numDevices = 0;

  SDL_QuitSubSystem(SDL_INIT_GAMEPAD);
}
