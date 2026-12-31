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

#include "r_local.h"

RenderModels renderModels;

/**
 * @brief Finds the format that a model's file is in, among those that `R_LoadModel` reads.
 * @param key The model's name, without its extension.
 * @param path Receives the path of its file.
 * @return The format, or NULL if there is no such file.
 */
static const RenderModelFormat *R_ModelFormat(const char *key, char *path, size_t size) {

  const RenderModelFormat *formats[] = { &renderObjModelFormat, &renderMd3ModelFormat, &renderBspModelFormat };

  for (size_t i = 0; i < lengthof(formats); i++) {

    Str_Format(path, size, "%s.%s", key, formats[i]->extension);

    if (Fs_Exists(path)) {
      return formats[i];
    }
  }

  return NULL;
}

/**
 * @return True if a model of the name is loaded, or its file is in a format that `R_LoadModel` reads, so that it may be asked for without a warning.
 */
bool R_ModelExists(const char *name) {
  char key[MAX_QPATH], path[MAX_QPATH];

  if (!name || !name[0] || Str_Length(name) >= MAX_QPATH) {
    return false;
  }

  StripExtension(name, key, sizeof(key));

  return R_FindMedia(key, R_MEDIA_MODEL) || R_ModelFormat(key, path, sizeof(path));
}

/**
 * @brief Loads the model by the specified name.
 */
RenderModel *R_LoadModel(const char *name) {
  char key[MAX_QPATH];

  if (!name || !name[0]) {
    Com_Error(ERROR_DROP, "R_LoadModel: NULL name\n");
  }

  if (*name == '*') {
    Str_Format(key, sizeof(key), "%s#%s", renderModels.world->media.name, name + 1);
  } else {
    // a name too long to be a path, from a map or a server, names no model; cut short to fit, it
    // could name another
    if (Str_Length(name) >= MAX_QPATH) {
      Com_Warn("Failed to load %s: the name is too long\n", name);
      return NULL;
    }
    StripExtension(name, key, sizeof(key));
  }

  RenderModel *mod = (RenderModel *) R_FindMedia(key, R_MEDIA_MODEL);
  if (mod == NULL) {

    char path[MAX_QPATH];
    const RenderModelFormat *format = R_ModelFormat(key, path, sizeof(path));

    if (format == NULL) {
      static HashTable *warned;
      if (!warned) {
        warned = $(alloc(HashTable), init, HashTableHashStr, HashTableEqualStr);
        warned->destroyKey = free;
      }
      if ($(warned, get, (void *) key) == NULL) {
        char *warnedKey = Str_Duplicate(key);
        $(warned, set, warnedKey, warnedKey);
        if (Str_Find(name, "players/")) {
          Com_Debug(DEBUG_RENDERER, "Failed to load player %s\n", name);
        } else {
          Com_Warn("Failed to load %s\n", name);
        }
      }
      return NULL;
    }

    mod = (RenderModel *) R_AllocMedia(key, sizeof(RenderModel), R_MEDIA_MODEL);

    mod->media.Register = format->Register;
    mod->media.Free = format->Free;

    mod->type = format->type;

    mod->bounds = Box3_Null();

    void *buf = NULL;

    if (Fs_Load(path, &buf) == -1) {
      Com_Warn("Failed to read %s\n", path);
      Mem_Free(mod);
      return NULL;
    }

    const bool loaded = format->Load(mod, buf);

    Fs_Free(buf);

    if (!loaded) {
      Mem_Free(mod);
      return NULL;
    }

    mod->radius = Box3_Radius(mod->bounds);

    R_RegisterMedia((RenderMedia *) mod);
  }

  return mod;
}

/**
 * @brief Returns the currently loaded world model (BSP).
 */
RenderModel *R_WorldModel(void) {
  return renderModels.world;
}

/**
 * @brief Initializes the model facilities.
 */
void R_InitModels(void) {

  memset(&renderModels, 0, sizeof(renderModels));

  R_InitMd3Normals();

  R_InitMeshPipeline();
}

/**
 * @brief Shuts down the model facilities.
 */
void R_ShutdownModels(void) {

  memset(&renderModels, 0, sizeof(renderModels));

  R_ShutdownMeshPipeline();
}
