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


#include "sys.h"
#include "filesystem.h"

#include <errno.h>
#include <signal.h>
#include <time.h>

#if !defined(_WIN32)
  #include <unistd.h>
#endif

#if defined(_WIN32)
  #include <windows.h>
  #include <shlobj.h>
  #include <DbgHelp.h>
#endif

#if defined(__APPLE__)
  #include <mach-o/dyld.h>
#endif

#if HAVE_DLFCN_H
  #include <dlfcn.h>
#endif

#if HAVE_EXECINFO
  #include <execinfo.h>
  #define MAX_BACKTRACE_SYMBOLS 50
#endif

#if HAVE_SYS_TIME_H
  #include <sys/time.h>
#endif

#if !defined(_WIN32)
  #include <fcntl.h>
#endif

#include <SDL3/SDL.h>

/**
 * @return The current executable path (argv[0]).
 * @remarks Resolved once and cached. An update applied on the way out renames
 * this file, and the Linux resolver follows the inode rather than the name, so
 * a later call would otherwise answer with the displaced copy.
 */
const char *Sys_ExecutablePath(void) {
  static char path[MAX_OS_PATH];

  if (*path) {
    return path;
  }

#if defined(__APPLE__)
  uint32_t i = sizeof(path);

  if (_NSGetExecutablePath(path, &i) > -1) {
    return path;
  }

#elif defined(__linux__)

  if (readlink(va("/proc/%d/exe", getpid()), path, sizeof(path) - 1) > -1) {
    path[sizeof(path) - 1] = '\0';
    return path;
  }

#elif defined(_WIN32)

  if (GetModuleFileName(0, path, sizeof(path))) {
    return path;
  }

#endif

  Com_Warn("Failed to resolve executable path\n");
  return NULL;
}

void Sys_Relaunch(void) {

  const char *exe = Sys_ExecutablePath();
  if (exe == NULL) {
    return;
  }

#if defined(_WIN32)

  char cmd[MAX_STRING_CHARS] = { '\0' };
  size_t length = 0;

  for (int32_t i = 0; i < Com_Argc(); i++) {
    const int32_t n = Str_Format(cmd + length, sizeof(cmd) - length, "%s\"%s\"",
                                 i ? " " : "", Com_Argv(i));
    if (n < 0 || (size_t) n >= sizeof(cmd) - length) {
      Com_Warn("Failed to build the relaunch command line\n");
      return;
    }
    length += n;
  }

  STARTUPINFO si = { .cb = sizeof(si) };
  PROCESS_INFORMATION pi = { 0 };

  if (CreateProcess(exe, cmd, NULL, NULL, FALSE, 0, NULL, NULL, &si, &pi)) {
    CloseHandle(pi.hThread);
    CloseHandle(pi.hProcess);
  } else {
    Com_Warn("Failed to relaunch %s: %lu\n", exe, GetLastError());
  }

#else

  execv(exe, quetoo.argv);

  Com_Warn("Failed to relaunch %s: %s\n", exe, strerror(errno));

#endif
}

/**
 * @return The current user's name.
 */
const char *Sys_Username(void) {
  const char *name = getenv("USER");
  if (!name || !*name) { name = getenv("USERNAME"); }
  if (!name || !*name) { name = "unknown"; }
  return name;
}

/**
 * @brief Returns the current user's directory for the product, its save folder.
 *
 * @details Uses `SDL_GetPrefPath`, which yields a platform-conventional
 * per-user, per-app directory, named for the product (`PRODUCT_SHORT_NAME`):
 *   - Windows: `%APPDATA%\WickedOldGames\Quetoo`
 *   - macOS:   `~/Library/Application Support/WickedOldGames/Quetoo`
 *   - Linux:   `$XDG_DATA_HOME/WickedOldGames/Quetoo` (or `~/.local/share/WickedOldGames/Quetoo`)
 *
 * Aces, built as itself, has `WickedOldGames/Aces`, apart from the `WickedOldGames/Quetoo/aces`
 * that it has as a mod of Quetoo.
 */
