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

#include "cg_aces.h"

/**
 * @file
 * @brief Each aircraft's media and identity: the roster; the aircraft, and the livery, that a client's
 * or a corpse's info names; and its models, its parts and its engine's sound, loaded as an entity that
 * is it may first be seen, or as the respawn menu previews it.
 */

/**
 * @brief The aircraft that may be drawn.
 */

/**
 * @brief Each aircraft's airframe and propeller, which spins about its hub.
 */
static const RenderModel *aircraftModels[MAX_AIRCRAFT];
static const RenderModel *propellerModels[MAX_AIRCRAFT][MAX_AIRCRAFT_PROPELLERS];

/**
 * @brief Each aircraft's pilot, and the rest of its crew, its observers and gunners, if it has any,
 * seated in it in its own model space, which is drawn at its pose.
 */
static const RenderModel *pilotModels[MAX_AIRCRAFT];
static const RenderModel *crewModels[MAX_AIRCRAFT];

/**
 * @brief What turns with each propeller but its blades: its boss or spinner, and a rotary engine.
 * It turns as the blades do, but is drawn whole, because it does not blur as they do.
 */
static const RenderModel *propellerHubModels[MAX_AIRCRAFT][MAX_AIRCRAFT_PROPELLERS];

/**
 * @brief Each aircraft's control surfaces, as its model's `aircraft.json` has them, and their models.
 */
static CGameParts aircraftParts[MAX_AIRCRAFT];
static const RenderModel *partModels[MAX_AIRCRAFT][CG_MAX_PARTS];

/**
 * @brief Whether each aircraft's media is loaded for this level.
 */
static bool aircraftLoaded[MAX_AIRCRAFT];

/**
 * @brief Copies the skin that a client's or a corpse's info holds, which the server publishes as
 * `<aircraft>/<livery>`, or nothing, for a spectator.
 */
static void Cg_InfoSkin(const char *info, char *skin, size_t size) {

  // the info is the team, the name and the model/skin, separated by backslashes
  for (int32_t i = 0; i < 2 && info; i++) {
    info = strchr(info, '\\');
    info = info ? info + 1 : NULL;
  }

  *skin = '\0';
  if (info) {
    Str_Copy(skin, info, size);

    char *end = Str_FindChar(skin, '\\');
    if (end) {
      *end = '\0';
    }
  }
}

/**
 * @return The aircraft a client's or a corpse's info names, by its model, or -1 if it names none.
 */
