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
#include "bg_flight.h"

/**
 * @file
 * @brief Aces reads a unit as a metre, and its players fly aircraft. The flight model is the
 * movement's; the server keeps the rest of the aircraft: its engine, which it runs each command, the
 * health of its control surfaces, and whether it has crashed. The statistics carry them to the
 * movement and to the client.
 */

/**
 * @brief The rate, per second, at which the engine's speed follows the throttle: a third of a
 * second to come most of the way, as a rotary or an inline in a fighter does when the throttle
 * is opened, so that the gauge and the sound keep up with the thrust that follows the throttle.
 */
#define G_RPM_RATE 3.f

/**
 * @brief How hard each kind of engine heats, in degrees per second at full power, and how hard the
 * air cools it, per degree above the air's temperature and per second. Each is set so that at full
 * power the engine runs in the middle of its range at its maximum speed, and at the top of it at its
 * best climbing speed, the radiator open: a climb at full power needs the mixture or the radiator
 * minded, and a long glide needs the radiator closed.
 */
#define G_INLINE_HEAT 1.5f
#define G_INLINE_COOLING .00856f
#define G_INLINE_AIRFLOW 1.92f
#define G_ROTARY_HEAT 7.7f
#define G_ROTARY_COOLING .0267f

/**
 * @brief How a rotary's cooling grows: its cylinders spin with its propeller, so they cool
 * themselves at rest, and more as the engine turns faster, and the air of its flight adds a little.
 * At full power it runs at the top of its range standing still, in the upper middle climbing, and
 * in the middle at its maximum speed.
 */
#define G_ROTARY_AIRFLOW 1.3f
#define G_ROTARY_SPIN .33f
#define G_ROTARY_SPEED .25f

/**
 * @brief The wear, per degree above its maximum temperature and per second, that an overheated
 * engine takes. It loses power at once, as it overheats, and its health over minutes.
 */
#define G_OVERHEAT_WEAR .0002f

/**
 * @brief The fuel each kind of engine burns, in litres per kilowatt hour.
 */
#define G_INLINE_FUEL .42f
#define G_ROTARY_FUEL .55f

/**
 * @brief The health that each point of a bullet's damage takes from the engine, and from a control
 * surface it strikes.
 */
#define G_ENGINE_DAMAGE .004f
#define G_SURFACE_DAMAGE .01f

/**
 * @brief The chance that a bullet striking the engine sets it alight.
 */
#define G_FIRE_CHANCE .05f

/**
 * @brief How much of the airframe a point of a bullet's damage breaks, so that ten hits on the wings
 * and the fuselage break it up.
 */
#define G_AIRFRAME_DAMAGE .01f

/**
 * @brief The points a pilot scores for an aircraft they did the most harm to, which they are
 * credited with downing however it came down, and for one they did less harm to, an assist.
 */
#define G_KILL_POINTS 5
#define G_ASSIST_POINTS 1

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
 * @brief The guns: each bullet's damage, their spread in radians, which is about a third of a
 * degree, their interval in milliseconds, which is 450 bullets a minute, and the bullets each
 * carries.
 */
#define G_GUN_DAMAGE 10
#define G_GUN_SPREAD .006f
#define G_GUN_INTERVAL 133
#define G_GUN_BULLETS 500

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
 * is taken from the world, the interval between them, and the bombs.
 */
#define G_BOMB_DAMAGE 200
#define G_BOMB_RADIUS 30.f
#define G_BOMB_DRAG .0005f
#define G_BOMB_LIFE 30000
#define G_BOMB_INTERVAL 500
#define G_BOMBS 4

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
   * @brief The harm each other client has done it since it spawned, in points of damage, by their
   * number: its death, however it comes, is credited to the one who did the most, and an assist to
   * every other. A teammate's harm is not counted.
   */
  float harm[MAX_CLIENTS];

  /**
   * @brief Whether the pilot, dead, asked to fly again, from the respawn menu, as soon as they may.
   */
  bool respawn;
} GameAircraftState;

static GameAircraftState aircraft[MAX_CLIENTS];

/**
 * @brief A bot pilot's mind: the aircraft it hunts, where it patrols, and what it last decided.
 */
typedef struct {
  const GameEntity *target;
  Vec3 waypoint;
  uint32_t nextDecision;
  Vec3 direction;
  float throttle;
  bool fire;
} GameAiPilot;

static GameAiPilot pilots[MAX_CLIENTS];

static struct {
  GamePrepareMoveHook PrepareMove;
  GamePrepareSpawnHook PrepareSpawn;
  GameClientDidMoveHook ClientDidMove;
  GameWriteStatsHook WriteStats;
  GameLocateDamageHook LocateDamage;
  GameConfigureLevelHook ConfigureLevel;
  GameInitItemHook InitItem;
  GameInitEntityHook InitEntity;
  GameHandleClientCommandHook HandleClientCommand;
  GameClientScoreKillHook ClientScoreKill;
  GameClientWillDisconnectHook ClientWillDisconnect;
  GameClientWillThinkHook ClientWillThink;
} previous;


