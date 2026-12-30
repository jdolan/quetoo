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

#include <setjmp.h>
#include <signal.h>

#include <SDL3/SDL_assert.h>
#include <SDL3/SDL_version.h>

#if defined(_WIN32)
#include <windows.h>
#endif

#include "config.h"
#include "client/client.h"
#include "server/server.h"
#include <Objectively/Vector.h>

static jmp_buf env;

Quetoo quetoo;

static Cvar *verbose;

Cvar *build;
Cvar *buildNumber;
Cvar *dedicated;
Cvar *developer;
Cvar *editor;
Cvar *rconAddress;
Cvar *rconPassword;
Cvar *threads;
Cvar *timeDemo;
Cvar *timeScale;
Cvar *version;

static void Main_Debug(const DebugFlags debug, const char *msg);
static void Main_Error(Err err, const char *msg) __attribute__((noreturn));
static void Main_Frame(const uint32_t msec);
static void Main_Print(const char *msg);
static void Main_Shutdown(const char *msg);
static void Main_Verbose(const char *msg);
static void Main_Warn(const char *msg);

/**
 * @brief The least and greatest time scale, between which timeScaleUp and timeScaleDown step it on a
 * ladder of powers of two: 0.25, 0.5, 1, 2, 4 and 8.
 */
#define TIME_SCALE_MIN .25f
#define TIME_SCALE_MAX 8.f

/**
 * @return The time scale `steps` rungs up the ladder from the current one, or down it. A demo plays
 * at rates between the rungs, 0.75 and 3, which a step leaves for the rung beyond it, rather than
 * doubling or halving it to 1.5 or 0.375.
 */
static float Main_TimeScaleStep(int32_t steps) {

  const float rung = log2f(Clampf(timeScale->value, TIME_SCALE_MIN, TIME_SCALE_MAX));
  const float from = steps > 0 ? floorf(rung + .01f) : ceilf(rung - .01f);

  return Clampf(exp2f(from + steps), TIME_SCALE_MIN, TIME_SCALE_MAX);
}

/**
 * @brief Console command to double the time scale, up to TIME_SCALE_MAX.
 */
static void Main_TimeScaleUp_f(void) {

  const float value = Main_TimeScaleStep(1);

  Cvar_SetValue(timeScale->name, value);
  Com_Print("Time scale %g\n", value);
}

/**
 * @brief Console command to halve the time scale, down to TIME_SCALE_MIN.
 */
static void Main_TimeScaleDown_f(void) {

  const float value = Main_TimeScaleStep(-1);

  Cvar_SetValue(timeScale->name, value);
  Com_Print("Time scale %g\n", value);
}

/**
 * @brief Console command to set or toggle active debug categories.
 */
static void Main_Debug_f(void) {

  if (Cmd_Argc() == 1) {
    Com_Print("Set or toggle debug categories.\nUsage: debug [category] ..\n");
    Com_Print("Categories:\n");
    Com_Print("  none\n");

    for (size_t i = 0; i < lengthof(DEBUG_CATEGORIES); i++) {
      int32_t color = ESC_COLOR_WHITE;
      switch (1 << i) {
        case DEBUG_AI:
        case DEBUG_GAME:
        case DEBUG_SERVER:
          color = ESC_COLOR_CYAN;
          break;
        case DEBUG_CGAME:
        case DEBUG_CLIENT:
        case DEBUG_RENDERER:
        case DEBUG_SOUND:
        case DEBUG_UI:
          color = ESC_COLOR_MAGENTA;
          break;
        case DEBUG_COLLISION:
        case DEBUG_CONSOLE:
        case DEBUG_FILESYSTEM:
        case DEBUG_NET:
          color = ESC_COLOR_YELLOW;
          break;
        case DEBUG_PMOVE_CLIENT:
        case DEBUG_PMOVE_SERVER:
          color = ESC_COLOR_BLUE;
          break;
        default:
          break;
      }
      Com_Print("  ^%d%s^7\n", color, DEBUG_CATEGORIES[i]);
    }

    Com_Print("  ^2all^7\n");
    Com_Print("  ^1breakpoint^7\n");

    return;
  }

  Com_SetDebug(Cmd_Args());

  Com_Print("Debug mask: %s\n", Com_GetDebug());
}

/**
 * @brief Prints debug output using colored escapes based on the debug category.
 */
