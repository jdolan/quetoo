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
 * @brief Depth pre-pass resources.
 */
typedef struct {
  /**
   * @brief Depth pre-pass pipeline.
   */
  GraphicsPipeline *pipeline;

  /**
   * @brief The same, for a target of one sample and without a bias: the ambient occlusion's map.
   */
  GraphicsPipeline *ssaoPipeline;

  /**
   * @brief Fence used to query depth-pass completion.
   */
  Fence *fence;
} RenderDepthPipeline;

extern RenderDepthPipeline renderDepthPipeline;

void R_DrawDepthPass(RenderView *view, CommandBuffer *commands);
void R_DrawSsaoDepth(const RenderView *view, CommandBuffer *commands, Framebuffer *target);
void R_InitDepthPass(void);
void R_ShutdownDepthPass(void);
void R_UpdateDepthPass(void);
#endif