const char *Sys_UserDir(void) {
  static char userDir[MAX_OS_PATH];

  if (*userDir == '\0') {
    char *pref = SDL_GetPrefPath("WickedOldGames", PRODUCT_SHORT_NAME);
    if (pref == NULL) {
      Com_Error(ERROR_FATAL, "SDL_GetPrefPath failed: %s\n", SDL_GetError());
    }

    {
      const size_t prefLen = Str_Length(pref);
      if (prefLen > 0 && (pref[prefLen - 1] == '/' || pref[prefLen - 1] == '\\')) {
        pref[prefLen - 1] = '\0';
      }
    }

    Str_Copy(userDir, pref, sizeof(userDir));
    SDL_free(pref);
  }

  return userDir;
}

char *Sys_RealPath(const char *path) {
#if defined(_WIN32)
  return _fullpath(NULL, path, 0);
#else
  return realpath(path, NULL);
#endif
}

/**
 * @brief Warns if the image that loaded is not the one at the given path.
 * @details dyld searches DYLD_LIBRARY_PATH for a library's leaf name before it
 * honors the path it was given, so a module of the same name in another
 * directory silently wins. Every game module is named game.so or cgame.so, so
 * this is a real hazard wherever that variable is set, as Xcode sets it.
 */
static void Sys_CheckLibrary(const char *path) {
#if defined(__APPLE__)

  char *expected = Sys_RealPath(path);
  if (!expected) {
    return;
  }

  bool loaded = false;
  for (uint32_t i = 0; i < _dyld_image_count() && !loaded; i++) {

    const char *image = _dyld_get_image_name(i);
    if (!image) {
      continue;
    }

    char *actual = Sys_RealPath(image);
    if (actual) {
      loaded = !Str_Compare(actual, expected);
      free(actual);
    }
  }

  if (!loaded) {
    Com_Warn("%s is not the image that loaded; check DYLD_LIBRARY_PATH\n", path);
  }

  free(expected);
#endif
}

/**
 * @return The platform's file name for the named module.
 */
static const char *Sys_LibraryName(const char *name) {

#if defined(_WIN32)
  return va("%s.dll", name);
#else
  return va("%s.so", name);
#endif
}

/**
 * @return True if `game` provides the module `name`, with no fallback.
 */
bool Sys_HasLibrary(const char *game, const char *name) {
  char path[MAX_OS_PATH];

  return Fs_FindLibrary(game, Sys_LibraryName(name), path, sizeof(path));
}

/**
 * @return The game directory providing the module `name` for `game`, or `NULL`
 * if neither it nor the default game does.
 */
const char *Sys_LibraryDir(const char *game, const char *name) {

  char path[MAX_OS_PATH];
  const char *soName = Sys_LibraryName(name);

  if (Fs_FindLibrary(game, soName, path, sizeof(path))) {
    return game;
  }

  if (Fs_FindLibrary(DEFAULT_GAME, soName, path, sizeof(path))) {
    return DEFAULT_GAME;
  }

  return NULL;
}

/**
 * @brief Opens a shared library by name from the named game directory.
 * @param game The game directory name, e.g. @c "ctf".
 * @param name The library basename, e.g. @c "game".
 * @return A handle to the library, or `NULL`.
 */
void *Sys_OpenLibrary(const char *game, const char *name) {

  char path[MAX_OS_PATH];
  if (!Fs_FindLibrary(game, Sys_LibraryName(name), path, sizeof(path))) {
    return NULL;
  }

  Com_Print("  Loading %s...\n", path);

  void *handle = dlopen(path, RTLD_LAZY | RTLD_LOCAL);
  if (!handle) {
    Com_Warn("%s\n", dlerror());
    return NULL;
  }

  Sys_CheckLibrary(path);
  return handle;
}

