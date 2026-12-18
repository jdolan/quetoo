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

/**
 * @file sprite_fs.glsl
 * @brief Shades sprites and particles with soft-particle fading.
 * @remarks Built with DARKEN as `sprite_fs_darken`, for `SPRITE_DARKEN`, whose output multiplies
 * the scene rather than adding to it; with BLEND as `sprite_fs_blend`, for `SPRITE_BLEND`, whose
 * output covers the scene by its texture's alpha and its opacity, premultiplied, as its texture, an
 * atlas's image, is; and with BLEND and DEPTH as `sprite_fs_blend_depth`, which draws nothing, and
 * is kept only where a `SPRITE_BLEND` sprite is all but opaque, so that it writes the depth there.
 */

#include "uniforms.glsl"

#define BINDING_SAMPLER_DIFFUSE          0
#define BINDING_SAMPLER_NEXT_DIFFUSE     1
#define BINDING_SAMPLER_DEPTH_ATTACHMENT 2

#include "soften.glsl"

layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_DIFFUSE)      uniform sampler2D textureDiffusemap;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_NEXT_DIFFUSE) uniform sampler2D textureNextDiffusemap;

layout (location = 0) in vec2 inDiffusemap;
layout (location = 1) in vec2 inNextDiffusemap;
layout (location = 2) in vec4 inColor;
layout (location = 3) in float inLerp;
layout (location = 4) in float inLighting;
layout (location = 5) in vec3 inDiffuse;
layout (location = 6) in float inFog;
layout (location = 7) in float inSurface;

layout (location = 0) out vec4 outColor;

/**
 * @brief Shades sprites with optional lighting and soft-particle fading.
 */
void main(void) {

#if defined(BLEND)
  const vec4 texel = mix(
      texture(textureDiffusemap, inDiffusemap),
      texture(textureNextDiffusemap, inNextDiffusemap),
      inLerp);

  // the fog and the horizon thin it toward what is behind it, the sky or the fogged world
#if defined(DEPTH)
  if (texel.a * inColor.a * (1.0 - inFog) < .66) {
    discard;
  }
  outColor = vec4(0.0);
#else
  const float cover = inColor.a * (1.0 - inFog) * (viewType == VIEW_SUBVIEW || inSurface > 0.5 ? 1.0 : soften());

  // the texture's color is premultiplied by its alpha, as an atlas holds its images, and as its
  // mipmaps want it, so that its fringes do not darken: it covers the scene by its alpha, thinned
  vec3 color = inColor.rgb * texel.rgb;
  if (inLighting > 0.0) {
    color = mix(color, color * inDiffuse, inLighting);
  }

  outColor = vec4(color * cover, texel.a * cover);
#endif
#else
  const vec3 textureColor = mix(
      texture(textureDiffusemap, inDiffusemap).rgb,
      texture(textureNextDiffusemap, inNextDiffusemap).rgb,
      inLerp);

  vec3 color = inColor.rgb;
  if (inLighting > 0.0) {
    color = mix(color, color * inDiffuse, inLighting);
  }

  // subviews do not have their own depth buffer copy, so do not soften; nor what lies on a surface
  float softness = viewType == VIEW_SUBVIEW || inSurface > 0.5 ? 1.0 : soften();

#if defined(DARKEN)
  // the scene is multiplied by the output, so white leaves it be: the texture is black where it is
  // empty, so its brightness is its coverage, and softening and fog fade the sprite toward white
  const float coverage = max(textureColor.r, max(textureColor.g, textureColor.b));

  outColor = vec4(mix(vec3(1.0), min(color, vec3(1.0)), coverage * softness * (1.0 - inFog)), 1.0);
#else
  outColor = vec4(textureColor * color * softness, 1.0);

  // sprites add their light, so the fog takes its part
  outColor.rgb *= 1.0 - inFog;
#endif
#endif
}
