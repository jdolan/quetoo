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

/**
 * @file
 * @brief What the scenery entities share: the key of the instanced entity a model is drawn by, the
 * density masks and colour maps that `misc_vegetation` and `misc_grass` read, and the `misc_model`
 * type, whose models both keep clear of.
 */

#if defined(__CG_LOCAL_H__)

/**
 * @brief The `misc_model` type.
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
 * grid cell of that edge, whose key is negative.
 */
int64_t Cg_EntityInstancedKey(const Vec3 point, float cell);

/**
 * @return The channel of a mask image, as `r`, `g` or `b` names it, or green for any other name.
 */
int32_t Cg_MaskChannel(const Entity *channel);

/**
 * @brief Reads one channel of an image as a density mask, in rows from the north, and keeps it with
 * the owner, which frees it. The entity that asks for it warns, and drops its models, if it is not
 * found.
 * @return The mask, or `NULL` if the image could not be loaded.
 */
byte *Cg_LoadMask(const char *name, int32_t channel, void *owner, int32_t *width, int32_t *height);

/**
 * @brief Reads an image as a colour map, in rows from the north, scaled down by a box filter to no more
 * than `GRASS_COLORMAP_SIZE` along its longer side, and keeps it with the owner, which frees it. The
 * full image is never copied: a ground of 4096 by 4096 pixels would be 48 MB as RGB, and the map kept
 * is a sixteenth of it. The image is a texture, and loads in the level's variant, `<name>_<variant>`,
 * where `Cg_MaterialVariant` names one and it exists, as the renderer's textures do.
 * @return The map's RGB pixels, or `NULL` if the image could not be loaded.
 */
byte *Cg_LoadColorMap(const char *name, void *owner, int32_t *width, int32_t *height);

#endif
