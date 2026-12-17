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

#include "g_local.h"
#include "bg_aircraft.h"
#include "bg_flight.h"

/**
 * @file
 * @brief Aces reads a unit as a metre, and its players fly aircraft. The flight model is the
 * movement's; the server keeps the rest of the aircraft: its engine, which it runs each command, the
 * health of its control surfaces, and whether it has crashed. The statistics carry them to the
 * movement and to the client.
 */

/**
 * @brief The wear, per degree above its maximum temperature and per second, that an overheated
 * engine takes. It loses power at once, as it overheats, and its health over minutes.
 */
#define G_OVERHEAT_WEAR .0002f

/**
 * @brief The wear, per second, that an engine takes detonating at its worst: an over-compressed
 * engine whose altitude throttle is opened too low. Together with the lean mixture's wear, it kills
 * the engine in about ten seconds at full throttle, and it costs its power at once.
 */
#define G_DETONATION_WEAR .05f

/**
 * @brief The health that each point of a bullet's damage takes from the engine, and from a control
 * surface it strikes.
 */
#define G_ENGINE_DAMAGE .004f
#define G_SURFACE_DAMAGE .01f

/**
 * @brief The chance that a bullet striking the engine sets it alight.
 */
#define G_FIRE_CHANCE .08f

/**
 * @brief How long, in milliseconds, an engine that arrives running runs on, whatever the mixture,
 * after its pilot spawns: their first commands were sent before they knew they flew, and carry no
 * levers, which would starve it.
 */
#define G_SPAWN_SETTLE_MILLIS 1500

/**
 * @brief How much of the airframe a point of a bullet's damage breaks, so that it takes some sixty
 * hits on the wings and the fuselage to break it up: fabric and wood took a great many holes.
 */
#define G_AIRFRAME_DAMAGE .0015f

/**
 * @brief The points a pilot scores for an aircraft they did the most harm to, which they are
 * credited with downing however it came down, and for one they did less harm to, an assist.
 */
#define G_KILL_POINTS 5
#define G_ASSIST_POINTS 1

/**
 * @brief The score that ends a match by default, which is twenty kills.
 */
#define G_SCORE_LIMIT 100

/**
 * @brief What a burning engine loses of its health each second, and its pilot of theirs.
 */
#define G_FIRE_WEAR .03f
#define G_FIRE_BURN 5.f

/**
 * @brief The chance each second that a dive past this fraction of the never-exceed speed blows the
 * fire out.
 */
#define G_FIRE_BLOWOUT .5f
#define G_FIRE_BLOWOUT_SPEED .85f

/**
 * @brief The engine's health below which it smokes.
 */
#define G_ENGINE_SMOKE .5f

/**
 * @brief The flare pistol: its flares' speed, their drag, per metre, which lets one fall at no
 * more than 20 m/s, how long each burns, its interval, and the flares.
 */
#define G_FLARE_SPEED 40.f
#define G_FLARE_DRAG .025f
#define G_FLARE_LIFE 8000
#define G_FLARE_INTERVAL 1000
#define G_FLARES 6

/**
 * @brief The 20 lb bombs: each one's damage and blast radius, their drag, per metre, which lets
 * one fall at up to 140 m/s, how long, in milliseconds, one that strikes nothing falls before it
 * is taken from the world, and the interval between them. How many an aircraft carries is its own,
 * `maxBombs`.
 */
#define G_BOMB_DAMAGE 200
#define G_BOMB_RADIUS 30.f
#define G_BOMB_DRAG .0005f
#define G_BOMB_LIFE 30000
#define G_BOMB_INTERVAL 500

/**
 * @brief The structures an airframe breaks up into: the left wings, the right wings and the tail.
 */
#define G_NUM_STRUCTURES 3

/**
 * @brief The skill of the gunners in a player's aircraft, who have no bot's own. A bot pilot's
 * gunners have the bot's.
 */
#define G_GUNNER_SKILL .5f

/**
 * @brief How long, in milliseconds, a gunner rests between bursts, at his worst and his best, and
 * how far past `PM_GUNNER_RANGE`, as a share, he follows a target he has begun a burst at.
 */
#define G_GUNNER_REST_SLOW 1800.f
#define G_GUNNER_REST_FAST 700.f
#define G_GUNNER_FOLLOW 1.15f

/**
 * @brief The half width, in metres, of a teammate's aircraft that a gunner will not fire through.
 */
#define G_GUNNER_FRIEND_WIDTH 10.f

/**
 * @brief A gunner at one of an aircraft's flexible guns, who is an AI: whether he lives, the drum
 * in his gun, and what he is doing. The server alone keeps him.
 */
typedef struct {
  /**
   * @brief His health, from `PM_GUNNER_HEALTH`: the bullets that strike him take it. At zero he is
   * dead, and his gun is silent.
   */
  float health;

  /**
   * @brief The rounds left in his drum.
   */
  int32_t rounds;

  /**
   * @brief The aircraft he is engaging, and when he opens fire on it, after his reaction.
   */
  const GameEntity *target;
  uint32_t aimTime;

  /**
   * @brief The rounds left in his burst, when he fires the next, when he may begin another, and
   * when his drum is changed.
   */
  int32_t burst;
  uint32_t nextShot, restTime, reloadTime;

  /**
   * @brief His error in this burst, in radians: to the right and upward of his aim.
   */
  float errorRight, errorUp;
} GameGunner;

/**
 * @brief The condition of the aircraft a client flies, which the server keeps, and sends in the
 * statistics.
 */
typedef struct {
  int32_t index;
  float rpm;
  float temperature;
  float engine;
  float elevator, ailerons, rudder;
  float fuelBurned;
  float power;

  /**
   * @brief True while the engine burns, the entity that set it alight, and the burns its pilot has
   * taken that do not yet add up to a point of damage.
   */
  bool fire;
  GameEntity *arsonist;
  float burns;

  /**
   * @brief What is left of the airframe, its wings and fuselage, from 1, whole, to 0, broken up.
   */
  float airframe;

  /**
   * @brief The strain that the bullets that struck the airframe put on each structure of it, by the
   * place they struck: the left wings, the right wings and the tail, as `PMoveLostSurfaces` names them,
   * in that order. The airframe breaks up where it was most strained.
   */
  float strain[G_NUM_STRUCTURES];

  /**
   * @brief The structures that have broken away, as `PMoveLostSurfaces`: none while the airframe holds.
   * What is left flies on through the flight model without their lift, control and stability, and
   * its pilot lives, with their own health, until it strikes the ground.
   */
  int32_t broken;

  /**
   * @brief The harm each other client has done it since it spawned, in points of damage, by their
   * number: its death, however it comes, is credited to the one who did the most, and an assist to
   * every other. A teammate's harm is not counted.
   */
  float harm[MAX_CLIENTS];

  /**
   * @brief The gunners at its aircraft's mounts.
   */
  GameGunner gunners[MAX_AIRCRAFT_MOUNTS];

  /**
   * @brief Whether the pilot, dead, asked to fly again, from the respawn menu, as soon as they may.
   */
  bool respawn;

  /**
   * @brief When the pilot may next fire a flare, and release a bomb.
   */
  uint32_t flareTime, bombTime;
} GameAircraftState;

static GameAircraftState aircraft[MAX_CLIENTS];

static void G_RunGunners(GameClient *cl);

/**
 * @brief A bot pilot's mind: the aircraft it hunts, where it patrols, and what it last decided; the
 * flight it flies in, as the leader's wingman, or NULL if it leads or flies alone; and its nature,
 * rolled each time it takes off, so that no two fly alike.
 */
typedef struct {
  const GameEntity *target;
  Vec3 waypoint;
  uint32_t nextDecision;
  Vec3 direction;
  float throttle;
  bool fire;

  /**
   * @brief The leader of the flight the bot is a wingman in, or NULL.
   */
  const GameClient *leader;

  /**
   * @brief How the bot holds its station off its leader.
   */
  PMoveFormation formation;

  /**
   * @brief The time the bot took off, and until when it clears an enemy off a teammate's tail.
   */
  uint32_t spawned, rescueUntil;

  /**
   * @brief Whether the bot has taken off since it last died.
   */
  bool flying;

  /**
   * @brief Its nature: how loosely it holds its station, as a multiple of the usual spacing; how
   * keenly it hunts, which is how far afield it favours a target and how far off it fires; how boldly
   * it picks a target of its own beside its leader's; and whether it flies a line abreast rather than
   * an echelon.
   */
  float spacing, aggression, independence;
  bool abreast;
} GameAiPilot;

static GameAiPilot pilots[MAX_CLIENTS];

static struct {
  GamePrepareMoveHook PrepareMove;
  GamePrepareSpawnHook PrepareSpawn;
  GameClientDidMoveHook ClientDidMove;
  GameWriteStatsHook WriteStats;
  GameWriteScoreHook WriteScore;
  GameLocateDamageHook LocateDamage;
  GameConfigureLevelHook ConfigureLevel;
  GameLevelWillSpawnHook LevelWillSpawn;
  GameCheckCvarsHook CheckCvars;
  GameInitItemHook InitItem;
  GameInitEntityHook InitEntity;
  GameHandleClientCommandHook HandleClientCommand;
  GameClientScoreKillHook ClientScoreKill;
  GameClientWillDisconnectHook ClientWillDisconnect;
  GameClientWillThinkHook ClientWillThink;
  GameFrameDidEndHook FrameDidEnd;
} previous;


static bool installed;

/**
 * @brief The score limit per level: "default" defers to the built-in limit, else the points.
 */
static Cvar *g_scoreLimit;

/**
 * @brief A realism setting: an aid, or a situational aid, that the server allows its pilots, as its
 * `g_allow*` cvar decides. The level requests a value from its map list entry, else its worldspawn,
 * else the built-in, and keeps it as `requested`, so that the cvar can be resolved again as it
 * changes. `allowed` is the value in effect, and `bit` is what it sets in `STAT_REALISM`.
 */
typedef struct {
  const char *name;
  const char *key;
  const char *title;
  GameRealism bit;
  const char *help;
  Cvar *cvar;
  float requested;
  bool allowed;
} GameRealismSetting;

static GameRealismSetting realismSettings[] = {
  {
    .name = "g_allowIcons", .key = "allow_icons", .title = "Icons", .bit = REALISM_ICONS, .allowed = true,
    .help = "Whether the pilots may have markers of the aerodromes and other places, with their distances, on their screens. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowAutoMixture", .key = "allow_auto_mixture", .title = "Automatic mixture", .bit = REALISM_AUTO_MIXTURE, .allowed = true,
    .help = "Whether the pilots' mixture levers may be held at their ideal until they move them. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowAutoRadiator", .key = "allow_auto_radiator", .title = "Automatic radiator", .bit = REALISM_AUTO_RADIATOR, .allowed = true,
    .help = "Whether the pilots' radiators may be held at their automatic setting until they move them. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowAutoLevel", .key = "allow_auto_level", .title = "Auto-level", .bit = REALISM_AUTO_LEVEL, .allowed = true,
    .help = "Whether the pilots may engage the auto-level, which rolls the wings level and holds the flight path level. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowChart", .key = "allow_chart", .title = "Chart", .bit = REALISM_CHART, .allowed = true,
    .help = "Whether the pilots may view the chart of the level, in flight and behind the spawn menu, which without it shows only where they may spawn. \"default\" defers to the level, else 1.",
  },
};

#define NUM_REALISM_SETTINGS (sizeof(realismSettings) / sizeof(realismSettings[0]))

/**
 * @brief A setting of the level's wind. The level requests a value from its map list entry, else its
 * worldspawn, else calm, and keeps it as `requested`, so that the cvar can be resolved again as it
 * changes; see `G_PublishWind`.
 */
typedef struct {
  const char *name;
  const char *key;
  const char *help;
  Cvar *cvar;
  float requested;
  float value;
} GameWindSetting;

enum { WIND_SPEED, WIND_ANGLE, WIND_GUST, WIND_TURBULENCE, NUM_WIND_SETTINGS };

static GameWindSetting windSettings[NUM_WIND_SETTINGS] = {
  [WIND_SPEED] = {
    .name = "g_windSpeed", .key = "wind_speed",
    .help = "The speed of the wind at the surface, in metres per second. \"default\" defers to the level, else calm.",
  },
  [WIND_ANGLE] = {
    .name = "g_windAngle", .key = "wind_angle",
    .help = "The angle that the wind blows toward, in degrees of yaw, as an entity's angle: 0 is east, 90 is north. \"default\" defers to the level, else 0.",
  },
  [WIND_GUST] = {
    .name = "g_windGust", .key = "wind_gust",
    .help = "The peak of the gusts about the wind's speed, in metres per second. \"default\" defers to the level, else none.",
  },
  [WIND_TURBULENCE] = {
    .name = "g_windTurbulence", .key = "wind_turbulence",
    .help = "The peak of the turbulence near the ground, in metres per second. \"default\" defers to the level, else none.",
  },
};

/**
 * @return The aircraft the client asks to fly, by the model their user info's skin names.
 */
static int32_t G_AircraftIndex(const GameClient *cl) {

  char model[MAX_QPATH];
  InfoString_Get(cl->persistent.userInfo, "skin", model, sizeof(model));

  char *slash = Str_FindChar(model, '/');
  if (slash) {
    *slash = '\0';
  }

  return Pm_AircraftIndex(model);
}

/**
 * @brief Sets the wind that the game's moves fly through, and sends it to the clients, whose
 * prediction flies through the same.
 */
static void G_PublishWind(void) {

  const PMoveWind wind = {
    .speed = windSettings[WIND_SPEED].value,
    .angle = windSettings[WIND_ANGLE].value,
    .gust = windSettings[WIND_GUST].value,
    .turbulence = windSettings[WIND_TURBULENCE].value,
  };

  Pm_SetWind(&wind);

  gi.SetConfigString(CS_WIND, va("%g %g %g %g", wind.speed, wind.angle, wind.gust, wind.turbulence));
}

/**
 * @brief Moves the client at the size of their aircraft. A spectator flies at its speed.
 */
static void G_PrepareMove_Aces(GameClient *cl, PMove *pm) {

  previous.PrepareMove(cl, pm);

  Pm_SetWindTime(gameLevel.time);

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);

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
 * @return The team that a class name ending in `_team1` or `_team2` belongs to: the Entente's, the
 * first, and the Central Powers', the second; or NULL for one that ends in neither.
 */
static const GameTeam *G_ClassTeam(const char *classname) {

  const size_t length = Str_Length(classname);
  if (length < 6) {
    return NULL;
  }

  if (!Str_Compare(classname + length - 6, "_team1")) {
    return &gameTeamList[TEAM_RED];
  }

  if (!Str_Compare(classname + length - 6, "_team2")) {
    return &gameTeamList[TEAM_BLUE];
  }

  return NULL;
}

/**
 * @return True if the entity is an aerodrome: `func_aerodrome`, which belongs to no team, or one
 * of its team's, `func_aerodrome_team1` or `func_aerodrome_team2`.
 */
static bool G_IsAerodrome(const GameEntity *ent) {

  const char *classname = ent->classname;
  if (!classname || Str_CompareN(classname, "func_aerodrome", 14)) {
    return false;
  }

  return !classname[14] || G_ClassTeam(classname) != NULL;
}

/**
 * @brief An aerodrome, a `func_aerodrome`: a field its side's aircraft take off from, which its brush
 * bounds, or one aloft, which bounds nothing solid, where they start in the air. A pilot chooses it by
 * its name, by their `spawn` setting, and flies one of the aircraft it keeps, from one of the spawn
 * points that target it.
 */
typedef struct {
  GameEntity *entity;

  /**
   * @brief The side whose it is, by its class, or NULL for one of no side's, which every side's
   * pilots may spawn at.
   */
  const GameTeam *team;

  /**
   * @brief True for one aloft, whose pilots arrive in the air, their engines running.
   */
  bool air;

  char name[MAX_QPATH];

  /**
   * @brief The names of the aircraft it keeps, separated by spaces, or empty for all of its side's.
   */
  char aircraft[MAX_INFO_STRING_VALUE];

  /**
   * @brief The spawn points that target it.
   */
  GameSpawnPoints spawnPoints;
} GameAerodrome;

/**
 * @brief The level's aerodromes, as it spawns, in the order of their `CS_AERODROMES`.
 */
static GameAerodrome aerodromes[MAX_AERODROMES];
static int32_t numAerodromes;

/**
 * @return True if the client may fly the aircraft from the aerodrome: in team play, only one their own
 * side flew, and only one the aerodrome keeps.
 */
static bool G_AircraftAllowed(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index) {

  const GameTeam *team = cl->persistent.team;

  if (!Pm_AircraftAllowed(index, gameLevel.teams && team ? team->id : TEAM_NONE)) {
    return false;
  }

  return !aerodrome || Pm_AircraftKept(aerodrome->aircraft, index);
}

/**
 * @return True if the client may spawn in the aircraft at the aerodrome, and it is armed, or for
 * `armed` false, whether or not it is: a candidate for G_SpawnAircraft to choose.
 */
static bool G_SpawnAircraft_candidate(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index, bool armed) {
  return G_AircraftAllowed(cl, aerodrome, index) && (!armed || Pm_Aircraft(index)->numGuns > 0);
}

/**
 * @return The aircraft the client flies as they spawn at the aerodrome: the one their skin names, if
 * they may fly it from there, or else an armed one that they may, or with none armed any, a bot's at
 * random and a player's the first.
 */
static int32_t G_SpawnAircraft(const GameClient *cl, const GameAerodrome *aerodrome) {

  const int32_t chosen = G_AircraftIndex(cl);
  if (G_AircraftAllowed(cl, aerodrome, chosen)) {
    return chosen;
  }

  for (int32_t armed = 1; armed >= 0; armed--) {

    uint32_t count = 0;
    for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
      if (G_SpawnAircraft_candidate(cl, aerodrome, i, armed)) {
        count++;
      }
    }

    if (!count) {
      continue;
    }

    const uint32_t pick = cl->ai ? RandomRangeu(0, count) : 0;

    uint32_t seen = 0;
    for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
      if (G_SpawnAircraft_candidate(cl, aerodrome, i, armed)) {
        if (seen == pick) {
          return i;
        }
        seen++;
      }
    }
  }

  return chosen;
}

/**
 * @return True if the client may spawn at the aerodrome: it has spawn points, and in team play, it is
 * their side's, or of no side's.
 */
static bool G_AerodromeOpen(const GameClient *cl, const GameAerodrome *aerodrome) {

  if (!aerodrome->spawnPoints.count) {
    return false;
  }

  if (!gameLevel.teams || !cl->persistent.team || !aerodrome->team) {
    return true;
  }

  return aerodrome->team == cl->persistent.team;
}

/**
 * @return The aerodrome the client spawns at: the one their `spawn` setting names, if it is open to
 * them; or else one that is, at random, for a bot, which chooses none, or a pilot whose choice is not
 * open to them, as one of the other side's. NULL for a level with none open to them.
 */
static const GameAerodrome *G_SpawnAerodrome(const GameClient *cl) {

  char choice[MAX_QPATH] = "";
  InfoString_Get(cl->persistent.userInfo, "spawn", choice, sizeof(choice));

  const GameAerodrome *open[MAX_AERODROMES];
  uint32_t count = 0;

  for (int32_t i = 0; i < numAerodromes; i++) {
    const GameAerodrome *aerodrome = &aerodromes[i];

    if (G_AerodromeOpen(cl, aerodrome)) {
      if (!Str_CaseCompare(aerodrome->name, choice)) {
        return aerodrome;
      }
      open[count++] = aerodrome;
    }
  }

  return count ? open[RandomRangeu(0, count)] : NULL;
}

/**
 * @brief The room, in metres, that a spawning aircraft is given between its wingtips and another's: a
 * spawn point with less is taken.
 */
#define G_SPAWN_ROOM 5.f

/**
 * @return The room at the point for an aircraft of the wingspan: the least distance between its wingtips
 * and another flying aircraft's, each taken as a disc of its wingspan, which is less than nothing where
 * they would overlap; or FLT_MAX, with none flying.
 */
static float G_SpawnRoom(const GameClient *cl, const Vec3 point, float span) {

  float room = FLT_MAX;

  G_ForEachClient(other, {
    if (other != cl && other->entity && other->entity->inUse && other->ps.pmState.type == PM_NORMAL) {
      const float reach = .5f * (span + Pm_Wingspan(Pm_Aircraft(aircraft[other->ps.client].index)));
      room = Minf(room, Vec3_Distance(other->entity->s.origin, point) - reach);
    }
  });

  return room;
}

