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
 * @brief Flying the aircraft: the stick, the throttle and the rudder, by the mouse, the keys or the axes
 * bound to them; the levers, the seat, the ignition and the blip switch, and their commands; the bomb
 * release and the flare pistol's trigger; our engine as the pilot starts and works it; and the default
 * binds.
 */

/**
 * @brief Where the throttle rests as a flight begins with its engine stopped: a crack, above the tenth that
 * an engine needs to catch (`Pm_EngineCatches`), so that it idles when started and does not run away.
 */
#define CG_START_THROTTLE .15f

/**
 * @brief Where it rests as a flight begins with its engine running, in the air: cruising.
 */
#define CG_CRUISE_THROTTLE .8f

/**
 * @brief The rate at which the throttle opens and closes, in its travel per second.
 */
#define CG_THROTTLE_RATE .5f

/**
 * @brief How long, in milliseconds, the throttle must rest before the pilot is told where it rests;
 * the least, in its travel, that it must move to have moved, so that an axis's noise is no movement;
 * and the least, in its travel, from where it was last told, that it is told again.
 */
#define CG_THROTTLE_SETTLE 400
#define CG_THROTTLE_STILL .005f
#define CG_THROTTLE_TOLD .01f

/**
 * @brief How many times an engine that will not catch coughs, and the milliseconds between its
 * coughs, each time the pilot tries it. A try that ends without it catching switches the magnetos
 * off again: the pilot sets the controls, and tries again.
 */
#define CG_ENGINE_COUGHS 4
#define CG_ENGINE_COUGH_INTERVAL 450

/**
 * @brief The time, in milliseconds, between the puffs of an engine that knocks, at its mildest; they
 * come faster as it detonates harder.
 */
#define CG_ENGINE_KNOCK_INTERVAL 400

/**
 * @brief The furthest, in degrees, that the mouse pitches the pilot's head up or down.
 */
#define CG_LOOK_PITCH 80.f

/**
 * @brief How far, from 0 to 1, a press of its key moves the mixture or the radiator; and how far, in
 * metres, a press moves the pilot's seat, and the furthest it moves from where the model seats them.
 * The lever's step is fine enough to set a mixture by; a key held down repeats at the operating
 * system's rate, typically thirty presses a second once it has begun, which sweeps the lever's
 * whole travel in a second and a half.
 */
#define CG_LEVER_STEP .025f
#define CG_SEAT_STEP .02f
#define CG_SEAT_RANGE .5f

static struct {
  CGameLookHook Look;
  CGameMoveHook Move;
  CGameBindKeysHook BindKeys;
  CGameAnalogAxisHook AnalogAxis;
} previous;

/**
 * @brief The controls, which persist from command to command as a stick and throttle do; the
 * angles last written to the client, from which the mouse moved since; the intentions last written
 * to the command, which the keys add to; how far, in degrees of pitch and yaw, the mouse has turned
 * the pilot's head, while a stick's axes fly the aircraft, and how far a hit's kick has; whether the
 * pilot has taken the mixture or the radiator from its automatic setting this flight; how far, in
 * metres along the aircraft's axes, they have moved their seat this flight; the blip switch, which a
 * rotary's pilot holds to interrupt its ignition; and the second guns' trigger, the bomb release and
 * the flare pistol's trigger. The magnetos and the auto-level are not here: the server holds them,
 * as the pilot sets them, and `STAT_MAGNETOS` and `STAT_AUTO_LEVEL` say how they stand.
 */
static struct {
  PMoveControls controls;
  Vec3 angles;
  int16_t forward, right;
  uint32_t time;
  bool flying;
  Vec3 look, kick;
  bool manualMixture, manualRadiator;

  /**
   * @brief The aircraft flown this flight, by its index: one swapped for another in flight, where
   * cheats allow it, has its levers and its seat set as a new flight's are.
   */
  int32_t aircraft;

  /**
   * @brief Where the throttle last rested, and since when; and where the pilot was last told it was.
   */
  float throttleRest;
  uint32_t throttleRestTime;
  float throttleTold;

  /**
   * @brief The realism bits that the server allowed at the last check, as `GameRealism`, so that a
   * bit it withdraws is noticed once.
   */
  int32_t realism;

  Vec3 seat;
  InputButton blip;

  /**
   * @brief How many times, and when next, our engine coughs, as it will not catch; -1 once a try
   * has ended, until the magnetos are off.
   */
  int32_t coughs;
  uint32_t cough;

  /**
   * @brief When our engine next knocks, as it detonates, and whether the pilot has been told.
   */
  uint32_t knock;
  bool knocking;

  /**
   * @brief True while our engine misfires, of which the pilot is told once.
   */
  bool misfiring;

  InputButton attack2, attack3, attack4;
} module = {
  .controls = { .throttle = .8f },
};

