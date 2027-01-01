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
 * @brief An AssetView of a model, as it is, or as the game rigs it.
 */

typedef struct ModelView ModelView;
typedef struct ModelViewInterface ModelViewInterface;

/**
 * @brief The ModelView type.
 * @extends AssetView
 */
struct ModelView {

  /**
   * @brief The superclass.
   * @private
   */
  AssetView assetView;

  /**
   * @brief The interface type.
   * @private
   */
  ModelViewInterface *interface[0];

  /**
   * @brief The path of the model, and the name of the `.skin` file beside it that it wears, or empty for none.
   */
  char path[MAX_QPATH];
  char skin[MAX_QPATH];

  /**
   * @brief What the camera frames, about the model's origin.
   */
  Box3 bounds;

  /**
   * @brief Adds the model to the view's scene, and what goes with it, at the origin and the angles given. Each model that is set
   * sets it to the default, which adds the model alone, in its skin.
   */
  void (*Populate)(ModelView *view, const Vec3 origin, const Vec3 angles);

  /**
   * @brief Called as the view is reset, or `NULL`, for what `Populate` moves to come to rest. Each model that is set clears it.
   */
  void (*Reset)(ModelView *view);

  /**
   * @brief The user data of `Populate` and `Reset`.
   */
  ident data;

  /**
   * @brief The time of day, in hours, whose sun and sky light the model if the view is tone mapped, as one in the open air. Else it is
   * lit as in a studio.
   */
  float hour;
};

/**
 * @brief The ModelView interface.
 */
struct ModelViewInterface {

  /**
   * @brief The superclass interface.
   */
  AssetViewInterface assetViewInterface;
};

/**
 * @fn Class *ModelView::_ModelView(void)
 * @brief The ModelView archetype.
 * @return The ModelView Class.
 * @memberof ModelView
 */
CGAME_EXPORT Class *_ModelView(void);
