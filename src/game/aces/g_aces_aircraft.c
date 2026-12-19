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

#include "g_aces.h"
#include "bg_aircraft.h"

/**
 * @file
 * @brief An aircraft in flight, which the server keeps for each client: the one its pilot asked for
 * and may fly, its condition after each command, the statistics that carry it to the movement and
 * the client, the roster it is chosen from, and the livery it is flown in.
 */

/**
 * @brief The engine's health below which it smokes.
 */
#define G_ENGINE_SMOKE .5f

/**
 * @see g_aces.h
 */
GameAircraftState gameAircraft[MAX_CLIENTS];

/**
 * @see g_aces.h
 */
bool G_AircraftChoice(const char *choices, int32_t n, int32_t *index, char *livery, size_t size) {

  const char *c = choices;

  for (int32_t i = 0; ; i++) {
    c += strspn(c, " ");
    if (!*c) {
      return false;
    }

    const size_t length = strcspn(c, " ");
    if (i == n) {
      char token[MAX_QPATH];
      Str_Copy(token, c, Mini((int32_t) length + 1, (int32_t) sizeof(token)));

      char *slash = Str_FindChar(token, '/');
      if (slash) {
        *slash++ = '\0';
      }

      // Pm_AircraftIndex answers the first aircraft for a name that is none's
      *index = Pm_AircraftIndex(token);
      if (Str_CaseCompare(Pm_Aircraft(*index)->name, token)) {
        *index = -1;
      }

      if (livery) {
        *livery = '\0';
        if (slash && *slash && !Str_Find(slash, "..")) {
          Str_Copy(livery, slash, size);
        }
      }

      return true;
    }

    c += length;
  }
}

/**
 * @see g_aces.h
 */
int32_t G_AircraftIndex(const GameClient *cl) {

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(cl->persistent.userInfo, "aircraft", aircraft, sizeof(aircraft));

  int32_t index = 0;
  if (!G_AircraftChoice(aircraft, 0, &index, NULL, 0) || index < 0) {
    index = Pm_AircraftIndex(NULL);
  }

  return index;
}

/**
 * @see g_aces.h
 */
void G_PrepareMove_Aces(GameClient *cl, PMove *pm) {

  gamePrevious.PrepareMove(cl, pm);

  Pm_SetWindTime(gameLevel.time);

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[cl->ps.client].index);

  PMoveParams *params = &pm->s.params;

  params->gravity = PM_GRAVITY;

  params->speedGround = a->maxSpeed;
  params->speedAir = a->maxSpeed;
  params->speedSpectator = a->maxSpeed;

  // friction acts on no less than the stop speed, which at its default of 100 outweighs all the
  // acceleration that a top speed of 50 allows; it keeps the default's proportion to top speed
  params->speedStop = a->maxSpeed * PM_SPEED_STOP / PM_SPEED_RUN;

  params->bounds = a->bounds;
  params->boundsDucked = a->bounds;
  params->boundsDead = a->bounds;

  // an aircraft's movement meets the world, and passes through other aircraft, which meet it only
  // by their parts; the client game's Cg_ClipEntity rule predicts the same
  cl->entity->clipMask = CONTENTS_MASK_CLIP_CORPSE;
}

/**
 * @see g_aces.h
 */
void G_WriteAircraftStats(GameClient *cl) {

  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  cl->ps.stats[STAT_AIRCRAFT] = s->index;
  cl->ps.stats[STAT_ENGINE_POWER] = (int16_t) lroundf(s->power * 1000.f);
  cl->ps.stats[STAT_ENGINE_HEALTH] = (int16_t) lroundf(s->engine * 1000.f);
  cl->ps.stats[STAT_ENGINE_RPM] = (int16_t) lroundf(s->rpm);
  cl->ps.stats[STAT_ENGINE_TEMPERATURE] = (int16_t) lroundf(Clampf(s->temperature, -999.f, 999.f) * 10.f);
  cl->ps.stats[STAT_ELEVATOR] = (int16_t) lroundf(s->elevator * 1000.f);
  cl->ps.stats[STAT_AILERONS] = (int16_t) lroundf(s->ailerons * 1000.f);
  cl->ps.stats[STAT_RUDDER] = (int16_t) lroundf(s->rudder * 1000.f);
  cl->ps.stats[STAT_BROKEN] = (int16_t) s->broken;
  cl->ps.stats[STAT_AIRFRAME] = (int16_t) lroundf(s->airframe * 1000.f);
  cl->ps.stats[STAT_SCORE] = cl->persistent.score;

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const float fuel = cl->inventory[AMMO_FUEL] / 10.f;

  cl->ps.stats[STAT_MASS] = (int16_t) lroundf(Pm_AircraftMass(a, fuel, cl->inventory[AMMO_BULLETS], cl->inventory[AMMO_BOMBS]));
}

