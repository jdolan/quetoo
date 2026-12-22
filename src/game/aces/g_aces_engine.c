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

/**
 * @file
 * @brief An aircraft's engine, which the server runs each command: its speed, its temperature, its
 * fuel and the wear that abuse does it; and the fire that burns it, and its pilot.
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
 * @brief How long, in milliseconds, an engine runs on, whatever the mixture, after it is swapped for
 * another in flight: the pilot's commands carry the last aircraft's mixture until their client hears
 * of the swap, which would starve it.
 */
#define G_SWAP_SETTLE_MILLIS 1500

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
 * @brief The power of the air's density by which an engine's cooling falls with the height: the
 * exponent of the mass flow in the heat that a surface sheds to a turbulent stream.
 */
#define G_COOLING_FLOW .8f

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
 * @see g_aces.h
 */
void G_RunEngine(GameClient *cl, GameAircraftState *s, const PMoveControls *controls, bool ignition, float loadFactor, float dt) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const GameEntity *ent = cl->entity;

  const float altitude = ent->s.origin.z;
  const float speed = Vec3_Length(ent->velocity);
  const float ambient = 15.f - .0065f * altitude;

  // an engine that is firing keeps firing, but one that has stopped, or is only windmilling, catches
  // only with some throttle and a mixture it can light on, and until then it sputters
  const bool catches = s->power > 0.f || Pm_EngineCatches(a, controls, altitude);

  // the levers are the last aircraft's for a moment after a swap in flight
  const bool swapping = s->swapTime && gameLevel.time - s->swapTime < G_SWAP_SETTLE_MILLIS;

  // negative g carries the fuel away from the jet, and the engine falters, and stops, until it runs
  // back, when it catches again
  s->starved = Pm_FuelStarvation(a, s->starved, loadFactor, dt);

  const bool fed = (swapping || Pm_MixtureEfficiency(a, controls, altitude) > 0.f) && Pm_StarvedFed(s->starved, s->power > 0.f);

  const bool running = ignition && catches && s->engine > 0.f && cl->inventory[AMMO_FUEL] > 0 && fed;

  s->power = running ? s->engine * G_TemperatureEfficiency(a, s->temperature) * Pm_StarvedPower(s->starved) : 0.f;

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

  // the air carries the heat away by the mass of it that flows past, which thins with the height as
  // the power that makes the heat does: a fin or a radiator sheds heat as the 0.8 power of that flow,
  // as any surface in a turbulent stream does. So an engine holds its working temperature as it climbs,
  // where a rotary, with no radiator to close, ran ever colder in air that cooled it as well as below
  const float density = powf(Pm_AirDensity(altitude), G_COOLING_FLOW);

  float heat, cooling;
  if (a->engine != PM_ENGINE_INLINE) {
    heat = e->heat * burn;
    cooling = e->cooling * density * (e->airflow + e->spinAirflow * s->rpm / a->rpmMax + e->speedAirflow * speed / a->maxSpeed);
  } else {
    heat = e->heat * burn;
    cooling = e->cooling * density * (e->airflow + speed / a->maxSpeed) * (.15f + .85f * controls->radiator);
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
 * @see g_aces.h
 */
void G_StopEngine(GameClient *cl, GameAircraftState *s) {

  // an engine with no health delivers no power, and catches no more, whatever the pilot's levers
  s->engine = 0.f;
  s->power = 0.f;

  // its propeller is left to wind down, and the engine is not heard as it falls
  cl->entity->s.effects = (cl->entity->s.effects & ~EF_ENGINE_STATE) | EF_ENGINE_OUT;
}

/**
 * @see g_aces.h
 */
void G_RunFire(GameClient *cl, GameAircraftState *s, float dt) {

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
