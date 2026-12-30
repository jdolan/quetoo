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

#include "common.h"

/*
 * FIXME: This is a hack. I'd rather see this implemented as a Windows-only console appender
 * in console.c or something.
 */
#if defined(_WIN32) && defined(_DEBUG) && defined(_MSC_VER)
 #include <Windows.h>
#endif

/**
 * @brief Logs a string to the log file.
 */
void Com_LogString(const char *str) {

  if (!str || !*str || !quetoo.logFile) {
    return;
  }

  fputs(str, quetoo.logFile);
  fflush(quetoo.logFile);
}

/**
 * @see common.h
 */
const char *Com_CommandLineGame(void) {

  for (int32_t i = 1; i < Com_Argc() - 1; i++) {

    if (!Str_Compare(Com_Argv(i), "+game")) {

      // a bare +game asks what the game is, and the next token is the command
      // after it rather than a name
      if (*Com_Argv(i + 1) != '+') {
        return Com_Argv(i + 1);
      }
    } else if (!Str_Compare(Com_Argv(i), "+set") && !SDL_strcasecmp(Com_Argv(i + 1), "game")) {

      if (*Com_Argv(i + 2)) {
        return Com_Argv(i + 2);
      }
    }
  }

  return PRODUCT_GAME;
}

/**
 * @return The directory named by `-w`, to which everything is written, or `NULL`.
 * @remarks `Fs_Init` reads the same option, after the log has opened.
 */
static const char *Com_CommandLineWriteDir(void) {

  for (int32_t i = 1; i < Com_Argc() - 1; i++) {
    if (!Str_Compare(Com_Argv(i), "-w") || !Str_Compare(Com_Argv(i), "--wpath")) {
      return Com_Argv(i + 1);
    }
  }

  return NULL;
}

/**
 * @brief Sets up a log file where `Fs_Init` will write: the `-w` directory if one was
 * given, else the game's directory in the user's data directory.
 */
static void Com_InitLog(void) {

  const char *logName = quetoo.logFileName ? : PRODUCT ".log";
  const char *writeDir = Com_CommandLineWriteDir();

  char path[MAX_OS_PATH];
  if (Sys_IsAbsolutePath(logName)) {
    Str_Copy(path, logName, sizeof(path));
  } else if (writeDir) {
    Str_Format(path, sizeof(path), "%s/%s", writeDir, logName);
  } else {
    Str_Format(path, sizeof(path), "%s/%s/%s", Sys_UserDir(), Com_CommandLineGame(), logName);
  }

  char dir[MAX_OS_PATH];
  Str_Copy(dir, path, sizeof(dir));
  char *sep = Str_FindLastChar(dir, '/');
  if (!sep) { sep = Str_FindLastChar(dir, '\\'); }
  if (sep) { *sep = '\0'; }
  SDL_CreateDirectory(dir);

  quetoo.logFile = fopen(path, "w");
  if (!quetoo.logFile) {
    fprintf(stderr, "Failed to open log file %s\n", path);
  }

  Com_LogString(va(PRODUCT_SHORT_NAME " %s %s\n", VERSION, BUILD));

  if (Com_Argc()) {
    Com_LogString("Launch arguments:\n");

    for (int32_t i = 0; i < Com_Argc(); i++) {
      Com_LogString(va("%s\n", Com_Argv(i)));
    }
  }
}

/**
 * @return The game module that is current.
 */
const char *Com_Game(void) {
  return quetoo.game;
}

/**
 * @brief Writes a random RFC 4122 version 4 UUID to `out`, which must hold at least 37 bytes.
 */
void Com_Uuid(char *out, size_t len) {

  const uint32_t a = (uint32_t) SDL_rand(INT32_MAX);
  const uint32_t b = (uint32_t) SDL_rand(INT32_MAX);
  const uint32_t c = (uint32_t) SDL_rand(INT32_MAX);
  const uint32_t d = (uint32_t) SDL_rand(INT32_MAX);

  Str_Format(out, len, "%08x-%04x-%04x-%04x-%04x%08x",
             a,
             b & 0xffff,
             (b >> 16 & 0x0fff) | 0x4000, // version 4
             (c & 0x3fff) | 0x8000,       // variant 1
             c >> 16 & 0xffff,
             d);
}

/**
 * @return The game module providing the client game.
 */