/**
 * @see cg_aces.h
 */
void Cg_ClearControls(void) {

  // the cough and the knock are due by the last level's clock, which starts again at 0; a misfire
  // is told again
  module.coughs = 0;
  module.cough = module.knock = 0;
  module.knocking = false;
  module.misfiring = false;
}

/**
 * @see cg_aces.h
 */
bool Cg_IsFlying(void) {
  return cgi.client->frame.ps.pmState.type == PM_NORMAL && !cgi.client->demoServer;
}

/**
 * @return True if the pilot has passed through their aircraft, for the developer: a spectator's
 * movement, but not a spectator, who has no aircraft of their own to return to.
 */
static bool Cg_IsNoClipping(void) {
  const PlayerState *ps = &cgi.client->frame.ps;
  return ps->pmState.type == PM_SPECTATOR && !ps->stats[STAT_SPECTATOR] && !cgi.client->demoServer;
}

/**
 * @see cg_aces.h
 */
bool Cg_IsWatchingFlight(void) {
  const PlayerState *ps = &cgi.client->frame.ps;

  if (!Cg_CameraSubject(ps)) {
    return false;
  }

  // a chasing spectator's movement is frozen, though whom they chase flies on
  if (ps->stats[STAT_CHASE]) {
    return ps->pmState.type == PM_FREEZE;
  }

  return cgi.client->demoServer && ps->pmState.type == PM_NORMAL;
}

/**
 * @see cg_aces.h
 */
bool Cg_IsAloft(void) {
  return Cg_IsFlying() || Cg_IsNoClipping() || Cg_IsWatchingFlight();
}

/**
 * @return True if the keys, the mouse and the axes fly the aircraft. While the console, chat or a
 * menu has them, the client rests every axis, the throttle's among them, so the controls are held
 * where they were left. Only the pilot engages the auto-level.
 */
static bool Cg_HasControls(void) {
  return cgi.GetKeyDest() == KEY_GAME;
}

/**
 * @return The realism that the server allows, as `CS_REALISM` publishes it.
 */
static int32_t Cg_Realism(void) {
  return (int32_t) strtol(cgi.ConfigString(CS_REALISM), NULL, 10);
}

/**
 * @see cg_aces.h
 */
bool Cg_Allows(GameRealism realism) {
  return (Cg_Realism() & realism) != 0;
}

/**
 * @see cg_aces.h
 */
bool Cg_IsTurnedOff(GameRealism realism, const char *things) {

  if (Cg_Allows(realism)) {
    return false;
  }

  cgi.Print("The %s turned off in this match\n", things);
  return true;
}

/**
 * @brief Notices the realism that the server has withdrawn since the last check, and says so once
 * for each. A mixture or radiator held at its automatic setting stays where it is, as `Cg_SetLevers`
 * no longer moves it, and the pilot is told so. An engaged auto-level the server releases itself.
 */
static void Cg_CheckRealism(void) {

  const int32_t realism = Cg_Realism();
  const int32_t cleared = module.realism & ~realism;

  module.realism = realism;

  const PMoveAircraft *a = Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT]);

  if ((cleared & REALISM_AUTO_MIXTURE) && !a->autoMixture && !module.manualMixture) {
    cgi.Print("The server no longer allows the automatic mixture, so the mixture stays where it is\n");
  }

  if ((cleared & REALISM_AUTO_RADIATOR) && a->engine == PM_ENGINE_INLINE && !module.manualRadiator) {
    cgi.Print("The server no longer allows the automatic radiator, so the radiator stays where it is\n");
  }
}

/**
 * @brief Sets the radiator, the mixture and the flaps, by the axes bound to them, or else for the
 * pilot: the mixture to the altitude's, the radiator to hold the engine in the middle of its range,
 * and the flaps up. A bound axis that does not have the controls holds its lever where it is, as
 * does a lever the pilot has moved with its keys this flight, and as does any lever whose automatic
 * setting the server does not allow.
 */
