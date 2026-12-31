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
  // no one chooses an airship, which a scripted flight names and is given
  if (!G_AircraftChoice(aircraft, 0, &index, NULL, 0) || index < 0 || Pm_Aircraft(index)->airship) {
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

  // an aircraft never feels its own wake
  Pm_SetWakeOwner(cl->ps.client);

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
  cl->ps.stats[STAT_ENGINE_STARVED] = (int16_t) lroundf(s->starved * 1000.f);
  cl->ps.stats[STAT_ELEVATOR] = (int16_t) lroundf(s->elevator * 1000.f);
  cl->ps.stats[STAT_AILERONS] = (int16_t) lroundf(s->ailerons * 1000.f);
  cl->ps.stats[STAT_RUDDER] = (int16_t) lroundf(s->rudder * 1000.f);
  cl->ps.stats[STAT_BROKEN] = (int16_t) s->broken;
  cl->ps.stats[STAT_AIRFRAME] = (int16_t) lroundf(s->airframe * 1000.f);
  cl->ps.stats[STAT_SCORE] = cl->persistent.score;
  cl->ps.stats[STAT_MAGNETOS] = s->magnetos;
  cl->ps.stats[STAT_AUTO_LEVEL] = s->autoLevel;

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const float fuel = cl->inventory[AMMO_FUEL] / 10.f;

  const float bombs = cl->inventory[AMMO_BOMBS] * G_Bomb(s)->mass;

  cl->ps.stats[STAT_MASS] = (int16_t) lroundf(Pm_AircraftMass(a, fuel, cl->inventory[AMMO_BULLETS], bombs) / (a->airship ? PM_AIRSHIP_MASS_UNIT : 1.f));
  cl->ps.stats[STAT_GAS_LOST] = (int16_t) lroundf((1.f - G_AirshipGas(&s->hull)) * 1000.f);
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
void G_ClientPainEffect_Aces(GameClient *cl) {
  (void) cl;
}

/**
 * @brief Readies the aircraft of the state's index as a new one: its engine whole and at its working
 * temperature, running or stopped, its airframe, its control surfaces and its gunners whole, with full
 * drums, nothing burning, no damage done to it, and no stick of bombs falling from it. Its levers are as
 * a mechanic leaves them, at the altitude, until the pilot's commands carry their own: the throttle
 * open and the magnetos on for an engine that runs, and the throttle closed and the magnetos off for
 * one that the pilot must start.
 */
static void G_RefitAircraft(GameAircraftState *s, bool running, float altitude) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  s->flareTime = s->bombTime = s->secondGunTime = 0;
  s->salvo = 0;

  s->controls = (PMoveControls) {
    .throttle = running ? 1.f : 0.f,
    .mixture = Pm_IdealMixture(a, altitude),
    .radiator = .5f,
  };
  s->ignition = s->magnetos = running;
  s->autoLevel = false;

  s->rpm = running ? a->rpm : 0.f;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
  s->engine = 1.f;
  memset(s->worn, 0, sizeof(s->worn));
  memset(s->abused, 0, sizeof(s->abused));

  // the last aircraft's wakes were laid from where it flew, which this one does not fly on from
  memset(s->wakes, 0, sizeof(s->wakes));

  s->elevator = s->ailerons = s->rudder = 1.f;
  s->fuelBurned = 0.f;
  s->power = running ? 1.f : 0.f;
  s->starved = 0.f;
  s->fire = false;

  s->arsonist = NULL;
  s->burns = 0.f;
  memset(&s->hull, 0, sizeof(s->hull));
  s->airframe = 1.f;
  memset(s->strain, 0, sizeof(s->strain));
  s->broken = 0;
  s->killTime = 0;
  memset(s->damage, 0, sizeof(s->damage));
  s->blow = NULL;
  memset(&s->collision, 0, sizeof(s->collision));

  // and no report of the last aircraft's damage, which its pilot would read in this one
  memset(s->damageReport, 0, sizeof(s->damageReport));
  s->damageReportTime = 0;

  for (int32_t i = 0; i < MAX_AIRCRAFT_MOUNTS; i++) {
    // a gunner is his first mount's, and there is none at another that he works
    if (i < a->numMounts && Pm_MountGunner(a, i) != i) {
      s->gunners[i] = (GameGunner) { 0 };
      continue;
    }

    const PMoveGun *g = i < a->numMounts ? a->mounts[i].gunType : NULL;
    s->gunners[i] = (GameGunner) { .health = PM_GUNNER_HEALTH, .mount = i };
    if (g) {
      s->gunners[i].rounds = Mini(g->drum, PM_GUNNER_ROUNDS);
      s->gunners[i].spare = PM_GUNNER_ROUNDS - s->gunners[i].rounds;
    }
  }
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

  // a pilot who takes over a plane in the air arrives where it flies, and an airship passing by where its
  // route begins, with its engine running
  if (G_Flight_TakeOver(cl, spawn) || G_Flight_ComesIn(cl, spawn)) {
    aerodrome = NULL;
  }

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

  // one on a field stands with its engine stopped, and its pilot starts it; one in the air arrives
  // with its engine running
  G_RefitAircraft(s, !aerodrome || aerodrome->air, spawn->origin.z);

  gamePilots[cl->ps.client] = (GameAiPilot) { 0 };

  s->sortie.flightTime = cl->persistent.flightTime;
  s->sortie.score = cl->persistent.score;
  s->sortie.objectives = cl->persistent.objectives;
  s->sortie.kills = cl->persistent.frags;
  s->sortie.assists = cl->persistent.assists;

  // the respawn has cleared the statistics, from which the movement reads the aircraft, and they
  // are not written again until the frame ends: without them, the moves until then fly aircraft 0,
  // and settle the new arrival on that one's landing gear, which may bury another's in the ground
  G_WriteAircraftStats(cl);
}