static bool installed;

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
 * @brief Moves the client at the size of their aircraft. A spectator flies at its speed.
 */
static void G_PrepareMove_Aces(GameClient *cl, PMove *pm) {

  previous.PrepareMove(cl, pm);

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
 * @return True if the client may fly the aircraft: in team play, only one their own side flew, and
 * an aircraft only bots fly only if they are one.
 */
static bool G_AircraftAllowed(const GameClient *cl, int32_t index) {

  const GameTeam *team = cl->persistent.team;

  return Pm_AircraftAllowed(index, gameLevel.teams && team ? team->id : TEAM_NONE, cl->ai);
}

/**
 * @return The aircraft the client flies as they spawn: the one their skin names, if they may fly it,
 * or else an armed one their side flew, a bot's at random and a player's the first.
 */
static int32_t G_SpawnAircraft(const GameClient *cl) {

  const int32_t chosen = G_AircraftIndex(cl);
  if (G_AircraftAllowed(cl, chosen)) {
    return chosen;
  }

  int32_t allowed[16], count = 0;
  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    if (G_AircraftAllowed(cl, i) && Pm_Aircraft(i)->numGuns > 0) {
      allowed[count++] = i;
    }
  }

  if (!count) {
    return chosen;
  }

  return cl->ai ? allowed[RandomRangeu(0, count)] : allowed[0];
}

/**
 * @return The aerodrome whose field the point stands on, or NULL.
 */
static const GameEntity *G_Aerodrome(const Vec3 point) {

  GameEntity *ent = NULL;
  while ((ent = G_Find(ent, EOFS(classname), "func_aerodrome")) != NULL) {
    if (Box3_ContainsPoint(ent->absBounds, point)) {
      return ent;
    }
  }

  return NULL;
}

/**
 * @brief Moves the spawn to where the client chose, by their `spawn` user info, among their team's
 * spawn points: onto the field of the aerodrome it names, or into the air, for `air`. A spawn point
 * another aircraft is near is passed over. With `any`, or without a free spawn point that suits the
 * choice, the spawn stays where it was chosen for them.
 */
static void G_SpawnChoice(const GameClient *cl, GameClientSpawn *spawn) {

  if (!gameLevel.teams || !cl->persistent.team) {
    return;
  }

  char choice[MAX_QPATH];
  InfoString_Get(cl->persistent.userInfo, "spawn", choice, sizeof(choice));
  if (!*choice || !Str_CaseCompare(choice, "any")) {
    return;
  }

  const bool air = !Str_CaseCompare(choice, "air");

  const GameSpawnPoints *points = &cl->persistent.team->spawnPoints;
  GameEntity *suits[points->count ?: 1];
  uint32_t count = 0;

  for (uint32_t i = 0; i < points->count; i++) {
    GameEntity *spot = points->spots[i];
    const GameEntity *field = G_Aerodrome(spot->s.origin);

    if (air ? field != NULL : (!field || Str_CaseCompare(gi.EntityValue(field->def, "name")->string, choice))) {
      continue;
    }

    bool taken = false;
    G_ForEachClient(other, {
      if (other != cl && other->entity && other->entity->inUse && Vec3_Distance(other->entity->s.origin, spot->s.origin) < 30.f) {
        taken = true;
      }
    });

    if (!taken) {
      suits[count++] = spot;
    }
  }

  if (count) {
    const GameEntity *spot = suits[RandomRangeu(0, count)];
    spawn->origin = spot->s.origin;
    spawn->angles = spot->s.angles;
  }
}

/**
 * @brief An aircraft enters the world whole, its engine warm, and its tanks full, where its pilot
 * chose to spawn, and one that they may fly.
 */