static void Cg_SetLevers(PMoveControls *controls) {

  const PlayerState *ps = &cgi.client->frame.ps;
  const ClientAnalogState *analog = &cgi.client->analog;

  const PMoveAircraft *a = Pm_Aircraft(ps->stats[STAT_AIRCRAFT]);
  const bool hasControls = Cg_HasControls();

  Cg_CheckRealism();

  if (a->autoMixture) {
    controls->mixture = Pm_IdealMixture(a, cgi.client->predictedState.view.origin.z);
  } else if (analog->bound[ANALOG_MIXTURE]) {
    if (hasControls) {
      controls->mixture = Clampf(analog->value[ANALOG_MIXTURE], 0.f, 1.f);
    }
  } else if (!module.manualMixture && Cg_Allows(REALISM_AUTO_MIXTURE)) {
    controls->mixture = Pm_IdealMixture(a, cgi.client->predictedState.view.origin.z);
  }

  if (analog->bound[ANALOG_RADIATOR]) {
    if (hasControls) {
      controls->radiator = Clampf(analog->value[ANALOG_RADIATOR], 0.f, 1.f);
    }
  } else if (!module.manualRadiator && Cg_Allows(REALISM_AUTO_RADIATOR)) {
    const float temperature = ps->stats[STAT_ENGINE_TEMPERATURE] / 10.f;
    const float middle = .5f * (a->temperatureMin + a->temperatureMax);
    controls->radiator = Clampf(.5f + 2.f * (temperature - middle) / (a->temperatureMax - a->temperatureMin), 0.f, 1.f);
  }

  if (analog->bound[ANALOG_FLAPS]) {
    if (hasControls) {
      controls->flaps = Clampf(analog->value[ANALOG_FLAPS], 0.f, 1.f);
    }
  } else {
    controls->flaps = 0.f;
  }
}

/**
 * @brief Writes the controls into the command, and the blip switch if the pilot holds it, and
 * remembers the intentions written, which the keys add to as the command is sent.
 */
static void Cg_EncodeControls(PMoveCmd *cmd) {

  Pm_EncodeControls(&module.controls, cmd);

  // a press of the blip switch shorter than a command still interrupts the ignition for one
  if (module.blip.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_BLIP;
  }
  module.blip.state &= ~BUTTON_STATE_DOWN;

  module.forward = cmd->forward;
  module.right = cmd->right;
}

/**
 * @return The seat's cvar for our aircraft, or NULL if we fly none.
 */
static Cvar *Cg_SeatCvar(void) {

  const int32_t index = cgi.client->frame.ps.stats[STAT_AIRCRAFT];
  if (index < 0 || index >= Pm_NumAircraft() || index >= MAX_AIRCRAFT) {
    return NULL;
  }

  return cg_seats[index];
}

/**
 * @return The seat as the pilot last left it in our aircraft, within CG_SEAT_RANGE of where the model
 * seats them.
 */
static Vec3 Cg_SavedSeat(void) {

  const Cvar *var = Cg_SeatCvar();

  Vec3 seat = Vec3_Zero();
  if (var && sscanf(var->string, "%f %f %f", &seat.x, &seat.y, &seat.z) != 3) {
    seat = Vec3_Zero();
  }

  return Vec3_Clamp(seat, Vec3_Scale(Vec3_One(), -CG_SEAT_RANGE), Vec3_Scale(Vec3_One(), CG_SEAT_RANGE));
}

/**
 * @brief Tells the pilot where the throttle is, as the mixture and the radiator are told, once it has
 * come to rest somewhere other than where they were last told: it moves continuously, as a key is
 * held or an axis is moved, and is told once for each movement, not for every step of it. A flight
 * begins with the pilot knowing where they left it.
 */
static void Cg_TellThrottle(bool flying) {

  const float throttle = module.controls.throttle;
  const uint32_t time = cgi.client->unclampedTime;

  if (!flying) {
    module.throttleRest = module.throttleTold = throttle;
    module.throttleRestTime = time;
    return;
  }

  if (fabsf(throttle - module.throttleRest) > CG_THROTTLE_STILL) {
    module.throttleRest = throttle;
    module.throttleRestTime = time;
    return;
  }

  if (time - module.throttleRestTime < CG_THROTTLE_SETTLE) {
    return;
  }

  if (fabsf(throttle - module.throttleTold) < CG_THROTTLE_TOLD) {
    return;
  }

  module.throttleTold = throttle;
  cgi.Print("Throttle %d%%\n", (int32_t) lroundf(throttle * 100.f));
}

/**
 * @brief Moves the stick by the mouse. The mouse turns the client's angles, as it always has, and
 * the angles it turned since they were last written are the stick's movement. The stick then
 * eases back to the middle, as one on a spring does. The controls are written back as the angles.
 */
