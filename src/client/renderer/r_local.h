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

#define __R_LOCAL_H__

#include "renderer.h"
#include <Objectively/Vector.h>

/**
 * @brief Common uniform slot bindings.
 */
enum {
	SLOT_UNIFORMS_GLOBALS = 0,
	SLOT_UNIFORMS_LOCALS  = 1,
};

/**
 * @return The description of a view's color target, for a pipeline that draws a view and blends into
 * it by `blend`, writing its red, green and blue, and never its alpha: of those `blend` writes, if it
 * masks them.
 */
static inline SDL_GPUColorTargetDescription R_ViewColorTarget(SDL_GPUColorTargetBlendState blend) {

  const SDL_GPUColorComponentFlags rgb = SDL_GPU_COLORCOMPONENT_R | SDL_GPU_COLORCOMPONENT_G | SDL_GPU_COLORCOMPONENT_B;

  blend.color_write_mask = (blend.enable_color_write_mask ? blend.color_write_mask : rgb) & rgb;
  blend.enable_color_write_mask = true;

  return (SDL_GPUColorTargetDescription) {
    .format = R_VIEW_COLOR_FORMAT,
    .blend_state = blend,
  };
}

/**
 * @brief Maps a `MaterialBlend` blend factor to its SDL_gpu equivalent.
 */
static inline SDL_GPUBlendFactor R_BlendFactor(MaterialBlend blend) {
  switch (blend) {
    case BLEND_ZERO:                return SDL_GPU_BLENDFACTOR_ZERO;
    case BLEND_ONE:                 return SDL_GPU_BLENDFACTOR_ONE;
    case BLEND_SRC_COLOR:           return SDL_GPU_BLENDFACTOR_SRC_COLOR;
    case BLEND_ONE_MINUS_SRC_COLOR: return SDL_GPU_BLENDFACTOR_ONE_MINUS_SRC_COLOR;
    case BLEND_SRC_ALPHA:           return SDL_GPU_BLENDFACTOR_SRC_ALPHA;
    case BLEND_ONE_MINUS_SRC_ALPHA: return SDL_GPU_BLENDFACTOR_ONE_MINUS_SRC_ALPHA;
    case BLEND_DST_COLOR:           return SDL_GPU_BLENDFACTOR_DST_COLOR;
    default:                        return SDL_GPU_BLENDFACTOR_ONE;
  }
}