/**
 * @return A spawn point of the aerodrome that has G_SPAWN_ROOM about an aircraft of the wingspan, at
 * random, or NULL with none; and, if `roomiest` is given, the one with the most room, and its room.
 */
static const GameEntity *G_SpawnChoice_free(const GameClient *cl, const GameAerodrome *aerodrome, float span,
                                            const GameEntity **roomiest, float *most) {

  const GameEntity *chosen = NULL;
  uint32_t free = 0;

  for (uint32_t i = 0; i < aerodrome->spawnPoints.count; i++) {
    const GameEntity *spot = aerodrome->spawnPoints.spots[i];
    const float room = G_SpawnRoom(cl, spot->s.origin, span);

    // each free one in turn replaces the one chosen so far, by a chance of one in the free so far
    if (room >= G_SPAWN_ROOM && RandomRangeu(0, ++free) == 0) {
      chosen = spot;
    }

    if (roomiest && room > *most) {
      *most = room;
      *roomiest = spot;
    }
  }

  return chosen;
}

/**
 * @brief Moves the spawn to a spawn point of the aerodrome with G_SPAWN_ROOM about the aircraft's
 * wingtips, from every other aircraft flying; or with none free, to a free one of another aerodrome
 * that is open to the client and keeps the aircraft; or with none of those, to the aerodrome's with the
 * most room: nothing is telefragged in aces. Without an aerodrome, the spawn point already selected
 * stands.
 * @return The aerodrome of the spawn point taken, or NULL for none.
 */
static const GameAerodrome *G_SpawnChoice(const GameClient *cl, const GameAerodrome *aerodrome, int32_t index,
                                          GameClientSpawn *spawn) {

  if (!aerodrome) {
    return NULL;
  }

  const float span = Pm_Wingspan(Pm_Aircraft(index));

  const GameEntity *roomiest = NULL;
  float most = -FLT_MAX;

  const GameAerodrome *taken = aerodrome;
  const GameEntity *spot = G_SpawnChoice_free(cl, aerodrome, span, &roomiest, &most);

  if (!spot) {
    uint32_t others = 0;

    for (int32_t i = 0; i < numAerodromes; i++) {
      const GameAerodrome *other = &aerodromes[i];
      if (other == aerodrome || !G_AerodromeOpen(cl, other) || !G_AircraftAllowed(cl, other, index)) {
        continue;
      }

      const GameEntity *free = G_SpawnChoice_free(cl, other, span, NULL, NULL);
      if (free && RandomRangeu(0, ++others) == 0) {
        spot = free;
        taken = other;
      }
    }
  }

  if (!spot) {
    spot = roomiest;
    taken = aerodrome;
  }

  spawn->origin = spot->s.origin;
  spawn->angles = spot->s.angles;

  return taken;
}

/**
 * @return The realism bits of the settings that the server allows, for `STAT_REALISM`.
 */
static int32_t G_RealismBits(void) {

  int32_t bits = 0;

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    if (realismSettings[i].allowed) {
      bits |= realismSettings[i].bit;
    }
  }

  return bits;
}

/**
 * @brief Writes the client's aircraft to their statistics, which the movement and the client read.
 */
static void G_WriteAircraftStats(GameClient *cl) {

  const GameAircraftState *s = &aircraft[cl->ps.client];

  cl->ps.stats[STAT_AIRCRAFT] = s->index;
  cl->ps.stats[STAT_ENGINE_POWER] = (int16_t) lroundf(s->power * 1000.f);
  cl->ps.stats[STAT_ENGINE_HEALTH] = (int16_t) lroundf(s->engine * 1000.f);
  cl->ps.stats[STAT_ENGINE_RPM] = (int16_t) lroundf(s->rpm);
  cl->ps.stats[STAT_ENGINE_TEMPERATURE] = (int16_t) lroundf(Clampf(s->temperature, -999.f, 999.f) * 10.f);
  cl->ps.stats[STAT_ELEVATOR] = (int16_t) lroundf(s->elevator * 1000.f);
  cl->ps.stats[STAT_AILERONS] = (int16_t) lroundf(s->ailerons * 1000.f);
  cl->ps.stats[STAT_RUDDER] = (int16_t) lroundf(s->rudder * 1000.f);
  cl->ps.stats[STAT_BROKEN] = (int16_t) s->broken;
  cl->ps.stats[STAT_SCORE] = cl->persistent.score;
  cl->ps.stats[STAT_REALISM] = (int16_t) G_RealismBits();

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const float fuel = cl->inventory[AMMO_FUEL] / 10.f;

  cl->ps.stats[STAT_MASS] = (int16_t) lroundf(Pm_AircraftMass(a, fuel, cl->inventory[AMMO_BULLETS], cl->inventory[AMMO_BOMBS]));
}

/**
 * @brief Marks no spawn point: Quetoo rings each team's in its colour, whenever the spawn points are
 * reset, which has no place on an aerodrome or in the sky. Each frame, before it is sent, any ring
 * is taken off again, and the spot is not sent, as an unmarked one is not.
 */
static void G_FrameDidEnd_Aces(void) {

  previous.FrameDidEnd();

  G_ForEachClient(cl, {
    G_RunGunners(cl);

    // a pilot's time aloft, which the scoreboard shows: flying, and off the ground
    if (!cl->persistent.spectator && cl->ps.pmState.type == PM_NORMAL && !(cl->ps.pmState.flags & PMF_ON_GROUND)) {
      cl->persistent.flightTime += QUETOO_TICK_MILLIS;
    }
  });

  for (int32_t t = 0; t < MAX_TEAMS; t++) {
    const GameSpawnPoints *points = &gameTeamList[t].spawnPoints;

    for (size_t i = 0; i < points->count; i++) {
      GameEntity *spot = points->spots[i];

      if (spot->s.trail) {
        spot->s.trail = 0;
        spot->s.color = (Color32) { .rgba = 0 };
        spot->serverFlags = SVF_NO_CLIENT;

        gi.UnlinkEntity(spot);
      }
    }
  }
}

/**
 * @brief An aircraft enters the world whole, its engine warm, and its tanks full, where its pilot
 * chose to spawn, with room about its wingtips, and one that they may fly. It telefrags nothing: an
 * aircraft spawns clear of every other, as near as the spawn points allow.
 */
static void G_PrepareSpawn_Aces(GameClient *cl, GameClientSpawn *spawn) {

  previous.PrepareSpawn(cl, spawn);

  GameAircraftState *s = &aircraft[cl->ps.client];

  const GameAerodrome *aerodrome = G_SpawnAerodrome(cl);
  s->index = G_SpawnAircraft(cl, aerodrome);

  spawn->killBox = false;
  aerodrome = G_SpawnChoice(cl, aerodrome, s->index, spawn);

  // their skin is the aircraft they fly now, which everyone draws them, and their wreck, by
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
  memset(s->harm, 0, sizeof(s->harm));

  for (int32_t i = 0; i < MAX_AIRCRAFT_MOUNTS; i++) {
    const PMoveGun *g = i < a->numMounts ? a->mounts[i].gunType : NULL;
    s->gunners[i] = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = g ? g->drum : 0 };
  }

  pilots[cl->ps.client] = (GameAiPilot) { 0 };

  // the respawn has cleared the statistics, from which the movement reads the aircraft, and they
  // are not written again until the frame ends: without them, the moves until then fly aircraft 0,
  // and settle the new arrival on that one's landing gear, which may bury another's in the ground
  G_WriteAircraftStats(cl);
}

/**
 * @return The fraction of its power that the engine delivers at the temperature: a cold engine runs
 * rough, and a hot one loses power, until it seizes.
 */
static float G_TemperatureEfficiency(const PMoveAircraft *a, float temperature) {

  if (temperature < a->temperatureMin) {
    return Clampf(1.f - (a->temperatureMin - temperature) / (2.f * a->temperatureMin), .5f, 1.f);
  }

  if (temperature > a->temperatureMax) {
    return Clampf(1.f - (temperature - a->temperatureMax) / 50.f, .3f, 1.f);
  }

  return 1.f;
}

/**
 * @brief Runs the aircraft's engine for the command: its speed, its temperature, its fuel, and the
 * wear that abuse does it. Overspeeding it in a dive, letting it overheat, working it hard while it
 * is cold, or running it too lean or too rich, or detonating it, each wears away the power it can deliver.
 */
static void G_RunEngine(GameClient *cl, GameAircraftState *s, const PMoveControls *controls, bool ignition, float dt) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const GameEntity *ent = cl->entity;

  const float altitude = ent->s.origin.z;
  const float speed = Vec3_Length(ent->velocity);
  const float ambient = 15.f - .0065f * altitude;

  // an engine that is firing keeps firing, but one that has stopped, or is only windmilling, catches
  // only with some throttle and a mixture it can light on, and until then it sputters
  const bool catches = s->power > 0.f || Pm_EngineCatches(a, controls, altitude);

  const bool arriving = gameLevel.time - cl->respawnTime < G_SPAWN_SETTLE_MILLIS;
  const bool fed = arriving || Pm_MixtureEfficiency(a, controls, altitude) > 0.f;

  const bool running = ignition && catches && s->engine > 0.f && cl->inventory[AMMO_FUEL] > 0 && fed;

  s->power = running ? s->engine * G_TemperatureEfficiency(a, s->temperature) : 0.f;

  const float output = Pm_EngineOutput(a, controls, altitude, s->power);

  s->rpm = Pm_EngineSpool(a, s->rpm, running, output, speed, dt);

  // a lean mixture burns hotter, and a rich one cooler
  const float ideal = Pm_IdealMixture(a, altitude);
  const float mixture = Pm_Mixture(a, controls, altitude);
  const float lean = Maxf(0.f, ideal - mixture);
  const float rich = Maxf(0.f, mixture - ideal);

  const float load = running ? .1f + .9f * output : 0.f;
  const float burn = load * (1.f + 3.f * lean) * Maxf(.5f, 1.f - rich);

  const PMoveEngine *e = a->powerplant;
  assert(e);

  float heat, cooling;
  if (a->engine != PM_ENGINE_INLINE) {
    heat = e->heat * burn;
    cooling = e->cooling * (e->airflow + e->spinAirflow * s->rpm / a->rpmMax + e->speedAirflow * speed / a->maxSpeed);
  } else {
    heat = e->heat * burn;
    cooling = e->cooling * (e->airflow + speed / a->maxSpeed) * (.15f + .85f * controls->radiator);
  }

  s->temperature += (heat - cooling * (s->temperature - ambient)) * dt;

  // the fuel is in decilitres, so that the largest tank fits an int16_t, and burned a fraction at a time
  if (running) {
    s->fuelBurned += 10.f * e->fuelBurn * a->power * output / 3600.f * dt;

    const int16_t burned = (int16_t) s->fuelBurned;
    s->fuelBurned -= burned;
    cl->inventory[AMMO_FUEL] = Maxi(0, cl->inventory[AMMO_FUEL] - burned);
  }

  float wear = 0.f;

  if (s->rpm > a->rpmMax) {
    wear += .4f * (s->rpm / a->rpmMax - 1.f);
  }

  if (s->temperature > a->temperatureMax) {
    wear += G_OVERHEAT_WEAR * (s->temperature - a->temperatureMax);
  }

  if (s->temperature < a->temperatureMin && output > .5f) {
    wear += .0005f * (a->temperatureMin - s->temperature) * 2.f * (output - .5f);
  }

  if (lean > .05f && output > .5f) {
    wear += .2f * (lean - .05f) * output;
  }

  if (rich > .15f) {
    wear += .05f * (rich - .15f);
  }

  if (running) {
    wear += G_DETONATION_WEAR * Pm_Detonation(a, controls, altitude);
  }

  // a god's engine runs hot and loses power as any other, but never wears
  if (!(ent->flags & FL_GOD_MODE)) {
    s->engine = Maxf(0.f, s->engine - wear * dt);
  }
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
 * @brief Burns the engine, and its pilot, until a fast enough dive blows the fire out. The burns are
 * credited to whoever set it alight.
 */
static void G_RunFire(GameClient *cl, GameAircraftState *s, float dt) {

  if (!s->fire) {
    return;
  }

  GameEntity *ent = cl->entity;
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  if (!(ent->flags & FL_GOD_MODE)) {
    s->engine = Maxf(0.f, s->engine - G_FIRE_WEAR * dt);
  }

  if (Vec3_Length(ent->velocity) > G_FIRE_BLOWOUT_SPEED * a->vne && Randomf() < G_FIRE_BLOWOUT * dt) {
    s->fire = false;
    return;
  }

  if (ent->dead) {
    return;
  }

  s->burns += G_FIRE_BURN * dt;
  if (s->burns < 1.f) {
    return;
  }

  const int32_t damage = (int32_t) s->burns;
  s->burns -= damage;

  GameEntity *arsonist = s->arsonist && s->arsonist->inUse ? s->arsonist : NULL;

  G_Damage(&(GameDamage) {
    .target = ent,
    .attacker = arsonist,
    .dir = Vec3_Up(),
    .point = ent->s.origin,
    .damage = damage,
    .flags = DMG_NO_ARMOR,
    .mod = MOD_FIREBALL,
  });
}

/**
 * @brief Gives the client's aircraft its parts' boxes in the world: each box's centre, its axes, and
 * its half extents along them.
 */
static void G_AircraftBoxes(const GameClient *cl, const PMoveAircraft *a, Vec3 *centers, Vec3 axes[3], Vec3 *extents) {

  Vec3 forward, right, up;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, &right, &up);

  axes[0] = forward;
  axes[1] = Vec3_Negate(right);
  axes[2] = up;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const Vec3 c = Box3_Center(a->hitBoxes[i]);

    Vec3 center = Vec3_Fmaf(cl->ps.pmState.origin, c.x, axes[0]);
    center = Vec3_Fmaf(center, c.y, axes[1]);
    centers[i] = Vec3_Fmaf(center, c.z, axes[2]);

    extents[i] = Vec3_Scale(Box3_Size(a->hitBoxes[i]), .5f);
  }
}

/**
 * @return True if the oriented boxes overlap, by the separating axis test: they do unless some
 * axis of either, or some cross of an axis of each, separates their projections.
 */
static bool G_BoxesOverlap(const Vec3 ca, const Vec3 aa[3], const Vec3 ea, const Vec3 cb, const Vec3 ab[3], const Vec3 eb) {

  const Vec3 d = Vec3_Subtract(cb, ca);

  Vec3 tests[15];
  int32_t count = 0;

  for (int32_t i = 0; i < 3; i++) {
    tests[count++] = aa[i];
    tests[count++] = ab[i];
  }

  for (int32_t i = 0; i < 3; i++) {
    for (int32_t j = 0; j < 3; j++) {
      const Vec3 cross = Vec3_Cross(aa[i], ab[j]);
      if (Vec3_Length(cross) > .0001f) {
        tests[count++] = Vec3_Normalize(cross);
      }
    }
  }

  for (int32_t i = 0; i < count; i++) {
    const Vec3 l = tests[i];

    const float ra = ea.x * fabsf(Vec3_Dot(aa[0], l)) + ea.y * fabsf(Vec3_Dot(aa[1], l)) + ea.z * fabsf(Vec3_Dot(aa[2], l));
    const float rb = eb.x * fabsf(Vec3_Dot(ab[0], l)) + eb.y * fabsf(Vec3_Dot(ab[1], l)) + eb.z * fabsf(Vec3_Dot(ab[2], l));

    if (fabsf(Vec3_Dot(d, l)) > ra + rb) {
      return false;
    }
  }

  return true;
}

static void G_AircraftCrash(const Vec3 origin, int32_t entity);

/**
 * @brief Two aircraft meet in the air: they tangle, with a burst of flame where they met, and fall
 * together, sharing what momentum they had, and both their pilots die. Their wrecks fall until they
 * strike the ground, as any other.
 */
static void G_AircraftCollide(GameClient *a, GameClient *b) {

  const float ma = Pm_Aircraft(aircraft[a->ps.client].index)->mass;
  const float mb = Pm_Aircraft(aircraft[b->ps.client].index)->mass;

  const Vec3 momentum = Vec3_Add(Vec3_Scale(a->entity->velocity, ma), Vec3_Scale(b->entity->velocity, mb));
  const Vec3 shared = Vec3_Scale(momentum, 1.f / (ma + mb));

  G_AircraftCrash(Vec3_Mix(a->entity->s.origin, b->entity->s.origin, .5f), -1);

  GameClient *pilots[] = { a, b };
  for (size_t i = 0; i < lengthof(pilots); i++) {
    GameEntity *ent = pilots[i]->entity;
    ent->velocity = shared;

    if (!ent->dead) {
      G_Damage(&(GameDamage) {
        .target = ent,
        .dir = Vec3_Down(),
        .point = ent->s.origin,
        .damage = INT16_MAX,
        .flags = DMG_NO_ARMOR | DMG_NO_GOD,
        .mod = MOD_FALLING,
      });
    }
  }
}

/**
 * @brief Wrecks the client's aircraft and the first other that one of its parts meets one of theirs:
 * a collision in the air.
 */
static void G_CollideAircraft(GameClient *cl) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);

  Vec3 centersA[MAX_AIRCRAFT_HIT_BOXES], axesA[3], extentsA[MAX_AIRCRAFT_HIT_BOXES];
  bool boxed = false;

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    GameClient *other = ge.clients[i];

    if (other == cl || !other->entity || !other->entity->inUse || other->ps.pmState.type != PM_NORMAL) {
      continue;
    }

    if (other->ps.pmState.flags & PMF_CRASHED) {
      continue;
    }

    const PMoveAircraft *b = Pm_Aircraft(aircraft[other->ps.client].index);

    if (Vec3_Distance(cl->ps.pmState.origin, other->ps.pmState.origin) > a->radius + b->radius) {
      continue;
    }

    if (!boxed) {
      G_AircraftBoxes(cl, a, centersA, axesA, extentsA);
      boxed = true;
    }

    Vec3 centersB[MAX_AIRCRAFT_HIT_BOXES], axesB[3], extentsB[MAX_AIRCRAFT_HIT_BOXES];
    G_AircraftBoxes(other, b, centersB, axesB, extentsB);

    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      for (int32_t k = 0; k < b->numHitBoxes; k++) {
        if (G_BoxesOverlap(centersA[j], axesA, extentsA[j], centersB[k], axesB, extentsB[k])) {
          G_AircraftCollide(cl, other);
          return;
        }
      }
    }
  }
}

/**
 * @return The control surfaces and structures the aircraft has lost: those with nothing left of them,
 * shot away or torn off, and the surfaces that its broken structures carried, which everyone sees gone.
 */
static int32_t G_LostSurfaces(const GameAircraftState *s) {
  return Pm_LostWithStructures((s->elevator <= 0.f ? PM_LOST_ELEVATOR : 0) |
                               (s->ailerons <= 0.f ? PM_LOST_AILERONS : 0) |
                               (s->rudder <= 0.f ? PM_LOST_RUDDER : 0) | s->broken);
}

static void G_FireFlarePistol(GameClient *cl, GameAircraftState *s, const PMoveCmd *cmd);
static void G_DropBomb(GameClient *cl, GameAircraftState *s);

/**
 * @brief Runs the client's aircraft for the command they flew, fires the flares and drops the bombs
 * it was asked to, and kills a pilot who crashed it.
 */
