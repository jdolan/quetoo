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
 * or a corpse's info names; its models, its parts and its engine's sound, loaded as an entity that is
 * it may first be seen, or as the respawn menu previews it; and its crew, the pilot model seated in
 * each of its seats.
 */

/**
 * @brief An aircraft's media, as loaded for this level.
 */
typedef struct {
  /**
   * @brief Whether the aircraft's media is loaded.
   */
  bool loaded;

  /**
   * @brief The airframe, in its own model space, which is drawn at its pose.
   */
  const RenderModel *model;

  /**
   * @brief Each propeller's blades, which spin about its hub, and what turns with them but its blades:
   * its boss or spinner, and a rotary engine. It turns as the blades do, but is drawn whole, because
   * it does not blur as they do.
   */
  const RenderModel *propellers[MAX_AIRCRAFT_PROPELLERS];
  const RenderModel *hubs[MAX_AIRCRAFT_PROPELLERS];

  /**
   * @brief The control surfaces, as its model's `aircraft.json` has them, and their models.
   */
  CGameParts parts;
  const RenderModel *partModels[CG_MAX_PARTS];
} CGameAircraftMedia;

/**
 * @brief Each aircraft's media, by its index in the roster.
 */
static CGameAircraftMedia aircraftMedia[MAX_AIRCRAFT];

/**
 * @brief The field of a client's or a corpse's info that names the aircraft, after the common ones:
 * the team, the name, the skin, the shirt, the pants, the helmet, the effect hue and the standing box.
 */
#define CG_INFO_AIRCRAFT 8

/**
 * @brief The fields of a client's info that a corpse's has as none: the team, as `TEAM_NONE`, and the
 * effect hue, as -1. The client game resolves both by client number, never through a corpse.
 */
#define CG_INFO_TEAM 0
#define CG_INFO_HUE 6

/**
 * @brief Copies the aircraft that a client's or a corpse's info names, which the server publishes as
 * `<aircraft>/<livery>`, or nothing, for a spectator.
 */
static void Cg_InfoAircraftName(const char *info, char *aircraft, size_t size) {

  // the info's fields are separated by backslashes
  for (int32_t i = 0; i < CG_INFO_AIRCRAFT && info; i++) {
    info = strchr(info, '\\');
    info = info ? info + 1 : NULL;
  }

  *aircraft = '\0';
  if (info) {
    Str_Copy(aircraft, info, size);

    char *end = Str_FindChar(aircraft, '\\');
    if (end) {
      *end = '\0';
    }
  }
}

/**
 * @return The aircraft a client's or a corpse's info names, by its name, or -1 if it names none.
 */
