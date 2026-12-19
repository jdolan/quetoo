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
 * @brief Light sources that optionally persistent over multiple frames.
 */
typedef struct {
  /**
   * @brief The light origin.
   */
  Vec3 origin;

  /**
   * @brief The light radius.
   */
  float radius;

  /**
   * @brief The light color.
   */
  Vec3 color;

  /**
   * @brief The light intensity.
   */
  float intensity;

  /**
   * @brief The light style string (a-z, animated at 10Hz). Empty for steady.
   */
  char style[MAX_BSP_ENTITY_VALUE];

  /**
   * @brief The decay period in milliseconds.
   */
  uint32_t decay;

  /**
   * @brief The time when this light was added.
   */
  uint32_t time;

  /**
   * @brief The identifier of the light source entity, which will not cast shadow.
   */
  void *source;

  /**
   * @brief The light flags (R_LIGHT_*).
   */
  int32_t flags;
} CGameLight;

float Cg_AnimateLight(float intensity, const char *style, float drift);
float Cg_AnimateStageLight(const MaterialStage *stage);
void Cg_AddLight(const CGameLight *s);
void Cg_AddDynamicLights(void);
void Cg_AddLights(void);
void Cg_InitLights(void);
void Cg_FreeLights(void);

extern const CGameEntityClass cgameLightSun;

#endif
