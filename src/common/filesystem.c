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

#include <stdio.h>

#include <physfs.h>
#include <SDL3/SDL.h>

#include <Objectively/HashTable.h>
#include <Objectively/List.h>
#include <Objectively/Set.h>
#include <Objectively/String.h>
#include <Objectively/Vector.h>

#include "console.h"
#include "filesystem.h"

#define FS_FILE_BUFFER (1024 * 1024 * 2)

#define MAX_COMMAND_LINE_PATHS 8

static struct {
  /**
   * @brief The `FS_`* flags.
   */
  uint32_t flags;

  /**
   * @brief The base directory of the install, if running from a bundled
   * application. On Windows, this will always be set. On Mac and Linux, it
   * is set for the .app and .tgz distributables.
   */
  char baseDir[MAX_OS_PATH];

  /**
   * @brief The binaries directory.
   */
  char binDir[MAX_OS_PATH];

  /**
   * @brief The shared libraries directory.
   */
  char libDir[MAX_OS_PATH];

  /**
   * @brief The data directory.
   */
  char dataDir[MAX_OS_PATH];

  /**
   * @brief The bundled resources directory, or empty if not running from a bundle.
   */
  char resourcesDir[MAX_OS_PATH];

  /**
   * @brief The base search paths: those present after `Fs_Init`, and any base directory or
   * archive that `Fs_SetGame` has mounted since. `Fs_SetGame` unmounts every other path.
   */
  Set *baseSearchPaths;

  /**
   * @brief Search paths given on the command line with `-p` or `--path`.
   * @details These are roots that may contain game directories, exactly like
   * the install directories, so that a development tree laid out the same way
   * resolves modules and assets the same way.
   */
  char commandLinePaths[MAX_COMMAND_LINE_PATHS][MAX_OS_PATH];
  size_t numCommandLinePaths;

  /**
   * @brief An explicit write directory given on the command line with
   * `-w` or `--wpath`, overriding the per-game user directory that
   * `Fs_SetGame` would otherwise select. Empty if none was given.
   * @remarks Deliberately not one of `commandLinePaths`: a root resolves
   * modules, and this is where server-named downloads are written.
   */
  char writeDirOverride[MAX_OS_PATH];

  /**
   * @brief For debugging purposes, track all loaded files to ensure that
   * they are freed (`Fs_Free`) in all code paths.
   */
  HashTable *loadedFiles;

  /**
   * @brief Guards `loadedFiles`, which worker threads mutate through `Fs_Load`
   * and `Fs_Free`.
   */
  SDL_SpinLock loadedFilesLock;
} module;

/**
 * @brief Adds a command line search path, remembering it as a root so that
 * `Fs_SetGame` can resolve game directories beneath it.
 */
static void Fs_AddCommandLinePath(const char *path) {

  Fs_AddToSearchPath(path);

  if (module.numCommandLinePaths == MAX_COMMAND_LINE_PATHS) {
    Com_Warn("Ignoring %s; only %d command line paths are supported\n", path, MAX_COMMAND_LINE_PATHS);
    return;
  }

  Str_Copy(module.commandLinePaths[module.numCommandLinePaths++], path, MAX_OS_PATH);
}

/**
 * @return The base directory, if running from a bundled application.
 */
const char *Fs_BaseDir(void) {
  return module.baseDir;
}

/**
 * @return The binaries directory.
 */
const char *Fs_BinDir(void) {
  return module.binDir;
}

/**
 * @return The shared libraries directory.
 */
const char *Fs_LibDir(void) {
  return module.libDir;
}

/**
 * @return The data directory.
 */
const char *Fs_DataDir(void) {
  return module.dataDir;
}

/**
 * @return The read-only resources directory of an application bundle, or an empty string.
 */
const char *Fs_ResourcesDir(void) {
  return module.resourcesDir;
}

/**
 * @brief Closes the file.
 *
 * @return True on successful flush and close, false otherwise.
 */
bool Fs_Close(File *file) {
  return PHYSFS_close((PHYSFS_File *) file) ? true : false;
}

/**
 * @brief Deletes the file from the configured write directory.
 */
bool Fs_Delete(const char *filename) {
  return PHYSFS_delete(filename) != 0;
}

/**
 * @return True if the end of the file has been reached, false otherwise.
 */
bool Fs_Eof(File *file) {
  return PHYSFS_eof((PHYSFS_File *) file) ? true : false;
}

/**
 * @return True if the specified filename exists on the search path.
 */
bool Fs_Exists(const char *filename) {
  return Fs_Stat(filename, NULL);
}

/**
 * @return True if the file flushed successfully, false otherwise.
 */
bool Fs_Flush(File *file) {
  return PHYSFS_flush((PHYSFS_File *) file) ? true : false;
}

/**
 * @brief Performs a @c stat on the given filename.
 * @param filename The filename.
 * @param out The @c FsStat.
 * @return True if the @c stat was successful, false otherwise.
 */