/**
 * @brief Closes an open game module.
 * @return `NULL`, so that a handle may be cleared as it is closed.
 */
void *Sys_CloseLibrary(void *handle) {

  if (handle) {
    dlclose(handle);
  }

  return NULL;
}

/**
 * @return The address of the symbol `name` that the open library exports, or `NULL` if it exports
 * none by that name.
 */
void *Sys_LibrarySymbol(void *handle, const char *name) {

  assert(handle);
  assert(name);

  return dlsym(handle, name);
}

/**
 * @brief Opens and loads the specified shared library. The function identified by
 * `entryPoint` is resolved and invoked with the specified parameters, its
 * return value returned by this function.
 */
void *Sys_LoadLibrary(void *handle, const char *entryPoint, void *params) {
  typedef void *EntryPointFunc(void *);
  EntryPointFunc *entryPointFunc;

  assert(handle);
  assert(entryPoint);

  entryPointFunc = (EntryPointFunc *) dlsym(handle, entryPoint);
  if (!entryPointFunc) {
    Com_Warn("Failed to resolve entry point: %s\n", entryPoint);
    return NULL;
  }

#if defined(__APPLE__)
  // dlopen may resolve an image already in the process rather than the file it
  // was handed, so report where the entry point actually came from. dladdr and
  // Dl_info are a glibc extension gated behind _GNU_SOURCE, and only dyld
  // redirects a path by its leaf name, so this stays where it is needed.
  Dl_info info;
  if (dladdr((void *) entryPointFunc, &info) && info.dli_fname) {
    Com_Print("  %s from %s\n", entryPoint, info.dli_fname);
  }
#endif

  return entryPointFunc(params);
}

/**
 * @brief On Linux archive installs, writes a .desktop file to
 * ~/.local/share/applications/ so the game appears in the system launcher.
 * No-op for system-managed installs (deb/rpm under /usr/).
 */
