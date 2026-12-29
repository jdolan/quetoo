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

#include <SDL3/SDL_filesystem.h>
#include <SDL3/SDL_mutex.h>


#include "manifest.h"
#include "console.h"
#include "filesystem.h"
#include "installer.h"

#include <Objectively/Array.h>
#include <Objectively/Boole.h>
#include <Objectively/Dictionary.h>
#include <Objectively/JSONContext.h>
#include <Objectively/Number.h>
#include <Objectively/RESTClient.h>
#include <Objectively/String.h>
#include <Objectively/URL.h>
#include <Objectively/URLResponse.h>
#include <Objectively/URLSession.h>
#include <Objectively/URLSessionDownloadTask.h>

#include "archive.h"

/**
 * @brief The release asset carrying this platform's build of the product.
 * @details Not derived from `BUILD`, which is an autoconf host triplet
 * (`x86_64-pc-linux-gnu`) and does not match how the assets are named. Each
 * product has its own, so that one product never updates itself to another.
 */
#if defined(_WIN32)
  #define INSTALLER_ASSET PRODUCT "-x86_64-pc-windows.zip"
#elif defined(__APPLE__) && defined(__aarch64__)
  #define INSTALLER_ASSET PRODUCT "-arm64-apple-darwin.dmg"
#elif defined(__aarch64__)
  #define INSTALLER_ASSET PRODUCT "-aarch64-pc-linux.tar.gz"
#elif defined(__linux__)
  #define INSTALLER_ASSET PRODUCT "-x86_64-pc-linux.tar.gz"
#else
  #define INSTALLER_ASSET NULL
#endif

/**
 * @brief The GitHub API, which the installer asks for the product's releases and its data's.
 * @remarks A test build MAY define this and `INSTALLER_DATA_URL` to point the installer at a server
 * of its own, for example with `CPPFLAGS='-include installer-test.h'`.
 */
#if !defined(INSTALLER_API_URL)
  #define INSTALLER_API_URL "https://api.github.com"
#endif

/**
 * @brief Where the product's game data is published, file by file, as `<url>/<game>/<path>`.
 */
#if !defined(INSTALLER_DATA_URL)
  #define INSTALLER_DATA_URL PRODUCT_DATA_URL
#endif

/**
 * @brief The releases of the product's repository.
 */
#define INSTALLER_RELEASES_URL INSTALLER_API_URL "/repos/" PRODUCT_RELEASES "/releases"

/**
 * @brief The repository's newest releases, among which a product whose tags take a prefix finds
 * its own. Each product is released when it is ready, so its newest may be older than many of the
 * other's: this is as many as GitHub lists at once.
 */
#define INSTALLER_RELEASES_LIST_URL INSTALLER_RELEASES_URL "?per_page=100"

/**
 * @brief The latest release of the product's data, which carries the data archives.
 */
#define INSTALLER_DATA_RELEASE_URL INSTALLER_API_URL "/repos/" PRODUCT_DATA_REPO "/releases/latest"

/**
 * @brief A release, as reported by the GitHub Releases API.
 */
typedef struct {
  char tag[64];

  /**
   * @brief The tag, less the product's release prefix: `v1.2.3` for `aces-v1.2.3`, and for `v1.2.3`.
   */
  char version[64];

  char asset[MAX_QPATH];
  char url[MAX_OS_PATH * 2];
} InstallerRelease;

/**
 * @brief The games whose data the product syncs, in order, whichever game is active. The first is
 * the one whose missing manifest has a fresh installation start from the data archives.
 * @remarks A game module that ships data MUST be listed in its product's `PRODUCT_DATA_GAMES`, in
 * configure.ac and in Quetoo.vs15/src/config.h, or players never receive it.
 */
static const char *installerGames[] = { PRODUCT_DATA_GAMES };

/**
 * @brief The archives of the product's data, in the order that a fresh installation unpacks them.
 * @remarks The last holds the manifest. An installation that is killed before it has none, and starts again.
 */
static const char *installerArchives[] = { PRODUCT_DATA_ARCHIVES };

/**
 * @brief The module type.
 * @details The module runs a dedicated thread that steps through the `InstallerState`
 * lifecycle. `Installer_Main` is called on the main thread via `Init`, which pumps an
 * `InstallerFrameFunc` in loop to show progress. When the `Installer_Main` returns, the
 * standard `Frame` loop begins.
 */
static struct {
  /**
   * @brief Enforces mutex across the main thread, module thread, and download threads.
   */
  SDL_Mutex *mutex;

  /**
   * @brief Signaled, with `mutex`, when the player answers a question or the update is cancelled.
   */
  SDL_Condition *condition;

  /**
   * @brief The module thread that advances the state machine.
   */
  SDL_Thread *thread;

  /**
   * @brief The installer's RESTClient, with a URLSession of its own, so that cancelling the
   * update can interrupt every request in progress.
   */
  RESTClient *restClient;

  /**
   * @brief The remote data manifest.
   */
  HashTable *remoteManifest;

  /**
   * @brief The local data manifest.
   */
  HashTable *localManifest;

  /**
   * @brief The index in `syncedGames` of the game whose data is being synced.
   */
  size_t game;

  /**
   * @brief The latest release, populated by `INSTALLER_CHECKING_BIN`.
   */
  InstallerRelease release;

  /**
   * @brief Whether a cold install of the game data has been attempted, so that
   * a failure falls through to the file by file sync instead of retrying.
   */
  bool installedData;

  /**
   * @brief True once the installer has written or removed a data file, which the search path has
   * to mount again.
   */
  bool changedData;

  /**
   * @brief The answer to the question the current state is asking.
   * @details Zero until answered, then 1 to accept or -1 to decline. Cleared
   * once a state consumes it, so that the next question starts unanswered.
   */
  int32_t consent;

  /**
   * @brief Whether the player asked to restart at once to apply a staged update.
   */
  bool relaunch;

  /**
   * @brief The module status, used to expose progress via `InstallerFrameFunc`.
   */
  InstallerStatus status;
} module;

/**
 * @return The game whose data is being synced.
 */
static const char *Installer_Game(void) {
  return installerGames[module.game];
}

/**
 * @brief The release that a version names: its dotted number, past the product's tag prefix and
 * the `v` of a tag.
 * @details A release's tag is `v1.0.156`, or `aces-v0.1.2` with Aces' prefix, and release.yml
 * builds it as its bare number, `0.1.2`. Any other build is named by `git describe`, as the
 * product's last tag and the commits since it: `aces-v0.1.2-242-gd52aed7a4`.
 * @return The dotted number and whatever follows it, or `NULL` where `version` names none of the
 * product's releases: a bare commit hash, as `git describe --always` gives a build with no tag to
 * describe, or another product's tag.
 */
static const char *Installer_VersionNumber(const char *version, const char *prefix) {

  if (Str_HasPrefix(version, prefix)) {
    version += Str_Length(prefix);
  }

  if (*version == 'v') {
    version++;
  }

  const char *c = version;
  while (isdigit((unsigned char) *c)) {
    c++;
  }

  return (c > version && *c == '.') ? version : NULL;
}

/**
 * @brief Reads the component of a dotted number at `*number`, and moves past it and its dot.
 * @return The component, or 0 where `*number` holds no more, so that `1.1` reads as `1.1.0`.
 */
