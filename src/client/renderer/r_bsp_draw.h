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
int32_t R_BspBlockLod(const RenderView *view, const RenderBspBlock *block);

/**
 * @return True if the draw elements are those to draw of their block, where the view has it at the level.
 */
static inline bool R_IsBspLod(const RenderBspDrawElements *draw, int32_t lod) {
  return draw->lod == Mini(lod, draw->numLods);
}

void R_InitBspPipeline(void);
void R_ShutdownBspPipeline(void);
void R_UpdateBspPipeline(void);
void R_DrawOpaqueBspEntities(const RenderView *view, RenderPass *pass);
void R_DrawBlendBspEntities(const RenderView *view, RenderPass *pass);
#endif
