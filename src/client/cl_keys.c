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

#include <ctype.h>

#include "cl_local.h"

static char **keyNames;

/**
 * @brief Sets the key state destination.
 */
void Cl_SetKeyDest(ClientKeyDest dest) {

  if (dest == cls.keyState.dest) {
    if (dest == KEY_CONSOLE || dest == KEY_CHAT) {
      SDL_StartTextInput(renderContext.window);
    }
    return;
  }

  // release keys and re-center the mouse when leaving KEY_GAME

  if (cls.keyState.dest == KEY_GAME) {
    SDL_Event e = { .type = SDL_EVENT_KEY_UP };

    for (SDL_Scancode k = SDL_SCANCODE_UNKNOWN; k < MAX_KEYS; k++) {
      if (cls.keyState.down[k] && cls.keyState.latched[k]) {
        e.key.scancode = k;
        Cl_UpdateKeyState(&e);
      }
    }

    SDL_SetWindowRelativeMouseMode(renderContext.window, false);

    const int32_t cx = renderContext.windowBounds.w * 0.5;
    const int32_t cy = renderContext.windowBounds.h * 0.5;

    SDL_WarpMouseInWindow(renderContext.window, cx, cy);
  }

  switch (dest) {
    case KEY_CONSOLE:
    case KEY_CHAT:
      SDL_StartTextInput(renderContext.window);
      break;
    case KEY_UI:
      SDL_StopTextInput(renderContext.window);
      break;
    case KEY_GAME:
      SDL_StopTextInput(renderContext.window);
      SDL_SetWindowRelativeMouseMode(renderContext.window, true);
      break;
  }

  SDL_PumpEvents();

  SDL_FlushEvent(SDL_EVENT_TEXT_INPUT);

  cls.keyState.dest = dest;

  Cvar_ForceSetInteger(active->name, dest == KEY_GAME);
}

/**
 * @brief Returns the current key state destination.
 */
ClientKeyDest Cl_GetKeyDest(void) {
  return cls.keyState.dest;
}

/**
 * @brief Interactive line editing and console scrollback.
 */