/**
 * @see g_aces.h
 */
void G_ClientSpawnEffect_Aces(GameClient *cl) {
  (void) cl;
}

/**
 * @see g_aces.h
 */
void G_PrepareSpawn_Aces(GameClient *cl, GameClientSpawn *spawn) {

  gamePrevious.PrepareSpawn(cl, spawn);

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  const GameAerodrome *aerodrome = G_SpawnAerodrome(cl);
  s->index = G_SpawnAircraft(cl, aerodrome);

  spawn->killBox = false;
  aerodrome = G_SpawnChoice(cl, aerodrome, s->index, spawn);

  G_Debug("%s spawns at %s in the %s\n", cl->persistent.netName, aerodrome ? aerodrome->name : "no aerodrome",
          Pm_Aircraft(s->index)->title);

  // the profile's values have no spaces, so an aerodrome's name is written with underscores
  char field[MAX_QPATH] = "none";
  if (aerodrome && *aerodrome->name) {
    Str_Copy(field, aerodrome->name, sizeof(field));
    for (char *c = field; *c; c++) {
      if (isspace((unsigned char) *c)) {
        *c = '_';
      }
    }
  }

  G_Ai_Profile_Event(cl->ps.client, "SPAWN", "aircraft=%s aerodrome=%s air=%d bot=%d pos=%d,%d,%d yaw=%d", Pm_Aircraft(s->index)->name,
                     field, aerodrome && aerodrome->air, cl->ai != NULL, (int32_t) spawn->origin.x, (int32_t) spawn->origin.y,
                     (int32_t) spawn->origin.z, (int32_t) spawn->angles.y);

  // their client info names the aircraft they fly now, which everyone draws them, and their wreck, by
  char *userInfo = Str_Duplicate(cl->persistent.userInfo);
  G_ClientUserInfoChanged(cl, userInfo);
  free(userInfo);
  s->respawn = false;
  s->flareTime = s->bombTime = 0;

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  s->rpm = a->rpm;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
  s->engine = 1.f;
  s->elevator = s->ailerons = s->rudder = 1.f;
  s->fuelBurned = 0.f;
  s->power = 1.f;
  s->fire = false;

  // one on a field stands with its engine stopped, and its pilot starts it; one in the air arrives
  // with its engine running
  if (aerodrome && !aerodrome->air) {
    s->power = 0.f;
    s->rpm = 0.f;
  }

  s->arsonist = NULL;
  s->burns = 0.f;
  s->airframe = 1.f;
  memset(s->strain, 0, sizeof(s->strain));
  s->broken = 0;
  s->killTime = 0;
  memset(s->harm, 0, sizeof(s->harm));
  s->blow = NULL;

  for (int32_t i = 0; i < MAX_AIRCRAFT_MOUNTS; i++) {
    const PMoveGun *g = i < a->numMounts ? a->mounts[i].gunType : NULL;
    s->gunners[i] = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = g ? g->drum : 0 };
  }

  gamePilots[cl->ps.client] = (GameAiPilot) { 0 };

  // the respawn has cleared the statistics, from which the movement reads the aircraft, and they
  // are not written again until the frame ends: without them, the moves until then fly aircraft 0,
  // and settle the new arrival on that one's landing gear, which may bury another's in the ground
  G_WriteAircraftStats(cl);
}

/**
 * @brief Flown faster than it must ever be, the aircraft's control surfaces flutter and tear.
 */
static void G_RunAirframe(GameClient *cl, GameAircraftState *s, float dt) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  const float speed = Vec3_Length(cl->entity->velocity);
  if (speed > a->vne) {
    const float flutter = (speed / a->vne - 1.f) * dt;
    s->elevator = Maxf(0.f, s->elevator - flutter);
    s->ailerons = Maxf(0.f, s->ailerons - flutter);
    s->rudder = Maxf(0.f, s->rudder - flutter);
  }
}

/**
 * @see g_aces.h
 */
int32_t G_LostSurfaces(const GameAircraftState *s) {
  return Pm_LostWithStructures((s->elevator <= 0.f ? PM_LOST_ELEVATOR : 0) |
                               (s->ailerons <= 0.f ? PM_LOST_AILERONS : 0) |
                               (s->rudder <= 0.f ? PM_LOST_RUDDER : 0) | s->broken);
}