static void G_PrepareSpawn_Aces(GameClient *cl, GameClientSpawn *spawn) {

  previous.PrepareSpawn(cl, spawn);

  G_SpawnChoice(cl, spawn);

  GameAircraftState *s = &aircraft[cl->ps.client];
  s->index = G_SpawnAircraft(cl);

  // their skin is the aircraft they fly now, which everyone draws them, and their wreck, by
  char *userInfo = Str_Duplicate(cl->persistent.userInfo);
  G_ClientUserInfoChanged(cl, userInfo);
  free(userInfo);
  s->respawn = false;

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  s->rpm = a->rpm;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
  s->engine = 1.f;
  s->elevator = s->ailerons = s->rudder = 1.f;
  s->fuelBurned = 0.f;
  s->power = 1.f;
  s->fire = false;
  s->arsonist = NULL;
  s->burns = 0.f;
  s->airframe = 1.f;
  memset(s->harm, 0, sizeof(s->harm));

  pilots[cl->ps.client] = (GameAiPilot) { 0 };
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
 * is cold, or running it too lean or too rich, each wears away the power it can deliver.
 */
static void G_RunEngine(GameClient *cl, GameAircraftState *s, const PMoveControls *controls, bool ignition, float dt) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const GameEntity *ent = cl->entity;

  const float altitude = ent->s.origin.z;
  const float speed = Vec3_Length(ent->velocity);
  const float ambient = 15.f - .0065f * altitude;

  const bool running = ignition && s->engine > 0.f && cl->inventory[AMMO_FUEL] > 0 && Pm_MixtureEfficiency(controls->mixture, altitude) > 0.f;

  s->power = running ? s->engine * G_TemperatureEfficiency(a, s->temperature) : 0.f;

  const float output = Pm_EngineOutput(controls, altitude, s->power);

  s->rpm += (Pm_EngineRpm(a, running, output, speed) - s->rpm) * Minf(1.f, G_RPM_RATE * dt);

  // a lean mixture burns hotter, and a rich one cooler
  const float ideal = Pm_IdealMixture(altitude);
  const float lean = Maxf(0.f, ideal - controls->mixture);
  const float rich = Maxf(0.f, controls->mixture - ideal);

  const float load = running ? .1f + .9f * output : 0.f;
  const float burn = load * (1.f + 3.f * lean) * Maxf(.5f, 1.f - rich);

  float heat, cooling;
  if (a->engine == PM_ENGINE_ROTARY) {
    heat = G_ROTARY_HEAT * burn;
    cooling = G_ROTARY_COOLING * (G_ROTARY_AIRFLOW + G_ROTARY_SPIN * s->rpm / a->rpmMax + G_ROTARY_SPEED * speed / a->maxSpeed);
  } else {
    heat = G_INLINE_HEAT * burn;
    cooling = G_INLINE_COOLING * (G_INLINE_AIRFLOW + speed / a->maxSpeed) * (.15f + .85f * controls->radiator);
  }

  s->temperature += (heat - cooling * (s->temperature - ambient)) * dt;

  // the fuel is in centilitres, and burned a fraction at a time
  if (running) {
    const float rate = a->engine == PM_ENGINE_ROTARY ? G_ROTARY_FUEL : G_INLINE_FUEL;
    s->fuelBurned += 100.f * rate * a->power * output / 3600.f * dt;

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

static void G_AircraftCrash(const Vec3 origin);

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

  G_AircraftCrash(Vec3_Mix(a->entity->s.origin, b->entity->s.origin, .5f));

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
 * @return The control surfaces the aircraft has lost: those with nothing left of them, shot away or
 * torn off, which everyone sees gone.
 */
static int32_t G_LostSurfaces(const GameAircraftState *s) {
  return (s->elevator <= 0.f ? PM_LOST_ELEVATOR : 0) |
         (s->ailerons <= 0.f ? PM_LOST_AILERONS : 0) |
         (s->rudder <= 0.f ? PM_LOST_RUDDER : 0);
}

/**
 * @brief Runs the client's aircraft for the command they flew, and kills a pilot who crashed it.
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

  G_RunEngine(cl, s, &controls, !(cmd->buttons & BUTTON_ENGINE_OFF), dt);
  G_RunAirframe(cl, s, dt);
  G_RunFire(cl, s, dt);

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
 * @brief Writes the client's aircraft to their statistics, which the movement and the client read.
 */
static void G_WriteStats_Aces(GameClient *cl) {

  previous.WriteStats(cl);

  const GameAircraftState *s = &aircraft[cl->ps.client];

  cl->ps.stats[STAT_AIRCRAFT] = s->index;
  cl->ps.stats[STAT_ENGINE_POWER] = (int16_t) lroundf(s->power * 1000.f);
  cl->ps.stats[STAT_ENGINE_HEALTH] = (int16_t) lroundf(s->engine * 1000.f);
  cl->ps.stats[STAT_ENGINE_RPM] = (int16_t) lroundf(s->rpm);
  cl->ps.stats[STAT_ENGINE_TEMPERATURE] = (int16_t) lroundf(Clampf(s->temperature, -999.f, 999.f) * 10.f);
  cl->ps.stats[STAT_ELEVATOR] = (int16_t) lroundf(s->elevator * 1000.f);
  cl->ps.stats[STAT_AILERONS] = (int16_t) lroundf(s->ailerons * 1000.f);
  cl->ps.stats[STAT_RUDDER] = (int16_t) lroundf(s->rudder * 1000.f);
  cl->ps.stats[STAT_ENGINE_FIRE] = s->fire;
  cl->ps.stats[STAT_SCORE] = cl->persistent.score;
}

/**
 * @return The part of the flying aircraft that an attack along the direction strikes first, at
 * the point where it enters the aircraft's box, or -1 if it passes through without striking one.
 * The fuselage and the wings enclose the other parts, and are struck only where none of those is.
 */
static int32_t G_AircraftZone(const GameEntity *target, const Vec3 point, const Vec3 dir) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft[target->client->ps.client].index);

  Box3 parts[MAX_AIRCRAFT_HIT_BOXES], airframe[MAX_AIRCRAFT_HIT_BOXES];
  PMoveZone zones[MAX_AIRCRAFT_HIT_BOXES];
  int32_t numParts = 0, numAirframe = 0;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_AIRFRAME) {
      airframe[numAirframe++] = a->hitBoxes[i];
    } else {
      parts[numParts] = a->hitBoxes[i];
      zones[numParts++] = a->hitZones[i];
    }
  }

  const int32_t part = G_HitBox(target, point, dir, parts, numParts);
  if (part != -1) {
    return zones[part];
  }

  if (G_HitBox(target, point, dir, airframe, numAirframe) != -1) {
    return PM_ZONE_AIRFRAME;
  }

  return -1;
}

