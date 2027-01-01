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

#include <Objectively/HashTable.h>

#include "cl_local.h"

/**
 * @brief HashTable enumerate callback for manifest entry validation/download.
 */
static void Cl_CheckManifestEntry_(const HashTable *table, ident key, ident val, ident data) {
  (void) table;
  const ManifestEntry *entry = (const ManifestEntry *) val;
  if (Fs_Exists(entry->path)) {
    if (!Manifest_CheckEntry(entry)) {

      // the manifest is our own file, so this only says our copy disagrees with
      // what our copy claims. The bsp is proven against the server's hash in
      // Cl_UpdatePrediction, which is the only comparison that can be
      // authoritative, so nothing here needs to be fatal
      Com_Warn("%s differs from %s (expected %s)\n", entry->path,
               cl.configStrings[CS_MANIFEST], entry->hash);
    }
  } else {
    Cl_CheckOrDownloadFile(entry->path);
  }
}

/**
 * @brief Entry point for file downloads, or "precache" from server. Attempt to
 * download the .pk3 archive, then the .mf manifest and all assets it references.
 * Once all precache checks are completed, we load media and ask the server to
 * begin sending us frames.
 */
void Cl_RequestNextDownload(void) {

  if (cls.state < CL_CONNECTED) {
    return;
  }

  // check pk3 archive (may contain everything including manifest and bsp)
  if (cl.precacheCheck == CS_PK3) {
    cl.precacheCheck = CS_MANIFEST;

    if (*cl.configStrings[CS_PK3] != '\0') {
      Cl_CheckOrDownloadFile(cl.configStrings[CS_PK3]);
    }
  }

  // download the manifest and all assets it references (including the bsp)
  if (cl.precacheCheck == CS_MANIFEST) {
    cl.precacheCheck++;

    if (*cl.configStrings[CS_MANIFEST] != '\0') {
      Cl_CheckOrDownloadFile(cl.configStrings[CS_MANIFEST]);

      HashTable *manifest = Manifest_Read(cl.configStrings[CS_MANIFEST]);
      if (!manifest) {
        Com_Error(ERROR_DROP, "Failed to read %s\n", cl.configStrings[CS_MANIFEST]);
      }

      $(manifest, enumerate, Cl_CheckManifestEntry_, NULL);

      Manifest_Free(manifest);
    }

    // the scenario, whose entities we overlay on the map's, as the server does
    char path[MAX_QPATH];
    if (Cm_ScenarioPath(cl.configStrings[CS_BSP], cl.configStrings[CS_SCENARIO], path, sizeof(path))) {

      // one that we have, but that is not the server's, is downloaded again: operators improve their scenarios
      // as they run, and a player should not be turned away for having the last version
      const char *expected = cl.configStrings[CS_SCENARIO_HASH];

      char hash[MAX_QPATH];
      const bool stale = *expected && Fs_Exists(path) && Manifest_HashFile(path, hash, sizeof(hash)) &&
        Str_Compare(hash, expected);

      Cl_DownloadFile(path, stale);
    }
  }

  Cl_LoadMedia();

  Net_WriteByte(&cls.netChan.message, CL_CMD_STRING);
  Net_WriteString(&cls.netChan.message, va("begin %i\n", cls.server.spawnCount));
}


/**
 * @brief `Fs_Enumerate` function for `Cl_Mapshots`.
 */
static void Cl_Mapshots_enumerate(const char *path, void *data) {
  List *list = (List *) data;

  const size_t len = Str_Length(path);
  if ((len >= 4 && !Str_Compare(path + len - 4, ".jpg")) ||
      (len >= 4 && !Str_Compare(path + len - 4, ".png"))) {
    $(list, append, Str_Duplicate(path));
  }
}

/**
 * @return A List of known mapshots for the given map.
 */
List *Cl_Mapshots(const char *mapname, const char *scenario) {

  char map[MAX_QPATH];
  StripExtension(mapname, map, sizeof(map));

  List *list = $(alloc(List), init);
  list->destroy = free;
  Fs_Enumerate(va("mapshots/%s/*", Basename(map)), Cl_Mapshots_enumerate, (void *) list);

  // a scenario's own mapshots, which are named for it, else the map's
  if (scenario && *scenario) {
    List *named = $(alloc(List), init);
    named->destroy = free;

    const size_t length = Str_Length(scenario);

    for (const ListNode *node = list->head; node; node = node->next) {
      if (!Str_CompareN(Basename(node->element), scenario, length)) {
        $(named, append, Str_Duplicate(node->element));
      }
    }

    if (named->count) {
      release(list);
      return named;
    }

    release(named);
  }

  return list;
}

/**
 * @brief Update the loading progress, handle events and update the screen.
 * This should be called periodically while loading media.
 * @param percent The percent. Positive values for absolute, negative for relative increment.
 */
