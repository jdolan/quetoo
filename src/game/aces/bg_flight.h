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

#pragma once

#include "bg_pmove.h"

/**
 * @file
 * @brief The controls of an aircraft, which the aces client game writes into each movement
 * command and its flight model reads back. The stick and the throttle travel in the command's
 * angles, which the client sets every frame, so that a command is predicted as soon as it is
 * begun. The rudder travels in its rightward intention.
 */

/**
 * @brief The angle, in degrees, of a stick fully deflected, or of the throttle fully open.
 */
#define PM_CONTROL_ANGLE 45.f

/**
 * @brief The rightward intention of the rudder fully deflected.
 */
#define PM_CONTROL_RUDDER 1000.f

/**
 * @brief The controls of an aircraft, each a fraction of its travel.
 */
typedef struct {
  /**
   * @brief The elevator, from -1, nose down, to 1, nose up.
   */
  float elevator;

  /**
   * @brief The ailerons, from -1, roll left, to 1, roll right.
   */
  float aileron;

  /**
   * @brief The rudder, from -1, yaw left, to 1, yaw right.
   */
  float rudder;

  /**
   * @brief The throttle, from 0, closed, to 1, open.
   */
  float throttle;
} PMoveControls;

/**
 * @return The command angles that carry the stick and the throttle of `controls`. A nose up
 * elevator is a negative pitch, as looking up is.
 */
static inline Vec3 Pm_ControlAngles(const PMoveControls *controls) {
  return MakeVec3(-controls->elevator * PM_CONTROL_ANGLE,
                  controls->throttle * PM_CONTROL_ANGLE,
                  controls->aileron * PM_CONTROL_ANGLE);
}

/**
 * @return The controls that `cmd` carries.
 */
static inline PMoveControls Pm_Controls(const PMoveCmd *cmd) {

  // angles travel as 0 to 360, and a stick deflected nose up or left arrives near 360
  Vec3 angles = cmd->angles;
  for (int32_t i = 0; i < 3; i++) {
    angles.xyz[i] = fmodf(angles.xyz[i] + 540.f, 360.f) - 180.f;
  }

  return (PMoveControls) {
    .elevator = Clampf(-angles.x / PM_CONTROL_ANGLE, -1.f, 1.f),
    .aileron = Clampf(angles.z / PM_CONTROL_ANGLE, -1.f, 1.f),
    .rudder = Clampf(cmd->right / PM_CONTROL_RUDDER, -1.f, 1.f),
    .throttle = Clampf(angles.y / PM_CONTROL_ANGLE, 0.f, 1.f),
  };
}