static long Installer_VersionComponent(const char **number) {

  if (!isdigit((unsigned char) **number)) {
    return 0;
  }

  char *end;
  const long component = strtol(*number, &end, 10);

  *number = *end == '.' ? end + 1 : end;
  return component;
}

/**
 * @brief The commits since its release that `git describe` appends to a version's number: 242 of
 * `0.1.2-242-gd52aed7a4`, and 0 of `0.1.2`.
 */
static long Installer_VersionCommits(const char *rest) {

  if (rest[0] == '-' && isdigit((unsigned char) rest[1])) {
    return strtol(rest + 1, NULL, 10);
  }

  return 0;
}

/**
 * @brief Compares two of the product's versions, e.g. `1.0.91` against `1.0.9`.
 * @details Compared component-wise rather than lexically, where `1.0.9` would sort after
 * `1.0.91`. Either may carry the product's tag prefix and a `v`, as `Installer_VersionNumber`
 * reads them. A build that `git describe` names is past its release: `0.1.2-242-gd52aed7a4`
 * orders after `0.1.2` and before `0.1.3`. A version that names no release orders before every
 * one that does.
 * @return Negative, zero or positive as `a` orders before, with, or after `b`.
 */
static int32_t Installer_CompareVersions(const char *a, const char *b, const char *prefix) {

  a = Installer_VersionNumber(a, prefix);
  b = Installer_VersionNumber(b, prefix);

  if (a == NULL || b == NULL) {
    return (a != NULL) - (b != NULL);
  }

  while (isdigit((unsigned char) *a) || isdigit((unsigned char) *b)) {

    const long x = Installer_VersionComponent(&a);
    const long y = Installer_VersionComponent(&b);

    if (x != y) {
      return x < y ? -1 : 1;
    }
  }

  const long x = Installer_VersionCommits(a);
  const long y = Installer_VersionCommits(b);

  return (x > y) - (x < y);
}

/**
 * @brief Returns true if `release` is newer than this build's `version`, and so an update to it.
 * @details A build whose version names none of the product's releases is offered nothing: that
 * the release is newer cannot be said of it.
 */
static bool Installer_IsUpdate(const char *release, const char *version, const char *prefix) {
  return Installer_VersionNumber(version, prefix) && Installer_CompareVersions(release, version, prefix) > 0;
}

/**
 * @brief Returns `object` if it is of `clazz`, else `NULL`.
 * @details The response is remote input and its shape is not guaranteed; a
 * root Array where a Dictionary is expected would otherwise be dispatched
 * through the wrong interface.
 */
static ident Installer_Cast(ident object, Class *clazz) {
  return object && $((Object *) object, isKindOfClass, clazz) ? object : NULL;
}

/**
 * @return True if `release`, from the GitHub Releases API, has `key` and it is true.
 */
static bool Installer_IsFlagged(const Dictionary *release, const char *key) {

  const Boole *flag = Installer_Cast($(release, objectForKeyPath, key), _Boole());

  return flag && flag->value;
}

/**
 * @brief Finds the newest release in a GitHub Releases API listing whose tag begins with `prefix`.
 * @details Drafts and prereleases are skipped, as `/releases/latest` skips them. The newest is the
 * highest version after the prefix, whatever order the listing is in.
 * @return The release, or `NULL` if none is the product's.
 */
static const Dictionary *Installer_NewestRelease(const Array *releases, const char *prefix) {

  const Dictionary *newest = NULL;
  const char *newestTag = NULL;

  for (size_t i = 0; i < releases->count; i++) {

    const Dictionary *release = Installer_Cast($(releases, objectAtIndex, i), _Dictionary());
    if (release == NULL) {
      continue;
    }

    if (Installer_IsFlagged(release, "draft") || Installer_IsFlagged(release, "prerelease")) {
      continue;
    }

    const String *tag = Installer_Cast($(release, objectForKeyPath, "tag_name"), _String());
    if (tag == NULL || !Str_HasPrefix(tag->chars, prefix)) {
      continue;
    }

    if (newest == NULL || Installer_CompareVersions(tag->chars, newestTag, prefix) > 0) {
      newest = release;
      newestTag = tag->chars;
    }
  }

  return newest;
}

/**
 * @brief Queries a GitHub Releases API endpoint for a release and its named asset.
 * @details With no `prefix`, `api` is a single release, such as `/releases/latest`, which
 * excludes drafts and prereleases. With one, `api` is a listing of releases, of which the newest
 * whose tag begins with `prefix` is taken. Either way, the release carries its asset list, so one
 * request yields everything needed.
 * @return True if `out` holds the release and its asset, or if a listing held no release of the
 * product at all, which leaves `out->tag` empty: there is nothing to update to, and that is not a
 * failure.
 */
static bool Installer_FetchRelease(const char *api, const char *prefix, const char *want,
                                   InstallerRelease *out) {

  const char *headers[] = {
    "Accept", "application/vnd.github+json",
    "X-GitHub-Api-Version", "2022-11-28",
    "User-Agent", PRODUCT "/" VERSION,
    NULL
  };

  memset(out, 0, sizeof(*out));

  Data *data = NULL;
  const int32_t status = $(module.restClient, get, api, headers, &data);
  if (status != 200 || !data) {
    Com_Warn("%s: HTTP %d\n", api, status);
    release(data);
    return false;
  }

  JSONContext *context = $(alloc(JSONContext), init);
  ident object = $(context, objectFromData, data, 0);

  release(data);

  bool success = false;

  const Dictionary *root = NULL;

  if (prefix && *prefix) {
    const Array *releases = Installer_Cast(object, _Array());
    if (releases) {
      root = Installer_NewestRelease(releases, prefix);
      if (root == NULL) {
        Com_Print("No %sv* release in %s\n", prefix, api);
        success = true;
      }
    }
  } else {
    root = Installer_Cast(object, _Dictionary());
  }

  if (root) {

    const String *tag = Installer_Cast($(root, objectForKeyPath, "tag_name"), _String());
    const Array *assets = Installer_Cast($(root, objectForKeyPath, "assets"), _Array());

    if (tag && assets) {

      Str_Copy(out->tag, tag->chars, sizeof(out->tag));
      Str_Copy(out->version, tag->chars + (prefix ? Str_Length(prefix) : 0), sizeof(out->version));

      for (size_t i = 0; i < assets->count; i++) {

        const Dictionary *asset = Installer_Cast($(assets, objectAtIndex, i), _Dictionary());
        if (asset == NULL) {
          continue;
        }

        const String *name = Installer_Cast($(asset, objectForKeyPath, "name"), _String());
        if (name == NULL || Str_Compare(name->chars, want)) {
          continue;
        }

        const String *url = Installer_Cast($(asset, objectForKeyPath, "browser_download_url"), _String());

        if (url) {
          Str_Copy(out->asset, name->chars, sizeof(out->asset));
          Str_Copy(out->url, url->chars, sizeof(out->url));
          success = true;
        }

        break;
      }
    }
  }

  release(object);
  release(context);

  if (success) {
    if (*out->tag) {
      Com_Debug(DEBUG_INSTALLER, "Latest release %s, asset %s\n", out->tag, out->asset);
    }
  } else {
    Com_Warn("No %s in %s\n", want, api);
  }

  return success;
}

