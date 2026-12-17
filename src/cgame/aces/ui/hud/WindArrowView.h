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
 * @brief An arrow that points the way the wind blows, relative to the heading of the aircraft in view.
 */

typedef struct WindArrowView WindArrowView;
typedef struct WindArrowViewInterface WindArrowViewInterface;

/**
 * @brief An arrow that points the way the wind blows, relative to the heading of the aircraft in
 * view: up is the way it flies, so that a headwind points down, straight at the pilot, a tailwind
 * points up, and a wind from the left points right. Drawn with the renderer's primitives, so that it
 * turns to any angle; its size and its color are the stylesheet's.
 * @extends View
 */
struct WindArrowView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  WindArrowViewInterface *interface[0];

  /**
   * @brief The angle, in radians, that the wind blows toward, from the aircraft's nose, anticlockwise
   * as seen from above.
   */
  float angle;

  /**
   * @brief The arrow is not drawn in calm air.
   */
  bool calm;

  /**
   * @brief The arrow's color.
   * @remarks This view's `color` is bound from its computed style.
   */
  SDL_Color color;
};

/**
 * @brief The WindArrowView interface.
 */
struct WindArrowViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *WindArrowView::_WindArrowView(void)
 * @brief The WindArrowView archetype.
 * @return The WindArrowView Class.
 * @memberof WindArrowView
 */
CGAME_EXPORT Class *_WindArrowView(void);