/**
 * @see g_aces.h
 */
float G_Airspeed(const GameClient *cl) {
  return Vec3_Distance(cl->entity->velocity, G_WindAt(cl->entity->s.origin));
}

/**
 * @see g_aces.h
 */
void G_RunAirframe(GameAircraftState *s, float airspeed, float dt) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  if (airspeed > a->vne) {
    const float flutter = (airspeed / a->vne - 1.f) * dt;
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
void G_TakeControls(GameAircraftState *s, const PMoveCmd *cmd) {

  // a command that carries none, sent before the pilot's client knew they flew, holds the view's
  // angles and no buttons, and leaves the levers and the ignition as they were
  if (cmd->buttons & BUTTON_CONTROLS) {
    s->controls = Pm_Controls(cmd);
    s->ignition = Pm_Ignition(Pm_Aircraft(s->index), s->magnetos, cmd->buttons);
  }
}

/**
 * @see g_aces.h
 */
void G_SetSwitches(GameClient *cl, bool magnetos, bool autoLevel) {

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  s->magnetos = magnetos;
  s->autoLevel = autoLevel;

  cl->ps.stats[STAT_MAGNETOS] = magnetos;
  cl->ps.stats[STAT_AUTO_LEVEL] = autoLevel;
}

/**
 * @brief What a mishap on the ground costs an aircraft, as the move left it: a hard landing its airframe, a wingtip or
 * its fuselage dragging along the ground that and its ailerons by the distance, and a propeller's striking it, its
 * engine, whole. None of them kills its pilot.
 */
static void G_AircraftMishap(const GameClient *cl) {

  float landing, scrape;
  const int32_t mishaps = Pm_Mishap(&landing, &scrape);
  if (!mishaps || (cl->ps.pmState.flags & PMF_CRASHED)) {
    return;
  }

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  G_Ai_Profile_Event(cl->ps.client, "MISHAP", "kinds=%d landing=%.2f scrape=%.2f", mishaps, landing, scrape);

  if (mishaps & (PM_MISHAP_WINGTIP | PM_MISHAP_FUSELAGE | PM_MISHAP_PROPELLER)) {
    if (gameLevel.time - s->mishapTime > 3000) {
      s->scraped = 0.f;
    }
    s->scraped += scrape;
    s->mishapTime = gameLevel.time;
  }

  float airframe = 0.f;

  if (mishaps & PM_MISHAP_GEAR) {
    airframe += .4f * landing;
  }

  if (mishaps & (PM_MISHAP_WINGTIP | PM_MISHAP_FUSELAGE)) {
    airframe += .01f * scrape;
  }

  if (mishaps & PM_MISHAP_WINGTIP) {
    s->ailerons = Maxf(0.f, s->ailerons - .02f * scrape);

    // a wing dragged along the ground far enough, as in a ground loop, is torn off
    if (!s->broken && s->scraped > G_MISHAP_WING_SCRAPE) {
      Vec3 right;
      Vec3_Vectors(cl->ps.pmState.viewAngles, NULL, &right, NULL);
      G_AircraftBreakWing(s, right.z < 0.f);
    }
  }

  // a pilot is told once that the engine is gone for good: it will not turn over, and, with no health left, it
  // does not cough and say why
  if (mishaps & PM_MISHAP_PROPELLER) {
    if (s->engine > 0.f && !cl->ai) {
      gi.ClientPrint(cl, PRINT_MEDIUM, "Your propeller struck the ground, and your engine is wrecked\n");
    }
    s->engine = 0.f;
  }

  s->airframe = Maxf(Minf(s->airframe, G_MISHAP_AIRFRAME_FLOOR), s->airframe - airframe);
}

/**
 * @see g_aces.h
 */
void G_ClientDidMove_Aces(GameClient *cl, const PMoveCmd *cmd) {

  gamePrevious.ClientDidMove(cl, cmd);

  // what reads the wind after the move is no aircraft's
  Pm_SetWakeOwner(-1);

  // a dead pilot's aircraft is their wreck, which falls on its own
  if (cl->ps.pmState.type != PM_NORMAL || cl->entity->dead) {
    return;
  }

  GameEntity *ent = cl->entity;
  GameAircraftState *s = &gameAircraft[cl->ps.client];

  const float dt = cmd->msec / 1000.f;

  G_TakeControls(s, cmd);
  const float airspeed = G_Airspeed(cl);
  G_RunEngine(cl, s, &s->controls, s->ignition, Pm_LoadFactor(), airspeed, dt);
  G_RunAirframe(s, airspeed, dt);
  G_RunFire(cl, s, airspeed, dt);
  G_RunAirship(cl, s, dt);

  G_FireFlarePistol(cl, s, cmd);
  G_DropBomb(cl, s);
  G_ReportDamage(cl, s);

  // what was flown, not what was commanded: the auto-level and the pilot's wounds changed it
  const PMoveControls flown = Pm_FlownControls();
  ent->s.data = Pm_PackAircraftData(&flown, s->rpm, G_LostSurfaces(s));

  // where the pilot looks, for others to see their head turn
  ent->s.AIRCRAFT_LOOK = Pm_SteadyLook(ent->s.AIRCRAFT_LOOK, Pm_Look(cl->angles, cmd->muzzle));

  ent->s.effects &= ~(EF_ENGINE_SMOKE | EF_ENGINE_FIRE | EF_ENGINE_STATE);
  if (s->fire) {
    ent->s.effects |= EF_ENGINE_FIRE;
  } else if (s->engine < G_ENGINE_SMOKE) {
    ent->s.effects |= EF_ENGINE_SMOKE;
  }

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  // its mixture, while it runs, so that every client sees a rich engine smoke and hears a misfiring
  // one cough, as a starving one does; in twentieths, so that it changes as the lever or the height
  // moves it, not every frame
  const float excess = s->power > 0.f ? Pm_StarvedExcess(Pm_MixtureExcess(a, &s->controls, ent->s.origin.z), s->starved) : 0.f;
  ent->s.AIRCRAFT_MIXTURE = roundf(Clampf(excess, -1.f, 1.f) * 20.f) / 20.f;

  // an airship burns along its hull, which every client lights; it has no mixture to show, in that field
  if (a->airship) {
    ent->s.AIRCRAFT_BURNING = (float) G_AirshipLit(&s->hull);
    if (G_AirshipBurning(&s->hull)) {
      ent->s.effects |= EF_ENGINE_FIRE;
    }
  }

  // the engine's condition is one state at a time: an engine that is out neither steams nor needs
  // the darker smoke told apart, and its smoke, if any, is told by EF_ENGINE_SMOKE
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

  G_AircraftMishap(cl);

  // a crash kills its pilot, and is credited as any death is, to whoever did them the most damage; their
  // wreck crashes at once, where it struck, at the speed it struck at, which the move has taken
  if ((cl->ps.pmState.flags & PMF_CRASHED) && !ent->dead) {
    if (!Pm_Struck(&s->impact)) {
      s->impact = ent->velocity;
    }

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

  for (int32_t i = 0; i < MAX_AIRCRAFT_STRINGS; i++) {
    char string[MAX_STRING_CHARS];
    Pm_FormatRoster(names, count, i, string, sizeof(string));

    gi.SetConfigString(CS_AIRCRAFT + i, string);
  }
}

/**
 * @return True if the choices, as an `aircraft` of a user info or of a roster entry, name a livery for the
 * aircraft, which is copied to `livery`.
 */
static bool G_AircraftLivery_named(const char *choices, const PMoveAircraft *a, char *livery, size_t size) {

  int32_t index;
  char named[MAX_QPATH];

  for (int32_t n = 0; G_AircraftChoice(choices, n, &index, named, sizeof(named)); n++) {
    if (index >= 0 && !Str_CaseCompare(Pm_Aircraft(index)->name, a->name) && *named) {
      Str_Copy(livery, named, size);
      return true;
    }
  }

  return false;
}

/**
 * @brief The livery an aircraft is flown in, which a client game draws from the aircraft's
 * `<livery>.skin`, or `default`, which is the aircraft as modelled and needs no file. A pilot flies
 * the livery that their user info's aircraft names, as `<aircraft>/<livery>`, if it is of the
 * aircraft they fly: a player chooses it in the respawn menu. A bot with none there, as a crew whose
 * flight names its seat's aircraft alone, flies the one that its roster entry names for the aircraft,
 * as Goering's `fokker-d7f/goring`. Else it flies the default, so that the pilots with liveries of
 * their own stand out among the rest.
 */
static void G_AircraftLivery(const GameClient *cl, const char *userInfo, const PMoveAircraft *a, char *livery, size_t size) {

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(userInfo, "aircraft", aircraft, sizeof(aircraft));

  if (G_AircraftLivery_named(aircraft, a, livery, size)) {
    return;
  }

  if (cl->ai && cl->ai->roster) {
    InfoString_Get(cl->ai->roster->info, "aircraft", aircraft, sizeof(aircraft));

    if (G_AircraftLivery_named(aircraft, a, livery, size)) {
      return;
    }
  }

  Str_Copy(livery, "default", size);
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

/**
 * @see g_aces.h
 */
void G_ClientWillChangeUserInfo_Aces(GameClient *cl, const char *userInfo) {

  gamePrevious.ClientWillChangeUserInfo(cl, userInfo);

  char was[MAX_INFO_STRING_VALUE], asked[MAX_INFO_STRING_VALUE];
  InfoString_Get(cl->persistent.userInfo, "aircraft", was, sizeof(was));
  InfoString_Get(userInfo, "aircraft", asked, sizeof(asked));

  int32_t before = -1, after = -1;
  G_AircraftChoice(was, 0, &before, NULL, 0);
  G_AircraftChoice(asked, 0, &after, NULL, 0);

  gameAircraft[cl->ps.client].swap = after != before;
}

/**
 * @brief The speed, in metres per second, under which an aircraft on the ground is at rest: the one
 * swapped in for it stands on its own gear, as one spawned on a field does.
 */
#define G_SWAP_REST_SPEED 2.f

/**
 * @return True if a pilot may swap their aircraft for another in flight: where cheats are allowed,
 * alone on the server, or with `g_cheats`.
 */
static bool G_SwapAllowed(void) {
  return sv_maxClients->integer <= 1 || g_cheats->integer;
}

/**
 * @return How far below its middle the aircraft's landing gear reaches at the attitude: the lowest of
 * its main wheels and its tail skid.
 */
static float G_GearDepth(const PMoveAircraft *a, const Vec3 angles) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  const Vec3 contacts[] = {
    MakeVec3(a->wheels.x, .5f * a->track, a->wheels.z),
    MakeVec3(a->wheels.x, -.5f * a->track, a->wheels.z),
    a->skid,
  };

  float depth = -FLT_MAX;
  for (size_t i = 0; i < lengthof(contacts); i++) {
    depth = Maxf(depth, -(contacts[i].x * forward.z - contacts[i].y * right.z + contacts[i].z * up.z));
  }

  return depth;
}

/**
 * @brief Swaps the pilot into the aircraft that their `aircraft` asks for, as
 * G_ClientDidChangeUserInfo_Aces describes, or tells them why it is not.
 */
static void G_SwapAircraft(GameClient *cl) {

  GameEntity *ent = cl->entity;

  // in no-clip, the developer has passed through their aircraft, which goes where they go
  const bool noClip = G_IsNoClipping(cl);

  if (cl->ai || gameLevel.intermission.time || !(G_IsFlying(cl) || noClip)) {
    return;
  }

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  char aircraft[MAX_INFO_STRING_VALUE];
  InfoString_Get(cl->persistent.userInfo, "aircraft", aircraft, sizeof(aircraft));

  int32_t index;
  if (!G_AircraftChoice(aircraft, 0, &index, NULL, 0) || index == s->index) {
    return;
  }

  if (index < 0) {
    aircraft[strcspn(aircraft, "/ ")] = '\0';
    gi.ClientPrint(cl, PRINT_HIGH, "There is no aircraft %s\n", aircraft);
    return;
  }

  const PMoveAircraft *was = Pm_Aircraft(s->index), *a = Pm_Aircraft(index);

  if (!G_SwapAllowed()) {
    gi.ClientPrint(cl, PRINT_HIGH, "Cheats are disabled: you will fly the %s on your next flight\n", a->title);
    return;
  }

  const GameTeam *team = gameLevel.teams ? cl->persistent.team : NULL;
  if (!Pm_AircraftAllowed(index, team ? team->id : TEAM_NONE)) {
    gi.ClientPrint(cl, PRINT_HIGH, "The %s do not fly the %s\n", team->name, a->title);
    return;
  }

  // one that is already going down goes down as it is
  if (s->killTime || (cl->ps.pmState.flags & PMF_CRASHED)) {
    return;
  }

  // its engine runs in the air, and on the ground as it ran: at the same share of its rated speed, to
  // the throttle that the pilot holds
  const bool ground = !noClip && (cl->ps.pmState.flags & PMF_ON_GROUND);
  const bool running = !ground || s->power > 0.f;
  const float rpm = was->rpm > 0.f ? s->rpm * a->rpm / was->rpm : a->rpm;

  // its switches stay as the pilot left them
  const bool magnetos = s->magnetos, autoLevel = s->autoLevel;

  s->index = index;
  G_RefitAircraft(s, running, cl->entity->s.origin.z);
  if (running && rpm > 0.f) {
    s->rpm = Minf(rpm, a->rpmMax);
  }
  s->magnetos = magnetos;
  s->autoLevel = autoLevel;
  s->swapTime = gameLevel.time;

  G_InitInventory_Aces(cl);

  // on the ground at rest, it stands on its own gear, at its own attitude, as one spawned on a field
  // does; rolling, it rolls on, its nose no higher than its own three-point attitude, where the
  // movement holds it on the ground, and its gear as low as the last one's
  if (ground) {
    if (Vec3_Length(cl->ps.pmState.velocity) < G_SWAP_REST_SPEED) {
      cl->ps.pmState.flags |= PMF_TIME_TELEPORT;
    } else {
      const Vec3 attitude = cl->ps.pmState.viewAngles;

      Vec3 forward;
      Vec3_Vectors(attitude, &forward, NULL, NULL);

      Vec3 rolling = attitude;
      if (Degrees(asinf(Clampf(forward.z, -1.f, 1.f))) > a->groundPitch) {
        rolling.x = -a->groundPitch;
      }

      ent->s.origin.z += G_GearDepth(a, rolling) - G_GearDepth(was, attitude);
      cl->ps.pmState.origin = ent->s.origin;
      cl->ps.pmState.viewAngles = rolling;
    }
  }

  ent->s.effects &= ~(EF_ENGINE_SMOKE | EF_ENGINE_FIRE | EF_ENGINE_STATE);
  if (!running) {
    ent->s.effects |= EF_ENGINE_OUT;
  }

  gi.LinkEntity(ent);

  // the movement reads the aircraft from the statistics, as G_PrepareSpawn_Aces writes them
  G_WriteAircraftStats(cl);

  // their client info names the aircraft they fly now, which everyone draws them by
  char *userInfo = Str_Duplicate(cl->persistent.userInfo);
  G_ClientUserInfoChanged(cl, userInfo);
  free(userInfo);

  G_Debug("%s swaps the %s for the %s\n", cl->persistent.netName, was->title, a->title);

  gi.ClientPrint(cl, PRINT_HIGH, "You are flying the %s\n", a->title);
}

/**
 * @see g_aces.h
 */
void G_ClientDidChangeUserInfo_Aces(GameClient *cl) {

  gamePrevious.ClientDidChangeUserInfo(cl);

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  if (s->swap) {
    s->swap = false;
    G_SwapAircraft(cl);
  }
}
