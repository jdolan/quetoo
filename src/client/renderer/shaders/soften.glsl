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

/**
 * @file soften.glsl
 * @brief Provides soft-particle depth fading helpers.
 * @remarks Include after uniforms.glsl.
 */

/**
 * @brief The distance, in units, before what stands behind it over which a sprite fades out. It is no
 * share of the far plane, which is as far as the largest world, and grows with it.
 */
#define SOFTEN_DISTANCE 9.4

layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_DEPTH_ATTACHMENT) uniform sampler2D textureDepthAttachment;

/**
 * @brief Converts reversed depth, 1 at the near plane and 0 at the far, to the distance from the eye, in
 * units, along the view.
 */
float calcDepth(in float z) {
  return depthRange.x * depthRange.y / (z * (depthRange.y - depthRange.x) + depthRange.x);
}

/**
 * @brief Computes soft-particle fade against the scene depth attachment.
 */
float soften(void) {

  vec4 depthSample = texture(textureDepthAttachment, gl_FragCoord.xy / vec2(viewport.zw));
  return smoothstep(0.0, SOFTEN_DISTANCE, calcDepth(depthSample.r) - calcDepth(gl_FragCoord.z));
}