bool Fs_Stat(const char *filename, FsStat *out) {

  PHYSFS_Stat s;
  if (PHYSFS_stat(filename, &s)) {
    if (out) {
      out->type = (FsFileType) s.filetype;
      out->size = s.filesize;
      out->created = s.createtime;
      out->modified = s.modtime;
      out->accessed = s.accesstime;
    }
    return true;
  } else {
    if (out) {
      out->type = FS_UNKNOWN;
      out->size = -1;
      out->created = -1;
      out->modified = -1;
      out->accessed = -1;
    }
    return false;
  }
}

/**
 * @return The last error message resulting from filesystem operations.
 */
const char *Fs_LastError(void) {
  return PHYSFS_getErrorByCode(PHYSFS_getLastErrorCode());
}

/**
 * @brief Creates the specified directory (and any ancestors) in `Fs_WriteDir`.
 */
bool Fs_Mkdir(const char *dir) {
  return PHYSFS_mkdir(dir) ? true : false;
}

/**
 * @brief Opens the specified file for appending.
 */
File *Fs_OpenAppend(const char *filename) {
  char dir[MAX_OS_PATH];
  PHYSFS_File *file;

  Dirname(filename, dir);
  Fs_Mkdir(dir);

  if ((file = PHYSFS_openAppend(filename))) {
    if (!PHYSFS_setBuffer(file, FS_FILE_BUFFER)) {
      Com_Warn("%s: %s\n", filename, Fs_LastError());
    }
  }

  return (File *) file;
}

/**
 * @brief Opens the specified file for reading.
 */
File *Fs_OpenRead(const char *filename) {
  PHYSFS_File *file;

  if ((file = PHYSFS_openRead(filename))) {
    if (!PHYSFS_setBuffer(file, FS_FILE_BUFFER)) {
      Com_Warn("%s: %s\n", filename, Fs_LastError());
    }
  }

  return (File *) file;
}

/**
 * @brief Opens the specified file for writing.
 */
File *Fs_OpenWrite(const char *filename) {
  char dir[MAX_OS_PATH];
  PHYSFS_File *file;

  if (PHYSFS_isInit() == 0) {
    return NULL;
  }

  Dirname(filename, dir);
  Fs_Mkdir(dir);

  if ((file = PHYSFS_openWrite(filename))) {
    if (!PHYSFS_setBuffer(file, FS_FILE_BUFFER)) {
      Com_Warn("%s: %s\n", filename, Fs_LastError());
    }
  }

  return (File *) file;
}

/**
 * @brief Prints the specified formatted string to the given file.
 *
 * @return The number of characters written, or -1 on failure.
 */
int64_t Fs_Print(File *file, const char *fmt, ...) {
  static char string[MAX_PRINT_MSG];
  va_list args;

  va_start(args, fmt);
  vsnprintf(string, sizeof(string), fmt, args);
  va_end(args);

  return Fs_Write(file, string, 1, Str_Length(string));
}

/**
 * @brief Reads from the specified file.
 *
 * @return The number of objects read, or -1 on failure.
 */
int64_t Fs_Read(File *file, void *buffer, size_t size, size_t count) {
  return PHYSFS_readBytes((PHYSFS_File *) file, buffer, (PHYSFS_uint64) size * (PHYSFS_uint64) count) / size;
}

/**
 * @brief Reads a line from the specified file. The newline character is
 * omitted from the returned, null-terminated string.
 *
 * @return True on success, false on failures.
 */
bool Fs_ReadLine(File *file, char *buffer, size_t len) {
  size_t i;
  char *c;

  for (i = 0, c = buffer; i < len - 1; i++, c++) {

    if (Fs_Read(file, c, 1, 1) != 1) {
      break;
    }

    if (*c == '\n') {
      i++;
      break;
    }
  }

  *c = '\0';
  return i ? true : false;
}

/**
 * @brief Seeks to the specified offset.
 */
bool Fs_Seek(File *file, int64_t offset) {
  return PHYSFS_seek((PHYSFS_File *) file, offset) ? true : false;
}

/**
 * @brief Get the length of a file in bytes
 */
int64_t Fs_FileLength(File *file) {
  return PHYSFS_fileLength((PHYSFS_File *) file);
}

/**
 * @return The current file offset.
 */
int64_t Fs_Tell(File *file) {
  return PHYSFS_tell((PHYSFS_File *) file);
}

/**
 * @brief Writes to the specified file.
 *
 * @return The number of objects written, or -1 on failure.
 */
int64_t Fs_Write(File *file, const void *buffer, size_t size, size_t count) {
  return PHYSFS_writeBytes((PHYSFS_File *) file, buffer, (PHYSFS_uint64) size * (PHYSFS_uint64) count) / size;
}

/**
 * @brief Loads the specified file into the given buffer, which is automatically
 * allocated if non-`NULL`. Returns the file length, or -1 if it is unable to be
 * read. Be sure to free the buffer when finished with `Fs_Free`.
 *
 * @remarks A short or failed read warns and returns -1, rather than raising
 * `ERROR_DROP`. This function is called from worker threads, and the drop
 * handler's `jmp_buf` belongs to the main thread.
 *
 * @return The file length, or -1 on error.
 */
