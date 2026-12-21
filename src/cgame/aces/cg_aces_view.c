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
 * @brief The camera: in the cockpit, at the pilot's eye, as their head turns; chasing our aircraft;
 * through a level bomber's bomb sight; or, dead, following our wreck down. And the prediction of our
 * aircraft, which places it.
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
   * @brief Our aircraft's velocity, as last predicted, which the bomb sight reckons the fall of its
   * bombs from.
   */
  Vec3 velocity;

  /**
   * @brief Whether the pilot looks through the bomb sight, which `bombSight` toggles, while they fly
   * an aircraft that has one.
   */
  bool bombSight;

  /**
   * @brief Whether the camera follows our wreck, and the way it looks at it: the way we headed as we
   * died, level.
   */
  bool wrecked;
  Vec3 wreckForward;

  /**
   * @brief The chase cameras: the mode and the aircraft they framed last frame, the trail camera's
   * way, which lags the aircraft's, and the orbit's angles, which a pilot set by choosing it.
   */
  struct {
    CGameCameraMode mode;
    int32_t subject;
    Vec3 trail;
    Vec3 orbit;
  } camera;
} module;

/**
 * @brief How long, in seconds, the trail camera takes to swing most of the way round to the
 * aircraft's way: about two thirds of it in this time.
 */
#define CG_TRAIL_LAG .35f

/**
 * @brief How far, in degrees, the orbit camera looks down on the aircraft when it is chosen.
 */
#define CG_ORBIT_PITCH 12.f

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
 * @return Half the span of the watched aircraft's model, in metres, which the chase cameras stand
 * clear of: a bomber's wings reach three times as far as a scout's.
 */
static float Cg_CameraRadius(const PlayerState *ps) {

  const RenderModel *model = Cg_AircraftModel(Mini(Maxi(ps->stats[STAT_AIRCRAFT], 0), Pm_NumAircraft() - 1));
  if (!model) {
    return 5.f;
  }

  const Vec3 size = Box3_Size(model->bounds);
  return .5f * Maxf(size.x, size.y);
}

/**
 * @brief Swings the camera about the subject by the look angles, which the mouse and the hat turn in
 * the cockpit, about the world's up and then the camera's right.
 */
static Vec3 Cg_LookAround(const Vec3 dir) {

  const Vec3 look = Vec3_Add(Cg_LookAngles(), MakeVec3(cg_thirdPersonPitch->value, cg_thirdPersonYaw->value, 0.f));

  Vec3 d = Vec3_RotateAxis(dir, Vec3_Up(), Radians(look.y));

  const Vec3 right = Vec3_Cross(d, Vec3_Up());
  if (Vec3_Length(right) > .01f) {
    d = Vec3_RotateAxis(d, Vec3_Normalize(right), Radians(look.x));
  }

  return Vec3_Normalize(d);
}

/**
 * @brief Places the camera at `origin`, short of the world, looking at `point`, level.
 */
static void Cg_ChaseCamera(const Vec3 origin, const Vec3 point) {

  const CollisionTrace tr = cgi.Trace(module.origin, origin, Box3f(1.f, 1.f, 1.f), cgi.client->entity, CONTENTS_MASK_SOLID);
  cgi.view->origin = tr.end;

  cgi.view->angles = Vec3_Euler(Vec3_Normalize(Vec3_Subtract(point, cgi.view->origin)));
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
}

/**
 * @brief Trails the aircraft, well behind and a little above it, as a wingman would see it: the
 * camera swings round to the aircraft's way over a moment, rather than at its every twitch, and holds
 * the horizon level as it banks. `cg_thirdPersonX` is how far behind its tail, and `cg_thirdPersonZ`
 * how far above.
 */
static void Cg_TrailCamera(float radius, bool reset) {

  Vec3 forward;
  Vec3_Vectors(module.attitude, &forward, NULL, NULL);

  if (reset || Vec3_Equal(module.camera.trail, Vec3_Zero())) {
    module.camera.trail = forward;
  } else {
    const float seconds = cgi.client->worldMsec / 1000.f;
    const float t = 1.f - expf(-seconds / CG_TRAIL_LAG);
    module.camera.trail = Vec3_Normalize(Vec3_Mix(module.camera.trail, forward, t));
  }

  const Vec3 dir = Cg_LookAround(module.camera.trail);
  const float distance = Maxf(-cg_thirdPersonX->value, 0.f) + radius;

  Vec3 right = Vec3_Cross(dir, Vec3_Up());
  right = Vec3_Length(right) > .01f ? Vec3_Normalize(right) : MakeVec3(1.f, 0.f, 0.f);

  Vec3 origin = Vec3_Fmaf(module.origin, -distance, dir);
  origin = Vec3_Fmaf(origin, cg_thirdPersonY->value, right);
  origin = Vec3_Fmaf(origin, cg_thirdPersonZ->value + .25f * radius, Vec3_Up());

  // the aircraft sits below the middle of the view, which looks on ahead of it, where it is going
  Cg_ChaseCamera(origin, Vec3_Fmaf(module.origin, .5f * distance, dir));
}