static void Main_Debug(const DebugFlags debug, const char *msg) {

  int32_t color = ESC_COLOR_WHITE;
  switch (debug) {
    case DEBUG_AI:
    case DEBUG_GAME:
    case DEBUG_SERVER:
      color = ESC_COLOR_CYAN;
      break;
    case DEBUG_CGAME:
    case DEBUG_CLIENT:
    case DEBUG_RENDERER:
    case DEBUG_SOUND:
    case DEBUG_UI:
      color = ESC_COLOR_MAGENTA;
      break;
    case DEBUG_COLLISION:
    case DEBUG_CONSOLE:
    case DEBUG_FILESYSTEM:
    case DEBUG_NET:
      color = ESC_COLOR_YELLOW;
      break;
    case DEBUG_PMOVE_CLIENT:
    case DEBUG_PMOVE_SERVER:
      color = ESC_COLOR_BLUE;
      break;
    default:
      break;
  }

  Main_Print(va("^%d%s", color, msg));
}

static bool jmpSet = false;

/**
 * @brief Callback for subsystem failures. Depending on the severity, we may try to
 * recover, or we may shut the entire engine down and exit.
 */
static void Main_Error(Err err, const char *msg) {

  if (quetoo.debugMask & DEBUG_BREAKPOINT) {
    SDL_TriggerBreakpoint();
  }

  Main_Print(va("^1%s\n", msg));

  if (err == ERROR_DROP && !jmpSet) {
    err = ERROR_FATAL;
  }

  switch (err) {
    case ERROR_DROP:
      Sv_ShutdownServer(msg);
      Cl_Disconnect();
      Cl_Drop(msg);
      quetoo.recursiveError = false;
      longjmp(env, err);

    case ERROR_FATAL:
    default:
      Sys_Raise(msg);
      Main_Shutdown(msg);
      exit(err);
  }
}

/**
 * @brief Delegates all printing to the console.
 */
static void Main_Print(const char *msg) {

  if (consoleState.lock) {
    Con_Append(PRINT_HIGH, msg);
  } else {
    printf("%s", msg);
  }
}

/**
 * @brief Filters verbose output to when the `verbose` cvar is set.
 */
static void Main_Verbose(const char *msg) {

  if (verbose->integer) {
    Main_Print(msg);
  }
}

/**
 * @brief Prints the specified message with a colored accent.
 */
static void Main_Warn(const char *msg) {

  if (quetoo.debugMask & DEBUG_BREAKPOINT) {
    SDL_TriggerBreakpoint();
  }

  Main_Print(va("^3%s", msg));
}

/**
 * @brief Console command to change the game module that is current.
 * @details Changing games is an operation, not an assignment: the game and client
 * game modules are both loaded from the game that is current, so whatever is
 * running has to come down first. This is the only place that knows about both the
 * server and the client, which is why the policy lives here and `Com_SetGame`
 * carries none.
 *
 * Any game directory is accepted: one that ships no module of its own runs the
 * default game's, so there is nothing left to refuse.
 */
static void Main_Game_f(void) {

  if (Cmd_Argc() < 2) {
    Com_Print("Game: ^2%s^7\n", Com_Game());
    return;
  }

  const char *game = Cmd_Argv(1);

  if (!Com_IsValidGame(game)) {
    Com_Print("^1Invalid game: %s^7\n", game);
    return;
  }

  const char *cgame = Sys_LibraryDir(game, "cgame");

  // the provider is part of what is current, so a game that has since gained a
  // client game of its own is still a change worth making
  if (!Str_Compare(game, Com_Game()) && !Str_Compare(cgame ? : "", Com_Cgame())) {
    Com_Print("Game is already ^2%s^7\n", game);
    return;
  }

  if (Com_WasInit(QUETOO_SERVER)) {
    Sv_ShutdownServer("Game changed\n");
  }

  if (Com_WasInit(QUETOO_CLIENT)) {
    Cl_Disconnect();

    // the music streams from its files, which would keep the outgoing game's directories mounted
    Cl_CloseMusic();
  }

  if (!Com_SetGame(game, cgame)) {
    return;
  }

  if (Com_WasInit(QUETOO_CLIENT)) {
    Cl_InitCgame();
  }
}

/**
 * @brief `Main_Game_Autocomplete_f` context.
 */
typedef struct {
  const char *prefix;
  List *matches;
} MainGameAutocomplete;

/**
 * @brief `ComGameEnumerator` for `Main_Game_Autocomplete_f`.
 */