int64_t Fs_Load(const char *filename, void **buffer) {
  int64_t len;
  File *file;

  if ((file = Fs_OpenRead(filename))) {
    const int64_t bufferLength = Fs_FileLength(file);

    // if we can calculate the length, we can pull it easily
    if (bufferLength != -1) {
      len = bufferLength;

      if (buffer) {
        if (len > 0) {
          byte *buf = *buffer = Mem_TagMalloc(len + 1, MEM_TAG_FS);
          const int64_t read = Fs_Read(file, buf, 1, len);

          if (read != len) {
            Com_Warn("%s: %s\n", filename, Fs_LastError());

            Mem_Free(buf);
            *buffer = NULL;

            Fs_Close(file);
            return -1;
          }

          char *name = Mem_CopyString(filename);

          SDL_LockSpinlock(&module.loadedFilesLock);
          $(module.loadedFiles, set, *buffer, name);
          SDL_UnlockSpinlock(&module.loadedFilesLock);
        } else {
          *buffer = NULL;
        }
      }
    } else {

      List *list = $(alloc(List), init);
      list->destroy = Mem_Free;
      len = 0;

      typedef struct {
        byte *data;
        int64_t len;
      } FsChunk;

      while (!Fs_Eof(file)) {
        FsChunk *chunk = Mem_TagMalloc(sizeof(FsChunk), MEM_TAG_FS);

        chunk->data = Mem_LinkMalloc(FS_FILE_BUFFER, chunk);
        chunk->len = Fs_Read(file, chunk->data, 1, FS_FILE_BUFFER);

        if (chunk->len == -1) {
          Com_Warn("%s: %s\n", filename, Fs_LastError());

          Mem_Free(chunk);
          release(list);

          if (buffer) {
            *buffer = NULL;
          }

          Fs_Close(file);
          return -1;
        }

        $(list, append, chunk);
        len += chunk->len;
      }

      if (buffer) {
        if (len > 0) {
          byte *buf = *buffer = Mem_TagMalloc(len + 1, MEM_TAG_FS);

          const ListNode *e = list->head;
          while (e) {
            FsChunk *b = e->element;

            memcpy(buf, b->data, b->len);
            buf += (ptrdiff_t) b->len;

            e = e->next;
          }

          char *name = Mem_CopyString(filename);

          SDL_LockSpinlock(&module.loadedFilesLock);
          $(module.loadedFiles, set, *buffer, name);
          SDL_UnlockSpinlock(&module.loadedFilesLock);
        } else {

          *buffer = NULL;
        }
      }

      release(list);
    }

    Fs_Close(file);
  } else {

    len = -1;

    if (buffer) {
      *buffer = NULL;
    }
  }

  return len;
}

/**
 * @brief Frees the specified buffer allocated by `Fs_LoadFile`.
 */
void Fs_Free(void *buffer) {

  if (buffer) {
    SDL_LockSpinlock(&module.loadedFilesLock);
    if (!$(module.loadedFiles, get, buffer)) {
      SDL_UnlockSpinlock(&module.loadedFilesLock);
      Com_Warn("Invalid buffer\n");
    } else {
      $(module.loadedFiles, remove, buffer);
      SDL_UnlockSpinlock(&module.loadedFilesLock);
    }
    Mem_Free(buffer);
  }
}

/**
 * @brief Renames the specified source to the given destination.
 */
bool Fs_Rename(const char *source, const char *dest) {
  const char *dir = Fs_WriteDir();

  const char *src = va("%s/%s", dir, source);
  const char *dst = va("%s/%s", dir, dest);

  return rename(src, dst) == 0;
}

/**
 * @brief Fetch the "last modified" time for the specified file.
 */
int64_t Fs_LastModTime(const char *filename) {
  PHYSFS_Stat stat;
  PHYSFS_stat(filename, &stat);
  return stat.modtime;
}


/**
 * @brief `Fs_Enumerate` context. The pattern is a copy: a caller's may be `va`'s, which the function that is called for each
 * file may write over.
 */
typedef struct {
  char dir[MAX_QPATH];
  char pattern[MAX_OS_PATH];
  FsEnumerator function;
  void *data;
} FsEnumerate;

/**
 * @brief `PHYSFS_EnumerateCallback` for `Fs_Enumerate`.
 */
static int32_t Fs_Enumerate_(void *data, const char *dir, const char *filename) {
  const FsEnumerate *enumerator = data;

  char path[MAX_QPATH];
  Str_Format(path, sizeof(path), "%s%s", dir, filename);

  if (GlobMatch(enumerator->pattern, path, GLOB_FLAGS_NONE)) {
    enumerator->function(path, enumerator->data);
  }

  return 1;
}

/**
 * @brief Enumerates files matching `pattern`, calling the given function.
 */
