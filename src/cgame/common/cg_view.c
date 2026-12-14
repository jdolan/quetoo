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
#include "game/common/bg_pmove.h"

CGameView cgameView;

#define CG_FOV_REFERENCE_ASPECT (16.f / 9.f)

/**
 * @brief Computes the half-angle horizontal and vertical FOV, in degrees, for the
 * given reference FOV (horizontal, at @c CG_FOV_REFERENCE_ASPECT) and viewport size.
 */
static Vec2 Cg_Fov(float fovDegrees, float width, float height) {

  const float fovHalf = Radians(fovDegrees / 2.f);
  const float aspect = width / height;

  if (aspect >= CG_FOV_REFERENCE_ASPECT) {
    const float fovY = atanf(tanf(fovHalf) / CG_FOV_REFERENCE_ASPECT);
    const float fovX = atanf(tanf(fovY) * aspect);
    return MakeVec2(Degrees(fovX), Degrees(fovY));
  } else {
    const float fovY = atanf(tanf(fovHalf) / aspect);
    return MakeVec2(Degrees(fovHalf), Degrees(fovY));
  }
}

/**
 * @brief Recovers the reference FOV value (horizontal FOV at
 * @c CG_FOV_REFERENCE_ASPECT) that produced the given actual half-angle FOV at the
 * given viewport size. The inverse of @c Cg_Fov, used to reconstruct the FOV we are
 * interpolating away from when @c cg_fov changes mid-transition.
 */
static float Cg_FovInverse(const Vec2 fov, float width, float height) {

  const float aspect = width / height;

  if (aspect >= CG_FOV_REFERENCE_ASPECT) {
    const float fovHalf = atanf(tanf(Radians(fov.y)) * CG_FOV_REFERENCE_ASPECT);
    return 2.f * Degrees(fovHalf);
  } else {
    return 2.f * fov.x;
  }
}

/**
 * @brief Update the field of view, which affects the view port as well as the culling
 * frustum.
 */
static void Cg_UpdateFov(void) {

  cg_fov->value = Clampf(cg_fov->value, 10.f, 160.f);
  cg_fovInterpolate->value = Clampf(cg_fovInterpolate->value, 0.f, 10.f);

  const float width = cgi.view->viewport.z;
  const float height = cgi.view->viewport.w;

  float fov = cg_fov->value;

  if (cg_fovInterpolate->value && cgi.view->fov.x && cgi.view->fov.y) {
    static float prev, next;
    static uint32_t time;

    if (next && next != cg_fov->value) {
      time = 0;
    }

    if (time == 0) {
      prev = Cg_FovInverse(cgi.view->fov, width, height);
      next = cg_fov->value;
      time = cgi.client->unclampedTime;
    }

    const float frac = (cgi.client->unclampedTime - time) / (cg_fovInterpolate->value * 100.f);
    if (frac >= 1.f) {
      time = 0;
      fov = next;
      cg_fov->modified = false;
    } else {
      fov = prev + frac * (next - prev);
    }
  } else {
    cg_fov->modified = false;
  }

  cgi.view->fov = Cg_Fov(fov, width, height);
}

/**
 * @brief Returns true if the camera has a subject to frame: the recorded player during demo
 * playback, or a chase target while spectating a live game. Without one there is nothing to
 * frame, and the camera is flying free.
 */
bool Cg_CameraSubject(const PlayerState *ps) {

  if (cgi.client->demoServer) {
    return !cgameState.spectate.detached;
  }

  return ps->stats[STAT_CHASE];
}

/**
 * @brief Returns true if the view sits inside the client entity, so that the entity itself, its
 * view weapon and its first-person-only effects MUST be suppressed.
 * @details Being in first person is not the same as not being in third person. A detached demo
 * camera has left the recorded player behind, and has to see them exactly as it sees any other
 * client, model and trails and all.
 */
bool Cg_ViewIsSelf(void) {

  if (cgi.client->thirdPerson) {
    return false;
  }

  if (cgi.client->demoServer && cgameState.spectate.detached) {
    return false;
  }

  return true;
}