void Cl_LoadingProgress(int32_t percent, const char *status) {

  if (percent < 0) {
    cls.loading.percent -= percent;
    cls.loading.percent = Mini(Maxi(0, cls.loading.percent), 99);
  } else {
    cls.loading.percent = percent;
  }

  cls.loading.status = status;

  Cl_HandleEvents();

  Cl_SendCommands();

  cls.cgame->UpdateLoading(cls.loading);

  R_BeginFrame();

  Cl_UpdateScreen();

  R_EndFrame();

  // keep time, and also do not timeout
  quetoo.ticks = cls.netChan.lastReceived = (uint32_t) SDL_GetTicks();
}

/**
 * @brief Loads the BSP and inline models listed in the current config strings.
 */
static void Cl_LoadModels(void) {

  Cl_LoadingProgress(0, cl.configStrings[CS_BSP]);

  if (R_LoadModel(cl.configStrings[CS_BSP]) == NULL) {
    Com_Error(ERROR_DROP, "Failed to load %s\n", cl.configStrings[CS_BSP]);
  }

  for (int32_t i = 0; i < MAX_MODELS; i++) {

    const char *str = cl.configStrings[CS_MODELS + i];
    if (*str == 0) {
      break;
    }

    Cl_LoadingProgress(-1, str);

    cl.models[i] = R_LoadModel(str);

    if (cl.models[i] == NULL && *str == '*') {
      Com_Error(ERROR_DROP, "Failed to load inline model %s\n", str);
    }
  }
}

/**
 * @brief Loads all sound samples listed in the current config strings.
 */
static void Cl_LoadSounds(void) {

  Cl_LoadingProgress(-1, "sounds");

  for (int32_t i = 0; i < MAX_SOUNDS; i++) {

    const char *str = cl.configStrings[CS_SOUNDS + i];
    if (*str == 0) {
      break;
    }

    cl.sounds[i] = S_LoadSample(str, ASSET_CONTEXT_SOUNDS);
  }

  for (int32_t i = 0; i < Cm_Bsp()->numMaterials; i++) {
    const MaterialFootsteps *footsteps = &Cm_Bsp()->materials[i]->footsteps;

    const Asset *sample = footsteps->samples;
    for (int32_t j = 0; j < footsteps->numSamples; j++, sample++) {
      S_LoadSample(sample->name, ASSET_CONTEXT_NONE);
    }
  }
}

/**
 * @brief Loads all music tracks listed in the current config strings.
 */
static void Cl_LoadMusics(void) {

  Cl_LoadingProgress(-1, "music");

  SoundMusic *const current = S_CurrentMusic();

  S_ClearPlaylist();

  for (int32_t i = 0; i < MAX_MUSICS; i++) {

    const char *str = cl.configStrings[CS_MUSICS + i];
    if (*str == 0) {
      break;
    }

    cl.musics[i] = S_LoadMusic(str);
  }

  if (!S_PlaylistContains(current)) {
    S_NextTrack_f();
  }
}

/**
 * @brief Load all game media through the relevant subsystems.
 */
#include <sys/resource.h>
void Cl_LoadMedia(void) {
  const uint64_t t0 = SDL_GetTicksNS();

  if (cls.state != CL_ACTIVE) {
    Cl_AnalyticsMap();
  }

  cls.cgame->FreeMedia();

  cls.state = CL_LOADING;

  List *mapshots = Cl_Mapshots(cl.configStrings[CS_BSP], cl.configStrings[CS_SCENARIO]);
  const size_t len = mapshots->count;

  if (len > 0) {
    const ListNode *node = mapshots->head;
    const size_t pick = (size_t) rand() % len;
    for (size_t i = 0; i < pick; i++) {
      node = node->next;
    }
    strcpy(cls.loading.mapshot, (const char *) node->element);
  } else {
    cls.loading.mapshot[0] = '\0';
  }

  release(mapshots);

  Cl_UpdatePrediction();

  // the variant the level's textures load in, a season's, say: asked before any of them loads,
  // the world's in Cl_LoadModels among them
  R_SetMaterialVariant(cls.cgame->MaterialVariant());

  R_BeginLoading();

  Cl_LoadModels();

  S_Stop();

  S_BeginLoading();

  Cl_LoadSounds();

  Cl_LoadMusics();

  cls.cgame->LoadMedia();

  Cl_LoadingProgress(100, "ready");

  R_EndLoading();

  S_EndLoading();
  struct rusage ru;
  getrusage(RUSAGE_SELF, &ru);
  Com_Print("TIMING %s %.0f ms, peak %.0f MB\n", cl.configStrings[CS_BSP], (SDL_GetTicksNS() - t0) / 1e6, ru.ru_maxrss / 1e6);

  Ui_UpdateBindings();
}

/**
 * @brief Loads all media again for the game in progress, which a renderer or sound restart has dropped.
 * @details The game goes on from the frame that the client holds. It can't wait for another to become active, as a
 * new connection does, because a paused server sends none.
 */
void Cl_ReloadMedia(void) {

  Cl_LoadMedia();

  cls.state = CL_ACTIVE;

  Cl_SetKeyDest(KEY_GAME);
}