/**
 * @brief Orbits the aircraft: the camera keeps its bearing in the world as the aircraft turns. A
 * spectator swings it with the mouse and moves it in and out with `+forward` and `+back`, as the
 * common follow camera; a pilot swings it with the look angles, from behind where they flew when
 * they chose it.
 */
static void Cg_OrbitCamera(bool follow, float radius, bool reset) {

  Vec3 dir;
  float distance;

  if (follow) {
    Vec3_Vectors(Vec3_ClampEuler(MakeVec3(cgameState.follow.pitch, cgameState.follow.yaw, 0.f)), &dir, NULL, NULL);
    distance = cgameState.follow.distance;
  } else {
    if (reset) {
      module.camera.orbit = MakeVec3(CG_ORBIT_PITCH, module.attitude.y, 0.f);
    }
    Vec3_Vectors(module.camera.orbit, &dir, NULL, NULL);
    dir = Cg_LookAround(dir);
    distance = Maxf(-cg_thirdPersonX->value, 0.f);
  }

  Cg_ChaseCamera(Vec3_Fmaf(module.origin, -(distance + radius), dir), module.origin);
}

/**
 * @brief Traces a bomb's fall through the world, but for our own aircraft, as the game's bombs fall.
 */
static CollisionTrace Cg_BombSightTrace(const Vec3 start, const Vec3 end, void *data) {
  return cgi.Trace(start, end, Box3_Zero(), cgi.client->entity, CONTENTS_MASK_SOLID);
}

/**
 * @brief Looks through the bomb sight, from beneath our aircraft's floor, at where a bomb released now
 * would fall, in still air: the wind, which carries every bomb, is the aimer's to allow for, by aiming
 * off. The sight is fixed to the airframe, so that the way the aircraft flies is up the view, and what
 * it flies toward comes down the view to the cross: looking straight down, the nose is at its top, and
 * looking ahead, the sky.
 */
static void Cg_BombSightCamera(const PlayerState *ps, const PMoveAircraft *a) {

  const Vec3 eye = Cg_AircraftPoint(cgi.client->entity, a->bombSight);
  const Vec3 velocity = Cg_UsePrediction() ? module.velocity : ps->pmState.velocity;

  Vec3 impact;
  Pm_BombFall(Cg_AircraftPoint(cgi.client->entity, PM_BOMB_RELEASE), velocity, Cg_BombSightTrace, NULL, &impact);

  const Vec3 forward = Vec3_Normalize(Vec3_Subtract(impact, eye));

  // the nose and the aircraft's up together, which only a sight looking back and up would look along
  const Vec3 top = Vec3_Add(cgi.view->forward, cgi.view->up);
  const Vec3 up = Vec3_Normalize(Vec3_Fmaf(top, -Vec3_Dot(top, forward), forward));
  const Vec3 right = Vec3_Cross(forward, up);

  cgi.client->thirdPerson = true;

  cgi.view->origin = eye;
  cgi.view->forward = forward;
  cgi.view->right = right;
  cgi.view->up = up;
  cgi.view->angles = Vec3_EulerVectors(forward, right, up);
  cgi.view->nearDistance = CG_COCKPIT_NEAR;
}

/**
 * @see cg_aces.h
 */
bool Cg_BombSighting(void) {

  const PlayerState *ps = &cgi.client->frame.ps;

  if (!module.bombSight || !Cg_IsFlying() || ps->stats[STAT_CHASE] || ps->stats[STAT_SPECTATOR]) {
    return false;
  }

  return Pm_Aircraft(ps->stats[STAT_AIRCRAFT])->hasBombSight;
}

/**
 * @see cg_aces.h
 */
