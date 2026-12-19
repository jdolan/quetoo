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

#include "CounterView.h"
#include "WindArrowView.h"

/**
 * @file
 * @brief The wind at the aircraft in view: a speed, after an arrow pointing the way it blows.
 */

typedef struct WindView WindView;
typedef struct WindViewInterface WindViewInterface;

/**
 * @brief The wind at the aircraft in view, at its height above the ground: a speed, in the units of the
 * airspeed beside it, after an arrow pointing the way it blows, relative to the aircraft's heading. It is
 * what `Pm_WindAt` says it is there, read as the client game does, and so shows the wind at any height,
 * wherever the aircraft is. "calm" in still air.
 * @extends CounterView
 */
struct WindView {

  /**
   * @brief The superclass.
   * @private
   */
  CounterView counterView;

  /**
   * @brief The interface type.
   * @private
   */
  WindViewInterface *interface[0];

  /**
   * @brief The arrow, before the speed.
   */
  WindArrowView *arrow;

  /**
   * @brief The wind, smoothed over the last second or so, and whether it has been set.
   */
  Vec3 wind;
  bool primed;
};

/**
 * @brief The WindView interface.
 */
struct WindViewInterface {

  /**
   * @brief The superclass interface.
   */
  CounterViewInterface counterViewInterface;
};

/**
 * @fn Class *WindView::_WindView(void)
 * @brief The WindView archetype.
 * @return The WindView Class.
 * @memberof WindView
 */
CGAME_EXPORT Class *_WindView(void);