/**
 * @brief Returns true if the third-person offset should be driven by the viewer's mouse and
 * `+forward`/`+back` (`cgameState.follow`) rather than the static `cg_thirdPerson*` cvars.
 * @details That input is free to take in exactly these states: a chasing spectator's aim is
 * never read by the game module (`G_ClientChaseThink` overwrites their view entirely), and demo
 * playback sends no commands to anything. A player forcing `cg_thirdPerson` while actually
 * playing is excluded, since their mouse and movement keys are busy.
 */
bool Cg_FollowEligible(const PlayerState *ps) {
  return cgameState.cameraMode == CAMERA_FOLLOW && Cg_CameraSubject(ps);
}

/**
 * @brief Publishes the mode to `cg_cameraMode` so the console reflects what the camera is
 * doing. This is a statement, not a request: it clears `modified` so that what is written here
 * does not come back as one.
 */
static void Cg_PublishCameraMode(void) {

  if (cg_cameraMode->integer != (int32_t) cgameState.cameraMode) {
    cgi.SetCvarValue(cg_cameraMode->name, cgameState.cameraMode);
  }

  cg_cameraMode->modified = false;
}

/**
 * @brief Takes any mode the player has set on `cg_cameraMode`.
 * @details Nothing has to be reconciled with the server here: the mode says only how a subject
 * is framed, and whether there is a subject at all is asked separately, so changing the camera
 * can never cost a chase target.
 */
static void Cg_UpdateCameraMode(void) {

  if (cg_cameraMode->modified) {
    cgameState.cameraMode = Mini(Maxi(cg_cameraMode->integer, 0), CAMERA_MODE_TOTAL - 1);
  }

  Cg_PublishCameraMode();
}

/**
 * @brief Prints the camera controls once per connection, the first time the viewer has a camera
 * of their own to steer - spectating a live game, or playing a demo back. The transport controls
 * a demo also gets are printed by `Cl_ParseServerData`, which knows a demo is starting.
 * @remarks The keys named are the shipped defaults, which is all this can honestly claim: they
 * are bindings, and a player may have moved them.
 */
static void Cg_PrintControls(const PlayerState *ps) {

  if (cgameState.printedControls) {
    return;
  }

  const bool demo = cgi.client->demoServer;

  if (!demo && !ps->stats[STAT_SPECTATOR]) {
    return;
  }

  cgameState.printedControls = true;

  cgi.Print("^3Camera controls:^7\n");
  cgi.Print("  Cycle camera:  %s\n", Cg_KeyBind("+hook"));
  cgi.Print("  Watch/free:    %s\n", Cg_KeyBind("+attack"));

  if (!demo) {
    cgi.Print("  Change target: %s / %s\n",
              Cg_KeyBind("cg_weaponPrevious"), Cg_KeyBind("cg_weaponNext"));
  }

  cgi.Print("  Aim camera:    ^2MOUSE^7\n");
  cgi.Print("  Camera dist:   %s / %s\n", Cg_KeyBind("+forward"), Cg_KeyBind("+back"));
}

/**
 * @brief Console command: advances to the next camera mode, wrapping around.
 * @details Cycling is a command rather than a `toggle` of `cg_cameraMode` because `toggle`
 * here is strictly boolean; setting the cvar outright still works, and lands in the same place.
 */
void Cg_CameraModeCycle_f(void) {

  cgameState.cameraMode = (cgameState.cameraMode + 1) % CAMERA_MODE_TOTAL;

  Cg_PublishCameraMode();
}

/**
 * @brief Update the third person offset, if any. This is used as a client-side
 * option, as the default chase camera view, and as the follow camera.
 */
