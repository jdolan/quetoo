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

#include "r_types.h"

#if defined(__R_LOCAL_H__)

/**
 * @brief The number of shadow-atlas tiles per row in each face.
 */
#define SHADOW_ATLAS_LIGHTS_PER_ROW 32

/**
 * @brief Shadow atlas resources.
 */
typedef struct {
  /**
   * @brief The per-face shadow atlas textures.
   */
  Texture *textures[6];

  /**
   * @brief The comparison sampler for shadow atlas lookups (hardware PCF).
   */
  Sampler *sampler;

  /**
   * @brief The tile size in pixels.
   */
  Uint32 tileSize;

  /**
   * @brief The directional lights' shadow maps, a layer for each, or a single texel until a
   * directional light first casts shadows.
   */
  Texture *directional;

  /**
   * @brief The directional shadow map size in pixels.
   */
  Uint32 directionalSize;

  /**
   * @brief The map of the clouds' shadows, as the client game last drew it, or `NULL` until it
   * first draws one.
   */
  Texture *clouds;

  /**
   * @brief The sampler that the map of the clouds' shadows is read with, clamped to its clear edge.
   */
  Sampler *cloudSampler;
} RenderShadowAtlas;

extern RenderShadowAtlas renderShadowAtlas;

float R_CloudShadowStrength(const RenderView *view);
SDL_GPUTexture *R_CloudShadowTexture(void);
void R_UpdateCloudShadows(const RenderView *view, CommandBuffer *commands);
void R_UpdateLightEntities(const RenderView *view, RenderLight *l, int32_t index);
void R_UpdateDirectionalLights(const RenderView *view);

/**
 * @return The directional shadow maps that the view samples: a player model view's own, else the
 * world's.
 */
Texture *R_DirectionalShadowTexture(const RenderView *view);
void R_DrawShadows(const RenderView *view);
void R_ClearShadows(void);
void R_InitShadows(void);
void R_ShutdownShadows(void);

#endif