void Cg_BombSight_f(void) {

  const PlayerState *ps = &cgi.client->frame.ps;

  if (!Cg_IsFlying() || ps->stats[STAT_CHASE] || ps->stats[STAT_SPECTATOR]) {
    module.bombSight = false;
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(ps->stats[STAT_AIRCRAFT]);
  if (!a->hasBombSight) {
    module.bombSight = false;
    cgi.Print("The %s has no bomb sight\n", a->title);
    return;
  }

  module.bombSight = !module.bombSight;
}

/**
 * @brief Places the camera, from our aircraft's middle and its attitude, or that of the aircraft we
 * watch: in the cockpit, at the pilot's eye that its model names; trailing it; orbiting it; or
 * watching it fly by, by the camera mode, which `camera` cycles; or through its bomb sight. Dead, it
 * follows our wreck, and the next flight begins without the sight.
 */
static void Cg_UpdateThirdPerson_Aces(const PlayerState *ps) {

  // a demo's free camera has left our wreck behind, as it has our aircraft
  const bool detached = cgi.client->demoServer && !Cg_CameraSubject(ps);

  if (ps->pmState.type == PM_DEAD && !ps->stats[STAT_CHASE] && !detached) {
    module.bombSight = false;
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

  // whom we chase is placed as they are drawn: their entity's view angles are their controls
  if (ps->stats[STAT_CHASE]) {
    cgi.view->origin = cgi.client->entity->origin;
    cgi.view->angles = cgi.client->entity->angles;
  }

  // our aircraft rides over the turf as every other does, and we with it, in the cockpit and behind it
  Cg_RideAircraft(cgi.client->entity, Pm_Aircraft(ps->stats[STAT_AIRCRAFT]), &cgi.view->origin, &cgi.view->angles);
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);

  module.origin = cgi.view->origin;
  module.attitude = cgi.view->angles;

  // the sun's shadows are held to our aircraft, and hold still on its wings and in its cockpit as it
  // flies, where held to the world they would slip through their texels, and their edges shimmer
  cgi.view->shadowAnchor = module.origin;

  if (Cg_BombSighting()) {
    Cg_BombSightCamera(ps, Pm_Aircraft(ps->stats[STAT_AIRCRAFT]));
    return;
  }

  const CGameCameraMode mode = cg_thirdPerson->value ? CAMERA_THIRD_PERSON : cgameState.cameraMode;

  // a new subject, or a new way to frame one, starts each camera afresh
  const int32_t subject = cgi.client->entity->current.number;
  const bool reset = mode != module.camera.mode || subject != module.camera.subject;
  module.camera.mode = mode;
  module.camera.subject = subject;

  const bool follow = mode == CAMERA_FOLLOW && Cg_FollowEligible(ps);
  if (follow && (!cgameState.follow.following || reset)) {
    cgameState.follow.yaw = module.attitude.y;
    cgameState.follow.pitch = CG_ORBIT_PITCH;
    cgameState.follow.distance = Clampf(-cg_thirdPersonX->value, cgameFollowNear, cgameFollowFar);
  }
  cgameState.follow.following = follow;

  // the common camera's own switch chases too, as it does every other client game's player
  if (mode == CAMERA_FIRST_PERSON) {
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

  const float radius = Cg_CameraRadius(ps);

  switch (mode) {
    case CAMERA_FOLLOW:
      Cg_OrbitCamera(follow, radius, reset);
      break;
    case CAMERA_CINEMA:
      Cg_CinemaCamera(module.origin, Cg_EntityVelocity(cgi.client->entity), radius, cgi.client->entity);
      break;
    default:
      Cg_TrailCamera(radius, reset);
      break;
  }
}

/**
 * @brief Keeps our aircraft's predicted attitude, which the movement holds in its view angles,
 * for the camera.
 */
static void Cg_PredictionDidComplete_Aces(const PMove *pm) {

  previous.PredictionDidComplete(pm);

  module.predicted = pm->s.viewAngles;
  module.velocity = pm->s.velocity;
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
 * @brief Nobody walks in aces, so no view bobs, nor does `cg_bob` do anything: not in the cockpit,
 * nor taxiing, nor from any chase or spectator camera.
 */
static void Cg_UpdateBob_Aces(const PlayerState *ps) {
  cgameView.bob = 0.f;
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

  Cg_UpdateBob = Cg_UpdateBob_Aces;

  previous.PredictionDidComplete = Cg_PredictionDidComplete;
  Cg_PredictionDidComplete = Cg_PredictionDidComplete_Aces;

  previous.UpdateHeadPose = Cg_UpdateHeadPose;
  Cg_UpdateHeadPose = Cg_UpdateHeadPose_Aces;

  previous.ClipEntity = Cg_ClipEntity;
  Cg_ClipEntity = Cg_ClipEntity_Aces;
}