#if defined(__linux__)
void Sys_InstallDesktopEntry(void) {

  const char *exe = Sys_ExecutablePath();
  if (!exe) {
    return;
  }

  // Skip system-managed installs; the package manager owns desktop integration.
  if (Str_CompareN(exe, "/usr/", 5) == 0) {
    return;
  }

  // Derive install prefix by stripping /bin/<name>.
  char prefix[MAX_OS_PATH];
  Str_Copy(prefix, exe, sizeof(prefix));
  char *bin = Str_Find(prefix, "/bin/");
  if (!bin) {
    return;
  }
  *bin = '\0';

  char iconPath[MAX_OS_PATH];
  Str_Format(iconPath, sizeof(iconPath),
    "%s/share/icons/hicolor/256x256/apps/" PRODUCT ".png", prefix);

  // Destination: ~/.local/share/applications/<product>.desktop
  char desktopDest[MAX_OS_PATH];
  {
    const char *xdg = getenv("XDG_DATA_HOME");
    char dataHome[MAX_OS_PATH];
    if (xdg && *xdg) {
      Str_Copy(dataHome, xdg, sizeof(dataHome));
    } else {
      Str_Format(dataHome, sizeof(dataHome), "%s/.local/share", getenv("HOME") ? getenv("HOME") : "");
    }
    Str_Format(desktopDest, sizeof(desktopDest), "%s/applications/" PRODUCT ".desktop", dataHome);
  }

  // Skip writing if Exec= already points at this binary (no change needed).
  char expectedExec[MAX_OS_PATH];
  Str_Format(expectedExec, sizeof(expectedExec), "Exec=%s", exe);
  if (SDL_GetPathInfo(desktopDest, NULL)) {
    FILE *f = fopen(desktopDest, "r");
    if (f) {
      char contents[4096] = "";
      contents[fread(contents, 1, sizeof(contents) - 1, f)] = '\0';
      fclose(f);
      const bool upToDate = Str_Find(contents, expectedExec) != NULL;
      if (upToDate) {
        return;
      }
    }
  }

  char dir[MAX_OS_PATH];
  Str_Copy(dir, desktopDest, sizeof(dir));
  {
    char *slash = Str_FindLastChar(dir, '/');
    if (slash) { *slash = '\0'; }
  }
  SDL_CreateDirectory(dir);

  char *content = NULL;
  SDL_asprintf(&content,
    "[Desktop Entry]\n"
    "Name=" PRODUCT_NAME "\n"
    "Comment=" PRODUCT_DESCRIPTION "\n"
    "Exec=%s %%U\n"
    "Icon=%s\n"
    "Terminal=false\n"
    "Type=Application\n"
    "Categories=Game;ActionGame;\n"
    "MimeType=x-scheme-handler/" PRODUCT ";\n"
    "StartupNotify=true\n",
    exe, iconPath);

  FILE *df = fopen(desktopDest, "w");
  if (df) {
    fputs(content, df);
    fclose(df);
  } else {
    Com_Warn("Failed to install desktop entry: %s\n", desktopDest);
  }

  free(content);

  // Register the product's URI scheme handler, e.g. quetoo://, for this user session.
  const char *args[] = { "update-desktop-database", dir, NULL };

  const SDL_PropertiesID props = SDL_CreateProperties();
  SDL_SetPointerProperty(props, SDL_PROP_PROCESS_CREATE_ARGS_POINTER, args);
  SDL_SetNumberProperty(props, SDL_PROP_PROCESS_CREATE_STDIN_NUMBER, SDL_PROCESS_STDIO_NULL);
  SDL_SetNumberProperty(props, SDL_PROP_PROCESS_CREATE_STDOUT_NUMBER, SDL_PROCESS_STDIO_NULL);
  SDL_SetNumberProperty(props, SDL_PROP_PROCESS_CREATE_STDERR_NUMBER, SDL_PROCESS_STDIO_NULL);

  SDL_Process *process = SDL_CreateProcessWithProperties(props);
  SDL_DestroyProperties(props);

  if (process) {
    int status;
    if (SDL_WaitProcess(process, true, &status) && status) {
      Com_Warn("update-desktop-database %s exited with %d\n", dir, status);
    }
    SDL_DestroyProcess(process);
  } else {
    Com_Warn("Failed to run update-desktop-database: %s\n", SDL_GetError());
  }
}

/**
 * @brief On Linux archive installs, creates symlinks in ~/.local/bin pointing
 * to the game's executables, making them available on the user's $PATH.
 * No-op for system-managed installs (deb/rpm under /usr/).
 */
void Sys_InstallLocalBin(void) {

  static const char *names[] = { PRODUCT, "quemap", PRODUCT "-dedicated", NULL };

  const char *exe = Sys_ExecutablePath();
  if (!exe || Str_CompareN(exe, "/usr/", 5) == 0) {
    return;
  }

  char prefix[MAX_OS_PATH];
  Str_Copy(prefix, exe, sizeof(prefix));
  char *bin = Str_Find(prefix, "/bin/");
  if (!bin) {
    return;
  }
  *bin = '\0';

  char localBin[MAX_OS_PATH];
  {
    const char *home = getenv("HOME");
    Str_Format(localBin, sizeof(localBin), "%s/.local/bin", home ? home : "");
  }
  SDL_CreateDirectory(localBin);

  for (const char * const *name = names; *name; name++) {
    char src[MAX_OS_PATH];
    Str_Format(src, sizeof(src), "%s/bin/%s", prefix, *name);

    if (!SDL_GetPathInfo(src, NULL)) {
      continue;
    }

    char dest[MAX_OS_PATH];
    Str_Format(dest, sizeof(dest), "%s/%s", localBin, *name);

    char current[MAX_OS_PATH] = { 0 };
    const ssize_t rlen = readlink(dest, current, sizeof(current) - 1);
    if (rlen > 0) {
      current[rlen] = '\0';
      if (Str_Compare(current, src) == 0) {
        continue;
      }
      SDL_RemovePath(dest);
    }

    if (symlink(src, dest) != 0) {
      Com_Warn("Failed to install %s to %s: %s\n", src, dest, strerror(errno));
    }
  }
}
#endif

