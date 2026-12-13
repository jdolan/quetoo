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

#include "cg_local.h"
#include "bg_flight.h"

/**
 * @file
 * @brief Aces flies at the scale of the real world, a unit to a metre. A player flies an aircraft:
 * the mouse is its stick, the movement keys its throttle and rudder, and the camera chases it. An
 * axis bound to `pitch`, `roll`, `yaw` or `throttle`, such as a flight stick's, sets that control
 * instead.
 */

/**
 * @brief An aircraft that players may fly, which their player model names.
 */
typedef struct {
  /**
   * @brief The aircraft's name, which is its directory under `models/aircraft`.
   */
  const char *name;

  /**
   * @brief The propeller's hub, in the aircraft's space: forward, left and up, in metres.
   */
  Vec3 hub;

  /**
   * @brief The airframe and the propeller, which spins about its hub.
   */
  const RenderModel *model, *propeller;
} CGameAircraft;

/**
 * @brief The aircraft, the first of which flies for a player whose model is none of them.
 */
static CGameAircraft aircraft[] = {
  { .name = "spad7", .hub = { { 2.953f, 0.f, .129f } } },
  { .name = "dr1", .hub = { { 2.834f, .003f, .073f } } },
};

/**
 * @brief The rate at which the throttle opens and closes, in its travel per second.
 */
#define CG_THROTTLE_RATE .5f

/**
 * @brief The propeller's speed, in degrees per second.
 */
#define CG_PROPELLER_SPEED 3600.f

/**
 * @brief The chase camera's place, behind and above the aircraft, in metres.
 */
#define CG_CHASE_DISTANCE 14.f
#define CG_CHASE_HEIGHT 3.5f

static Cvar *cg_stickCentering;
static Cvar *cg_stickRange;

static struct {
  CGameLookHook Look;
  CGameMoveHook Move;
  CGameAddEntityHook AddEntity;
  CGameMediaDidLoadHook MediaDidLoad;
  CGameUpdateThirdPersonHook UpdateThirdPerson;
} previous;

static bool installed;

/**
 * @brief The controls, which persist from command to command as a stick and throttle do, and
 * the angles last written to the client, from which the mouse moved since.
 */
static struct {
  PMoveControls controls;
  Vec3 angles;
  uint32_t time;
  bool flying;
} module = {
  .controls = { .throttle = .8f },
};

/**
 * @return True if the player flies an aircraft, and not a spectator, a corpse or a demo.
 */
static bool Cg_IsFlying(void) {
  return cgi.client->frame.ps.pmState.type == PM_NORMAL && !cgi.client->demoServer;
}

/**
 * @brief Moves the stick by the mouse. The mouse turns the client's angles, as it always has, and
 * the angles it turned since they were last written are the stick's movement. The stick then
 * eases back to the middle, as one on a spring does. The controls are written back as the angles.
 */
static void Cg_Look_Aces(PMoveCmd *cmd) {

  previous.Look(cmd);

  if (!Cg_IsFlying()) {
    module.flying = false;
    return;
  }

  const uint32_t time = cgi.client->unclampedTime;

  Vec3 delta = Vec3_Zero();
  if (module.flying) {
    for (int32_t i = 0; i < 3; i++) {
      delta.xyz[i] = fmodf(cgi.client->angles.xyz[i] - module.angles.xyz[i] + 540.f, 360.f) - 180.f;
    }

    // a large turn is the client snapping the view to a spawn point, not the mouse
    if (fabsf(delta.x) > 30.f || fabsf(delta.y) > 30.f) {
      delta = Vec3_Zero();
    }
  } else {
    module.controls.elevator = module.controls.aileron = 0.f;
    module.time = time;
  }

  PMoveControls *controls = &module.controls;

  const float range = Maxf(1.f, cg_stickRange->value);
  controls->elevator = Clampf(controls->elevator - delta.x / range, -1.f, 1.f);
  controls->aileron = Clampf(controls->aileron - delta.y / range, -1.f, 1.f);

  if (cg_stickCentering->value > 0.f) {
    const float seconds = (time - module.time) / 1000.f;
    const float ease = expf(-seconds / cg_stickCentering->value);
    controls->elevator *= ease;
    controls->aileron *= ease;
  }

  const ClientAnalogState *analog = &cgi.client->analog;

  if (analog->bound[ANALOG_PITCH]) {
    controls->elevator = Clampf(analog->value[ANALOG_PITCH], -1.f, 1.f);
  }

  if (analog->bound[ANALOG_ROLL]) {
    controls->aileron = Clampf(analog->value[ANALOG_ROLL], -1.f, 1.f);
  }

  if (analog->bound[ANALOG_THROTTLE]) {
    controls->throttle = Clampf(analog->value[ANALOG_THROTTLE], 0.f, 1.f);
  }

  module.time = time;
  module.flying = true;

  module.angles = cgi.client->angles = Pm_ControlAngles(controls);
}