static void Main_Game_Autocomplete_f_enumerate(const char *game, const char *dir, void *data) {
  MainGameAutocomplete *autocomplete = data;

  if (!SDL_strncasecmp(game, autocomplete->prefix, strlen(autocomplete->prefix))) {
    Con_AutocompleteMatch(autocomplete->matches, game, NULL);
  }
}

/**
 * @brief Game command autocompletion.
 */
static void Main_Game_Autocomplete_f(const uint32_t argi, List *matches) {

  MainGameAutocomplete autocomplete = {
    .prefix = Cmd_Argv(argi),
    .matches = matches
  };

  Com_EnumerateGames(Main_Game_Autocomplete_f_enumerate, &autocomplete);
}

/**
 * @brief Console command to cleanly shut down the engine.
 */
static void Main_Quit_f(void) __attribute__((noreturn));
static void Main_Quit_f(void) {
  Com_Shutdown("Server quit\n");
}

static const char *memTagNames[MEM_TAG_TOTAL] = {
  "default",
  "server",
  "ai",
  "game",
  "game_level",
  "client",
  "renderer",
  "sound",
  "ui",
  "cgame",
  "cgame_level",
  "material",
  "cmd",
  "cvar",
  "collision",
  "bsp",
  "fs"
};

/**
 * @brief Console command to print a per-tag memory usage breakdown.
 */
static void Main_MemStats_f(void) {

  Vector *stats = Mem_Stats();

  Com_Print("Memory stats:\n");

  size_t sum = 0, reportedTotal = 0;

  for (size_t i = 0; i < stats->count; i++) {

    MemStat *statI = VectorElement(stats, MemStat, i);
    const char *tagName;

    if (statI->tag == -1) {
      Com_Print("total: %" PRIuPTR " bytes\n", statI->size);
      reportedTotal = statI->size;
      continue;
    } else if (statI->tag < MEM_TAG_TOTAL) {
      tagName = memTagNames[statI->tag];
    } else {
      tagName = va("#%d", statI->tag);
    }

    Com_Print(" [%s] %" PRIuPTR " bytes - %" PRIuPTR " blocks\n", tagName, statI->size, statI->count);
    sum += statI->size;
  }

  if (sum != reportedTotal) {
    Com_Print("WARNING: %" PRIuPTR " bytes summed vs %" PRIuPTR " bytes reported!\n", sum, reportedTotal);
  }

  Com_Print(" [console] approx. %" PRIuPTR " bytes - approx. %zu blocks\n", consoleState.size, (size_t) consoleState.strings->count);

  release(stats);
}

/**
 * @brief Initializes all engine subsystems in dependency order.
 */