static int32_t Cg_InfoAircraft(const char *info) {

  char model[MAX_QPATH];
  Cg_InfoSkin(info, model, sizeof(model));

  char *slash = Str_FindChar(model, '/');
  if (slash) {
    *slash = '\0';
  }

  // a spectator's info names no aircraft
  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (!Str_CaseCompare(model, Pm_Aircraft(i)->name)) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief The livery that is the aircraft as modelled, which every aircraft has, and which needs no
 * file. Any other livery is a `<livery>.skin` file in the aircraft's directory, in the format of a
 * model skin (see `Cg_LoadModelSkin`): the aircraft's materials, and what each is in the livery.
 */
#define CG_LIVERY_DEFAULT "default"

/**
 * @brief The most liveries that are loaded for a level, of all aircraft, and the most characters in
 * a livery's name.
 */
#define CG_MAX_LIVERIES 64
#define CG_MAX_LIVERY_NAME 32

/**
 * @brief A livery of an aircraft that is loaded: its materials, which are the level's media.
 */
typedef struct {
  int32_t aircraft;
  char name[CG_MAX_LIVERY_NAME];
  CGameModelSkin skin;
} CGameLivery;

/**
 * @brief The liveries loaded for this level, which are loaded as a client or the respawn menu first
 * asks for them. A livery that has no file is kept, with nothing in it, so that it is not sought
 * again each frame.
 */
static CGameLivery liveries[CG_MAX_LIVERIES];
static int32_t numLiveries;

/**
 * @return True if the name may be a livery's: a short word of letters, digits, hyphens and
 * underscores. A client's info is another pilot's word, and the name becomes a path.
 */
static bool Cg_IsLiveryName(const char *name) {

  const size_t length = strlen(name);
  if (!length || length >= CG_MAX_LIVERY_NAME) {
    return false;
  }

  for (size_t i = 0; i < length; i++) {
    if (!isalnum((unsigned char) name[i]) && name[i] != '-' && name[i] != '_') {
      return false;
    }
  }

  return true;
}

/**
 * @brief Loads the aircraft's livery, unless it is loaded.
 * @return The livery's materials, or `NULL` for the default, which is the aircraft as modelled, as it
 * is for a name that is no livery's, or one that cannot be kept. A livery whose file cannot be
 * read is the default, with a warning.
 */
static const CGameModelSkin *Cg_LoadLivery(int32_t index, const char *name) {

  if (index < 0 || index >= Pm_NumAircraft() || !Cg_IsLiveryName(name) || !Str_CaseCompare(name, CG_LIVERY_DEFAULT)) {
    return NULL;
  }

  for (int32_t i = 0; i < numLiveries; i++) {
    if (liveries[i].aircraft == index && !Str_CaseCompare(liveries[i].name, name)) {
      return &liveries[i].skin;
    }
  }

  if (numLiveries == CG_MAX_LIVERIES) {
    return NULL;
  }

  CGameLivery *livery = &liveries[numLiveries++];

  livery->aircraft = index;
  Str_Copy(livery->name, name, sizeof(livery->name));

  const char *path = va("models/aircraft/%s/%s.skin", Pm_AircraftModel(Pm_Aircraft(index)), name);
  if (!Cg_LoadModelSkin(path, &livery->skin)) {
    Cg_Warn("Failed to load livery %s\n", path);
  }

  return &livery->skin;
}

/**
 * @return The livery an info's skin names, loaded, as the aircraft's `<aircraft>/<livery>`, or `NULL`
 * for its default.
 */
static const CGameModelSkin *Cg_InfoLivery(const char *info) {

  const int32_t index = Cg_InfoAircraft(info);
  if (index < 0) {
    return NULL;
  }

  char skin[MAX_QPATH];
  Cg_InfoSkin(info, skin, sizeof(skin));

  const char *slash = Str_FindChar(skin, '/');
  return slash ? Cg_LoadLivery(index, slash + 1) : NULL;
}

/**
 * @brief What a client's or a corpse's info names, resolved as the info changes rather than as each
 * entity is drawn: the aircraft, its livery, and the pilot's name without its color escapes.
 */
typedef struct {
  bool resolved;
  int32_t aircraft;
  const CGameModelSkin *livery;
  char name[MAX_INFO_STRING_VALUE];
} CGameClientAircraft;

static CGameClientAircraft clientAircraft[MAX_CLIENTS];
static CGameClientAircraft corpseAircraft[MAX_CORPSES];

/**
 * @brief Resolves what the info names.
 */
static void Cg_ResolveClientAircraft(CGameClientAircraft *resolved, const CGameClientInfo *ci) {

  resolved->aircraft = Cg_InfoAircraft(ci->info);
  resolved->livery = Cg_InfoLivery(ci->info);

  char *name = MVC_StripColorEscapes(ci->name);
  Str_Copy(resolved->name, name, sizeof(resolved->name));
  free(name);

  resolved->resolved = true;
}

/**
 * @return What the entity's info names, resolved as it is first asked for after the info changes, or
 * the level's media do. An entity that is neither client nor corpse has no slot, and is resolved each
 * time.
 */
static const CGameClientAircraft *Cg_ClientAircraft(const ClientEntity *ent) {

  static CGameClientAircraft other;

  const CGameClientInfo *ci = Cg_ClientInfo(ent);

  CGameClientAircraft *resolved = &other;
  if (ci >= cgameState.clients && ci < cgameState.clients + MAX_CLIENTS) {
    resolved = &clientAircraft[ci - cgameState.clients];
  } else if (ci >= cgameState.corpses && ci < cgameState.corpses + MAX_CORPSES) {
    resolved = &corpseAircraft[ci - cgameState.corpses];
  } else {
    resolved->resolved = false;
  }

  if (!resolved->resolved) {
    Cg_ResolveClientAircraft(resolved, ci);
  }

  return resolved;
}

/**
 * @see cg_aces.h
 */
void Cg_ClientInfoChanged(int32_t index) {

  if (index >= CS_CLIENTS && index < CS_CLIENTS + MAX_CLIENTS) {
    clientAircraft[index - CS_CLIENTS].resolved = false;
  } else if (index >= CS_CORPSES && index < CS_CORPSES + MAX_CORPSES) {
    corpseAircraft[index - CS_CORPSES].resolved = false;
  }
}

/**
 * @see cg_aces.h
 */
int32_t Cg_AircraftIndex(const ClientEntity *ent) {
  return Cg_ClientAircraft(ent)->aircraft;
}

/**
 * @see cg_aces.h
 */
const CGameModelSkin *Cg_AircraftLivery(const ClientEntity *ent) {
  return Cg_ClientAircraft(ent)->livery;
}

/**
 * @see cg_aces.h
 */
const char *Cg_AircraftPilotName(const ClientEntity *ent) {
  return Cg_ClientAircraft(ent)->name;
}

/**
 * @brief The names that `Cg_EnumerateLiveries` has found.
 */
typedef struct {
  char (*names)[MAX_QPATH];
  int32_t count, max;
} CGameLiveryNames;

/**
 * @brief `FsEnumerator` for `Cg_EnumerateLiveries`, which adds each `.skin` file's name.
 */
static void Cg_EnumerateLiveries_add(const char *path, void *data) {

  CGameLiveryNames *found = data;

  char name[MAX_QPATH];
  StripExtension(Basename(path), name, sizeof(name));

  // the default is the aircraft as modelled, and is first of all; a file by its name is not another
  if (!Cg_IsLiveryName(name) || !Str_CaseCompare(name, CG_LIVERY_DEFAULT) || found->count == found->max) {
    return;
  }

  Str_Copy(found->names[found->count++], name, MAX_QPATH);
}

/**
 * @brief Orders names, as `Cg_EnumerateLiveries` offers them.
 */
static int Cg_EnumerateLiveries_comparator(const void *a, const void *b) {
  return Str_Compare(a, b);
}

/**
 * @see cg_aces.h
 */
int32_t Cg_EnumerateLiveries(int32_t index, char (*names)[MAX_QPATH], int32_t max) {

  if (index < 0 || index >= Pm_NumAircraft() || max < 1) {
    return 0;
  }

  Str_Copy(names[0], CG_LIVERY_DEFAULT, MAX_QPATH);

  CGameLiveryNames found = { .names = names + 1, .max = max - 1 };

  cgi.EnumerateFiles(va("models/aircraft/%s/*.skin", Pm_AircraftModel(Pm_Aircraft(index))), Cg_EnumerateLiveries_add, &found);

  qsort(names + 1, found.count, MAX_QPATH, Cg_EnumerateLiveries_comparator);

  return found.count + 1;
}

/**
 * @brief Loads the aircraft's media, unless it is loaded: its model, its pilot, its control surfaces,
 * its propellers and its engine's sounds. An aircraft is loaded as an entity that is it may first be
 * seen, as a client's or a corpse's info names it, rather than every one as the level loads.
 */
static void Cg_LoadAircraft(int32_t i) {

  if (i < 0 || i >= Pm_NumAircraft() || aircraftLoaded[i]) {
    return;
  }

  aircraftLoaded[i] = true;

  const char *name = Pm_Aircraft(i)->name;
  const char *directory = Pm_AircraftModel(Pm_Aircraft(i));

  aircraftModels[i] = cgi.LoadModel(va("models/aircraft/%s/%s.obj", directory, directory));
  if (!aircraftModels[i]) {
    Cg_Warn("Failed to load aircraft %s\n", name);
  } else if (Vec3_Equal(aircraftModels[i]->mesh->eye, Vec3_Zero())) {
    Cg_Warn("Aircraft %s has no eye in its model.cfg, so its cockpit is its middle\n", name);
  }

  pilotModels[i] = cgi.LoadModel(va("models/aircraft/%s/pilot.obj", directory));
  if (!pilotModels[i]) {
    Cg_Warn("Failed to load %s's pilot\n", name);
  }

  // the rest of its crew, an aircraft of more than one seat's, which is not one alone
  const char *crew = va("models/aircraft/%s/crew.obj", directory);
  crewModels[i] = cgi.LoadFile(crew, NULL) == -1 ? NULL : cgi.LoadModel(crew);

  // its control surfaces, which are drawn apart from it, if its data has them
  memset(&aircraftParts[i], 0, sizeof(aircraftParts[i]));
  memset(partModels[i], 0, sizeof(partModels[i]));

  // its parts are its model's, in the aircraft.json of its model's directory
  const PMoveFiles files = {
    .LoadFile = cgi.LoadFile,
    .FreeFile = cgi.FreeFile,
    .EnumerateFiles = cgi.EnumerateFiles,
    .Warn = cgi.Warn,
  };

  PMoveReader reader = { 0 };
  Dictionary *root = Pm_ReadFile(&reader, &files, va("models/aircraft/%s/aircraft.json", directory));
  if (root && Cg_ReadParts(&reader, root, &aircraftParts[i])) {
    for (int32_t j = 0; j < aircraftParts[i].numParts; j++) {
      const CGamePart *part = &aircraftParts[i].parts[j];
      if (*part->model) {
        partModels[i][j] = cgi.LoadModel(va("models/aircraft/%s/%s", directory, part->model));
        if (!partModels[i][j]) {
          Cg_Warn("Failed to load %s's %s\n", name, part->model);
        }
      }
    }
  } else {
    Cg_Warn("%s\n", reader.error);
    memset(&aircraftParts[i], 0, sizeof(aircraftParts[i]));
  }
  release(root);

  for (int32_t j = 0; j < Pm_Aircraft(i)->numPropellers; j++) {
    const char *model = Pm_Aircraft(i)->propellers[j].model;
    propellerModels[i][j] = cgi.LoadModel(va("models/aircraft/%s/%s.obj", directory, model));
    if (!propellerModels[i][j]) {
      Cg_Warn("Failed to load %s's %s\n", name, model);
    }

    // a propeller with nothing but blades has no hub
    const char *hub = va("models/aircraft/%s/%s-hub.obj", directory, model);
    propellerHubModels[i][j] = cgi.LoadFile(hub, NULL) == -1 ? NULL : cgi.LoadModel(hub);
  }

  // its engine's sound, if its engine has one: a rotary's layers, or an inline engine's loops
  Cg_LoadEngineSound(i);
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_LoadAircraftModel(int32_t index) {

  if (index < 0 || index >= Pm_NumAircraft()) {
    return NULL;
  }

  Cg_LoadAircraft(index);

  return aircraftModels[index];
}

/**
 * @see cg_aces.h
 * @remarks The airframe is only its fuselage now that its wings and tail are parts of their own, as
 * its control surfaces and wheels are, so the preview frames all of them. A part keeps the
 * airframe's space; a propeller's is its hub's.
 */
Box3 Cg_AircraftPreviewBounds(int32_t index) {

  if (!Cg_LoadAircraftModel(index)) {
    return Box3_Zero();
  }

  Box3 bounds = aircraftModels[index]->bounds;

  const CGameParts *parts = &aircraftParts[index];
  for (int32_t i = 0; i < parts->numParts; i++) {
    if (partModels[index][i]) {
      bounds = Box3_Union(bounds, partModels[index][i]->bounds);
    }
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  for (int32_t i = 0; i < a->numPropellers; i++) {
    if (propellerModels[index][i]) {
      bounds = Box3_Union(bounds, Box3_Translate(propellerModels[index][i]->bounds, a->propellers[i].hub));
    }
  }

  return bounds;
}

/**
 * @see cg_aces.h
 */
void Cg_AddAircraftPreview(RenderView *view, int32_t index, const char *liveryName, const Vec3 origin, const Vec3 angles, float propeller) {

  if (!Cg_LoadAircraftModel(index)) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  const CGameModelSkin *livery = Cg_LoadLivery(index, liveryName);

  RenderEntity e = {
    .model = aircraftModels[index],
    .origin = origin,
    .angles = angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
  };

  Cg_ApplyModelSkin(livery, &e);

  cgi.AddEntity(view, &e);

  const RenderModel *crews[] = { pilotModels[index], crewModels[index] };
  for (size_t i = 0; i < lengthof(crews); i++) {
    if (crews[i]) {
      RenderEntity crew = e;
      crew.model = crews[i];
      Cg_ApplyModelSkin(NULL, &crew);
      cgi.AddEntity(view, &crew);
    }
  }

  const CGameParts *parts = &aircraftParts[index];
  const float deflections[CG_NUM_DEFLECTIONS] = { 0.f };

  for (int32_t i = 0; i < parts->numParts; i++) {
    if (!partModels[index][i]) {
      continue;
    }

    RenderEntity part = e;
    part.model = partModels[index][i];
    Cg_ApplyModelSkin(livery, &part);
    Cg_PartPose(parts, i, deflections, NULL, origin, angles, &part.origin, &part.angles);

    cgi.AddEntity(view, &part);
  }

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *blades = &a->propellers[i];

    RenderEntity p = e;
    p.origin = Vec3_Fmaf(origin, blades->hub.x, forward);
    p.origin = Vec3_Fmaf(p.origin, -blades->hub.y, right);
    p.origin = Vec3_Fmaf(p.origin, blades->hub.z, up);
    p.angles.z += blades->spin * propeller;

    if (propellerModels[index][i]) {
      p.model = propellerModels[index][i];
      Cg_ApplyModelSkin(livery, &p);
      cgi.AddEntity(view, &p);
    }

    if (propellerHubModels[index][i]) {
      p.model = propellerHubModels[index][i];
      Cg_ApplyModelSkin(livery, &p);
      cgi.AddEntity(view, &p);
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_LoadAircraftByInfo(const char *info) {

  if (*info) {
    Cg_LoadAircraft(Cg_InfoAircraft(info));
    Cg_InfoLivery(info);
  }
}

/**
 * @see cg_aces.h
 */
void Cg_LoadRoster(void) {

  const PMoveFiles files = {
    .LoadFile = cgi.LoadFile,
    .FreeFile = cgi.FreeFile,
    .EnumerateFiles = cgi.EnumerateFiles,
    .Warn = cgi.Warn,
  };

  static char found[MAX_AIRCRAFT][MAX_QPATH];
  const char *names[MAX_AIRCRAFT];
  int32_t count = 0;

  for (int32_t i = 0; i < MAX_AIRCRAFT; i++) {
    const char *name = cgi.ConfigString(CS_AIRCRAFT + i);
    if (*name == '\0') {
      break;
    }
    names[count++] = name;
  }

  if (count == 0) {
    count = Pm_EnumerateAircraft(&files, found);
    for (int32_t i = 0; i < count; i++) {
      names[i] = found[i];
    }
  }

  Pm_LoadAircraft(names, count, &files, NULL);
}

/**
 * @see cg_aces.h
 */
void Cg_ClearAircraft(void) {

  memset(aircraftLoaded, 0, sizeof(aircraftLoaded));
  memset(liveries, 0, sizeof(liveries));
  numLiveries = 0;

  // what the clients' info named is resolved anew, against the new roster and liveries
  memset(clientAircraft, 0, sizeof(clientAircraft));
  memset(corpseAircraft, 0, sizeof(corpseAircraft));
  memset(aircraftModels, 0, sizeof(aircraftModels));
  memset(pilotModels, 0, sizeof(pilotModels));
  memset(crewModels, 0, sizeof(crewModels));
  memset(propellerModels, 0, sizeof(propellerModels));
  memset(propellerHubModels, 0, sizeof(propellerHubModels));
  memset(aircraftParts, 0, sizeof(aircraftParts));
  memset(partModels, 0, sizeof(partModels));
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_AircraftModel(int32_t index) {
  return aircraftModels[index];
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_PilotModel(int32_t index) {
  return pilotModels[index];
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_CrewModel(int32_t index) {
  return crewModels[index];
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_PropellerModel(int32_t index, int32_t propeller) {
  return propellerModels[index][propeller];
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_PropellerHubModel(int32_t index, int32_t propeller) {
  return propellerHubModels[index][propeller];
}

/**
 * @see cg_aces.h
 */
const CGameParts *Cg_AircraftParts(int32_t index) {
  return &aircraftParts[index];
}

/**
 * @see cg_aces.h
 */
const RenderModel *const *Cg_PartModels(int32_t index) {
  return partModels[index];
}
