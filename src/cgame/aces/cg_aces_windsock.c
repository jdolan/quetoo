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

#include "cg_aces_windsock.h"

/**
 * @brief Each joint's droop, in degrees, in calm air, from the mouth to the tail: together they hang the
 * tail a little past straight down. And the speeds, in metres per second, at which each begins to rise
 * and stands straight out: 5, 7.5, 10, 12.5 and 15 knots, as FlightGear's windsock fills.
 */
static const float windsockLimp[CG_WINDSOCK_JOINTS] = { 40.f, 26.f, 18.f, 9.f, 5.f };
static const float windsockRise[CG_WINDSOCK_JOINTS] = { .4f, 1.4f, 2.6f, 3.9f, 5.1f };
static const float windsockStraight[CG_WINDSOCK_JOINTS] = { 2.57f, 3.86f, 5.14f, 6.43f, CG_WINDSOCK_FULL };

/**
 * @brief How quickly each joint follows the air in the sock, its natural frequency in radians per
 * second, slower toward the tail, which lags the rest; and how much less than critically it is damped,
 * so that a joint rises past where it settles, a little, and falls back.
 */
static const float windsockStiffness[CG_WINDSOCK_JOINTS] = { 5.5f, 4.8f, 4.2f, 3.7f, 3.3f };
#define CG_WINDSOCK_DAMPING .6f

/**
 * @brief The time, in seconds, in which the sock fills most of the way to a rising wind, and empties
 * to a falling one, which is slower: the fabric falls, and the air in it has to go out of its tail.
 */
#define CG_WINDSOCK_FILL_TIME .35f
#define CG_WINDSOCK_EMPTY_TIME 1.1f

/**
 * @brief The weathervane: the square of the frame's natural frequency, in radians per second, per
 * square metre per second of the wind, up to CG_WINDSOCK_VANE_WIND; its damping, a fraction of
 * critical, so that it swings a little past the wind; and the friction of its swivel, per second,
 * which stops it in calm air.
 */
#define CG_WINDSOCK_VANE .25f
#define CG_WINDSOCK_VANE_WIND 10.f
#define CG_WINDSOCK_VANE_DAMPING .35f
#define CG_WINDSOCK_SWIVEL .4f

/**
 * @brief The most of a frame that the sock is moved through, in seconds, after a hitch, and the
 * longest step it is moved by.
 */
#define CG_WINDSOCK_MAX_TIME .5f
#define CG_WINDSOCK_STEP (1.f / 60.f)

/**
 * @brief The tail's flutter: how often it wags, in hertz, in calm air and per metre per second of the
 * fill; how far its first and its last joint turn to either side, in degrees, at its most; and how far
 * each joint's wag lags the one before it's, in radians, so that the wag runs down the sock.
 */
#define CG_WINDSOCK_FLUTTER_RATE .8f
#define CG_WINDSOCK_FLUTTER_RATE_PER_SPEED .12f
#define CG_WINDSOCK_FLUTTER_FIRST .4f
#define CG_WINDSOCK_FLUTTER_LAST 2.4f
#define CG_WINDSOCK_FLUTTER_LAG .9f

/**
 * @return The smooth step of `x` from 0, at or below `edge0`, to 1, at or above `edge1`.
 */
static float Cg_WindsockStep(float edge0, float edge1, float x) {
  const float t = Clampf01((x - edge0) / (edge1 - edge0));
  return t * t * (3.f - 2.f * t);
}

/**
 * @see cg_aces_windsock.h
 */
float Cg_WindsockDroop(int32_t joint, float speed) {

  assert(joint >= 0 && joint < CG_WINDSOCK_JOINTS);

  return windsockLimp[joint] * (1.f - Cg_WindsockStep(windsockRise[joint], windsockStraight[joint], speed));
}

/**
 * @return The wind's speed across the ground, in metres per second, which fills the sock and turns it.
 */
static float Cg_WindsockSpeed(const Vec3 wind) {
  return sqrtf(wind.x * wind.x + wind.y * wind.y);
}

/**
 * @see cg_aces_windsock.h
 */
void Cg_WindsockInit(CGameWindsock *sock, const Vec3 wind, float yaw, float phase) {

  memset(sock, 0, sizeof(*sock));

  sock->fill = Cg_WindsockSpeed(wind);
  sock->yaw = sock->fill > .1f ? Degrees(atan2f(wind.y, wind.x)) : yaw;
  sock->phase = phase;

  for (int32_t i = 0; i < CG_WINDSOCK_JOINTS; i++) {
    sock->droop[i] = Cg_WindsockDroop(i, sock->fill);
  }
}

/**
 * @return The angle, in degrees, wrapped to [-180, 180).
 */
static float Cg_WindsockWrap(float degrees) {
  return ClampEuler(degrees + 180.f) - 180.f;
}

/**
 * @see cg_aces_windsock.h
 */