/**
 * @brief Queries the product's repository for its newest release and the named asset.
 * @details A product whose tags take a `prefix` shares its repository, and finds its own releases
 * among the others'. Otherwise the repository's latest release is the product's.
 */
static bool Installer_FetchProductRelease(const char *prefix, const char *want, InstallerRelease *out) {

  if (*prefix) {
    return Installer_FetchRelease(INSTALLER_RELEASES_LIST_URL, prefix, want, out);
  }

  return Installer_FetchRelease(INSTALLER_RELEASES_URL "/latest", NULL, want, out);
}

/**
 * @brief The page from which the player may download the product's `release` by hand.
 */
static void Installer_ReleasePage(const char *prefix, const InstallerRelease *release, char *out, size_t len) {

  if (*prefix) {
    Str_Format(out, len, "https://github.com/" PRODUCT_RELEASES "/releases/tag/%s", release->tag);
  } else {
    Str_Copy(out, "https://github.com/" PRODUCT_RELEASES "/releases/latest", len);
  }
}

/**
 * @brief Returns true if `c` separates path components on this platform.
 */
static bool Installer_IsSeparator(char c) {
#if defined(_WIN32)
  return c == '/' || c == '\\';
#else
  return c == '/';
#endif
}

/**
 * @brief Returns true if `dir` is a filesystem root, which always exists and
 * cannot be created.
 */
static bool Installer_IsRoot(const char *dir) {

  const size_t len = Str_Length(dir);

#if defined(_WIN32)
  return len == 0 || (len == 2 && dir[1] == ':');
#else
  return len == 0;
#endif
}

/**
 * @brief Appends `name` to `dir`, which `SDL_EnumerateDirectory` guarantees
 * already ends with a platform path separator.
 */
static void Installer_Join(char *out, size_t len, const char *dir, const char *name) {

  const size_t dirLen = Str_Length(dir);
  const bool separated = dirLen && Installer_IsSeparator(dir[dirLen - 1]);

  Str_Format(out, (int32_t) len, "%s%s%s", dir, separated ? "" : "/", name);
}

/**
 * @brief Recursively deletes `path`.
 * @details `SDL_RemovePath` only unlinks files and empty directories, but a
 * displaced application bundle is neither.
 */
static SDL_EnumerationResult Installer_RemoveEntry(void *data, const char *dir, const char *name) {

  char path[MAX_OS_PATH];
  Installer_Join(path, sizeof(path), dir, name);

  SDL_PathInfo info;
  if (SDL_GetPathInfo(path, &info) && info.type == SDL_PATHTYPE_DIRECTORY) {
    SDL_EnumerateDirectory(path, Installer_RemoveEntry, data);
  }

  SDL_RemovePath(path);
  return SDL_ENUM_CONTINUE;
}

static void Installer_RemoveTree(const char *path) {

  SDL_PathInfo info;
  if (SDL_GetPathInfo(path, &info) && info.type == SDL_PATHTYPE_DIRECTORY) {
    SDL_EnumerateDirectory(path, Installer_RemoveEntry, NULL);
  }

  SDL_RemovePath(path);
}

/**
 * @brief The directory the staging area lives beside.
 * @remarks Empty when the executable is not laid out like an installation, as
 * in a source tree. Only engine updates depend on it; game content is written
 * to `Fs_DataDir()` and syncs as usual.
 * @details Everywhere but macOS this is the installation itself, and an update
 * replaces files within it. On macOS the installation *is* the app bundle,
 * `Quetoo.app` or `Aces.app`, and an update replaces the whole bundle, so staging
 * inside it would carry the staged payload along when the bundle is renamed aside.
 */
static void Installer_StagingParent(char *out, size_t len) {

#if defined(__APPLE__)
  Str_Copy(out, Fs_BaseDir(), len);

  char *slash = Str_FindLastChar(out, '/');
  if (slash) {
    *slash = '\0';
  }
#else
  Str_Copy(out, Fs_BaseDir(), len);
#endif
}

/**
 * @brief The directory holding a downloaded update until it is applied, named for the product,
 * since on macOS every product's bundle stages beside the others in Applications.
 */
static void Installer_PendingDir(char *out, size_t len) {

  char parent[MAX_OS_PATH];
  Installer_StagingParent(parent, sizeof(parent));

  Str_Format(out, (int32_t) len, "%s/." PRODUCT "-pending", parent);
}

/**
 * @brief Returns true if something other than us maintains this installation.
 * @details A storefront that installs and patches the game expects to be the
 * only thing doing so; updating underneath it leaves its copy out of step with
 * what it believes it installed. Distributions that manage their own updates
 * ship this marker beside the installation to say so.
 */
static bool Installer_IsManaged(const char *dir) {

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/%s", dir, INSTALLER_MANAGED);

  return SDL_GetPathInfo(path, NULL);
}

/**
 * @brief Returns true if the installation directory can be written to.
 * @details Checked before downloading rather than after, so a user whose
 * install lives somewhere privileged is told immediately instead of after
 * pulling down an archive that can never be applied.
 */
static bool Installer_IsWritable(const char *dir) {

  char probe[MAX_OS_PATH];
  Str_Format(probe, sizeof(probe), "%s/.writable", dir);

  FILE *file = fopen(probe, "wb");
  if (!file) {
    return false;
  }

  fclose(file);
  SDL_RemovePath(probe);
  return true;
}

/**
 * @brief `URLSessionTaskProgress` that publishes the progress of `Installer_DownloadToFile`.
 */
static void Installer_DownloadToFile_progress(URLSessionTask *task) {

  SDL_LockMutex(module.mutex);

  InstallerStatus *in = &module.status;
  if (in->state != INSTALLER_CANCELLED) {
    in->kbytesDone = (int32_t) (task->bytesReceived / 1024);
    in->kbytesTotal = (int32_t) (task->bytesExpectedToReceive / 1024);
  }

  SDL_UnlockMutex(module.mutex);
}

/**
 * @brief Streams `url` to `path`, publishing progress.
 * @details Cancelling the update invalidates the installer's URLSession, which interrupts the
 * download. A transfer that ends early fails, rather than leaving a truncated file.
 */
static bool Installer_DownloadToFile(const char *address, const char *path) {

  FILE *file = fopen(path, "wb");
  if (!file) {
    Com_Warn("Failed to open %s for writing\n", path);
    return false;
  }

  URL *url = $(alloc(URL), initWithCharacters, address);
  if (!url) {
    Com_Warn("Failed to parse %s\n", address);
    fclose(file);
    SDL_RemovePath(path);
    return false;
  }

  URLSessionDownloadTask *download = $(module.restClient->session, downloadTaskWithURL, url, NULL);
  release(url);

  if (!download) {
    Com_Warn("Failed to request %s\n", address);
    fclose(file);
    SDL_RemovePath(path);
    return false;
  }

  download->file = file;

  URLSessionTask *task = (URLSessionTask *) download;
  task->progress = Installer_DownloadToFile_progress;

  $(task, execute);

  fclose(file);

  const int32_t http = task->response->httpStatusCode;
  const bool success = task->state == URLSESSIONTASK_COMPLETED && task->result == 0 && http == 200;

  if (!success) {
    Com_Warn("Failed to download %s: HTTP %d: %s\n", address, http, task->error);
    SDL_RemovePath(path);
  }

  release(task);

  return success;
}