/**
 * @brief Debris where a bullet strikes an aircraft. The client game draws a bullet's strike on the
 * world itself, as it flies the bullet.
 */
static void G_AircraftHit(const Vec3 point, const Vec3 normal) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_HIT);
  gi.WritePosition(point);
  gi.WriteDir(normal);
  gi.Multicast(point, MULTICAST_PHS);
}

/**
 * @brief An aircraft crashing: a burst of flame and smoke, where it struck.
 */
static void G_AircraftCrash(const Vec3 origin) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_CRASH);
  gi.WritePosition(origin);
  gi.Multicast(origin, MULTICAST_PHS);
}

/**
 * @brief Throws the aircraft into a developed spin, as when its pilot is killed or its airframe
 * breaks up: no hand on the stick holds the rudder against it, so it spins in.
 */
static void G_AircraftSpinIn(GameClient *cl) {

  Pm_SpinIn(&cl->ps.pmState, Randomf() < .5f);
}

/**
 * @brief An aircraft is not knocked about by what strikes it, and a bullet strikes one of its parts:
 * the pilot takes its damage, the engine and the control surfaces their own, and the wings and the
 * fuselage break up after enough of them. A pilot killed, or an airframe broken up, spins in. A
 * bullet through the gaps between them strikes nothing at all. Anything else, a blast or a fire,
 * reaches the pilot. Each hit is remembered, for the credit of a crash soon after.
 */
static void G_LocateDamage_Aces(GameDamage *dmg) {

  previous.LocateDamage(dmg);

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

  const int32_t zone = G_AircraftZone(dmg->target, dmg->point, dmg->dir);
  if (zone == -1) {
    dmg->damage = 0;
    return;
  }

  // a god's aircraft is struck, but takes no harm in any part, and does not catch fire
  const bool god = (dmg->target->flags & FL_GOD_MODE) && !(dmg->flags & DMG_NO_GOD);
  const float damage = god ? 0.f : dmg->damage;


  switch (zone) {
    case PM_ZONE_PILOT:
      G_AircraftHit(dmg->point, dmg->normal);
      if (damage >= dmg->target->health) {
        G_AircraftSpinIn(cl);
      }
      return;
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

      // broken up, it spins in, and its pilot with it
      if (s->airframe == 0.f && !god) {
        G_AircraftHit(dmg->point, dmg->normal);
        G_AircraftSpinIn(cl);
        dmg->damage = dmg->target->health;
        dmg->flags |= DMG_NO_ARMOR;
        return;
      }
      break;
  }

  G_AircraftHit(dmg->point, dmg->normal);
  dmg->damage = 0;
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
    if (ent->client && ent->client->ps.pmState.type == PM_NORMAL && G_AircraftZone(ent, trace->end, dir) == -1) {
      start = trace->end;
      skip = ent;
      continue;
    }

    return true;
  }

  return false;
}

/**
 * @brief Moves a bullet through the frame, and strikes what it meets, or is spent.
 */
