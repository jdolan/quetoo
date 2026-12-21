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

#include "cg_types.h"

#if defined(__CG_LOCAL_H__)

/**
 * @brief The client game view structure.
 */
typedef struct {
  /**
   * @brief View bob.
   */
  float bob;

  /**
   * @brief How fast the camera moves, in world units per second, which the listener moves at, and
   * hears the Doppler effect by: with its subject, unless it stands still to watch them pass.
   */
  Vec3 velocity;
} CGameView;

void Cg_ApplyHeadPose(float unitsPerMetre);
void Cg_ClearZoom(void);
void Cg_Zoom_down_f(void);
void Cg_Zoom_up_f(void);
void Cg_ZoomIn_down_f(void);
void Cg_ZoomIn_up_f(void);
void Cg_ZoomOut_down_f(void);
void Cg_ZoomOut_up_f(void);
void Cg_ZoomReset_f(void);

extern CGameView cgameView;

void Cg_PrepareView(const ClientFrame *frame);
void Cg_CameraModeCycle_f(void);
bool Cg_FollowEligible(const PlayerState *ps);
bool Cg_CameraSubject(const PlayerState *ps);
bool Cg_ViewIsSelf(void);
void Cg_CinemaCamera(const Vec3 subject, const Vec3 velocity, float radius, const ClientEntity *skip);
#endif
