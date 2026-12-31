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
 * @brief A press of `+zoomIn` or `+zoomOut` zooms by this step, as the log of the magnification:
 * four steps double it.
 */
#define CG_ZOOM_STEP (0.6931472f / 4.f)

/**
 * @brief The log of two: holding `+zoomIn` or `+zoomOut` zooms by `cg_zoomSpeed` of these each
 * second, each doubling the magnification.
 */
#define CG_ZOOM_DOUBLING 0.6931472f

/**
 * @brief The fraction of its travel that the zoom axis moves to take the zoom back from the keys.
 */
#define CG_ZOOM_AXIS_SLOP .02f

/**
 * @brief The zoom. Each field of view in it is held as the log of the tangent of half its angle, in
 * which a step is the same magnification at any zoom: ten degrees narrower than 90 magnifies by 1.19,
 * but ten narrower than 30 by 1.52.
 */
static struct {
  /**
   * @brief True once the zoom has begun, at `cg_fov`, which a new connection clears it to do.
   */
  bool begun;

  /**
   * @brief The field of view that the keys and the axis steer, and the one that the view eases
   * toward it, or toward the narrowest while `+zoom` is held.
   */
  float target, current;

  /**
   * @brief The momentary zoom, and the zoom in and out.
   */
  InputButton zoom, in, out;

  /**
   * @brief The steps that `+zoomIn` and `+zoomOut` were pressed for since the last frame, a step
   * each press, however brief: a turn of the wheel is released in the frame it is pressed in.
   */
  int32_t steps;

  /**
   * @brief True while the zoom axis steers the zoom, and where it was last read. It takes the zoom
   * from the keys as it moves, and gives it up as they steer it, or as it is reset.
   */
  bool axis;
  float axisValue;

  /**
   * @brief The input time of the last update.
   */
  uint32_t time;
} zoom;

/**
 * @return The field of view, in degrees, as the zoom holds it.
 */
static float Cg_FovToZoom(float fov) {
  return logf(tanf(Radians(fov) * .5f));
}

/**
 * @return The field of view, in degrees, that the zoom holds as the given value.
 */
static float Cg_ZoomToFov(float value) {
  return Degrees(2.f * atanf(expf(value)));
}

/**
 * @brief Presses `+zoomIn` or `+zoomOut`, which steps the zoom as it is first held, whichever key
 * holds it, but not as a key repeats or a second key joins the first.
 */
static void Cg_PressZoom(InputButton *button, int32_t step) {

  const bool held = button->state & BUTTON_STATE_HELD;

  cgi.KeyDown(button);

  if (!held && (button->state & BUTTON_STATE_HELD)) {
    zoom.steps += step;
  }
}

/**
 * @brief Clears the zoom, which begins again at `cg_fov`.
 */
void Cg_ClearZoom(void) {
  memset(&zoom, 0, sizeof(zoom));
}

/**
 * @brief The zoom's commands.
 */
void Cg_Zoom_down_f(void) { cgi.KeyDown(&zoom.zoom); }
void Cg_Zoom_up_f(void) { cgi.KeyUp(&zoom.zoom); }
void Cg_ZoomIn_down_f(void) { Cg_PressZoom(&zoom.in, 1); }
void Cg_ZoomIn_up_f(void) { cgi.KeyUp(&zoom.in); }
void Cg_ZoomOut_down_f(void) { Cg_PressZoom(&zoom.out, -1); }
void Cg_ZoomOut_up_f(void) { cgi.KeyUp(&zoom.out); }

/**
 * @brief Zooms back to `cg_fov`, which the axis leaves until it is moved again.
 */
void Cg_ZoomReset_f(void) {
  zoom.target = Cg_FovToZoom(cg_fov->value);
  zoom.axis = false;
}

/**
 * @brief Updates the field of view by the zoom, which affects the view port as well as the culling
 * frustum, and scales the turn that the client gives the view by it.
 */