static void Cl_KeyConsole(const SDL_Event *event) {

  if (event->type == SDL_EVENT_KEY_UP) { // don't care
    return;
  }

  ConsoleInput *in = &clientConsole.input;

  const SDL_Keycode key = event->key.key;
  switch (key) {

    case SDLK_RETURN:
    case SDLK_KP_ENTER:
      Con_SubmitInput(&clientConsole);
      break;

    case SDLK_TAB:
    case SDLK_KP_TAB:
      Con_CompleteInput(&clientConsole);
      break;

    case SDLK_BACKSPACE:
    case SDLK_KP_BACKSPACE:
      if (in->pos > 0) {
        char *c = in->buffer + in->pos - 1;
        while (*c) {
          *c = *(c + 1);
          c++;
        }
        in->pos--;
      }
      break;

    case SDLK_DELETE:
      if (in->pos < Str_Length(in->buffer)) {
        char *c = in->buffer + in->pos;
        while (*c) {
          *c = *(c + 1);
          c++;
        }
      }
      break;

    case SDLK_UP:
      Con_NavigateHistory(&clientConsole, CON_HISTORY_PREV);
      break;

    case SDLK_DOWN:
      Con_NavigateHistory(&clientConsole, CON_HISTORY_NEXT);
      break;

    case SDLK_LEFT:
      if (SDL_GetModState() & SDL_KMOD_CTRL) { // move one word left
        while (in->pos > 0 && in->buffer[in->pos] == ' ') {
          in->pos--; // off current word
        }
        while (in->pos > 0 && in->buffer[in->pos] != ' ') {
          in->pos--; // and behind previous word
        }
      } else if (in->pos > 0) {
        in->pos--;
      }
      break;

    case SDLK_RIGHT:
      if (SDL_GetModState() & SDL_KMOD_CTRL) { // move one word right
        const size_t len = Str_Length(in->buffer);
        while (in->pos < len && in->buffer[in->pos] == ' ') {
          in->pos++; // off current word
        }
        while (in->pos < len && in->buffer[in->pos] != ' ') {
          in->pos++; // and in front of next word
        }
        if (in->pos < len) { // all the way in front
          in->pos++;
        }
      } else if (in->pos < Str_Length(in->buffer)) {
        in->pos++;
      }
      break;

    case SDLK_PAGEUP:
      if (clientConsole.scroll + clientConsole.height < consoleState.strings->count) {
        clientConsole.scroll += clientConsole.height;
      } else {
        clientConsole.scroll = consoleState.strings->count;
      }
      break;

    case SDLK_PAGEDOWN:
      if (clientConsole.scroll > clientConsole.height) {
        clientConsole.scroll -= clientConsole.height;
      } else {
        clientConsole.scroll = 0;
      }
      break;

    case SDLK_HOME:
      in->pos = 0;
      break;

    case SDLK_END:
      in->pos = Str_Length(in->buffer);
      break;

    case SDLK_A:
      if (SDL_GetModState() & SDL_KMOD_CTRL) {
        in->pos = 0;
      }
      break;
    case SDLK_E:
      if (SDL_GetModState() & SDL_KMOD_CTRL) {
        in->pos = Str_Length(in->buffer);
      }
      break;
    case SDLK_C:
      if (SDL_GetModState() & SDL_KMOD_CTRL) {
        in->buffer[0] = '\0';
        in->pos = 0;
      }
      break;

    case SDLK_V:
      if ((SDL_GetModState() & SDL_KMOD_CLIPBOARD) && SDL_HasClipboardText()) {
        char *tail = Str_Duplicate(in->buffer + in->pos);
        in->buffer[in->pos] = '\0';

        char *text = SDL_GetClipboardText();
        Str_Append(in->buffer, text, sizeof(in->buffer));
        Str_Append(in->buffer, tail, sizeof(in->buffer));
        free(tail);

        in->pos = Minf(in->pos + Str_Length(text), sizeof(in->buffer) - 1);
        SDL_free(text);
      }
      break;

    default:
      break;
  }
}

/**
 * @return The modifiers currently held, left and right as one.
 */
static int32_t Cl_HeldModifiers(void) {
  const bool *down = cls.keyState.down;

  int32_t mods = 0;
  if (down[SDL_SCANCODE_LSHIFT] || down[SDL_SCANCODE_RSHIFT]) {
    mods |= KEY_MOD_SHIFT;
  }
  if (down[SDL_SCANCODE_LCTRL] || down[SDL_SCANCODE_RCTRL]) {
    mods |= KEY_MOD_CTRL;
  }
  if (down[SDL_SCANCODE_LALT] || down[SDL_SCANCODE_RALT]) {
    mods |= KEY_MOD_ALT;
  }
  return mods;
}

/**
 * @return The modifier a key is, or 0.
 */
static int32_t Cl_ModifierOfKey(SDL_Scancode key) {
  switch (key) {
    case SDL_SCANCODE_LSHIFT:
    case SDL_SCANCODE_RSHIFT:
      return KEY_MOD_SHIFT;
    case SDL_SCANCODE_LCTRL:
    case SDL_SCANCODE_RCTRL:
      return KEY_MOD_CTRL;
    case SDL_SCANCODE_LALT:
    case SDL_SCANCODE_RALT:
      return KEY_MOD_ALT;
    default:
      return 0;
  }
}

/**
 * @brief Resolves the bind that pressing `key` runs: the chord of the modifiers held, or else the
 * key's plain bind.
 * @param mods Receives the modifiers of the bind found, which is what its release must use.
 * @return The bind, or `NULL` if the key has none.
 * @remarks A modifier's own press does not count itself, so Shift bound to `+speed` still fires.
 */