const char *Com_Cgame(void) {
  return quetoo.cgame;
}

/**
 * @return True if `game` names a game directory that may be made current.
 */
bool Com_IsValidGame(const char *game) {

  return game && *game
         && Str_Length(game) < MAX_GAME
         && Str_Compare(game, ".")
         && !Str_Find(game, "..")
         && !Str_Find(game, "/")
         && !Str_Find(game, "\\")
         && !Str_Find(game, ":");
}

/**
 * @brief The most roots that `Com_EnumerateGames` reads.
 */
#define MAX_GAME_ROOTS 16

/**
 * @brief `Com_EnumerateGames` context.
 */
typedef struct {
  const char *roots[MAX_GAME_ROOTS];
  size_t numRoots;
} ComEnumerateGames;

/**
 * @brief `FsEnumerator` for `Com_EnumerateGames`, which collects the roots.
 */
static void Com_EnumerateGames_root(const char *root, void *data) {
  ComEnumerateGames *games = data;

  if (games->numRoots < lengthof(games->roots)) {
    games->roots[games->numRoots++] = root;
  }
}

/**
 * @return True if `root` holds the game `game`: a directory, not itself a root, with a `game.lst`.
 */
static bool Com_EnumerateGames_holds(const ComEnumerateGames *games, const char *root, const char *game) {

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/%s", root, game);

  SDL_PathInfo info;
  if (!SDL_GetPathInfo(path, &info) || info.type != SDL_PATHTYPE_DIRECTORY) {
    return false;
  }

  for (size_t i = 0; i < games->numRoots; i++) {
    if (!Str_Compare(path, games->roots[i])) {
      return false;
    }
  }

  Str_Append(path, "/game.lst", sizeof(path));
  return SDL_GetPathInfo(path, &info) && info.type == SDL_PATHTYPE_FILE;
}

/**
 * @brief Calls `func` once for each installed game, with its name and the first directory of the
 * game that holds a `game.lst`. A directory with no `game.lst` is not listed.
 */
void Com_EnumerateGames(ComGameEnumerator func, void *data) {

  ComEnumerateGames games = { .numRoots = 0 };

  Fs_EnumerateRoots(Com_EnumerateGames_root, &games);

  for (size_t r = 0; r < games.numRoots; r++) {

    int32_t count;
    char **names = SDL_GlobDirectory(games.roots[r], "*", 0, &count);
    if (!names) {
      continue;
    }

    for (int32_t i = 0; i < count; i++) {
      const char *game = names[i];

      if (*game == '.' || !Com_IsValidGame(game) || !Com_EnumerateGames_holds(&games, games.roots[r], game)) {
        continue;
      }

      bool seen = false;
      for (size_t k = 0; k < r && !seen; k++) {
        seen = Com_EnumerateGames_holds(&games, games.roots[k], game);
      }

      if (seen) {
        continue;
      }

      char dir[MAX_OS_PATH];
      Str_Format(dir, sizeof(dir), "%s/%s", games.roots[r], game);

      func(game, dir, data);
    }

    SDL_free(names);
  }
}

/**
 * @brief What may be transferred between a client and a server. A file outside these, `autoexec.cfg` for one,
 * would run on the client at every launch after it.
 */
static const char *downloadPatterns[] = {
  "*.pk3",
  "docs/*",
  "maps/*",
  "mapshots/*",
  "scenarios/*",
  "models/*",
  "sounds/*",
  "sky/*",
  "textures/*",
  NULL
};

/**
 * @return True if `filename` may be transferred between a client and a server.
 */
bool Com_IsValidDownload(const char *filename) {

  if (!filename) {
    return false;
  }

  bool allowed = false;
  for (const char **pattern = downloadPatterns; *pattern; pattern++) {
    if (GlobMatch(*pattern, filename, GLOB_FLAGS_NONE)) {
      allowed = true;
      break;
    }
  }

  if (!allowed) {
    return false;
  }

  if (!filename || !*filename || *filename == '/') {
    return false;
  }

  if (Str_Find(filename, "..") || Str_FindChar(filename, ' ') || Str_FindChar(filename, ':')) {
    return false;
  }

  const char *base = Basename(filename);
  const size_t len = Str_Length(base);

  if (len && base[len - 1] == '.') {
    return false;
  }

  const char *ext = Str_FindLastChar(base, '.');

  if (ext && (!Str_CaseCompare(ext, ".so") ||
              !Str_CaseCompare(ext, ".dll") ||
              !Str_CaseCompare(ext, ".dylib"))) {
    return false;
  }

  return true;
}