static void Cg_UpdateFov(void) {

  cg_fov->value = Clampf(cg_fov->value, 10.f, 160.f);
  cg_fovInterpolate->value = Clampf(cg_fovInterpolate->value, 0.f, 10.f);
  cg_zoomSpeed->value = Clampf(cg_zoomSpeed->value, 0.25f, 8.f);

  // the zoom always reaches the preferred field of view, whatever its limits say
  const float fov = Cg_FovToZoom(cg_fov->value);
  const float min = Cg_FovToZoom(Clampf(cg_fovZoomMin->value, 10.f, cg_fov->value));
  const float max = Cg_FovToZoom(Clampf(cg_fovZoomMax->value, cg_fov->value, 160.f));

  const ClientAnalogState *analog = &cgi.client->analog;

  // the zoom begins at the preferred field of view, and goes back to it as that is changed
  if (!zoom.begun || cg_fov->modified) {
    zoom.target = fov;
    zoom.axis = false;
    zoom.axisValue = Clampf01(analog->value[ANALOG_ZOOM]);
    cg_fov->modified = false;

    if (!zoom.begun) {
      zoom.current = fov;
      zoom.time = cgi.client->inputTime;
      zoom.begun = true;
    }
  }

  const float seconds = Clampf((int32_t) (cgi.client->inputTime - zoom.time) / 1000.f, 0.f, 1.f);
  zoom.time = cgi.client->inputTime;

  // the axis reads its rest while the console or a menu has the keys, which is not its moving
  if (analog->bound[ANALOG_ZOOM] && cgi.GetKeyDest() == KEY_GAME) {
    const float value = Clampf01(analog->value[ANALOG_ZOOM]);

    if (fabsf(value - zoom.axisValue) > CG_ZOOM_AXIS_SLOP) {
      zoom.axis = true;
    }

    if (zoom.axis) {
      zoom.target = max + value * (min - max);
      zoom.axisValue = value;
    }
  }

  // a step for each press, and steadily for as long as it is held
  float steer = zoom.steps * CG_ZOOM_STEP;
  zoom.steps = 0;

  if (zoom.in.state & BUTTON_STATE_HELD) {
    steer += CG_ZOOM_DOUBLING * cg_zoomSpeed->value * seconds;
  }

  if (zoom.out.state & BUTTON_STATE_HELD) {
    steer -= CG_ZOOM_DOUBLING * cg_zoomSpeed->value * seconds;
  }

  // zooming in narrows the field of view
  if (steer) {
    zoom.target -= steer;
    zoom.axis = false;
  }

  zoom.target = Clampf(zoom.target, min, max);

  const float target = (zoom.zoom.state & BUTTON_STATE_HELD) ? min : zoom.target;

  // the view eases most of the way, nineteen parts in twenty, in cg_fovInterpolate tenths of a second
  if (cg_fovInterpolate->value) {
    zoom.current += (target - zoom.current) * (1.f - expf(-seconds * 30.f / cg_fovInterpolate->value));
  } else {
    zoom.current = target;
  }

  cgi.view->fov = Cg_Fov(Cg_ZoomToFov(zoom.current), cgi.view->viewport.z, cgi.view->viewport.w);

  // the turn that the client gives the view is scaled by the magnification, so that the world crosses
  // the screen as fast at any zoom
  cgi.client->lookScale = expf(zoom.current - fov);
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

  // the camera cycles only with a key to cycle it, so an unbound one is left unsaid
  if (cgi.KeyForBind(SDL_SCANCODE_UNKNOWN, "+hook") != SDL_SCANCODE_UNKNOWN) {
    cgi.Print("  Cycle camera:  %s\n", Cg_KeyBind("+hook"));
  }

  cgi.Print("  Watch/free:    %s\n", Cg_KeyBind("+attack"));

#if G_WEAPONS
  if (!demo) {
    cgi.Print("  Change target: %s / %s\n",
              Cg_KeyBind("cg_weaponPrevious"), Cg_KeyBind("cg_weaponNext"));
  }
#endif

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
 * @brief How far ahead the cinema camera takes its stand: where the subject will be in this many
 * seconds.
 */
#define CG_CINEMA_LEAD 2.5f

/**
 * @brief How far to the side of the subject's way the cinema camera stands, as seconds of its
 * travel, beyond its own size.
 */
#define CG_CINEMA_SIDE .3f

/**
 * @brief The longest the cinema camera holds one stand, in milliseconds, for a subject that never
 * comes by.
 */
#define CG_CINEMA_HOLD 10000

/**
 * @brief Takes a stand ahead of the subject, where it is going, and off to one side of its way, a
 * little above or below it. The stand keeps clear of the world, and of the subject.
 */
static void Cg_CinemaCamera_stand(const Vec3 subject, const Vec3 velocity, float radius, const ClientEntity *skip) {

  CGameCinemaState *cinema = &cgameState.cinema;

  const float upm = cgameUnitsPerMetre;
  const float speed = Vec3_Length(velocity);

  // a subject standing still is watched from beside where it faces
  Vec3 dir;
  if (speed > upm) {
    dir = Vec3_Scale(velocity, 1.f / speed);
  } else {
    dir = Vec3_Normalize(MakeVec3(cgi.view->forward.x, cgi.view->forward.y, 0.f));
  }

  Vec3 right = Vec3_Cross(dir, Vec3_Up());
  if (Vec3_Length(right) < .1f) {
    right = MakeVec3(1.f, 0.f, 0.f);
  }
  right = Vec3_Normalize(right);

  const float lead = Clampf(speed * CG_CINEMA_LEAD, 4.f * upm, 400.f * upm) + 2.f * radius;
  const float side = (Clampf(speed * CG_CINEMA_SIDE, 2.f * upm, 60.f * upm) + 1.5f * radius) * (Randomb() ? 1.f : -1.f);
  const float rise = fabsf(side) * RandomRangef(-.3f, .6f);

  Vec3 anchor = Vec3_Fmaf(subject, lead, dir);
  anchor = Vec3_Fmaf(anchor, side, right);
  anchor = Vec3_Fmaf(anchor, rise, Vec3_Up());

  const Box3 bounds = Box3f(.25f * upm, .25f * upm, .25f * upm);
  const CollisionTrace tr = cgi.Trace(subject, anchor, bounds, skip, CONTENTS_MASK_SOLID);

  cinema->anchor = tr.end;
  cinema->dir = dir;
  cinema->lead = lead;
  cinema->time = cgi.client->unclampedTime;
}

/**
 * @brief Watches the subject from a stand ahead of it, as a film's camera would, and takes a new
 * stand once it has gone by, turned away, or been lost to sight.
 * @param subject Where the subject is.
 * @param velocity The subject's velocity, in world units per second.
 * @param radius The subject's size, which the stand keeps clear of.
 * @param skip The subject's entity, which does not hide it from the camera.
 */
void Cg_CinemaCamera(const Vec3 subject, const Vec3 velocity, float radius, const ClientEntity *skip) {

  CGameCinemaState *cinema = &cgameState.cinema;

  const int32_t number = skip ? skip->current.number : -1;
  const float upm = cgameUnitsPerMetre;

  bool stand = !cinema->time || cinema->subject != number;

  // a subject that has leapt, to a spawn point, is met afresh
  stand |= Vec3_Distance(subject, cinema->last) > Vec3_Length(velocity) + 100.f * upm;

  if (!stand) {
    const Vec3 delta = Vec3_Subtract(subject, cinema->anchor);

    // gone by, and on its way
    stand |= Vec3_Dot(delta, cinema->dir) > .6f * cinema->lead;

    // turned away, and never to come by
    stand |= Vec3_Length(delta) > 2.5f * cinema->lead;

    // or too long in coming
    stand |= cgi.client->unclampedTime - cinema->time > CG_CINEMA_HOLD;

    // or lost behind the world, given a moment to come out again
    if (cgi.client->unclampedTime - cinema->time > 1000) {
      stand |= cgi.Trace(cinema->anchor, subject, Box3_Zero(), skip, CONTENTS_MASK_SOLID).fraction < 1.f;
    }
  }

  if (stand) {
    Cg_CinemaCamera_stand(subject, velocity, radius, skip);
  }

  cinema->subject = number;
  cinema->last = subject;

  cgi.view->origin = cinema->anchor;
  cgi.view->angles = Vec3_Euler(Vec3_Normalize(Vec3_Subtract(subject, cinema->anchor)));
  cgameView.velocity = Vec3_Zero();
  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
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
    cgameState.follow.distance = Clampf(-cg_thirdPersonX->value, cgameFollowNear, cgameFollowFar ?: FLT_MAX);
  }
  cgameState.follow.following = follow;

  if (cgameState.cameraMode == CAMERA_CINEMA && Cg_CameraSubject(ps)) {
    cgi.client->thirdPerson = true;
    Cg_CinemaCamera(cgi.view->origin, ps->pmState.velocity, 0.f, Cg_Self());
    return;
  }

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

#if G_WALKING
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
#endif

/**
 * @brief Calculate the view bob. This is done using a running time counter and a
 * simple sin function. The player's speed, as well as whether or not they
 * are on the ground, determine the bob frequency and amplitude. A module without
 * `G_WALKING` has no gait to bob to, and its view holds steady.
 */
static void Cg_UpdateBob_Common(const PlayerState *ps) {

  cgameView.bob = 0.f;

#if G_WALKING
  static uint32_t time;
  static float bob;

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
#endif
}

CGameUpdateBobHook Cg_UpdateBob = Cg_UpdateBob_Common;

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
  forward = Vec3_RotateAxis(forward, up, yaw);
  right = Vec3_RotateAxis(right, up, yaw);

  const float pitch = -Radians(pose->angles.x);
  forward = Vec3_RotateAxis(forward, right, pitch);
  up = Vec3_RotateAxis(up, right, pitch);

  const float roll = Radians(pose->angles.z);
  right = Vec3_RotateAxis(right, forward, roll);
  up = Vec3_RotateAxis(up, forward, roll);

  cgi.view->forward = forward;
  cgi.view->right = right;
  cgi.view->up = up;

  cgi.view->angles = Vec3_EulerVectors(forward, right, up);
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

  Cg_ApplyHeadPose(cgameUnitsPerMetre);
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
  }

  // a frozen player turns nothing, nor does a demo's viewer, so the client's angles follow the view
  if (ps1->pmState.type == PM_FREEZE || cgi.client->demoServer) {
    cgi.client->angles = cgi.view->angles;
  }

  Vec3_Vectors(cgi.view->angles, &cgi.view->forward, &cgi.view->right, &cgi.view->up);
}