const char *Cl_BindForPress(SDL_Scancode key, int32_t *mods) {

  const int32_t held = Cl_HeldModifiers() & ~Cl_ModifierOfKey(key);

  if (held && cls.keyState.binds[held][key]) {
    *mods = held;
    return cls.keyState.binds[held][key];
  }

  *mods = 0;
  return cls.keyState.binds[0][key];
}

/**
 * @brief Executes the bound command for the current key event in game mode.
 */
static void Cl_KeyGame(const SDL_Event *event) {
  char cmd[MAX_STRING_CHARS];

  const SDL_Scancode key = event->key.scancode;

  int32_t mods = 0;
  const char *bind;

  if (event->type == SDL_EVENT_KEY_DOWN) {
    bind = Cl_BindForPress(key, &mods);
  } else {
    // the release runs the bind that the press ran, whatever modifiers are held now
    mods = cls.keyState.latchedMods[key];
    bind = cls.keyState.binds[mods][key];
  }

  if (!bind) {
    return;
  }

  cmd[0] = '\0';

  if (bind[0] == '+') { // button commands add key and time as a param
    if (event->type == SDL_EVENT_KEY_DOWN) {
      if (cls.keyState.down[key] == false) {
        Str_Format(cmd, sizeof(cmd), "%s %i %i\n", bind, key, cl.inputTime);
        cls.keyState.latched[key] = true;
        cls.keyState.latchedMods[key] = mods;
      }
    } else {
      if (cls.keyState.down[key] == true && cls.keyState.latched[key] == true) {
        Str_Format(cmd, sizeof(cmd), "-%s %i %i\n", bind + 1, key, cl.inputTime);
        cls.keyState.latched[key] = false;
      }
    }
  } else {
    if (event->type == SDL_EVENT_KEY_DOWN) {
      Str_Format(cmd, sizeof(cmd), "%s\n", bind);
    }
  }

  if (cmd[0]) { // send the command
    Cbuf_AddText(cmd);
  }
}

/**
 * @brief Returns the name of the specified key or chord, such as `ctrl+alt+shift+x`.
 */
const char *Cl_KeyName(SDL_Scancode chord) {

  const SDL_Scancode key = KEY_CHORD_KEY(chord);

  if (key == SDL_SCANCODE_UNKNOWN || key >= MAX_KEYS || !keyNames[key]) {
    return va("<unknown %d>", key);
  }

  char prefix[32];
  Str_FormatKeyModifiers(KEY_CHORD_MODS(chord), prefix, sizeof(prefix));

  return va("%s%s", prefix, keyNames[key]);
}

/**
 * @brief Returns the key or chord for the specified name, or `MAX_KEYS` if there is none.
 * @remarks Modifiers match case-insensitively and in any order: `Shift+M`, `alt+ctrl+x`.
 */
SDL_Scancode Cl_KeyForName(const char *name) {

  if (!name || !name[0]) {
    return MAX_KEYS;
  }

  int32_t mods;
  name = Str_ParseKeyModifiers(name, &mods);

  for (SDL_Scancode k = SDL_SCANCODE_UNKNOWN; k < MAX_KEYS; k++) {
    if (keyNames[k]) {
      if (!Str_CaseCompare(name, keyNames[k])) {
        return KEY_CHORD(k, mods);
      }
    }
  }

  return MAX_KEYS;
}

/**
 * @brief Returns the next key or chord, after `from`, that is bound to the given command.
 * @remarks Plain keys come first, then each chord, in the order of its modifiers.
 */
SDL_Scancode Cl_KeyForBind(SDL_Scancode from, const char *binding) {

  const int32_t first = KEY_CHORD_MODS(from) * MAX_KEYS + KEY_CHORD_KEY(from) + 1;

  for (int32_t i = first; i < (KEY_MOD_MASK + 1) * MAX_KEYS; i++) {
    const int32_t mods = i / MAX_KEYS;
    const int32_t key = i % MAX_KEYS;

    if (Str_Compare(binding, cls.keyState.binds[mods][key]) == 0) {
      return KEY_CHORD(key, mods);
    }
  }

  return SDL_SCANCODE_UNKNOWN;
}