/**
 * @brief On platforms supporting it, capture a backtrace.
 * @return Heap-allocated string; caller must `free()`.
 * @param start How many frames to skip
 * @param count How many frames total to include
 */
char *Sys_Backtrace(uint32_t start, uint32_t maxCount) {
  char buf[8192] = "";

#if HAVE_EXECINFO
  void *symbols[MAX_BACKTRACE_SYMBOLS];
  const int32_t symbolCount = backtrace(symbols, MAX_BACKTRACE_SYMBOLS);

  char **strings = backtrace_symbols(symbols, symbolCount);

  for (uint32_t i = start, s = 0; s < maxCount && i < (uint32_t) symbolCount; i++, s++) {
    Str_Append(buf, strings[i], sizeof(buf));
    Str_Append(buf, "\n", sizeof(buf));
  }

  free(strings);
#elif defined(_WIN32)
  static bool symbolsInitialized = false;
  void *symbols[32];
  const int nameLength = 256;
  
    HANDLE process = GetCurrentProcess();

  if (!symbolsInitialized) {
    SymSetOptions(SYMOPT_LOAD_LINES);
    SymInitialize(process, NULL, TRUE);
    symbolsInitialized = true;
  }

  const int16_t symbolCount = RtlCaptureStackBackTrace(1, lengthof(symbols), symbols, NULL);

  PSYMBOL_INFO symbol = calloc(sizeof(*symbol) + nameLength, 1);
  symbol->MaxNameLen = nameLength - 1;
  symbol->SizeOfStruct = sizeof(*symbol);
  
  IMAGEHLP_LINE line;
  line.SizeOfStruct = sizeof(line);
  DWORD dwDisplacement;
  
  for (uint32_t i = start, s = 0; s < maxCount && i < (uint32_t) symbolCount; i++, s++) {
    BOOL result = SymFromAddr(process, (DWORD64) symbols[i], 0, symbol);

    if (!result) {
      Str_Append(buf, "> ???\n", sizeof(buf));
      continue;
    }

    // we don't care about UCRT/Windows SDK stuff
    if (!Str_Compare(symbol->Name, "invoke_main") || !Str_CompareN(symbol->Name, "__scrt_", 7)) {
      break;
    }

    // check for line number support
    if (SymGetLineFromAddr(process, (DWORD64) symbols[i], &dwDisplacement, &line)) {
      char *lastSlash = Str_FindLastChar(line.FileName, '\\');

      if (!lastSlash)
        lastSlash = Str_FindLastChar(line.FileName, '/');

      if (!lastSlash)
        lastSlash = line.FileName;
      else
        lastSlash++;

      char frame[512];
      Str_Format(frame, sizeof(frame), "> %s (%s:%i)\n", symbol->Name, lastSlash, line.LineNumber);
      Str_Append(buf, frame, sizeof(buf));
    }
    else {
      char frame[512];
      Str_Format(frame, sizeof(frame), "> %s (unknown:unknown)\n", symbol->Name);
      Str_Append(buf, frame, sizeof(buf));
    }
  }

  free(symbol);
#else
  Str_Append(buf, "Backtrace not supported.\n", sizeof(buf));
#endif

  // cut off the last \n
  {
    size_t blen = Str_Length(buf);
    if (blen > 0 && buf[blen - 1] == '\n') {
      buf[blen - 1] = '\0';
    }
  }

  return Str_Duplicate(buf);
}

/**
 * @see sys.h
 */