static void G_ClientDidMove_Aces(GameClient *cl, const PMoveCmd *cmd) {

  previous.ClientDidMove(cl, cmd);

  // a dead pilot's aircraft is their wreck, which falls on its own
  if (cl->ps.pmState.type != PM_NORMAL || cl->entity->dead) {
    return;
  }

  GameEntity *ent = cl->entity;
  GameAircraftState *s = &aircraft[cl->ps.client];

  const PMoveControls controls = Pm_Controls(cmd);
  const float dt = cmd->msec / 1000.f;

  G_RunEngine(cl, s, &controls, Pm_Ignition(Pm_Aircraft(s->index), cmd->buttons), dt);
  G_RunAirframe(cl, s, dt);
  G_RunFire(cl, s, dt);

  G_FireFlarePistol(cl, s, cmd);
  G_DropBomb(cl, s);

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
 * @brief Writes the client's scoreboard entry: their assists, and their time aloft, in minutes, beside
 * the points, the kills, which are frags, and the deaths that every module's carries.
 */
static void G_WriteScore_Aces(const GameClient *cl, GameScore *s) {

  previous.WriteScore(cl, s);

  s->assists = (uint16_t) Mini(cl->persistent.assists, UINT16_MAX);
  s->flightTime = (uint16_t) Mini(cl->persistent.flightTime / 60000, UINT16_MAX);
}

/**
 * @brief Writes the common statistics, and the client's aircraft.
 */
static void G_WriteStats_Aces(GameClient *cl) {

  previous.WriteStats(cl);

  G_WriteAircraftStats(cl);
}

/**
 * @brief Fills `zones` with the parts of the flying aircraft that an attack along the direction
 * passes through, in the order it meets them: on through each, as a bullet goes on through fabric
 * and wood and the pilot, until the engine's block stops it, or out the other side. The fuselage
 * and the wings enclose the other parts, and are struck only where the attack meets none of those.
 * @return The number of parts it strikes, or 0 if it passes through the gaps between them.
 */
static int32_t G_AircraftZones(const GameEntity *target, const Vec3 point, const Vec3 dir, PMoveZone *zones) {

  if (Vec3_Equal(dir, Vec3_Zero())) {
    return 0;
  }

  const PMoveAircraft *a = Pm_Aircraft(aircraft[target->client->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(target->s.angles, &forward, &right, &up);

  // the line through the aircraft, from well before it to well beyond it, in its own space
  const float reach = 2.f * Box3_Radius(target->bounds) + 1.f;
  const Vec3 line = Vec3_Normalize(dir);

  const Vec3 start = Vec3_Subtract(Vec3_Fmaf(point, -reach, line), target->s.origin);
  const Vec3 end = Vec3_Subtract(Vec3_Fmaf(point, reach, line), target->s.origin);

  const Vec3 localStart = MakeVec3(Vec3_Dot(start, forward), -Vec3_Dot(start, right), Vec3_Dot(start, up));
  const Vec3 localEnd = MakeVec3(Vec3_Dot(end, forward), -Vec3_Dot(end, right), Vec3_Dot(end, up));

  float fractions[MAX_AIRCRAFT_HIT_BOXES];
  PMoveZone parts[MAX_AIRCRAFT_HIT_BOXES];
  int32_t numParts = 0;
  bool airframe = false;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const float fraction = Box3_RayFraction(localStart, localEnd, a->hitBoxes[i]);
    if (fraction >= 1.f) {
      continue;
    }

    if (a->hitZones[i] == PM_ZONE_AIRFRAME) {
      airframe = true;
      continue;
    }

    // in the order the line meets them
    int32_t j = numParts++;
    for (; j > 0 && fractions[j - 1] > fraction; j--) {
      fractions[j] = fractions[j - 1];
      parts[j] = parts[j - 1];
    }
    fractions[j] = fraction;
    parts[j] = a->hitZones[i];
  }

  int32_t count = 0;
  for (int32_t i = 0; i < numParts; i++) {
    zones[count++] = parts[i];
    if (parts[i] == PM_ZONE_ENGINE) {
      break;
    }
  }

  if (!count && airframe) {
    zones[count++] = PM_ZONE_AIRFRAME;
  }

  return count;
}

/**
 * @brief Debris where a bullet strikes an aircraft, and the end of its tracer, which the client game
 * knows by the bullet's number.
 */
static void G_AircraftHit(const GameEntity *bullet, const Vec3 point, const Vec3 normal) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_HIT);
  gi.WriteShort(bullet ? bullet->s.number : -1);
  gi.WritePosition(point);
  gi.WriteDir(normal);
  gi.Multicast(point, MULTICAST_PHS);
}

/**
 * @brief An aircraft crashing: a burst of flame and smoke, where it struck, and the wreck that it
 * leaves, or -1 for two that struck each other, which scatters its wings and its tail.
 */
static void G_AircraftCrash(const Vec3 origin, int32_t entity) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_CRASH);
  gi.WritePosition(origin);
  gi.WriteShort(entity);
  gi.Multicast(origin, MULTICAST_PHS);
}

/**
 * @brief The structure of the airframe that an attack at the point strikes, from where it strikes it, in
 * the aircraft's space: aft of the tail's own parts, the tail; otherwise the wings on the side it is on,
 * and the fuselage's centre, which is on neither, a side by chance.
 * @return The index of the structure, in the order of `GameAircraftState::strain`.
 */
static int32_t G_AircraftStructure(const GameEntity *target, const Vec3 point) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft[target->client->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(target->s.angles, &forward, &right, &up);

  const Vec3 d = Vec3_Subtract(point, target->s.origin);
  const Vec3 local = MakeVec3(Vec3_Dot(d, forward), -Vec3_Dot(d, right), Vec3_Dot(d, up));

  // the tail begins where the boxes of its elevator and rudder do
  float tail = -FLT_MAX;
  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_ELEVATOR || a->hitZones[i] == PM_ZONE_RUDDER) {
      tail = Maxf(tail, a->hitBoxes[i].maxs.x);
    }
  }

  if (local.x < tail) {
    return 2;
  }

  if (fabsf(local.y) < .1f) {
    return Randomf() < .5f ? 0 : 1;
  }

  return local.y > 0.f ? 0 : 1;
}

/**
 * @brief Breaks the aircraft's airframe up where it was most strained: the structure fails and
 * separates, and the aircraft flies on without it, through the flight model, which it can not be
 * flown out of. Its surfaces go with it, and its pilot lives, with their own health, until what is
 * left strikes the ground.
 * @param last The structure the last hit struck, which wins a tie.
 */
static void G_AircraftBreakUp(GameAircraftState *s, int32_t last) {

  int32_t structure = last;
  for (int32_t i = 0; i < G_NUM_STRUCTURES; i++) {
    if (s->strain[i] > s->strain[structure]) {
      structure = i;
    }
  }

  static const int32_t bits[G_NUM_STRUCTURES] = { PM_LOST_WING_LEFT, PM_LOST_WING_RIGHT, PM_LOST_TAIL };
  s->broken |= bits[structure];

  if (structure == 2) {
    s->elevator = s->rudder = 0.f;
  } else {
    s->ailerons = 0.f;
  }
}

/**
 * @brief Kite balloons: placed by `misc_balloon`, they hang over the lines on their tethers, which
 * the winch at the foot of each hauls them up on. A bullet that strikes one damages it, and sets it
 * alight by chance, as a bomb's blast does for certain; there is no incendiary ammunition to model, but
 * a balloon of hydrogen needed little to burn. It burns from the top, drops its observer by parachute,
 * and falls, burning, onto the ground, where it crashes. Its downing scores for the pilot who did it the
 * most harm, and a replacement is hauled up, after a delay.
 */

/**
 * @brief How high, in metres, a balloon hangs above the ground at its origin. Its health is the
 * movement's, PM_BALLOON_HEALTH.
 */
#define G_BALLOON_HEIGHT 1000.f

/**
 * @brief The points a pilot scores for downing an enemy balloon: three fifths of what an aircraft,
 * which shoots back, is worth. A balloon of their own side costs them a kill's.
 */
#define G_BALLOON_POINTS 3

/**
 * @brief How long, in milliseconds, a balloon burns before it falls, still on its tether; how long
 * its wreck burns where it crashed; and how long after it crashes, not after it ignites, the winch
 * begins to haul up its replacement, which the movement's PM_BALLOON_HAUL_SPEED takes about three and a
 * half minutes to raise a kilometre.
 */
#define G_BALLOON_BURN_MILLIS 3000
#define G_BALLOON_WRECK_MILLIS 25000
#define G_BALLOON_RESPAWN_MILLIS 120000

/**
 * @brief The speed, in metres per second, an observer's parachute lowers him at, and how long, in
 * milliseconds, it flies before it is taken from the world, whatever it has met.
 */
#define G_BALLOON_CHUTE_SPEED 6.f
#define G_BALLOON_CHUTE_LIFE 300000

/**
 * @brief How long, in milliseconds, a balloon takes to burn black, for its model's colour.
 */
#define G_BALLOON_CHAR_MILLIS 12000

typedef enum {
  G_BALLOON_HANGING, // at its tether, swaying
  G_BALLOON_RISING, // a new one, hauled up from its winch
  G_BALLOON_BURNING, // alight, still on its tether
  G_BALLOON_FALLING, // alight, and fallen free
  G_BALLOON_WRECK, // burning where it crashed
  G_BALLOON_DOWN, // gone, until its replacement is hauled up
} GameBalloonState;

/**
 * @brief A balloon's own state, which the entity has no room for: its side, where its winch is and
 * where it hangs, how it is turned, and the harm each client has done it, for the credit.
 */
typedef struct {
  GameEntity *ent;
  GameBalloonState state;
  const GameTeam *team;
  Vec3 ground, rest;
  float heading, phase, fall;
  int32_t model;
  uint32_t time, respawn;
  float harm[MAX_CLIENTS];
} GameBalloon;

#define G_MAX_BALLOONS 16
static GameBalloon balloons[G_MAX_BALLOONS];

static void G_Balloon_Think(GameEntity *ent);
static void G_ScorePoints(GameClient *cl, int32_t points);

/**
 * @return The balloon that the entity is, or NULL.
 */
static GameBalloon *G_Balloon(const GameEntity *ent) {

  if (ent->Think != G_Balloon_Think) {
    return NULL;
  }

  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    if (balloons[i].ent == ent) {
      return &balloons[i];
    }
  }

  return NULL;
}

/**
 * @return True if the balloon is in the air, and may be shot at.
 */
static bool G_Balloon_IsFlying(const GameBalloon *b) {
  return b->state == G_BALLOON_HANGING || b->state == G_BALLOON_RISING;
}

/**
 * @brief Hangs the balloon where it swings, about the point: a balloon on its way up sways as one at
 * its tether.
 */
static void G_Balloon_Sway(GameBalloon *b, const Vec3 point) {

  Vec3 angles;
  const Vec3 offset = Pm_BalloonSway(gameLevel.time, b->phase, &angles);

  b->ent->s.origin = Vec3_Add(point, offset);
  b->ent->s.angles = Vec3_Add(MakeVec3(0.f, b->heading, 0.f), angles);

  gi.LinkEntity(b->ent);
}

/**
 * @brief The observer floats down on his parachute, drifting on the wind, until he lands, and goes.
 */
static void G_Balloon_ChuteThink(GameEntity *ent) {

  const float dt = QUETOO_TICK_SECONDS;

  if (gameLevel.time - ent->timestamp > G_BALLOON_CHUTE_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  const float t = (gameLevel.time - ent->timestamp) / 1000.f;

  // he swings beneath his canopy, and the wind takes him
  ent->s.angles.x = 4.f * sinf(t * 1.3f);
  ent->s.angles.z = 7.f * sinf(t * 1.1f + ent->s.number);

  ent->velocity.x = Mixf(ent->velocity.x, ent->avelocity.x, Minf(1.f, dt * .2f));
  ent->velocity.y = Mixf(ent->velocity.y, ent->avelocity.y, Minf(1.f, dt * .2f));
  ent->velocity.z = Mixf(ent->velocity.z, -G_BALLOON_CHUTE_SPEED, Minf(1.f, dt * 1.5f));

  const Vec3 end = Vec3_Fmaf(ent->s.origin, dt, ent->velocity);
  const CollisionTrace tr = gi.Trace(ent->s.origin, end, Box3_Zero(), ent, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);

  if (tr.fraction < 1.f || tr.startSolid) {
    G_FreeEntity(ent);
    return;
  }

  ent->s.origin = end;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(ent);
}

/**
 * @brief The observer jumps from the basket as the balloon ignites. His parachute is an entity, drawn
 * as its model.
 */
static void G_Balloon_Jump(const GameBalloon *b) {

  const GameEntity *ent = b->ent;

  Vec3 up;
  Vec3_Vectors(ent->s.angles, NULL, NULL, &up);

  GameEntity *chute = G_AllocEntity("balloon_observer");

  chute->s.model1 = gi.ModelIndex("models/mapobjects/balloon/parachute.obj");
  chute->s.origin = Vec3_Fmaf(ent->s.origin, -10.f, up);
  chute->s.angles = MakeVec3(0.f, RandomRangef(0.f, 360.f), 0.f);
  chute->bounds = MakeBox3(MakeVec3(-3.6f, -3.6f, 0.f), MakeVec3(3.6f, 3.6f, 10.f));
  chute->solid = SOLID_NOT;
  chute->moveType = MOVE_TYPE_NONE;
  chute->timestamp = gameLevel.time;

  // he falls like a stone for a moment, as the canopy opens, and drifts off with the wind
  chute->velocity = MakeVec3(0.f, 0.f, -2.f);
  chute->avelocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), 0.f);

  chute->Think = G_Balloon_ChuteThink;
  chute->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(chute);
}

/**
 * @brief Scores the balloon's downing. The pilot who did it the most harm is credited, with its points
 * if it was the enemy's, and every other enemy pilot who harmed it with an assist's. If it was their own
 * side's, it costs them what a team kill does.
 */
static void G_Balloon_Score(const GameBalloon *b) {

  const int32_t credit = Pm_BalloonCredit(b->harm, MAX_CLIENTS);
  if (credit < 0) {
    return;
  }

  GameClient *cl = ge.clients[credit];
  if (!cl->inUse) {
    return;
  }

  if (b->team && cl->persistent.team == b->team) {
    cl->persistent.frags--;
    G_ScorePoints(cl, -G_KILL_POINTS);
    gi.BroadcastPrint(PRINT_HIGH, "%s burned their own side's balloon\n", cl->persistent.netName);
    return;
  }

  G_ScorePoints(cl, G_BALLOON_POINTS);
  gi.BroadcastPrint(PRINT_HIGH, "%s burned an enemy balloon\n", cl->persistent.netName);

  G_ForEachClient(other, {
    if (other != cl && b->harm[other->ps.client] > 0.f && (!b->team || other->persistent.team != b->team)) {
      G_ScorePoints(other, G_ASSIST_POINTS);
      other->persistent.assists++;
    }
  });
}

/**
 * @brief Sets the balloon alight: its tether burns through, its observer jumps, and its downing is
 * scored, for it can not be saved.
 */
static void G_Balloon_Ignite(GameBalloon *b) {

  GameEntity *ent = b->ent;

  b->state = G_BALLOON_BURNING;
  b->time = gameLevel.time;

  ent->s.effects = EF_ENGINE_FIRE;
  ent->s.termination = Vec3_Zero();
  ent->solid = SOLID_NOT;
  ent->takeDamage = false;

  gi.LinkEntity(ent);

  G_Balloon_Score(b);
  G_Balloon_Jump(b);
}

/**
 * @brief A hit on a balloon, which the damage that reaches it is spent on: the bullet's debris, the
 * harm to be credited to whoever did it, and the fire that it may set. A blast sets it alight at once.
 * Nothing of the damage is left for the generic code: a balloon has no pain, and bleeds nothing.
 */
static void G_Balloon_Damage(GameBalloon *b, GameDamage *dmg) {

  GameEntity *ent = b->ent;
  const GameClient *attacker = dmg->attacker ? dmg->attacker->client : NULL;

  const int32_t damage = dmg->damage;
  dmg->damage = 0;

  if (!G_Balloon_IsFlying(b)) {
    return;
  }

  if (attacker && damage > 0) {
    b->harm[attacker->ps.client] += damage;
  }

  G_AircraftHit(dmg->inflictor, dmg->point, dmg->normal);

  // it burns when its health is gone, by bullets or a blast alike
  ent->health -= damage;

  if (ent->health <= 0) {
    G_Balloon_Ignite(b);
  }
}

/**
 * @brief The balloon strikes the ground: it stops where it struck, a burst of flame goes up, and the
 * wreck burns on, until the winch hauls up another.
 */
static void G_Balloon_Crash(GameBalloon *b) {

  GameEntity *ent = b->ent;

  const CollisionTrace tr = gi.Trace(ent->s.origin, Vec3_Fmaf(ent->s.origin, -60.f, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);
  const Vec3 point = tr.fraction < 1.f ? tr.end : ent->s.origin;

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_BALLOON_CRASH);
  gi.WritePosition(point);
  gi.Multicast(point, MULTICAST_PHS);

  b->state = G_BALLOON_WRECK;
  b->time = gameLevel.time;
  b->respawn = gameLevel.time + G_BALLOON_RESPAWN_MILLIS;

  // what is left is a fire on the ground, which has no model: its fabric is ash
  ent->s.model1 = 0;
  ent->s.origin = point;
  ent->s.angles = Vec3_Zero();
  ent->s.animation1 = 0;
  ent->velocity = Vec3_Zero();
  ent->bounds = Box3_Zero();

  gi.LinkEntity(ent);
}

/**
 * @brief A balloon falls, burning, as fast as gravity and the air allow, turning as it comes, until it
 * strikes something.
 */
static void G_Balloon_Fall(GameBalloon *b) {

  GameEntity *ent = b->ent;
  const float dt = QUETOO_TICK_SECONDS;

  b->fall = Pm_BalloonFall(b->fall, dt);

  // it settles nose down, as the fabric above it burns away, and turns
  ent->s.angles.x = Minf(ent->s.angles.x + 18.f * dt, 50.f);
  ent->s.angles.y = ClampEuler(ent->s.angles.y + 22.f * dt);
  ent->s.angles.z = ClampEuler(ent->s.angles.z + 30.f * dt);

  const Vec3 end = Vec3_Fmaf(ent->s.origin, dt, MakeVec3(ent->velocity.x, ent->velocity.y, -b->fall));
  const CollisionTrace tr = gi.Trace(ent->s.origin, end, Box3f(9.f, 9.f, 9.f), ent, CONTENTS_MASK_SOLID);

  ent->s.origin = tr.end;

  if (tr.fraction < 1.f || tr.startSolid) {
    G_Balloon_Crash(b);
  } else {
    gi.LinkEntity(ent);
  }
}

/**
 * @brief The winch hauls up a new balloon, whole and unburnt, from the ground.
 */
static void G_Balloon_Respawn(GameBalloon *b) {

  GameEntity *ent = b->ent;

  memset(b->harm, 0, sizeof(b->harm));

  b->state = G_BALLOON_RISING;
  b->time = gameLevel.time;
  b->fall = 0.f;

  ent->serverFlags &= ~SVF_NO_CLIENT;
  ent->s.model1 = b->model;
  ent->s.effects = 0;
  ent->s.animation1 = 0;
  ent->s.termination = b->ground;
  ent->bounds = MakeBox3(MakeVec3(-PM_BALLOON_HALF_WIDTH, -PM_BALLOON_HALF_WIDTH, -PM_BALLOON_BELOW),
                         MakeVec3(PM_BALLOON_HALF_WIDTH, PM_BALLOON_HALF_WIDTH, PM_BALLOON_ABOVE));
  ent->solid = SOLID_DEAD;
  ent->health = ent->maxHealth;
  ent->takeDamage = true;
  ent->velocity = Vec3_Zero();

  G_Balloon_Sway(b, Vec3_Fmaf(b->ground, PM_BALLOON_CLEARANCE, Vec3_Up()));
}

/**
 * @brief A balloon's tick, by what it is doing.
 */