/**
 * @brief Binds the specified key or chord to the given command.
 */
void Cl_Bind(SDL_Scancode chord, const char *bind) {

  const SDL_Scancode key = KEY_CHORD_KEY(chord);

  if (key == SDL_SCANCODE_UNKNOWN || key >= MAX_KEYS) {
    return;
  }

  char **slot = &cls.keyState.binds[KEY_CHORD_MODS(chord)][key];

  // free the old binding
  if (*slot) {
    Mem_Free(*slot);
    *slot = NULL;
  }

  if (!bind) {
    return;
  }

  // allocate for new binding and copy it in
  *slot = Mem_TagMalloc(Str_Length(bind) + 1, MEM_TAG_CLIENT);
  strcpy(*slot, bind);
}

/**
 * @return The binding of the key or chord, or `NULL`.
 */
static const char *Cl_BindOf(SDL_Scancode chord) {
  return cls.keyState.binds[KEY_CHORD_MODS(chord)][KEY_CHORD_KEY(chord)];
}

/**
 * @brief Binds the named key or chord to the given command, unless it is bound already.
 */
void Cl_BindDefault(const char *chord, const char *bind) {

  const SDL_Scancode k = Cl_KeyForName(chord);

  if (k == MAX_KEYS) {
    Com_Warn("\"%s\" isn't a valid key\n", chord);
    return;
  }

  const char *bound = Cl_BindOf(k);
  if (bound && bound[0]) {
    return;
  }

  Cl_Bind(k, bind);
}

/**
 * @brief Handles the `unbind` console command, removing the binding for a named key or chord.
 */
static void Cl_Unbind_f(void) {

  if (Cmd_Argc() != 2) {
    Com_Print("Usage: %s <key> : remove commands from a key\n", Cmd_Argv(0));
    return;
  }

  const SDL_Scancode k = Cl_KeyForName(Cmd_Argv(1));

  if (k == MAX_KEYS) {
    Com_Print("\"%s\" isn't a valid key\n", Cmd_Argv(1));
    return;
  }

  Cl_Bind(k, NULL);
}

/**
 * @brief Handles the `unbindAll` console command, clearing all key bindings.
 */
static void Cl_UnbindAll_f(void) {

  for (int32_t mods = 0; mods <= KEY_MOD_MASK; mods++) {
    for (SDL_Scancode k = SDL_SCANCODE_UNKNOWN; k < MAX_KEYS; k++) {
      Cl_Bind(KEY_CHORD(k, mods), NULL);
    }
  }
}

/**
 * @brief Bind command autocomplete
 */
static void Cl_Bind_Autocomplete_f(const uint32_t argi, List *matches) {

  if (argi != 1) {
    return;
  }

  const char *pattern = va("%s*", Cmd_Argv(argi));

  for (SDL_Scancode k = SDL_SCANCODE_UNKNOWN; k < MAX_KEYS; k++) {
    if (keyNames[k]) {
      const char *keyName = keyNames[k];

      if (GlobMatch(pattern, keyName, GLOB_CASE_INSENSITIVE)) {
        Con_AutocompleteMatch(matches, keyName, NULL);
      }
    }
  }
}

/**
 * @brief Handles the `bind` console command, assigning a command string to a named key.
 */
static void Cl_Bind_f(void) {
  char cmd[MAX_STRING_CHARS];

  const int32_t c = Cmd_Argc();
  if (c < 2) {
    Com_Print("Usage: %s <key> [command] : bind a command to a key\n", Cmd_Argv(0));
    return;
  }

  const SDL_Scancode k = Cl_KeyForName(Cmd_Argv(1));

  if (k == MAX_KEYS) {
    Com_Print("\"%s\" isn't a valid key\n", Cmd_Argv(1));
    return;
  }

  if (c == 2) {
    if (Cl_BindOf(k)) {
      Com_Print("\"%s\" = \"%s\"\n", Cl_KeyName(k), Cl_BindOf(k));
    } else {
      Com_Print("\"%s\" is not bound\n", Cmd_Argv(1));
    }
    return;
  }

  // copy the rest of the command line
  cmd[0] = 0; // start out with a null string
  for (int32_t i = 2; i < c; i++) {
    strcat(cmd, Cmd_Argv(i));
    if (i != (c - 1)) {
      strcat(cmd, " ");
    }
  }

  // check for compound bindings
  if (Str_FindChar(cmd, ';')) {
    Com_Print("Complex bind \"%s\" ignored; use 'alias' instead\n", cmd);
    return;
  }

  Cl_Bind(k, cmd);
}