static void Main_Init(void) {

  SDL_Init(SDL_INIT_EVENTS);

  Mem_Init();

  Cmd_Init();

  Cmd_Add("com_error", Com_Error_f, 0, "Trigger a test error: com_error [drop|fatal]");

  Cvar_Init();

  build = Cvar_Add("build", BUILD, CVAR_SERVER_INFO | CVAR_NO_SET, NULL);
  buildNumber = Cvar_Add("buildNumber", BUILD_NUMBER, CVAR_NO_SET, NULL);
  version = Cvar_Add("version", VERSION, CVAR_SERVER_INFO, NULL);

  dedicated = Cvar_Add("dedicated", "0", CVAR_NO_SET, "Run a dedicated server.");
  if (Str_Find(Sys_ExecutablePath(), "-dedicated")) {
    Cvar_ForceSetInteger(dedicated->name, 1);
  }

  developer = Cvar_Add("developer", "0", CVAR_DEVELOPER, "Enables shader debugging tools (developer tool).");
  editor = Cvar_Add("editor", "0", CVAR_LATCH | CVAR_SERVER_INFO, "Enables the in-game editor.");

  rconAddress = Cvar_Add("rconAddress", "", 0, "The remote console server address (defaults to current server).");
  rconPassword = Cvar_Add("rconPassword", "", CVAR_ARCHIVE, "The remote console password. "
                           "Set this on your server to enable remote administration via the in-game console. "
                           "Set this on your client to authenticate with your server.");

  threads = Cvar_Add("threads", "0", CVAR_ARCHIVE, "Specifies the number of threads to create.");
  threads->modified = false;

  timeDemo = Cvar_Add("timeDemo", "0", CVAR_DEVELOPER, "Enables timed benchmark of demo playback. A dedicated server runs its simulation as fast as it can.");
  timeScale = Cvar_Add("timeScale", "1.0", CVAR_DEVELOPER, "Controls time lapse.");

  verbose = Cvar_Add("verbose", "0", 0, "Print verbose debugging information.");

  quetoo.Debug = Main_Debug;
  quetoo.Error = Main_Error;
  quetoo.Print = Main_Print;
  quetoo.Verbose = Main_Verbose;
  quetoo.Warn = Main_Warn;

  Fs_Init(FS_AUTO_LOAD_ARCHIVES);

  // the game must be current before Cl_Init, which loads the client game, and the deferred
  // command buffer that carries +commands does not run until after it, so it leaves out the
  // +game <name> that makes it current here
  const char *game = Com_CommandLineGame();

  if (!Com_SetGame(game, Sys_LibraryDir(game, "cgame"))) {
    Com_SetGame(PRODUCT_GAME, Sys_LibraryDir(PRODUCT_GAME, "cgame"));
  }

  Thread_Init(threads->integer);

  Con_Init();

  Cmd *gameCmd = Cmd_Add("game", Main_Game_f, CMD_SYSTEM, "Change the game module: game [name].");
  Cmd_SetAutocomplete(gameCmd, Main_Game_Autocomplete_f);
  Cmd_Add("memStats", Main_MemStats_f, CMD_SYSTEM, "Print memory stats.");
  Cmd_Add("debug", Main_Debug_f, CMD_SYSTEM, "Control debugging output.");
  Cmd_Add("quit", Main_Quit_f, CMD_SYSTEM, "Quit " PRODUCT_SHORT_NAME ".");
  Cmd_Add("timeScaleUp", Main_TimeScaleUp_f, CMD_SYSTEM, "Step the time scale up to the next power of two, to 8.");
  Cmd_Add("timeScaleDown", Main_TimeScaleDown_f, CMD_SYSTEM, "Step the time scale down to the next power of two, to 0.25.");

  NetChan_Init();

  Sv_Init();

  Cl_Init();

  Com_Print(PRODUCT_SHORT_NAME " %s initialized", version->string);

  // reset debug value since Cbuf may change it from Com's "all" init
  Com_SetDebug("0");

  // block until the data installer finishes before executing user commands
  Installer_Init(dedicated->value ? Sv_InstallerFrame : Cl_InstallerFrame);

  if (Installer_ShouldRelaunch()) {
    Com_Shutdown("Restarting to apply the update\n");
  }

  // mount the data the installer wrote, if it changed any: Com_SetGame would return at once, as the
  // game is unchanged. The music streams from its files, and is closed first, so as not to hold the
  // game's directories open
  if (Installer_ChangedData()) {
    Cl_CloseMusic();
    Fs_SetGame(Com_Game(), Com_Cgame());
  }

  // after Cl_Init has executed the default binds and the product's config, so that
  // autoexec.cfg has the last word, and a dedicated server reaches it too
  if (Fs_Exists("autoexec.cfg")) {
    Cbuf_AddText("exec autoexec.cfg\n");
  }

  // execute any +commands specified on the command line
  Cbuf_InsertFromDefer();
  Cbuf_Execute();

  // dedicated server, but no explicit +map specified, begin maps.lst
  if (dedicated->value && !Com_WasInit(QUETOO_SERVER)) {
    Cbuf_AddText("nextMap\n");
    Cbuf_Execute();
  }
}

/**
 * @brief Cleans up all game engine subsystems.
 */
static void Main_Shutdown(const char *msg) {

  Com_Print("%s", msg);

  Installer_Shutdown();

  if (Com_WasInit(QUETOO_SERVER)) {
    Sv_Shutdown(msg);
  }

  if (Com_WasInit(QUETOO_CLIENT)) {
    Cl_Shutdown();
  }

  Installer_ApplyPending();

  NetChan_Shutdown();

  Thread_Shutdown();

  Con_Shutdown();

  Cvar_Shutdown();

  Cmd_Shutdown();

  Fs_Shutdown();

  Mem_Shutdown();

  SDL_Quit();

  if (Installer_ShouldRelaunch()) {
    Sys_Relaunch();
  }
}

/**
 * @brief Runs one engine frame, executing queued commands and ticking all subsystems.
 */
static void Main_Frame(const uint32_t msec) {

  Cbuf_Execute();

  if (threads->modified) {
    threads->modified = false;

    Thread_Shutdown();
    Thread_Init(threads->integer);
  }

  Sv_Frame(msec);

  Cl_Frame(msec);
}

/**
 * @brief The entry point of the program.
 */
