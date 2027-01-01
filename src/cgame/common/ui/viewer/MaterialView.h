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

#include "AssetView.h"

/**
 * @file
 * @brief An AssetView of a material, on a square that the world's own drawing shades, in a light of its own.
 */

typedef struct MaterialView MaterialView;
typedef struct MaterialViewInterface MaterialViewInterface;

/**
 * @brief The MaterialView type.
 * @extends AssetView
 */
struct MaterialView {

  /**
   * @brief The superclass.
   * @private
   */
  AssetView assetView;

  /**
   * @brief The interface type.
   * @private
   */
  MaterialViewInterface *interface[0];

  /**
   * @brief Where the light is about the square's middle, toward its right and its top, in degrees. It stays there as the square turns.
   */
  float lightYaw, lightPitch;
};

/**
 * @brief The MaterialView interface.
 */
struct MaterialViewInterface {

  /**
   * @brief The superclass interface.
   */
  AssetViewInterface assetViewInterface;
};

/**
 * @fn Class *MaterialView::_MaterialView(void)
 * @brief The MaterialView archetype.
 * @return The MaterialView Class.
 * @memberof MaterialView
 */
CGAME_EXPORT Class *_MaterialView(void);