/**
 * @brief Writes lines containing "bind key value"
 */
void Cl_WriteBindings(File *f) {

  for (int32_t mods = 0; mods <= KEY_MOD_MASK; mods++) {
    for (SDL_Scancode k = SDL_SCANCODE_UNKNOWN; k < MAX_KEYS; k++) {
      const char *bind = cls.keyState.binds[mods][k];
      if (bind && bind[0]) {
        Fs_Print(f, "bind \"%s\" \"%s\"\n", Cl_KeyName(KEY_CHORD(k, mods)), bind);
      }
    }
  }
}

/**
 * @brief Handles the `bindList` console command, printing all active key bindings.
 */
static void Cl_BindList_f(void) {

  for (int32_t mods = 0; mods <= KEY_MOD_MASK; mods++) {
    for (SDL_Scancode k = SDL_SCANCODE_UNKNOWN; k < MAX_KEYS; k++) {
      const char *bind = cls.keyState.binds[mods][k];
      if (bind && bind[0]) {
        Com_Print("\"%s\" \"%s\"\n", Cl_KeyName(KEY_CHORD(k, mods)), bind);
      }
    }
  }
}

#include "cl_binds.h"

/**
 * @brief Initializes key name tables, default bindings, and key-related console commands.
 */
void Cl_InitKeys(void) {

  keyNames = Mem_TagMalloc(MAX_KEYS * sizeof(char *), MEM_TAG_CLIENT);

  for (SDL_Scancode k = SDL_SCANCODE_UNKNOWN; k < SDL_SCANCODE_COUNT; k++) {
    const char *name = SDL_GetScancodeName(k);
    if (Str_Length(name)) {
      keyNames[k] = Mem_Link(Mem_TagCopyString(name, MEM_TAG_CLIENT), keyNames);
    }
  }

  for (SDL_Buttoncode b = SDL_SCANCODE_MOUSE1; b <= SDL_SCANCODE_MOUSE15; b++) {

    const char *name = va("Mouse %d", b - SDL_SCANCODE_MOUSE1 + 1);
    keyNames[b] = Mem_Link(Mem_TagCopyString(name, MEM_TAG_CLIENT), keyNames);
  }

  keyNames[SDL_SCANCODE_MWHEELUP] = Mem_Link(Mem_TagCopyString("Mouse Wheel Up", MEM_TAG_CLIENT), keyNames);
  keyNames[SDL_SCANCODE_MWHEELDOWN] = Mem_Link(Mem_TagCopyString("Mouse Wheel Down", MEM_TAG_CLIENT), keyNames);

  // a gamepad's buttons and triggers take SDL's names for them, as its mappings do
  for (int32_t b = 0; b < SDL_GAMEPAD_BUTTON_COUNT; b++) {
    const char *string = SDL_GetGamepadStringForButton((SDL_GamepadButton) b);
    const char *name = string ? va("Pad %s", string) : va("Pad Button %d", b + 1);
    keyNames[SDL_SCANCODE_PAD1 + b] = Mem_Link(Mem_TagCopyString(name, MEM_TAG_CLIENT), keyNames);
  }

  for (int32_t t = 0; t < 2; t++) {
    const SDL_GamepadAxis axis = t ? SDL_GAMEPAD_AXIS_RIGHT_TRIGGER : SDL_GAMEPAD_AXIS_LEFT_TRIGGER;
    const char *name = va("Pad %s", SDL_GetGamepadStringForAxis(axis));
    keyNames[SDL_SCANCODE_PAD1 + SDL_GAMEPAD_BUTTON_COUNT + t] = Mem_Link(Mem_TagCopyString(name, MEM_TAG_CLIENT), keyNames);
  }

  static const char *hats[] = { "Up", "Down", "Left", "Right" };

  for (int32_t j = 0; j < MAX_JOYSTICKS; j++) {
    const SDL_Scancode first = SDL_SCANCODE_JOY1 + j * JOYSTICK_KEYS;

    for (int32_t b = 0; b < MAX_JOYSTICK_BUTTONS; b++) {
      const char *name = va("Joy %d Button %d", j + 1, b + 1);
      keyNames[first + b] = Mem_Link(Mem_TagCopyString(name, MEM_TAG_CLIENT), keyNames);
    }

    for (int32_t h = 0; h < 4; h++) {
      const char *name = va("Joy %d Hat %s", j + 1, hats[h]);
      keyNames[first + MAX_JOYSTICK_BUTTONS + h] = Mem_Link(Mem_TagCopyString(name, MEM_TAG_CLIENT), keyNames);
    }
  }

  memset(&cls.keyState, 0, sizeof(ClientKeyState));

  // register our functions
  Cmd *bindCmd = Cmd_Add("bind", Cl_Bind_f, CMD_CLIENT, NULL);
  Cmd *unbindCmd = Cmd_Add("unbind", Cl_Unbind_f, CMD_CLIENT, NULL);

  Cmd_SetAutocomplete(bindCmd, Cl_Bind_Autocomplete_f);
  Cmd_SetAutocomplete(unbindCmd, Cl_Bind_Autocomplete_f);

  Cmd_Add("unbindAll", Cl_UnbindAll_f, CMD_CLIENT, NULL);
  Cmd_Add("bindList", Cl_BindList_f, CMD_CLIENT, NULL);

  Cbuf_AddText(DEFAULT_BINDS);
  Cbuf_Execute();
}