/**
 * @brief Makes the given game current: points the filesystem at it, records it,
 * and runs its autoexec.cfg.
 * @param game The game directory to make current.
 * @param cgame The game directory providing the client game, or `NULL`.
 * @return True if the game is current on return, false if the name was rejected.
 */
bool Com_SetGame(const char *game, const char *cgame) {

  if (!Com_IsValidGame(game)) {
    Com_Warn("Invalid game: %s\n", game ? : "(null)");
    return false;
  }

  if (!Str_Compare(quetoo.game, game) && !Str_Compare(quetoo.cgame, cgame ? : "")) {
    return true;
  }

  // startup queues the first game's autoexec.cfg itself, once the client has
  // executed the product's config ahead of it; only a change from one game to
  // another has to queue the new game's from here, and the client executes a
  // new product's config ahead of it
  const bool initial = *quetoo.game == '\0';

  if (!Fs_SetGame(game, cgame)) {
    return false;
  }

  Str_Copy(quetoo.game, game, sizeof(quetoo.game));
  Str_Copy(quetoo.cgame, cgame ? : "", sizeof(quetoo.cgame));

  if (!initial && Fs_Exists("autoexec.cfg")) {
    Cbuf_AddText("exec autoexec.cfg\n");
  }

  return true;
}

// max len we'll try to parse for a category
#define DEBUG_CATEGORY_MAX_LEN  32

const char *DEBUG_CATEGORIES[DEBUG_TOTAL] = {
  "ai",
  "cgame",
  "client",
  "collision",
  "common",
  "console",
  "filesystem",
  "game",
  "net",
  "pmoveClient",
  "pmoveServer",
  "renderer",
  "server",
  "sound",
  "ui",
  "editor",
  "installer",
};

/**
 * @return True if the specified debug flag(s) are enabled.
 */
bool Com_IsDebug(const DebugFlags debug) {
  return (quetoo.debugMask & debug) != 0;
}

/**
 * @return A string containing all enabled debug categories.
 */
const char *Com_GetDebug(void) {
  static char debug[MAX_STRING_CHARS];

  debug[0] = '\0';

  for (size_t i = 0; i < lengthof(DEBUG_CATEGORIES); i++) {
    if (quetoo.debugMask & (1 << i)) {
      if (Str_Length(debug)) {
        Str_Append(debug, " ", sizeof(debug));
      }
      Str_Append(debug, DEBUG_CATEGORIES[i], sizeof(debug));
    }
  }

  if (quetoo.debugMask & DEBUG_BREAKPOINT) {
    Str_Append(debug, " breakpoint", sizeof(debug));
  }

  return debug;
}

/**
 * @brief Parses a debug string and sets up the `quetoo.debug` value
 */
void Com_SetDebug(const char *debug) {

  static char token[DEBUG_CATEGORY_MAX_LEN];

  Parser parser = Parse_Init(debug, PARSER_NO_COMMENTS);

  while (true) {

    if (!Parse_Token(&parser, PARSE_NO_WRAP, token, sizeof(token))) {
      break;
    }

    if (!Str_Compare(token, "none") || !Str_Compare(token, "0")) {
      quetoo.debugMask = 0;
    } else if (!Str_Compare(token, "breakpoint") || !Str_Compare(token, "bp")) {
      quetoo.debugMask ^= DEBUG_BREAKPOINT;
    } else if (!Str_Compare(token, "any") || !Str_Compare(token, "all")) {
      quetoo.debugMask ^= DEBUG_ALL;
    } else {
      for (size_t i = 0; i < lengthof(DEBUG_CATEGORIES); i++) {
        if (!Str_Compare(token, DEBUG_CATEGORIES[i])) {
          quetoo.debugMask ^= (1 << i);
        }
      }
    }
  }
}

/**
 * @brief A helper to handle function name embedding in common debug / warn / error routines.
 * @param str The outbut buffer.
 * @param size The size of the output buffer.
 * @param func An optional function name to prepend.
 * @param fmt The format string.
 * @param args The format arguments.
 * @return The number of characters printed.
 */