static void G_Balloon_Think(GameEntity *ent) {

  GameBalloon *b = G_Balloon(ent);
  if (!b) {
    return;
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  const uint32_t elapsed = gameLevel.time - b->time;

  switch (b->state) {
    case G_BALLOON_HANGING:
      G_Balloon_Sway(b, b->rest);
      break;

    case G_BALLOON_RISING: {
      const float climb = b->rest.z - b->ground.z;
      Vec3 point = Vec3_Fmaf(b->ground, Pm_BalloonClimb(elapsed, climb), Vec3_Up());
      if (point.z >= b->rest.z) {
        point = b->rest;
        b->state = G_BALLOON_HANGING;
      }
      G_Balloon_Sway(b, point);
      break;
    }

    case G_BALLOON_BURNING:
      G_Balloon_Sway(b, b->rest);
      ent->s.animation1 = (uint8_t) Mini(255, elapsed * 255 / G_BALLOON_CHAR_MILLIS);

      if (elapsed > G_BALLOON_BURN_MILLIS) {
        b->state = G_BALLOON_FALLING;
        b->fall = 0.f;
        ent->velocity = MakeVec3(RandomRangef(-1.5f, 1.5f), RandomRangef(-1.5f, 1.5f), 0.f);
      }
      break;

    case G_BALLOON_FALLING:
      ent->s.animation1 = (uint8_t) Mini(255, (G_BALLOON_BURN_MILLIS + elapsed) * 255 / G_BALLOON_CHAR_MILLIS);
      G_Balloon_Fall(b);
      break;

    case G_BALLOON_WRECK:
      ent->s.animation1 = (uint8_t) (255 - Mini(255, elapsed * 255 / G_BALLOON_WRECK_MILLIS));
      if (elapsed > G_BALLOON_WRECK_MILLIS) {
        b->state = G_BALLOON_DOWN;
        ent->s.effects = 0;
        ent->serverFlags |= SVF_NO_CLIENT;
        gi.UnlinkEntity(ent);
      }
      break;

    case G_BALLOON_DOWN:
      if (gameLevel.time >= b->respawn) {
        G_Balloon_Respawn(b);
      }
      break;
  }
}

/*QUAKED misc_balloon (0 .5 .5) (-12 -12 -6) (12 12 5)
 Aces: a kite balloon, a Caquot type 28 m long, that hangs over the lines at the end of its tether, to be shot down in flames. Place it anywhere over the ground it is to hang above, with its origin higher than the highest terrain beneath it: the game finds the ground beneath it, and hangs the balloon above that. This one belongs to no side, wears no mark, and scores for any pilot who brings it down; misc_balloon_team1 is the Entente's, with the British roundel, and misc_balloon_team2 the Central Powers', with the Iron Cross. A bullet that strikes it damages it, and about twenty-five of them burn it, as a bomb does at once; it burns from the top, its observer jumps by parachute, and it falls, burning, and crashes in a great fire. Downing it scores for the pilot who did it the most harm, three points, and an assist's for any other enemy pilot who harmed it, and costs a pilot who burns their own side's what a team kill does. Two minutes after it crashes, its winch hauls up another, which takes about three and a half minutes to reach its height, and may be shot while it rises.

 -------- Keys --------
 height : How high, in metres, it hangs above the ground beneath its origin (default 1000).
 health : How much damage it takes before it burns (default 250; a bullet does 10, give or take a quarter).
 angle : The heading its nose points, which is into the wind (default 180).
*/
static void G_misc_balloon(GameEntity *ent, const GameTeam *team) {

  // an entry of an earlier level, or of this entity's own, is not this balloon's
  GameBalloon *b = NULL;
  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    if (balloons[i].ent == ent) {
      memset(&balloons[i], 0, sizeof(balloons[i]));
    }
  }
  for (int32_t i = 0; i < G_MAX_BALLOONS && !b; i++) {
    if (!balloons[i].ent || !balloons[i].ent->inUse || balloons[i].ent->Think != G_Balloon_Think) {
      b = &balloons[i];
    }
  }

  if (!b) {
    G_Warn("Too many balloons: %s @ %s\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return;
  }

  memset(b, 0, sizeof(*b));
  b->ent = ent;

  b->team = team;

  const Entity *height = gi.EntityValue(ent->def, "height");
  const Entity *health = gi.EntityValue(ent->def, "health");
  const Entity *angle = gi.EntityValue(ent->def, "angle");

  // its winch is on the ground beneath it, and it hangs above that
  const Vec3 origin = ent->s.origin;
  const CollisionTrace tr = gi.Trace(origin, Vec3_Fmaf(origin, -8000.f, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);
  if (tr.fraction == 1.f || tr.startSolid) {
    G_Warn("%s @ %s has no ground beneath it\n", ent->classname, vtos(origin));
  }

  b->ground = tr.fraction < 1.f && !tr.startSolid ? tr.end : origin;
  b->rest = Vec3_Fmaf(b->ground, (height->parsed & ENTITY_FLOAT) && height->value > 0.f ? height->value : G_BALLOON_HEIGHT, Vec3_Up());
  b->heading = (angle->parsed & ENTITY_FLOAT) ? angle->value : 180.f;
  b->phase = RandomRangef(0.f, 600.f);
  b->model = gi.ModelIndex("models/mapobjects/balloon/balloon.obj");
  b->state = G_BALLOON_HANGING;

  // its livery is its side's, which is told by its animation, which no model of it has any use for
  ent->s.animation2 = team == &gameTeamList[TEAM_RED] ? 1 : team == &gameTeamList[TEAM_BLUE] ? 2 : 0;

  ent->s.model1 = b->model;
  ent->s.termination = b->ground;
  ent->bounds = MakeBox3(MakeVec3(-PM_BALLOON_HALF_WIDTH, -PM_BALLOON_HALF_WIDTH, -PM_BALLOON_BELOW),
                         MakeVec3(PM_BALLOON_HALF_WIDTH, PM_BALLOON_HALF_WIDTH, PM_BALLOON_ABOVE));
  ent->solid = SOLID_DEAD;
  ent->moveType = MOVE_TYPE_NONE;
  ent->maxHealth = ent->health = (health->parsed & ENTITY_INTEGER) && health->integer > 0 ? health->integer : PM_BALLOON_HEALTH;
  ent->takeDamage = true;
  ent->Think = G_Balloon_Think;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  G_Balloon_Sway(b, b->rest);
}

/**
 * @brief An aircraft is not knocked about by what strikes it, and a bullet strikes each of its parts
 * that it passes through, up to the engine, which stops it: the pilot takes its damage, the engine
 * and the control surfaces their own, and the wings and the fuselage, struck where it meets no other
 * part, break up after enough of them: the structure they struck most, a side's wings or the tail,
 * separates, and the aircraft flies on without it. A bullet through the gaps between them strikes
 * nothing at all. Anything else, a blast or a fire, reaches the pilot. Each hit
 * is remembered, for the credit of a crash soon after.
 */
static void G_LocateDamage_Aces(GameDamage *dmg) {

  previous.LocateDamage(dmg);

  GameBalloon *balloon = G_Balloon(dmg->target);
  if (balloon) {
    G_Balloon_Damage(balloon, dmg);
    return;
  }

  GameClient *cl = dmg->target->client;
  if (!cl || cl->ps.pmState.type != PM_NORMAL) {
    return;
  }

  dmg->knockback = 0;

  // the harm another does it, by bullets, fire or bombs, credits its death; a god takes none
  GameClient *attacker = dmg->attacker ? dmg->attacker->client : NULL;
  if (attacker && attacker != cl && !G_OnSameTeam(attacker, cl) && dmg->damage > 0 &&
      !((dmg->target->flags & FL_GOD_MODE) && !(dmg->flags & DMG_NO_GOD))) {
    aircraft[cl->ps.client].harm[attacker->ps.client] += dmg->damage;
  }

  if (!(dmg->flags & DMG_BULLET)) {
    return;
  }

  // a pilot's aircraft throws debris, not blood
  dmg->flags |= DMG_NO_BLOOD;

  GameAircraftState *s = &aircraft[cl->ps.client];

  PMoveZone zones[MAX_AIRCRAFT_HIT_BOXES];
  const int32_t count = G_AircraftZones(dmg->target, dmg->point, dmg->dir, zones);
  if (!count) {
    dmg->damage = 0;
    return;
  }

  // a god's aircraft is struck, but takes no harm in any part, and does not catch fire
  const bool god = (dmg->target->flags & FL_GOD_MODE) && !(dmg->flags & DMG_NO_GOD);
  const float damage = god ? 0.f : dmg->damage;

  bool pilot = false;

  for (int32_t i = 0; i < count; i++) {
    switch (zones[i]) {
      case PM_ZONE_PILOT:
        pilot = true;
        break;
      case PM_ZONE_GUNNER:
      case PM_ZONE_GUNNER_1:
      case PM_ZONE_GUNNER_2:
        // a bullet through a gunner kills him in a few, and silences his gun
        s->gunners[zones[i] - PM_ZONE_GUNNER].health -= damage;
        break;
      case PM_ZONE_ENGINE:
        s->engine = Maxf(0.f, s->engine - damage * G_ENGINE_DAMAGE);
        if (!god && !s->fire && Randomf() < G_FIRE_CHANCE) {
          s->fire = true;
          s->arsonist = dmg->attacker;
        }
        break;
      case PM_ZONE_ELEVATOR:
        s->elevator = Maxf(0.f, s->elevator - damage * G_SURFACE_DAMAGE);
        break;
      case PM_ZONE_AILERONS:
        s->ailerons = Maxf(0.f, s->ailerons - damage * G_SURFACE_DAMAGE);
        break;
      case PM_ZONE_RUDDER:
        s->rudder = Maxf(0.f, s->rudder - damage * G_SURFACE_DAMAGE);
        break;
      case PM_ZONE_AIRFRAME:
        s->airframe = Maxf(0.f, s->airframe - damage * G_AIRFRAME_DAMAGE);
        if (!s->broken) {
          const int32_t structure = G_AircraftStructure(dmg->target, dmg->point);
          s->strain[structure] += damage;

          // broken up, a structure separates, and the pilot flies on in what is left of it, in a
          // fall that no hand can stop
          if (s->airframe == 0.f && !god) {
            G_AircraftBreakUp(s, structure);
          }
        }
        break;
    }
  }

  G_AircraftHit(dmg->inflictor, dmg->point, dmg->normal);

  // the pilot takes the bullet's damage if it passed through them; the parts took their own
  if (!pilot) {
    dmg->damage = 0;
  }
}

/**
 * @return The point, in the client's aircraft's space, in the world.
 */
static Vec3 G_AircraftPoint(const GameClient *cl, const Vec3 point) {

  Vec3 forward, right, up;
  Vec3_Vectors(cl->angles, &forward, &right, &up);

  Vec3 p = Vec3_Fmaf(cl->entity->s.origin, point.x, forward);
  p = Vec3_Fmaf(p, -point.y, right);
  return Vec3_Fmaf(p, point.z, up);
}

/**
 * @return True if the bullet, moving from start to end, strikes something, which the trace then
 * describes. A bullet passes through an aircraft's box where it strikes no part of the aircraft.
 */
static bool G_BulletStrikes(const GameEntity *bullet, Vec3 start, const Vec3 end, CollisionTrace *trace) {

  const Vec3 dir = Vec3_Normalize(Vec3_Subtract(end, start));
  const GameEntity *skip = bullet->owner;

  for (int32_t i = 0; i < 4; i++) {
    *trace = gi.Trace(start, end, Box3_Zero(), skip, CONTENTS_MASK_CLIP_PROJECTILE);

    if (trace->fraction == 1.f) {
      return false;
    }

    const GameEntity *ent = trace->ent;
    PMoveZone zones[MAX_AIRCRAFT_HIT_BOXES];
    if (ent->client && ent->client->ps.pmState.type == PM_NORMAL && !G_AircraftZones(ent, trace->end, dir, zones)) {
      start = trace->end;
      skip = ent;
      continue;
    }

    return true;
  }

  return false;
}

/**
 * @brief A bullet striking the world: the earth it throws, unless it struck the sky or under water,
 * and the end of its tracer, which the client game knows by the bullet's number.
 */
static void G_BulletImpact(const GameEntity *bullet, const CollisionTrace *trace) {

  const bool earth = !(trace->surface & SURF_SKY) && !(gi.PointContents(trace->end) & CONTENTS_MASK_LIQUID);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_IMPACT);
  gi.WriteShort(bullet->s.number);
  gi.WritePosition(trace->end);
  gi.WriteDir(trace->plane.normal);
  gi.WriteByte(earth);
  gi.Multicast(trace->end, MULTICAST_PHS);
}

/**
 * @brief A bullet entering water, which it goes on through, once: a ring and a few droplets.
 */
static void G_BulletSplash(GameEntity *bullet, const Vec3 start, const Vec3 end) {

  if (bullet->count || !(gi.PointContents(end) & CONTENTS_MASK_LIQUID)) {
    return;
  }

  bullet->count = 1;

  const CollisionTrace tr = gi.Trace(start, end, Box3_Zero(), NULL, CONTENTS_MASK_LIQUID);
  if (tr.fraction == 1.f || tr.startSolid) {
    return;
  }

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_SPLASH);
  gi.WritePosition(tr.end);
  gi.Multicast(tr.end, MULTICAST_PHS);
}

/**
 * @brief Moves a bullet through the frame, and strikes what it meets, or is spent. What it strikes,
 * and where it enters water, the clients are told, as the game alone traces it: they fly each
 * bullet's tracer, but do not trace it.
 */
static void G_BulletThink(GameEntity *ent) {

  Vec3 origin = ent->s.origin, velocity = ent->velocity;
  Pm_ProjectileMove(&origin, &velocity, PM_BULLET_DRAG, QUETOO_TICK_SECONDS);

  CollisionTrace trace;
  const bool strikes = G_BulletStrikes(ent, ent->s.origin, origin, &trace);

  G_BulletSplash(ent, ent->s.origin, strikes ? trace.end : origin);

  if (strikes) {

    // an aircraft's hit is told by its damage, as only that knows the part it struck
    if (!((const GameEntity *) trace.ent)->client && !G_Balloon(trace.ent)) {
      G_BulletImpact(ent, &trace);
    }

    G_Damage(&(GameDamage) {
      .target = trace.ent,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = Vec3_Normalize(velocity),
      .point = trace.end,
      .normal = trace.plane.normal,
      .damage = ent->damage,
      .flags = DMG_BULLET,
      .mod = MOD_MACHINEGUN,
    });

    G_FreeEntity(ent);
    return;
  }

  if (gameLevel.time - ent->timestamp > PM_BULLET_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  ent->s.origin = origin;
  ent->velocity = velocity;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @brief Fires a bullet from the gun's muzzle along the direction, within the guns' spread, at the
 * aircraft's speed and the bullet's own. It flies, falling and slowing, as the client game draws it,
 * which is told of it once, as it is fired. It is told which gun fired, not where, because it draws
 * the flash and the tracer from the gun on the aircraft as it draws it, which is ahead of where the
 * game fired it by the time it hears. The guns are numbered from the aircraft's fixed guns, then
 * from `MAX_AIRCRAFT_GUNS`, its mounts: its gunners' guns. A bullet is its pilot's, whoever fires it,
 * and credits the pilot with what it strikes.
 */
static void G_FireBullet(GameClient *cl, int32_t gun, const Vec3 muzzle, const Vec3 dir) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);
  const PMoveGun *g = gun < MAX_AIRCRAFT_GUNS ? a->gunTypes[gun] : a->mounts[gun - MAX_AIRCRAFT_GUNS].gunType;
  assert(g);

  Vec3 right, up;
  Vec3_Vectors(Vec3_Euler(dir), NULL, &right, &up);

  Vec3 spread = Vec3_Fmaf(dir, RandomRangef(-g->spread, g->spread), right);
  spread = Vec3_Normalize(Vec3_Fmaf(spread, RandomRangef(-g->spread, g->spread), up));

  GameEntity *bullet = G_AllocEntity(__func__);

  bullet->owner = cl->entity;
  bullet->damage = (int16_t) Mini(g->damage, INT16_MAX);
  bullet->s.origin = muzzle;
  bullet->velocity = Vec3_Fmaf(cl->ps.pmState.velocity, PM_BULLET_SPEED, spread);
  bullet->serverFlags = SVF_NO_CLIENT;
  bullet->Think = G_BulletThink;
  bullet->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_GUNFIRE);
  gi.WriteShort(cl->entity->s.number);
  gi.WriteByte(gun);
  gi.WriteShort(bullet->s.number);
  gi.WritePosition(bullet->velocity);
  gi.Multicast(muzzle, MULTICAST_PHS);
}

/**
 * @brief Fires the aircraft's guns, each from its own muzzle toward the point ahead where they
 * converge, as long as the bullets last.
 */
static void G_FireGuns(GameClient *cl) {

  if (!G_FireWeapon(cl)) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(cl->angles, &forward, &right, &up);

  // the guns fire together, as fast as the slowest of them
  uint32_t interval = 0;
  int32_t fired = 0;

  for (int32_t i = 0; i < a->numGuns && cl->inventory[AMMO_BULLETS] > fired; i++, fired++) {
    const Vec3 muzzle = G_AircraftPoint(cl, a->guns[i]);

    G_FireBullet(cl, i, muzzle, Pm_GunDirection(a, i, forward, right, up));
    if (a->gunTypes[i]->interval > interval) {
      interval = a->gunTypes[i]->interval;
    }
  }

  G_WeaponFired(cl, interval, fired);
}

/**
 * @return The velocity of the air at the point, which a bomb, a flare or a wreck falls through. Its
 * height above the ground is sought only if the air moves.
 */
static Vec3 G_WindAt(const Vec3 point) {

  const PMoveWind *wind = Pm_GetWind();
  if (wind->speed <= 0.f && wind->gust <= 0.f && wind->turbulence <= 0.f) {
    return Vec3_Zero();
  }

  const CollisionTrace tr = gi.Trace(point, Vec3_Fmaf(point, -300.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  return Pm_WindAt(point, tr.startSolid ? 0.f : tr.fraction * 300.f);
}

/**
 * @return True if a teammate's aircraft is in the line of fire from the muzzle, within the range:
 * near enough to the line that a bullet may strike it, with the gunner's error.
 */
static bool G_GunnerFriendInLine(const GameClient *cl, const Vec3 muzzle, const Vec3 dir, float range) {

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !other->entity || !other->entity->inUse || other->entity->dead ||
        other->ps.pmState.type != PM_NORMAL || !G_OnSameTeam(cl, other)) {
      continue;
    }

    const Vec3 offset = Vec3_Subtract(other->entity->s.origin, muzzle);
    const float distance = Vec3_Length(offset);
    if (distance > range + G_GUNNER_FRIEND_WIDTH) {
      continue;
    }

    // along the line and across it: the line passes the aircraft's middle within its width, or
    // the aircraft is on the muzzle
    const float along = Vec3_Dot(offset, dir);
    if (along > 0.f && Vec3_Length(Vec3_Fmaf(offset, -along, dir)) < G_GUNNER_FRIEND_WIDTH + .05f * along) {
      return true;
    }
  }

  return false;
}

/**
 * @return True if the aircraft is one the gunners may engage: another's, flying and alive.
 */
static bool G_GunnerThreat(const GameClient *cl, const GameClient *other) {
  return other != cl && other->inUse && other->entity && other->entity->inUse && !other->entity->dead &&
         other->ps.pmState.type == PM_NORMAL && !G_OnSameTeam(cl, other);
}

/**
 * @return The aircraft's point in its own space, forward, to the left and up, of the world's.
 */
static Vec3 G_GunnerLocal(const Vec3 forward, const Vec3 right, const Vec3 up, const Vec3 v) {
  return MakeVec3(Vec3_Dot(v, forward), -Vec3_Dot(v, right), Vec3_Dot(v, up));
}

/**
 * @brief Works one gunner: he picks the nearest enemy aircraft that his gun bears on, in range, and
 * in the clear, takes a moment to react to it, and fires a burst at where it will be, with an error
 * that his skill sets, then rests; and changes his drum when it is spent. Where he holds fire, a
 * teammate in the line, or the aircraft out of his arcs, his burst ends.
 */