int32_t main(int32_t argc, char *argv[]) {
  static uint32_t oldTime;
  uint32_t msec;

  printf(PRODUCT_SHORT_NAME " %s %s\n", VERSION, BUILD);

  const int sdlLinked = SDL_GetVersion();
  printf("SDL %d.%d.%d (compiled %d.%d.%d)\n",
         SDL_VERSIONNUM_MAJOR(sdlLinked),
         SDL_VERSIONNUM_MINOR(sdlLinked),
         SDL_VERSIONNUM_MICRO(sdlLinked),
         SDL_MAJOR_VERSION, SDL_MINOR_VERSION, SDL_MICRO_VERSION);

  memset(&quetoo, 0, sizeof(quetoo));

  quetoo.Init = Main_Init;
  quetoo.Shutdown = Main_Shutdown;

  for (int32_t i = 1; i < argc - 1; i++) {
    if (!Str_Compare(argv[i], "-l") || !Str_Compare(argv[i], "--logFile")) {
      quetoo.logFileName = argv[i + 1];
    }
  }

  signal(SIGINT, Sys_Signal);
  signal(SIGTERM, Sys_Signal);
#if !defined(_WIN32)
  signal(SIGHUP, Sys_Signal);
  signal(SIGQUIT, Sys_Signal);
  signal(SIGPIPE, SIG_IGN); // a peer that resets its connection must not kill the process
  Sys_InitCrashSignals();
#endif

  Com_Init(argc, argv); // let's get it started in here

#if defined(_WIN32)
  {
    // Register the product's URI scheme, e.g. quetoo://, in HKCU so no elevation is needed.
    char exePath[MAX_PATH];
    GetModuleFileName(NULL, exePath, sizeof(exePath));

    HKEY key;
    if (RegCreateKeyEx(HKEY_CURRENT_USER, "Software\\Classes\\" PRODUCT, 0, NULL,
                       REG_OPTION_NON_VOLATILE, KEY_WRITE, NULL, &key, NULL) == ERROR_SUCCESS) {
      const char *urlProto = "URL:" PRODUCT_SHORT_NAME " Protocol";
      RegSetValueEx(key, NULL, 0, REG_SZ, (const BYTE *) urlProto, (DWORD) Str_Length(urlProto) + 1);
      RegSetValueEx(key, "URL Protocol", 0, REG_SZ, (const BYTE *) "", 1);
      RegCloseKey(key);
    }

    HKEY cmdKey;
    if (RegCreateKeyEx(HKEY_CURRENT_USER, "Software\\Classes\\" PRODUCT "\\shell\\open\\command", 0, NULL,
                       REG_OPTION_NON_VOLATILE, KEY_WRITE, NULL, &cmdKey, NULL) == ERROR_SUCCESS) {
      char cmd[MAX_PATH + 8];
      Str_Format(cmd, sizeof(cmd), "\"%s\" \"%%1\"", exePath);
      RegSetValueEx(cmdKey, NULL, 0, REG_SZ, (const BYTE *) cmd, (DWORD) Str_Length(cmd) + 1);
      RegCloseKey(cmdKey);
    }
  }
#endif

  // Handle a launch by the product's URI scheme (Linux / Windows pass the URL as argv).
  for (int32_t i = 1; i < argc; i++) {
    if (!Str_CompareN(argv[i], PRODUCT_URL_SCHEME, Str_Length(PRODUCT_URL_SCHEME))) {
      Cbuf_AddText(va("connect %s\n", argv[i] + Str_Length(PRODUCT_URL_SCHEME)));
      break;
    }
  }

#if defined(__linux__)
  Sys_InstallDesktopEntry();
  Sys_InstallLocalBin();
#endif

  jmpSet = true;

  while (true) { // this is our main loop

    if (sysSignalReceived) {
      Com_Shutdown("Received signal %d, quitting...\n", sysSignalReceived);
    }

    if (setjmp(env)) { // an ERROR_DROP was thrown
      Com_Warn("Error detected, recovering..\n");
      continue;
    }

    if (timeScale->modified) {
      timeScale->modified = false;
      timeScale->value = Clampf(timeScale->value, TIME_SCALE_MIN, TIME_SCALE_MAX);
    }

    do {
      quetoo.ticks = (uint32_t) SDL_GetTicks();
      msec = (quetoo.ticks - oldTime) * timeScale->value;
    } while (msec < 1 && !(dedicated->value && timeDemo->value));

    Main_Frame(msec);

    oldTime = quetoo.ticks;
  }
}