void Fs_Enumerate(const char *pattern, FsEnumerator func, void *data) {

  FsEnumerate enumerator = {
    .function = func,
    .data = data,
  };

  Str_Copy(enumerator.pattern, pattern, sizeof(enumerator.pattern));

  if (Str_FindChar(pattern, '/')) {
    Dirname(pattern, enumerator.dir);
  } else {
    Str_Copy(enumerator.dir, "/", sizeof(enumerator.dir));
  }

  PHYSFS_enumerate(enumerator.dir, Fs_Enumerate_, &enumerator);
}

static void Fs_CompleteFile_enumerate(const char *path, void *data) {
  List *matches = data;

  char name[MAX_OS_PATH];
  StripExtension(Basename(path), name, sizeof(name));

  Con_AutocompleteMatch(matches, name, NULL);
}

/**
 * @brief Console completion for file names.
 */
void Fs_CompleteFile(const char *pattern, List *matches) {
  Fs_Enumerate(pattern, Fs_CompleteFile_enumerate, matches);
}

/**
 * @brief Calls `func` with each root that holds game directories, in the order that a game's
 * files resolve: the user directory, the command-line paths (last given first), the data
 * directory, the library directory, and on macOS the bundle's resources. A `-w` directory stands
 * in for the user directory, which it hides: a test or a scratch home reads nothing of the user's.
 */
void Fs_EnumerateRoots(FsEnumerator func, void *data) {

  if (!*module.writeDirOverride) {
    func(Sys_UserDir(), data);
  }

  for (size_t p = module.numCommandLinePaths; p > 0; p--) {
    func(module.commandLinePaths[p - 1], data);
  }

  func(module.dataDir, data);
  func(module.libDir, data);

  if (*module.resourcesDir) {
    func(module.resourcesDir, data);
  }
}

static void Fs_AddToSearchPath_enumerate(const char *path, void *data);

/**
 * @brief Concatenates the `NULL`-terminated list of path components and adds the
 * resulting path to the search path.
 */
void Fs_AddToSearchPath(const char *path) {

  SDL_PathInfo info;
  if (SDL_GetPathInfo(path, &info)) {
    Com_Print("Adding path %s..\n", path);

    const bool isDir = (info.type == SDL_PATHTYPE_DIRECTORY);

    if (PHYSFS_mount(path, NULL, !isDir) == 0) {
      Com_Warn("%s: %s\n", path, Fs_LastError());
      return;
    }

    if ((module.flags & FS_AUTO_LOAD_ARCHIVES) && isDir) {
      Fs_Enumerate("*.pk3", Fs_AddToSearchPath_enumerate, (void *) path);
    }
  } else {
    Com_Debug(DEBUG_FILESYSTEM, "Failed to stat %s\n", path);
  }
}

/**
 * @return True if the directory or archive `path` is mounted.
 */
bool Fs_IsMounted(const char *path) {
  return PHYSFS_getMountPoint(path) != NULL;
}

/**
 * @brief Unmounts the directory or archive `path`.
 * @return True on success, false if `path` is not mounted or has open files.
 */
bool Fs_Unmount(const char *path) {

  if (PHYSFS_unmount(path) == 0) {
    Com_Warn("Failed to unmount %s: %s\n", path, Fs_LastError());
    return false;
  }

  return true;
}

/**
 * @return The search path, in priority order, as owned copies of its paths, for
 * `Fs_SetSearchPath`. The caller MUST release it.
 */
PointerArray *Fs_GetSearchPath(void) {

  PointerArray *searchPath = $(alloc(PointerArray), initWithDestroy, free);

  char **paths = PHYSFS_getSearchPath();
  for (char **path = paths; *path; path++) {
    $(searchPath, add, Str_Duplicate(*path));
  }
  PHYSFS_freeList(paths);

  return searchPath;
}

/**
 * @return True if `searchPath` holds `path`.
 */
