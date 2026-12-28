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
 * @brief The `misc_model` type, which a module's scenery may read to keep clear of the models.
 */
typedef struct {
  /**
   * @brief The model as an entity of its own.
   */
  RenderEntity entity;

  /**
   * @brief The model's skin, the name of the `.skin` file beside it that it wears, or empty. Models
   * that wear the same skin are drawn together.
   */
  char skin[MAX_QPATH];

  /**
   * @brief Whether the model is drawn with others, as an instance of an instanced entity, instead. The
   * first of their models, its leader, holds the instanced entity, which it adds for them all.
   */
  bool instanced;
  RenderEntity *instancedEntity;
} CGameMiscModel;

/**
 * @return The key of the instanced entity a model standing at the point is drawn by: the BSP block
 * that holds it, so that the entity lies in one block, and the renderer's occlusion test of its
 * bounds is as exact as the block's own; or, where it stands in no block, or `cell` is given, the
 * grid cell of that edge, whose key is negative. A module's scenery, as aces's trees, is instanced by it
 * too.
 */
int64_t Cg_EntityInstancedKey(const Vec3 point, float cell);

extern const CGameEntityClass cgameMiscDust;
extern const CGameEntityClass cgameMiscFlame;
extern const CGameEntityClass cgameMiscModel;
extern const CGameEntityClass cgameMiscSkirt;
extern const CGameEntityClass cgameMiscSound;
extern const CGameEntityClass cgameMiscSparks;
extern const CGameEntityClass cgameMiscSprite;
extern const CGameEntityClass cgameMiscSteam;
#endif