static void G_RunGunner(GameClient *cl, GameAircraftState *s, int32_t mount, float skill) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  GameGunner *g = &s->gunners[mount];

  if (g->health <= 0.f || gameLevel.time < g->reloadTime) {
    return;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(cl->angles, &forward, &right, &up);

  const Vec3 muzzle = G_AircraftPoint(cl, a->mounts[mount].gun);
  const Vec3 velocity = cl->ps.pmState.velocity;

  // in a burst, he follows the aircraft he began it on
  if (g->burst > 0) {
    const GameClient *target = g->target ? g->target->client : NULL;

    bool fire = target && G_GunnerThreat(cl, target);
    Vec3 dir = Vec3_Zero();
    float distance = 0.f;

    if (fire) {
      distance = Vec3_Distance(muzzle, target->entity->s.origin);
      dir = Pm_GunLead(muzzle, velocity, target->entity->s.origin, target->ps.pmState.velocity);

      dir = Vec3_Normalize(Vec3_Fmaf(Vec3_Fmaf(dir, g->errorRight, right), g->errorUp, up));

      fire = distance < G_GUNNER_FOLLOW * PM_GUNNER_RANGE && distance > PM_GUNNER_RANGE_MIN &&
             Pm_MountBears(a, mount, G_GunnerLocal(forward, right, up, dir)) &&
             !G_GunnerFriendInLine(cl, muzzle, dir, distance);
    }

    if (!fire) {
      g->burst = 0;
      g->target = NULL;
      g->restTime = gameLevel.time + (uint32_t) Mixf(G_GUNNER_REST_SLOW, G_GUNNER_REST_FAST, skill);
      return;
    }

    if (gameLevel.time >= g->nextShot) {
      G_FireBullet(cl, MAX_AIRCRAFT_GUNS + mount, muzzle, dir);

      const PMoveGun *gun = a->mounts[mount].gunType;

      g->nextShot = gameLevel.time + gun->interval;
      g->burst--;
      g->rounds--;

      if (g->rounds <= 0) {
        g->rounds = gun->drum;
        g->reloadTime = gameLevel.time + gun->reload;
        g->burst = 0;
      }

      if (g->burst <= 0) {
        g->restTime = gameLevel.time + (uint32_t) Mixf(G_GUNNER_REST_SLOW, G_GUNNER_REST_FAST, skill);
      }
    }
    return;
  }

  if (gameLevel.time < g->restTime) {
    return;
  }

  // the enemy aircraft, in the aircraft's space, the nearest of which his gun bears on
  const GameClient *threats[MAX_CLIENTS];
  Vec3 positions[MAX_CLIENTS];
  int32_t count = 0;

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (G_GunnerThreat(cl, other)) {
      threats[count] = other;
      positions[count] = G_GunnerLocal(forward, right, up, Vec3_Subtract(other->entity->s.origin, cl->entity->s.origin));
      count++;
    }
  }

  // one he can not see, he looks for another
  while (count) {
    const int32_t best = Pm_MountChoose(a, mount, positions, count, PM_GUNNER_RANGE);
    if (best < 0) {
      break;
    }

    const GameClient *other = threats[best];
    if (gi.Trace(muzzle, other->entity->s.origin, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f) {

      // a new target takes him a moment to react to
      if (g->target != other->entity) {
        g->target = other->entity;
        g->aimTime = gameLevel.time + Pm_GunnerReaction(skill);
      }

      if (gameLevel.time >= g->aimTime) {
        const float spread = Pm_GunnerSpread(skill);

        g->burst = RandomRangei(PM_GUNNER_BURST_MIN, PM_GUNNER_BURST_MAX + 1);
        g->errorRight = RandomRangef(-spread, spread);
        g->errorUp = RandomRangef(-spread, spread);
        g->nextShot = gameLevel.time;
      }
      return;
    }

    threats[best] = threats[count - 1];
    positions[best] = positions[count - 1];
    count--;
  }

  g->target = NULL;
}

/**
 * @brief Runs the gunners of the client's aircraft, if it flies: a bot's have the bot's skill, and a
 * player's a middling one. They fire only in the air.
 */
static void G_RunGunners(GameClient *cl) {

  if (!cl->inUse || !cl->entity || !cl->entity->inUse || cl->entity->dead || cl->ps.pmState.type != PM_NORMAL ||
      (cl->ps.pmState.flags & PMF_ON_GROUND)) {
    return;
  }

  GameAircraftState *s = &aircraft[cl->ps.client];

  // an airframe that has broken up is a wreck in all but name
  if (s->broken) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const float skill = cl->ai ? Clampf01(cl->ai->personality.skill) : G_GUNNER_SKILL;

  for (int32_t i = 0; i < a->numMounts; i++) {
    G_RunGunner(cl, s, i, skill);
  }
}

/**
 * @return True if the projectile, moved through the frame, falling and slowed by its drag,
 * strikes something, which the trace then describes. It is moved to where it strikes, or to where
 * it flies.
 */
static bool G_ProjectileMove(GameEntity *ent, float drag, CollisionTrace *trace) {

  Vec3 origin = ent->s.origin, velocity = ent->velocity;
  Pm_ProjectileMoveInAir(&origin, &velocity, drag, QUETOO_TICK_SECONDS, G_WindAt(origin));

  *trace = gi.Trace(ent->s.origin, origin, ent->bounds, ent, ent->clipMask);

  ent->s.origin = trace->end;
  ent->velocity = velocity;

  gi.LinkEntity(ent);

  return trace->fraction < 1.f;
}

/**
 * @return The top of the aircraft's pilot, in its space, from which the flare pistol is fired.
 */
static Vec3 G_AircraftPilot(const PMoveAircraft *a) {

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_PILOT) {
      const Vec3 center = Box3_Center(a->hitBoxes[i]);
      return MakeVec3(center.x, center.y, a->hitBoxes[i].maxs.z);
    }
  }

  return Vec3_Zero();
}

/**
 * @brief A flare arcs, and comes to rest where it lands, until it burns out.
 */
static void G_FlareThink(GameEntity *ent) {

  if (gameLevel.time - ent->timestamp > G_FLARE_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  CollisionTrace trace;
  if (!Vec3_Equal(ent->velocity, Vec3_Zero()) && G_ProjectileMove(ent, G_FLARE_DRAG, &trace)) {
    ent->velocity = Vec3_Zero();
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @brief Fires a signal flare from the cockpit where the pilot aims it, one each press of its trigger,
 * whatever the guns are doing. It burns as it arcs, and falls.
 * @details The pilot looks about with the mouse, a tracker or the chase camera, which only their
 * client knows, so it sends the aim in the command's muzzle: a point along their line of sight,
 * relative to the aircraft. Without one, the flare goes up and ahead of the cockpit.
 */
static void G_FireFlarePistol(GameClient *cl, GameAircraftState *s, const PMoveCmd *cmd) {

  if (!(cl->latchedButtons & BUTTON_ATTACK3)) {
    return;
  }

  cl->latchedButtons &= ~BUTTON_ATTACK3;

  if (s->flareTime > gameLevel.time || cl->inventory[AMMO_FLARES] < 1) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  Vec3 aim = Vec3_Normalize(cmd->muzzle);
  if (Vec3_Equal(aim, Vec3_Zero())) {
    Vec3 forward, up;
    Vec3_Vectors(cl->angles, &forward, NULL, &up);
    aim = Vec3_Normalize(Vec3_Fmaf(Vec3_Scale(forward, .6f), .8f, up));
  }

  GameEntity *flare = G_AllocEntity(__func__);

  flare->owner = cl->entity;
  flare->s.client = cl->entity->s.client;
  flare->s.origin = G_AircraftPoint(cl, Vec3_Add(G_AircraftPilot(a), MakeVec3(0.f, 0.f, .3f)));
  flare->velocity = Vec3_Fmaf(cl->ps.pmState.velocity, G_FLARE_SPEED, aim);
  flare->bounds = Box3f(.2f, .2f, .2f);
  flare->clipMask = CONTENTS_MASK_SOLID;
  flare->s.effects = EF_FLARE;
  flare->Think = G_FlareThink;
  flare->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(flare);

  cl->inventory[AMMO_FLARES]--;
  s->flareTime = gameLevel.time + G_FLARE_INTERVAL;
}

/**
 * @brief Bursts the bomb where it is.
 */
static void G_BombExplode(GameEntity *ent) {

  G_RadiusDamage(ent, ent->owner, NULL, G_BOMB_DAMAGE, 0, G_BOMB_RADIUS, MOD_EXPLOSIVE);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_BURST);
  gi.WritePosition(ent->s.origin);
  gi.Multicast(ent->s.origin, MULTICAST_PHS);

  G_FreeEntity(ent);
}

/**
 * @brief A bomb falls, and bursts on whatever it strikes but the aircraft that dropped it.
 */
static void G_BombThink(GameEntity *ent) {

  CollisionTrace trace;
  if (G_ProjectileMove(ent, G_BOMB_DRAG, &trace)) {
    G_BombExplode(ent);
    return;
  }

  if (gameLevel.time - ent->timestamp > G_BOMB_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @brief Drops a bomb from beneath the fuselage, one each press of its release, whatever the guns
 * are doing. It falls with the aircraft's speed, and bursts on what it strikes.
 */
static void G_DropBomb(GameClient *cl, GameAircraftState *s) {

  if (!(cl->latchedButtons & BUTTON_ATTACK2)) {
    return;
  }

  cl->latchedButtons &= ~BUTTON_ATTACK2;

  if (s->bombTime > gameLevel.time || cl->inventory[AMMO_BOMBS] < 1) {
    return;
  }

  GameEntity *bomb = G_AllocEntity(__func__);

  bomb->owner = cl->entity;
  bomb->s.origin = G_AircraftPoint(cl, MakeVec3(.5f, 0.f, -.7f));
  bomb->s.angles = cl->angles;
  bomb->velocity = cl->ps.pmState.velocity;
  bomb->bounds = Box3f(.25f, .25f, .25f);
  // a bomb meets the world; an aircraft's entity is a cube of its reach, mostly empty air
  bomb->clipMask = CONTENTS_MASK_SOLID;
  bomb->s.effects = EF_BOMB;
  bomb->Think = G_BombThink;
  bomb->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(bomb);

  cl->inventory[AMMO_BOMBS]--;
  s->bombTime = gameLevel.time + G_BOMB_INTERVAL;
}

/**
 * @brief The guns are used as any weapon is, fire by their own means, and are not dropped. The
 * flares and the bombs are no weapons to change to: they fire by buttons of their own, with the
 * guns. The rest of what an aircraft carries is the common ammunition; Quetoo's items, whose tags
 * aces keeps only for the common code, have no definitions, and so no behaviour.
 */
static void G_InitItem_Aces(GameItem *it) {

  // a tag of Quetoo's names no item in aces: its definition is empty, and it has no behaviour
  if (it->def.type == ITEM_TYPE_NONE) {
    return;
  }

  switch (it->def.tag) {
    case WEAPON_GUNS:
      it->Think = G_FireGuns;
      break;
    default:
      previous.InitItem(it);
      return;
  }

  it->Use = G_UseWeapon;
}

/**
 * @brief The loadout a client chooses in the respawn menu: the share of the tank, in percent, and the
 * bombs, which their user info's `fuel` and `bombs` set. Either clamps to what the aircraft holds, and
 * a bot, or a client who sets none, flies with a full tank and all of its bombs.
 */
static void G_ClientLoadout(const GameClient *cl, const PMoveAircraft *a, int16_t *fuel, int16_t *bombs) {

  int32_t percent = 100, count = a->maxBombs;

  if (!cl->ai) {
    char value[MAX_QPATH];

    InfoString_Get(cl->persistent.userInfo, "fuel", value, sizeof(value));
    if (*value) {
      percent = atoi(value);
    }

    InfoString_Get(cl->persistent.userInfo, "bombs", value, sizeof(value));
    if (*value && atoi(value) >= 0) {
      count = atoi(value);
    }
  }

  // a tank is never left empty by the menu, and holds its full capacity at most
  *fuel = (int16_t) lroundf(a->fuel * 10.f * Clampf(percent, 1, 100) / 100.f);
  *bombs = (int16_t) Clampf(count, 0, a->maxBombs);
}

/**
 * @brief An aircraft carries its guns, their bullets, a flare pistol, bombs and its fuel, as its
 * pilot chose them, and flies with its guns at the ready.
 */
static void G_InitInventory_Aces(GameClient *cl) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);

  cl->inventory[WEAPON_GUNS] = 1;
  cl->inventory[AMMO_BULLETS] = a->bullets * a->numGuns;
  cl->inventory[AMMO_FLARES] = G_FLARES;

  G_ClientLoadout(cl, a, &cl->inventory[AMMO_FUEL], &cl->inventory[AMMO_BOMBS]);

  G_UseWeapon(cl, &gameItems[WEAPON_GUNS]);
}

/**
 * @brief Applies the score limit when the server changes it.
 */
static bool G_CheckCvars_Aces(void) {

  // an aircraft on the field or in the air is as open to fire as any other: there is no spawn
  // protection, which suits a Quetoo arena, where a player may be shot a moment after spawning
  if (g_spawnProtection->modified) {
    g_spawnProtection->modified = false;

    if (g_spawnProtection->value) {
      gi.SetCvarValue(g_spawnProtection->name, 0.f);
      gi.Print("Aces has no spawn protection: g_spawnProtection stays 0\n");
    }
  }

  if (g_scoreLimit->modified) {
    g_scoreLimit->modified = false;
    gameLevel.scoreLimit = G_LevelSetting(g_scoreLimit, G_SCORE_LIMIT, NULL);

    gi.BroadcastPrint(PRINT_HIGH, "Score limit has been changed to %d\n", gameLevel.scoreLimit);
  }

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    if (setting->cvar->modified) {
      setting->cvar->modified = false;

      const float value = G_LevelSetting(setting->cvar, setting->requested, NULL);
      setting->allowed = lroundf(Clampf(value, 0.f, 1.f)) != 0;

      gi.BroadcastPrint(PRINT_HIGH, "%s is now %s by the server\n", setting->title, setting->allowed ? "allowed" : "forbidden");
    }
  }

  bool windChanged = false;
  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    GameWindSetting *setting = &windSettings[i];

    if (setting->cvar->modified) {
      setting->cvar->modified = false;

      setting->value = G_LevelSetting(setting->cvar, setting->requested, NULL);
      windChanged = true;
    }
  }

  if (windChanged) {
    G_PublishWind();

    gi.BroadcastPrint(PRINT_HIGH, "The wind is now %g m/s toward an angle of %g, gusting %g, turbulence %g\n",
                      windSettings[WIND_SPEED].value, windSettings[WIND_ANGLE].value,
                      windSettings[WIND_GUST].value, windSettings[WIND_TURBULENCE].value);
  }

  return previous.CheckCvars();
}

/**
 * @brief Plays for points rather than frags, and so does not defer to previous. The first side to
 * reach the limit wins, and in a free-for-all the first pilot. The intermission announces the
 * winner, as it does for any other limit.
 */
static bool G_CheckWinner_Aces(void) {

  if (!gameLevel.scoreLimit) {
    return false;
  }

  if (gameLevel.teams) {
    for (int32_t i = 0; i < gameLevel.numTeams; i++) {
      if (gameTeamList[i].frags >= gameLevel.scoreLimit) {
        gi.BroadcastPrint(PRINT_HIGH, "Score limit hit: the %s win\n", gameTeamList[i].name);
        return true;
      }
    }
  } else {
    G_ForEachClient(cl, {
      if (cl->persistent.score >= gameLevel.scoreLimit) {
        gi.BroadcastPrint(PRINT_HIGH, "Score limit hit: %s wins\n", cl->persistent.netName);
        return true;
      }
    });
  }

  return false;
}

/**
 * @brief An aircraft is seen at the angles it flies at, through any loop or roll.
 */
static void G_ClientWorldAngles_Aces(GameClient *cl) {
  cl->entity->s.angles = cl->angles;
}

/*QUAKED func_aerodrome (0 .5 0) ?
 An aerodrome, where pilots spawn: a field that its side's aircraft take off from, which its brush bounds, or, if its brush bounds nothing solid, a place aloft, where they start in the air, their engines running. Its spawn points, info_aircraft_spawn, each target it. A pilot chooses it by its name, on the spawn menu's chart, and flies one of the aircraft it keeps. This one belongs to no side, and every side's pilots may spawn at it; func_aerodrome_team1 is the Entente's, and func_aerodrome_team2 the Central Powers', and only their own side's pilots spawn at them. Give its brush a trigger material, which draws nothing: the aerodrome is sent to every client, which finds the field, or the place aloft, by its brush.

 -------- Keys --------
 name : Its name, unique in the level, which the chart labels it and the spawn setting chooses it by, e.g. "Bertangles".
 targetname : The name its spawn points target it by.
 aircraft : The aircraft it keeps, by their names, separated by spaces, e.g. "spad-s7 nieuport-17"; each must be one its side flew. With none, it keeps every aircraft of its side's.
*/
static void G_func_aerodrome(GameEntity *ent) {

  ent->solid = SOLID_NOT;
  ent->moveType = MOVE_TYPE_NONE;

  gi.SetModel(ent, ent->model);
  gi.LinkEntity(ent);

  const char *name = gi.EntityValue(ent->def, "name")->string;
  if (!*name) {
    G_Warn("%s has no name: no one spawns at it\n", etos(ent));
    return;
  }

  for (int32_t i = 0; i < numAerodromes; i++) {
    if (!Str_CaseCompare(aerodromes[i].name, name)) {
      G_Warn("%s is named %s, as %s is: no one spawns at it\n", etos(ent), name, etos(aerodromes[i].entity));
      return;
    }
  }

  if (numAerodromes == MAX_AERODROMES) {
    G_Warn("%s is more than %d aerodromes: no one spawns at it\n", etos(ent), MAX_AERODROMES);
    return;
  }

  GameAerodrome *aerodrome = &aerodromes[numAerodromes++];

  aerodrome->entity = ent;
  aerodrome->team = G_ClassTeam(ent->classname);
  aerodrome->air = !(gi.BoxContents(ent->absBounds) & CONTENTS_MASK_SOLID);
  Str_Copy(aerodrome->name, name, sizeof(aerodrome->name));

  // the aircraft it keeps: each one named that its side flew, and none of the other side's
  char names[MAX_STRING_CHARS];
  Str_Copy(names, gi.EntityValue(ent->def, "aircraft")->string, sizeof(names));

  char *save;
  for (char *token = Str_Tokenize(names, " ", &save); token; token = Str_Tokenize(NULL, " ", &save)) {

    int32_t index = -1;
    for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
      if (!Str_CaseCompare(Pm_Aircraft(i)->name, token)) {
        index = i;
      }
    }

    if (index < 0) {
      G_Warn("%s keeps %s, which is no aircraft\n", etos(ent), token);
    } else if (!Pm_AircraftAllowed(index, aerodrome->team ? aerodrome->team->id : TEAM_NONE)) {
      G_Warn("%s keeps %s, which the other side flew\n", etos(ent), token);
    } else if (Str_Length(aerodrome->aircraft) + Str_Length(token) + 1 >= sizeof(aerodrome->aircraft)) {
      G_Warn("%s keeps too many aircraft to name: %s is not kept\n", etos(ent), token);
    } else {
      if (*aerodrome->aircraft) {
        Str_Append(aerodrome->aircraft, " ", sizeof(aerodrome->aircraft));
      }
      Str_Append(aerodrome->aircraft, Pm_Aircraft(index)->name, sizeof(aerodrome->aircraft));
    }
  }
}

/*QUAKED info_aircraft_spawn (0 .5 1) (-16 -16 -24) (16 16 32)
 Aces: a spawn point, where an aircraft starts: on a field, at rest, facing down it, or aloft, flying the way it faces. It targets the func_aerodrome it belongs to, whose side, aircraft and name it takes; one that targets none is dropped.

 -------- Keys --------
 target : The targetname of its func_aerodrome.
 angle : The way the aircraft faces.
*/

/**
 * @brief Resolves each spawn point to the aerodrome that it targets, which one that targets none is
 * dropped, and publishes the aerodromes in `CS_AERODROMES`. Common Quetoo finds a team's spawn points,
 * and counts the teams, by their class, so each takes its aerodrome team's spawn class, or for an
 * aerodrome of no side's, `info_player_team_any`'s.
 */
static void G_InitAerodromes(void) {

  Vector *spots[MAX_AERODROMES] = { NULL };

  GameEntity *spot = NULL;
  while ((spot = G_Find(spot, EOFS(classname), "info_aircraft_spawn")) != NULL) {

    int32_t i = 0;
    while (i < numAerodromes && (!spot->target || Str_Compare(aerodromes[i].entity->targetName ?: "", spot->target))) {
      i++;
    }

    if (i == numAerodromes) {
      G_Warn("%s targets no aerodrome%s%s, and is dropped\n", etos(spot), spot->target ? ": " : "", spot->target ?: "");
      G_FreeEntity(spot);
      continue;
    }

    const GameTeam *team = aerodromes[i].team;
    spot->classname = team ? team->spawn : "info_player_team_any";

    G_AddSpawn(&spots[i], spot);
  }

  for (int32_t i = 0; i < numAerodromes; i++) {
    GameAerodrome *aerodrome = &aerodromes[i];

    G_SetSpawnPoints(&aerodrome->spawnPoints, spots[i]);
    if (spots[i]) {
      release(spots[i]);
    } else {
      G_Warn("%s (%s) has no spawn points: no one spawns at it\n", etos(aerodrome->entity), aerodrome->name);
    }

    char info[MAX_INFO_STRING_STRING] = "";
    InfoString_Set(info, "name", aerodrome->name);
    InfoString_Set(info, "team", va("%d", aerodrome->team ? aerodrome->team->id : TEAM_NONE));
    InfoString_Set(info, "air", aerodrome->air ? "1" : "0");
    InfoString_Set(info, "entity", va("%d", aerodrome->entity->s.number));
    InfoString_Set(info, "spawns", va("%u", aerodrome->spawnPoints.count));
    if (*aerodrome->aircraft) {
      InfoString_Set(info, "aircraft", aerodrome->aircraft);
    }

    gi.SetConfigString(CS_AERODROMES + i, info);
  }
}