static int32_t Cg_InfoAircraft(const char *info) {

  char name[MAX_QPATH];
  Cg_InfoAircraftName(info, name, sizeof(name));

  char *slash = Str_FindChar(name, '/');
  if (slash) {
    *slash = '\0';
  }

  // a spectator's info names no aircraft
  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (!Str_CaseCompare(name, Pm_Aircraft(i)->name)) {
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
 * asks for them. A livery that has no file takes no slot: `failedLiveries` remembers it.
 */
static CGameLivery liveries[CG_MAX_LIVERIES];
static int32_t numLiveries;

/**
 * @brief The liveries whose files could not be read, the newest of this many, so that a name that has
 * no file is not sought again each frame, and yet cannot fill the table of those that are loaded: a
 * client's info is another pilot's word.
 */
#define CG_MAX_FAILED_LIVERIES 16

static struct {
  int32_t aircraft;
  char name[CG_MAX_LIVERY_NAME];
} failedLiveries[CG_MAX_FAILED_LIVERIES];
static int32_t numFailedLiveries;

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
 * read is the default, with a warning, once.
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

  for (int32_t i = 0; i < Mini(numFailedLiveries, CG_MAX_FAILED_LIVERIES); i++) {
    if (failedLiveries[i].aircraft == index && !Str_CaseCompare(failedLiveries[i].name, name)) {
      return NULL;
    }
  }

  if (numLiveries == CG_MAX_LIVERIES) {
    return NULL;
  }

  CGameLivery *livery = &liveries[numLiveries];

  livery->aircraft = index;
  Str_Copy(livery->name, name, sizeof(livery->name));

  const char *path = va("models/aircraft/%s/%s.skin", Pm_AircraftModel(Pm_Aircraft(index)), name);
  if (!Cg_LoadModelSkin(path, &livery->skin)) {
    Cg_Warn("Failed to load livery %s\n", path);

    const int32_t slot = numFailedLiveries++ % CG_MAX_FAILED_LIVERIES;
    failedLiveries[slot].aircraft = index;
    Str_Copy(failedLiveries[slot].name, name, sizeof(failedLiveries[slot].name));

    return NULL;
  }

  numLiveries++;
  return &livery->skin;
}

/**
 * @return The livery an info names, loaded, as the aircraft's `<aircraft>/<livery>`, or `NULL` for its
 * default.
 */
static const CGameModelSkin *Cg_InfoLivery(const char *info) {

  const int32_t index = Cg_InfoAircraft(info);
  if (index < 0) {
    return NULL;
  }

  char aircraft[MAX_QPATH];
  Cg_InfoAircraftName(info, aircraft, sizeof(aircraft));

  const char *slash = Str_FindChar(aircraft, '/');
  return slash ? Cg_LoadLivery(index, slash + 1) : NULL;
}

/**
 * @return The player's client number, as their frames give it, or -1 before the level's first. A
 * spectator's is their own, not the pilot's they follow.
 */
static int32_t Cg_OwnClient(void) {
  return cgi.client->frame.valid ? cgi.client->frame.ps.client : -1;
}

/**
 * @return True if the corpse's info is the one the player's corpses wear: their client info, but for
 * the team and the effect hue, which a corpse's has as none. A wreck of theirs from before their info
 * last changed wears another, and is as anyone's.
 */
static bool Cg_IsOwnCorpseInfo(const char *info) {

  const int32_t own = Cg_OwnClient();
  if (own < 0) {
    return false;
  }

  const char *client = cgi.ConfigString(CS_CLIENTS + own);

  for (int32_t i = 0; ; i++) {
    const size_t a = strcspn(client, "\\");
    const size_t b = strcspn(info, "\\");

    if (i != CG_INFO_TEAM && i != CG_INFO_HUE && (a != b || strncmp(client, info, a))) {
      return false;
    }

    client += a;
    info += b;

    if (*client == '\0' || *info == '\0') {
      return *client == *info;
    }

    client++;
    info++;
  }
}

/**
 * @return True if the info, a client's or a corpse's by its configuration string, is drawn in the
 * livery that it names, which is then loaded: every one, but with `cg_forceLiveries`, only the
 * player's own and their wreck's. The rest are drawn in their aircraft's default, and their liveries
 * are never loaded. An info that is neither client's nor corpse's, as -1, is another's.
 */
static bool Cg_InfoShowsLivery(int32_t index, const char *info) {

  if (!cg_forceLiveries->integer) {
    return true;
  }

  if (index >= CS_CORPSES && index < CS_CORPSES + MAX_CORPSES) {
    return Cg_IsOwnCorpseInfo(info);
  }

  const int32_t own = Cg_OwnClient();

  return own >= 0 && index == CS_CLIENTS + own;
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
 * @brief The player's client number and `cg_forceLiveries`, as what the clients' and the corpses' info
 * name was last resolved: all of it is resolved again as either changes, so that the cvar takes effect
 * at once.
 */
static struct {
  int32_t ownClient;
  bool forceLiveries;
} resolvedFor;

/**
 * @brief Forgets what the clients' and the corpses' info name, which is resolved again as it is next
 * asked for.
 */
static void Cg_UnresolveClientAircraft(void) {

  memset(clientAircraft, 0, sizeof(clientAircraft));
  memset(corpseAircraft, 0, sizeof(corpseAircraft));
}

/**
 * @brief Resolves what the info names, a client's or a corpse's by its configuration string.
 */
static void Cg_ResolveClientAircraft(CGameClientAircraft *resolved, const CGameClientInfo *ci, int32_t index) {

  resolved->aircraft = Cg_InfoAircraft(ci->info);
  resolved->livery = Cg_InfoShowsLivery(index, ci->info) ? Cg_InfoLivery(ci->info) : NULL;

  char *name = MVC_StripColorEscapes(ci->name);
  Str_Copy(resolved->name, name, sizeof(resolved->name));
  free(name);

  resolved->resolved = true;
}

/**
 * @return What the entity's info names, resolved as it is first asked for after the info changes, or
 * the level's media do, or the player's client number or `cg_forceLiveries`. An entity that is
 * neither client nor corpse has no slot, and is resolved each time.
 */
static const CGameClientAircraft *Cg_ClientAircraft(const ClientEntity *ent) {

  static CGameClientAircraft other;

  const int32_t ownClient = Cg_OwnClient();
  const bool forceLiveries = cg_forceLiveries->integer;

  if (ownClient != resolvedFor.ownClient || forceLiveries != resolvedFor.forceLiveries) {
    resolvedFor.ownClient = ownClient;
    resolvedFor.forceLiveries = forceLiveries;

    Cg_UnresolveClientAircraft();
  }

  const CGameClientInfo *ci = Cg_ClientInfo(ent);

  CGameClientAircraft *resolved = &other;
  int32_t index = -1;

  if (ci >= cgameState.clients && ci < cgameState.clients + MAX_CLIENTS) {
    resolved = &clientAircraft[ci - cgameState.clients];
    index = CS_CLIENTS + (int32_t) (ci - cgameState.clients);
  } else if (ci >= cgameState.corpses && ci < cgameState.corpses + MAX_CORPSES) {
    resolved = &corpseAircraft[ci - cgameState.corpses];
    index = CS_CORPSES + (int32_t) (ci - cgameState.corpses);
  } else {
    resolved->resolved = false;
  }

  if (!resolved->resolved) {
    Cg_ResolveClientAircraft(resolved, ci, index);
  }

  return resolved;
}

/**
 * @see cg_aces.h
 */
void Cg_ClientInfoChanged(int32_t index) {

  if (index >= CS_CLIENTS && index < CS_CLIENTS + MAX_CLIENTS) {
    clientAircraft[index - CS_CLIENTS].resolved = false;

    // which wreck is the player's own is by their info
    if (index == CS_CLIENTS + Cg_OwnClient()) {
      for (int32_t i = 0; i < MAX_CORPSES; i++) {
        corpseAircraft[i].resolved = false;
      }
    }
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
 * @return The team whose aircraft the pilot may fly: the one they fly for, or else, as they spectate or
 * choose one, the one their `team` setting names; outside team play, none.
 */
static int32_t Cg_PilotTeam(void) {

  const PlayerState *ps = &cgi.client->frame.ps;

  if (!ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE] && ps->client < MAX_CLIENTS) {
    const CGameTeamInfo *team = cgameState.clients[ps->client].team;
    if (team) {
      return team->id;
    }
  }

  const char *name = cgi.GetCvar("team")->string;

  for (int32_t i = 0; i < cgameState.numTeams; i++) {
    if (!Str_ColorCompare(cgameState.teams[i].name, name)) {
      return cgameState.teams[i].id;
    }
  }

  return TEAM_NONE;
}

/**
 * @return The aircraft that the `aircraft` setting names, as `<aircraft>/<livery>`, or -1, and its
 * livery, or the default.
 */
static int32_t Cg_SettingAircraft(char *livery, size_t size) {

  char name[MAX_QPATH];
  Str_Copy(name, cg_aircraft->string, sizeof(name));

  name[strcspn(name, " ")] = '\0';

  Str_Copy(livery, CG_LIVERY_DEFAULT, size);

  char *slash = Str_FindChar(name, '/');
  if (slash) {
    *slash++ = '\0';
    if (*slash) {
      Str_Copy(livery, slash, size);
    }
  }

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (!Str_CaseCompare(name, Pm_Aircraft(i)->name)) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief Sets the `aircraft` setting to the aircraft in the livery, and tells the pilot so. The server
 * swaps them into it at once, where cheats allow it, or else as they next spawn.
 */
static void Cg_SetAircraft(int32_t index, const char *livery) {

  const PMoveAircraft *a = Pm_Aircraft(index);

  cgi.SetCvarString(cg_aircraft->name, va("%s/%s", a->name, livery));

  cgi.Print("%s, %s livery\n", a->title, livery);
}

/**
 * @brief Orders aircraft, by their indices, by their titles, as the respawn menu offers them.
 */
static int Cg_StepAircraft_comparator(const void *a, const void *b) {
  return Str_Compare(Pm_Aircraft(*(const int32_t *) a)->title, Pm_Aircraft(*(const int32_t *) b)->title);
}

/**
 * @brief Steps the `aircraft` setting through the aircraft that the pilot's team flew, by their titles,
 * in its default livery, from the one it names, and around.
 */
static void Cg_StepAircraft(int32_t step) {

  const int32_t team = Cg_PilotTeam();

  int32_t offered[MAX_AIRCRAFT], count = 0;
  for (int32_t i = 0; i < Pm_NumAircraft() && i < MAX_AIRCRAFT; i++) {
    if (Pm_AircraftAllowed(i, team)) {
      offered[count++] = i;
    }
  }

  if (!count) {
    return;
  }

  qsort(offered, count, sizeof(offered[0]), Cg_StepAircraft_comparator);

  char livery[MAX_QPATH];
  const int32_t current = Cg_SettingAircraft(livery, sizeof(livery));

  int32_t at = step > 0 ? count - 1 : 0;
  for (int32_t i = 0; i < count; i++) {
    if (offered[i] == current) {
      at = i;
      break;
    }
  }

  Cg_SetAircraft(offered[(at + step + count) % count], CG_LIVERY_DEFAULT);
}

/**
 * @brief Steps the `aircraft` setting through the liveries of the aircraft it names, its default first
 * and then the rest by name, and around: or, naming none, of the aircraft flown.
 */
static void Cg_StepLivery(int32_t step) {

  char livery[MAX_QPATH];
  int32_t index = Cg_SettingAircraft(livery, sizeof(livery));

  if (index < 0) {
    if (!Cg_IsFlying()) {
      cgi.Print("Choose an aircraft first\n");
      return;
    }
    index = cgi.client->frame.ps.stats[STAT_AIRCRAFT];
  }

  char names[MAX_AIRCRAFT_LIVERIES][MAX_QPATH];
  const int32_t count = Cg_EnumerateLiveries(index, names, MAX_AIRCRAFT_LIVERIES);

  if (!count) {
    return;
  }

  int32_t at = step > 0 ? count - 1 : 0;
  for (int32_t i = 0; i < count; i++) {
    if (!Str_CaseCompare(names[i], livery)) {
      at = i;
      break;
    }
  }

  Cg_SetAircraft(index, names[(at + step + count) % count]);
}

/**
 * @see cg_aces.h
 */
void Cg_NextAircraft_f(void) {
  Cg_StepAircraft(1);
}

/**
 * @see cg_aces.h
 */
void Cg_PrevAircraft_f(void) {
  Cg_StepAircraft(-1);
}

/**
 * @see cg_aces.h
 */
void Cg_NextLivery_f(void) {
  Cg_StepLivery(1);
}

/**
 * @see cg_aces.h
 */
void Cg_PrevLivery_f(void) {
  Cg_StepLivery(-1);
}

/**
 * @brief Loads the aircraft's media, unless it is loaded: its model, its control surfaces, its
 * propellers and its engine's sounds. An aircraft is loaded as an entity that is it may first be
 * seen, as a client's or a corpse's info names it, rather than every one as the level loads.
 */
static void Cg_LoadAircraft(int32_t i) {

  if (i < 0 || i >= Pm_NumAircraft() || aircraftMedia[i].loaded) {
    return;
  }

  aircraftMedia[i].loaded = true;

  const char *name = Pm_Aircraft(i)->name;
  const char *directory = Pm_AircraftModel(Pm_Aircraft(i));

  aircraftMedia[i].model = cgi.LoadModel(va("models/aircraft/%s/%s.obj", directory, directory));
  if (!aircraftMedia[i].model) {
    Cg_Warn("Failed to load aircraft %s\n", name);
  } else if (Vec3_Equal(aircraftMedia[i].model->mesh->eye, Vec3_Zero())) {
    Cg_Warn("Aircraft %s has no eye in its model.cfg, so its cockpit is its middle\n", name);
  }

  // its control surfaces, which are drawn apart from it, if its data has them
  memset(&aircraftMedia[i].parts, 0, sizeof(aircraftMedia[i].parts));
  memset(aircraftMedia[i].partModels, 0, sizeof(aircraftMedia[i].partModels));

  // its parts are its model's, in the aircraft.json of its model's directory
  const PMoveFiles files = {
    .LoadFile = cgi.LoadFile,
    .FreeFile = cgi.FreeFile,
    .EnumerateFiles = cgi.EnumerateFiles,
    .Warn = cgi.Warn,
  };

  PMoveReader reader = { 0 };
  Dictionary *root = Pm_ReadFile(&reader, &files, va("models/aircraft/%s/aircraft.json", directory));
  if (root && Cg_ReadParts(&reader, root, &aircraftMedia[i].parts)) {
    for (int32_t j = 0; j < aircraftMedia[i].parts.numParts; j++) {
      const CGamePart *part = &aircraftMedia[i].parts.parts[j];
      if (*part->model) {
        aircraftMedia[i].partModels[j] = cgi.LoadModel(va("models/aircraft/%s/%s", directory, part->model));
        if (!aircraftMedia[i].partModels[j]) {
          Cg_Warn("Failed to load %s's %s\n", name, part->model);
        }
      }
    }
  } else {
    Cg_Warn("%s\n", reader.error);
    memset(&aircraftMedia[i].parts, 0, sizeof(aircraftMedia[i].parts));
  }
  release(root);

  for (int32_t j = 0; j < Pm_Aircraft(i)->numPropellers; j++) {
    const char *model = Pm_Aircraft(i)->propellers[j].model;
    aircraftMedia[i].propellers[j] = cgi.LoadModel(va("models/aircraft/%s/%s.obj", directory, model));
    if (!aircraftMedia[i].propellers[j]) {
      Cg_Warn("Failed to load %s's %s\n", name, model);
    }

    // a propeller with nothing but blades has no hub
    const char *hub = va("models/aircraft/%s/%s-hub.obj", directory, model);
    aircraftMedia[i].hubs[j] = cgi.LoadFile(hub, NULL) == -1 ? NULL : cgi.LoadModel(hub);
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

  return aircraftMedia[index].model;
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

  Box3 bounds = aircraftMedia[index].model->bounds;

  const CGameParts *parts = &aircraftMedia[index].parts;
  for (int32_t i = 0; i < parts->numParts; i++) {
    if (aircraftMedia[index].partModels[i]) {
      bounds = Box3_Union(bounds, aircraftMedia[index].partModels[i]->bounds);
    }
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  for (int32_t i = 0; i < a->numPropellers; i++) {
    if (aircraftMedia[index].propellers[i]) {
      bounds = Box3_Union(bounds, Box3_Translate(aircraftMedia[index].propellers[i]->bounds, a->propellers[i].hub));
    }
  }

  return bounds;
}

/**
 * @brief The client info that an aircraft's crew wear, its observers and gunners, whom no player
 * flies: the module's default pilot, loaded with the level's media.
 */
static CGameClientInfo crewInfo;

/**
 * @see cg_aces.h
 */
void Cg_LoadCrew(void) {

  memset(&crewInfo, 0, sizeof(crewInfo));

  Cg_LoadClient(&crewInfo, "-1\\crew\\" CG_DEFAULT_MODEL "/" CG_DEFAULT_SKIN "\\default\\default\\default\\-1");
}

/**
 * @brief An aircraft's crewman, but its pilot: the sequences his torso and his legs run, which the client
 * game chooses, as the server sends none for him.
 */
typedef struct {
  ClientEntityAnimation torso, legs;

  /**
   * @brief The bearing he faces, in degrees left of the nose, and when it was last turned, in client
   * time: a standing crewman turns whole, a seated one at the waist.
   */
  float yaw;
  uint32_t turned;

  /**
   * @brief How far he looks up, in degrees, or down, if negative: his head's, alone.
   */
  float pitch;
} CGameCrewman;

/**
 * @brief The crew of each entity's aircraft, by seat, and those of the respawn menu's preview, whose
 * pilot's sequences are the client game's too.
 */
static CGameCrewman crewmen[MAX_ENTITIES][MAX_AIRCRAFT_SEATS];
static CGameCrewman previewCrew[MAX_AIRCRAFT_SEATS];

/**
 * @brief When each mount of each entity's aircraft last fired, in client time, and its bearing and
 * elevation then, in degrees left of the nose and above the aircraft's horizon.
 */
static uint32_t mountFired[MAX_ENTITIES][MAX_AIRCRAFT_MOUNTS];
static float mountBearing[MAX_ENTITIES][MAX_AIRCRAFT_MOUNTS];
static float mountElevation[MAX_ENTITIES][MAX_AIRCRAFT_MOUNTS];

/**
 * @brief How long after a mount fires its gunner's shoulders shake with its recoil, in milliseconds.
 */
#define CG_CREW_RECOIL 200

/**
 * @brief How long after a mount fires its gunner faces the way it fired, in milliseconds, before he
 * turns back to the nose.
 */
#define CG_CREW_AIM 4000

/**
 * @brief How fast a gunner turns, and looks up or down, to an enemy or the way his gun fires, and back,
 * in degrees a second: half a turn in half a second, well within the 0.9 s that the quickest gunner
 * takes to open fire on an enemy come into his arcs (`Pm_GunnerReaction`).
 */
#define CG_CREW_TURN 360.f

/**
 * @brief How far a gunner looks up or down, in degrees, with his head alone.
 */
#define CG_CREW_NOD 40.f

/**
 * @brief How far a seated gunner twists at the waist, either way, in degrees.
 */
#define CG_CREW_TWIST 100.f

/**
 * @brief How far a standing gunner is from the way he turns to, in degrees, that he steps about.
 */
#define CG_CREW_STEP 10.f

/**
 * @brief How far, in metres, a gunner watches an enemy aircraft that his gun bears on: twice his range,
 * so that he has it in his eye long before he may fire on it.
 */
#define CG_CREW_WATCH (2.f * PM_GUNNER_RANGE)

/**
 * @brief How far beyond his gun's arcs of bearing, in degrees, a gunner watches an enemy that it does not
 * bear on, at any elevation: one under his tail, or dead astern, that he will fire on as it comes into
 * his arcs, and so faces already.
 */
#define CG_CREW_GLANCE 30.f

/**
 * @return The index of the enemy, of those at their positions in the aircraft's space, whom the gunner
 * at the mount watches, within `CG_CREW_WATCH`, or -1: the nearest his gun bears on, or else the nearest
 * within `CG_CREW_GLANCE` of its arcs of bearing, at any elevation.
 */
static int32_t Cg_CrewWatch(const PMoveAircraft *a, int32_t mount, const Vec3 *enemies, int32_t count) {

  const int32_t bears = Pm_MountChoose(a, mount, enemies, count, CG_CREW_WATCH);
  if (bears != -1) {
    return bears;
  }

  const PMoveMount *m = &a->mounts[mount];

  int32_t best = -1;
  float nearest = CG_CREW_WATCH;

  for (int32_t i = 0; i < count; i++) {
    const Vec3 offset = Vec3_Subtract(enemies[i], m->gun);
    const float distance = Vec3_Length(offset);
    if (distance < PM_GUNNER_RANGE_MIN || distance > nearest) {
      continue;
    }

    const float bearing = Degrees(atan2f(fabsf(offset.y), offset.x));
    if (bearing >= m->bearingMin - CG_CREW_GLANCE && bearing <= m->bearingMax + CG_CREW_GLANCE) {
      best = i;
      nearest = distance;
    }
  }

  return best;
}

/**
 * @brief The aircraft in flight in the frame, which gunners watch, gathered once a frame.
 */
static struct {
  int32_t frameNum;
  const ClientEntity *aircraft[MAX_CLIENTS];
  int32_t count;
} flying = { .frameNum = -1 };

/**
 * @return The number of the aircraft's enemies in flight in the frame, each at its position in the
 * aircraft's space, forward, to the left and up, as a mount takes it. In a game without teams, every
 * other aircraft is an enemy.
 */
static int32_t Cg_CrewEnemies(const ClientEntity *ent, const RenderEntity *aircraft, Vec3 *positions) {

  const int32_t frameNum = cgi.client->frame.frameNum;

  if (flying.frameNum != frameNum) {
    flying.frameNum = frameNum;
    flying.count = 0;

    for (int32_t i = 1; i < MAX_ENTITIES && flying.count < MAX_CLIENTS; i++) {
      const ClientEntity *other = &cgi.client->entities[i];
      if (other->frameNum == frameNum && other->current.model1 == MODEL_CLIENT &&
          (other->current.effects & EF_CLIENT) && !(other->current.effects & EF_CORPSE)) {
        flying.aircraft[flying.count++] = other;
      }
    }
  }

  const CGameTeamInfo *team = Cg_ClientInfo(ent)->team;

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);

  int32_t count = 0;
  for (int32_t i = 0; i < flying.count; i++) {
    const ClientEntity *other = flying.aircraft[i];
    if (other == ent) {
      continue;
    }

    if (cgameState.numTeams) {
      const CGameTeamInfo *theirs = Cg_ClientInfo(other)->team;
      if (!team || !theirs || team == theirs) {
        continue;
      }
    }

    const Vec3 offset = Vec3_Subtract(other->origin, aircraft->origin);
    positions[count++] = MakeVec3(Vec3_Dot(offset, forward), -Vec3_Dot(offset, right), Vec3_Dot(offset, up));
  }

  return count;
}

/**
 * @brief Sets the sequence, if it is not already playing, from its start; an idle loop from a point
 * of its own, so that a crew do not breathe in step.
 */
static void Cg_SetCrewAnimation(ClientEntityAnimation *a, EntityAnimation animation, uint32_t phase) {

  if (a->animation == animation && a->time) {
    return;
  }

  a->animation = animation;
  a->time = cgi.client->unclampedTime;
  if (animation == ANIM_TORSO_STAND1 || animation == ANIM_TORSO_STAND2 ||
      animation == ANIM_LEGS_IDLE || animation == ANIM_LEGS_IDLECR) {
    a->time -= phase % 4000;
  }
  a->frame = a->oldFrame = -1;
  a->lerp = a->fraction = 0.f;
  a->reverse = false;
}

/**
 * @brief How far a gunner's seat may be from the muzzle of the gun he works, in metres: each is within
 * some 0.7 m of his, where a crewman who works none, as a Caproni's second pilot, is farther.
 */
#define CG_CREW_REACH 1.f

/**
 * @return The mount that the crewman at the seat works, the first whose muzzle is within his reach
 * and nearer his seat than any other of the crew's, or -1 if none is, or the seat is the pilot's.
 */
static int32_t Cg_SeatMount(const PMoveAircraft *a, int32_t seat) {

  if (seat == 0) {
    return -1;
  }

  for (int32_t m = 0; m < a->numMounts; m++) {
    int32_t nearest = -1;
    float best = CG_CREW_REACH * CG_CREW_REACH;
    for (int32_t i = 1; i < a->numSeats; i++) {
      const float d = Vec3_DistanceSquared(a->seats[i].origin, a->mounts[m].gun);
      if (d < best) {
        best = d;
        nearest = i;
      }
    }
    if (nearest == seat) {
      return m;
    }
  }

  return -1;
}

/**
 * @brief Chooses the sequences of the crewman at the seat: dead in a wreck, slumped in his seat, or
 * fallen where he stood; else at his gun, which shakes him as it fires, or at ease. A gunner turns,
 * stepping about if he stands, and looks up or down, to face the way his gun fires as it fires; else
 * the enemy he watches (`Cg_CrewWatch`), of those at their positions in the aircraft's space; else the
 * way it last fired, a while; and else the nose.
 */
static void Cg_AnimateCrewman(CGameCrewman *c, const PMoveAircraft *a, int32_t seat, bool wreck, const uint32_t *fired,
                              const float *bearing, const float *elevation, const Vec3 *enemies, int32_t numEnemies,
                              uint32_t phase) {

  const bool standing = a->seats[seat].stance == PM_STANCE_STANDING;

  if (wreck) {
    const EntityAnimation death = standing ? ANIM_BOTH_DEATH3 : (seat & 1) ? ANIM_BOTH_DEATH2 : ANIM_BOTH_DEATH1;
    if (c->torso.animation != death && c->torso.animation != death + 1) {
      Cg_SetCrewAnimation(&c->torso, death, 0);
      Cg_SetCrewAnimation(&c->legs, death, 0);
    }
    return;
  }

  const int32_t mount = Cg_SeatMount(a, seat);
  const uint32_t since = (mount != -1 && fired && fired[mount]) ? cgi.client->unclampedTime - fired[mount] : UINT32_MAX;

  EntityAnimation torso = mount == -1 ? ANIM_TORSO_STAND1 : ANIM_TORSO_STAND2;
  if (since < CG_CREW_RECOIL) {
    torso = ANIM_TORSO_ATTACK2;
  }

  const int32_t watched = (mount == -1 || since < CG_CREW_RECOIL) ? -1 : Cg_CrewWatch(a, mount, enemies, numEnemies);

  float target = 0.f, look = 0.f;
  if (since < CG_CREW_RECOIL) {
    target = bearing[mount];
    look = elevation[mount];
  } else if (watched != -1) {
    const Vec3 offset = Vec3_Subtract(enemies[watched], a->mounts[mount].gun);
    target = Degrees(atan2f(offset.y, offset.x));
    look = Degrees(atan2f(offset.z, sqrtf(offset.x * offset.x + offset.y * offset.y)));
  } else if (since < CG_CREW_AIM) {
    target = bearing[mount];
    look = elevation[mount];
  }

  if (!standing) {
    target = Clampf(target, -CG_CREW_TWIST, CG_CREW_TWIST);
  }
  look = Clampf(look, -CG_CREW_NOD, CG_CREW_NOD);

  const float seconds = Minf((cgi.client->unclampedTime - c->turned) / 1000.f, .1f);
  c->turned = cgi.client->unclampedTime;

  float delta = target - c->yaw;
  delta -= 360.f * floorf((delta + 180.f) / 360.f);

  const float step = CG_CREW_TURN * seconds;
  c->yaw += Clampf(delta, -step, step);
  c->yaw -= 360.f * floorf((c->yaw + 180.f) / 360.f);
  c->pitch += Clampf(look - c->pitch, -step, step);

  // standing, he steps about as he turns
  EntityAnimation legs = ANIM_LEGS_IDLECR;
  if (standing) {
    legs = fabsf(delta) > CG_CREW_STEP ? ANIM_LEGS_TURN : ANIM_LEGS_IDLE;
  }

  Cg_SetCrewAnimation(&c->torso, torso, phase);
  Cg_SetCrewAnimation(&c->legs, legs, phase * 7);
}

/**
 * @brief Adds the pilot model, as the client info dresses it, at the seat of the aircraft, in its pose:
 * its legs at the seat, its torso on their `tag_torso`, and its head on the torso's `tag_head`, each
 * at the frames of its sequence, the torso's or the legs'. He faces `yaw` degrees left of the nose:
 * standing, the whole of him, about the seat; seated, his torso, about its tag. His head looks `pitch`
 * degrees up, about its tag. A model without sequences, or a crewman with none given, is drawn whole at
 * its first frame, facing the nose. A pilot has no tints yet.
 */
static void Cg_AddSeated(RenderView *view, const RenderEntity *aircraft, const PMoveSeat *seat, const CGameClientInfo *ci,
                         ClientEntityAnimation *torsoAnimation, ClientEntityAnimation *legsAnimation, float yaw,
                         float pitch) {

  if (!IS_MESH_MODEL(ci->head) || !IS_MESH_MODEL(ci->torso) || !IS_MESH_MODEL(ci->legs)) {
    return;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);

  RenderEntity legs = *aircraft;

  legs.origin = Vec3_Fmaf(aircraft->origin, seat->origin.x, forward);
  legs.origin = Vec3_Fmaf(legs.origin, -seat->origin.y, right);
  legs.origin = Vec3_Fmaf(legs.origin, seat->origin.z, up);

  const bool turn = yaw != 0.f && torsoAnimation && legsAnimation && ci->torso->mesh->numAnimations;
  if (turn && seat->stance == PM_STANCE_STANDING) {
    const float c = cosf(Radians(yaw)), s = sinf(Radians(yaw));
    const Vec3 f = Vec3_Add(Vec3_Scale(forward, c), Vec3_Scale(right, -s));
    const Vec3 r = Vec3_Add(Vec3_Scale(right, c), Vec3_Scale(forward, s));
    legs.angles = Vec3_EulerVectors(f, r, up);
  }

  legs.frame = legs.oldFrame = 0;
  legs.lerp = 1.f;
  legs.backLerp = 0.f;
  legs.hasSkins = true;
  memset(legs.tints, 0, sizeof(legs.tints));

  RenderEntity torso = legs, head = legs;

  legs.model = ci->legs;
  legs.bounds = ci->legs->bounds;
  memcpy(legs.skins, ci->legsSkins, sizeof(legs.skins));

  torso.model = ci->torso;
  torso.bounds = ci->torso->bounds;
  memcpy(torso.skins, ci->torsoSkins, sizeof(torso.skins));

  head.model = ci->head;
  head.bounds = ci->head->bounds;
  memcpy(head.skins, ci->headSkins, sizeof(head.skins));

  if (!ci->torso->mesh->numAnimations || !torsoAnimation || !legsAnimation) {
    cgi.AddEntity(view, &legs);
    cgi.AddEntity(view, &torso);
    cgi.AddEntity(view, &head);
    return;
  }

  Cg_Animate(ci->torso, torsoAnimation, &torso);
  Cg_Animate(ci->torso, legsAnimation, &legs);

  const RenderEntity *legsEntity = cgi.AddEntity(view, &legs);
  if (!legsEntity) {
    return;
  }

  torso.parent = legsEntity;
  torso.tag = "tag_torso";
  torso.origin = Vec3_Zero();
  torso.angles = Vec3_Zero();
  if (turn && seat->stance == PM_STANCE_SEATED) {
    torso.angles.y = yaw;
  }

  const RenderEntity *torsoEntity = cgi.AddEntity(view, &torso);
  if (!torsoEntity) {
    return;
  }

  head.parent = torsoEntity;
  head.tag = "tag_head";
  head.origin = Vec3_Zero();
  head.angles = Vec3_Zero();

  // a pitch, as a view's, is positive down
  head.angles.x = -pitch;

  cgi.AddEntity(view, &head);
}

/**
 * @brief The player as the respawn menu previews them, seated in the aircraft they choose, as their
 * `skin` dresses them; and the skin they were resolved for, which they are resolved again as it
 * changes, or as the level's media do.
 */
static CGameClientInfo previewInfo;
static char previewSkin[MAX_QPATH];

/**
 * @return The player as the respawn menu previews them.
 */
static const CGameClientInfo *Cg_PreviewPilot(void) {

  if (Str_Compare(previewSkin, cg_skin->string)) {
    Str_Copy(previewSkin, cg_skin->string, sizeof(previewSkin));

    memset(&previewInfo, 0, sizeof(previewInfo));
    Cg_LoadClient(&previewInfo, va("-1\\pilot\\%s\\default\\default\\default\\-1", previewSkin));
  }

  return &previewInfo;
}

/**
 * @see cg_aces.h
 */
void Cg_CrewFired(const ClientEntity *ent, int32_t mount, const Vec3 velocity) {

  if (mount < 0 || mount >= MAX_AIRCRAFT_MOUNTS) {
    return;
  }

  const int32_t number = ent->current.number;
  mountFired[number][mount] = cgi.client->unclampedTime;

  // the bullet's velocity is nearly all the gun's: the aircraft's own adds a few degrees at most
  Vec3 forward, right, up;
  Vec3_Vectors(ent->angles, &forward, &right, &up);

  const float ahead = Vec3_Dot(velocity, forward), left = -Vec3_Dot(velocity, right);
  mountBearing[number][mount] = Degrees(atan2f(left, ahead));
  mountElevation[number][mount] = Degrees(atan2f(Vec3_Dot(velocity, up), sqrtf(ahead * ahead + left * left)));
}

/**
 * @see cg_aces.h
 */
void Cg_AddCrew(RenderView *view, int32_t index, const RenderEntity *aircraft, const CGameClientInfo *pilot, bool cockpit,
                ClientEntity *ent) {

  const PMoveAircraft *a = Pm_Aircraft(index);

  const int32_t number = ent ? ent->current.number : 0;
  CGameCrewman *crew = ent ? crewmen[number] : previewCrew;
  const bool wreck = ent && (ent->current.effects & EF_CORPSE);

  Vec3 enemies[MAX_CLIENTS];
  const int32_t numEnemies = (ent && !wreck && a->numMounts) ? Cg_CrewEnemies(ent, aircraft, enemies) : 0;

  for (int32_t i = 0; i < a->numSeats; i++) {
    CGameCrewman *c = &crew[i];
    const uint32_t phase = (uint32_t) (number * 977 + i * 613);

    if (i == 0) {
      if (pilot && !cockpit) {
        if (ent) {
          // the pilot's sequences are the server's, as any player's
          Cg_AddSeated(view, aircraft, &a->seats[i], pilot, &ent->animation1, &ent->animation2, 0.f, 0.f);
        } else {
          Cg_SetCrewAnimation(&c->torso, ANIM_TORSO_STAND1, phase);
          Cg_SetCrewAnimation(&c->legs, ANIM_LEGS_IDLECR, phase);
          Cg_AddSeated(view, aircraft, &a->seats[i], pilot, &c->torso, &c->legs, 0.f, 0.f);
        }
      }
    } else {
      Cg_AnimateCrewman(c, a, i, wreck, ent ? mountFired[number] : NULL, mountBearing[number], mountElevation[number],
                        enemies, numEnemies, phase);
      Cg_AddSeated(view, aircraft, &a->seats[i], &crewInfo, &c->torso, &c->legs, wreck ? 0.f : c->yaw,
                   wreck ? 0.f : c->pitch);
    }
  }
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
    .model = aircraftMedia[index].model,
    .origin = origin,
    .angles = angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
  };

  Cg_ApplyModelSkin(livery, &e);

  cgi.AddEntity(view, &e);

  // its pilot is the player, as their skin dresses them, and the rest of its crew the default pilot
  Cg_AddCrew(view, index, &e, Cg_PreviewPilot(), false, NULL);

  const CGameParts *parts = &aircraftMedia[index].parts;
  const float deflections[CG_NUM_DEFLECTIONS] = { 0.f };

  for (int32_t i = 0; i < parts->numParts; i++) {
    if (!aircraftMedia[index].partModels[i]) {
      continue;
    }

    RenderEntity part = e;
    part.model = aircraftMedia[index].partModels[i];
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

    if (aircraftMedia[index].propellers[i]) {
      p.model = aircraftMedia[index].propellers[i];
      Cg_ApplyModelSkin(livery, &p);
      cgi.AddEntity(view, &p);
    }

    if (aircraftMedia[index].hubs[i]) {
      p.model = aircraftMedia[index].hubs[i];
      Cg_ApplyModelSkin(livery, &p);
      cgi.AddEntity(view, &p);
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_LoadAircraftByInfo(int32_t index) {

  const char *info = cgi.ConfigString(index);

  if (*info) {
    Cg_LoadAircraft(Cg_InfoAircraft(info));

    if (Cg_InfoShowsLivery(index, info)) {
      Cg_InfoLivery(info);
    }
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

  bool loaded[MAX_AIRCRAFT] = { false };
  Pm_LoadAircraft(names, count, &files, loaded);

  // the roster keeps the server's indices by standing the first aircraft in for one that did not load
  for (int32_t i = 0; i < count; i++) {
    if (!loaded[i]) {
      Cg_Warn("Aircraft %s did not load, and is flown as another\n", names[i]);
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_ClearAircraft(void) {

  memset(aircraftMedia, 0, sizeof(aircraftMedia));
  memset(liveries, 0, sizeof(liveries));
  numLiveries = 0;
  memset(failedLiveries, 0, sizeof(failedLiveries));
  numFailedLiveries = 0;

  // what the clients' info named is resolved anew, against the new roster and liveries
  Cg_UnresolveClientAircraft();

  // and the respawn menu's pilot, whose media were the last level's
  memset(&previewInfo, 0, sizeof(previewInfo));
  *previewSkin = '\0';
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_AircraftModel(int32_t index) {
  return aircraftMedia[index].model;
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_PropellerModel(int32_t index, int32_t propeller) {
  return aircraftMedia[index].propellers[propeller];
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_PropellerHubModel(int32_t index, int32_t propeller) {
  return aircraftMedia[index].hubs[propeller];
}

/**
 * @see cg_aces.h
 */
const CGameParts *Cg_AircraftParts(int32_t index) {
  return &aircraftMedia[index].parts;
}

/**
 * @see cg_aces.h
 */
const RenderModel *const *Cg_PartModels(int32_t index) {
  return aircraftMedia[index].partModels;
}