/**
 * @see g_aces.h
 */
void G_ClientDidMove_Aces(GameClient *cl, const PMoveCmd *cmd) {

  gamePrevious.ClientDidMove(cl, cmd);

  // a dead pilot's aircraft is their wreck, which falls on its own
  if (cl->ps.pmState.type != PM_NORMAL || cl->entity->dead) {
    return;
  }

  GameEntity *ent = cl->entity;
  GameAircraftState *s = &gameAircraft[cl->ps.client];

  const PMoveControls controls = Pm_Controls(cmd);
  const float dt = cmd->msec / 1000.f;

  G_RunEngine(cl, s, &controls, Pm_Ignition(Pm_Aircraft(s->index), cmd->buttons), dt);
  G_RunAirframe(cl, s, dt);
  G_RunFire(cl, s, dt);

  G_FireFlarePistol(cl, s, cmd);
  G_DropBomb(cl, s);
  G_ReportHurt(cl, s);

  // what was flown, not what was commanded: the auto-level and the pilot's wounds changed it
  const PMoveControls flown = Pm_FlownControls();
  ent->s.data = Pm_PackAircraftData(&flown, s->rpm, G_LostSurfaces(s));

  ent->s.effects &= ~(EF_ENGINE_SMOKE | EF_ENGINE_FIRE | EF_ENGINE_STATE);
  if (s->fire) {
    ent->s.effects |= EF_ENGINE_FIRE;
  } else if (s->engine < G_ENGINE_SMOKE) {
    ent->s.effects |= EF_ENGINE_SMOKE;
  }

  // the engine's condition is one state at a time: an engine that is out neither steams nor needs
  // the darker smoke told apart, and its smoke, if any, is told by EF_ENGINE_SMOKE
  const PMoveAircraft *a = Pm_Aircraft(s->index);
  if (s->power <= 0.f) {
    ent->s.effects |= EF_ENGINE_OUT;
  } else if (!s->fire && s->engine < .5f * G_ENGINE_SMOKE) {
    ent->s.effects |= EF_ENGINE_HEAVY;
  } else if (a->engine == PM_ENGINE_INLINE && s->temperature > a->temperatureMax) {
    ent->s.effects |= EF_ENGINE_STEAM;
  }

  // its entity is a cube of its reach, so that an attack along any line through it meets a part
  // of it, or passes on through
  const float radius = Pm_Aircraft(s->index)->radius;
  ent->bounds = Box3fv(Vec3_Scale(Vec3_One(), 2.f * radius));
  gi.LinkEntity(ent);

  if (!(cl->ps.pmState.flags & PMF_CRASHED)) {
    G_CollideAircraft(cl);
  }

  // a crash kills its pilot, and is credited as any death is, to whoever did them the most harm
  if ((cl->ps.pmState.flags & PMF_CRASHED) && !ent->dead) {
    G_Damage(&(GameDamage) {
      .target = ent,
      .attacker = NULL,
      .dir = Vec3_Down(),
      .point = ent->s.origin,
      .damage = INT16_MAX,
      .flags = DMG_NO_ARMOR | DMG_NO_GOD,
      .mod = MOD_FALLING,
    });
  }
}

/**
 * @see g_aces.h
 */
void G_LoadAircraft(void) {

  const PMoveFiles files = {
    .LoadFile = gi.LoadFile,
    .FreeFile = gi.FreeFile,
    .EnumerateFiles = gi.EnumerateFiles,
    .Warn = gi.Warn,
  };

  static char found[MAX_AIRCRAFT][MAX_QPATH];
  int32_t count = Pm_EnumerateAircraft(&files, found);

  const char *names[MAX_AIRCRAFT];
  bool loaded[MAX_AIRCRAFT];

  for (int32_t i = 0; i < count; i++) {
    names[i] = found[i];
  }

  if (Pm_LoadAircraft(names, count, &files, loaded) < count) {
    int32_t kept = 0;
    for (int32_t i = 0; i < count; i++) {
      if (loaded[i]) {
        names[kept++] = found[i];
      }
    }
    count = kept;
    Pm_LoadAircraft(names, count, &files, NULL);
  }

  if (count == 0) {
    G_Error("No aircraft: none of models/aircraft/*/aircraft.json loaded\n");
  }

  for (int32_t i = 0; i < MAX_AIRCRAFT; i++) {
    gi.SetConfigString(CS_AIRCRAFT + i, i < count ? names[i] : "");
  }
}

/**
 * @brief The most liveries of one aircraft that a bot chooses among, its default included.
 */
#define G_MAX_LIVERIES 16