void Cg_WindsockUpdate(CGameWindsock *sock, const Vec3 wind, float seconds) {

  seconds = Clampf(seconds, 0.f, CG_WINDSOCK_MAX_TIME);
  if (seconds <= 0.f) {
    return;
  }

  const float speed = Cg_WindsockSpeed(wind);
  const float heading = speed > 0.f ? Degrees(atan2f(wind.y, wind.x)) : sock->yaw;

  // the weathervane's stiffness grows with the pressure of the air, and its damping with its stiffness
  const float stiffness = CG_WINDSOCK_VANE * Minf(speed * speed, CG_WINDSOCK_VANE_WIND * CG_WINDSOCK_VANE_WIND);
  const float damping = 2.f * CG_WINDSOCK_VANE_DAMPING * sqrtf(stiffness) + CG_WINDSOCK_SWIVEL;

  const int32_t steps = (int32_t) ceilf(seconds / CG_WINDSOCK_STEP);
  const float dt = seconds / steps;

  for (int32_t step = 0; step < steps; step++) {

    // the air in it: it fills quickly, and empties more slowly
    const float time = speed > sock->fill ? CG_WINDSOCK_FILL_TIME : CG_WINDSOCK_EMPTY_TIME;
    sock->fill += (speed - sock->fill) * (1.f - expf(-dt / time));

    // it turns toward the wind by the sine of half the angle between, which is greatest with the wind
    // behind it, so that it never balances there, as it would by the sine of the angle
    const float error = Cg_WindsockWrap(heading - sock->yaw);
    const float torque = stiffness * Degrees(2.f * sinf(Radians(error) * .5f));
    sock->yawSpeed += (torque - damping * sock->yawSpeed) * dt;
    sock->yaw += sock->yawSpeed * dt;

    // each joint rises toward the droop of the air in it, and settles, and no higher than straight
    for (int32_t i = 0; i < CG_WINDSOCK_JOINTS; i++) {
      const float omega = windsockStiffness[i];
      const float target = Cg_WindsockDroop(i, sock->fill);
      const float accel = omega * omega * (target - sock->droop[i]) - 2.f * CG_WINDSOCK_DAMPING * omega * sock->droopSpeed[i];
      sock->droopSpeed[i] += accel * dt;
      sock->droop[i] += sock->droopSpeed[i] * dt;
      if (sock->droop[i] < 0.f) {
        sock->droop[i] = 0.f;
        sock->droopSpeed[i] = Maxf(0.f, sock->droopSpeed[i]);
      }
    }

    sock->flutter += 2.f * (float) M_PI * (CG_WINDSOCK_FLUTTER_RATE + CG_WINDSOCK_FLUTTER_RATE_PER_SPEED * sock->fill) * dt;
  }

  sock->yaw = Cg_WindsockWrap(sock->yaw);
  sock->flutter = fmodf(sock->flutter, 2.f * (float) M_PI);
}

/**
 * @return The degrees that the joint turns to the left, by the right-hand rule about the sock's up,
 * as the tail flutters: nothing in calm air, and more toward the tail and the stronger the fill.
 */
static float Cg_WindsockSwing(const CGameWindsock *sock, int32_t joint) {

  const float strength = Cg_WindsockStep(1.5f, 9.f, sock->fill);
  const float reach = CG_WINDSOCK_FLUTTER_FIRST + (CG_WINDSOCK_FLUTTER_LAST - CG_WINDSOCK_FLUTTER_FIRST) * joint / (CG_WINDSOCK_JOINTS - 1);

  return strength * reach * sinf(sock->flutter + sock->phase - CG_WINDSOCK_FLUTTER_LAG * joint);
}

/**
 * @see cg_aces_windsock.h
 */
void Cg_WindsockFrame(const CGameWindsock *sock, int32_t segment, Vec3 axes[3], Vec3 *translation) {

  assert(segment >= 0 && segment < CG_WINDSOCK_SEGMENTS);

  static const float hinges[CG_WINDSOCK_JOINTS][2] = CG_WINDSOCK_HINGES;

  axes[0] = MakeVec3(1.f, 0.f, 0.f);
  axes[1] = MakeVec3(0.f, 1.f, 0.f);
  axes[2] = MakeVec3(0.f, 0.f, 1.f);
  *translation = Vec3_Zero();

  // the segment's own joint first, and then each joint nearer the mouth: each turns the segment to
  // either side about the sock's up, and then down about its left, at its hinge
  for (int32_t i = segment - 1; i >= 0; i--) {
    const Vec3 hinge = MakeVec3(hinges[i][0], 0.f, hinges[i][1]);

    const struct {
      Vec3 axis;
      float radians;
    } turns[] = {
      { MakeVec3(0.f, 0.f, 1.f), Radians(Cg_WindsockSwing(sock, i)) },
      { MakeVec3(0.f, 1.f, 0.f), Radians(sock->droop[i]) },
    };

    for (size_t j = 0; j < lengthof(turns); j++) {
      for (int32_t k = 0; k < 3; k++) {
        axes[k] = Vec3_RotateAxis(axes[k], turns[j].axis, turns[j].radians);
      }
      *translation = Vec3_Add(hinge, Vec3_RotateAxis(Vec3_Subtract(*translation, hinge), turns[j].axis, turns[j].radians));
    }
  }
}