static void Cg_Look_Aces(PMoveCmd *cmd) {

  // the common look kicks the view as a hit lands, and eases it back to where it was over a quarter
  // of a second, by turning the client's angles; but here those are the mouse's, which fly the stick
  // or turn the pilot's head, and a hit would jerk the stick one way and then the other. So the kick
  // is taken back out of them, and turns the pilot's head alone, as far and as briefly as it would
  // have turned the view
  const Vec3 angles = cgi.client->angles;

  previous.Look(cmd);

  if (!Cg_IsFlying()) {
    module.flying = false;
    module.look = Vec3_Zero();
    module.kick = Vec3_Zero();
    module.manualMixture = module.manualRadiator = false;
    Cg_TellThrottle(false);

    // in no-clip the server does not run the engine, and its stats stand as they were; the levers
    // stay as the pilot left them, and the commands carry them, since the server flies the aircraft
    // again from its first command after, before the client has heard that it does
    if (Cg_IsNoClipping()) {
      module.seat = Cg_SavedSeat();
      Pm_EncodeControls(&module.controls, cmd);
    } else {
      // a demo's flight is seen from the seat that the viewer keeps in its aircraft, as they would
      // fly it, since the demo does not hold the pilot's
      module.seat = Cg_IsWatchingFlight() ? Cg_SavedSeat() : Vec3_Zero();
    }
    return;
  }

  for (int32_t i = 0; i < 3; i++) {
    module.kick.xyz[i] += AngleDelta(angles.xyz[i], cgi.client->angles.xyz[i]);
  }
  cgi.client->angles = angles;

  const uint32_t time = cgi.client->unclampedTime;

  Vec3 delta = Vec3_Zero();
  if (module.flying) {
    for (int32_t i = 0; i < 3; i++) {
      delta.xyz[i] = AngleDelta(module.angles.xyz[i], cgi.client->angles.xyz[i]);
    }

    // a large turn is the client snapping the view to a spawn point, not the mouse
    if (fabsf(delta.x) > 30.f || fabsf(delta.y) > 30.f) {
      delta = Vec3_Zero();
    }
  } else {
    module.controls.elevator = module.controls.aileron = 0.f;

    // the mixture starts where a mechanic would leave it for the field, so that a pilot whom the
    // server allows no automatic mixture is not starved of fuel before touching it
    const PMoveAircraft *a = Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT]);
    module.controls.mixture = Pm_IdealMixture(a, cgi.client->predictedState.view.origin.z);

    // and its throttle cracked, just enough to catch and idle, where it stands with its engine stopped: left at
    // the lever's default, which is most of the way open, the engine starts at once at 1,000 rpm and takes the
    // aircraft off across the field. One that is running, in the air, is at cruise
    module.controls.throttle = cgi.client->frame.ps.stats[STAT_ENGINE_RPM] == 0 ? CG_START_THROTTLE : CG_CRUISE_THROTTLE;

    module.time = time;
  }

  // one swapped for another in flight, as cheats allow, has its mixture and its seat set for the new
  // one, as a flight's are as it begins; its throttle, its magnetos and its auto-level are as they were
  const int32_t aircraft = cgi.client->frame.ps.stats[STAT_AIRCRAFT];
  if (module.flying && aircraft != module.aircraft) {
    module.manualMixture = module.manualRadiator = false;
    module.controls.mixture = Pm_IdealMixture(Pm_Aircraft(aircraft), cgi.client->predictedState.view.origin.z);
    module.seat = Cg_SavedSeat();
  }
  module.aircraft = aircraft;

  PMoveControls *controls = &module.controls;

  if (!Cg_HasControls()) {
    module.time = time;
    Cg_SetLevers(controls);
    Cg_EncodeControls(cmd);
    module.angles = cgi.client->angles = cmd->angles;
    return;
  }

  const ClientAnalogState *analog = &cgi.client->analog;

  // a stick's axes fly the aircraft, so the mouse turns the pilot's head, to look about
  if (analog->bound[ANALOG_PITCH] && analog->bound[ANALOG_ROLL]) {
    module.look.x = Clampf(module.look.x + delta.x, -CG_LOOK_PITCH, CG_LOOK_PITCH);
    module.look.y = AngleDelta(0.f, module.look.y + delta.y);
  } else {
    module.look = Vec3_Zero();
  }

  // the zoom scales the mouse's turn, to look about, but not its hand on the stick
  const float range = Maxf(1.f, cg_stickRange->value) * Maxf(cgi.client->lookScale, .01f);
  controls->elevator = Clampf(controls->elevator - delta.x / range, -1.f, 1.f);
  controls->aileron = Clampf(controls->aileron - delta.y / range, -1.f, 1.f);

  if (cg_stickCentering->value > 0.f) {
    const float seconds = (time - module.time) / 1000.f;
    const float ease = expf(-seconds / cg_stickCentering->value);
    controls->elevator *= ease;
    controls->aileron *= ease;
  }

  if (analog->bound[ANALOG_PITCH]) {
    controls->elevator = Clampf(analog->value[ANALOG_PITCH], -1.f, 1.f);
  }

  if (analog->bound[ANALOG_ROLL]) {
    controls->aileron = Clampf(analog->value[ANALOG_ROLL], -1.f, 1.f);
  }

  if (analog->bound[ANALOG_THROTTLE]) {
    controls->throttle = Clampf(analog->value[ANALOG_THROTTLE], 0.f, 1.f);
  }

  if (analog->bound[ANALOG_YAW]) {
    controls->rudder = Clampf(analog->value[ANALOG_YAW], -1.f, 1.f);
  }

  Cg_SetLevers(controls);

  // a flight begins with the seat where the pilot last left it in this aircraft
  if (!module.flying) {
    module.seat = Cg_SavedSeat();
  }

  module.time = time;
  module.flying = true;

  // the command is predicted as it is begun, so it carries every control from the first
  Cg_EncodeControls(cmd);

  module.angles = cgi.client->angles = cmd->angles;
}