static void Cg_UpdateThirdPerson_Common(const PlayerState *ps) {
  Vec3 forward, right, up, origin, point;

  const Box3 bounds = Box3f(32.f, 32.f, 32.f);

  if (ps->pmState.flags & PMF_DEATH_CAM) {
    // the game has already resolved the camera into the view offset
    cgi.client->thirdPerson = true;
    return;
  }

  const bool follow = Cg_FollowEligible(ps);

  if (follow && !cgameState.follow.following) {
    // entering follow: seed from where the view already is, so the camera takes over from the
    // subject's own orientation without a jump
    cgameState.follow.yaw = cgi.view->angles.y + cg_thirdPersonYaw->value;
    cgameState.follow.pitch = cgi.view->angles.x + cg_thirdPersonPitch->value;
    cgameState.follow.distance = -cg_thirdPersonX->value;
  }
  cgameState.follow.following = follow;

  const bool thirdPerson = cgameState.cameraMode == CAMERA_THIRD_PERSON && Cg_CameraSubject(ps);

  if (cg_thirdPerson->value && Cg_Self()->current.model1) {
    cgi.client->thirdPerson = true;
  } else if (follow || thirdPerson) {
    cgi.client->thirdPerson = true;
  } else {
    cgi.client->thirdPerson = false;
    return;
  }

  Vec3 offset;
  Vec3 angles;

  if (follow) {
    offset = MakeVec3(-cgameState.follow.distance, cg_thirdPersonY->value, cg_thirdPersonZ->value);

    // absolute, not relative to the subject: the camera holds its place in the world while the
    // player being watched turns, which is what makes it usable for reviewing a fight
    angles = Vec3_ClampEuler(MakeVec3(cgameState.follow.pitch, cgameState.follow.yaw, 0.f));
  } else {
    offset = MakeVec3(
      cg_thirdPersonX->value,
      cg_thirdPersonY->value,
      cg_thirdPersonZ->value
    );

    angles = Vec3_ClampEuler(MakeVec3(
      cgi.view->angles.x + cg_thirdPersonPitch->value,
      cgi.view->angles.y + cg_thirdPersonYaw->value,
      cgi.view->angles.z
    ));
  }

  const float yaw = angles.y;

  Vec3_Vectors(angles, &forward, &right, &up);

  point = Vec3_Fmaf(cgi.view->origin, 512.f, forward);

  origin = Vec3_Fmaf(cgi.view->origin, offset.z, up);
  origin = Vec3_Fmaf(origin, offset.y, right);
  origin = Vec3_Fmaf(origin, offset.x, forward);

  const CollisionTrace tr = cgi.Trace(cgi.view->origin, origin, bounds, NULL, CONTENTS_MASK_CLIP_PLAYER);
  cgi.view->origin = tr.end;

  point = Vec3_Subtract(point, cgi.view->origin);
  cgi.view->angles = Vec3_Euler(Vec3_Normalize(point));
  cgi.view->angles.y = yaw;

  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
}

CGameUpdateThirdPersonHook Cg_UpdateThirdPerson = Cg_UpdateThirdPerson_Common;

/**
 * @brief Periodically calculates the player's horizontal speed, and interpolates it
 * over a small interval to smooth out rapid changes in velocity.
 */
static float Cg_BobSpeedModulus(const PlayerState *ps) {
  static float oldSpeed, newSpeed;
  static uint32_t time;

  if (cgi.client->unclampedTime < time) {
    time = 0;
    oldSpeed = newSpeed = 0.f;
  }

  float speed;

  const uint32_t delta = cgi.client->unclampedTime - time;
  if (delta < 200) {
    const float lerp = delta / (float) 200;
    speed = oldSpeed + lerp * (newSpeed - oldSpeed);
  } else {
    const bool ducked = ps->pmState.flags & PMF_DUCKED;
    const float maxSpeed = ducked ? PM_SPEED_DUCKED : PM_SPEED_AIR;

    Vec3 velocity = ps->pmState.velocity;
    velocity.z = 0.0;

    oldSpeed = newSpeed;
    newSpeed = Vec3_Length(velocity) / maxSpeed;
    newSpeed = Clampf01(newSpeed);
    speed = oldSpeed;

    time = cgi.client->unclampedTime;
  }

  return 0.66f + speed;
}

/**
 * @brief Calculate the view bob. This is done using a running time counter and a
 * simple sin function. The player's speed, as well as whether or not they
 * are on the ground, determine the bob frequency and amplitude.
 */
