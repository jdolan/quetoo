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
 * @brief How long, in seconds, a wrong mixture, an overheated or a cold engine, or a knocking one, must go on
 * before it wears the engine at all. The smoke, the steam, the cough and the readings that tell it begin
 * with it, so that a pilot is warned for this long before any damage is done. Its power falls at once, as
 * it did.
 */
#define G_WEAR_GRACE 20.f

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
 * @brief How often, in milliseconds, the profiler records an engine's state.
 */
#define G_ENGINE_PROFILE_MILLIS 5000

/**
 * @see g_aces.h
 */
void G_RunEngine(GameClient *cl, GameAircraftState *s, const PMoveControls *controls, bool ignition, float loadFactor,
                 float airspeed, float dt) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const GameEntity *ent = cl->entity;

  const float altitude = ent->s.origin.z;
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

  s->rpm = Pm_EngineSpool(a, s->rpm, running, output, airspeed, dt);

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
    cooling = e->cooling * density * (e->airflow + e->spinAirflow * s->rpm / a->rpmMax + e->speedAirflow * airspeed / a->maxSpeed);
  } else {
    heat = e->heat * burn;
    cooling = e->cooling * density * (e->airflow + airspeed / a->maxSpeed) * (.15f + .85f * controls->radiator);
  }

  s->temperature += (heat - cooling * (s->temperature - ambient)) * dt;

  // the fuel is in decilitres, so that the largest tank fits an int16_t, and burned a fraction at a time
  if (running) {
    s->fuelBurned += 10.f * e->fuelBurn * a->power * output / 3600.f * dt;

    const int16_t burned = (int16_t) s->fuelBurned;
    s->fuelBurned -= burned;
    cl->inventory[AMMO_FUEL] = Maxi(0, cl->inventory[AMMO_FUEL] - burned);
  }

  float wear[G_WEAR_CAUSES] = { 0.f };

  if (s->rpm > a->rpmMax) {
    wear[G_WEAR_OVERSPEED] = .4f * (s->rpm / a->rpmMax - 1.f);
  }

  if (s->temperature > a->temperatureMax) {
    wear[G_WEAR_HEAT] = G_OVERHEAT_WEAR * (s->temperature - a->temperatureMax);
  }

  if (s->temperature < a->temperatureMin && output > .5f) {
    wear[G_WEAR_COLD] = .0005f * (a->temperatureMin - s->temperature) * 2.f * (output - .5f);
  }

  if (lean > PM_WEAR_LEAN && output > .5f) {
    wear[G_WEAR_LEAN] = .2f * (lean - PM_WEAR_LEAN) * output;
  }

  if (rich > PM_WEAR_RICH) {
    wear[G_WEAR_RICH] = .05f * (rich - PM_WEAR_RICH);
  }

  if (running) {
    wear[G_WEAR_DETONATION] = G_DETONATION_WEAR * Pm_Detonation(a, controls, altitude);
  }

  // what the pilot can put right wears the engine only once it has gone on for the grace, and not at all
  // before: the cause counts up while it shows, and back down when it is gone
  for (int32_t i = 0; i < G_WEAR_CAUSES; i++) {
    if (i == G_WEAR_OVERSPEED) {
      continue;
    }

    if (wear[i] > 0.f) {
      s->abused[i] = Minf(s->abused[i] + dt, 2.f * G_WEAR_GRACE);
    } else {
      s->abused[i] = Maxf(s->abused[i] - dt, 0.f);
    }

    if (s->abused[i] < G_WEAR_GRACE) {
      wear[i] = 0.f;
    }
  }

  // a god's engine runs hot and loses power as any other, but never wears
  if (!(ent->flags & FL_GOD_MODE)) {
    float total = 0.f;
    for (int32_t i = 0; i < G_WEAR_CAUSES; i++) {
      total += wear[i];
      s->worn[i] += Minf(wear[i] * dt, s->engine);
    }
    s->engine = Maxf(0.f, s->engine - total * dt);
  }

  // the profiler records how the engine fares every few seconds: how hot it runs against its limit, what of its
  // power and its health is left, and how far it is starved
  static uint32_t recorded[MAX_CLIENTS];
  if (gameLevel.time - recorded[cl->ps.client] >= G_ENGINE_PROFILE_MILLIS) {
    recorded[cl->ps.client] = gameLevel.time;
    // what it has worn since it spawned, by cause, apart from what bullets and fire took of it
    G_Ai_Profile_Event(cl->ps.client, "ENGINE", "aircraft=%s temp=%d max=%d power=%.2f health=%.2f starved=%.2f rpm=%d fuel=%d "
                       "rounds=%d fired=%d overspeed=%.3f heat=%.3f cold=%.3f lean=%.3f rich=%.3f detonation=%.3f",
                       a->name, (int32_t) s->temperature, (int32_t) a->temperatureMax, s->power, s->engine, s->starved,
                       (int32_t) s->rpm, cl->inventory[AMMO_FUEL] / 10, cl->inventory[AMMO_BULLETS],
                       a->bullets * a->numGuns - cl->inventory[AMMO_BULLETS], s->worn[G_WEAR_OVERSPEED], s->worn[G_WEAR_HEAT],
                       s->worn[G_WEAR_COLD], s->worn[G_WEAR_LEAN], s->worn[G_WEAR_RICH], s->worn[G_WEAR_DETONATION]);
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
void G_RunAirship(GameClient *cl, GameAircraftState *s, float dt) {

  if (!Pm_Aircraft(s->index)->airship) {
    return;
  }

  G_AirshipBurn(&s->hull, dt);

  GameEntity *ent = cl->entity;
  if (!G_AirshipBroken(&s->hull) || (ent->flags & FL_GOD_MODE) || ent->dead) {
    return;
  }

  // its back is broken: what gas is left is lost, and the fire has its crew
  s->hull.leaked = 1.f;

  GameClient *arsonist = s->arsonist && s->arsonist->inUse ? s->arsonist->client : NULL;
  if (arsonist && arsonist != cl && !(gameLevel.teams && G_OnSameTeam(arsonist, cl))) {
    G_ScoreObjective(arsonist, G_AIRSHIP_POINTS);
  }

  G_Damage(&(GameDamage) {
    .target = ent,
    .attacker = s->arsonist && s->arsonist->inUse ? s->arsonist : NULL,
    .dir = Vec3_Up(),
    .point = ent->s.origin,
    .damage = Maxi(1, ent->health),
    .flags = DMG_NO_ARMOR,
    .mod = MOD_FIREBALL,
  });
}

/**
 * @see g_aces.h
 */
void G_RunFire(GameClient *cl, GameAircraftState *s, float airspeed, float dt) {

  if (!s->fire) {
    return;
  }

  GameEntity *ent = cl->entity;
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  if (!(ent->flags & FL_GOD_MODE)) {
    s->engine = Maxf(0.f, s->engine - G_FIRE_WEAR * dt);
  }

  if (airspeed > G_FIRE_BLOWOUT_SPEED * a->vne && Randomf() < G_FIRE_BLOWOUT * dt) {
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
 * @brief The wakes that have been closed and have not yet faded, and with what each propeller has left since its
 * last, the air that the moves fly through.
 */
static PMoveWake wakeList[PM_MAX_WAKES];
static int32_t numWakeList;

static PMoveWake closedWakes[PM_MAX_WAKES];
static int32_t numClosedWakes;

static Cvar *g_wakes, *g_wakeReport;
static int32_t wakeBytes, wakeMessages;
static uint32_t wakeReport;

/**
 * @see g_aces.h
 */
void G_ClearWakes(void) {

  g_wakes = gi.AddCvar("g_wakes", "1", CVAR_DEVELOPER, "The strength of the wakes that running propellers leave, which other aircraft fly through: 1 is as it is flown, 2 twice it, 0 none.");
  g_wakeReport = gi.AddCvar("g_wakeReport", "0", CVAR_DEVELOPER, "Reports, every ten seconds, what the wakes cost: those held, the messages and bytes a second that each client is told, and the entities in use.");

  numClosedWakes = numWakeList = 0;
  Pm_SetWakes(NULL, 0);
}

/**
 * @brief Adds the wake to the closed ones, dropping the oldest if there is no room.
 */
static void G_RunWakes_add(const PMoveWake *wake) {

  if (numClosedWakes == PM_MAX_WAKES) {
    memmove(closedWakes, closedWakes + 1, (PM_MAX_WAKES - 1) * sizeof(*closedWakes));
    numClosedWakes--;
  }

  closedWakes[numClosedWakes++] = *wake;
}

/**
 * @see g_aces.h
 */
void G_RunWakes(void) {

  if (g_wakes->value <= 0.f) {
    return;
  }

  const uint32_t now = gameLevel.time;

  // those that have faded away
  int32_t kept = 0;
  for (int32_t i = 0; i < numClosedWakes; i++) {
    if ((int32_t) (now - closedWakes[i].t1) <= (int32_t) PM_WAKE_LIFE) {
      closedWakes[kept++] = closedWakes[i];
    }
  }
  numClosedWakes = kept;

  static PMoveWake told[MAX_CLIENTS * MAX_AIRCRAFT_PROPELLERS * 2];
  int32_t numTold = 0;

  numWakeList = numClosedWakes;
  memcpy(wakeList, closedWakes, numClosedWakes * sizeof(*wakeList));

  for (int32_t c = 0; c < sv_maxClients->integer; c++) {

    // one that has connected, but has not yet entered the level, has no entity
    GameClient *cl = ge.clients[c];
    if (!cl->inUse || !cl->entity) {
      continue;
    }

    GameAircraftState *s = &gameAircraft[cl->ps.client];

    const PMoveAircraft *a = Pm_Aircraft(s->index);
    const bool flying = cl->ps.pmState.type == PM_NORMAL && !cl->entity->dead && !(cl->ps.pmState.flags & PMF_CRASHED) && !cl->persistent.spectator;

    Vec3 forward, right, up;
    Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, &right, &up);

    // a propeller works in the air, so its wake is made by the speed through it, not over the ground
    const float speed = flying && s->power > 0.f && a->numWakers > 0 ? G_Airspeed(cl) : 0.f;

    // an airship's wakes are left off: no one is near them
    for (int32_t p = 0; p < a->numWakers; p++) {

      PMoveWake *wakes = s->wakes[p];

      // an engine that is not running leaves no wake, and begins its next afresh
      if (!flying || s->power <= 0.f) {
        wakes[0].t1 = wakes[1].t1 = 0;
        continue;
      }

      const Vec3 hub = Pm_PropellerHub(a, p, cl->ps.pmState.origin, forward, right, up);

      PMoveWake current = {
        .start = hub, .end = hub, .t0 = now, .t1 = now,
        .axis = Pm_WakeAxis(forward, cl->ps.pmState.flags & PMF_ON_GROUND),
        .radius = a->propellers[p].radius,
        // as strong as the setting has them, before they are rounded for the wire, so that the clients' air is the server's
        .speed = g_wakes->value * Pm_SlipstreamSpeed(a, s->rpm, speed),
        .swirl = g_wakes->value * Pm_SlipstreamSwirl(a, p, s->rpm, speed, cl->ps.pmState.origin.z),
        .owner = cl->ps.client,
        .propeller = p,
      };

      if (!wakes[0].t1) {

        // the first of its run: where it begins, and nothing yet to tell. Each client's second begins a little later
        // than the last's, so that they are not all told at once
        current.t0 = current.t1 = now - (uint32_t) (cl->ps.client * 389) % PM_WAKE_INTERVAL;
        wakes[0] = current;
        wakes[1].t1 = 0;

      } else if (now - wakes[0].t1 >= PM_WAKE_INTERVAL) {

        // a second of its path, closed at the hub, and as it blows now
        current.start = wakes[0].end;
        current.t0 = wakes[0].t1;

        const PMoveWakeCode code = Pm_EncodeWake(&current);
        Pm_DecodeWake(&current, &code);

        wakes[1] = wakes[0];
        wakes[0] = current;

        G_RunWakes_add(&current);
      }

      // the newest two, told with every close: the one that closed now, and the one before, if it was a second
      if (wakes[0].t1 == now && wakes[0].t0 != wakes[0].t1) {
        told[numTold++] = wakes[0];
        if (wakes[1].t1 && wakes[1].t0 != wakes[1].t1) {
          told[numTold++] = wakes[1];
        }
      }

      // what it has left since it last closed one, which no client has been told of yet
      if (numWakeList < PM_MAX_WAKES && wakes[0].t0 != wakes[0].t1) {
        wakeList[numWakeList++] = Pm_WakeHead(&wakes[0], hub, forward, now);
      }
    }
  }

  if (numTold) {
    gi.WriteByte(SV_CMD_WAKES);
    gi.WriteLong((int32_t) now);
    gi.WriteByte(numTold);

    for (int32_t i = 0; i < numTold; i++) {
      const PMoveWake *w = &told[i];
      const PMoveWakeCode code = Pm_EncodeWake(w);

      gi.WriteByte(w->owner);
      gi.WriteByte(w->propeller);
      gi.WritePosition(w->start);
      gi.WriteShort((int32_t) (now - w->t1));
      gi.WriteShort((int32_t) (w->t1 - w->t0));
      for (int32_t j = 0; j < 3; j++) {
        gi.WriteShort(code.reach[j]);
      }
      for (int32_t j = 0; j < 3; j++) {
        gi.WriteChar(code.axis[j]);
      }
      gi.WriteByte(code.radius);
      gi.WriteByte(code.speed);
      gi.WriteChar(code.swirl);
    }

    gi.Multicast(Vec3_Zero(), MULTICAST_ALL);

    // what it costs each client: the command's bytes, and every message it is in
    wakeBytes += 6 + numTold * 28;
    wakeMessages++;
  }

  // what they cost, every ten seconds, if asked
  if (g_wakeReport->integer && now - wakeReport >= 10000) {
    int32_t used = 0;
    for (int32_t i = 0; i < sv_maxEntities->integer; i++) {
      used += ge.entities[i]->inUse;
    }

    gi.Print("wakes: %d held, %d messages and %d bytes a second to each client, %d entities in use\n",
             numWakeList, wakeMessages / 10, wakeBytes / 10, used);
    wakeBytes = wakeMessages = 0;
    wakeReport = now;
  }

  Pm_SetWakes(wakeList, numWakeList);
}