/*QUAKED misc_windsock (.8 .7 .5) (-4 -4 0) (4 4 7)
 Aces: a windsock on a wooden pole 6 m tall, which shows the wind at an aerodrome: a sock of canvas on an iron hoop, which turns downwind and fills with the wind at its own place and height, gusts and all. In calm air it hangs limp; it fills a segment at a time as the wind rises, and stands straight out at 15 knots, 7.7 m/s. The client game draws it, from the map's entities, and the game has no use for it. Like a misc_model, it does not collide. Stand it at the field's edge, clear of the hangars and the take-off run, where it is seen from the field.

 -------- Keys --------
 origin : The foot of its pole, on the ground.
 angle : The way the sock points in calm air, as a calm leaves it (default 0).
*/
static void G_misc_windsock(GameEntity *ent) {
  G_FreeEntity(ent);
}

/*QUAKED info_landmark (.9 .9 .9) (-8 -8 -8) (8 8 8)
 Aces: a landmark, a place on the map that has a name, such as a village, a bridge or a crossroads. The client game marks it in a neutral color among the markers, and names it on the map. The game has no use for it.

 -------- Keys --------
 name : The landmark's name, e.g. "Dompierre".
*/
static void G_info_landmark(GameEntity *ent) {
  G_FreeEntity(ent);
}

/**
 * @brief Everything falls as it does on Earth, a unit being a metre, and no one is protected as they
 * spawn.
 */
static void G_ConfigureLevel_Aces(void) {

  previous.ConfigureLevel();

  gameLevel.gravity = PM_GRAVITY;

  // there is no spawn protection; see G_CheckCvars_Aces
  if (g_spawnProtection->value) {
    gi.SetCvarValue(g_spawnProtection->name, 0.f);
  }

  const char *source = "built-in";
  gameLevel.scoreLimit = G_LevelSetting(g_scoreLimit, G_SCORE_LIMIT, &source);

  gi.Print("  score_limit: ^2%d^7 (%s)\n", gameLevel.scoreLimit, source);

  // the world is entity zero, and the level's metadata is still loaded, as the level is configured
  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    const float value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, 1.f, &setting->requested);
    setting->allowed = lroundf(Clampf(value, 0.f, 1.f)) != 0;
  }

  // the wind: calm unless the level, or the server, says otherwise
  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    GameWindSetting *setting = &windSettings[i];

    setting->value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, 0.f, &setting->requested);
  }

  G_PublishWind();

  G_InitAerodromes();
}

/**
 * @brief Reads the roster from the files, leaving out any aircraft whose files do not load, so that
 * no pilot is offered one, and publishes it in `CS_AIRCRAFT`.
 */
static void G_LoadAircraft(void) {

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
 * @brief Reads the roster afresh, and forgets the last level's aerodromes, as the next spawns its own.
 */
static void G_LevelWillSpawn_Aces(void) {

  previous.LevelWillSpawn();

  G_LoadAircraft();

  memset(aerodromes, 0, sizeof(aerodromes));
  numAerodromes = 0;
}

/**
 * @brief Aces's own entity classes, ahead of the common ones.
 */
static bool G_InitEntity_Aces(GameEntity *ent) {

  if (G_IsAerodrome(ent)) {
    G_func_aerodrome(ent);
    return true;
  }

  // resolved to its aerodrome as the level is configured, by G_InitAerodromes
  if (!Str_Compare(ent->classname, "info_aircraft_spawn")) {
    return true;
  }

  // a spawn point of Quetoo's own belongs to no aerodrome
  if (!Str_Compare(ent->classname, "info_player_deathmatch") || !Str_CompareN(ent->classname, "info_player_team", 16)) {
    G_Warn("%s is not an aircraft's spawn point, and is dropped: use info_aircraft_spawn\n", etos(ent));
    G_FreeEntity(ent);
    return true;
  }

  if (!Str_CompareN(ent->classname, "misc_balloon", 12) && (!ent->classname[12] || G_ClassTeam(ent->classname))) {
    G_misc_balloon(ent, G_ClassTeam(ent->classname));
    return true;
  }

  if (!Str_Compare(ent->classname, "info_landmark")) {
    G_info_landmark(ent);
    return true;
  }

  if (!Str_Compare(ent->classname, "misc_windsock")) {
    G_misc_windsock(ent);
    return true;
  }

  return previous.InitEntity(ent);
}

/**
 * @brief How often, in milliseconds, a bot pilot decides; how far, in metres, it sees an aircraft,
 * short of the fog; how near, in metres, it fires at one; the height, in metres, above the ground it
 * keeps; how far ahead, in seconds of flight, it looks for the ground; how far, in metres, from the
 * middle of the map it flies before turning back; and the heights, in metres, it patrols between.
 */
#define G_AI_DECISION_MILLIS 100
#define G_AI_SIGHT 3000.f
#define G_AI_FIRE_RANGE 350.f
#define G_AI_FLOOR 150.f
#define G_AI_LOOK_AHEAD 4.f
#define G_AI_EDGE 6500.f
#define G_AI_PATROL_LOW 900.f
#define G_AI_PATROL_HIGH 1500.f

/**
 * @return True if the client flies an aircraft that a bot may hunt: alive, in the world.
 */
static bool G_Ai_IsFlying(const GameClient *cl) {
  return cl->inUse && cl->entity && cl->entity->inUse && !cl->entity->dead && cl->ps.pmState.type == PM_NORMAL;
}

/**
 * @return True if the bot sees the other aircraft: near enough, with nothing solid between them.
 */
static bool G_Ai_Sees(const GameClient *cl, const GameClient *other) {

  const Vec3 a = cl->entity->s.origin, b = other->entity->s.origin;
  if (Vec3_Distance(a, b) > G_AI_SIGHT) {
    return false;
  }

  return gi.Trace(a, b, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f;
}

/**
 * @brief How far, in metres, a bot looks for a flight to join, and how far from its leader it is
 * before it gives the flight up; how many fly in one, a leader and its wingmen; how long, in
 * milliseconds, a bot that has found no flight waits for others before it presses an attack alone; how
 * near, in metres, an enemy must be for it to fight before then, in its own defence; how many degrees
 * a leader turns from its heading at once while it leads wingmen, so that it never turns into the
 * inside one; how far, in metres, a wingman falls behind before its leader slows, and before it turns
 * back to gather them; how near, in metres, an enemy on a teammate's tail is to be cleared, and how far
 * off a bot goes to clear it; how far, in metres, it looks for a teammate to keep clear of, and how
 * hard it turns from one against its course; how far to its side, in metres, at the most, a wingman
 * aims from afar, and how near the target it stops; how much slower, as a share of its throttle, each wingman attacks
 * than the one before; how far, in degrees, a leader's course is from its heading when it is breaking
 * and its wingmen stand off, and by how much they widen their stations; and how high above its target, in metres, at the
 * most, it approaches from afar, to dive on it.
 */
#define G_AI_JOIN_RANGE 4500.f
#define G_AI_FLIGHT_BREAK 5500.f
#define G_AI_FLIGHT_SIZE 4
#define G_AI_FORM_MILLIS 45000
#define G_AI_SELF_DEFENCE 600.f
#define G_AI_LEADER_TURN 5.f
#define G_AI_STRAGGLER 600.f
#define G_AI_REGROUP 1500.f
#define G_AI_TAIL_RANGE 450.f
#define G_AI_RESCUE_RANGE 2000.f
#define G_AI_AVOID_RANGE 300.f
#define G_AI_AVOID_GAIN 3.f
#define G_AI_FAN 40.f
#define G_AI_STAGGER .05f
#define G_AI_BREAK 20.f
#define G_AI_BREAK_WIDEN 2.f
#define G_AI_FAN_RANGE 150.f
#define G_AI_APPROACH_HEIGHT 200.f

/**
 * @return The aircraft the client flies.
 */
static const PMoveAircraft *G_Ai_Aircraft(const GameClient *cl) {
  return Pm_Aircraft(aircraft[cl->ps.client].index);
}

/**
 * @return True if the client flies, and is off the ground.
 */
static bool G_Ai_IsAirborne(const GameClient *cl) {
  return G_Ai_IsFlying(cl) && !(cl->ps.pmState.flags & PMF_ON_GROUND);
}

/**
 * @return The way the client's aircraft points.
 */
static Vec3 G_Ai_Forward(const GameClient *cl) {

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  return forward;
}

/**
 * @brief Collects the clients of a flight's wingmen, in the order of their numbers.
 * @return How many there are, up to the size of a flight less its leader.
 */
static int32_t G_Ai_Wingmen(const GameClient *leader, const GameClient *wingmen[G_AI_FLIGHT_SIZE]) {

  int32_t count = 0;

  for (int32_t i = 0; i < sv_maxClients->integer && count < G_AI_FLIGHT_SIZE - 1; i++) {
    const GameClient *other = ge.clients[i];
    if (other->inUse && other->ai && pilots[other->ps.client].leader == leader && G_Ai_IsAirborne(other)) {
      wingmen[count++] = other;
    }
  }

  return count;
}

/**
 * @return The speed at which the flight cruises, with the aircraft of the leader, its wingmen and
 * `extra`, if any, or zero if they can not all fly together.
 */
static float G_Ai_FlightSpeed(const GameClient *leader, const PMoveAircraft *extra) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  const PMoveAircraft *lead = G_Ai_Aircraft(leader);
  float top = lead->maxSpeed, stall = lead->stallSpeed;

  for (int32_t i = 0; i < count; i++) {
    const PMoveAircraft *a = G_Ai_Aircraft(wingmen[i]);
    top = Minf(top, a->maxSpeed);
    stall = Maxf(stall, a->stallSpeed);
  }

  if (extra) {
    top = Minf(top, extra->maxSpeed);
    stall = Maxf(stall, extra->stallSpeed);
  }

  return Pm_FormationSpeed(top, stall);
}

/**
 * @return The wingspan, in metres, that a flight keeps its spacing by: its widest.
 */
static float G_Ai_FlightSpan(const GameClient *leader) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  float span = Pm_Wingspan(G_Ai_Aircraft(leader));
  for (int32_t i = 0; i < count; i++) {
    span = Maxf(span, Pm_Wingspan(G_Ai_Aircraft(wingmen[i])));
  }

  return span;
}

/**
 * @return The leader whose flight the bot should join, or NULL. It is the nearest teammate bot in the
 * air that leads or flies alone, has room, and flies at a speed the bot can keep. Two bots on their
 * own would each wait to join the other, so the lower numbered of them leads, and the higher joins it.
 */
static const GameClient *G_Ai_FindLeader(const GameClient *cl) {

  const GameClient *nearest = NULL;
  float distance = G_AI_JOIN_RANGE;

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    if (pilots[other->ps.client].leader) {
      continue;
    }

    const GameClient *wingmen[G_AI_FLIGHT_SIZE];
    const int32_t count = G_Ai_Wingmen(other, wingmen);

    if (count >= G_AI_FLIGHT_SIZE - 1 || (count == 0 && other->ps.client > cl->ps.client)) {
      continue;
    }

    if (G_Ai_FlightSpeed(other, a) == 0.f) {
      continue;
    }

    const float d = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
    if (d < distance) {
      distance = d;
      nearest = other;
    }
  }

  return nearest;
}

/**
 * @return True if the bot has a teammate bot in the air that it could fly with, near enough to join.
 */
static bool G_Ai_HasCompany(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const PMoveAircraft *b = G_Ai_Aircraft(other);
    if (Pm_FormationSpeed(Minf(a->maxSpeed, b->maxSpeed), Maxf(a->stallSpeed, b->stallSpeed)) == 0.f) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) < G_AI_JOIN_RANGE) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Keeps the bot's flight: it holds its leader while the leader flies, near and not itself
 * following another, and otherwise looks for a flight to join, or leads its own.
 */
static void G_Ai_UpdateFlight(const GameClient *cl, GameAiPilot *p) {

  if (p->leader) {
    const GameClient *leader = p->leader;
    const bool kept = G_Ai_IsAirborne(leader) && !pilots[leader->ps.client].leader && G_OnSameTeam(cl, leader) &&
      Vec3_Distance(cl->entity->s.origin, leader->entity->s.origin) < G_AI_FLIGHT_BREAK;

    if (kept) {
      return;
    }

    p->leader = NULL;
    p->formation = (PMoveFormation) { 0 };
  }

  // a bot that leads wingmen does not give them up to another flight
  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  if (G_Ai_Wingmen(cl, wingmen) == 0) {
    p->leader = G_Ai_FindLeader(cl);
  }
}

/**
 * @return How welcome the enemy is as a target for the bot's flight: near, alone or outnumbered by the
 * flight, below it, and from behind, and the one it hunts already.
 */
static float G_Ai_TargetScore(const GameClient *cl, const GameAiPilot *p, const GameClient *enemy, int32_t strength) {

  const Vec3 origin = cl->entity->s.origin, point = enemy->entity->s.origin;
  const float distance = Vec3_Distance(origin, point);

  int32_t others = 0;
  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];
    if (other != enemy && other->inUse && !G_OnSameTeam(cl, other) && G_Ai_IsFlying(other) &&
        Vec3_Distance(point, other->entity->s.origin) < 700.f) {
      others++;
    }
  }

  float score = -distance / (500.f * p->aggression);

  // alone is best, and an enemy that the flight outnumbers is better than one that outnumbers it
  score += others == 0 ? 2.5f : Clampf(.8f * (strength - 1 - others), -2.4f, 1.6f);

  // diving from above, and from behind
  score += Clampf((origin.z - point.z) / 150.f, -1.5f, 1.5f);

  const Vec3 rear = Vec3_Normalize(Vec3_Subtract(origin, point));
  score -= 1.5f * Vec3_Dot(rear, G_Ai_Forward(enemy));

  if (p->target == enemy->entity) {
    score += 1.5f;
  }

  return score;
}

/**
 * @return The nearest enemy balloon, in the air, that the bot sees, or NULL: a target of opportunity,
 * which only a bot with no aircraft to hunt turns on.
 */
static const GameEntity *G_Ai_SelectBalloon(const GameClient *cl) {

  const GameEntity *best = NULL;
  float nearest = G_AI_SIGHT;

  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    const GameBalloon *b = &balloons[i];
    if (!b->ent || !b->ent->inUse || b->ent->Think != G_Balloon_Think || !G_Balloon_IsFlying(b) ||
        (b->team && b->team == cl->persistent.team)) {
      continue;
    }

    const Vec3 a = cl->entity->s.origin, point = b->ent->s.origin;
    const float distance = Vec3_Distance(a, point);
    if (distance < nearest && gi.Trace(a, point, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f) {
      nearest = distance;
      best = b->ent;
    }
  }

  return best;
}

/**
 * @return The enemy aircraft the bot's flight is best to hunt that the bot sees, or NULL. With none,
 * an enemy balloon it sees.
 */
static const GameEntity *G_Ai_SelectTarget(const GameClient *cl, const GameAiPilot *p) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t strength = 1 + G_Ai_Wingmen(cl, wingmen);

  const GameEntity *best = NULL;
  float bestScore = -FLT_MAX;

  G_ForEachClient(other, {
    if (other == cl || !G_Ai_IsFlying(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
      continue;
    }
    const float score = G_Ai_TargetScore(cl, p, other, strength);
    if (score > bestScore) {
      bestScore = score;
      best = other->entity;
    }
  });

  return best ?: G_Ai_SelectBalloon(cl);
}

/**
 * @return The enemy that has a teammate in its sights, near enough to shoot it, that the bot is best
 * placed to clear: no other teammate bot is nearer to it. Or NULL.
 */
static const GameEntity *G_Ai_Rescue(const GameClient *cl) {

  const GameClient *pursuer = NULL;
  float closest = G_AI_TAIL_RANGE;

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *mate = ge.clients[i];
    if (mate == cl || !mate->inUse || !G_OnSameTeam(cl, mate) || !G_Ai_IsAirborne(mate)) {
      continue;
    }

    const Vec3 mateForward = G_Ai_Forward(mate);

    for (int32_t j = 0; j < sv_maxClients->integer; j++) {
      const GameClient *enemy = ge.clients[j];
      if (!enemy->inUse || G_OnSameTeam(cl, enemy) || !G_Ai_IsFlying(enemy)) {
        continue;
      }

      const Vec3 offset = Vec3_Subtract(enemy->entity->s.origin, mate->entity->s.origin);
      const float distance = Vec3_Length(offset);
      if (distance >= closest || distance < 1.f) {
        continue;
      }

      // behind the teammate, and pointed at it
      const Vec3 dir = Vec3_Scale(offset, 1.f / distance);
      if (Vec3_Dot(dir, mateForward) > -.5f || Vec3_Dot(G_Ai_Forward(enemy), Vec3_Negate(dir)) < .85f) {
        continue;
      }

      closest = distance;
      pursuer = enemy;
    }
  }

  if (!pursuer) {
    return NULL;
  }

  const float mine = Vec3_Distance(cl->entity->s.origin, pursuer->entity->s.origin);
  if (mine > G_AI_RESCUE_RANGE) {
    return NULL;
  }

  // the nearest teammate to it goes, and the others keep their stations
  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];
    if (other == cl || !other->inUse || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const float d = Vec3_Distance(other->entity->s.origin, pursuer->entity->s.origin);
    if (d < mine || (d == mine && other->ps.client < cl->ps.client)) {
      return NULL;
    }
  }

  return pursuer->entity;
}

/**
 * @return The enemy the bot attacks, or NULL. A teammate's pursuer comes first, and is cleared. A
 * wingman attacks what its leader does, or an enemy near it, as its nature bids, and a leader, or a bot
 * on its own, hunts what its flight is best to. A bot that has found no flight, and has company that it
 * waits for, fights only in its own defence until it has waited long enough.
 */
static const GameEntity *G_Ai_ChooseTarget(const GameClient *cl, GameAiPilot *p) {

  const GameEntity *rescue = G_Ai_Rescue(cl);
  if (rescue) {
    p->rescueUntil = gameLevel.time + 3000;
    return rescue;
  }

  if (p->rescueUntil > gameLevel.time && p->target && p->target->client && G_Ai_IsFlying(p->target->client)) {
    return p->target;
  }

  if (p->leader) {
    const GameEntity *shared = pilots[p->leader->ps.client].target;

    if (shared && shared->client && G_Ai_IsFlying(shared->client) &&
        Vec3_Distance(cl->entity->s.origin, shared->s.origin) < G_AI_SIGHT + 500.f) {

      // a bold wingman takes the enemy next to the leader's, which it sees, rather than the same one
      if (p->independence > .6f) {
        const GameEntity *next = NULL;
        float distance = 700.f;

        G_ForEachClient(other, {
          if (other->entity == shared || !G_Ai_IsFlying(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
            continue;
          }
          const float d = Vec3_Distance(shared->s.origin, other->entity->s.origin);
          if (d < distance) {
            distance = d;
            next = other->entity;
          }
        });

        if (next) {
          return next;
        }
      }

      return shared;
    }

    // with nothing to share, an enemy at its very elbow is its own to fight
    const GameEntity *own = G_Ai_SelectTarget(cl, p);
    if (own && Vec3_Distance(cl->entity->s.origin, own->s.origin) < G_AI_SELF_DEFENCE) {
      return own;
    }

    return NULL;
  }

  const GameEntity *target = G_Ai_SelectTarget(cl, p);
  if (!target) {
    return NULL;
  }

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const bool formed = G_Ai_Wingmen(cl, wingmen) > 0;

  if (formed || gameLevel.time - p->spawned > G_AI_FORM_MILLIS || !G_Ai_HasCompany(cl)) {
    return target;
  }

  return Vec3_Distance(cl->entity->s.origin, target->s.origin) < G_AI_SELF_DEFENCE ? target : NULL;
}

/**
 * @return How hard to turn away from the teammates the aircraft is near, as a vector of at most unit
 * length, for it to keep two wingspans clear of each.
 */
static Vec3 G_Ai_Avoid(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);
  Vec3 avoid = Vec3_Zero();

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) > G_AI_AVOID_RANGE) {
      continue;
    }

    const float keep = 3.f * Maxf(Pm_Wingspan(a), Pm_Wingspan(G_Ai_Aircraft(other)));
    avoid = Vec3_Add(avoid, Pm_Separation(cl->entity->s.origin, cl->ps.pmState.velocity,
                                          other->entity->s.origin, other->ps.pmState.velocity, keep));
  }

  return Vec3_Length(avoid) > 1.f ? Vec3_Normalize(avoid) : avoid;
}

