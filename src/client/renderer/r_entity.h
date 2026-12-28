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

RenderEntity *R_AddEntity(RenderView *view, const RenderEntity *e);

#if defined(__R_LOCAL_H__)

/**
 * @brief The share of a map model's distance limit, at its end, over which it dissolves.
 */
#define R_ENTITY_DISSOLVE .125f

RenderVisibility R_CullEntity(const RenderView *view, const RenderEntity *e);

/**
 * @brief Empties the view's entities for a new frame, and tells, once a level, of the entities that its last frame had
 * no room for, and how many.
 */
void R_InitViewEntities(RenderView *view);
void R_UpdateEntities(RenderView *view, CopyPass *pass);
void R_DrawEntities(const RenderView *view, RenderPass *pass);
#endif