__attribute__((format(printf, 4, 0)))
static int32_t Com_Sprintfv(char *str, size_t size, const char *func, const char *fmt, va_list args) {

  assert(str);
  assert(size);
  assert(fmt);

  size_t len = 0;

  if (func) {
    if (fmt[0] == '!') { // skip it
      fmt++;
    } else {
      Str_Format(str, (size_t) size, "%s: ", func);
      len = Str_Length(str);
    }
  }

  const int32_t count = vsnprintf(str + len, size - len, fmt, args);

  /*
   * FIXME: This is a hack. I'd rather see this implemented as a Windows-only console appender
   * in console.c or something.
   */
#if defined(_WIN32) && defined(_DEBUG) && defined(_MSC_VER)
  OutputDebugString(str);
#endif

  return count;
}

/**
 * @brief Print a debug statement. If the format begins with '!', the function name is omitted.
 */
void Com_Debug_(const DebugFlags debug, const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Debugv_(debug, func, fmt, args);

  va_end(args);
}

/**
 * @brief Print a debug statement. If the format begins with '!', the function name is omitted.
 */
void Com_Debugv_(const DebugFlags debug, const char *func, const char *fmt, va_list args) {

  if ((quetoo.debugMask & debug) == 0) {
    return;
  }

  char msg[MAX_PRINT_MSG];
  Com_Sprintfv(msg, sizeof(msg), func, fmt, args);

  Com_LogString(msg);

  if (quetoo.Debug) {
    quetoo.Debug(debug, (const char *) msg);
  } else {
    fputs(msg, stdout);
    fflush(stdout);
  }
}

/**
 * @brief An error condition has occurred. This function does not return.
 */
void Com_Error_(Err error, const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Errorv_(error, func, fmt, args);

  va_end(args);
}

#include <SDL3/SDL_assert.h>

/**
 * @brief An error condition has occurred. This function does not return.
 */
void Com_Errorv_(Err error, const char *func, const char *fmt, va_list args) {

  if (quetoo.recursiveError) {
    if (quetoo.Error) {
      quetoo.Error(ERROR_FATAL, "Recursive error\n");
    } else {
      fputs("Recursive error\n", stderr);
      fflush(stderr);
      exit(error);
    }
  } else {
    quetoo.recursiveError = true;
  }

  char msg[MAX_PRINT_MSG];
  Com_Sprintfv(msg, sizeof(msg), func, fmt, args);

  Com_LogString(msg);

  if (quetoo.Error) {
    quetoo.Error(error, msg);
  } else {
    fputs(msg, stderr);
    fflush(stderr);
    exit(error);
  }

  quetoo.recursiveError = false;
}

/**
 * @brief Console command to trigger a test error. Usage: `com_error [drop|fatal]`
 */
void Com_Error_f(void) {

  const Err err = !Str_Compare(Cmd_Argv(1), "fatal") ? ERROR_FATAL : ERROR_DROP;
  Com_Error(err, "Test error (%s)\n", err == ERROR_FATAL ? "fatal" : "drop");
}

/**
 * @brief Formats and prints a message to the console or stdout.
 */
void Com_Print(const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Printv(fmt, args);

  va_end(args);
}

/**
 * @brief Formats and prints a `va_list` message to the console or stdout.
 */
void Com_Printv(const char *fmt, va_list args) {

  char msg[MAX_PRINT_MSG];
  Com_Sprintfv(msg, sizeof(msg), NULL, fmt, args);

  Com_LogString(msg);

  if (quetoo.Print) {
    quetoo.Print(msg);
  } else {
    fputs(msg, stdout);
    fflush(stdout);
  }
}

/**
 * @brief Prints a warning message.
 */
void Com_Warn_(const char *func, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Warnv_(func, fmt, args);

  va_end(args);
}

/**
 * @brief Prints a warning message.
 */
void Com_Warnv_(const char *func, const char *fmt, va_list args) {

  char msg[MAX_PRINT_MSG];
  Com_Sprintfv(msg, sizeof(msg), func, fmt, args);

  Com_LogString(msg);

  if (quetoo.Warn) {
    quetoo.Warn(msg);
  } else {
    fprintf(stderr, "WARNING: %s", msg);
    fflush(stderr);
  }
}