/**
 * @brief The radius of the screen-space ambient occlusion, in world units, by the scale that a game's
 * units are of. A game module sets its own in its `g_types.h`.
 */
#ifndef GAME_SSAO_RADIUS
 #define GAME_SSAO_RADIUS 16.f
#endif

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

  cgi.view->ssaoRadius = GAME_SSAO_RADIUS;

  if (ambient->parsed & ENTITY_VEC3) {
    cgi.view->ambient = ambient->vec3;
  } else {
    cgi.view->ambient = MakeVec3(ambient->value, ambient->value, ambient->value);
  }
}

/**
 * @brief Updates the view's fog from the worldspawn entity definition: `fog_color`, `fog_near`
 * and `fog_far`, `fog_haze`, the elevation in degrees to which it hazes the sky, 8 if unset,
 * `fog_edge`, the distance over which the world fades into the sky at its horizontal bounds, and
 * `fog_horizon`, the distances from the eye at which it begins to fade into the sky and is lost.
 * The sky is left as the map has it, untinted and with no sun drawn in it.
 */
static void Cg_UpdateFog(void) {

  const Entity *worldspawn = editor->value
  ? cgameEditor.entities[0].def
  : cgi.WorldModel()->bsp->collision->entities[0];

  const Entity *color = cgi.EntityValue(worldspawn, "fog_color");
  const Entity *haze = cgi.EntityValue(worldspawn, "fog_haze");
  const Entity *horizon = cgi.EntityValue(worldspawn, "fog_horizon");

  cgi.view->fogColor = (color->parsed & ENTITY_VEC3) ? color->vec3 : Vec3_One();
  cgi.view->fogNear = cgi.EntityValue(worldspawn, "fog_near")->value;
  cgi.view->fogFar = cgi.EntityValue(worldspawn, "fog_far")->value;
  cgi.view->fogOpacity = 1.f;
  cgi.view->fogCeiling = cgi.view->fogFalloff = cgi.view->fogAbove = 0.f;
  cgi.view->fogHaze = (haze->parsed & ENTITY_FLOAT) ? haze->value : 8.f;
  cgi.view->fogEdge = Maxf(0.f, cgi.EntityValue(worldspawn, "fog_edge")->value);

  // the horizon wants both of its distances, the far beyond the near: a lone one says too little
  // to guess the other from, and hazing from the eye itself would fog the pilot's own aircraft
  const float horizonNear = Maxf(0.f, horizon->vec2.x);
  if ((horizon->parsed & ENTITY_VEC2) && horizon->vec2.y > horizonNear) {
    cgi.view->fogHorizon = MakeVec2(horizonNear, horizon->vec2.y);
  } else {
    cgi.view->fogHorizon = Vec2_Zero();
  }

  // the sky is the map's own, and has no sun drawn in it, unless the time of day says otherwise
  cgi.view->skyTint = Vec3_One();
  cgi.view->skyFog = 0.f;
  cgi.view->sunDirection = Vec3_Zero();
  cgi.view->sunColor = Vec3_Zero();
  cgi.view->sunGlow = Vec3_Zero();
  cgi.view->moonDirection = Vec3_Zero();
  cgi.view->moonColor = Vec3_Zero();
  cgi.view->moonHalo = 0.f;
  cgi.view->skyBlend = (RenderSkyBlend) { 0 };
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

  Cg_UpdateDemoCamera();

  Cg_UpdateOrigin(ps0, ps1);

  Cg_UpdateAngles(ps0, ps1);

  // the camera moves with its subject, or as the demo's free camera flies, unless it stands still
  if (cgi.client->demoServer && cgameState.spectate.detached) {
    cgameView.velocity = cgameState.spectate.state.velocity;
  } else {
    cgameView.velocity = ps1->pmState.velocity;
  }

  Cg_UpdateThirdPerson(ps1);

  Cg_UpdateHeadPose(ps1);

  Cg_UpdateFov();

  Cg_UpdateBob(ps1);

  Cg_UpdateAmbient();
  Cg_UpdateFog();

  cgi.view->contents = cgi.PointContents(cgi.view->origin);

  cgi.view->ticks = cgi.client->unclampedTime;
}