static void Cg_UpdateBob_Common(const PlayerState *ps) {
  static uint32_t time;
  static float bob;

  cgameView.bob = 0.f;

  if (cg_bob->modified) {
    cgi.SetCvarValue(cg_bob->name, Clampf(cg_bob->value, 0.f, 2.f));
    cg_bob->modified = false;
  }

  if (!cg_bob->value) {
    return;
  }

  if (cgi.client->thirdPerson) {
    return;
  }

  if (cgi.client->demoServer && cgameState.spectate.detached) {
    return; // a free camera does not walk, least of all to the gait of the player it left
  }

  if (ps->pmState.type >= PM_SPECTATOR) {

    // if we're frozen and not chasing, don't bob
    if (!ps->stats[STAT_CHASE]) {
      return;
    }
  }

  if (cgi.client->unclampedTime < time) {
    bob = time = 0;
  }

  const float mod = Cg_BobSpeedModulus(ps);

  // then calculate how much bob to add this frame
  float frameBob = Clampf(cgi.client->unclampedTime - time, 1u, 1000u) * mod;

  if (!(ps->pmState.flags & PMF_ON_GROUND)) {
    frameBob *= 0.25f;
  }

  bob += frameBob;
  time = cgi.client->unclampedTime;

  cgameView.bob = sinf(0.0066f * bob) * mod * mod;
  cgameView.bob *= cg_bob->value; // scale via cvar too

  cgi.view->origin = Vec3_Fmaf(cgi.view->origin, -cgameView.bob, cgi.view->forward);
  cgi.view->origin = Vec3_Fmaf(cgi.view->origin,  cgameView.bob, cgi.view->right);
  cgi.view->origin = Vec3_Fmaf(cgi.view->origin,  cgameView.bob, cgi.view->up);
}

CGameUpdateBobHook Cg_UpdateBob = Cg_UpdateBob_Common;

/**
 * @brief The world units in a metre, a unit being about an inch, by which the default moves the
 * view with the head.
 */
#define CG_UNITS_PER_METRE 39.37f

/**
 * @return The vector `v` rotated by `radians` about the unit `axis`.
 */
static Vec3 Cg_RotateVector(const Vec3 v, const Vec3 axis, float radians) {

  float s, c;
  SinCosf(radians, &s, &c);

  return Vec3_Add(Vec3_Add(Vec3_Scale(v, c), Vec3_Scale(Vec3_Cross(axis, v), s)),
                  Vec3_Scale(axis, Vec3_Dot(axis, v) * (1.f - c)));
}

/**
 * @return The Euler angles of the orthonormal axes, which may pitch and roll through any angle.
 */
static Vec3 Cg_AnglesForAxes(const Vec3 forward, const Vec3 right, const Vec3 up) {

  const float horizontal = sqrtf(forward.x * forward.x + forward.y * forward.y);
  const float pitch = -Degrees(atan2f(forward.z, horizontal));

  // looking straight up or down, the yaw is the right axis's, and there is no roll
  if (horizontal < .0001f) {
    return MakeVec3(pitch, Degrees(atan2f(right.x, -right.y)), 0.f);
  }

  return MakeVec3(pitch, Degrees(atan2f(forward.y, forward.x)), Degrees(atan2f(-right.z, up.z)));
}

/**
 * @brief Turns and moves the view by the player's head. The head moves in the view's frame, and
 * then turns within it: it yaws about the view's up, pitches about its turned right, and rolls
 * about its turned forward, so that a head turns as it does in a seat that is itself rolled.
 * @param unitsPerMetre The world units in a metre, by which the head's position is scaled.
 */
void Cg_ApplyHeadPose(float unitsPerMetre) {

  const ClientHeadPose *pose = &cgi.client->headPose;
  if (!pose->active) {
    return;
  }

  Vec3 forward = cgi.view->forward, right = cgi.view->right, up = cgi.view->up;

  Vec3 origin = Vec3_Fmaf(cgi.view->origin, pose->position.x * unitsPerMetre, forward);
  origin = Vec3_Fmaf(origin, -pose->position.y * unitsPerMetre, right);
  cgi.view->origin = Vec3_Fmaf(origin, pose->position.z * unitsPerMetre, up);

  const float yaw = Radians(pose->angles.y);
  forward = Cg_RotateVector(forward, up, yaw);
  right = Cg_RotateVector(right, up, yaw);

  const float pitch = -Radians(pose->angles.x);
  forward = Cg_RotateVector(forward, right, pitch);
  up = Cg_RotateVector(up, right, pitch);

  const float roll = Radians(pose->angles.z);
  right = Cg_RotateVector(right, forward, roll);
  up = Cg_RotateVector(up, forward, roll);

  cgi.view->forward = forward;
  cgi.view->right = right;
  cgi.view->up = up;

  cgi.view->angles = Cg_AnglesForAxes(forward, right, up);
}