/**
 * @brief Opens and closes the throttle as forward and back are held, and sets the rudder by left
 * and right. The keys add to the intentions written to the command, and travel as fractions of
 * their travel this command.
 */
static void Cg_Move_Aces(PMoveCmd *cmd) {

  previous.Move(cmd);

  if (!Cg_IsFlying() || !cmd->msec) {
    return;
  }

  PMoveControls *controls = &module.controls;
  const ClientAnalogState *analog = &cgi.client->analog;

  // a speed set to zero is no key's travel, not a division by it
  const float forwardSpeed = cgi.GetCvarValue("cl_forwardSpeed"), rightSpeed = cgi.GetCvarValue("cl_rightSpeed");

  const float forward = forwardSpeed > 0.f ? (cmd->forward - module.forward) / (forwardSpeed * cmd->msec) : 0.f;
  const float right = rightSpeed > 0.f ? (cmd->right - module.right) / (rightSpeed * cmd->msec) : 0.f;

  if (!analog->bound[ANALOG_THROTTLE]) {
    controls->throttle = Clampf(controls->throttle + forward * CG_THROTTLE_RATE * cmd->msec / 1000.f, 0.f, 1.f);
  }

  if (!analog->bound[ANALOG_YAW]) {
    controls->rudder = Clampf(right, -1.f, 1.f);
  }

  Cg_SetLevers(controls);
  Cg_EncodeControls(cmd);

  Cg_TellThrottle(true);
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_LookAngles(void) {
  return Vec3_Add(module.look, module.kick);
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_Seat(void) {
  return module.seat;
}

/**
 * @see cg_aces.h
 */
bool Cg_OwnIgnition(const PMoveAircraft *a) {

  uint8_t buttons = 0;
  if (module.blip.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    buttons |= BUTTON_BLIP;
  }

  return Pm_Ignition(a, cgi.client->frame.ps.stats[STAT_MAGNETOS], buttons);
}

/**
 * @see cg_aces.h
 */
void Cg_EngineSputter(const ClientEntity *ent, int32_t index, const Vec3 engine, const Vec3 forward, float distance) {

  const PMoveAircraft *a = Pm_Aircraft(index);
  const PlayerState *ps = &cgi.client->frame.ps;
  const float altitude = cgi.client->predictedState.view.origin.z;

  const bool stopped = ps->stats[STAT_ENGINE_POWER] <= 0 && ps->stats[STAT_ENGINE_HEALTH] > 0 && ps->inventory[AMMO_FUEL] > 0;

  if (!stopped || !Cg_OwnIgnition(a) || Pm_EngineCatches(a, &module.controls, altitude)) {
    module.coughs = 0;
    module.cough = 0;
    return;
  }

  // a try that has ended waits for the magnetos to be off, as the pilot is told to start it again
  if (module.coughs < 0) {
    return;
  }

  // the engine turns over for as long as the try lasts, and falls quiet as it ends, or catches
  if (module.coughs) {
    Cg_EngineFailedStartSound(ent, index, engine, ps->stats[STAT_ENGINE_RPM]);
  }

  const uint32_t now = cgi.client->unclampedTime;
  if (now < module.cough) {
    return;
  }

  if (module.coughs == CG_ENGINE_COUGHS) {
    cgi.Cbuf("setMagnetos 0\n");
    module.coughs = -1;
    module.cough = 0;
    return;
  }

  if (module.coughs == 0) {
    PMoveControls open = module.controls;
    open.throttle = 1.f;
    cgi.Print("The engine will not catch: %s, and start it again\n", Pm_EngineCatches(a, &open, altitude) ? "open the throttle" : "set the mixture");
  }

  module.coughs++;
  module.cough = now + CG_ENGINE_COUGH_INTERVAL;

  Cg_EngineSputterSound(ent, index, engine);

  for (int32_t i = 0; i < 3; i++) {
    Cg_EngineExhaust(a, engine, forward, .5f * a->rpmMax, distance, 1.f, NULL);
  }
}

/**
 * @see cg_aces.h
 */
void Cg_EngineKnock(const ClientEntity *ent, int32_t index, const Vec3 engine, const Vec3 forward, float distance) {

  const PMoveAircraft *a = Pm_Aircraft(index);
  const PlayerState *ps = &cgi.client->frame.ps;
  const float altitude = cgi.client->predictedState.view.origin.z;

  const float detonation = Pm_Detonation(a, &module.controls, altitude);

  if (detonation <= 0.f || ps->stats[STAT_ENGINE_POWER] <= 0 || !Cg_OwnIgnition(a)) {
    module.knocking = false;
    return;
  }

  if (!module.knocking) {
    module.knocking = true;
    cgi.Print("The engine is knocking: close the altitude throttle\n");
  }

  const uint32_t now = cgi.client->unclampedTime;
  if (now < module.knock) {
    return;
  }

  module.knock = now + (uint32_t) (CG_ENGINE_KNOCK_INTERVAL * (1.f - .6f * detonation));

  Cg_EngineKnockSound(ent, index, engine, ps->stats[STAT_ENGINE_RPM], detonation);

  for (int32_t i = 0; i < 2; i++) {
    Cg_EngineExhaust(a, engine, forward, .5f * a->rpmMax, distance, 1.f, NULL);
  }
}

/**
 * @see cg_aces.h
 */
float Cg_OwnMixtureExcess(const PMoveAircraft *a) {

  const float excess = Pm_MixtureExcess(a, &module.controls, cgi.client->predictedState.view.origin.z);
  return Pm_StarvedExcess(excess, cgi.client->frame.ps.stats[STAT_ENGINE_STARVED] / 1000.f);
}

/**
 * @see cg_aces.h
 */
void Cg_TellMisfire(const PMoveAircraft *a, float excess) {

  const bool misfiring = fabsf(excess) > CG_MISFIRE_FROM;

  if (misfiring && !module.misfiring) {
    // the levers are to blame if the mixture they set would misfire the engine this way on its own;
    // else negative g is, which leans it into misfiring as it starves it, however rich it was set
    const float mixture = Pm_MixtureExcess(a, &module.controls, cgi.client->predictedState.view.origin.z);

    if (fabsf(mixture) > CG_MISFIRE_FROM && (mixture > 0.f) == (excess > 0.f)) {
      cgi.Print("The engine is misfiring, too %s: %s the mixture\n", excess > 0.f ? "rich" : "lean", excess > 0.f ? "lean" : "enrich");
    } else {
      cgi.Print("The engine is misfiring, starved of fuel by negative g\n");
    }
  }

  module.misfiring = misfiring;
}

/**
 * @see cg_aces.h
 */
void Cg_AutoLevel_f(void) {

  if (!Cg_IsFlying() && !Cg_IsNoClipping()) {
    return;
  }

  if (Cg_IsTurnedOff(REALISM_AUTO_LEVEL, "auto-level is")) {
    return;
  }

  const bool engage = !cgi.client->frame.ps.stats[STAT_AUTO_LEVEL];

  cgi.Cbuf(va("setAutoLevel %d\n", engage));
  cgi.Print("Auto-level %s\n", engage ? "engaged" : "released");
}

/**
 * @brief Moves a lever by the delta, taking it from its automatic setting for the rest of the flight.
 */
static void Cg_MoveLever(float *lever, bool *manual, float delta, const char *name) {

  *manual = true;
  *lever = Clampf(*lever + delta, 0.f, 1.f);

  cgi.Print("%s %d%%\n", name, (int32_t) lroundf(*lever * 100.f));
}

/**
 * @return True if our aircraft's engine has a mixture lever to work. Where its carburettor sets its
 * own, the pilot is told so, and the lever does nothing.
 */
static bool Cg_HasMixtureLever(void) {

  const PMoveAircraft *a = Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT]);

  if (a->autoMixture) {
    cgi.Print("The %s's mixture is automatic\n", a->title);
    return false;
  }

  return true;
}