/**
 * @return True if a teammate is in the bot's line of fire, near enough to be hit.
 */
static bool G_Ai_FriendInLine(const GameClient *cl, const Vec3 aim, float range) {

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const Vec3 offset = Vec3_Subtract(other->entity->s.origin, cl->entity->s.origin);
    const float distance = Vec3_Length(offset);
    if (distance < range + 20.f && distance > 1.f && Vec3_Dot(Vec3_Scale(offset, 1.f / distance), aim) > cosf(atanf(8.f / distance))) {
      return true;
    }
  }

  return false;
}

/**
 * @return The bot's place among the wingmen of the leader's flight, from 1, or 1 if it is not in it.
 */
static int32_t G_Ai_Place(const GameClient *cl, const GameClient *leader) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  for (int32_t i = 0; i < count; i++) {
    if (wingmen[i] == cl) {
      return i + 1;
    }
  }

  return 1;
}

/**
 * @brief Flies the bot at its station off its leader, as the formation law bids: the slot is back and
 * to the side of the leader, by its place in the flight, in an echelon or a line abreast as it likes.
 */
static void G_Ai_Formation(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a) {

  const GameClient *leader = p->leader;
  const int32_t place = G_Ai_Place(cl, leader);

  const Vec3 velocity = leader->ps.pmState.velocity;
  const Vec3 nose = Vec3_Length(velocity) > 5.f ? velocity : G_Ai_Forward(leader);
  const Vec3 forward = Vec3_Normalize(MakeVec3(nose.x, nose.y, 0.f));
  const Vec3 right = Vec3_Cross(forward, Vec3_Up());

  const float span = G_Ai_FlightSpan(leader);

  // wingmen take the leader's right and left in turn, and each rank sits further out and back
  const float rank = (float) ((place + 1) / 2);
  const float side = (place & 1) ? 1.f : -1.f;

  // a leader that turns hard, for an enemy, the ground or the edge, is not turned into: they stand off
  const Vec3 leaderDirection = pilots[leader->ps.client].direction;
  const float widen = Vec3_Length(velocity) > 5.f &&
    Vec3_Dot(Vec3_Normalize(velocity), leaderDirection) < cosf(Radians(G_AI_BREAK)) ? G_AI_BREAK_WIDEN : 1.f;

  const float back = (p->abreast ? .8f : 2.5f) * span * p->spacing * rank * widen;
  const float lateral = 4.f * span * p->spacing * rank * side * widen;

  Vec3 slot = Vec3_Fmaf(leader->entity->s.origin, -back, forward);
  slot = Vec3_Fmaf(slot, lateral, right);

  Pm_FormationCourse(a, &cl->ps.pmState, slot, velocity, G_WindAt(cl->entity->s.origin), G_Ai_Avoid(cl), G_AI_DECISION_MILLIS / 1000.f,
                     &p->formation, &p->direction, &p->throttle);
}

/**
 * @brief Decides where the bot flies, how fast, and whether it fires: away from the ground first,
 * then back from the map's edge, then after the enemy its flight hunts, and otherwise in formation
 * with its leader, or on patrol with its wingmen, or by itself.
 */
static void G_Ai_Decide(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;

  // what flies it is its airspeed, and what it makes good is its ground track
  const float speed = Vec3_Length(Vec3_Subtract(velocity, G_WindAt(origin)));

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  const Vec3 level = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  const float bestClimb = asinf(Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f));

  p->fire = false;

  // on the ground, it flies off alone: it joins a flight in the air
  if (cl->ps.pmState.flags & PMF_ON_GROUND) {
    p->leader = NULL;
    p->target = G_Ai_SelectTarget(cl, p);
  } else {
    G_Ai_UpdateFlight(cl, p);
    p->target = G_Ai_ChooseTarget(cl, p);
  }

  // the ground beneath it, and ahead of it along its flight path
  const Vec3 below = Vec3_Fmaf(origin, -2.f * G_AI_FLOOR, Vec3_Up());
  const float height = gi.Trace(origin, below, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction * 2.f * G_AI_FLOOR;

  const Vec3 ahead = Vec3_Fmaf(origin, G_AI_LOOK_AHEAD, velocity);
  const bool closing = gi.Trace(origin, ahead, Box3_Expand(Box3_Zero(), 3.f), cl->entity, CONTENTS_MASK_SOLID).fraction < 1.f;

  if (height < G_AI_FLOOR || closing) {
    const float climb = speed > 1.3f * a->stallSpeed ? 2.f * bestClimb : .8f * bestClimb;
    p->direction = Vec3_Fmaf(Vec3_Scale(level, cosf(climb)), sinf(climb), Vec3_Up());

    // it keeps clear of its teammates as it pulls up, but never turns down toward the ground for one
    Vec3 avoid = G_Ai_Avoid(cl);
    avoid.z = Maxf(avoid.z, 0.f);
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, avoid));
    p->throttle = 1.f;
    return;
  }

  if (fabsf(origin.x) > G_AI_EDGE || fabsf(origin.y) > G_AI_EDGE) {
    p->direction = Vec3_Normalize(MakeVec3(-origin.x, -origin.y, 0.f));
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, G_Ai_Avoid(cl)));
    p->throttle = .9f;
    return;
  }

  if (p->target) {
    // an aircraft flies, and a balloon hangs, swaying a metre or two a second, which is as still
    const Vec3 targetVelocity = p->target->client ? p->target->client->ps.pmState.velocity : Vec3_Zero();
    const float distance = Vec3_Distance(origin, p->target->s.origin);
    const Vec3 lead = Pm_GunLead(origin, velocity, p->target->s.origin, targetVelocity);

    // too near, and closing, it breaks away to its side and up, rather than colliding
    const Vec3 toward = Vec3_Normalize(Vec3_Subtract(p->target->s.origin, origin));
    if (distance < 60.f && Vec3_Dot(Vec3_Subtract(velocity, targetVelocity), toward) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(Vec3_Cross(toward, Vec3_Up()), .5f, Vec3_Up()));
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, G_Ai_Avoid(cl)));
      p->throttle = 1.f;
      return;
    }

    // from afar it comes in above the target, to dive on it, and flies down onto its lead as it nears
    p->direction = lead;

    const float lift = Clampf01((distance - 400.f) / 400.f) * Minf(G_AI_APPROACH_HEIGHT, .15f * distance);
    if (lift > 0.f && origin.z < p->target->s.origin.z + lift) {
      const Vec3 above = Vec3_Normalize(Vec3_Subtract(Vec3_Fmaf(p->target->s.origin, lift, Vec3_Up()), origin));
      const float share = Clampf01(lift / G_AI_APPROACH_HEIGHT);
      p->direction = Vec3_Normalize(Vec3_Mix(lead, above, share));
    }

    // it keeps out of a dive it can not pull out of above the ground
    if (height < 4.f * G_AI_FLOOR) {
      p->direction.z = Maxf(p->direction.z, -.4f);
    }
    p->throttle = 1.f;

    // a wingman arrives a little behind its leader, and each after the one before, and so is not on its
    // tail as it breaks
    if (p->leader) {
      p->throttle = 1.f - G_AI_STAGGER * G_Ai_Place(cl, p->leader);
    }

    // a wingman comes in to its side of the target, which spreads the flight across its tail, rather
    // than all of it on one point
    if (p->leader && distance > G_AI_FAN_RANGE) {
      const Vec3 across = Vec3_Normalize(Vec3_Cross(p->direction, Vec3_Up()));
      const float side = (G_Ai_Place(cl, p->leader) & 1) ? 1.f : -1.f;
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, side * Minf(G_AI_FAN, .1f * distance) / distance, across));
    }

    // and clear of its teammates, who fly the same enemy down
    const Vec3 avoid = G_Ai_Avoid(cl);
    if (Vec3_Length(avoid) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, avoid));
    }

    // it fires within range when its guns bear on the target's span, and no teammate is in the way
    const float range = G_AI_FIRE_RANGE * Mixf(.85f, 1.15f, Clampf01((p->aggression - .7f) / .6f));
    const float bearing = acosf(Clampf(Vec3_Dot(forward, lead), -1.f, 1.f));
    p->fire = distance < range && bearing < atanf(4.f / Maxf(distance, 1.f)) && !G_Ai_FriendInLine(cl, forward, distance);
    return;
  }

  if (p->leader) {
    G_Ai_Formation(cl, p, a);
    return;
  }

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(cl, wingmen);

  // a leader that has lost its wingmen turns back for them, as they fly back to it
  Vec3 gather = Vec3_Zero();
  float straggler = 0.f;

  for (int32_t i = 0; i < count; i++) {
    gather = Vec3_Add(gather, wingmen[i]->entity->s.origin);
    straggler = Maxf(straggler, Vec3_Distance(origin, wingmen[i]->entity->s.origin));
  }

  if (straggler > G_AI_REGROUP) {
    p->waypoint = Vec3_Scale(gather, 1.f / count);
  } else if (Vec3_Equal(p->waypoint, Vec3_Zero()) || Vec3_Distance(origin, p->waypoint) < 400.f) {
    p->waypoint = MakeVec3(RandomRangef(-G_AI_EDGE, G_AI_EDGE) * .85f, RandomRangef(-G_AI_EDGE, G_AI_EDGE) * .85f,
                           RandomRangef(G_AI_PATROL_LOW, G_AI_PATROL_HIGH));
  }

  Vec3 dir = Vec3_Normalize(Vec3_Subtract(p->waypoint, origin));
  dir.z = Clampf(dir.z, -sinf(Radians(20.f)), sinf(.8f * bestClimb));
  p->direction = Vec3_Normalize(dir);
  p->throttle = .85f;

  const Vec3 avoid = G_Ai_Avoid(cl);
  if (Vec3_Length(avoid) > 0.f) {
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, avoid));
  }

  // a leader flies gently, at a speed that its wingmen can keep, which they can not if it turns hard
  // or runs from them
  if (count > 0 && speed > 10.f) {
    p->direction = Pm_LimitTurn(Vec3_Normalize(velocity), p->direction, G_AI_LEADER_TURN);

    float cruise = G_Ai_FlightSpeed(cl, NULL);
    if (cruise == 0.f) {
      cruise = .75f * a->maxSpeed;
    }
    if (straggler > G_AI_STRAGGLER) {
      cruise *= .92f;
    }

    p->throttle = Clampf(.7f + .06f * (cruise - speed), .2f, 1.f);
  } else if (count == 0 && G_Ai_HasCompany(cl)) {
    // alone, with others to wait for, it loiters
    p->throttle = .7f;
  }
}

/**
 * @brief Flies the bot as a pilot would: it decides, now and then, where to fly and whether to fire,
 * and works the stick toward it each pass, levers set as the client game sets a player's. On the
 * ground, it runs to fly off; stalled or spinning, the auto-level recovers it. Dead, it keeps
 * pressing the trigger, to spawn again.
 */
static void G_Ai_PrepareCommand_Aces(GameClient *cl, PMoveCmd *cmd) {

  GameAiPilot *p = &pilots[cl->ps.client];

  if (cl->entity->dead) {
    p->flying = false;
    p->leader = NULL;
    p->target = NULL;
    p->formation = (PMoveFormation) { 0 };
    p->rescueUntil = 0;

    if (gameLevel.frameNum & 1) {
      cmd->buttons = BUTTON_ATTACK;
    }
    return;
  }

  if (cl->ps.pmState.type != PM_NORMAL) {
    return;
  }

  if (!p->flying) {
    p->flying = true;
    p->spawned = gameLevel.time;
    p->spacing = RandomRangef(.9f, 1.3f);
    p->aggression = RandomRangef(.7f, 1.3f);
    p->independence = RandomRangef(0.f, 1.f);
    p->abreast = RandomRangef(0.f, 1.f) < .3f;
  }

  const GameAircraftState *s = &aircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  if (gameLevel.time >= p->nextDecision) {
    G_Ai_Decide(cl, p, a);
    p->nextDecision = gameLevel.time + G_AI_DECISION_MILLIS;
  }

  const float middle = .5f * (a->temperatureMin + a->temperatureMax);

  PMoveControls controls = {
    .throttle = p->throttle,
    .mixture = Pm_IdealMixture(a, cl->entity->s.origin.z),
    .radiator = Clampf(.5f + 2.f * (s->temperature - middle) / (a->temperatureMax - a->temperatureMin), 0.f, 1.f),
  };

  if (cl->ps.pmState.flags & PMF_ON_GROUND) {
    controls.throttle = 1.f;
  }

  // it flies by the air and navigates by the ground: toward a place it crabs into the wind, and at a
  // target it points its guns, whose bullets the wind does not carry, straight at the lead
  const Vec3 wind = G_WindAt(cl->entity->s.origin);
  Vec3 direction = p->direction;
  if (!p->target) {
    direction = Pm_CrabCourse(direction, wind, Vec3_Length(Vec3_Subtract(cl->ps.pmState.velocity, wind)));
  }

  Pm_FlyTowardInWind(a, &cl->ps.pmState, direction, wind, &controls);

  Pm_EncodeControls(&controls, cmd);

  if (cl->ps.pmState.flags & (PMF_STALLED | PMF_SPINNING)) {
    cmd->buttons |= BUTTON_AUTO_LEVEL;
  }

  if (p->fire) {
    cmd->buttons |= BUTTON_ATTACK;
  }
}

/**
 * @brief How a wreck falls: no faster than a spinning aircraft descends, in metres per second; its
 * spin, in degrees per second, if it was spinning or broke up, or else the gentler turn it falls
 * into; the pitch and bank its nose falls to as it turns; and how long it burns where it crashed, in
 * milliseconds, before it is cleared away.
 */
#define G_WRECK_DESCENT 55.f
#define G_WRECK_SPIN 150.f
#define G_WRECK_TURN 12.f
#define G_WRECK_PITCH 60.f
#define G_WRECK_BANK 30.f
#define G_WRECK_BURN_MILLIS 30000

/**
 * @brief The least upward slope of the normal of a surface that a wreck lies on. It slides down any
 * steeper, rather than stopping in the air against it.
 */
#define G_WRECK_FLOOR .7f

/**
 * @brief A wreck that strikes something and moves less than this, in metres, in a tick lies on it,
 * however steep: it is wedged, or slid to rest, and would otherwise slide on forever in place.
 */
#define G_WRECK_REST .01f

/**
 * @return The angle, in degrees, that `from` turns by the shortest way to reach `to`.
 */
static float G_Wreck_AngleTo(float from, float to) {
  return ClampEuler(to - from + 180.f) - 180.f;
}

/**
 * @brief Clears a wreck away, once its pilot no longer watches it: they respawned, or left.
 */
static void G_Wreck_Burnout(GameEntity *ent) {

  if (ent->owner && ent->owner->inUse && ent->owner->client && ent->owner->client->corpse == ent) {
    ent->nextThink = gameLevel.time + 1000;
    return;
  }

  G_FreeEntity(ent);
}

/**
 * @brief The wreck strikes the ground, or anything solid: it stops, a burst of flame and smoke goes
 * up, and it lies burning.
 */
static void G_Wreck_Crash(GameEntity *ent) {

  ent->velocity = Vec3_Zero();

  // its engine stops where it struck, and burns: its propeller no longer turns, nor is it heard,
  // over the respawn menu its pilot watches it from
  ent->s.effects = (ent->s.effects & ~(EF_ENGINE_SMOKE | EF_ENGINE_STATE)) | EF_ENGINE_FIRE | EF_ENGINE_OUT;

  PMoveControls controls;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(ent->s.data, &controls, &rpm, &lost);
  ent->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, 0.f, lost);

  G_AircraftCrash(ent->s.origin, ent->s.number);

  ent->Think = G_Wreck_Burnout;
  ent->nextThink = gameLevel.time + G_WRECK_BURN_MILLIS;
}

/**
 * @brief The wreck falls, spinning, its nose dropping, as fast as gravity and its drag allow, until
 * it strikes something.
 */
static void G_Wreck_Fall(GameEntity *ent) {

  const float dt = QUETOO_TICK_SECONDS;

  // drag that grows as the square of its speed through the air holds it to its descent, and the air
  // carries it downwind
  const Vec3 wind = G_WindAt(ent->s.origin);

  Vec3 velocity = Vec3_Subtract(ent->velocity, wind);
  velocity.z -= PM_GRAVITY * dt;

  const float drag = PM_GRAVITY * Vec3_Length(velocity) / (G_WRECK_DESCENT * G_WRECK_DESCENT);
  velocity = Vec3_Add(Vec3_Scale(velocity, Maxf(0.f, 1.f - drag * dt)), wind);

  const float down = G_Wreck_AngleTo(0.f, Vec3_Euler(Vec3_Down()).x);
  const float pitch = down * G_WRECK_PITCH / 90.f;
  const float bank = copysignf(G_WRECK_BANK, ent->avelocity.y);

  ent->s.angles.x += G_Wreck_AngleTo(ent->s.angles.x, pitch) * Minf(1.f, dt);
  ent->s.angles.y = ClampEuler(ent->s.angles.y + ent->avelocity.y * dt);
  ent->s.angles.z += G_Wreck_AngleTo(ent->s.angles.z, bank) * Minf(1.f, dt);

  const Vec3 end = Vec3_Fmaf(ent->s.origin, dt, velocity);
  const CollisionTrace tr = gi.Trace(ent->s.origin, end, Box3f(1.f, 1.f, 1.f), ent, CONTENTS_MASK_SOLID);

  const float moved = Vec3_Distance(ent->s.origin, tr.end);

  ent->s.origin = tr.end;
  ent->velocity = velocity;

  if (tr.startSolid || (tr.fraction < 1.f && (tr.plane.normal.z > G_WRECK_FLOOR || moved < G_WRECK_REST))) {
    G_Wreck_Crash(ent);
  } else {

    // a wall, a cliff or a roof's edge does not stop it: it slides down along it, to the ground
    if (tr.fraction < 1.f) {
      const float into = -Vec3_Dot(ent->velocity, tr.plane.normal);
      ent->velocity = Vec3_Fmaf(ent->velocity, Maxf(0.f, into) * 1.001f, tr.plane.normal);
    }

    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }

  gi.LinkEntity(ent);
}

/**
 * @brief How long a wreck that comes to rest on its wheels, or rolls on them, lies there before it
 * burns, in milliseconds, and the speed, in metres per second, below which it lies at once.
 */
#define G_WRECK_ROLL_MILLIS 4000
#define G_WRECK_ROLL_SPEED 2.f

/**
 * @brief An aircraft whose pilot was killed, flying on without them: the state of its movement, the
 * statistics that the movement reads its engine and surfaces by, the stick as the pilot slumped on
 * it, and when it was last let go of. A wreck holds one while it flies, in the slot its `count` names.
 */
typedef struct {
  GameEntity *wreck;
  PMoveState s;
  int16_t stats[MAX_STATS];
  PMoveControls controls;
  uint8_t buttons;
  int32_t lost;
  float rpm;
  uint32_t flyTime;
  uint32_t groundTime;
} GameWreckFlight;

static GameWreckFlight wreckFlights[MAX_CLIENTS];

/**
 * @brief The wreck that the move flies, which its trace does not strike.
 */
static GameEntity *flyingWreck;

/**
 * @brief Clips a wreck's move to the world, as an aircraft's, which other aircraft pass through.
 */
static CollisionTrace G_Wreck_FlyTrace(const Vec3 start, const Vec3 end, const Box3 bounds) {
  return gi.Trace(start, end, bounds, flyingWreck, CONTENTS_MASK_CLIP_CORPSE);
}

/**
 * @return The flight of the wreck, or NULL if it has none.
 */
static GameWreckFlight *G_Wreck_Flight(const GameEntity *wreck) {

  if (wreck->count < 0 || wreck->count >= MAX_CLIENTS) {
    return NULL;
  }

  GameWreckFlight *flight = &wreckFlights[wreck->count];
  return flight->wreck == wreck ? flight : NULL;
}

