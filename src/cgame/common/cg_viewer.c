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

#include "ui/viewer/ViewerViewController.h"

/**
 * @brief The names that `Cg_FindAssets` finds.
 */
typedef struct {

  /**
   * @brief Whether they are models, or materials.
   */
  bool models;

  /**
   * @brief The length of `models/` or `textures/`, which their names leave out. A player model's leaves nothing out of `players/`.
   */
  size_t prefix;

  /**
   * @brief What is yet to match of the pattern, within the directory that is enumerated.
   */
  const char *pattern;

  /**
   * @brief Whether folders are found as well, by names that end in a slash, for completion to go on into.
   */
  bool folders;

  /**
   * @brief The names, each of `MAX_QPATH`.
   */
  Vector *names;
} CGameFindAssets;

static void Cg_FindAssets_directory(const CGameFindAssets *find, const char *dir, const char *pattern);

/**
 * @return The path of a model's name, which is in `models/`, but for a player model's, in `players/`, in a static buffer.
 */
const char *Cg_ModelAsset(const char *name) {
  return Str_HasPrefix(name, "players/") ? name : va("models/%s", name);
}

/**
 * @brief Finds the model of a name: a file's, without its extension, or a folder's, whose model has the folder's name, or is
 * `tris`, or, a player model's, is its legs, `lower`.
 * @param path Receives the path to load it by.
 * @return True if there is one.
 */
bool Cg_FindModel(const char *name, char *path, size_t size) {

  char asset[MAX_QPATH];
  Str_Copy(asset, Cg_ModelAsset(name), sizeof(asset));

  const char *files[] = { "", Basename(name), "tris", "lower" };

  for (size_t i = 0; i < lengthof(files); i++) {
    Str_Format(path, size, *files[i] ? "%s/%s" : "%s", asset, files[i]);

    if (cgi.StatFile(va("%s.obj", path), NULL) || cgi.StatFile(va("%s.md3", path), NULL)) {
      return true;
    }
  }

  return false;
}

/**
 * @return True if a file, by its path, is one that a model or a material is named for, and not one of a material's other maps.
 */
static bool Cg_IsAsset(bool models, const char *path) {

  const char *extension = strrchr(path, '.');
  if (extension == NULL) {
    return false;
  }

  extension++;

  if (models) {
    return !Str_Compare(extension, "obj") || !Str_Compare(extension, "md3") || !Str_Compare(extension, "skin");
  }

  if (!Str_Compare(extension, "mat")) {
    return true;
  }

  const char *images[] = { "tga", "png", "jpg", "jxl" };
  const char *maps[] = { "_norm", "_height", "_spec", "_tint" };

  for (size_t i = 0; i < lengthof(maps); i++) {
    const size_t length = strlen(maps[i]);
    if (extension - 1 - path >= (ptrdiff_t) length && !strncmp(extension - 1 - length, maps[i], length)) {
      return false;
    }
  }

  for (size_t i = 0; i < lengthof(images); i++) {
    if (!Str_Compare(extension, images[i])) {
      return true;
    }
  }

  return false;
}

/**
 * @brief FsEnumerator for `Cg_FindAssets_directory`.
 */
static void Cg_FindAssets_enumerate(const char *path, void *data) {

  const CGameFindAssets *find = data;

  // this much of the pattern is the file's or the folder's own, and the rest is of what is in it
  char pattern[MAX_QPATH];
  Str_Copy(pattern, find->pattern, sizeof(pattern));

  const char *rest = NULL;
  char *slash = strchr(pattern, '/');
  if (slash) {
    *slash = '\0';
    rest = slash + 1;
  }

  FsStat stat;
  const bool folder = cgi.StatFile(path, &stat) && stat.type == FS_DIRECTORY;

  char name[MAX_QPATH];
  if (folder) {
    Str_Copy(name, path, sizeof(name));
  } else {
    StripExtension(path, name, sizeof(name));
  }

  if (!GlobMatch(pattern, Basename(name), GLOB_CASE_INSENSITIVE)) {
    return;
  }

  if (rest) {
    if (folder) {
      Cg_FindAssets_directory(find, path, rest);
    }
    return;
  }

  char found[MAX_QPATH];
  Str_Copy(found, name + find->prefix, sizeof(found));

  if (folder) {
    char model[MAX_QPATH];
    if (!find->models || !Cg_FindModel(found, model, sizeof(model))) {
      if (!find->folders) {
        return;
      }
      Str_Append(found, "/", sizeof(found));
    }
  } else if (!Cg_IsAsset(find->models, path)) {
    return;
  }

  $(find->names, add, found);
}