/**
 * @brief Frees the key name table allocated during initialization.
 */
void Cl_ShutdownKeys(void) {

  Mem_Free(keyNames);
}

/**
 * @brief Routes an unconsumed key event to the current input destination.
 */
void Cl_KeyEvent(const SDL_Event *event) {

  switch (cls.keyState.dest) {
    case KEY_UI:
    case KEY_CHAT:
      break;
    case KEY_GAME:
      Cl_KeyGame(event);
      break;
    case KEY_CONSOLE:
      Cl_KeyConsole(event);
      break;

    default:
      Com_Debug(DEBUG_CLIENT, "Bad cl_key_dest: %d\n", cls.keyState.dest);
      break;
  }
}

/**
 * @brief Tracks physical keys and releases latched bindings, even for consumed events.
 * @remarks Run after dispatch so binding edge detection sees the previous key state.
 */
void Cl_UpdateKeyState(const SDL_Event *event) {

  SDL_Event keyEvent;
  switch (event->type) {
    case SDL_EVENT_KEY_DOWN:
    case SDL_EVENT_KEY_UP:
      break;
    case SDL_EVENT_MOUSE_BUTTON_DOWN:
    case SDL_EVENT_MOUSE_BUTTON_UP:
      keyEvent = (SDL_Event) { .key = {
        .type = event->type == SDL_EVENT_MOUSE_BUTTON_DOWN ? SDL_EVENT_KEY_DOWN : SDL_EVENT_KEY_UP,
        .scancode = SDL_SCANCODE_MOUSE1 + event->button.button - 1
      }};
      event = &keyEvent;
      break;
    default:
      return;
  }

  const SDL_Scancode key = event->key.scancode;
  if (event->type == SDL_EVENT_KEY_UP && cls.keyState.latched[key]) {
    Cl_KeyGame(event);
  }

  cls.keyState.down[key] = event->type == SDL_EVENT_KEY_DOWN;
}