/**
 * @brief Applies the head's pose to a first person view, at a unit to the inch. A third person
 * view, and a demo's free camera, hold still.
 */
static void Cg_UpdateHeadPose_Common(const PlayerState *ps) {

  if (cgi.client->thirdPerson) {
    return;
  }

  if (cgi.client->demoServer && cgameState.spectate.detached) {
    return;
  }

  Cg_ApplyHeadPose(CG_UNITS_PER_METRE);
}

CGameUpdateHeadPoseHook Cg_UpdateHeadPose = Cg_UpdateHeadPose_Common;

/**
 * @brief Resolves the view origin for the pending frame.
 * @param ps0 The player state to interpolate from.
 * @param ps1 The player state to interpolate to.
 */
static void Cg_UpdateOrigin(const PlayerState *ps0, const PlayerState *ps1) {

  if (cgi.client->demoServer && cgameState.spectate.detached) {
    cgi.view->origin = cgameState.spectate.state.origin;
    return;
  }

  if (Cg_UsePrediction()) {
    ClientPredictedState *pr = &cgi.client->predictedState;
    cgi.view->origin = Vec3_Add(pr->view.origin, pr->view.offset);

    const Vec3 error = Vec3_Scale(pr->error, 1.f - cgi.client->lerp);
    cgi.view->origin = Vec3_Add(cgi.view->origin, error);

    cgi.view->origin.z -= pr->view.stepOffset;
  } else {
    Vec3 ps0Org = Vec3_Add(ps0->pmState.origin, ps0->pmState.viewOffset);
    ps0Org.z -= ps0->pmState.stepOffset;

    Vec3 ps1Org = Vec3_Add(ps1->pmState.origin, ps1->pmState.viewOffset);
    ps1Org.z -= ps1->pmState.stepOffset;

    cgi.view->origin = Vec3_Mix(ps0Org, ps1Org, cgi.client->lerp);
  }
}

/**
 * @brief Resolves the view angles for the pending frame.
 * @param ps0 The player state to interpolate from.
 * @param ps1 The player state to interpolate to.
 */
static void Cg_UpdateAngles(const PlayerState *ps0, const PlayerState *ps1) {
  Vec3 angles, angles0, angles1;

  if (cgi.client->demoServer && cgameState.spectate.detached) {
    cgi.view->angles = cgameState.spectate.state.viewAngles;
    Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
    return;
  }

  if (cgameState.snapAngles) {
    // Server requests an immediate snap to the authoritative view angles.
    // Bypass all interpolation and prediction, and also fix up cl.angles so
    // that subsequent input and prediction frames start from the right place.
    cgi.view->angles = cgameState.snapViewAngles;
    cgi.client->angles = cgameState.snapViewAngles;
    Cg_ClearInput();

    Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
    cgameState.snapAngles = false;
    return;
  }

  if (Cg_UsePrediction()) {
    const ClientPredictedState *pr = &cgi.client->predictedState;
    cgi.view->angles = pr->view.angles;
  } else {

    angles0 = ps0->pmState.viewAngles;
    angles1 = ps1->pmState.viewAngles;

    cgi.view->angles = Vec3_MixEuler(angles0, angles1, cgi.client->lerp);
  }

  angles0 = ps0->pmState.deltaAngles;
  angles1 = ps1->pmState.deltaAngles;

  angles = angles1;

  // for small delta angles, such as riding a rotator, interpolate them
  if (!Vec3_Equal(angles0, angles1)) {
    int32_t i;

    for (i = 0; i < 3; i++) {
      const float delta = fabs(angles1.xyz[i] - angles0.xyz[i]);
      if (delta > 5.f && delta < 355.f) {
        break;
      }
    }

    if (i == 3) {
      angles = Vec3_MixEuler(angles0, angles1, cgi.client->lerp);
    }
  }

  cgi.view->angles = Vec3_Add(cgi.view->angles, angles);

  if (ps1->pmState.type == PM_DEAD) {
    if (!(ps1->pmState.flags & PMF_DEATH_CAM)) { // the death camera needs its pitch
      cgi.view->angles.x = 0.0;
    }
  } else if (ps1->pmState.type == PM_FREEZE) {
    cgi.client->angles = cgi.view->angles;
  }

  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
}