/**
 * @brief The liveries of one aircraft: its default, and then those of its `.skin` files.
 */
typedef struct {
  char names[G_MAX_LIVERIES][MAX_QPATH];
  int32_t count;
  const PMoveAircraft *aircraft;
} GameLiveries;

/**
 * @return True if a roster entry flies the livery as its own, in an aircraft of this one's model: a
 * pilot's livery, which no other pilot flies.
 */
static bool G_AircraftLivery_reserved(const PMoveAircraft *a, const char *livery) {

  for (uint32_t i = 0; i < G_Ai_RosterCount(); i++) {
    const GameAiRoster *entry = G_Ai_RosterAt(i);

    int32_t index;
    char named[MAX_QPATH];

    for (int32_t n = 0; G_AircraftChoice(entry->aircraft, n, &index, named, sizeof(named)); n++) {
      if (index >= 0 && !Str_CaseCompare(named, livery) &&
          !Str_Compare(Pm_AircraftModel(Pm_Aircraft(index)), Pm_AircraftModel(a))) {
        return true;
      }
    }
  }

  return false;
}

/**
 * @brief `FsEnumerator` for `G_AircraftLivery`, which adds each `.skin` file's livery. A file named
 * for the default is not another.
 */
static void G_AircraftLivery_enumerate(const char *path, void *data) {

  GameLiveries *liveries = data;
  if (liveries->count == G_MAX_LIVERIES) {
    return;
  }

  char name[MAX_QPATH];
  StripExtension(Basename(path), name, sizeof(name));

  if (*name && Str_CaseCompare(name, "default") && !G_AircraftLivery_reserved(liveries->aircraft, name)) {
    Str_Copy(liveries->names[liveries->count++], name, MAX_QPATH);
  }
}

/**
 * @brief Orders liveries by name, so that a bot's choice does not hang on the order the files are
 * found in.
 */
static int G_AircraftLivery_comparator(const void *a, const void *b) {
  return Str_Compare(a, b);
}

/**
 * @brief The livery an aircraft is flown in, which a client game draws from the aircraft's
 * `<livery>.skin`, or `default`, which is the aircraft as modelled and needs no file. A pilot flies
 * the livery that their user info's aircraft names, as `<aircraft>/<livery>`, if it is of the
 * aircraft they fly: a player chooses it in the respawn menu, and a roster entry's `aircraft` may
 * name it, as Goering's `fokker-d7f/goring`. A bot with none, or flying another aircraft than the one
 * its entry names, flies one of its aircraft's liveries that no pilot of the roster has as their own,
 * a scheme of the type's units or factory: chosen by its slot, so that it keeps its livery from one
 * flight to the next, and the bots that fly one type are spread over its liveries.
 */
static void G_AircraftLivery(const GameClient *cl, const char *userInfo, const PMoveAircraft *a, char *livery, size_t size) {

  Str_Copy(livery, "default", size);

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(userInfo, "aircraft", aircraft, sizeof(aircraft));

  // the livery of the first of the aircraft they ask for that is the one they fly
  int32_t index;
  char named[MAX_QPATH];

  for (int32_t n = 0; G_AircraftChoice(aircraft, n, &index, named, sizeof(named)); n++) {
    if (index >= 0 && !Str_CaseCompare(Pm_Aircraft(index)->name, a->name) && *named) {
      Str_Copy(livery, named, size);
      return;
    }
  }

  if (cl->ai) {
    GameLiveries liveries = { .count = 1, .aircraft = a };
    Str_Copy(liveries.names[0], "default", MAX_QPATH);

    gi.EnumerateFiles(va("models/aircraft/%s/*.skin", Pm_AircraftModel(a)), G_AircraftLivery_enumerate, &liveries);
    qsort(liveries.names + 1, liveries.count - 1, MAX_QPATH, G_AircraftLivery_comparator);

    Str_Copy(livery, liveries.names[cl->ps.client % liveries.count], size);
  }
}

/**
 * @see g_aces.h
 */
void G_ClientInfo_Aces(const GameClient *cl, const char *userInfo, char *info, size_t size) {

  // a spectator flies nothing until they join from the respawn menu, and is published as none
  if (cl->persistent.spectator) {
    Str_Copy(info, "\\", size);
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[cl->ps.client].index);

  char livery[MAX_QPATH];
  G_AircraftLivery(cl, userInfo, a, livery, sizeof(livery));

  G_Debug("%s flies the %s in the %s livery\n", cl->persistent.netName, a->name, livery);

  Str_Format(info, size, "\\%s/%s", a->name, livery);
}
