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

#include <ObjectivelyMVC.h>

/**
 * @file
 * @brief A bar of how much of something is left.
 */

typedef struct GaugeView GaugeView;
typedef struct GaugeViewInterface GaugeViewInterface;

/**
 * @brief A bar of how much of something is left. Its track is the view's background, and what is left
 * fills it from the left in its `color`; both, and its size, are the stylesheet's.
 * @extends View
 */
struct GaugeView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  GaugeViewInterface *interface[0];

  /**
   * @brief The fraction that is left, from 0 to 1.
   */
  float fraction;

  /**
   * @brief The color of what is left.
   * @remarks This view's `color` is bound from its computed style.
   */
  SDL_Color color;
};

/**
 * @brief The GaugeView interface.
 */
struct GaugeViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *GaugeView::_GaugeView(void)
 * @brief The GaugeView archetype.
 * @return The GaugeView Class.
 * @memberof GaugeView
 */
CGAME_EXPORT Class *_GaugeView(void);
