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

  /**
   * @brief The pad and joystick keys held down, as their events were posted.
   */
  bool down[MAX_KEYS];
} module;

/**
 * @brief Posts a pad or joystick key's change of state as a key event, which takes the path that a
 * keyboard's does: to a menu's focused control, such as one binding a key, and then to the binds.
 * It carries the keyboard's held modifiers, so that the control can bind Shift and a button.
 */
static void Cl_JoystickKey(SDL_Scancode key, bool down) {

  if (module.down[key] == down) {
    return;
  }

  module.down[key] = down;

  SDL_Event event = {
    .key = {
      .type = down ? SDL_EVENT_KEY_DOWN : SDL_EVENT_KEY_UP,
      .timestamp = SDL_GetTicksNS(),
      .scancode = key,
      .key = SDL_SCANCODE_TO_KEYCODE(key),
      .mod = SDL_GetModState(),
      .down = down,
    }
  };

  if (!SDL_PushEvent(&event)) {
    Com_Warn("Failed to post %s: %s\n", Cl_KeyName(key), SDL_GetError());
  }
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
      const int32_t buttons = SDL_GetNumJoystickButtons(device->joystick);
      Com_Print("Joy %d: %s (%d axes, %d buttons, %d hats)\n", i + 1, device->name,
                SDL_GetNumJoystickAxes(device->joystick), buttons, SDL_GetNumJoystickHats(device->joystick));
      if (buttons > MAX_JOYSTICK_BUTTONS) {
        Com_Warn("%s has %d buttons; only the first %d may be bound\n", device->name, buttons, MAX_JOYSTICK_BUTTONS);
      }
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
 * @return The axis's raw reading, read across its calibrated travel: from its rest to each of its
 * ends, so that a stick whose ends differ still reads nothing at rest; or, for an axis that rests
 * at one end, as a trigger does, from end to end.
 */
static float Cl_CalibrateAxis(const ClientAxisBinding *b, float value, bool unipolar) {

  if (b->max <= b->min) {
    return value;
  }

  if (unipolar || b->min >= 0.f || b->max <= 0.f) {
    const float fraction = Clampf((value - b->min) / (b->max - b->min), 0.f, 1.f);
    return unipolar ? fraction : 2.f * fraction - 1.f;
  }

  return value >= 0.f ? value / b->max : value / -b->min;
}

/**
 * @brief Reads a bound axis, and adds its response to its function.
 */
static void Cl_UpdateAxisBinding(const ClientAxisBinding *b) {

  if (b->function == ANALOG_NONE) {
    return;
  }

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

  value = Clampf(Cl_CalibrateAxis(b, value, unipolar), -1.f, 1.f);

  if (b->invert) {
    value = unipolar ? 1.f - value : -value;
  }

  const float deadzone = Clampf(b->deadzone, 0.f, .99f);

  // a lever rests at its end, and reads from 0 to 1 across its whole travel
  if (b->lever) {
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
 * @brief Resolves the binding's function by its name, as the client game names its functions: its
 * index, and whether it is a lever; or `ANALOG_NONE` if no client game is loaded, or this one names
 * none so.
 */
static void Cl_ResolveAxisBinding(ClientAxisBinding *b) {

  b->function = ANALOG_NONE;
  b->lever = false;

  for (int32_t i = 0; cls.cgame && i < MAX_ANALOGS; i++) {
    const char *name = cls.cgame->AnalogAxisName(i);
    if (name && !Str_CaseCompare(name, b->name)) {
      b->function = (ClientAnalog) i;
      b->lever = cls.cgame->AnalogAxisIsLever(i);
      return;
    }
  }
}

/**
 * @brief Resolves every binding's function, as a client game loads or unloads. A binding to a
 * function that this client game does not name is kept, and reads nothing while it is loaded.
 */
void Cl_ResolveAxisBindings(void) {

  for (int32_t i = 0; i < module.numBindings; i++) {
    Cl_ResolveAxisBinding(&module.bindings[i]);
  }
}

/**
 * @return The command that binds the binding, its calibration only if it has one.
 */
static const char *Cl_AxisBindingCommand(const ClientAxisBinding *b) {

  const char *command = va("bindAxis \"%s\" %s %s deadzone %g curve %g scale %g invert %d",
                           b->device, b->axis, b->name, b->deadzone, b->curve, b->scale, b->invert);

  if (b->max > b->min) {
    return va("%s min %g max %g\n", command, b->min, b->max);
  }

  return va("%s\n", command);
}

/**
 * @brief Prints the binding, as the command that binds it.
 */
static void Cl_PrintAxisBinding(const ClientAxisBinding *b) {
  Com_Print("%s", Cl_AxisBindingCommand(b));
}

/**
 * @brief Binds an axis of a device to an analog function, with the attributes that follow it.
 */
static void Cl_BindAxis_f(void) {

  if (Cmd_Argc() < 3) {
    Com_Print("Usage: %s <device> <axis> [function [deadzone <d>] [curve <c>] [scale <s>] [invert <0|1>] [min <raw> max <raw>]]\n", Cmd_Argv(0));
    Com_Print("  device: \"" GAMEPAD "\", or a joystick's name, which axisList prints\n");
    Com_Print("  axis: a gamepad axis (leftx, lefty, rightx, righty, lefttrigger, righttrigger), or a joystick axis's number\n");
    Com_Print("  function:");
    for (int32_t i = 0; cls.cgame && i < MAX_ANALOGS; i++) {
      const char *name = cls.cgame->AnalogAxisName(i);
      if (name) {
        Com_Print(" %s", name);
      }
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

  ClientAxisBinding binding = {
    .deadzone = .1f,
    .curve = 1.f,
    .scale = 1.f,
  };

  Str_Copy(binding.device, device, sizeof(binding.device));
  Str_Copy(binding.axis, axis, sizeof(binding.axis));
  Str_Copy(binding.name, Cmd_Argv(3), sizeof(binding.name));

  // the configuration binds before any client game is loaded, so the function is resolved then
  Cl_ResolveAxisBinding(&binding);
  if (cls.cgame && binding.function == ANALOG_NONE) {
    Com_Print("\"%s\" isn't an analog function of this game: it is kept for those that have it\n", binding.name);
  }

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
    } else if (!Str_CaseCompare(key, "min")) {
      binding.min = strtof(value, NULL);
    } else if (!Str_CaseCompare(key, "max")) {
      binding.max = strtof(value, NULL);
    } else {
      Com_Print("\"%s\" isn't an axis attribute: deadzone, curve, scale, invert, min or max\n", key);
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
    const ClientAxisBinding *b = &module.bindings[i];
    Cl_PrintAxisBinding(b);
    if (b->function == ANALOG_NONE) {
      Com_Print("  (\"%s\" isn't an analog function of this game: it reads nothing here)\n", b->name);
    }
  }
}

/**
 * @return The count of connected joysticks and gamepads.
 */
int32_t Cl_NumJoysticks(void) {
  return module.numDevices;
}

/**
 * @brief Describes the connected joystick or gamepad at the index, for a menu.
 * @return True if there is one.
 */
bool Cl_JoystickInfo(int32_t index, ClientJoystickInfo *info) {

  if (index < 0 || index >= module.numDevices) {
    return false;
  }

  const ClientJoystick *device = &module.devices[index];

  memset(info, 0, sizeof(*info));

  info->id = SDL_GetJoystickID(device->joystick);
  info->gamepad = device->gamepad != NULL;

  Str_Copy(info->name, device->gamepad ? GAMEPAD : device->name, sizeof(info->name));
  Str_Copy(info->label, device->name, sizeof(info->label));

  if (device->gamepad) {
    for (int32_t i = 0; i < SDL_GAMEPAD_AXIS_COUNT && i < MAX_JOYSTICK_AXES; i++) {
      Str_Copy(info->axes[i], SDL_GetGamepadStringForAxis((SDL_GamepadAxis) i), sizeof(info->axes[i]));
      info->numAxes++;
    }
  } else {
    const int32_t axes = Mini(SDL_GetNumJoystickAxes(device->joystick), MAX_JOYSTICK_AXES);
    for (int32_t i = 0; i < axes; i++) {
      Str_Format(info->axes[i], sizeof(info->axes[i]), "%d", i);
      info->numAxes++;
    }
  }

  return true;
}

/**
 * @return The position of the device's axis, from -1 to 1, or from 0 to 1 for a trigger, as it
 * reads before any binding, or 0 if it is not connected.
 */
float Cl_JoystickAxis(const char *device, const char *axis) {

  ClientAxisBinding b = { .function = ANALOG_MOVE_FORWARD, .name = "moveForward" };

  Str_Copy(b.device, device, sizeof(b.device));
  Str_Copy(b.axis, axis, sizeof(b.axis));

  const ClientJoystick *d = Cl_AxisBindingDevice(&b);
  if (!d) {
    return 0.f;
  }

  if (d->gamepad && !Str_CaseCompare(device, GAMEPAD)) {
    const SDL_GamepadAxis a = SDL_GetGamepadAxisFromString(axis);
    return a == SDL_GAMEPAD_AXIS_INVALID ? 0.f : SDL_GetGamepadAxis(d->gamepad, a) / (float) SDL_JOYSTICK_AXIS_MAX;
  }

  const int32_t a = (int32_t) strtol(axis, NULL, 10);
  if (a < 0 || a >= SDL_GetNumJoystickAxes(d->joystick)) {
    return 0.f;
  }

  return Clampf(SDL_GetJoystickAxis(d->joystick, a) / (float) SDL_JOYSTICK_AXIS_MAX, -1.f, 1.f);
}

/**
 * @brief Copies the binding of the device's axis.
 * @return True if it is bound.
 */
bool Cl_GetAxisBinding(const char *device, const char *axis, ClientAxisBinding *binding) {

  const ClientAxisBinding *b = Cl_AxisBinding(device, axis);
  if (b) {
    *binding = *b;
    return true;
  }

  return false;
}

/**
 * @brief Binds the axis that the binding names, replacing any binding it has.
 */
void Cl_BindAxis(const ClientAxisBinding *binding) {

  const char *name = cls.cgame ? cls.cgame->AnalogAxisName(binding->function) : NULL;
  if (!name) {
    Com_Warn("%d isn't an analog function\n", binding->function);
    return;
  }

  ClientAxisBinding *b = Cl_AxisBinding(binding->device, binding->axis);
  if (!b) {
    if (module.numBindings == MAX_AXIS_BINDINGS) {
      Com_Warn("No more than %d axes may be bound\n", MAX_AXIS_BINDINGS);
      return;
    }
    b = &module.bindings[module.numBindings++];
  }

  *b = *binding;

  Str_Copy(b->name, name, sizeof(b->name));
  Cl_ResolveAxisBinding(b);
}

/**
 * @brief Unbinds the device's axis.
 */
void Cl_UnbindAxis(const char *device, const char *axis) {

  ClientAxisBinding *b = Cl_AxisBinding(device, axis);
  if (b) {
    *b = module.bindings[--module.numBindings];
  }
}

/**
 * @brief Writes the axis bindings to the configuration. Unbinding them all first keeps a default
 * binding the player removed from returning.
 */
void Cl_WriteAxisBindings(File *f) {

  Fs_Print(f, "unbindAllAxes\n");

  for (int32_t i = 0; i < module.numBindings; i++) {
    Fs_Print(f, "%s", Cl_AxisBindingCommand(&module.bindings[i]));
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