/**
 * @brief The wreck flies on, as its aircraft did, through the flight model, with the stick stuck
 * where its pilot slumped on it, and creeping toward nose down, until it strikes the ground or the
 * world, or lies on its wheels, or comes down in water. Past its time limit, it falls as one that
 * the flight model can not fly does.
 */
static void G_Wreck_Fly(GameEntity *ent) {

  GameWreckFlight *flight = G_Wreck_Flight(ent);
  if (!flight) {
    ent->Think = G_Wreck_Fall;
    G_Wreck_Fall(ent);
    return;
  }

  if (gameLevel.time - flight->flyTime > PM_SLUMP_LIMIT) {
    flight->wreck = NULL;
    ent->avelocity.y = Randomf() < .5f ? -G_WRECK_SPIN : G_WRECK_SPIN;
    ent->Think = G_Wreck_Fall;
    G_Wreck_Fall(ent);
    return;
  }

  const float dt = QUETOO_TICK_SECONDS;

  PMove pm = { 0 };
  pm.s = flight->s;
  pm.stats = flight->stats;
  pm.PointContents = gi.PointContents;
  pm.BoxContents = gi.BoxContents;
  pm.Trace = G_Wreck_FlyTrace;

  flyingWreck = ent;
  Pm_SetWindTime(gameLevel.time);
  Pm_FlyWreck(&pm, &flight->controls, flight->buttons, dt);
  flyingWreck = NULL;

  Pm_SlumpCreep(&flight->controls, dt);

  flight->s = pm.s;

  ent->s.origin = pm.s.origin;
  ent->s.angles = pm.angles;
  ent->velocity = pm.s.velocity;
  ent->s.data = Pm_PackAircraftData(&flight->controls, flight->rpm, flight->lost);

  gi.LinkEntity(ent);

  // it ends where it strikes the ground or the world, or comes down in water, or lies on its wheels
  const float speed = Vec3_Length(pm.s.velocity);

  bool ends = (pm.s.flags & PMF_CRASHED) || (gi.PointContents(pm.s.origin) & CONTENTS_MASK_LIQUID);

  if (pm.s.flags & PMF_ON_GROUND) {
    if (!flight->groundTime) {
      flight->groundTime = gameLevel.time;
    }
    ends |= speed < G_WRECK_ROLL_SPEED || gameLevel.time - flight->groundTime > G_WRECK_ROLL_MILLIS;
  } else {
    flight->groundTime = 0;
  }

  if (ends) {
    flight->wreck = NULL;
    G_Wreck_Crash(ent);
  } else {
    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }
}

/**
 * @brief Gives the wreck of the client's aircraft its flight, if the flight model can fly it: from
 * the state of the aircraft as its pilot died, with the stick slumped. An aircraft that crashed
 * while it was flown falls as the movement can not fly it; one that broke up flies, as it was
 * flown, without what separated.
 * @return True if the wreck flies.
 */
static bool G_Wreck_BeginFlight(GameClient *cl, GameEntity *wreck, const Vec3 velocity) {

  const GameAircraftState *s = &aircraft[cl->ps.client];

  if (cl->ps.pmState.flags & PMF_CRASHED) {
    return false;
  }

  GameWreckFlight *flight = NULL;
  for (int32_t i = 0; i < MAX_CLIENTS && !flight; i++) {
    const GameWreckFlight *f = &wreckFlights[i];
    if (!f->wreck || !f->wreck->inUse || f->wreck->Think != G_Wreck_Fly || f->wreck->count != i) {
      flight = &wreckFlights[i];
      wreck->count = i;
    }
  }

  if (!flight) {
    return false;
  }

  G_WriteAircraftStats(cl);

  memset(flight, 0, sizeof(*flight));
  flight->wreck = wreck;
  flight->s = cl->ps.pmState;
  flight->s.origin = wreck->s.origin;
  flight->s.velocity = velocity;
  flight->s.flags &= ~PMF_TIME_TELEPORT;

  memcpy(flight->stats, cl->ps.stats, sizeof(flight->stats));

  // no hand on the stick: it is the pilot's whole, whatever they were wounded to
  flight->stats[STAT_HEALTH] = (int16_t) PM_PILOT_HEALTH;

  const float dice[] = { Randomf(), Randomf(), Randomf(), Randomf() };
  const PMoveControls held = Pm_Controls(&cl->cmd);
  flight->controls = Pm_Slump(&held, dice);
  flight->buttons = cl->cmd.buttons;

  flight->lost = G_LostSurfaces(s);
  flight->rpm = s->power > 0.f ? s->rpm : 0.f;
  flight->flyTime = gameLevel.time;

  return true;
}

/**
 * @return Whoever did the dead pilot the most harm since they spawned, who is credited with downing
 * them however they came down; or, if no other harmed them, whoever dealt the blow.
 */
static GameEntity *G_ClientKiller_Aces(GameClient *cl, GameEntity *attacker, uint32_t mod) {

  const GameAircraftState *s = &aircraft[cl->ps.client];

  GameEntity *killer = NULL;
  float most = 0.f;

  G_ForEachClient(other, {
    if (other != cl && other->entity && other->entity->inUse && s->harm[other->ps.client] > most) {
      most = s->harm[other->ps.client];
      killer = other->entity;
    }
  });

  return killer ?: attacker;
}

/**
 * @brief Adds the points to the client's score, and their team's, which is the sum of theirs.
 */
static void G_ScorePoints(GameClient *cl, int32_t points) {

  cl->persistent.score += points;

  if (gameLevel.teams && cl->persistent.team) {
    cl->persistent.team->frags += points;
  }
}

/**
 * @brief Scores a downed aircraft: a kill, and its points, to whoever did it the most harm, and an
 * assist's to every other who harmed it. A suicide, a crash nobody else had a hand in, or a
 * teammate's kill, scores as ever.
 */
static void G_ClientScoreKill_Aces(GameClient *cl, GameEntity *killer, uint32_t mod) {

  if (!killer || !killer->client || killer->client == cl) {
    previous.ClientScoreKill(cl, killer, mod);
    return;
  }

  // downing one of their own side costs the pilot a kill's worth, and their side with them
  if (G_OnSameTeam(killer->client, cl)) {
    killer->client->persistent.frags--;
    G_ScorePoints(killer->client, -G_KILL_POINTS);
    return;
  }

  killer->client->persistent.frags++;
  G_ScorePoints(killer->client, G_KILL_POINTS);

  const GameAircraftState *s = &aircraft[cl->ps.client];

  G_ForEachClient(other, {
    if (other != cl && other != killer->client && other->entity && other->entity->inUse && s->harm[other->ps.client] > 0.f) {
      G_ScorePoints(other, G_ASSIST_POINTS);
      other->persistent.assists++;
    }
  });
}

/**
 * @brief A client who leaves took their harm with them: it credits no one who takes their place.
 */
static void G_ClientWillDisconnect_Aces(GameClient *cl) {

  previous.ClientWillDisconnect(cl);

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    aircraft[i].harm[cl->ps.client] = 0.f;
  }

  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    balloons[i].harm[cl->ps.client] = 0.f;
  }
}

/**
 * @brief An aircraft whose pilot dies leaves its wreck, its own entity, which their view follows
 * while they are dead. It flies on, without a pilot at the stick, down to the ground, or falls out of
 * the sky, spinning in, if it can not be flown; it crashes in a burst of flame, and burns where it
 * lies for a while after they respawn. It leaves no giblets.
 */
static void G_ClientLeaveBody_Aces(GameClient *cl, uint32_t mod, const Vec3 velocity) {

  GameEntity *ent = cl->entity;

  GameEntity *wreck = G_AllocEntity("aircraft_wreck");

  wreck->s.origin = ent->s.origin;
  wreck->s.angles = ent->s.angles;
  wreck->s.model1 = ent->s.model1;
  wreck->s.client = cl->persistent.corpseSlot;
  const int32_t state = ent->s.effects & EF_ENGINE_STATE;
  // its engine's state goes with it: heavy, or out, so that one that had stopped is not heard as it falls
  wreck->s.effects = EF_CLIENT | EF_CORPSE | (ent->s.effects & (EF_ENGINE_SMOKE | EF_ENGINE_FIRE)) |
                     (state == EF_ENGINE_HEAVY || state == EF_ENGINE_OUT ? state : 0);
  // its propeller turns on, as its engine runs on, or windmills
  const GameAircraftState *craft = &aircraft[cl->ps.client];
  wreck->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, craft->rpm, G_LostSurfaces(craft));

  wreck->bounds = ent->bounds;
  wreck->solid = SOLID_NOT;
  wreck->moveType = MOVE_TYPE_NONE;
  wreck->clipMask = CONTENTS_MASK_SOLID;
  wreck->velocity = velocity;

  // it spins on if it was spinning, or spins in if its airframe broke up; else it turns a little as
  // its nose falls, and dives in
  const bool spins = (cl->ps.pmState.flags & PMF_SPINNING) || craft->airframe <= 0.f;
  const bool right = (cl->ps.pmState.flags & PMF_SPINNING) ? (cl->ps.pmState.flags & PMF_SPIN_RIGHT) : Randomf() < .5f;
  wreck->avelocity.y = (right ? -1.f : 1.f) * (spins ? G_WRECK_SPIN : G_WRECK_TURN);

  wreck->owner = ent;
  wreck->Think = G_Wreck_Fall;
  wreck->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  // its aircraft flies on without its pilot, if the movement can fly it
  if (G_Wreck_BeginFlight(cl, wreck, velocity)) {
    wreck->Think = G_Wreck_Fly;
  }

  gi.LinkEntity(wreck);

  // one that crashed while it was flown has no speed, and no spin, left: it settles where it struck
  // if that was the ground, and falls on down to it if it was a wall, or a wing's brush with a hill
  if (cl->ps.pmState.flags & PMF_CRASHED) {
    wreck->velocity = wreck->avelocity = Vec3_Zero();
  }

  // the pilot watches their wreck, and their own entity, hidden, is carried along with it
  cl->corpse = wreck;
  cl->ps.entity = wreck->s.number;

  ent->solid = SOLID_NOT;
  ent->serverFlags |= SVF_NO_CLIENT;

  ent->s.event = EV_NONE;
  ent->s.effects = 0;
  ent->s.trail = TRAIL_NONE;
  ent->s.model1 = 0;
  ent->s.model2 = 0;
  ent->s.model3 = 0;
  ent->s.model4 = 0;
  ent->s.sound = 0;
}

/**
 * @return True for a bot, which joins the smaller side; a player chooses their side in the respawn
 * menu, by their `team`.
 */
static bool G_AutoJoin_Aces(const GameClient *cl) {
  return cl->ai;
}

/**
 * @brief A pilot who asks for another side, by their `team`, joins it as they next spawn, from the
 * respawn menu, with the aircraft they choose there. Changing sides in the air would leave them
 * flying the other side's aircraft.
 */
static void G_ClientRequestTeam_Aces(GameClient *cl) {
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
} GameLiveries;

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

  if (*name && Str_CaseCompare(name, "default")) {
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
 * `<livery>.skin`, or `default`, which is the aircraft as modelled and needs no file. A player flies
 * the livery they chose in the respawn menu, the variant of their user info's skin, if it is of the
 * aircraft they fly. A bot flies one of its aircraft's liveries, every one of which is a scheme that
 * the type flew in, most of them famous aces' own: chosen by its slot, so that it keeps its livery
 * from one flight to the next, and the bots that fly one type are spread over its liveries.
 */
static void G_AircraftLivery(const GameClient *cl, const char *userInfo, const PMoveAircraft *a, char *livery, size_t size) {

  Str_Copy(livery, "default", size);

  if (cl->ai) {
    GameLiveries liveries = { .count = 1 };
    Str_Copy(liveries.names[0], "default", MAX_QPATH);

    gi.EnumerateFiles(va("models/aircraft/%s/*.skin", Pm_AircraftModel(a)), G_AircraftLivery_enumerate, &liveries);
    qsort(liveries.names + 1, liveries.count - 1, MAX_QPATH, G_AircraftLivery_comparator);

    Str_Copy(livery, liveries.names[cl->ps.client % liveries.count], size);
    return;
  }

  char skin[MAX_QPATH];
  InfoString_Get(userInfo, "skin", skin, sizeof(skin));

  const size_t length = strlen(a->name);
  if (!Str_CaseCompareN(skin, a->name, length) && skin[length] == '/' && skin[length + 1]) {
    Str_Copy(livery, skin + length + 1, size);
  }
}

/**
 * @brief A pilot is published as the aircraft they fly, which they chose as they spawned, rather
 * than the one they ask for: a skin they choose in the air waits for their next spawn, and one of
 * the other side's aircraft is not theirs to fly. Their own livery of it, if they asked for one of
 * it, or else its default. A client game that has no such livery draws the default.
 */
static void G_ClientSkin_Aces(const GameClient *cl, const char *userInfo, char *skin, size_t size) {

  // a spectator flies nothing until they join from the respawn menu, and is published as none
  if (cl->persistent.spectator) {
    *skin = '\0';
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);

  char livery[MAX_QPATH];
  G_AircraftLivery(cl, userInfo, a, livery, sizeof(livery));

  Str_Format(skin, size, "%s/%s", a->name, livery);
}

/**
 * @brief The speed, in metres per second, under which an aircraft on the ground is at rest.
 */
#define G_FINISH_FLIGHT_SPEED 2.f

/**
 * @brief Answers `finishFlight`: a pilot whose aircraft sits on the ground, at rest or nearly so,
 * ends their flight and returns to the respawn menu, as a pilot does after a death, but with no
 * death, no frags and no score lost, and no wreck left. They leave their side as any spectator
 * does, and choose one again to fly.
 */
static void G_FinishFlight(GameClient *cl) {

  if (gameLevel.intermission.time || !cl->entity) {
    return;
  }

  if (cl->persistent.spectator || cl->entity->dead) {
    gi.ClientPrint(cl, PRINT_HIGH, "You are not flying\n");
    return;
  }

  if (!(cl->ps.pmState.flags & PMF_ON_GROUND) || Vec3_Length(cl->ps.pmState.velocity) >= G_FINISH_FLIGHT_SPEED) {
    gi.ClientPrint(cl, PRINT_HIGH, "Land and stop first\n");
    return;
  }

  // not voluntary, in the sense G_ClientRespawn means it: that clears the pilot's scores
  G_ClientSpectate(cl, false);

  gi.BroadcastPrint(PRINT_HIGH, "%s finished their flight\n", cl->persistent.netName);
}

/**
 * @brief Answers `respawn`, which the respawn menu sends, with the side, the aircraft and the spawn
 * the pilot chose by their user info: a spectator joins their side and spawns, and a dead pilot
 * flies again as soon as their respawn delay allows, as though they had pressed fire then.
 */
static bool G_HandleClientCommand_Aces(GameClient *cl, const char *cmd) {

  if (!Str_CaseCompare(cmd, "finishFlight")) {
    G_FinishFlight(cl);
    return true;
  }

  // an aircraft's guns are its own: there is no weapon or item to use, nor to drop, whatever a
  // pilot's binds from Quetoo ask
  if (!Str_CaseCompare(cmd, "use") || !Str_CaseCompare(cmd, "drop")) {
    return true;
  }

  if (Str_CaseCompare(cmd, "respawn")) {
    return previous.HandleClientCommand(cl, cmd);
  }

  if (gameLevel.intermission.time || !cl->entity) {
    return true;
  }

  // the side their team names, which they join, or change to while they are dead
  const GameTeam *team = G_RequestedTeam(cl);
  if (gameLevel.teams && !team) {
    gi.ClientPrint(cl, PRINT_HIGH, "Choose a side first\n");
    return true;
  }

  if (cl->persistent.spectator) {
    if (gameLevel.teams) {
      G_AddClientToTeam(cl, team->name);
    }
    cl->persistent.spectator = false;
    G_ClientRespawn(cl, true);
    return true;
  }

  if (cl->entity->dead) {
    if (gameLevel.teams && cl->persistent.team != team) {
      G_AddClientToTeam(cl, team->name);
    }
    aircraft[cl->ps.client].respawn = true;
  }

  return true;
}

/**
 * @brief Presses fire for a dead pilot who asked to respawn, each command until they do, since they
 * may ask before their delay is up. A packet carries the request and the user info that names their
 * choice on its reliable channel, ahead of the commands that think, so the spawn sees the choice.
 */
static void G_ClientWillThink_Aces(GameClient *cl, const PMoveCmd *cmd) {

  previous.ClientWillThink(cl, cmd);

  if (aircraft[cl->ps.client].respawn && cl->entity->dead) {
    cl->latchedButtons |= BUTTON_ATTACK;
  }
}

/**
 * @brief Module initialization and hook registration.
 */
void G_Module_Init(void) {

  // the war's two sides fly for the first two teams, each from its own end of a map: the Entente
  // in blue, and the Central Powers in red, whatever the teams are called elsewhere
  GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

  Str_Copy(entente->name, "Entente", sizeof(entente->name));
  entente->color = TEAM_COLOR_BLUE;
  entente->shirt = entente->pants = entente->helmet = Color4f(0.f, 0.f, 1.f, 1.f);

  Str_Copy(central->name, "Central Powers", sizeof(central->name));
  central->color = TEAM_COLOR_RED;
  central->shirt = central->pants = central->helmet = Color4f(1.f, 0.f, 0.f, 1.f);

  g_scoreLimit = gi.AddCvar("g_scoreLimit", "default", CVAR_SERVER_INFO, "The score limit per level: \"default\" defers to the built-in limit, else 100.");
  g_scoreLimit->modified = false;

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    setting->cvar = gi.AddCvar(setting->name, "default", CVAR_SERVER_INFO, setting->help);
    setting->cvar->modified = false;
  }

  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    GameWindSetting *setting = &windSettings[i];

    setting->cvar = gi.AddCvar(setting->name, "default", CVAR_SERVER_INFO, setting->help);
    setting->cvar->modified = false;
  }

  // G_Init runs on every server initialization, and the module is not always
  // unloaded in between, so installing twice would point previous at ourselves.
  if (!installed) {
    installed = true;

    previous.PrepareMove = G_PrepareMove;
    G_PrepareMove = G_PrepareMove_Aces;

    previous.PrepareSpawn = G_PrepareSpawn;
    G_PrepareSpawn = G_PrepareSpawn_Aces;

    previous.FrameDidEnd = G_FrameDidEnd;
    G_FrameDidEnd = G_FrameDidEnd_Aces;

    previous.ClientDidMove = G_ClientDidMove;
    G_ClientDidMove = G_ClientDidMove_Aces;

    previous.WriteStats = G_WriteStats;
    G_WriteStats = G_WriteStats_Aces;

    previous.WriteScore = G_WriteScore;
    G_WriteScore = G_WriteScore_Aces;

    previous.LocateDamage = G_LocateDamage;
    G_LocateDamage = G_LocateDamage_Aces;

    previous.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Aces;

    previous.LevelWillSpawn = G_LevelWillSpawn;
    G_LevelWillSpawn = G_LevelWillSpawn_Aces;

    previous.CheckCvars = G_CheckCvars;
    G_CheckCvars = G_CheckCvars_Aces;

    G_CheckWinner = G_CheckWinner_Aces;

    previous.InitItem = G_InitItem;
    G_InitItem = G_InitItem_Aces;

    previous.InitEntity = G_InitEntity;
    G_InitEntity = G_InitEntity_Aces;

    previous.HandleClientCommand = G_HandleClientCommand;
    G_HandleClientCommand = G_HandleClientCommand_Aces;

    previous.ClientWillThink = G_ClientWillThink;
    G_ClientWillThink = G_ClientWillThink_Aces;

    G_ClientLeaveBody = G_ClientLeaveBody_Aces;

    G_AutoJoin = G_AutoJoin_Aces;

    G_ClientRequestTeam = G_ClientRequestTeam_Aces;

    G_ClientSkin = G_ClientSkin_Aces;

    G_ClientKiller = G_ClientKiller_Aces;

    previous.ClientScoreKill = G_ClientScoreKill;
    G_ClientScoreKill = G_ClientScoreKill_Aces;

    previous.ClientWillDisconnect = G_ClientWillDisconnect;
    G_ClientWillDisconnect = G_ClientWillDisconnect_Aces;

    G_Ai_PrepareCommand = G_Ai_PrepareCommand_Aces;

    G_InitInventory = G_InitInventory_Aces;

    G_ClientWorldAngles = G_ClientWorldAngles_Aces;
  }
}

/**
 * @brief Module shutdown.
 */
void G_Module_Shutdown(void) {
}
