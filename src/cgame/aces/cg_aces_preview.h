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

#include "ModelView.h"

/**
 * @file
 * @brief An aircraft in a ModelView: whole, with its crew, its parts and its propellers.
 */

/**
 * @brief An aircraft that a ModelView shows.
 */
typedef struct {

  /**
   * @brief The index of the aircraft, and the livery that it wears, by its name, which is the default if it has no such livery.
   */
  int32_t aircraft;
  char livery[MAX_QPATH];

  /**
   * @brief Whether the pilot is out of the aircraft, and its cockpit is shown as they see it, with the parts that are drawn for them
   * alone.
   */
  bool cockpit;

  /**
   * @brief Whether the propellers, and the rotary engines that turn with them, stand still, but as the aircraft is animated.
   */
  bool still;

  /**
   * @brief Whether the aircraft is animated: its propellers and wheels turn slowly, and its control surfaces move through their
   * ranges. Once it is not, they stay where they are until the view is reset.
   */
  bool animating;

  /**
   * @brief For how long the aircraft has been animated, in milliseconds, and when it was last drawn.
   */
  uint32_t animated, ticks;
} CGameAircraftPreview;

/**
 * @brief Shows the aircraft that an `aircraft` setting names, as `<aircraft>/<livery>`, in that livery, or nothing for none.
 * @param preview Holds what the view shows, for as long as it shows it.
 */
void Cg_PreviewAircraft(ModelView *view, CGameAircraftPreview *preview, const char *setting);

/**
 * @brief `Cg_PrepareModelView` for a model that is an aircraft's, in `models/aircraft`, in the livery that its skin names, which
 * `viewModel` shows whole, with Buttons that take its pilot out and animate it.
 */
void Cg_InstallPreview(void);
