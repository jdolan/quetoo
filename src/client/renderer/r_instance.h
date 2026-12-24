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

RenderInstanceBuffer *R_CreateInstanceBuffer(const RenderInstance *instances, int32_t count);
void R_UpdateInstanceBuffer(RenderInstanceBuffer *buffer, const RenderInstance *instances, int32_t count);
void R_FreeInstanceBuffer(RenderInstanceBuffer *buffer);

#if defined(__R_LOCAL_H__)

/**
 * @brief The size of an instance as the GPU reads it, which `RenderInstanceBuffer::buffer` holds
 * and the instanced pipelines stride by.
 */
#define RENDER_INSTANCE_DATA_SIZE 48

RenderInstanceBuffer *R_AllocInstanceBuffer(int32_t capacity);
/**
 * @brief The most wakes that lean the instances of one entity.
 * @remarks MUST match `MAX_INSTANCE_WAKES` in `instance.glsl`.
 */
#define MAX_INSTANCE_WAKES 4

/**
 * @brief How the wind, and the wakes in it, lean the instances of an entity, as `instanceSway` reads it in
 * `instance.glsl`.
 */
typedef struct {

  /**
   * @brief The wind's direction, its speed, and its gusts' peak.
   */
  Vec4 wind;

  /**
   * @brief The gusts' wave number, how far they are carried, their age, and the lean of a unit's height.
   */
  Vec4 gusts;

  /**
   * @brief Each wake that reaches the entity: its start and the radius there, its end and the radius there, its
   * direction and its swirl, and its speed at its start and at its end. One with no radius ends them.
   */
  struct {
    Vec4 start, end, direction, speed;
  } wakes[MAX_INSTANCE_WAKES];
} RenderInstanceSway;

RenderInstanceSway R_InstanceSway(const RenderView *view, const RenderEntity *e);
float R_InstanceModelRadius(const RenderEntity *e);
Mat4 R_InstanceMatrix(const RenderInstance *instance);
void R_InstanceBounds(const RenderInstance *instances, int32_t count, Box3 *bounds, float *maxScale);
void R_UploadInstanceBuffer(RenderInstanceBuffer *buffer, CopyPass *pass);
void R_ShutdownInstances(void);

#endif