bool Sys_IsAbsolutePath(const char *path) {
  return path[0] == '/' || path[0] == '\\' || (path[0] && path[1] == ':');
}

/**
 * @brief Pre-computed crash log path, populated lazily on first use.
 */
static char crashLogPath[MAX_OS_PATH];

#if !defined(_WIN32)
/**
 * @brief Open file descriptor for the crash log, used in signal handlers.
 */
static int crashLogFd = -1;
#endif

/**
 * @brief Ensures `crashLogPath` is set and its directory exists.
 */
static void Sys_EnsureCrashLogPath(void) {

  if (*crashLogPath) {
    return;
  }

  if (quetoo.logFileName) {
    char stem[MAX_OS_PATH];
    Str_Copy(stem, quetoo.logFileName, sizeof(stem));

    const size_t len = Str_Length(stem);
    if (len > 4 && !Str_Compare(stem + len - 4, ".log")) {
      stem[len - 4] = '\0';
    }

    if (Sys_IsAbsolutePath(stem)) {
      Str_Format(crashLogPath, sizeof(crashLogPath), "%s-crash.log", stem);
    } else {
      Str_Format(crashLogPath, sizeof(crashLogPath), "%s/default/%s-crash.log",
                 Sys_UserDir(), stem);
    }
  } else {
    Str_Format(crashLogPath, sizeof(crashLogPath), "%s/default/crash.log", Sys_UserDir());
  }

  char dir[MAX_OS_PATH];
  Str_Copy(dir, crashLogPath, sizeof(dir));
  char *sep = Str_FindLastChar(dir, '/');
  if (!sep) {
    sep = Str_FindLastChar(dir, '\\');
  }
  if (sep) {
    *sep = '\0';
    SDL_CreateDirectory(dir);
  }

#if !defined(_WIN32)
  if (crashLogFd == -1) {
    crashLogFd = open(crashLogPath, O_WRONLY | O_CREAT | O_APPEND, 0644);
  }
#endif
}

/**
 * @brief Writes to a file descriptor from a crash handler, which cannot recover from a failure.
 * @details glibc declares `write` with `warn_unused_result`, which a `(void)` cast does not silence.
 */
#define Sys_CrashWrite(fd, buf, len) do { \
    const ssize_t written_ = write((fd), (buf), (len)); \
    (void) written_; \
  } while (0)

/**
 * @brief Appends text to the crash log (creating it if needed) and to stderr.
 */
static void Sys_WriteCrashLog(const char *text) {

  Sys_EnsureCrashLogPath();

  FILE *log = fopen(crashLogPath, "a");
  if (log) {
    fputs(text, log);
    fclose(log);
  }

  fputs(text, stderr);
  fflush(stderr);
}

/**
 * @brief Percent-encodes a string for use as a URL query parameter value.
 * @return Heap-allocated encoded string; caller must `free()`.
 */
static char *Sys_UrlEncode(const char *str) {

  const size_t max = Str_Length(str) * 3 + 1;
  char *out = malloc(max);
  char *p = out;

  for (const char *s = str; *s; s++) {
    if (isalnum((unsigned char) *s) || *s == '-' || *s == '_' || *s == '.' || *s == '~') {
      *p++ = *s;
    } else {
      p += Str_Format(p, out + max - p, "%%%02X", (unsigned char) *s);
    }
  }
  *p = '\0';

  return out;
}

#define CRASH_REPORT_GITHUB_URL "https://github.com/jdolan/quetoo/issues/new"
#define CRASH_REPORT_URL_MAX    8192
#define CRASH_REPORT_DIALOG_MAX 2048

/**
 * @brief Raise a fatal error dialog/exception.
 */