/**
 * @see cg_aces.h
 */
void Cg_BombSalvo_f(void) {

  const int32_t salvo = cgi.GetCvarInteger("salvo");
  const int32_t next = salvo >= 8 ? 1 : salvo >= 4 ? 8 : salvo >= 2 ? 4 : 2;

  cgi.SetCvarInteger("salvo", next);

  cgi.Print("Salvo %d %s\n", next, next == 1 ? "bomb" : "bombs");
}

/**
 * @see cg_aces.h
 */
void Cg_MixtureUp_f(void) {
  if (Cg_HasMixtureLever()) {
    Cg_MoveLever(&module.controls.mixture, &module.manualMixture, CG_LEVER_STEP, "Mixture");
  }
}

/**
 * @see cg_aces.h
 */
void Cg_MixtureDown_f(void) {
  if (Cg_HasMixtureLever()) {
    Cg_MoveLever(&module.controls.mixture, &module.manualMixture, -CG_LEVER_STEP, "Mixture");
  }
}

/**
 * @return True if our aircraft's engine is water-cooled, and so has a radiator: a rotary's, and a
 * counter-rotary's, cylinders are cooled by the air they spin through, and have none to work.
 */
static bool Cg_HasRadiator(void) {
  return Pm_Aircraft(cgi.client->frame.ps.stats[STAT_AIRCRAFT])->engine == PM_ENGINE_INLINE;
}