static void G_BulletThink(GameEntity *ent) {

  Vec3 origin = ent->s.origin, velocity = ent->velocity;
  Pm_ProjectileMove(&origin, &velocity, PM_BULLET_DRAG, QUETOO_TICK_SECONDS);

  CollisionTrace trace;
  if (G_BulletStrikes(ent, ent->s.origin, origin, &trace)) {

    G_Damage(&(GameDamage) {
      .target = trace.ent,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = Vec3_Normalize(velocity),
      .point = trace.end,
      .normal = trace.plane.normal,
      .damage = G_GUN_DAMAGE,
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
 * game fired it by the time it hears.
 */
static void G_FireBullet(GameClient *cl, int32_t gun, const Vec3 muzzle, const Vec3 dir) {

  Vec3 right, up;
  Vec3_Vectors(Vec3_Euler(dir), NULL, &right, &up);

  Vec3 spread = Vec3_Fmaf(dir, RandomRangef(-G_GUN_SPREAD, G_GUN_SPREAD), right);
  spread = Vec3_Normalize(Vec3_Fmaf(spread, RandomRangef(-G_GUN_SPREAD, G_GUN_SPREAD), up));

  GameEntity *bullet = G_AllocEntity(__func__);

  bullet->owner = cl->entity;
  bullet->s.origin = muzzle;
  bullet->velocity = Vec3_Fmaf(cl->ps.pmState.velocity, PM_BULLET_SPEED, spread);
  bullet->serverFlags = SVF_NO_CLIENT;
  bullet->Think = G_BulletThink;
  bullet->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_GUNFIRE);
  gi.WriteShort(cl->entity->s.number);
  gi.WriteByte(gun);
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

  int32_t fired = 0;
  for (int32_t i = 0; i < a->numGuns && cl->inventory[AMMO_BULLETS] > fired; i++, fired++) {
    const Vec3 muzzle = G_AircraftPoint(cl, a->guns[i]);

    G_FireBullet(cl, i, muzzle, Pm_GunDirection(a, i, forward, right, up));
  }

  G_WeaponFired(cl, G_GUN_INTERVAL, fired);
}

/**
 * @return True if the projectile, moved through the frame, falling and slowed by its drag,
 * strikes something, which the trace then describes. It is moved to where it strikes, or to where
 * it flies.
 */
static bool G_ProjectileMove(GameEntity *ent, float drag, CollisionTrace *trace) {

  Vec3 origin = ent->s.origin, velocity = ent->velocity;
  Pm_ProjectileMove(&origin, &velocity, drag, QUETOO_TICK_SECONDS);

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
 * @brief Fires a signal flare up and ahead of the cockpit, one each press of the trigger. It burns
 * as it arcs, and falls.
 */
static void G_FireFlarePistol(GameClient *cl) {

  if (!(cl->latchedButtons & BUTTON_ATTACK) || !G_FireWeapon(cl)) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);

  Vec3 forward, up;
  Vec3_Vectors(cl->angles, &forward, NULL, &up);

  GameEntity *flare = G_AllocEntity(__func__);

  flare->owner = cl->entity;
  flare->s.origin = G_AircraftPoint(cl, Vec3_Add(G_AircraftPilot(a), MakeVec3(0.f, 0.f, .3f)));
  flare->velocity = Vec3_Fmaf(Vec3_Fmaf(cl->ps.pmState.velocity, .6f * G_FLARE_SPEED, forward), .8f * G_FLARE_SPEED, up);
  flare->bounds = Box3f(.2f, .2f, .2f);
  flare->clipMask = CONTENTS_MASK_SOLID;
  flare->s.effects = EF_FLARE;
  flare->Think = G_FlareThink;
  flare->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(flare);

  G_WeaponFired(cl, G_FLARE_INTERVAL, 1);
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
 * @brief Drops a bomb from beneath the fuselage, one each press of the trigger. It falls with the
 * aircraft's speed, and bursts on what it strikes.
 */
static void G_DropBomb(GameClient *cl) {

  if (!(cl->latchedButtons & BUTTON_ATTACK) || !G_FireWeapon(cl)) {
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

  G_WeaponFired(cl, G_BOMB_INTERVAL, 1);
}

/**
 * @brief The aircraft's weapons are used as any is, fire by their own means, and are not dropped.
 * Every other item is the common one.
 */
static void G_InitItem_Aces(GameItem *it) {

  switch (it->def.tag) {
    case WEAPON_GUNS:
      it->Think = G_FireGuns;
      break;
    case WEAPON_FLARE_PISTOL:
      it->Think = G_FireFlarePistol;
      break;
    case WEAPON_BOMBS:
      it->Think = G_DropBomb;
      break;
    default:
      previous.InitItem(it);
      return;
  }

  it->Use = G_UseWeapon;
}

/**
 * @brief An aircraft carries its guns, their bullets, a flare pistol, bombs and its fuel, and flies
 * with its guns at the ready.
 */
static void G_InitInventory_Aces(GameClient *cl) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);

  cl->inventory[WEAPON_GUNS] = 1;
  cl->inventory[AMMO_BULLETS] = G_GUN_BULLETS * a->numGuns;
  cl->inventory[WEAPON_FLARE_PISTOL] = 1;
  cl->inventory[AMMO_FLARES] = G_FLARES;
  cl->inventory[WEAPON_BOMBS] = 1;
  cl->inventory[AMMO_BOMBS] = G_BOMBS;
  cl->inventory[AMMO_FUEL] = (int16_t) lroundf(a->fuel * 100.f);

  G_UseWeapon(cl, &gameItems[WEAPON_GUNS]);
}

/**
 * @brief Everything falls as it does on Earth, a unit being a metre.
 */
static void G_ConfigureLevel_Aces(void) {

  previous.ConfigureLevel();

  gameLevel.gravity = PM_GRAVITY;
}

/**
 * @brief An aircraft is seen at the angles it flies at, through any loop or roll.
 */
static void G_ClientWorldAngles_Aces(GameClient *cl) {
  cl->entity->s.angles = cl->angles;
}

/*QUAKED func_aerodrome (0 .5 0) ?
 An aerodrome: the field a team's aircraft take off from, which its brush bounds. Its team's
 ground spawn points stand on it. For now it only marks and names the field: bombers will damage it,
 and a damaged aerodrome will not spawn its team.

 -------- Keys --------
 name : The aerodrome's name, for the waypoints that will show the way to it, e.g. "Bertangles".
*/
static void G_func_aerodrome(GameEntity *ent) {

  ent->solid = SOLID_NOT;
  ent->moveType = MOVE_TYPE_NONE;
  ent->serverFlags |= SVF_NO_CLIENT;

  gi.SetModel(ent, ent->model);
  gi.LinkEntity(ent);

  if (!(gi.EntityValue(ent->def, "name")->parsed & ENTITY_STRING)) {
    G_Warn("%s @ %s has no name\n", ent->classname, vtos(ent->s.origin));
  }
}

/**
 * @brief Aces's own entity classes, ahead of the common ones.
 */
static bool G_InitEntity_Aces(GameEntity *ent) {

  if (!Str_Compare(ent->classname, "func_aerodrome")) {
    G_func_aerodrome(ent);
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
 * @return The enemy aircraft the bot hunts: the one it hunts already, while it still sees it, or
 * else the nearest it sees, or NULL.
 */
static const GameEntity *G_Ai_SelectTarget(const GameClient *cl, const GameAiPilot *p) {

  if (p->target && p->target->client && G_Ai_IsFlying(p->target->client) && G_Ai_Sees(cl, p->target->client)) {
    return p->target;
  }

  const GameEntity *nearest = NULL;
  float distance = FLT_MAX;

  G_ForEachClient(other, {
    if (other == cl || !G_Ai_IsFlying(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
      continue;
    }
    const float d = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
    if (d < distance) {
      distance = d;
      nearest = other->entity;
    }
  });

  return nearest;
}

/**
 * @brief Decides where the bot flies, how fast, and whether it fires: away from the ground first,
 * then back from the map's edge, then after the enemy it hunts, and otherwise on patrol.
 */
static void G_Ai_Decide(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;
  const float speed = Vec3_Length(velocity);

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  const Vec3 level = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  const float bestClimb = asinf(Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f));

  p->fire = false;
  p->target = G_Ai_SelectTarget(cl, p);

  // the ground beneath it, and ahead of it along its flight path
  const Vec3 below = Vec3_Fmaf(origin, -2.f * G_AI_FLOOR, Vec3_Up());
  const float height = gi.Trace(origin, below, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction * 2.f * G_AI_FLOOR;

  const Vec3 ahead = Vec3_Fmaf(origin, G_AI_LOOK_AHEAD, velocity);
  const bool closing = gi.Trace(origin, ahead, Box3_Expand(Box3_Zero(), 3.f), cl->entity, CONTENTS_MASK_SOLID).fraction < 1.f;

  if (height < G_AI_FLOOR || closing) {
    const float climb = speed > 1.3f * a->stallSpeed ? 2.f * bestClimb : .8f * bestClimb;
    p->direction = Vec3_Fmaf(Vec3_Scale(level, cosf(climb)), sinf(climb), Vec3_Up());
    p->throttle = 1.f;
    return;
  }

  if (fabsf(origin.x) > G_AI_EDGE || fabsf(origin.y) > G_AI_EDGE) {
    p->direction = Vec3_Normalize(MakeVec3(-origin.x, -origin.y, 0.f));
    p->throttle = .9f;
    return;
  }

  if (p->target) {
    const GameClient *target = p->target->client;
    const float distance = Vec3_Distance(origin, p->target->s.origin);
    const Vec3 aim = Pm_GunLead(origin, velocity, p->target->s.origin, target->ps.pmState.velocity);

    // too near, and closing, it breaks away to its side and up, rather than colliding
    const Vec3 toward = Vec3_Normalize(Vec3_Subtract(p->target->s.origin, origin));
    if (distance < 60.f && Vec3_Dot(Vec3_Subtract(velocity, target->ps.pmState.velocity), toward) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(Vec3_Cross(toward, Vec3_Up()), .5f, Vec3_Up()));
      p->throttle = 1.f;
      return;
    }

    // it keeps out of a dive it can not pull out of above the ground
    p->direction = aim;
    if (height < 4.f * G_AI_FLOOR) {
      p->direction.z = Maxf(p->direction.z, -.4f);
    }
    p->throttle = 1.f;

    // it fires within range when its guns bear on the target's span
    const float bearing = acosf(Clampf(Vec3_Dot(forward, aim), -1.f, 1.f));
    p->fire = distance < G_AI_FIRE_RANGE && bearing < atanf(4.f / Maxf(distance, 1.f));
    return;
  }

  if (Vec3_Equal(p->waypoint, Vec3_Zero()) || Vec3_Distance(origin, p->waypoint) < 400.f) {
    p->waypoint = MakeVec3(RandomRangef(-G_AI_EDGE, G_AI_EDGE) * .85f, RandomRangef(-G_AI_EDGE, G_AI_EDGE) * .85f,
                           RandomRangef(G_AI_PATROL_LOW, G_AI_PATROL_HIGH));
  }

  Vec3 dir = Vec3_Normalize(Vec3_Subtract(p->waypoint, origin));
  dir.z = Clampf(dir.z, -sinf(Radians(20.f)), sinf(.8f * bestClimb));
  p->direction = Vec3_Normalize(dir);
  p->throttle = .85f;
}

/**
 * @brief Flies the bot as a pilot would: it decides, now and then, where to fly and whether to fire,
 * and works the stick toward it each pass, levers set as the client game sets a player's. On the
 * ground, it runs to fly off; stalled or spinning, the auto-level recovers it. Dead, it keeps
 * pressing the trigger, to spawn again.
 */
static void G_Ai_PrepareCommand_Aces(GameClient *cl, PMoveCmd *cmd) {

  if (cl->entity->dead) {
    if (gameLevel.frameNum & 1) {
      cmd->buttons = BUTTON_ATTACK;
    }
    return;
  }

  if (cl->ps.pmState.type != PM_NORMAL) {
    return;
  }

  GameAiPilot *p = &pilots[cl->ps.client];
  const GameAircraftState *s = &aircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  if (gameLevel.time >= p->nextDecision) {
    G_Ai_Decide(cl, p, a);
    p->nextDecision = gameLevel.time + G_AI_DECISION_MILLIS;
  }

  const float middle = .5f * (a->temperatureMin + a->temperatureMax);

  PMoveControls controls = {
    .throttle = p->throttle,
    .mixture = Pm_IdealMixture(cl->entity->s.origin.z),
    .radiator = Clampf(.5f + 2.f * (s->temperature - middle) / (a->temperatureMax - a->temperatureMin), 0.f, 1.f),
  };

  if (cl->ps.pmState.flags & PMF_ON_GROUND) {
    controls.throttle = 1.f;
  }

  Pm_FlyToward(a, &cl->ps.pmState, p->direction, &controls);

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
 * spin, in degrees per second, and the pitch and bank its nose falls to as it spins; and how long it
 * burns where it crashed, in milliseconds, before it is cleared away.
 */
#define G_WRECK_DESCENT 55.f
#define G_WRECK_SPIN 150.f
#define G_WRECK_PITCH 60.f
#define G_WRECK_BANK 30.f
#define G_WRECK_BURN_MILLIS 30000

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
  ent->s.effects = (ent->s.effects & ~EF_ENGINE_SMOKE) | EF_ENGINE_FIRE;

  G_AircraftCrash(ent->s.origin);

  ent->Think = G_Wreck_Burnout;
  ent->nextThink = gameLevel.time + G_WRECK_BURN_MILLIS;
}

/**
 * @brief The wreck falls, spinning, its nose dropping, as fast as gravity and its drag allow, until
 * it strikes something.
 */
static void G_Wreck_Fall(GameEntity *ent) {

  const float dt = QUETOO_TICK_SECONDS;

  // drag that grows as the square of its speed holds it to its descent
  Vec3 velocity = ent->velocity;
  velocity.z -= PM_GRAVITY * dt;

  const float drag = PM_GRAVITY * Vec3_Length(velocity) / (G_WRECK_DESCENT * G_WRECK_DESCENT);
  velocity = Vec3_Scale(velocity, Maxf(0.f, 1.f - drag * dt));

  const float down = G_Wreck_AngleTo(0.f, Vec3_Euler(Vec3_Down()).x);
  const float pitch = down * G_WRECK_PITCH / 90.f;
  const float bank = copysignf(G_WRECK_BANK, ent->avelocity.y);

  ent->s.angles.x += G_Wreck_AngleTo(ent->s.angles.x, pitch) * Minf(1.f, dt);
  ent->s.angles.y = ClampEuler(ent->s.angles.y + ent->avelocity.y * dt);
  ent->s.angles.z += G_Wreck_AngleTo(ent->s.angles.z, bank) * Minf(1.f, dt);

  const Vec3 end = Vec3_Fmaf(ent->s.origin, dt, velocity);
  const CollisionTrace tr = gi.Trace(ent->s.origin, end, Box3f(1.f, 1.f, 1.f), ent, CONTENTS_MASK_SOLID);

  ent->s.origin = tr.end;
  ent->velocity = velocity;

  if (tr.fraction < 1.f || tr.startSolid) {
    G_Wreck_Crash(ent);
  } else {
    ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  }

  gi.LinkEntity(ent);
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

  if (!killer || !killer->client || killer->client == cl || G_OnSameTeam(killer->client, cl)) {
    previous.ClientScoreKill(cl, killer, mod);
    return;
  }

  killer->client->persistent.frags++;
  G_ScorePoints(killer->client, G_KILL_POINTS);

  const GameAircraftState *s = &aircraft[cl->ps.client];

  G_ForEachClient(other, {
    if (other != cl && other != killer->client && other->entity && other->entity->inUse && s->harm[other->ps.client] > 0.f) {
      G_ScorePoints(other, G_ASSIST_POINTS);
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
}

/**
 * @brief An aircraft whose pilot dies leaves its wreck, its own entity, which their view follows
 * while they are dead. It falls out of the sky, spinning in, however long that takes, crashes in a
 * burst of flame, and burns where it lies for a while after they respawn. It leaves no giblets.
 */
static void G_ClientLeaveBody_Aces(GameClient *cl, uint32_t mod, const Vec3 velocity) {

  GameEntity *ent = cl->entity;

  GameEntity *wreck = G_AllocEntity("aircraft_wreck");

  wreck->s.origin = ent->s.origin;
  wreck->s.angles = ent->s.angles;
  wreck->s.model1 = ent->s.model1;
  wreck->s.client = cl->persistent.corpseSlot;
  const int32_t state = ent->s.effects & EF_ENGINE_STATE;
  wreck->s.effects = EF_CLIENT | EF_CORPSE | (ent->s.effects & (EF_ENGINE_SMOKE | EF_ENGINE_FIRE)) | (state == EF_ENGINE_HEAVY ? EF_ENGINE_HEAVY : 0);
  wreck->s.data = Pm_PackAircraftData(&(const PMoveControls) { 0 }, 0.f, G_LostSurfaces(&aircraft[cl->ps.client]));

  wreck->bounds = ent->bounds;
  wreck->solid = SOLID_NOT;
  wreck->moveType = MOVE_TYPE_NONE;
  wreck->clipMask = CONTENTS_MASK_SOLID;
  wreck->velocity = velocity;

  // it spins the way it was spinning, if it was, or else either way
  const bool right = (cl->ps.pmState.flags & PMF_SPINNING) ? (cl->ps.pmState.flags & PMF_SPIN_RIGHT) : Randomf() < .5f;
  wreck->avelocity.y = right ? -G_WRECK_SPIN : G_WRECK_SPIN;

  wreck->owner = ent;
  wreck->Think = G_Wreck_Fall;
  wreck->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(wreck);

  // one that crashed while it was flown crashes where it struck
  if (cl->ps.pmState.flags & PMF_CRASHED) {
    G_Wreck_Crash(wreck);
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
 * @brief A pilot is published as the aircraft they fly, which they chose as they spawned, rather
 * than the one they ask for: a skin they choose in the air waits for their next spawn, and one of
 * the other side's aircraft is not theirs to fly. Their own skin of it, if they asked for one of
 * it, or else its default.
 */
static void G_ClientSkin_Aces(const GameClient *cl, const char *userInfo, char *skin, size_t size) {

  // a spectator flies nothing until they join from the respawn menu, and is published as none
  if (cl->persistent.spectator) {
    *skin = '\0';
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(aircraft[cl->ps.client].index);
  const size_t length = strlen(a->name);

  InfoString_Get(userInfo, "skin", skin, size);

  if (Str_CaseCompareN(skin, a->name, length) || skin[length] != '/') {
    Str_Format(skin, size, "%s/default", a->name);
  }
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

  // G_Init runs on every server initialization, and the module is not always
  // unloaded in between, so installing twice would point previous at ourselves.
  if (!installed) {
    installed = true;

    previous.PrepareMove = G_PrepareMove;
    G_PrepareMove = G_PrepareMove_Aces;

    previous.PrepareSpawn = G_PrepareSpawn;
    G_PrepareSpawn = G_PrepareSpawn_Aces;

    previous.ClientDidMove = G_ClientDidMove;
    G_ClientDidMove = G_ClientDidMove_Aces;

    previous.WriteStats = G_WriteStats;
    G_WriteStats = G_WriteStats_Aces;

    previous.LocateDamage = G_LocateDamage;
    G_LocateDamage = G_LocateDamage_Aces;

    previous.ConfigureLevel = G_ConfigureLevel;
    G_ConfigureLevel = G_ConfigureLevel_Aces;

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
