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

#if defined(_WIN32)
  #include <windows.h>
#else
  #include <errno.h>
  #include <fcntl.h>
  #include <unistd.h>
#endif

Console clientConsole;

Cvar *cl_consoleHeight;
Cvar *cl_drawConsoleBackgroundAlpha;

static struct {
  bool enabled;
  char buffer[MAX_STRING_CHARS];
  size_t length;
  bool discarding;
#if defined(_WIN32)
  HANDLE handle;
  bool pipe;
#endif
} module;

/**
 * @brief Outputs a stripped (color-code-free) console string to stdout.
 */
static void Cl_Print(const ConsoleString *str) {
  char stripped[Str_Length(str->chars) + 1];

  Str_StripColors(str->chars, stripped);
  fputs(stripped, stdout);
  fflush(stdout);
}

/**
 * @brief Adds one complete command received from standard input to the command buffer.
 */
static void Cl_QueueInput(void) {

  if (!module.length) {
    return;
  }

  module.buffer[module.length] = '\0';
  Cbuf_AddText(module.buffer);
  Cbuf_AddText("\n");
  module.length = 0;
}

/**
 * @brief Appends bytes received from standard input to the line buffer.
 */
static void Cl_AppendInput(const byte *bytes, const size_t length) {

  for (size_t i = 0; i < length; i++) {
    const byte c = bytes[i];

    if (c == '\r') {
      continue;
    }

    if (c == '\n') {
      Cl_QueueInput();
      module.discarding = false;
      continue;
    }

    if (module.discarding) {
      continue;
    }

    if (module.length < sizeof(module.buffer) - 1) {
      module.buffer[module.length++] = c;
    } else {
      Com_Warn("Standard input command exceeded %zu characters\n", sizeof(module.buffer) - 1);
      module.length = 0;
      module.discarding = true;
    }
  }
}

/**
 * @brief Reads commands from a redirected standard input without blocking the client frame.
 */
void Cl_PollConsoleInput(void) {

  if (!module.enabled) {
    return;
  }

  for (;;) {
    byte bytes[4096];

#if defined(_WIN32)
    DWORD count = sizeof(bytes);

    // a pipe is read only as far as it holds data, so that the read can't block. A file can't
    if (module.pipe) {
      DWORD available;
      if (!PeekNamedPipe(module.handle, NULL, 0, NULL, &available, NULL)) {
        break;
      }
      if (!available) {
        return;
      }
      count = SDL_min(count, available);
    }

    DWORD bytesRead;
    if (!ReadFile(module.handle, bytes, count, &bytesRead, NULL) || !bytesRead) {
      break;
    }
#else
    const ssize_t bytesRead = read(STDIN_FILENO, bytes, sizeof(bytes));
    if (bytesRead < 0 && (errno == EAGAIN || errno == EWOULDBLOCK)) {
      return;
    }
    if (bytesRead <= 0) {
      break;
    }
#endif

    Cl_AppendInput(bytes, (size_t) bytesRead);
  }

  // the input has ended, so a final command without a newline runs now
  Cl_QueueInput();
  module.enabled = false;
}

/**
 * @brief Handles the `toggleconsole` command, toggling the console open or closed.
 */
void Cl_ToggleConsole_f(void) {

  if (cls.state == CL_LOADING) {
    return;
  }

  if (cls.keyState.dest == KEY_CONSOLE) {
    if (cls.state == CL_ACTIVE) {
      Cl_SetKeyDest(KEY_GAME);
    } else {
      Cl_SetKeyDest(KEY_UI);
    }
  } else {
    Cl_SetKeyDest(KEY_CONSOLE);
  }

  memset(&clientConsole.input, 0, sizeof(clientConsole.input));
}

/**
 * @brief Generate a backtrace.
 */
static void Cl_Backtrace_f(void) {
  char *backtrace = Sys_Backtrace(0, UINT32_MAX);
  Com_Print("%s\n", backtrace);
  free(backtrace);
}

/**
 * @brief Handles the `error` console command, triggering a `Com_Error` with the given type.
 */
__attribute__((noreturn))
static void Cl_Error_f(void) {
  Err err = ERROR_DROP;

  if (Cmd_Argc() > 1) {
    err = (Err) strtoul(Cmd_Argv(1), NULL, 10);
  }

  Com_Error(err, __func__);
}

/**
 * @brief Initializes the client console.
 */
void Cl_InitConsole(void) {

  memset(&clientConsole, 0, sizeof(clientConsole));
  memset(&module, 0, sizeof(module));

#if defined(_WIN32)
  module.handle = GetStdHandle(STD_INPUT_HANDLE);
  if (module.handle && module.handle != INVALID_HANDLE_VALUE) {
    const DWORD type = GetFileType(module.handle);
    module.pipe = type == FILE_TYPE_PIPE;
    module.enabled = module.pipe || type == FILE_TYPE_DISK;
  }
#else
  if (!isatty(STDIN_FILENO)) {
    const int flags = fcntl(STDIN_FILENO, F_GETFL, 0);
    if (flags != -1 && fcntl(STDIN_FILENO, F_SETFL, flags | O_NONBLOCK) != -1) {
      module.enabled = true;
    }
  }
#endif

  clientConsole.echo = true;

  clientConsole.Append = Cl_Print;

  Con_AddConsole(&clientConsole);

  File *file = Fs_OpenRead("history");
  if (file) {
    Con_ReadHistory(&clientConsole, file);
    Fs_Close(file);
  } else {
    Com_Debug(DEBUG_CLIENT, "Couldn't read history");
  }

  cl_consoleHeight = Cvar_Add("cl_consoleHeight", "0.4", CVAR_ARCHIVE, "Console height, as a multiplier of the screen height. Default is 0.4.");
  cl_drawConsoleBackgroundAlpha = Cvar_Add("cl_drawConsoleBackgroundAlpha", "0.8", CVAR_ARCHIVE, "The opacity of the console background, from 0 to 1.");

  Cmd_Add("cl_toggleConsole", Cl_ToggleConsole_f, CMD_SYSTEM | CMD_CLIENT, "Toggle the console.");

  Cmd_Add("cl_backtrace", Cl_Backtrace_f, CMD_SYSTEM, "Generate a backtrace.");
  Cmd_Add("cl_error", Cl_Error_f, CMD_SYSTEM, "Generate an error.");

  Com_Print("Client console initialized\n");
}

/**
 * @brief Shuts down the client console.
 */
void Cl_ShutdownConsole(void) {

  Con_RemoveConsole(&clientConsole);

  File *file = Fs_OpenWrite("history");
  if (file) {
    Con_WriteHistory(&clientConsole, file);
    Fs_Close(file);
  } else {
    Com_Warn("Couldn't write history\n");
  }

  Cmd_Remove("cl_toggleConsole");

  Cmd_Remove("crash");
  Cmd_Remove("fatal");

  Com_Print("Client console shutdown\n");
}