void Sys_Raise(const char *msg) {

  // Format timestamp
  char timestamp[32] = "";
  {
    time_t t = time(NULL);
    struct tm *tmLocal = localtime(&t);
    if (tmLocal) {
      strftime(timestamp, sizeof(timestamp), "%Y-%m-%d %H:%M:%S", tmLocal);
    }
  }

  char *bt = Sys_Backtrace(0, UINT32_MAX);
  char *crash = NULL;
  SDL_asprintf(&crash, PRODUCT_SHORT_NAME " %s %s — %s\n\nError: %s\n\nBacktrace:\n%s\n",
               VERSION, BUILD, timestamp, msg, bt ? bt : "");
  free(bt);

  Sys_EnsureCrashLogPath();
  Sys_WriteCrashLog(crash);

  if (quetoo.logFile) {
#if defined(_WIN32)
    fputs(crash, quetoo.logFile);
    fflush(quetoo.logFile);
#else
    // a fatal signal can arrive while this thread holds the stream's lock
    Sys_CrashWrite(fileno(quetoo.logFile), crash, Str_Length(crash));
#endif
  }

  if (Com_WasInit(QUETOO_CLIENT)) {

    // Truncate the dialog message to avoid oversized message boxes
    char *dialogMsg = NULL;
    SDL_asprintf(&dialogMsg, "%s\n\nFull report saved to:\n%s", crash, crashLogPath);
    if (Str_Length(dialogMsg) > CRASH_REPORT_DIALOG_MAX) {
      dialogMsg[CRASH_REPORT_DIALOG_MAX] = '\0';
    }

    // Build a pre-filled GitHub new-issue URL
    char *issueBody = NULL;
    SDL_asprintf(&issueBody, "**" PRODUCT_SHORT_NAME " %s %s crash report**\n\n**Error:** %s\n\n**Backtrace:**\n``\n%s\n``\n",
                 VERSION, BUILD, msg, crash);

    char *encodedBody = Sys_UrlEncode(issueBody);
    free(issueBody);

    char *issueUrl = NULL;
    SDL_asprintf(&issueUrl, "%s?title=Crash%%20Report&body=%s",
                 CRASH_REPORT_GITHUB_URL, encodedBody);
    free(encodedBody);

    if (Str_Length(issueUrl) > CRASH_REPORT_URL_MAX) {
      issueUrl[CRASH_REPORT_URL_MAX] = '\0';
    }

    const SDL_MessageBoxButtonData buttons[] = {
      {
        .flags    = SDL_MESSAGEBOX_BUTTON_ESCAPEKEY_DEFAULT,
        .buttonID = 0,
        .text     = "Close"
      },
      {
        .buttonID = 1,
        .text     = "Copy to Clipboard"
      },
      {
        .flags    = SDL_MESSAGEBOX_BUTTON_RETURNKEY_DEFAULT,
        .buttonID = 2,
        .text     = "Report Issue on GitHub"
      },
    };

    const SDL_MessageBoxData data = {
      .flags      = SDL_MESSAGEBOX_ERROR,
      .title      = "Fatal Error",
      .message    = dialogMsg,
      .numbuttons = lengthof(buttons),
      .buttons    = buttons,
    };

    int32_t button;
    SDL_ShowMessageBox(&data, &button);

    switch (button) {
      case 1:
        SDL_SetClipboardText(crash);
        break;
      case 2:
        SDL_OpenURL(issueUrl);
        break;
      default:
        break;
    }

    free(dialogMsg);
    free(issueUrl);
  }

  free(crash);

#if defined(_MSC_VER)
  RaiseException(EXCEPTION_NONCONTINUABLE_EXCEPTION, EXCEPTION_NONCONTINUABLE, 0, NULL);
#endif
}

/**
 * @brief Signal received flag, checked by the main loop.
 */
volatile sig_atomic_t sysSignalReceived = 0;

/**
 * @brief Catch kernel interrupts and dispatch the appropriate exit routine.
 *
 * For graceful signals (`SIGINT`, `SIGTERM`, etc.), we set a flag and return so
 * the main loop can shut down safely — calling `Com_Shutdown` from signal
 * context risks crashing inside the GL driver or other non-reentrant code.
 *
 * For fatal signals (`SIGSEGV`, `SIGILL`, etc.), we reset to `SIG_DFL` and
 * re-raise to produce a clean crash with a core dump.
 */