#if !defined(__APPLE__)

/**
 * @brief Recursively records every staged file.
 */
static SDL_EnumerationResult Installer_EnumeratePending(void *data, const char *dir, const char *name) {

  FILE *file = data;

  char path[MAX_OS_PATH];
  Installer_Join(path, sizeof(path), dir, name);

  SDL_PathInfo info;
  if (!SDL_GetPathInfo(path, &info)) {
    return SDL_ENUM_CONTINUE;
  }

  if (info.type == SDL_PATHTYPE_DIRECTORY) {
    SDL_EnumerateDirectory(path, Installer_EnumeratePending, file);
  } else if (info.type == SDL_PATHTYPE_FILE &&
             Str_Compare(name, "pending.mf") && Str_Compare(name, "pending.tmp")) {
    fprintf(file, "%s\n", path);
  }

  return SDL_ENUM_CONTINUE;
}

#endif

/**
 * @brief Records what was staged, so the apply on exit needs no directory walk
 * and can tell a complete stage from a half-extracted one.
 * @details `root` is the directory within the staging area that mirrors the
 * installation: the archive's own top-level directory for a tarball, the
 * staging directory itself for a zip, and the bundle for a disk image.
 */
static void Installer_WritePending(const char *pending) {

  char root[MAX_OS_PATH];
#if defined(__APPLE__)
  Str_Format(root, sizeof(root), "%s/" PRODUCT_SHORT_NAME ".app", pending);
#elif defined(_WIN32)
  Str_Copy(root, pending, sizeof(root));
#else
  Str_Format(root, sizeof(root), "%s/" PRODUCT, pending);
#endif

  char path[MAX_OS_PATH], temp[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/pending.mf", pending);
  Str_Format(temp, sizeof(temp), "%s/pending.tmp", pending);

  FILE *file = fopen(temp, "wb");
  if (!file) {
    Com_Warn("Failed to write %s\n", temp);
    return;
  }

  fprintf(file, "%s\n%s\n", module.release.version, root);

#if !defined(__APPLE__)
  SDL_EnumerateDirectory(root, Installer_EnumeratePending, file);
#endif

  fclose(file);

  if (!SDL_RenamePath(temp, path)) {
    Com_Warn("Failed to write %s: %s\n", path, SDL_GetError());
    SDL_RemovePath(temp);
  } else {
    Com_Debug(DEBUG_INSTALLER, "Staged %s at %s\n", module.release.tag, root);
  }
}

/**
 * @brief Prunes stale files and writes the updated manifest on a successful update.
 * @details Must be called from the module thread without holding the mutex.
 */
static void Installer_FindPending(const HashTable *table, ident key, ident value, ident data) {
  ManifestEntry **out = data;
  if (*out) { return; } // already found
  ManifestEntry *e = value;
  if (e->status == ENTRY_PENDING) {
    e->status = ENTRY_DOWNLOADING;
    *out = e;
  }
}

static void Installer_PruneStaleEntry(const HashTable *table, ident key, ident value, ident data) {
  const ManifestEntry *entry = value;
  if (entry->status == ENTRY_STALE) {
    char fullPath[MAX_OS_PATH];
    Str_Format(fullPath, sizeof(fullPath), "%s/%s/%s", Fs_DataDir(), Installer_Game(), entry->path);
    if (Fs_IsMounted(fullPath) && !Fs_Unmount(fullPath)) {
      return;
    }
    if (SDL_RemovePath(fullPath)) {
      module.changedData = true;
      Com_Debug(DEBUG_COMMON, "Pruned stale file: %s\n", entry->path);
    } else {
      Com_Warn("Failed to remove stale file: %s\n", fullPath);
    }
  }
}

static void Installer_MarkPending(const HashTable *table, ident key, ident value, ident data) {
  ((ManifestEntry *) value)->status = ENTRY_PENDING;
}

static void Installer_MarkStale(const HashTable *table, ident key, ident value, ident data) {
  ((ManifestEntry *) value)->status = ENTRY_STALE;
}

typedef struct {
  HashTable *local;
  int32_t filesTotal;
  int32_t kbytesTotal;
} InstallerCompare;

static void Installer_CompareEntry(const HashTable *table, ident key, ident value, ident data) {
  InstallerCompare *ctx = data;
  ManifestEntry *re = value;
  const ManifestEntry *le = ctx->local ? $(ctx->local, get, re->path) : NULL;
  if (le) {
    ((ManifestEntry *) le)->status = ENTRY_CURRENT;
    if (Str_Compare(le->hash, re->hash) == 0) {
      re->status = ENTRY_CURRENT;
    }
  }
  if (re->status == ENTRY_PENDING) {
    ctx->filesTotal++;
    ctx->kbytesTotal += (int32_t) ((re->size + 1023) / 1024);
  }
}

static void Installer_Commit(void) {

  if (module.localManifest) {
    $(module.localManifest, enumerate, Installer_PruneStaleEntry, NULL);
    Manifest_Free(module.localManifest);
    module.localManifest = NULL;
  }

  if (module.remoteManifest) {
    char mfPath[MAX_OS_PATH];
    Str_Format(mfPath, sizeof(mfPath), "%s/%s/manifest.mf", Fs_DataDir(), Installer_Game());
    Manifest_WriteFile(mfPath, module.remoteManifest);
    Manifest_Free(module.remoteManifest);
    module.remoteManifest = NULL;
  }
}

/**
 * @brief Downloads a single data file to the data directory.
 * @return True on success, false on failure.
 */
static bool Installer_DownloadFile(const ManifestEntry *entry) {

  // URL-encode the path (pass-through '/' as safe)
  const char *src = entry->path;
  char encoded[MAX_OS_PATH * 3];
  char *dst = encoded;
  while (*src && dst < encoded + sizeof(encoded) - 4) {
    if (isalnum((unsigned char)*src) || *src == '-' || *src == '_' || *src == '.' || *src == '~' || *src == '/') {
      *dst++ = *src;
    } else {
      dst += Str_Format(dst, 4, "%%%02X", (unsigned char)*src);
    }
    src++;
  }
  *dst = '\0';

  char url[MAX_OS_PATH * 2];
  Str_Format(url, sizeof(url), INSTALLER_DATA_URL "/%s/%s", Installer_Game(), encoded);

  Data *data = NULL;

  const int32_t status = $(module.restClient, get, url, NULL, &data);
  if (status != 200) {
    Com_Warn("Downloading %s failed: HTTP %d\n", url, status);
    release(data);
    return false;
  }

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/%s/%s", Fs_DataDir(), Installer_Game(), entry->path);

  {
    char dir[MAX_OS_PATH];
    Str_Copy(dir, path, sizeof(dir));
    char *slash = Str_FindLastChar(dir, '/');
    if (slash) {
      *slash = '\0';
    }
    if (!SDL_CreateDirectory(dir)) {
      Com_Warn("Failed to create directory for: %s\n", path);
      release(data);
      return false;
    }
  }

  if (Fs_IsMounted(path) && !Fs_Unmount(path)) {
    release(data);
    return false;
  }

  FILE *f = fopen(path, "wb");
  if (!f) {
    Com_Warn("Failed to open for writing: %s\n", path);
    release(data);
    return false;
  }

  const size_t written = fwrite(data->bytes, 1, data->length, f);
  fclose(f);

  if (written != data->length) {
    Com_Warn("Failed to write %s: %zu of %zu bytes\n", path, written, data->length);
    release(data);
    return false;
  }

  release(data);
  return true;
}

/**
 * @brief Returns true if the game data manifest is present on disk.
 */
static bool Installer_HasManifest(void) {

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/%s/manifest.mf", Fs_DataDir(), Installer_Game());

  return SDL_GetPathInfo(path, NULL);
}

/**
 * @brief Reads the installed data manifest directly from the filesystem.
 * @details Not `Manifest_Read`, which resolves through PhysFS: the data
 * directory is only mounted if it existed when `Fs_Init` ran, so a tree this
 * module just created is invisible to it. That would leave every entry
 * pending and re-download the whole data set a file at a time -- exactly what
 * the archive install exists to avoid. It is written with `Manifest_WriteFile`
 * for the same reason.
 */
static HashTable *Installer_ReadManifest(void) {

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/%s/manifest.mf", Fs_DataDir(), Installer_Game());

  FILE *file = fopen(path, "rb");
  if (!file) {
    return NULL;
  }

  fseek(file, 0, SEEK_END);
  const long length = ftell(file);
  fseek(file, 0, SEEK_SET);

  HashTable *manifest = NULL;

  if (length > 0) {
    char *data = Mem_Malloc((size_t) length);
    if (fread(data, 1, (size_t) length, file) == (size_t) length) {
      manifest = Manifest_Parse(data, (size_t) length);
    }
    Mem_Free(data);
  }

  fclose(file);
  return manifest;
}

/**
 * @brief Downloads the named archive of the latest data release, and unpacks it.
 */
static bool Installer_InstallArchive(const char *name) {

  InstallerStatus *in = &module.status;

  InstallerRelease data;
  if (!Installer_FetchRelease(INSTALLER_DATA_RELEASE_URL, NULL, name, &data)) {
    return false;
  }

  char archive[MAX_OS_PATH];
  Str_Format(archive, sizeof(archive), "%s/%s", Fs_DataDir(), name);

  SDL_LockMutex(module.mutex);
  const bool cancelled = in->state == INSTALLER_CANCELLED;
  if (!cancelled) {
    in->state = INSTALLER_INSTALLING_DATA;
    in->kbytesDone = 0;
    in->kbytesTotal = 0;
    Str_Copy(in->currentFile, data.asset, sizeof(in->currentFile));
  }
  SDL_UnlockMutex(module.mutex);

  if (cancelled) {
    return false;
  }

  const bool success = Installer_DownloadToFile(data.url, archive) && Archive_Extract(archive, Fs_DataDir());

  SDL_RemovePath(archive);

  return success;
}

/**
 * @brief Installs the whole game data set from its release archives.
 * @details A fresh install would otherwise pull eleven thousand files one at a
 * time from S3. The archives are published on GitHub Releases, whose egress is
 * free, so the cold start costs nothing to serve; the per-file sync is left to
 * carry the small differences between releases.
 * @remarks A partial extraction is left in place rather than unwound, but its
 * manifest is discarded: the per-file sync compares against that manifest and
 * would otherwise treat files it never wrote as already current.
 */
static bool Installer_InstallData(void) {

  InstallerStatus *in = &module.status;

  if (!SDL_CreateDirectory(Fs_DataDir())) {
    Com_Warn("Failed to create %s: %s\n", Fs_DataDir(), SDL_GetError());
    return false;
  }

  bool success = true;
  for (size_t i = 0; i < lengthof(installerArchives) && success; i++) {
    success = Installer_InstallArchive(installerArchives[i]);
  }

  if (!success) {
    for (size_t i = 0; i < lengthof(installerGames); i++) {
      char manifest[MAX_OS_PATH];
      Str_Format(manifest, sizeof(manifest), "%s/%s/manifest.mf", Fs_DataDir(), installerGames[i]);
      SDL_RemovePath(manifest);
    }
  }

  SDL_LockMutex(module.mutex);
  if (in->state == INSTALLER_INSTALLING_DATA) {
    in->state = INSTALLER_CHECKING_DATA;
  }
  SDL_UnlockMutex(module.mutex);

  return success;
}

/**
 * @brief Worker thread for parallel downloads. Iterates the remote manifest for
 * `PENDING` entries, claims each by marking it `CURRENT`, then downloads it.
 */
static int Installer_DownloadThread(void *unused) {

  InstallerStatus *in = &module.status;

  while (true) {

    SDL_LockMutex(module.mutex);

    if (in->state != INSTALLER_DOWNLOADING_DATA) {
      SDL_UnlockMutex(module.mutex);
      break;
    }

    const ManifestEntry *entry = NULL;
    {
      ManifestEntry *found = NULL;
      $(module.remoteManifest, enumerate, Installer_FindPending, &found);
      if (found) {
        Str_Copy(in->currentFile, found->path, sizeof(in->currentFile));
        entry = found;
      }
    }

    SDL_UnlockMutex(module.mutex);

    if (!entry) {
      break;
    }

    const bool ok = Installer_DownloadFile(entry);

    SDL_LockMutex(module.mutex);

    if (ok) {
      in->filesDone++;
      in->kbytesDone += (int32_t) ((entry->size + 1023) / 1024);
      ((ManifestEntry *) entry)->status = ENTRY_CURRENT;
    } else if (in->state == INSTALLER_DOWNLOADING_DATA) {
      in->state = INSTALLER_ERROR;
      Str_Format(in->error, sizeof(in->error), "Download failed: %s", entry->path);
    }

    SDL_UnlockMutex(module.mutex);
  }

  return 0;
}

/**
 * @brief Moves on to the next game's data, or finishes after the last one.
 * @details Must be called with the mutex held. A cancelled update stays cancelled.
 */
static void Installer_NextGame(void) {

  InstallerStatus *in = &module.status;

  if (in->state == INSTALLER_CANCELLED) {
    return;
  }

  if (++module.game < lengthof(installerGames)) {
    in->state = INSTALLER_CHECKING_DATA;
  } else {
    in->state = INSTALLER_DONE;
  }
}

/**
 * @brief `ThreadFunc` for the module.
 */
static int Installer_Thread(void *unused) {

  InstallerStatus *in = &module.status;

  bool run = true;
  while (run) {

    SDL_LockMutex(module.mutex);
    const InstallerState state = in->state;
    SDL_UnlockMutex(module.mutex);

    switch (state) {

      case INSTALLER_CHECKING_BIN: {

        // a local rather than the macro, which is a constant on every supported platform
        const char *asset = INSTALLER_ASSET;
        if (asset == NULL) {
          SDL_LockMutex(module.mutex);
          in->state = INSTALLER_CHECKING_DATA;
          SDL_UnlockMutex(module.mutex);
          break;
        }

        const bool ok = Installer_FetchProductRelease(PRODUCT_RELEASE_PREFIX, asset, &module.release);

        char parent[MAX_OS_PATH];
        Installer_StagingParent(parent, sizeof(parent));

        const bool managed = *parent && Installer_IsManaged(parent);
        const bool writable = *parent && !managed && Installer_IsWritable(parent);

        if (ok && managed) {
          Com_Print("Externally managed installation; engine updates disabled.\n");
        }

        SDL_LockMutex(module.mutex);
        if (in->state != INSTALLER_CANCELLED) {
          if (!ok) {
            in->state = INSTALLER_ERROR;
            Str_Format(in->error, sizeof(in->error), "Failed to check for updates");
          } else if (*module.release.tag &&
                     Installer_IsUpdate(module.release.version, version->string, PRODUCT_RELEASE_PREFIX)) {
            if (writable) {
              in->state = INSTALLER_BIN_AVAILABLE;
              Str_Copy(in->currentFile, module.release.version, sizeof(in->currentFile));
            } else {
              in->state = INSTALLER_CHECKING_DATA;
              if (!managed) {
                char page[MAX_OS_PATH];
                Installer_ReleasePage(PRODUCT_RELEASE_PREFIX, &module.release, page, sizeof(page));

                Com_Warn(PRODUCT_SHORT_NAME " %s is available, but %s is not writable.\n"
                         "Download it from %s\n", module.release.version,
                         *parent ? parent : "this installation", page);
              }
            }
          } else {
            in->state = INSTALLER_CHECKING_DATA;
          }
        }
        SDL_UnlockMutex(module.mutex);
      }
        break;

      case INSTALLER_CHECKING_DATA: {

        if (module.game == 0 && !module.installedData && !Installer_HasManifest()) {
          module.installedData = true;
          module.changedData = true;
          if (!Installer_InstallData()) {
            Com_Warn("Falling back to a file by file sync\n");
          }
          SDL_LockMutex(module.mutex);
          const bool cancelled = in->state == INSTALLER_CANCELLED;
          SDL_UnlockMutex(module.mutex);
          if (cancelled) {
            break;
          }
        }

        Data *data = NULL;
        char manifestUrl[MAX_OS_PATH];
        Str_Format(manifestUrl, sizeof(manifestUrl), INSTALLER_DATA_URL "/%s/manifest.mf", Installer_Game());
        const int32_t httpStatus = $(module.restClient, get, manifestUrl, NULL, &data);
        if (httpStatus == 404 && module.game > 0) {
          Com_Print("No game data is published for %s\n", Installer_Game());
          release(data);
          SDL_LockMutex(module.mutex);
          Installer_NextGame();
          SDL_UnlockMutex(module.mutex);
          break;
        }

        if (httpStatus != 200 || !data) {
          SDL_LockMutex(module.mutex);
          if (in->state != INSTALLER_CANCELLED) {
            in->state = INSTALLER_ERROR;
            Str_Format(in->error, sizeof(in->error), "Failed to fetch manifest: HTTP %d", httpStatus);
          }
          SDL_UnlockMutex(module.mutex);
          release(data);
          break;
        }

        HashTable *remote = Manifest_Parse((const char *) data->bytes, data->length);
        release(data);

        $(remote, enumerate, Installer_MarkPending, NULL);

        HashTable *local = Installer_ReadManifest();
        if (local) {
          $(local, enumerate, Installer_MarkStale, NULL);
        }

        InstallerCompare ctx = { .local = local };
        $(remote, enumerate, Installer_CompareEntry, &ctx);
        const int32_t filesTotal = ctx.filesTotal;
        const int32_t kbytesTotal = ctx.kbytesTotal;

        module.remoteManifest = remote;
        module.localManifest = local;

        SDL_LockMutex(module.mutex);
        if (in->state != INSTALLER_CANCELLED) {
          if (filesTotal == 0) {
            in->state = INSTALLER_COMMITTING_DATA;
          } else {
            module.changedData = true;
            in->state = INSTALLER_DOWNLOADING_DATA;
            in->filesTotal = filesTotal;
            in->kbytesTotal = kbytesTotal;
            in->filesDone = 0;
            in->kbytesDone = 0;
          }
        }
        SDL_UnlockMutex(module.mutex);
      }
        break;

      case INSTALLER_DOWNLOADING_DATA: {
        PointerArray *searchPath = Fs_GetSearchPath();

        SDL_Thread *threads[8];
        for (size_t i = 0; i < lengthof(threads); i++) {
          threads[i] = SDL_CreateThread(Installer_DownloadThread, "Installer_DownloadThread", NULL);
        }
        for (size_t i = 0; i < lengthof(threads); i++) {
          SDL_WaitThread(threads[i], NULL);
        }

        Fs_SetSearchPath(searchPath);
        release(searchPath);
        SDL_LockMutex(module.mutex);
        if (in->state == INSTALLER_DOWNLOADING_DATA) {
          in->state = INSTALLER_COMMITTING_DATA;
        }
        SDL_UnlockMutex(module.mutex);
      }
        break;

      case INSTALLER_COMMITTING_DATA:
        Installer_Commit();
        SDL_LockMutex(module.mutex);
        Installer_NextGame();
        SDL_UnlockMutex(module.mutex);
        break;

      case INSTALLER_BIN_AVAILABLE: {

        SDL_LockMutex(module.mutex);
        while (module.consent == 0 && in->state != INSTALLER_CANCELLED) {
          SDL_WaitCondition(module.condition, module.mutex);
        }

        const int32_t consent = module.consent;
        module.consent = 0;
        if (in->state != INSTALLER_CANCELLED) {
          if (consent > 0) {
            in->state = INSTALLER_DOWNLOADING_BIN;
            in->kbytesDone = 0;
            in->kbytesTotal = 0;
          } else {
            Com_Print("Skipping the update to " PRODUCT_SHORT_NAME " %s.\n", module.release.version);
            in->state = INSTALLER_CHECKING_DATA;
          }
        }
        SDL_UnlockMutex(module.mutex);
      }
        break;

      case INSTALLER_DOWNLOADING_BIN: {
        char pending[MAX_OS_PATH], archive[MAX_OS_PATH];
        Installer_PendingDir(pending, sizeof(pending));

        Installer_RemoveTree(pending);

        if (!SDL_CreateDirectory(pending)) {
          SDL_LockMutex(module.mutex);
          in->state = INSTALLER_CHECKING_DATA;
          SDL_UnlockMutex(module.mutex);
          Com_Warn("Failed to create %s: %s\n", pending, SDL_GetError());
          break;
        }

        Str_Format(archive, sizeof(archive), "%s/%s", pending, module.release.asset);

        const bool ok = Installer_DownloadToFile(module.release.url, archive);
        SDL_LockMutex(module.mutex);
        if (in->state == INSTALLER_CANCELLED) {
          SDL_UnlockMutex(module.mutex);
          break;
        }
        in->state = ok ? INSTALLER_STAGING_BIN : INSTALLER_CHECKING_DATA;
        SDL_UnlockMutex(module.mutex);

        if (!ok) {
          Installer_RemoveTree(pending);
        }
      }
        break;

      case INSTALLER_STAGING_BIN: {
        char pending[MAX_OS_PATH], archive[MAX_OS_PATH];
        Installer_PendingDir(pending, sizeof(pending));
        Str_Format(archive, sizeof(archive), "%s/%s", pending, module.release.asset);

        const bool ok = Archive_Extract(archive, pending);
        SDL_RemovePath(archive);

        if (ok) {
          Installer_WritePending(pending);
          Com_Print(PRODUCT_SHORT_NAME " %s staged; it will be applied when you quit.\n", module.release.version);
        } else {
          Installer_RemoveTree(pending);
        }

        SDL_LockMutex(module.mutex);
        if (in->state != INSTALLER_CANCELLED) {
          in->state = ok ? INSTALLER_BIN_STAGED : INSTALLER_CHECKING_DATA;
        }
        SDL_UnlockMutex(module.mutex);
      }
        break;

      case INSTALLER_BIN_STAGED: {

        SDL_LockMutex(module.mutex);
        while (module.consent == 0 && in->state != INSTALLER_CANCELLED) {
          SDL_WaitCondition(module.condition, module.mutex);
        }

        const int32_t consent = module.consent;
        module.consent = 0;
        if (in->state != INSTALLER_CANCELLED) {
          if (consent > 0) {
            module.relaunch = true;
            in->state = INSTALLER_DONE;
          } else {
            in->state = INSTALLER_CHECKING_DATA;
          }
        }
        SDL_UnlockMutex(module.mutex);
      }
        break;

      case INSTALLER_INSTALLING_DATA:
      case INSTALLER_CANCELLED:
      case INSTALLER_DONE:
      case INSTALLER_ERROR:
        run = false;
        break;
    }
  }

  return 0;
}

/**
 * @brief Strips a trailing newline in place.
 */
static void Installer_Chomp(char *line) {

  char *end = line + Str_Length(line);
  while (end > line && (end[-1] == '\n' || end[-1] == '\r')) {
    *--end = '\0';
  }
}

#if defined(_WIN32)

/**
 * @brief Deletes the displaced files recorded by a previous apply.
 * @details Windows cannot delete a file while it is mapped, so the copies
 * displaced by the last update survive until the process that held them has
 * exited. Failures are expected and ignored: a slow-exiting predecessor, or a
 * second copy of the game still running, simply leaves the entry for the next
 * launch to retry.
 */
static void Installer_SweepDisplaced(void) {

  char path[MAX_OS_PATH];
  Str_Format(path, sizeof(path), "%s/.cleanup", Fs_BaseDir());

  FILE *file = fopen(path, "rb");
  if (!file) {
    return;
  }

  bool swept = true;
  char line[MAX_OS_PATH];
  char survivors[MAX_OS_PATH * 8];
  size_t length = 0;

  while (fgets(line, sizeof(line), file)) {

    Installer_Chomp(line);
    if (*line == '\0') {
      continue;
    }

    Installer_RemoveTree(line);

    if (SDL_GetPathInfo(line, NULL)) {
      swept = false;
      Com_Debug(DEBUG_INSTALLER, "Still displaced: %s\n", line);
      const size_t remaining = sizeof(survivors) - length;
      const int32_t n = Str_Format(survivors + length, remaining, "%s\n", line);
      if (n > 0 && (size_t) n < remaining) {
        length += (size_t) n;
      } else {
        Com_Warn("Too many pending cleanups; dropping %s\n", line);
      }
    } else {
      Com_Debug(DEBUG_INSTALLER, "Swept %s\n", line);
    }
  }

  fclose(file);

  if (swept) {
    SDL_RemovePath(path);
  } else if ((file = fopen(path, "wb"))) {
    fwrite(survivors, 1, length, file);
    fclose(file);
  }
}

#endif

/**
 * @brief Applied to each staged file by `Installer_EachPending`.
 */
typedef bool (*InstallerPendingFunc)(const char *staged, const char *target, FILE *cleanup);

/**
 * @brief Returns the path a displaced file is parked at while an apply runs.
 */
static void Installer_Displaced(const char *target, char *out, size_t len) {
  Str_Format(out, (int32_t) len, "%s.old", target);
}

/**
 * @brief Moves a staged file into place, parking whatever was there.
 * @details The displaced copy is kept until every file has been installed, so
 * that a failure part way can be undone. Leaving a half-updated tree would
 * pair an executable with game modules of another version, which the
 * `CGAME_API_VERSION` check rejects outright -- an install that cannot start
 * is far worse than one that is merely out of date.
 *
 * A running executable or loaded library cannot be overwritten or deleted, but
 * it can be renamed, which is what makes this possible at all.
 */
static bool Installer_Install(const char *staged, const char *target, FILE *cleanup) {

  char dir[MAX_OS_PATH];
  Str_Copy(dir, target, sizeof(dir));

  char *slash = NULL;
  for (char *c = dir; *c; c++) {
    if (Installer_IsSeparator(*c)) {
      slash = c;
    }
  }

  if (slash) {
    *slash = '\0';

    if (!Installer_IsRoot(dir) && !SDL_CreateDirectory(dir)) {
      Com_Warn("Failed to create %s: %s\n", dir, SDL_GetError());
      return false;
    }
  }

  if (SDL_GetPathInfo(target, NULL)) {

    char displaced[MAX_OS_PATH];
    Installer_Displaced(target, displaced, sizeof(displaced));

    Installer_RemoveTree(displaced);

    if (!SDL_RenamePath(target, displaced)) {
      Com_Warn("Failed to displace %s: %s\n", target, SDL_GetError());
      return false;
    }
  }

  if (!SDL_RenamePath(staged, target)) {
    Com_Warn("Failed to install %s: %s\n", target, SDL_GetError());
    return false;
  }

  Com_Debug(DEBUG_INSTALLER, "Installed %s\n", target);
  return true;
}

/**
 * @brief Discards the file displaced by a successful install.
 * @details POSIX can drop it immediately, because a process running from it
 * holds the inode regardless of the name. Windows cannot delete a mapped
 * image, so the path is recorded and swept at the next launch.
 */
static bool Installer_Commit_(const char *staged, const char *target, FILE *cleanup) {

  char displaced[MAX_OS_PATH];
  Installer_Displaced(target, displaced, sizeof(displaced));

  if (SDL_GetPathInfo(displaced, NULL)) {
    if (cleanup == NULL || fprintf(cleanup, "%s\n", displaced) < 0) {
      if (cleanup) {
        Com_Warn("Failed to record %s for cleanup\n", displaced);
      }
      Installer_RemoveTree(displaced);
    } else {
      Com_Debug(DEBUG_INSTALLER, "Recorded %s for cleanup\n", displaced);
    }
  }

  Com_Debug(DEBUG_INSTALLER, "Committed %s\n", target);
  return true;
}

/**
 * @brief Restores a displaced file, undoing a failed apply.
 * @details The staged copy is moved back out of the way first, so that the
 * staging directory survives intact and the whole update can simply be retried
 * at the next exit.
 */
static bool Installer_Rollback(const char *staged, const char *target, FILE *cleanup) {

  char displaced[MAX_OS_PATH];
  Installer_Displaced(target, displaced, sizeof(displaced));

  if (!SDL_GetPathInfo(displaced, NULL)) {
    return true;
  }

  if (!SDL_GetPathInfo(staged, NULL)) {
    if (!SDL_RenamePath(target, staged)) {
      Com_Warn("Failed to restage %s: %s\n", staged, SDL_GetError());
    }
  }

  if (!SDL_RenamePath(displaced, target)) {
    Com_Warn("Failed to restore %s: %s\n", target, SDL_GetError());
  } else {
    Com_Debug(DEBUG_INSTALLER, "Rolled back %s\n", target);
  }

  return true;
}

/**
 * @brief Iterates the staged files, invoking `func` for each.
 * @return The number of entries visited, or -1 if the manifest is malformed.
 */
static int32_t Installer_EachPending(FILE *file, const char *root, InstallerPendingFunc func,
                                     FILE *cleanup) {

  fseek(file, 0, SEEK_SET);

  char line[MAX_OS_PATH];
  if (!fgets(line, sizeof(line), file) || !fgets(line, sizeof(line), file)) {
    return -1;
  }

  const size_t rootLen = Str_Length(root);

  int32_t count = 0;

  while (fgets(line, sizeof(line), file)) {

    const bool complete = Str_FindChar(line, '\n') || feof(file);
    Installer_Chomp(line);

    if (!complete) {
      Com_Warn("Staged path too long: %s\n", line);
      return -1;
    }

    if (Str_CompareN(line, root, rootLen) || !Installer_IsSeparator(line[rootLen])) {
      continue;
    }

    char target[MAX_OS_PATH];
    Str_Format(target, sizeof(target), "%s%s", Fs_BaseDir(), line + rootLen);

    if (!func(line, target, cleanup)) {
      return -1;
    }

    count++;
  }

  return count;
}

void Installer_Consent(bool accept) {

  if (module.mutex) {
    SDL_LockMutex(module.mutex);
    module.consent = accept ? 1 : -1;
    SDL_BroadcastCondition(module.condition);
    SDL_UnlockMutex(module.mutex);
  }
}

bool Installer_ShouldRelaunch(void) {
  return module.relaunch;
}

/**
 * @return True if the installer wrote or removed any data file.
 */
bool Installer_ChangedData(void) {
  return module.changedData;
}

void Installer_ApplyPending(void) {

  if (*Fs_BaseDir() == '\0') {
    return;
  }

  char pending[MAX_OS_PATH], path[MAX_OS_PATH];
  Installer_PendingDir(pending, sizeof(pending));
  Str_Format(path, sizeof(path), "%s/pending.mf", pending);

  FILE *file = fopen(path, "rb");
  if (!file) {
    return;
  }

  char version[64] = { '\0' }, root[MAX_OS_PATH] = { '\0' };

  if (!fgets(version, sizeof(version), file) || !fgets(root, sizeof(root), file)) {
    Com_Warn("Discarding an incomplete staged update\n");
    fclose(file);
    Installer_RemoveTree(pending);
    return;
  }

  Installer_Chomp(version);
  Installer_Chomp(root);

  Com_Debug(DEBUG_INSTALLER, "Applying staged %s from %s\n", version, root);

  FILE *cleanup = NULL;
#if defined(_WIN32)
  char cleanupPath[MAX_OS_PATH];
  Str_Format(cleanupPath, sizeof(cleanupPath), "%s/.cleanup", Fs_BaseDir());
  cleanup = fopen(cleanupPath, "ab");
  if (!cleanup) {
    Com_Warn("Failed to open %s for writing; displaced files will be swept synchronously\n",
             cleanupPath);
  }
#endif

  const int32_t installed = Installer_EachPending(file, root, Installer_Install, cleanup);

  bool success = installed >= 0;

#if defined(__APPLE__)
  const bool whole = success && installed == 0;
#else
  const bool whole = false;

  if (success && installed == 0) {
    Com_Warn("Discarding a staged update that lists no files below %s\n", root);
    fclose(file);
    if (cleanup) {
      fclose(cleanup);
    }
    Installer_RemoveTree(pending);
    return;
  }
#endif

  Com_Debug(DEBUG_INSTALLER, "Installed %d file(s), whole = %d, success = %d\n",
            installed, whole, success);

  if (whole) {
    success = Installer_Install(root, Fs_BaseDir(), cleanup);
  }

  const InstallerPendingFunc finish = success ? Installer_Commit_ : Installer_Rollback;

  if (whole) {
    finish(root, Fs_BaseDir(), success ? cleanup : NULL);
  } else {
    Installer_EachPending(file, root, finish, success ? cleanup : NULL);
  }

  if (cleanup) {
    fclose(cleanup);
  }

  fclose(file);

  if (success) {
    Installer_RemoveTree(pending);
    Com_Print("Updated to " PRODUCT_SHORT_NAME " %s.\n", version);
  } else {
    Com_Warn("Could not apply the staged update; the previous version is intact "
             "and it will be retried on the next exit.\n");
    module.relaunch = false;
  }
}

/**
 * @brief Cancels the update if it is still in progress, interrupting its requests, then waits
 * for the module thread and frees what `Installer_Init` created.
 */
static void Installer_Stop(void) {

  SDL_LockMutex(module.mutex);
  if (module.status.state < INSTALLER_DONE) {
    module.status.state = INSTALLER_CANCELLED;
  }
  SDL_BroadcastCondition(module.condition);
  SDL_UnlockMutex(module.mutex);

  $(module.restClient->session, invalidateAndCancel);

  SDL_WaitThread(module.thread, NULL);
  module.thread = NULL;

  module.restClient = release(module.restClient);

  SDL_DestroyCondition(module.condition);
  module.condition = NULL;

  SDL_DestroyMutex(module.mutex);
  module.mutex = NULL;
}

/**
 * @brief Starts an asynchronous data update and blocks until it completes,
 * calling @c frame each iteration while the module is in progress.
 */
void Installer_Init(InstallerFrameFunc frame) {

#if defined(_WIN32)
  Installer_SweepDisplaced();
#endif

  if (buildNumber->integer == -1 || version->integer == -1) {
    return;
  }

#if defined(__linux__)
  if (Str_Compare(Fs_BinDir(), "/usr/lib/" PRODUCT "/bin") == 0) {
    Com_Print("Package-managed installation; auto-updates disabled.\n");
    return;
  }
#endif

  memset(&module, 0, sizeof(module));
  module.status.state = INSTALLER_CHECKING_BIN;

  module.mutex = SDL_CreateMutex();
  assert(module.mutex);

  module.condition = SDL_CreateCondition();
  assert(module.condition);

  URLSession *session = $(alloc(URLSession), init);
  module.restClient = $(alloc(RESTClient), initWithSession, session);
  release(session);

  module.thread = SDL_CreateThread(Installer_Thread, "installer", &module);
  assert(module.thread);

  InstallerStatus *in = &module.status;

  while (true) {
    InstallerStatus s;

    SDL_LockMutex(module.mutex);
    s = *in;
    SDL_UnlockMutex(module.mutex);

    if (frame(&s)) {
      break;
    }

    SDL_Delay(QUETOO_TICK_MILLIS); // 40Hz should be plenty for progress bar updates etc
  }

  Installer_Stop();
}

/**
 * @brief Cancels any in-progress data update and waits for it to finish.
 */
void Installer_Shutdown(void) {

  if (module.thread) {
    Installer_Stop();
  }

  Manifest_Free(module.remoteManifest);
  module.remoteManifest = NULL;

  Manifest_Free(module.localManifest);
  module.localManifest = NULL;
}

