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

#version 450

/*
 * A directional light's shadow map holds the rasterized depth of an orthographic projection,
 * which is linear, so there is nothing to write. The alpha-test variant discards the transparent
 * texels of foliage, fences and grates, which would otherwise cast a solid silhouette, and both
 * discard a dissolving map model's share.
 */
layout (location = 1) flat in float inDissolve;

#ifdef ALPHA_TEST
#include "uniforms.glsl"

layout (location = 0) in vec2 inDiffusemap;

layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform shadowMaterialBlock {
  float alphaTest;
};

layout (set = SAMPLER_SET, binding = 0) uniform sampler2DArray textureMaterial;
#endif

/**
 * @return Interleaved gradient noise, from 0 to 1, by the fragment's position in the shadow map,
 * as common.glsl's dither, which this shader does not include.
 */
float dither(vec2 fragCoord) {
  return fract(52.9829189 * fract(dot(fragCoord, vec2(0.06711056, 0.00583715))));
}

void main(void) {

  // a dissolving map model's shadow dissolves with it
  if (inDissolve > 0.0 && dither(gl_FragCoord.xy) < inDissolve) {
    discard;
  }

#ifdef ALPHA_TEST
  if (texture(textureMaterial, vec3(inDiffusemap, 0)).a < alphaTest) {
    discard;
  }
#endif
}
