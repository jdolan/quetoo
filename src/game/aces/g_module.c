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
 * @brief The rate, per second, at which the engine's speed follows the throttle.
 */
#define G_RPM_RATE 1.f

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
#define G_ROTARY_AIRFLOW .875f

/**
 * @brief The fuel each kind of engine burns, in litres per kilowatt hour.
 */
#define G_INLINE_FUEL .42f
#define G_ROTARY_FUEL .55f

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
  float fuel;
  float power;
} GameAircraftState;

static GameAircraftState aircraft[MAX_CLIENTS];

static struct {
  GamePrepareMoveHook PrepareMove;
  GamePrepareSpawnHook PrepareSpawn;
  GameClientDidMoveHook ClientDidMove;
  GameWriteStatsHook WriteStats;
} previous;

static bool installed;

/**
 * @return The aircraft the client flies, by their model.
 */
static int32_t G_AircraftIndex(const GameClient *cl) {

  char model[MAX_QPATH];
  Str_Copy(model, cl->persistent.skin, sizeof(model));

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
}

/**
 * @brief An aircraft enters the world whole, its engine warm, and its tanks full.
 */
static void G_PrepareSpawn_Aces(GameClient *cl, GameClientSpawn *spawn) {

  previous.PrepareSpawn(cl, spawn);

  GameAircraftState *s = &aircraft[cl->ps.client];
  s->index = G_AircraftIndex(cl);

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  s->rpm = a->rpm;
  s->temperature = .5f * (a->temperatureMin + a->temperatureMax);
  s->engine = 1.f;
  s->elevator = s->ailerons = s->rudder = 1.f;
  s->fuel = a->fuel;
  s->power = 1.f;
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
static void G_RunEngine(GameClient *cl, GameAircraftState *s, const PMoveControls *controls, float dt) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const GameEntity *ent = cl->entity;

  const float altitude = ent->s.origin.z;
  const float speed = Vec3_Length(ent->velocity);
  const float ambient = 15.f - .0065f * altitude;

  const bool running = s->engine > 0.f && s->fuel > 0.f && Pm_MixtureEfficiency(controls->mixture, altitude) > 0.f;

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
    cooling = G_ROTARY_COOLING * (G_ROTARY_AIRFLOW + speed / a->maxSpeed);
  } else {
    heat = G_INLINE_HEAT * burn;
    cooling = G_INLINE_COOLING * (G_INLINE_AIRFLOW + speed / a->maxSpeed) * (.15f + .85f * controls->radiator);
  }

  s->temperature += (heat - cooling * (s->temperature - ambient)) * dt;

  if (running) {
    const float rate = a->engine == PM_ENGINE_ROTARY ? G_ROTARY_FUEL : G_INLINE_FUEL;
    s->fuel = Maxf(0.f, s->fuel - rate * a->power * output / 3600.f * dt);
  }

  float wear = 0.f;

  if (s->rpm > a->rpmMax) {
    wear += .4f * (s->rpm / a->rpmMax - 1.f);
  }

  if (s->temperature > a->temperatureMax) {
    wear += .002f * (s->temperature - a->temperatureMax);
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

  s->engine = Maxf(0.f, s->engine - wear * dt);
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
 * @brief Runs the client's aircraft for the command they flew, and kills a pilot who crashed it.
 */
static void G_ClientDidMove_Aces(GameClient *cl, const PMoveCmd *cmd) {

  previous.ClientDidMove(cl, cmd);

  const PMoveType type = cl->ps.pmState.type;
  if (type != PM_NORMAL && type != PM_DEAD) {
    return;
  }

  GameEntity *ent = cl->entity;
  GameAircraftState *s = &aircraft[cl->ps.client];

  const PMoveControls controls = ent->dead ? (PMoveControls) { 0 } : Pm_Controls(cmd);
  const float dt = cmd->msec / 1000.f;

  G_RunEngine(cl, s, &controls, dt);
  G_RunAirframe(cl, s, dt);

  if ((cl->ps.pmState.flags & PMF_CRASHED) && !ent->dead) {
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
}

/**
 * @brief An aircraft is seen at the angles it flies at, through any loop or roll.
 */
static void G_ClientWorldAngles_Aces(GameClient *cl) {
  cl->entity->s.angles = cl->angles;
}

/**
 * @brief Module initialization and hook registration.
 */
void G_Module_Init(void) {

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

    G_ClientWorldAngles = G_ClientWorldAngles_Aces;
  }
}

/**
 * @brief Module shutdown.
 */
void G_Module_Shutdown(void) {
}