/**
 * @brief Updates the view ambient light level from the worldspawn entity definition.
 * @remarks The key takes either one scalar, which modulates the sky evenly, or three, which
 * modulate it per channel and so tint the ambient light the sky casts.
 */
static void Cg_UpdateAmbient(void) {

  const Entity *worldspawn = editor->value
  ? cgameEditor.entities[0].def
  : cgi.WorldModel()->bsp->collision->entities[0];

  const Entity *ambient = cgi.EntityValue(worldspawn, "ambient");

  if (ambient->parsed & ENTITY_VEC3) {
    cgi.view->ambient = ambient->vec3;
  } else {
    cgi.view->ambient = MakeVec3(ambient->value, ambient->value, ambient->value);
  }
}

/**
 * @brief Updates the view's fog from the worldspawn entity definition: `fog_color`, `fog_near`
 * and `fog_far`, `fog_haze`, the elevation in degrees to which it hazes the sky, 8 if unset, and
 * `fog_edge`, the distance over which the world fades into the fog at its horizontal bounds.
 */
static void Cg_UpdateFog(void) {

  const Entity *worldspawn = editor->value
  ? cgameEditor.entities[0].def
  : cgi.WorldModel()->bsp->collision->entities[0];

  const Entity *color = cgi.EntityValue(worldspawn, "fog_color");
  const Entity *haze = cgi.EntityValue(worldspawn, "fog_haze");

  cgi.view->fogColor = (color->parsed & ENTITY_VEC3) ? color->vec3 : Vec3_One();
  cgi.view->fogNear = cgi.EntityValue(worldspawn, "fog_near")->value;
  cgi.view->fogFar = cgi.EntityValue(worldspawn, "fog_far")->value;
  cgi.view->fogHaze = (haze->parsed & ENTITY_FLOAT) ? haze->value : 8.f;
  cgi.view->fogEdge = Maxf(0.f, cgi.EntityValue(worldspawn, "fog_edge")->value);
}

/**
 * @brief Updates the view origin, angles, and field of view.
 */
void Cg_PrepareView(const ClientFrame *frame) {

  cgi.view->type = VIEW_MAIN;
  cgi.view->flags = VIEW_FLAG_NONE;

  assert(cgameFramebuffer);
  cgi.view->framebuffer = cgameFramebuffer;

  cgi.view->viewport = MakeVec4i(0, 0, cgameFramebuffer->size.w, cgameFramebuffer->size.h);

  const PlayerState *ps0;

  if (cgi.client->previousFrame) {
    ps0 = &cgi.client->previousFrame->ps;
  } else {
    cgi.view->flags |= VIEW_FLAG_NO_DELTA;
    ps0 = &frame->ps;
  }

  const PlayerState *ps1 = &frame->ps;

  Cg_PrintControls(ps1);

  Cg_UpdateCameraMode();

  Cg_UpdateOrigin(ps0, ps1);

  Cg_UpdateAngles(ps0, ps1);

  Cg_UpdateThirdPerson(ps1);

  Cg_UpdateHeadPose(ps1);

  Cg_UpdateFov();

  Cg_UpdateBob(ps1);

  Cg_UpdateAmbient();
  Cg_UpdateFog();

  cgi.view->contents = cgi.PointContents(cgi.view->origin);

  cgi.view->ticks = cgi.client->unclampedTime;
}