/**
 * @see cg_aces.h
 */
void Cg_RadiatorUp_f(void) {
  if (Cg_HasRadiator()) {
    Cg_MoveLever(&module.controls.radiator, &module.manualRadiator, CG_LEVER_STEP, "Radiator");
  }
}

/**
 * @see cg_aces.h
 */
void Cg_RadiatorDown_f(void) {
  if (Cg_HasRadiator()) {
    Cg_MoveLever(&module.controls.radiator, &module.manualRadiator, -CG_LEVER_STEP, "Radiator");
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AutoMixture_f(void) {

  if (!Cg_HasMixtureLever()) {
    return;
  }

  if (Cg_IsTurnedOff(REALISM_AUTO_MIXTURE, "automatic mixture is")) {
    return;
  }

  module.manualMixture = !module.manualMixture;

  cgi.Print("Automatic mixture %s\n", module.manualMixture ? "released" : "engaged");
}

/**
 * @see cg_aces.h
 */
void Cg_AutoRadiator_f(void) {

  if (!Cg_HasRadiator()) {
    return;
  }

  if (Cg_IsTurnedOff(REALISM_AUTO_RADIATOR, "automatic radiator is")) {
    return;
  }

  module.manualRadiator = !module.manualRadiator;

  cgi.Print("Automatic radiator %s\n", module.manualRadiator ? "released" : "engaged");
}

/**
 * @brief Moves the pilot's seat by the step along the aircraft's axes, as far as CG_SEAT_RANGE from
 * where the model seats them, and keeps it for the next flight in this aircraft.
 */
static void Cg_MoveSeat(const Vec3 step) {

  module.seat = Vec3_Clamp(Vec3_Add(module.seat, step), Vec3_Scale(Vec3_One(), -CG_SEAT_RANGE), Vec3_Scale(Vec3_One(), CG_SEAT_RANGE));

  const Cvar *var = Cg_SeatCvar();
  if (var) {
    cgi.SetCvarString(var->name, va("%.2f %.2f %.2f", module.seat.x, module.seat.y, module.seat.z));
  }

  cgi.Print("Seat %+.2f %+.2f %+.2f m\n", module.seat.x, module.seat.y, module.seat.z);
}

/**
 * @see cg_aces.h
 */
void Cg_SeatUp_f(void) { Cg_MoveSeat(MakeVec3(0.f, 0.f, CG_SEAT_STEP)); }
void Cg_SeatDown_f(void) { Cg_MoveSeat(MakeVec3(0.f, 0.f, -CG_SEAT_STEP)); }
void Cg_SeatForward_f(void) { Cg_MoveSeat(MakeVec3(CG_SEAT_STEP, 0.f, 0.f)); }
void Cg_SeatBack_f(void) { Cg_MoveSeat(MakeVec3(-CG_SEAT_STEP, 0.f, 0.f)); }
void Cg_SeatLeft_f(void) { Cg_MoveSeat(MakeVec3(0.f, CG_SEAT_STEP, 0.f)); }
void Cg_SeatRight_f(void) { Cg_MoveSeat(MakeVec3(0.f, -CG_SEAT_STEP, 0.f)); }

/**
 * @brief Asks the server to switch the magnetos on or off, as it holds them.
 */
static void Cg_SetMagnetos(bool on) {
  if (Cg_IsFlying() || Cg_IsNoClipping()) {
    cgi.Cbuf(va("setMagnetos %d\n", on));
  }
}

/**
 * @see cg_aces.h
 */
void Cg_EngineStart_f(void) { Cg_SetMagnetos(true); }
void Cg_EngineStop_f(void) { Cg_SetMagnetos(false); }
void Cg_EngineToggle_f(void) { Cg_SetMagnetos(!cgi.client->frame.ps.stats[STAT_MAGNETOS]); }

/**
 * @see cg_aces.h
 */
void Cg_BlipEngine_down_f(void) { cgi.KeyDown(&module.blip); }
void Cg_BlipEngine_up_f(void) { cgi.KeyUp(&module.blip); }

/**
 * @see cg_aces.h
 */
void Cg_Attack2_down_f(void) { cgi.KeyDown(&module.attack2); }
void Cg_Attack2_up_f(void) { cgi.KeyUp(&module.attack2); }
void Cg_Attack3_down_f(void) { cgi.KeyDown(&module.attack3); }
void Cg_Attack3_up_f(void) { cgi.KeyUp(&module.attack3); }
void Cg_Attack4_down_f(void) { cgi.KeyDown(&module.attack4); }
void Cg_Attack4_up_f(void) { cgi.KeyUp(&module.attack4); }

/**
 * @see cg_aces.h
 */
void Cg_NoCommand_f(void) {
}

/**
 * @brief Sets the second guns' trigger, the bomb release and the flare pistol's trigger, in place of
 * Quetoo's walk and hook, whose bits two of them take, and where the pilot looks. A press shorter than a
 * command still fires once.
 */
static void Cg_EncodeButtons_Aces(PMoveCmd *cmd) {

  if (module.attack2.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_ATTACK2;
  }
  module.attack2.state &= ~BUTTON_STATE_DOWN;

  if (module.attack3.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_ATTACK3;
  }
  module.attack3.state &= ~BUTTON_STATE_DOWN;

  if (module.attack4.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_ATTACK4;
  }
  module.attack4.state &= ~BUTTON_STATE_DOWN;

  // where the pilot looks, which only we know: the flare pistol is aimed along it, and others see the
  // pilot's head turn to it
  cmd->muzzle = Pm_LookPoint(cgi.view->forward);
}

/**
 * @brief Binds the auto-level, the time scale, the mixture and radiator levers, the seat, the
 * ignition, the blip switch, the bombs and their sight and the flare pistol, to keys no Quetoo game
 * binds: every game shares one table of binds, and a default fills only a key still unbound, so a
 * key both wanted would be whichever's ran first. The second guns take the keys of Quetoo's hook,
 * which aces does not encode, ahead of the shared table that binds them to it.
 */
static void Cg_BindKeys_Aces(void) {

  cgi.BindDefault("shift+e", "engineToggle");
  cgi.BindDefault("b", "+blipEngine");
  cgi.BindDefault("mouse 2", "+attack2");
  cgi.BindDefault("pad lefttrigger", "+attack2");
  cgi.BindDefault("x", "+attack3");
  cgi.BindDefault("shift+x", "bombSalvo");
  cgi.BindDefault("z", "bombSight");
  cgi.BindDefault("f", "+attack4");
  cgi.BindDefault("l", "autoLevel");
  cgi.BindDefault("i", "markers");
  cgi.BindDefault("m", "chart");
  cgi.BindDefault("mouse wheel up", "chartZoomIn");
  cgi.BindDefault("mouse wheel down", "chartZoomOut");
  cgi.BindDefault("[", "timeScaleDown");
  cgi.BindDefault("]", "timeScaleUp");
  cgi.BindDefault("=", "mixtureUp");
  cgi.BindDefault("-", "mixtureDown");
  cgi.BindDefault("shift+=", "radiatorUp");
  cgi.BindDefault("shift+-", "radiatorDown");
  cgi.BindDefault("shift+m", "autoMixture");
  cgi.BindDefault("shift+r", "autoRadiator");
  cgi.BindDefault("PageUp", "seatUp");
  cgi.BindDefault("PageDown", "seatDown");
  cgi.BindDefault("Insert", "seatForward");
  cgi.BindDefault("Delete", "seatBack");

  previous.BindKeys();
}

/**
 * @brief The aircraft's controls, which an axis may be bound to, from `ANALOG_GAME`: the stick and
 * rudder about their middles, and the levers from one end of their travel.
 */
static const CGameAnalogAxis aircraftAxes[] = {
  [ANALOG_PITCH - ANALOG_GAME] = { "pitch", "Pitch", false },
  [ANALOG_ROLL - ANALOG_GAME] = { "roll", "Roll", false },
  [ANALOG_YAW - ANALOG_GAME] = { "yaw", "Yaw", false },
  [ANALOG_THROTTLE - ANALOG_GAME] = { "throttle", "Throttle", true },
  [ANALOG_RADIATOR - ANALOG_GAME] = { "radiator", "Radiator", true },
  [ANALOG_MIXTURE - ANALOG_GAME] = { "mixture", "Mixture", true },
  [ANALOG_FLAPS - ANALOG_GAME] = { "flaps", "Flaps", true },
};

/**
 * @brief Describes the aircraft's controls, and defers to previous for the client's own.
 */
static const CGameAnalogAxis *Cg_AnalogAxis_Aces(int32_t analog) {

  if (analog >= ANALOG_GAME && analog < ANALOG_GAME + (int32_t) lengthof(aircraftAxes)) {
    return &aircraftAxes[analog - ANALOG_GAME];
  }

  return previous.AnalogAxis(analog);
}

/**
 * @see cg_aces.h
 */
void Cg_InstallControls(void) {

  previous.Look = Cg_Look;
  Cg_Look = Cg_Look_Aces;

  previous.Move = Cg_Move;
  Cg_Move = Cg_Move_Aces;

  Cg_EncodeButtons = Cg_EncodeButtons_Aces;

  previous.BindKeys = Cg_BindKeys;
  Cg_BindKeys = Cg_BindKeys_Aces;

  previous.AnalogAxis = Cg_AnalogAxis;
  Cg_AnalogAxis = Cg_AnalogAxis_Aces;
}