/**
 * @brief Opens and closes the throttle as forward and back are held, and sets the rudder by left
 * and right, which travel as fractions of their key's travel this command.
 */
static void Cg_Move_Aces(PMoveCmd *cmd) {

  previous.Move(cmd);

  if (!Cg_IsFlying() || !cmd->msec) {
    return;
  }

  PMoveControls *controls = &module.controls;
  const ClientAnalogState *analog = &cgi.client->analog;

  if (analog->bound[ANALOG_THROTTLE]) {
    controls->throttle = Clampf(analog->value[ANALOG_THROTTLE], 0.f, 1.f);
  } else {
    const float forward = cmd->forward / (cgi.GetCvarValue("cl_forwardSpeed") * cmd->msec);
    controls->throttle = Clampf(controls->throttle + forward * CG_THROTTLE_RATE * cmd->msec / 1000.f, 0.f, 1.f);
  }

  if (analog->bound[ANALOG_YAW]) {
    controls->rudder = Clampf(analog->value[ANALOG_YAW], -1.f, 1.f);
  } else {
    controls->rudder = Clampf(cmd->right / (cgi.GetCvarValue("cl_rightSpeed") * cmd->msec), -1.f, 1.f);
  }

  cmd->forward = cmd->up = 0;
  cmd->right = controls->rudder * PM_CONTROL_RUDDER;
  cmd->angles = Pm_ControlAngles(controls);
}

/**
 * @return The aircraft that the entity's player flies, by the model their info names.
 */
static const CGameAircraft *Cg_Aircraft(const ClientEntity *ent) {

  const CGameClientInfo *ci = Cg_ClientInfo(ent);

  // the info is the team, the name and the model/skin, separated by backslashes
  const char *model = ci->info;
  for (int32_t i = 0; i < 2 && model; i++) {
    model = strchr(model, '\\');
    model = model ? model + 1 : NULL;
  }

  if (model) {
    for (size_t i = 0; i < lengthof(aircraft); i++) {
      const size_t len = strlen(aircraft[i].name);
      if (!strncmp(model, aircraft[i].name, len) && model[len] == '/') {
        return &aircraft[i];
      }
    }
  }

  return &aircraft[0];
}

/**
 * @brief Presents a player as the aircraft they fly, at the angles it flies at, with its propeller
 * spinning. Our own is where we are predicted to be, and is not drawn around the cockpit.
 */