static bool Fs_SetSearchPath_contains(const PointerArray *searchPath, const char *path) {

  for (size_t i = 0; i < searchPath->count; i++) {
    if (!Str_Compare(searchPath->elements[i], path)) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Makes the search path exactly `searchPath`, in its order.
 * @details Paths that `searchPath` does not hold are unmounted. PhysFS cannot insert a path at a
 * position, so every path from the first one out of place onward is unmounted, and all of them are
 * mounted again, appended in order. A path with open files cannot be unmounted, and stays where it
 * is.
 */
void Fs_SetSearchPath(const PointerArray *searchPath) {

  char **paths = PHYSFS_getSearchPath();
  for (char **path = paths; *path; path++) {
    if (!Fs_SetSearchPath_contains(searchPath, *path)) {
      Fs_Unmount(*path);
    }
  }
  PHYSFS_freeList(paths);

  size_t first = 0;

  paths = PHYSFS_getSearchPath();
  while (first < searchPath->count && paths[first] &&
         !Str_Compare(paths[first], searchPath->elements[first])) {
    first++;
  }

  for (char **path = paths + first; *path; path++) {
    Fs_Unmount(*path);
  }
  PHYSFS_freeList(paths);

  for (size_t i = first; i < searchPath->count; i++) {
    const char *path = searchPath->elements[i];
    if (!PHYSFS_getMountPoint(path) && PHYSFS_mount(path, NULL, 1) == 0) {
      Com_Warn("%s: %s\n", path, Fs_LastError());
    }
  }
}

/**
 * @brief Variadic arguments version of `Fs_AddToSearchPath`.
 */
void Fs_AddToSearchPathv(const char *dir, ...) {
  char path[MAX_OS_PATH] = "";

  va_list args;
  va_start(args, dir);

  while (dir) {
    Str_Append(path, dir, sizeof(path));

    dir = va_arg(args, const char *);
    if (dir) {
      Str_Append(path, "/", sizeof(path));
    }
  }

  va_end(args);

  Fs_AddToSearchPath(path);
}

/**
 * @brief Enumeration helper for `Fs_AddToSearchPath`. Adds all archive files for
 * the newly added filesystem mount point.
 */
static void Fs_AddToSearchPath_enumerate(const char *path, void *data) {

  const char *realDir = Fs_RealDir(path);
  const char *enumDir = data;

  if (!Str_Compare(realDir, enumDir)) {
    Fs_AddToSearchPathv(realDir, path + 1, NULL);
  }
}

/**
 * @brief Adds the user-specific search path, setting the write dir in the
 * process. This is where all files produced by the game are written to.
 * @details If `-w` or `--wpath` was given on the command line, that path stands in for the
 * per-game user directory, for reading as for writing, and the user's own is not mounted: a test
 * or a scratch home reads nothing of the user's, and writes nothing over it.
 */
static void Fs_AddUserSearchPath(const char *dir) {

  if (*module.writeDirOverride) {
    if (!SDL_CreateDirectory(module.writeDirOverride)) {
      Com_Warn("Failed to create %s\n", module.writeDirOverride);
      return;
    }

    // Fs_Init mounted it, and the game's directories mounted since stand above it, as PhysFS leaves
    // a path that is mounted again where it is: so it is unmounted first, to go above them
    if (Fs_IsMounted(module.writeDirOverride)) {
      Fs_Unmount(module.writeDirOverride);
    }

    Fs_AddToSearchPath(module.writeDirOverride);
    Fs_SetWriteDir(module.writeDirOverride);
    return;
  }

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/%s", Sys_UserDir(), dir);

  if (!SDL_CreateDirectory(path)) {
    Com_Warn("Failed to create %s\n", path);
    return;
  }

  Fs_AddToSearchPath(path);
  Fs_SetWriteDir(path);
}

/**
 * @brief Mounts every root that may hold `dir`'s assets.
 */
static void Fs_AddGameSearchPath(const char *dir) {

  if (*module.resourcesDir) {
    Fs_AddToSearchPathv(module.resourcesDir, dir, NULL);
  }

  Fs_AddToSearchPathv(module.libDir, dir, NULL);
  Fs_AddToSearchPathv(module.dataDir, dir, NULL);

  for (size_t p = 0; p < module.numCommandLinePaths; p++) {
    Fs_AddToSearchPathv(module.commandLinePaths[p], dir, NULL);
  }
}

/**
 * @brief Records `path` as a base search path, which `Fs_SetGame` never unmounts.
 */
static void Fs_AddBaseSearchPath(const char *path) {

  String *string = $(alloc(String), initWithCharacters, path);
  $(module.baseSearchPaths, addObject, string);
  release(string);
}

/**
 * @return True if `path` is a base search path.
 */
static bool Fs_IsBaseSearchPath(const char *path) {

  String *string = $(alloc(String), initWithCharacters, path);
  const bool contains = $(module.baseSearchPaths, containsObject, string);
  release(string);

  return contains;
}

/**
 * @brief Mounts `path` if it is not mounted, and records it as a base search path.
 * @details As in `Fs_AddToSearchPath`, a directory is mounted at the highest priority and an
 * archive at the lowest, so that loose files win over archives.
 */
static void Fs_MountBaseSearchPath(const char *path, bool isDir) {

  if (!PHYSFS_getMountPoint(path)) {
    Com_Print("Adding path %s..\n", path);

    if (PHYSFS_mount(path, NULL, !isDir) == 0) {
      Com_Warn("%s: %s\n", path, Fs_LastError());
      return;
    }
  }

  Fs_AddBaseSearchPath(path);
}

/**
 * @brief Mounts the base data directories and their archives that appeared after `Fs_Init`.
 * @details The installer creates `<dataDir>/default` on a fresh install, and writes archives into
 * it on every update, after `Fs_Init` has recorded the base search paths. Without this, the first
 * game switch would unmount that data until the next launch.
 */
static void Fs_UpdateBaseSearchPaths(void) {

  char dirs[2][MAX_OS_PATH];
  Str_Copy(dirs[0], module.dataDir, MAX_OS_PATH);
  Str_Format(dirs[1], MAX_OS_PATH, "%s/%s", module.dataDir, DEFAULT_GAME);

  for (size_t i = 0; i < lengthof(dirs); i++) {

    SDL_PathInfo info;
    if (!SDL_GetPathInfo(dirs[i], &info) || info.type != SDL_PATHTYPE_DIRECTORY) {
      continue;
    }

    Fs_MountBaseSearchPath(dirs[i], true);

    if (module.flags & FS_AUTO_LOAD_ARCHIVES) {

      int32_t count = 0;
      char **archives = SDL_GlobDirectory(dirs[i], "*.pk3", 0, &count);

      for (int32_t j = 0; j < count; j++) {
        char path[MAX_OS_PATH];
        Str_Format(path, sizeof(path), "%s/%s", dirs[i], archives[j]);
        Fs_MountBaseSearchPath(path, false);
      }

      SDL_free(archives);
    }
  }
}

/**
 * @brief Points the search path at the given game directory.
 * @param game The game directory to mount.
 * @param cgame The game directory providing the client game, or `NULL`.
 * @return True if the search path now reflects `game`, false if the name was rejected.
 */
bool Fs_SetGame(const char *game, const char *cgame) {

  if (!Com_IsValidGame(game)) {
    return false;
  }

  Com_Debug(DEBUG_FILESYSTEM, "Setting game: %s\n", game);

  Fs_UpdateBaseSearchPaths();

  // iterate the current search path, removing those which are not base paths
  char **paths = PHYSFS_getSearchPath();
  for (char **path = paths; *path; path++) {
    if (!Fs_IsBaseSearchPath(*path)) {
      Com_Debug(DEBUG_FILESYSTEM, "Removing %s\n", *path);
      if (PHYSFS_unmount(*path) == 0) {
        Com_Warn("%s: %s\n", *path, Fs_LastError());
      }
    }
  }

  PHYSFS_freeList(paths);

  if (Str_Compare(game, DEFAULT_GAME) && !*module.writeDirOverride) {
    char path[MAX_OS_PATH];
    Str_Format(path, sizeof(path), "%s/%s", Sys_UserDir(), DEFAULT_GAME);

    if (SDL_CreateDirectory(path)) {
      Fs_AddToSearchPath(path);
    } else {
      Com_Warn("Failed to create %s\n", path);
    }
  }

  const bool provider = Com_IsValidGame(cgame)
      && Str_Compare(cgame, game)
      && Str_Compare(cgame, DEFAULT_GAME);

  if (provider) {
    Fs_AddGameSearchPath(cgame);
    if (!*module.writeDirOverride) {
      Fs_AddToSearchPathv(Sys_UserDir(), cgame, NULL);
    }
  }

  // the install and command-line roots for DEFAULT_GAME were already mounted
  // permanently by Fs_Init as the base fallback layer; mounting them again here
  // would just duplicate them. A provider is the exception: it was mounted above
  // those base layers, so the game itself has to go above it in turn
  if (Str_Compare(game, DEFAULT_GAME) || provider) {
    Fs_AddGameSearchPath(game);
  }

  Fs_AddUserSearchPath(game);
  return true;
}

/**
 * @brief `Fs_FindLibrary` context.
 */
typedef struct {
  const char *game;
  const char *name;
  char *path;
  size_t len;
  bool found;
} FsFindLibrary;

/**
 * @brief `FsEnumerator` for `Fs_FindLibrary`, which keeps the first root that holds the file.
 */
static void Fs_FindLibrary_root(const char *root, void *data) {
  FsFindLibrary *search = data;

  if (search->found) {
    return;
  }

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/%s/%s", root, search->game, search->name);

  SDL_PathInfo info;
  if (SDL_GetPathInfo(path, &info) && info.type == SDL_PATHTYPE_FILE) {
    Str_Copy(search->path, path, search->len);
    search->found = true;
  }
}

/**
 * @brief Resolves the real, on-disk path of the file `name` within game directory `game`, in the
 * first root that holds it.
 * @param game The game directory name, e.g. @c "ctf".
 * @param name The file name, e.g. @c "cgame.so" or @c "game.lst".
 * @param path A buffer to receive the resolved path, if found.
 * @param len The size of `path`.
 * @return True if `path` was resolved, false otherwise.
 */
bool Fs_FindLibrary(const char *game, const char *name, char *path, size_t len) {

  if (!Com_IsValidGame(game)) {
    return false;
  }

  FsFindLibrary search = {
    .game = game,
    .name = name,
    .path = path,
    .len = len
  };

  *path = '\0';

  Fs_EnumerateRoots(Fs_FindLibrary_root, &search);

  return search.found;
}

/**
 * @brief Sets the [user-specific] target directory for writing files.
 */
void Fs_SetWriteDir(const char *dir) {

  SDL_PathInfo dirInfo;
  if (SDL_GetPathInfo(dir, &dirInfo)) {
    if (dirInfo.type != SDL_PATHTYPE_DIRECTORY) {
      Com_Warn("%s exists but is not a directory\n", dir);
      return;
    }
  } else {
    Com_Warn("%s does not exist\n", dir);
    return;
  }

  if (PHYSFS_setWriteDir(dir)) {
    Com_Print("Using %s for writing.\n", dir);
  } else {
    Com_Warn("Failed to set: %s\n", dir);
  }
}

/**
 * @brief Called to find where to write a file (demos, screenshots, etc)
 */
const char *Fs_WriteDir(void) {
  return PHYSFS_getWriteDir();
}

/**
 * @return The directory that `DEFAULT_GAME` writes to: the `-w` directory if one was given, else
 * the default game's user directory.
 */
const char *Fs_DefaultWriteDir(void) {
  static char dir[MAX_OS_PATH];

  if (*module.writeDirOverride) {
    return module.writeDirOverride;
  }

  Str_Format(dir, sizeof(dir), "%s/%s", Sys_UserDir(), DEFAULT_GAME);
  return dir;
}

/**
 * @brief Returns the real directory name of the specified file.
 */
const char *Fs_RealDir(const char *filename) {
  return PHYSFS_getRealDir(filename);
}

/**
 * @return The real path name of the specified file or directory.
 */
const char *Fs_RealPath(const char *path) {
  static char realPath[MAX_OS_PATH];

  Str_Format(realPath, sizeof(realPath), "%s/", Fs_WriteDir());

  const char *in = path;
  char *out = realPath + Str_Length(realPath);

  while (*in && (size_t) (out - realPath) < (sizeof(realPath) - 1)) {
    if (*in == '/') {
      *out = '/';
    } else {
      *out = *in;
    }
    out++;
    in++;
  }
  *out = '\0';

  return realPath;
}

/**
 * @brief Overwrites `size` bytes at `offset` within `filename`, in the write directory, without
 * truncating or otherwise disturbing the rest of the file.
 * @details PhysFS has no random-access read+write open mode: `PHYSFS_openWrite` truncates the
 * file on open, and `PHYSFS_openAppend` always writes at the current end of file regardless of
 * any seek, so neither can patch a handful of bytes in place within an existing file. This drops
 * to the real OS path (`Fs_RealPath`) and plain stdio for that one operation.
 * @return True on success.
 */
bool Fs_WriteAt(const char *filename, const void *data, size_t size, int64_t offset) {

  FILE *file = fopen(Fs_RealPath(filename), "r+b");
  if (!file) {
    return false;
  }

  const bool success = fseek(file, (long) offset, SEEK_SET) == 0 && fwrite(data, size, 1, file) == 1;

  fclose(file);
  return success;
}

/**
 * @brief Initializes the file subsystem.
 */
void Fs_Init(const uint32_t flags) {

  memset(&module, 0, sizeof(module));

  PHYSFS_Version physfsVersion;
  PHYSFS_getLinkedVersion(&physfsVersion);

  Com_Debug(DEBUG_FILESYSTEM, "Initializing PhysFS %i.%i.%i...\n",
        physfsVersion.major, physfsVersion.minor, physfsVersion.patch);

  if (PHYSFS_init(Com_Argv(0)) == 0) {
    Com_Error(ERROR_FATAL, "%s\n", Fs_LastError());
  }

  module.flags = flags;

  PHYSFS_permitSymbolicLinks(true);

  Str_Copy(module.binDir, BINDIR, MAX_OS_PATH);
  Str_Copy(module.libDir, PKGLIBDIR, MAX_OS_PATH);
  Str_Copy(module.dataDir, PKGDATADIR, MAX_OS_PATH);

  const char *executablePath = Sys_ExecutablePath();
  if (executablePath) {
    char *c;

    // a copy, as it is cut short below, and Sys_Relaunch needs the whole of it
    char path[MAX_OS_PATH];
    Str_Copy(path, executablePath, sizeof(path));

    Com_Debug(DEBUG_FILESYSTEM, "Resolved executable path: %s\n", path);

#if defined(__APPLE__)
    if ((c = Str_Find(path, PRODUCT_SHORT_NAME ".app"))) {
      *(c + Str_Length(PRODUCT_SHORT_NAME ".app")) = '\0';
      Str_Copy(module.baseDir, path, sizeof(module.baseDir));

      if (Str_Find(module.baseDir, "AppTranslocation")) {
        SDL_ShowSimpleMessageBox(SDL_MESSAGEBOX_ERROR,
          "Move " PRODUCT_SHORT_NAME " to Applications",
          PRODUCT_SHORT_NAME " cannot run from this location.\n\n"
          "Please move " PRODUCT_SHORT_NAME ".app to your Applications folder and try again.",
          NULL);
        Com_Error(ERROR_FATAL,
          PRODUCT_SHORT_NAME " cannot run from this location.\n\n"
          "Please move " PRODUCT_SHORT_NAME ".app to your Applications folder and try again.\n");
      }

      /*
       * The macOS paths for game data are a little funky. The .app bundle ships with a copy of
       * `quetoo-data` so that users don't have to sit through a lengthy download the first time
       * they launch the game. But this copy is immutable, signed, and must never be updated by the
       * in-game installer, or Gatekeeper would hassle the user when they relaunch the game.
       *
       * So, we set `dataDir` to `Sys_UserDir()/share`. This writes updated official game content to
       * the user's home, without conflating it with true user-owned data like screenshots, configs,
       * custom maps etc. Then, we append `Contents/Resources` to the search path, allowing the
       * game to fall back on the read-only copy of quetoo-data that it originally came with.
       */

      Str_Format(module.binDir, MAX_OS_PATH, "%s/Contents/MacOS", module.baseDir);
      Str_Format(module.libDir, MAX_OS_PATH, "%s/Contents/MacOS/lib/quetoo", module.baseDir);
      Str_Format(module.dataDir, MAX_OS_PATH, "%s/share", Sys_UserDir());

      // Ensure dataDir/default exists so PhysFS will mount it. On first launch
      // this directory tree doesn't exist yet, and Fs_AddToSearchPath silently
      // skips non-existent paths, leaving the installer with nowhere to write.
      char dataDefault[MAX_OS_PATH];
      Str_Format(dataDefault, MAX_OS_PATH, "%s/%s", module.dataDir, DEFAULT_GAME);
      SDL_CreateDirectory(dataDefault);

      Str_Format(module.resourcesDir, MAX_OS_PATH, "%s/Contents/Resources", module.baseDir);
      Fs_AddToSearchPathv(module.resourcesDir, NULL);
      Fs_AddToSearchPathv(module.resourcesDir, DEFAULT_GAME, NULL);
    }
#elif defined(__linux__)
    if ((c = Str_Find(path, "/bin/"))) {
      *c = '\0';
      Str_Copy(module.baseDir, path, sizeof(module.baseDir));

      char binDir[MAX_OS_PATH];
      Str_Format(binDir, MAX_OS_PATH, "%s/bin", module.baseDir);

      if (Str_Compare(binDir, module.binDir) != 0) {
        Str_Copy(module.binDir, binDir, MAX_OS_PATH);
        Str_Format(module.libDir, MAX_OS_PATH, "%s/lib/quetoo", module.baseDir);
        Str_Format(module.dataDir, MAX_OS_PATH, "%s/share/quetoo", module.baseDir);
      }
    }
#elif defined(_WIN32)
    if ((c = Str_Find(path, "\\bin\\"))) {
      *c = '\0';
      Str_Copy(module.baseDir, path, sizeof(module.baseDir));

      Str_Format(module.binDir, MAX_OS_PATH, "%s\\bin", module.baseDir);
      Str_Format(module.libDir, MAX_OS_PATH, "%s\\lib", module.baseDir);
      Str_Format(module.dataDir, MAX_OS_PATH, "%s\\share", module.baseDir);
    }
#endif
  }

  Fs_AddToSearchPathv(module.libDir, NULL);
  Fs_AddToSearchPathv(module.dataDir, NULL);

  Fs_AddToSearchPathv(module.libDir, DEFAULT_GAME, NULL);
  Fs_AddToSearchPathv(module.dataDir, DEFAULT_GAME, NULL);

  // finally add any paths specified on the command line
  int32_t i;
  for (i = 1; i < Com_Argc(); i++) {

    if (!Str_Compare(Com_Argv(i), "-p") || !Str_Compare(Com_Argv(i), "--path")) {
      Fs_AddCommandLinePath(Com_Argv(i + 1));
      continue;
    }

    if (!Str_Compare(Com_Argv(i), "-w") || !Str_Compare(Com_Argv(i), "--wpath")) {
      // mounted, but deliberately not remembered as a root: roots resolve
      // modules, and the engine writes server-named downloads here
      Fs_AddToSearchPath(Com_Argv(i + 1));
      Str_Copy(module.writeDirOverride, Com_Argv(i + 1), sizeof(module.writeDirOverride));
      continue;
    }
  }

  // as with the install directories, the default game beneath them is a base
  // path, present whichever game is later selected
  for (size_t p = 0; p < module.numCommandLinePaths; p++) {
    Fs_AddToSearchPathv(module.commandLinePaths[p], DEFAULT_GAME, NULL);
  }

  // these paths will be retained across all game modules
  module.baseSearchPaths = $(alloc(Set), init);

  char **paths = PHYSFS_getSearchPath();
  for (char **path = paths; *path; path++) {
    Fs_AddBaseSearchPath(*path);
  }
  PHYSFS_freeList(paths);

  module.loadedFiles = $(alloc(HashTable), init, HashTableHashDirect, HashTableEqualDirect);
  module.loadedFiles->destroyValue = Mem_Free;
}

/**
 * @brief Prints the names of loaded (i.e. yet-to-be-freed) files.
 */
static void Fs_LoadedFiles_(const HashTable *table, ident key, ident value, ident data) {
  Com_Print("Fs_PrintLoadedFiles: %s @ %p\n", (char *) value, key);
}

/**
 * @brief Shuts down the filesystem.
 */
void Fs_Shutdown(void) {

  if (PHYSFS_isInit() == 0) {
    return;
  }

  $(module.loadedFiles, enumerate, Fs_LoadedFiles_, NULL);
  release(module.loadedFiles);

  release(module.baseSearchPaths);

  PHYSFS_deinit();
}