/**
 * @brief Finds the assets in the directory that match the pattern, and in those within it that the pattern's folders match.
 */
static void Cg_FindAssets_directory(const CGameFindAssets *find, const char *dir, const char *pattern) {

  CGameFindAssets in = *find;
  in.pattern = pattern;

  cgi.EnumerateFiles(va("%s/*", dir), Cg_FindAssets_enumerate, &in);
}

/**
 * @brief Orders names.
 */
static int Cg_FindAssets_comparator(const void *a, const void *b) {
  return Str_Compare(a, b);
}

/**
 * @brief Finds the materials or the models that match a glob, of any of whose folders a part may be a wildcard too.
 * @return A Vector of their names, each of `MAX_QPATH`, in order, which the caller releases.
 */
static Vector *Cg_FindAssets(bool models, const char *pattern, bool folders) {

  Vector *names = $(alloc(Vector), initWithSize, MAX_QPATH);

  const CGameFindAssets find = {
    .models = models,
    .prefix = strlen(models ? "models/" : "textures/"),
    .folders = folders,
    .names = names
  };

  if (models && Str_HasPrefix(pattern, "players/")) {
    CGameFindAssets players = find;
    players.prefix = 0;
    Cg_FindAssets_directory(&players, "players", pattern + strlen("players/"));
  } else {
    Cg_FindAssets_directory(&find, models ? "models" : "textures", pattern);

    if (models && folders && GlobMatch(pattern, "players", GLOB_CASE_INSENSITIVE)) {
      $(names, add, (AssetName) { "players/" });
    }
  }

  qsort(names->elements, names->count, names->size, Cg_FindAssets_comparator);

  // one is found by its `.mat` and by its image, and in each directory of the search path that holds it
  size_t count = 0;
  for (size_t i = 0; i < names->count; i++) {
    const char *name = VectorValue(names, AssetName, i);
    if (count == 0 || Str_Compare(name, VectorValue(names, AssetName, count - 1))) {
      memmove(VectorValue(names, AssetName, count++), name, MAX_QPATH);
    }
  }
  names->count = count;

  return names;
}

/**
 * @return The viewer, if it is open.
 */
static ViewerViewController *Cg_Viewer(void) {

  ViewController *top = cgi.TopViewController();

  return instanceof(ViewerViewController, top) ? (ViewerViewController *) top : NULL;
}

/**
 * @brief Opens the viewer, closes it, reloads what it shows, or begins its batch.
 */