static void Cg_AddEntity_Aces(ClientEntity *ent) {

  if (!(ent->current.effects & EF_CLIENT)) {
    previous.AddEntity(ent);
    return;
  }

  const CGameAircraft *a = Cg_Aircraft(ent);
  if (!a->model) {
    return;
  }

  RenderEntity e = {
    .id = ent,
    .model = a->model,
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .effects = ent->current.effects,
  };

  if (ent == cgi.client->entity) {
    const ClientPredictedState *pr = &cgi.client->predictedState;

    e.origin = pr->view.origin;
    e.angles = pr->view.angles;

    if (Cg_ViewIsSelf()) {
      e.effects |= EF_SELF | EF_NO_DRAW;
    }
  }

  cgi.AddEntity(cgi.view, &e);

  if (a->propeller) {
    Vec3 forward, right, up;
    Vec3_Vectors(e.angles, &forward, &right, &up);

    e.model = a->propeller;
    e.origin = Vec3_Fmaf(e.origin, a->hub.x, forward);
    e.origin = Vec3_Fmaf(e.origin, -a->hub.y, right);
    e.origin = Vec3_Fmaf(e.origin, a->hub.z, up);
    e.angles.z += fmodf(cgi.client->unclampedTime * CG_PROPELLER_SPEED / 1000.f, 360.f);

    cgi.AddEntity(cgi.view, &e);
  }
}

/**
 * @brief Loads the aircraft.
 */
static void Cg_MediaDidLoad_Aces(void) {

  previous.MediaDidLoad();

  for (size_t i = 0; i < lengthof(aircraft); i++) {
    CGameAircraft *a = &aircraft[i];

    a->model = cgi.LoadModel(va("models/aircraft/%s/%s.obj", a->name, a->name));
    if (!a->model) {
      Cg_Warn("Failed to load aircraft %s\n", a->name);
    }

    a->propeller = cgi.LoadModel(va("models/aircraft/%s/propeller.obj", a->name));
  }
}

/**
 * @brief Chases the aircraft from behind and above, rolling with it, unless the camera is in the
 * cockpit.
 */
static void Cg_UpdateThirdPerson_Aces(const PlayerState *ps) {

  if (!Cg_IsFlying() || cgameState.cameraMode == CAMERA_FIRST_PERSON) {
    previous.UpdateThirdPerson(ps);
    return;
  }

  cgi.client->thirdPerson = true;

  // the view is the pilot's eye; the camera is placed from the aircraft's middle
  const Vec3 center = cgi.client->predictedState.view.origin;

  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);

  Vec3 origin = Vec3_Fmaf(center, -CG_CHASE_DISTANCE, cgi.view->forward);
  origin = Vec3_Fmaf(origin, CG_CHASE_HEIGHT, cgi.view->up);

  const CollisionTrace tr = cgi.Trace(center, origin, Box3f(1.f, 1.f, 1.f), NULL, CONTENTS_MASK_CLIP_PLAYER);
  cgi.view->origin = tr.end;
}

/**
 * @brief Installs the flight controls, the aircraft and the chase camera, which is the camera a
 * player starts with.
 */
void Cg_Module_Init(void) {

  cg_stickCentering = cgi.AddCvar("cg_stickCentering", "0.4", CVAR_ARCHIVE, "The time, in seconds, in which the mouse stick eases most of the way back to the middle, or 0 to hold it where it is left.");
  cg_stickRange = cgi.AddCvar("cg_stickRange", "15", CVAR_ARCHIVE, "The mouse movement, in degrees of looking around, that deflects the stick fully.");

  if (cg_cameraMode->integer == CAMERA_FIRST_PERSON) {
    cgi.SetCvarInteger(cg_cameraMode->name, CAMERA_THIRD_PERSON);
  }

  // Cg_Init runs each time the client game loads, and the module is not always
  // unloaded in between, so installing twice would point previous at ourselves.
  if (!installed) {
    installed = true;

    previous.Look = Cg_Look;
    Cg_Look = Cg_Look_Aces;

    previous.Move = Cg_Move;
    Cg_Move = Cg_Move_Aces;

    previous.AddEntity = Cg_AddEntity;
    Cg_AddEntity = Cg_AddEntity_Aces;

    previous.MediaDidLoad = Cg_MediaDidLoad;
    Cg_MediaDidLoad = Cg_MediaDidLoad_Aces;

    previous.UpdateThirdPerson = Cg_UpdateThirdPerson;
    Cg_UpdateThirdPerson = Cg_UpdateThirdPerson_Aces;
  }
}

/**
 * @brief Aces holds nothing of its own to release.
 */
void Cg_Module_Shutdown(void) {
}