/**
 * @brief Formats and prints a verbose diagnostic message (only visible when verbose output is enabled).
 */
void Com_Verbose(const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  Com_Verbosev(fmt, args);

  va_end(args);
}

/**
 * @brief Formats and prints a verbose diagnostic `va_list` message (only visible when verbose output is enabled).
 */
void Com_Verbosev(const char *fmt, va_list args) {

  char msg[MAX_PRINT_MSG];
  Com_Sprintfv(msg, sizeof(msg), NULL, fmt, args);

  Com_LogString(msg);

  if (quetoo.Verbose) {
    quetoo.Verbose((const char *) msg);
  } else {
    fputs(msg, stdout);
    fflush(stdout);
  }
}

/**
 * @brief Initializes the global arguments list and dispatches to an underlying
 * implementation, if provided. Should be called shortly after program
 * execution begins.
 */
void Com_Init(int32_t argc, char *argv[]) {

  quetoo.argc = argc;
  quetoo.argv = argv;

  // options that any Com_* implementation can use
  for (int32_t i = 1; i < Com_Argc(); i++) {

    // if we specified debug mode, quickly set it to all here
    // so that early systems prior to init can write stuff out
    if (!Str_Compare(Com_Argv(i), "-d") ||
        !Str_Compare(Com_Argv(i), "--debug") ||
        !Str_Compare(Com_Argv(i), "+debug")) {
      Com_SetDebug("all");
      continue;
    }
  }

  Com_InitLog();

  if (quetoo.Init) {
    quetoo.Init();
  }
}

/**
 * @brief Program exit point under normal circumstances. Dispatches to a
 * specialized implementation, if provided, or simply prints the message and
 * exits. This function does not return.
 */
void Com_Shutdown(const char *fmt, ...) {
  va_list args;
  char msg[MAX_PRINT_MSG];

  fmt = fmt ? : ""; // normal shutdown will actually pass NULL

  va_start(args, fmt);
  vsnprintf(msg, sizeof(msg), fmt, args);
  va_end(args);

  if (quetoo.Shutdown) {
    quetoo.Shutdown(msg);
  } else {
    Com_Print("%s", msg);
  }

  // close log file
  if (quetoo.logFile) {
    fclose(quetoo.logFile);
    quetoo.logFile = NULL;
  }

  exit(0);
}

/**
 * @brief Returns non-zero if all bits of `s` are set in the initialized subsystems mask.
 */
uint32_t Com_WasInit(uint32_t s) {
  return quetoo.subsystems & s;
}

/**
 * @brief Marks the specified subsystem bits as initialized in the global state.
 */
void Com_InitSubsystem(uint32_t s) {
  quetoo.subsystems |= s;
}

/**
 * @brief Clears the specified subsystem bits from the initialized subsystems mask.
 */
void Com_QuitSubsystem(uint32_t s) {
  quetoo.subsystems &= ~s;
}

/**
 * @brief Returns the command line argument count.
 */
int32_t Com_Argc(void) {
  return quetoo.argc;
}

/**
 * @brief Returns the command line argument at the specified index.
 */
char *Com_Argv(int32_t arg) {
  if (arg < 0 || arg >= Com_Argc()) {
    return "";
  }
  return quetoo.argv[arg];
}

/**
 * @brief Prints a key-value info string in human-readable form to the console.
 */
void Com_PrintInfo(const char *s) {
  char key[512];
  char value[512];
  char *o;
  intptr_t l;

  if (*s == '\\') {
    s++;
  }
  while (*s) {
    o = key;
    while (*s && *s != '\\' && o < key + sizeof(key) - 1) {
      *o++ = *s++;
    }
    while (*s && *s != '\\') { // skip excess if truncated
      s++;
    }

    l = o - key;
    if (l < 20) {
      memset(o, ' ', 20 - l);
      key[20] = 0;
    } else {
      *o = 0;
    }
    Com_Print("%s", key);

    if (!*s) {
      Com_Print("MISSING VALUE\n");
      return;
    }

    o = value;
    s++;
    while (*s && *s != '\\' && o < value + sizeof(value) - 1) {
      *o++ = *s++;
    }
    while (*s && *s != '\\') { // skip excess if truncated
      s++;
    }
    *o = 0;

    if (*s) {
      s++;
    }
    Com_Print("%s\n", value);
  }
}