static void Cg_View(bool models) {

  const char *command = cgi.Argv(0), *arg = cgi.Argv(1);

  ViewerViewController *viewer = Cg_Viewer();

  if (!*arg) {
    cgi.Print("Usage: %s <name or glob> [yaw [pitch [zoom]]]\n"
              "       %s reload\n"
              "       %s exit\n"
              "       %s batch <list file> <out folder> [quit]\n", command, command, command, command);
    return;
  }

  if (!Str_Compare(arg, "exit")) {
    if (viewer) {
      cgi.PopViewController();
    }
    return;
  }

  if (*cgi.state != CL_DISCONNECTED) {
    cgi.Print("%s is for use offline: disconnect first\n", command);
    return;
  }

  if (!Str_Compare(arg, "reload")) {
    if (viewer) {
      $(viewer->assetView, reload);
    }
    return;
  }

  const bool batch = !Str_Compare(arg, "batch");

  Vector *names = NULL;
  if (batch) {
    if (!*cgi.Argv(3)) {
      cgi.Print("Usage: %s batch <list file> <out folder> [quit]\n", command);
      return;
    }
  } else {
    names = Cg_FindAssets(models, arg, false);
    if (names->count == 0) {
      cgi.Print("No %s matches %s\n", models ? "model" : "material", arg);
      release(names);
      return;
    }
  }

  // what it shows is read again if it is named again
  char shown[MAX_QPATH] = "";
  if (viewer) {
    Str_Copy(shown, viewer->assetView->name, sizeof(shown));
    cgi.PopViewController();
  }

  viewer = $(alloc(ViewerViewController), initWithModels, models);

  if (batch) {
    if ($(viewer, batch, cgi.Argv(2), cgi.Argv(3), !Str_Compare(cgi.Argv(4), "quit"))) {
      cgi.PushViewController((ViewController *) viewer);
      cgi.SetKeyDest(KEY_UI);
    }
  } else {
    $(viewer, setAssets, names);

    float values[3];
    int32_t count = 0;
    while (count < (int32_t) lengthof(values) && *cgi.Argv(count + 2)) {
      values[count] = strtof(cgi.Argv(count + 2), NULL);
      count++;
    }

    $(viewer->assetView, look, values, count);

    if (!Str_Compare(shown, viewer->assetView->name)) {
      $(viewer->assetView, reload);
    }

    cgi.PushViewController((ViewController *) viewer);
    cgi.SetKeyDest(KEY_UI);
  }

  release(viewer);
  release(names);
}

/**
 * @brief Views materials on a square.
 */
static void Cg_ViewMaterial_f(void) {
  Cg_View(false);
}

/**
 * @brief Views models.
 */
static void Cg_ViewModel_f(void) {
  Cg_View(true);
}

/**
 * @brief Completes an asset's name, one folder at a time, and into a folder that is the only match.
 */
static void Cg_View_Autocomplete(bool models, const uint32_t argi, List *matches) {

  if (argi != 1) {
    return;
  }

  char pattern[MAX_QPATH];
  Str_Format(pattern, sizeof(pattern), "%s*", cgi.Argv(argi));

  Vector *names = Cg_FindAssets(models, pattern, true);

  while (names->count == 1) {
    const char *name = VectorValue(names, AssetName, 0);
    if (!Str_HasSuffix(name, "/")) {
      break;
    }

    Str_Format(pattern, sizeof(pattern), "%s*", name);

    release(names);
    names = Cg_FindAssets(models, pattern, true);
  }

  for (size_t i = 0; i < names->count; i++) {
    cgi.AutocompleteMatch(matches, VectorValue(names, AssetName, i), NULL);
  }

  release(names);
}

/**
 * @brief ConsoleAutocomplete for `viewMaterial`.
 */
static void Cg_ViewMaterial_Autocomplete_f(const uint32_t argi, List *matches) {
  Cg_View_Autocomplete(false, argi, matches);
}

/**
 * @brief ConsoleAutocomplete for `viewModel`.
 */
static void Cg_ViewModel_Autocomplete_f(const uint32_t argi, List *matches) {
  Cg_View_Autocomplete(true, argi, matches);
}

/**
 * @brief Registers the commands.
 */
void Cg_InitViewer(void) {

  Cmd *cmd = cgi.AddCmd("viewMaterial", Cg_ViewMaterial_f, CMD_CGAME,
                        "View materials on a square, offline: viewMaterial <name or glob, as quake/metal*> [yaw [pitch [zoom]]]. Again, or "
                        "viewMaterial reload, reads its files again. viewMaterial batch <list file> <out folder> [quit] writes a picture of "
                        "each. Nothing shadows or occludes the square, and it has no fog, caustics, portal or reflection.");
  cmd->Autocomplete = Cg_ViewMaterial_Autocomplete_f;

  cmd = cgi.AddCmd("viewModel", Cg_ViewModel_f, CMD_CGAME,
                   "View models in a light of their own, offline: viewModel <name or glob, as weapons/*> [yaw [pitch [zoom]]]. A folder is the model "
                   "that it holds, and a .skin file in it that model in that skin, as players/bunker/hax. Again, or viewModel reload, reads its materials again. "
                   "viewModel batch <list file> <out folder> [quit] writes a picture of each.");
  cmd->Autocomplete = Cg_ViewModel_Autocomplete_f;
}
