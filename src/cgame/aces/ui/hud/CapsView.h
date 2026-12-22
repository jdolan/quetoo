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

#include "cg_aces.h"

/**
 * @file
 * @brief The combat air patrols on the chart.
 */

typedef struct CapsView CapsView;
typedef struct CapsViewInterface CapsViewInterface;

/**
 * @brief The level's combat air patrols on the chart, each a disc of its radius, shaded in the color of
 * friend or foe for the team that holds it, or pale for one that no team holds, within a dashed rim of
 * the same color. It lies over the chart's image and under its icons and labels, across the whole
 * sheet, which ChartView places it on, and tells it each frame where the sheet looks, and at what scale.
 * Its colors of friend and foe are its stylesheet's, as `x-aces-friendly-color` and
 * `x-aces-enemy-color`, and its pale one `x-aces-neutral-color`.
 * @extends View
 */
struct CapsView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  CapsViewInterface *interface[0];

  /**
   * @brief The world point at the middle of the sheet, and its scale, in points to a metre, as ChartView
   * last drew it.
   */
  float x, y, scale;

  /**
   * @brief The colors of friend and foe, and of no team's, from the stylesheet.
   */
  CGameTeamColors teamColors;
  SDL_Color neutral;
};

/**
 * @brief The CapsView interface.
 */
struct CapsViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *CapsView::_CapsView(void)
 * @brief The CapsView archetype.
 * @return The CapsView Class.
 * @memberof CapsView
 */
CGAME_EXPORT Class *_CapsView(void);
