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
 * @brief The camera: in the cockpit, at the pilot's eye, as their head turns; chasing our aircraft; or,
 * dead, following our wreck down. And the prediction of our aircraft, which places it.
 */

/**
 * @brief The near clipping distance, in metres, from the cockpit. The windscreen, the guns' butts
 * and the coaming are within a hand's breadth of the pilot's eye, and nearer as head tracking leans
 * him forward, so it is short. Depth is resolved to about a centimetre at 100 m, and a metre at
 * 1 km, which nothing in the world is layered more finely than.
 */
#define CG_COCKPIT_NEAR .05f

static struct {
  CGameUpdateThirdPersonHook UpdateThirdPerson;
  CGameUsePredictionHook UsePrediction;
  CGameUpdateBobHook UpdateBob;
  CGamePredictionDidCompleteHook PredictionDidComplete;
  CGameUpdateHeadPoseHook UpdateHeadPose;
  CGameClipClientEntityHook ClipEntity;
} previous;

/**
 * @brief Our aircraft's attitude, as last predicted, and the controls it flew in that move; and where
 * our aircraft is, and its attitude, as the camera was placed from it this frame, where it is drawn.
 */
static struct {
  Vec3 predicted;
  PMoveControls flown;
  Vec3 origin, attitude;

  /**
   * @brief Whether the camera follows our wreck, and the way it looks at it: the way we headed as we
   * died, level.
   */
  bool wrecked;
  Vec3 wreckForward;
} module;

/**
 * @brief The camera's place while our pilot is dead, in metres: behind and above the way they
 * headed as they died.
 */
#define CG_WRECK_DISTANCE 30.f
#define CG_WRECK_HEIGHT 10.f

/**
 * @brief Follows our wreck down, from behind and above the way we headed as we died, level, so that
 * it does not turn with the wreck's spin, and watches it crash and burn.
 */
static void Cg_WreckCamera(void) {

  const ClientEntity *wreck = cgi.client->entity;

  if (!module.wrecked) {
    module.wrecked = true;
    const float yaw = Radians(module.attitude.y);
    module.wreckForward = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
  }

  cgi.client->thirdPerson = true;

  Vec3 origin = Vec3_Fmaf(wreck->origin, -CG_WRECK_DISTANCE, module.wreckForward);
  origin.z += CG_WRECK_HEIGHT;

  const CollisionTrace tr = cgi.Trace(wreck->origin, origin, Box3f(1.f, 1.f, 1.f), wreck, CONTENTS_MASK_SOLID);
  cgi.view->origin = tr.end;

  cgi.view->angles = Vec3_Euler(Vec3_Normalize(Vec3_Subtract(wreck->origin, cgi.view->origin)));
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
}

/**
 * @brief Places the camera, from our aircraft's middle and its attitude: in the cockpit, at the
 * pilot's eye that its model names; or chasing it, offset by `cg_thirdPersonX`, `Y` and `Z` in
 * metres along its axes, in any camera mode but first person, or with `cg_thirdPerson`. Dead, it
 * follows our wreck.
 */
static void Cg_UpdateThirdPerson_Aces(const PlayerState *ps) {

  // a demo's free camera has left our wreck behind, as it has our aircraft
  const bool detached = cgi.client->demoServer && !Cg_CameraSubject(ps);

  if (ps->pmState.type == PM_DEAD && !ps->stats[STAT_CHASE] && !detached) {
    Cg_WreckCamera();
    return;
  }

  module.wrecked = false;

  // in no-clip, the aircraft is flown by the developer's mouse, whose angles are its attitude, and
  // is seen from the cockpit and the chase camera as it is in flight
  if (!Cg_IsAloft()) {
    previous.UpdateThirdPerson(ps);
    return;
  }

  // the view's predicted angles are the command's, which carry the controls, not the attitude
  if (Cg_IsFlying() && Cg_UsePrediction()) {
    cgi.view->angles = module.predicted;
  }

  // our aircraft rides over the turf as every other does, and we with it, in the cockpit and behind it
  Cg_RideAircraft(cgi.client->entity, Pm_Aircraft(ps->stats[STAT_AIRCRAFT]), &cgi.view->origin, &cgi.view->angles);
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);

  module.origin = cgi.view->origin;
  module.attitude = cgi.view->angles;

  // the sun's shadows are held to our aircraft, and hold still on its wings and in its cockpit as it
  // flies, where held to the world they would slip through their texels, and their edges shimmer
  cgi.view->shadowAnchor = module.origin;

  // the common camera's own switch chases too, as it does every other client game's player
  if (cgameState.cameraMode == CAMERA_FIRST_PERSON && !cg_thirdPerson->value) {
    cgi.client->thirdPerson = false;

    const RenderModel *model = Cg_AircraftModel(Mini(Maxi(ps->stats[STAT_AIRCRAFT], 0), Pm_NumAircraft() - 1));
    const Vec3 eye = Vec3_Add(model ? model->mesh->eye : Vec3_Zero(), Cg_Seat());

    Vec3 origin = Vec3_Fmaf(module.origin, eye.x, cgi.view->forward);
    origin = Vec3_Fmaf(origin, -eye.y, cgi.view->right);
    cgi.view->origin = Vec3_Fmaf(origin, eye.z, cgi.view->up);

    cgi.view->nearDistance = CG_COCKPIT_NEAR;
    return;
  }

  cgi.client->thirdPerson = true;

  // the common camera's turn about its subject, in degrees, turns the chase about our aircraft
  cgi.view->angles = Vec3_ClampEuler(MakeVec3(module.attitude.x + cg_thirdPersonPitch->value + Cg_LookAngles().x,
                                              module.attitude.y + cg_thirdPersonYaw->value + Cg_LookAngles().y,
                                              module.attitude.z));
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);

  Vec3 origin = Vec3_Fmaf(module.origin, cg_thirdPersonX->value, cgi.view->forward);
  origin = Vec3_Fmaf(origin, cg_thirdPersonY->value, cgi.view->right);
  origin = Vec3_Fmaf(origin, cg_thirdPersonZ->value, cgi.view->up);

  // the camera meets the world, not our own aircraft's reach, nor another's
  const CollisionTrace tr = cgi.Trace(module.origin, origin, Box3f(1.f, 1.f, 1.f), cgi.client->entity, CONTENTS_MASK_SOLID);
  cgi.view->origin = tr.end;
}

