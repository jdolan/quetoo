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
#include "InstrumentView.h"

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

  /**
   * @brief Each mount's gun and its post, which are drawn in its gunner's hands, if its airframe does not
   * hold them.
   */
  const RenderModel *weapons[MAX_AIRCRAFT_MOUNTS];
  const RenderModel *posts[MAX_AIRCRAFT_MOUNTS];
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

  // a file that overrides another's is found as well as it, in each directory that holds one
  for (int32_t i = 0; i < found->count; i++) {
    if (!Str_Compare(found->names[i], name)) {
      return;
    }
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
 * @see cg_aces.h
 */
bool Cg_ImperialUnits(void) {

  if (cg_units->integer != CG_UNITS_AIRCRAFT) {
    return cg_units->integer == CG_UNITS_IMPERIAL;
  }

  const PlayerState *ps = &cgi.client->frame.ps;

  char livery[MAX_QPATH];
  const int32_t index = Cg_HasInstruments(ps) ? ps->stats[STAT_AIRCRAFT] : Cg_SettingAircraft(livery, sizeof(livery));

  if (index < 0 || index >= Pm_NumAircraft()) {
    return false;
  }

  const PMoveNation nation = Pm_Aircraft(index)->nation;
  return nation == PM_NATION_BRITAIN || nation == PM_NATION_USA;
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
 * @see cg_aces.h
 */
PMoveFiles Cg_PMoveFiles(void) {

  return (PMoveFiles) {
    .LoadFile = cgi.LoadFile,
    .FreeFile = cgi.FreeFile,
    .EnumerateFiles = cgi.EnumerateFiles,
    .Warn = cgi.Warn,
  };
}

/**
 * @see cg_aces.h
 */
bool Cg_LoadPartModels(PMoveReader *reader, const Dictionary *root, const char *directory, CGameParts *parts,
                       const RenderModel *models[CG_MAX_PARTS]) {

  // the caller's directory may be a va() string, which a part's model path, made by va() in the loop, goes round to
  // and overwrites by the eighth part, so that it is a copy of its own that the loop reads
  char base[MAX_QPATH];
  Str_Copy(base, directory, sizeof(base));

  memset(parts, 0, sizeof(*parts));
  memset(models, 0, sizeof(models[0]) * CG_MAX_PARTS);

  if (!root || !Cg_ReadParts(reader, root, parts)) {
    memset(parts, 0, sizeof(*parts));
    return false;
  }

  for (int32_t i = 0; i < parts->numParts; i++) {
    const CGamePart *part = &parts->parts[i];

    if (*part->model) {
      models[i] = cgi.LoadModel(va("%s/%s", base, part->model));
      if (!models[i]) {
        Cg_Warn("Failed to load the %s of %s\n", part->name, base);
      }
    }
  }

  return true;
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
  const PMoveFiles files = Cg_PMoveFiles();

  PMoveReader reader = { 0 };
  Dictionary *root = Pm_ReadFile(&reader, &files, va("models/aircraft/%s/aircraft.json", directory));
  if (!Cg_LoadPartModels(&reader, root, va("models/aircraft/%s", directory), &aircraftMedia[i].parts,
                         aircraftMedia[i].partModels)) {
    Cg_Warn("%s\n", reader.error);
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

  // its gunners' guns, which the client game draws in their hands
  memset(aircraftMedia[i].weapons, 0, sizeof(aircraftMedia[i].weapons));
  memset(aircraftMedia[i].posts, 0, sizeof(aircraftMedia[i].posts));

  for (int32_t j = 0; j < Pm_Aircraft(i)->numMounts; j++) {
    const PMoveMount *m = &Pm_Aircraft(i)->mounts[j];
    if (*m->weapon) {
      aircraftMedia[i].weapons[j] = cgi.LoadModel(va("models/aircraft/%s/%s", directory, m->weapon));
      if (!aircraftMedia[i].weapons[j]) {
        Cg_Warn("Failed to load %s's %s\n", name, m->weapon);
      }
    }
    if (*m->post) {
      aircraftMedia[i].posts[j] = cgi.LoadModel(va("models/aircraft/%s/%s", directory, m->post));
      if (!aircraftMedia[i].posts[j]) {
        Cg_Warn("Failed to load %s's %s\n", name, m->post);
      }
    }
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

  Cg_LoadClient(&crewInfo, "-1\\crew\\" DEFAULT_PLAYER_MODEL "/" DEFAULT_PLAYER_SKIN "\\default\\default\\default\\-1");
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

  /**
   * @brief How far his gun points up, in degrees, or down, if negative.
   */
  float elevation;

  /**
   * @brief How far his gun, let go, has swung on its post, in degrees left of the way he faces.
   */
  float swing;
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
 * @brief How far a gunner looks up or down, in degrees, with his head alone.
 */
#define CG_CREW_NOD 40.f

/**
 * @brief How far a standing gunner is from the way he turns to, in degrees, that he steps about.
 */
#define CG_CREW_STEP 10.f

/**
 * @brief How fast a gun that its gunner lets go falls to where it hangs, in degrees a second.
 */
#define CG_GUN_FALL 90.f

/**
 * @brief How far a pilot turns their head to either side, and their shoulders with it beyond that, in
 * degrees; and how fast they turn to look, in degrees a second.
 */
#define CG_PILOT_HEAD 70.f
#define CG_PILOT_TWIST 60.f
#define CG_PILOT_GLANCE 240.f

/**
 * @brief How near dead astern a pilot looks, in degrees, that they keep to the shoulder they look over.
 */
#define CG_PILOT_ASTERN 30.f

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
 * @brief Looks the crewman's head up or down toward `look`, in degrees, at most `rate` degrees a second,
 * for the time since he was last turned.
 * @return That time, in seconds, which his bearing turns by.
 */
static float Cg_CrewmanTurn(CGameCrewman *c, float look, float rate) {

  const float seconds = Minf((cgi.client->unclampedTime - c->turned) / 1000.f, .1f);
  c->turned = cgi.client->unclampedTime;

  const float step = rate * seconds;
  c->pitch += Clampf(look - c->pitch, -step, step);

  return seconds;
}

/**
 * @brief Chooses the sequences of the crewman at the seat: dead, in a wreck or killed in flight, slumped
 * in his seat, or fallen where he stood; else at his gun, which shakes him as it fires, or at ease. A gunner turns,
 * stepping about if he stands, and looks up or down, to face the way his gun fires as it fires; else
 * the enemy he watches (`Pm_GunnerWatch`), of those at their positions in the aircraft's space; else the
 * way it last fired, a while; and else the nose. He turns as the server turns him, which he must to
 * fire (`G_GunnerTurn`), at `PM_GUNNER_TURN`, as far as his twist allows if he sits.
 */
static void Cg_AnimateCrewman(CGameCrewman *c, const PMoveAircraft *a, int32_t seat, bool wreck, const uint32_t *fired,
                              const float *bearing, const float *elevation, const Vec3 *enemies, int32_t numEnemies,
                              uint32_t phase) {

  const bool standing = a->seats[seat].stance == PM_STANCE_STANDING;

  const int32_t mount = Pm_SeatMount(a, seat);
  const bool armed = mount != -1 && *a->mounts[mount].weapon;

  // at rest he faces the nose, or with a gun in his hands, the way it is stowed, so that it points clear
  // of his own aircraft: the server's gunner turns from the nose, farther, so this one faces his target
  // before it fires. First seen, dead or alive, he is at rest.
  const float rest = armed ? Pm_GunnerRest(a, mount) : 0.f;
  if (!c->turned) {
    c->yaw = rest;
  }

  if (wreck) {
    const EntityAnimation death = standing ? ANIM_BOTH_DEATH3 : (seat & 1) ? ANIM_BOTH_DEATH2 : ANIM_BOTH_DEATH1;
    if (c->torso.animation != death && c->torso.animation != death + 1) {
      Cg_SetCrewAnimation(&c->torso, death, 0);
      Cg_SetCrewAnimation(&c->legs, death, 0);
    }

    // dead, he lets his gun go, and it falls on its post; and he slumps round to the way it is stowed, along
    // the fuselage, so that his legs and arms fall inside it
    const float seconds = Cg_CrewmanTurn(c, c->pitch, 0.f);
    c->yaw = Pm_GunnerTurn(c->yaw, rest, seconds);
    if (armed) {
      const float fall = CG_GUN_FALL * seconds;
      c->elevation += Clampf(a->mounts[mount].hangElevation - c->elevation, -fall, fall);
      c->swing += Clampf(a->mounts[mount].hangSwing - c->swing, -fall, fall);
    }
    return;
  }

  const uint32_t since = (mount != -1 && fired && fired[mount]) ? cgi.client->unclampedTime - fired[mount] : UINT32_MAX;

  EntityAnimation torso = mount == -1 ? ANIM_TORSO_STAND1 : ANIM_TORSO_STAND2;
  if (since < CG_CREW_RECOIL) {
    torso = ANIM_TORSO_ATTACK2;
  }

  const int32_t watched = (mount == -1 || since < CG_CREW_RECOIL) ? -1 : Pm_GunnerWatch(a, mount, enemies, numEnemies);

  // while he recoils he watches none (`watched` is -1), and holds the way it fired
  float target = rest, look = 0.f;
  if (watched != -1) {
    const Vec3 offset = Vec3_Subtract(enemies[watched], a->mounts[mount].gun);
    target = Pm_Bearing(offset);
    look = Pm_Elevation(offset);
  } else if (since < CG_CREW_AIM) {
    target = bearing[mount];
    look = elevation[mount];
  }

  target = Pm_GunnerFace(a, mount, target);

  // his gun points where he looks, as far as its mount lets it, and level while he has none to look at
  float aim = 0.f;
  if (mount != -1 && (watched != -1 || since < CG_CREW_AIM)) {
    aim = Clampf(look, a->mounts[mount].elevationMin, a->mounts[mount].elevationMax);
  }

  look = Clampf(look, -CG_CREW_NOD, CG_CREW_NOD);

  const float seconds = Cg_CrewmanTurn(c, look, PM_GUNNER_TURN);
  c->elevation += Clampf(aim - c->elevation, -PM_GUNNER_TURN * seconds, PM_GUNNER_TURN * seconds);
  c->swing = 0.f;

  const float delta = AngleDelta(c->yaw, target);

  c->yaw = Pm_GunnerTurn(c->yaw, target, seconds);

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
 * its first frame, facing the nose. His head turns `headYaw` degrees left about its tag besides. He
 * wears the client info's shirt, pants and helmet colors, or where it has none, his materials' own. He
 * moves by `shift`, in his own axes, as a gunner's gun moves his hands: forward and aside by his legs, and
 * up or down by his torso alone, so that his coat's skirt, which is the legs', stays about his hips.
 */
static const RenderEntity *Cg_AddSeated(RenderView *view, const RenderEntity *aircraft, const PMoveSeat *seat,
                                        const CGameClientInfo *ci, ClientEntityAnimation *torsoAnimation,
                                        ClientEntityAnimation *legsAnimation, float yaw, float headYaw,
                                        float pitch, const Vec3 shift) {

  if (!IS_MESH_MODEL(ci->head) || !IS_MESH_MODEL(ci->torso) || !IS_MESH_MODEL(ci->legs)) {
    return NULL;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);

  RenderEntity legs = *aircraft;

  legs.origin = Vec3_Fmaf(aircraft->origin, seat->origin.x, forward);
  legs.origin = Vec3_Fmaf(legs.origin, -seat->origin.y, right);
  legs.origin = Vec3_Fmaf(legs.origin, seat->origin.z, up);

  // his own ahead and right, as he faces
  const float c = cosf(Radians(yaw)), s = sinf(Radians(yaw));
  const Vec3 ahead = Vec3_Add(Vec3_Scale(forward, c), Vec3_Scale(right, -s));
  const Vec3 across = Vec3_Add(Vec3_Scale(right, c), Vec3_Scale(forward, s));

  const bool turn = yaw != 0.f && torsoAnimation && legsAnimation && ci->torso->mesh->numAnimations;
  if (turn && seat->stance == PM_STANCE_STANDING) {
    legs.angles = Vec3_EulerVectors(ahead, across, up);
  }

  legs.origin = Vec3_Fmaf(legs.origin, shift.x, ahead);
  legs.origin = Vec3_Fmaf(legs.origin, -shift.y, across);

  legs.frame = legs.oldFrame = 0;
  legs.lerp = 1.f;
  legs.backLerp = 0.f;
  legs.hasSkins = true;

  const Color colors[] = { ci->shirt, ci->pants, ci->helmet };
  for (size_t i = 0; i < lengthof(colors); i++) {
    legs.tints[i] = colors[i].a ? colors[i].vec4 : Vec4_Zero();
  }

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
    return NULL;
  }

  Cg_Animate(ci->torso, torsoAnimation, &torso);
  Cg_Animate(ci->torso, legsAnimation, &legs);

  const RenderEntity *legsEntity = cgi.AddEntity(view, &legs);
  if (!legsEntity) {
    return NULL;
  }

  torso.parent = legsEntity;
  torso.tag = "tag_torso";
  torso.origin = MakeVec3(0.f, 0.f, shift.z * PM_WEAPON_UNITS);
  torso.angles = Vec3_Zero();
  if (turn && seat->stance == PM_STANCE_SEATED) {
    torso.angles.y = yaw;
  }

  const RenderEntity *torsoEntity = cgi.AddEntity(view, &torso);
  if (!torsoEntity) {
    return NULL;
  }

  head.parent = torsoEntity;
  head.tag = "tag_head";
  head.origin = Vec3_Zero();
  head.angles = Vec3_Zero();

  // a pitch, as a view's, is positive down
  head.angles.x = -pitch;
  head.angles.y = headYaw;

  cgi.AddEntity(view, &head);

  return torsoEntity;
}

/**
 * @brief Adds a gun or its post loose in the aircraft, its grip `offset` from the seat in the axes of a
 * gunner who faces `yaw` degrees left of the nose, pointing `swing` degrees left of that and
 * `elevation` degrees up.
 */
static void Cg_AddLooseGun(RenderView *view, const RenderEntity *aircraft, const RenderModel *model,
                           const CGameModelSkin *livery, const PMoveSeat *seat, const Vec3 offset, float yaw,
                           float swing, float elevation) {

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);

  RenderEntity e = *aircraft;
  e.model = model;
  e.bounds = model->bounds;
  e.scale = aircraft->scale / PM_WEAPON_UNITS;

  const Vec3 point = Pm_GunnerPoint(seat->origin, offset, yaw);
  e.origin = Vec3_Fmaf(aircraft->origin, point.x, forward);
  e.origin = Vec3_Fmaf(e.origin, -point.y, right);
  e.origin = Vec3_Fmaf(e.origin, point.z, up);

  const float c = cosf(Radians(yaw + swing)), s = sinf(Radians(yaw + swing));
  const Vec3 ahead = Vec3_Add(Vec3_Scale(forward, c), Vec3_Scale(right, -s));
  const Vec3 across = Vec3_Add(Vec3_Scale(right, c), Vec3_Scale(forward, s));

  const float ce = cosf(Radians(elevation)), se = sinf(Radians(elevation));
  e.angles = Vec3_EulerVectors(Vec3_Add(Vec3_Scale(ahead, ce), Vec3_Scale(up, se)), across,
                               Vec3_Add(Vec3_Scale(up, ce), Vec3_Scale(ahead, -se)));

  Cg_ApplyModelSkin(livery, &e);

  cgi.AddEntity(view, &e);
}

/**
 * @brief Adds the gun of the mount, which its gunner at the seat holds on his torso's `tag_weapon`, or
 * with no torso to hold it, hanging where he let it go, swung `swing` degrees on its post; and the post
 * that it turns on.
 */
static void Cg_AddGun(RenderView *view, const RenderEntity *aircraft, int32_t index, int32_t mount,
                      const PMoveSeat *seat, const CGameModelSkin *livery, const CGameCrewman *c, float yaw,
                      const RenderEntity *torso) {

  const PMoveMount *m = &Pm_Aircraft(index)->mounts[mount];
  const RenderModel *weapon = aircraftMedia[index].weapons[mount];
  const RenderModel *post = aircraftMedia[index].posts[mount];

  if (post) {
    Cg_AddLooseGun(view, aircraft, post, livery, seat, PM_GUNNER_GRIP, yaw, 0.f, 0.f);
  }

  if (!weapon) {
    return;
  }

  if (!torso) {

    // its grip goes round the pivot as it swings
    const Vec3 pivot = Vec3_Add(PM_GUNNER_GRIP, m->pivot);
    const Vec3 grip = Vec3_Add(PM_GUNNER_GRIP, Pm_GripShift(m, c->elevation));
    const Vec3 offset = Pm_GunnerPoint(pivot, Vec3_Subtract(grip, pivot), c->swing);

    Cg_AddLooseGun(view, aircraft, weapon, livery, seat, offset, yaw, c->swing, c->elevation);
    return;
  }

  RenderEntity e = *aircraft;
  e.model = weapon;
  e.bounds = weapon->bounds;
  e.parent = torso;
  e.tag = "tag_weapon";
  e.origin = Vec3_Zero();
  e.angles = MakeVec3(-c->elevation, 0.f, 0.f); // a pitch, as a view's, is positive down

  Cg_ApplyModelSkin(livery, &e);

  cgi.AddEntity(view, &e);
}

/**
 * @brief The player as the respawn menu previews them, seated in the aircraft they choose, as their
 * `skin` dresses them in their colors; and the client info they were resolved from, which they are
 * resolved again as it changes, or as the level's media do.
 */
static CGameClientInfo previewInfo;
static char previewString[MAX_INFO_STRING_STRING];

/**
 * @return The player as the respawn menu previews them.
 */
static const CGameClientInfo *Cg_PreviewPilot(void) {

  const char *info = va("-1\\pilot\\%s\\%s\\%s\\%s\\-1", cg_skin->string, cg_shirt->string,
                        cg_pants->string, cg_helmet->string);

  if (Str_Compare(previewString, info)) {
    Str_Copy(previewString, info, sizeof(previewString));

    memset(&previewInfo, 0, sizeof(previewInfo));
    Cg_LoadClient(&previewInfo, previewString);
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
  const Vec3 dir = Pm_BodyDir(ent->angles, velocity);
  mountBearing[number][mount] = Pm_Bearing(dir);
  mountElevation[number][mount] = Pm_Elevation(dir);
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_CrewMuzzle(const ClientEntity *ent, int32_t index, int32_t mount) {

  const PMoveAircraft *a = Pm_Aircraft(index);
  const PMoveMount *m = &a->mounts[mount];

  const int32_t seat = Pm_MountSeat(a, mount);
  if (*m->weapon && seat != -1) {
    const CGameCrewman *c = &crewmen[ent->current.number][seat];
    const float yaw = c->turned ? c->yaw : Pm_GunnerRest(a, mount); // not yet drawn, he is at rest
    return Pm_DrawnMuzzle(m, a->seats[seat].origin, yaw, c->elevation);
  }

  return m->gun;
}

/**
 * @brief Turns the pilot's head and shoulders toward where their aircraft carries that they look: they
 * turn no farther than they can, and do not turn through their back from one shoulder to the other.
 */
static void Cg_AnimatePilot(CGameCrewman *c, const ClientEntity *ent) {

  const Vec3 look = ent->current.AIRCRAFT_LOOK;

  const float seconds = Cg_CrewmanTurn(c, Clampf(look.x, -CG_CREW_NOD, CG_CREW_NOD), CG_PILOT_GLANCE);

  const float step = CG_PILOT_GLANCE * seconds;
  float yaw = look.y;

  // near dead astern either shoulder serves, and the bearing flips from one side to the other: they keep
  // to the one they look over, rather than swing across the front
  if (fabsf(yaw) > 180.f - CG_PILOT_ASTERN && c->yaw != 0.f) {
    yaw = copysignf(yaw, c->yaw);
  }

  yaw = Clampf(yaw, -(CG_PILOT_HEAD + CG_PILOT_TWIST), CG_PILOT_HEAD + CG_PILOT_TWIST);
  c->yaw += Clampf(yaw - c->yaw, -step, step);
}

/**
 * @see cg_aces.h
 */
void Cg_AddCrew(RenderView *view, int32_t index, const RenderEntity *aircraft, ClientEntity *ent,
                const CGameModelSkin *livery) {

  const PMoveAircraft *a = Pm_Aircraft(index);

  const CGameClientInfo *pilot = ent ? Cg_ClientInfo(ent) : Cg_PreviewPilot();
  const bool cockpit = aircraft->effects & EF_SELF;

  const int32_t number = ent ? ent->current.number : 0;
  CGameCrewman *crew = ent ? crewmen[number] : previewCrew;
  const bool wreck = ent && (ent->current.effects & EF_CORPSE);

  Vec3 enemies[MAX_CLIENTS];
  const int32_t numEnemies = (ent && !wreck && a->numMounts) ? Cg_CrewEnemies(ent, aircraft, enemies) : 0;

  // the viewer may open from the menu, where no level has loaded the model that gunners wear
  if (!ent && a->numSeats > 1 && !IS_MESH_MODEL(crewInfo.legs)) {
    Cg_LoadCrew();
  }

  for (int32_t i = 0; i < a->numSeats; i++) {
    CGameCrewman *c = &crew[i];
    const uint32_t phase = (uint32_t) (number * 977 + i * 613);

    if (i == 0) {
      if (!cockpit) {
        if (wreck) {
          Cg_AddSeated(view, aircraft, &a->seats[i], pilot, &ent->animation1, &ent->animation2, 0.f, 0.f, 0.f,
                       Vec3_Zero());
        } else if (ent) {
          // the pilot's torso runs the server's sequences, as any player's, but they look where they look, and
          // their legs sit, for `AIRCRAFT_GUNNERS`, their legs' field, carries their gunners killed
          Cg_AnimatePilot(c, ent);
          Cg_SetCrewAnimation(&c->legs, ANIM_LEGS_IDLECR, phase);
          const float head = Clampf(c->yaw, -CG_PILOT_HEAD, CG_PILOT_HEAD);
          Cg_AddSeated(view, aircraft, &a->seats[i], pilot, &ent->animation1, &c->legs, c->yaw - head, head,
                       c->pitch, Vec3_Zero());
        } else {
          Cg_SetCrewAnimation(&c->torso, ANIM_TORSO_STAND1, phase);
          Cg_SetCrewAnimation(&c->legs, ANIM_LEGS_IDLECR, phase);
          Cg_AddSeated(view, aircraft, &a->seats[i], pilot, &c->torso, &c->legs, 0.f, 0.f, 0.f, Vec3_Zero());
        }
      }
    } else {
      // killed in flight, he dies as Quetoo's players do, facing as he did
      const bool killed = ent && !wreck && Pm_GunnerIsKilled(a, ent->current.AIRCRAFT_GUNNERS, i);
      Cg_AnimateCrewman(c, a, i, wreck || killed, ent ? mountFired[number] : NULL, mountBearing[number],
                        mountElevation[number], enemies, numEnemies, phase);
      const int32_t mount = Pm_SeatMount(a, i);
      const bool armed = mount != -1 && *a->mounts[mount].weapon;

      // alive, his hands go with his gun's grip as it tips, and he with them
      const Vec3 shift = armed && !wreck && !killed ? Pm_GripShift(&a->mounts[mount], c->elevation) : Vec3_Zero();

      // a wreck's crew are at rest: facing its nose, or their guns
      const float yaw = !wreck ? c->yaw : armed ? Pm_GunnerRest(a, mount) : 0.f;

      const RenderEntity *torso = Cg_AddSeated(view, aircraft, &a->seats[i], &crewInfo, &c->torso, &c->legs,
                                               yaw, 0.f, wreck || killed ? 0.f : c->pitch, shift);

      if (armed) {
        Cg_AddGun(view, aircraft, index, mount, &a->seats[i], livery, c, yaw, wreck || killed ? NULL : torso);
      }
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddAircraftPreview(RenderView *view, int32_t index, const char *liveryName, bool cockpit, const Vec3 origin, const Vec3 angles, float propeller,
                           float wheels, const float deflections[CG_NUM_DEFLECTIONS]) {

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
    .effects = cockpit ? EF_SELF : 0,
  };

  Cg_ApplyModelSkin(livery, &e);

  cgi.AddEntity(view, &e);

  // its pilot is the player, as their skin dresses them, and the rest of its crew the default pilot
  Cg_AddCrew(view, index, &e, NULL, livery);

  const CGameParts *parts = &aircraftMedia[index].parts;

  float rolls[CG_MAX_PARTS];
  for (int32_t i = 0; i < CG_MAX_PARTS; i++) {
    rolls[i] = wheels;
  }

  for (int32_t i = 0; i < parts->numParts; i++) {
    if (!aircraftMedia[index].partModels[i]) {
      continue;
    }

    RenderEntity part = e;
    part.model = aircraftMedia[index].partModels[i];
    Cg_ApplyModelSkin(livery, &part);
    Cg_PartPose(parts, i, deflections, rolls, origin, angles, &part.origin, &part.angles);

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
void Cg_LoadParkedAircraft(void) {

  static const char prefix[] = "models/aircraft/";

  for (int32_t i = 0; i < MAX_MODELS; i++) {

    const char *path = cgi.ConfigString(CS_MODELS + i);
    if (!Str_HasPrefix(path, prefix)) {
      continue;
    }

    // the aircraft's model is `models/aircraft/<directory>/<directory>.obj`, and several of the roster's
    // aircraft may share the directory, each its own aircraft that the one model is
    const char *directory = path + sizeof(prefix) - 1;
    const size_t length = strcspn(directory, "/");

    for (int32_t j = 0; j < Pm_NumAircraft(); j++) {
      const char *model = Pm_AircraftModel(Pm_Aircraft(j));
      if (strlen(model) == length && !strncmp(model, directory, length)) {
        Cg_LoadAircraft(j);
      }
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_LoadRoster(void) {

  const PMoveFiles files = Cg_PMoveFiles();

  static char found[MAX_AIRCRAFT][MAX_QPATH];
  const char *names[MAX_AIRCRAFT];
  int32_t count = 0;

  for (int32_t i = 0; i < MAX_AIRCRAFT_STRINGS; i++) {
    count = Pm_ParseRoster(cgi.ConfigString(CS_AIRCRAFT + i), found, count);
  }

  if (count == 0) {
    count = Pm_EnumerateAircraft(&files, found);
  }

  for (int32_t i = 0; i < count; i++) {
    names[i] = found[i];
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
  *previewString = '\0';
  memset(&crewInfo, 0, sizeof(crewInfo));

  // and the crews and their guns, by the last level's entity numbers and its clock, which starts again at 0
  memset(crewmen, 0, sizeof(crewmen));
  memset(previewCrew, 0, sizeof(previewCrew));
  memset(mountFired, 0, sizeof(mountFired));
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