void Sys_Signal(int32_t s) {

  switch (s) {
    case SIGINT:
    case SIGTERM:
#if !defined(_WIN32)
    case SIGHUP:
    case SIGQUIT:
#endif
      sysSignalReceived = s;
      return;
    default:
      signal(s, SIG_DFL);
      raise(s);
      break;
  }
}

#if !defined(_WIN32)

/**
 * @brief Signal handler for fatal crash signals (`SIGSEGV`, `SIGILL`, etc.).
 *
 * Writes a crash log entry using only async-signal-safe functions, then
 * resets to the default handler and re-raises to produce a core dump.
 */
static void Sys_CrashSignal(int sig, siginfo_t *info, void *ctx) {
  (void) info;
  (void) ctx;

  static const char header[] = "\n--- Fatal Signal ---\n";

  const char *sigName;
  switch (sig) {
    case SIGSEGV: sigName = "SIGSEGV\n"; break;
    case SIGILL:  sigName = "SIGILL\n";  break;
    case SIGFPE:  sigName = "SIGFPE\n";  break;
    case SIGABRT: sigName = "SIGABRT\n"; break;
    case SIGBUS:  sigName = "SIGBUS\n";  break;
    default:      sigName = "Unknown signal\n"; break;
  }

#if HAVE_EXECINFO
  void *frames[MAX_BACKTRACE_SYMBOLS];
  const int count = backtrace(frames, MAX_BACKTRACE_SYMBOLS);
#endif

  const int fds[] = { STDERR_FILENO, crashLogFd };
  for (int i = 0; i < (int) lengthof(fds); i++) {
    if (fds[i] == -1) {
      continue;
    }
    Sys_CrashWrite(fds[i], header, sizeof(header) - 1);
    Sys_CrashWrite(fds[i], sigName, Str_Length(sigName));
#if HAVE_EXECINFO
    backtrace_symbols_fd(frames, count, fds[i]);
#endif
  }

  // Attempt to display crash dialog and write crash log.
  // Not async-signal-safe, but acceptable in practice for crashes in game code.
  const char *name;
  switch (sig) {
    case SIGSEGV: name = "SIGSEGV"; break;
    case SIGILL:  name = "SIGILL";  break;
    case SIGFPE:  name = "SIGFPE";  break;
    case SIGABRT: name = "SIGABRT"; break;
    case SIGBUS:  name = "SIGBUS";  break;
    default:      name = "Unknown signal"; break;
  }
  Sys_Raise(name);

  signal(sig, SIG_DFL);
  raise(sig);
}

/**
 * @brief Installs async-signal-safe crash handlers for fatal signals.
 *
 * Uses sigaltstack so the handler survives stack overflows, and `SA_SIGINFO`
 * for access to fault context. Call once during startup, after signal().
 */
void Sys_InitCrashSignals(void) {

  Sys_EnsureCrashLogPath();

  static char sigStack[SIGSTKSZ * 4];
  const stack_t ss = {
    .ss_sp   = sigStack,
    .ss_size = sizeof(sigStack),
  };
  sigaltstack(&ss, NULL);

  struct sigaction sa = {
    .sa_sigaction = Sys_CrashSignal,
    .sa_flags     = SA_SIGINFO | SA_ONSTACK,
  };
  sigemptyset(&sa.sa_mask);

  sigaction(SIGSEGV, &sa, NULL);
  sigaction(SIGILL,  &sa, NULL);
  sigaction(SIGFPE,  &sa, NULL);
  sigaction(SIGABRT, &sa, NULL);
  sigaction(SIGBUS,  &sa, NULL);
}

#endif /* !_WIN32 */