/**
 * @brief Keeps our aircraft's predicted attitude, which the movement holds in its view angles,
 * for the camera.
 */
static void Cg_PredictionDidComplete_Aces(const PMove *pm) {

  previous.PredictionDidComplete(pm);

  module.predicted = pm->s.viewAngles;
  module.flown = Pm_FlownControls();

  Cg_PredictedCrashDidComplete(pm);
}

/**
 * @brief Turns the cockpit view by the pilot's head, as the mouse has turned it: it yaws about the
 * aircraft's up, then pitches about its turned right, as Cg_ApplyHeadPose turns it by the tracker.
 */
static void Cg_LookAbout(void) {

  if (Vec3_Equal(Cg_LookAngles(), Vec3_Zero())) {
    return;
  }

  Vec3 forward = cgi.view->forward, right = cgi.view->right, up = cgi.view->up;

  const float yaw = Radians(Cg_LookAngles().y);
  forward = Vec3_RotateAxis(forward, up, yaw);
  right = Vec3_RotateAxis(right, up, yaw);

  // a positive pitch looks down, as the mouse turned the client's angles, which is a turn the
  // other way about the right vector, as Cg_ApplyHeadPose's is; and as the chase camera's
  const float pitch = -Radians(Cg_LookAngles().x);
  forward = Vec3_RotateAxis(forward, right, pitch);
  up = Vec3_RotateAxis(up, right, pitch);

  cgi.view->forward = forward;
  cgi.view->right = right;
  cgi.view->up = up;
  cgi.view->angles = Vec3_EulerVectors(forward, right, up);
}

/**
 * @brief The head turns and moves within the cockpit, a unit being a metre; the chase camera holds
 * still.
 */
static void Cg_UpdateHeadPose_Aces(const PlayerState *ps) {

  if (!Cg_IsAloft()) {
    previous.UpdateHeadPose(ps);
    return;
  }

  if (!cgi.client->thirdPerson) {
    Cg_LookAbout();
    Cg_ApplyHeadPose(cgameUnitsPerMetre);
  }
}

/**
 * @brief Our own aircraft, predicted, passes through other aircraft, as the game moves it with a clip
 * mask clear of them: they meet only by their parts.
 */
static bool Cg_ClipEntity_Aces(const ClientEntity *mover, const ClientEntity *ent) {

  if (mover && mover == cgi.client->entity && Cg_IsFlying() && (ent->current.effects & EF_CLIENT)) {
    return false;
  }

  return previous.ClipEntity ? previous.ClipEntity(mover, ent) : true;
}

/**
 * @brief An aircraft does not walk, so its cockpit does not bob.
 */
static void Cg_UpdateBob_Aces(const PlayerState *ps) {

  if (Cg_IsAloft()) {
    cgameView.bob = 0.f;
    return;
  }

  previous.UpdateBob(ps);
}

/**
 * @brief Predicts our aircraft from the chase camera as from the cockpit. The common client game
 * predicts only in the first person, where the view is the player's own; the chase camera only
 * places the camera.
 */
static bool Cg_UsePrediction_Aces(void) {

  if (Cg_IsFlying()) {
    return cg_predict->value && cgi.client->deltaFrame;
  }

  return previous.UsePrediction();
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_OwnOrigin(void) {
  return module.origin;
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_OwnAttitude(void) {
  return module.attitude;
}

/**
 * @see cg_aces.h
 */
PMoveControls Cg_FlownControls(void) {
  return module.flown;
}

/**
 * @see cg_aces.h
 */
void Cg_InstallView(void) {

  previous.UpdateThirdPerson = Cg_UpdateThirdPerson;
  Cg_UpdateThirdPerson = Cg_UpdateThirdPerson_Aces;

  previous.UsePrediction = Cg_UsePrediction;
  Cg_UsePrediction = Cg_UsePrediction_Aces;

  previous.UpdateBob = Cg_UpdateBob;
  Cg_UpdateBob = Cg_UpdateBob_Aces;

  previous.PredictionDidComplete = Cg_PredictionDidComplete;
  Cg_PredictionDidComplete = Cg_PredictionDidComplete_Aces;

  previous.UpdateHeadPose = Cg_UpdateHeadPose;
  Cg_UpdateHeadPose = Cg_UpdateHeadPose_Aces;

  previous.ClipEntity = Cg_ClipEntity;
  Cg_ClipEntity = Cg_ClipEntity_Aces;
}
