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
 * @file light_types.glsl
 * @brief Declares Light, shared light helpers, and the BSP and dynamic light storage buffers.
 * @remarks Include after voxel.glsl. Define BINDING_STORAGE_BSP_LIGHTS and BINDING_STORAGE_DYNAMIC_LIGHTS
 * before including this file, BINDING_SAMPLER_CLOUD_SHADOWS, with its sampler, for the clouds' shadows, and
 * BINDING_SAMPLER_DIRECTIONAL_SHADOWS, with its, for the sun's and the moon's.
 */

#include "gamma.glsl"

#define SHADOW_ATLAS_LIGHTS_PER_ROW 32

/**
 * @brief Mirrors the C RenderLightUniform light record.
 */
struct Light {
  /**
   * @brief The light origin in model space (xyz) and radius (w).
   */
  vec4 origin;

  /**
   * @brief The light color (xyz) and intensity (w).
   */
  vec4 color;

  /**
   * @brief Stores the shadow atlas tile origin in pixels, or (-1, -1) if the light has no shadow.
   */
  vec2 tile;
};

/**
 * @brief Returns a light's color (xyz) scaled by its intensity (w), modulate, and saturation.
 */
vec3 lightColor(in vec4 light) {
  const vec3 color = light.rgb * light.a * modulate;
  return mix(vec3(dot(color, vec3(0.2126, 0.7152, 0.0722))), color, saturation);
}

/**
 * @brief The share of the ambient light that falls on a surface from above that reaches one facing
 * down, where no sun lights the ground: what the floors and walls reflect up.
 */
#define AMBIENT_GROUND_SHARE 0.5

/**
 * @brief The share of a directional light that the ground reflects up, linear, by color: about that
 * of fields and pasture.
 */
#define GROUND_ALBEDO vec3(0.15, 0.16, 0.09)

/**
 * @return A surface's gamma-encoded color, lit: it reflects the light, and adds the specular light,
 * both linear, with its color decoded, and the result is encoded again.
 */
vec3 litColor(in vec3 color, in vec3 light, in vec3 specular) {
  return toGamma(toLinear(color) * light + specular);
}

/**
 * @return A light's color at a share of its intensity, linear. The share, its falloff, is taken
 * before the color is decoded, so that a light falls off over its radius as it always has, and a
 * surface's facing is taken after, as light falls on a surface.
 */
vec3 linearLightColor(in Light l, in float atten) {
  return toLinear(lightColor(l.color) * atten);
}

/**
 * @return A directional light's color, modulated and saturated as every other light is, linear.
 */
vec3 directionalLightColor(in int i) {
  return toLinear(lightColor(directionalLights[i].color));
}

/**
 * @return The light that the ground reflects up from the directional lights, linear, as each falls
 * on level ground.
 */
vec3 groundLight(void) {

  vec3 light = vec3(0.0);
  for (int i = 0; i < numDirectionalLights; i++) {
    light += directionalLightColor(i) * max(directionalLights[i].direction.z, 0.0);
  }

  return light * GROUND_ALBEDO;
}

/**
 * @return The ambient light on a surface, linear: the sky's from above, and from below the ground's,
 * which reflects the directional lights and a share of the sky's. As much of it reaches the surface as
 * its voxel is exposed to the sky, and not occluded.
 * @param sky The sky's color in the direction that the surface faces, blurred.
 * @param up The z of the surface's normal, from -1, facing down, to 1, facing up. A sprite has no
 * normal, and takes 0, half of each.
 * @param voxel The voxel coordinates of the surface, from `voxelUvw`.
 */
vec3 hemisphereAmbient(in vec3 sky, in float up, in vec3 voxel) {

  const float above = 0.5 + 0.5 * up;
  const float scale = voxelExposure(voxel) * (1.0 - voxelOcclusion(voxel) * ambientOcclusion);

  const vec3 skyLight = toLinear(pow(vec3(2.0) + sky, vec3(2.0)) * ambient * scale);
  const vec3 ground = groundLight() * toLinear(vec3(scale));

  return skyLight * mix(AMBIENT_GROUND_SHARE, 1.0, above) + ground * (1.0 - above);
}

#if defined(BINDING_SAMPLER_CLOUD_SHADOWS)
/**
 * @brief Samples the map of the clouds' shadows where the line from the point toward the light that
 * it was drawn along crosses the plane of their bases, once, and with no derivatives, as the lights
 * that read it may be skipped by their neighbors.
 * @param strength How much of their shadows the clouds cast in the light.
 * @return The fraction of the light that the clouds pass to the point: what the map holds, but the
 * more of it the higher the point is within them, and all of it above them.
 */
float sampleCloudShadow(in vec3 position, in float strength) {

  const vec2 plane = position.xy + cloudShadowProjection.xy * (cloudShadowProjection.z - position.z);
  const float lit = textureLod(textureCloudShadows, (plane - cloudShadowMap.xy) * cloudShadowMap.zw, 0.0).r;

  const float beneath = clamp(1.0 - (position.z - cloudShadowProjection.z) * cloudShadowProjection.w, 0.0, 1.0);

  return mix(1.0, lit, strength * beneath);
}
#endif

#if defined(BINDING_SAMPLER_DIRECTIONAL_SHADOWS)
/**
 * @brief The fraction of a cascade's square, in from each of its edges, across which its shadows
 * fade into the next's, so that the step between their texels shows as no line.
 */
#define DIRECTIONAL_SHADOW_BLEND 0.1

/**
 * @brief Finds the fragment in one of the light's cascades.
 * @param coord The fragment's place in the cascade's shadow map, and its depth there.
 * @param edge How far in the fragment lies from the nearest edge of the cascade's square, past the
 * margin that its 3x3 kernel needs, as a fraction of the square.
 * @return True if the cascade holds the fragment and its kernel.
 */
bool directionalShadowCascade(in int index, in int c, in vec3 position, in vec3 normal,
                              in vec2 size, out vec3 coord, out float edge) {

  // offset along the normal by a texel, so that a lit surface clears its own depth
  const float texel = directionalLights[index].texels[c / 4][c % 4];
  const vec4 clip = directionalLights[index].shadows[c] * vec4(position + normal * texel, 1.0);

  coord = vec3(clip.x * 0.5 + 0.5, 0.5 - clip.y * 0.5, clip.z);
  edge = min(min(coord.x, coord.y), min(1.0 - coord.x, 1.0 - coord.y)) - size.x * 2.0;

  return edge >= 0.0;
}

/**
 * @brief Samples one of the light's cascades with a 3x3 PCF kernel.
 * @return The fraction of the fragment that the light reaches.
 */
float sampleDirectionalCascade(in int index, in int c, in vec3 coord, in vec2 size) {

  const float layer = float(directionalLights[index].layer + c);

  float lit = 0.0;
  for (int x = -1; x <= 1; x++) {
    for (int y = -1; y <= 1; y++) {
      lit += texture(textureDirectionalShadows, vec4(coord.xy + vec2(x, y) * size, layer, coord.z));
    }
  }

  return lit / 9.0;
}

/**
 * @brief Samples one of the light's cascades, and where it is the last, and spans only a part of the
 * world, fades its shadows out across its outer band, so that they end on no line across the land.
 * @param edge How far in the fragment lies from the nearest edge of the cascade's square.
 * @return The fraction of the fragment that the light reaches.
 */
float sampleDirectionalCascadeFaded(in int index, in int c, in vec3 coord, in float edge, in vec2 size) {

  float lit = sampleDirectionalCascade(index, c, coord, size);

  const float fade = directionalLights[index].fade;
  if (c + 1 == directionalLights[index].cascades && fade > 0.0) {
    lit = mix(1.0, lit, clamp(edge / fade, 0.0, 1.0));
  }

  return lit;
}

/**
 * @brief Samples a directional light's shadow maps, in the first, and so the sharpest, of its
 * cascades that holds the fragment, faded into the next across the outer edge of its square.
 * @details The light is read where it lies in the uniforms, by its index, and never copied: a copy
 * of its eight cascades' matrices, indexed by a cascade that the loop finds as it runs, is kept in
 * memory rather than registers, for every fragment, and cost the frame four times over.
 * @param normal The surface's normal, by which it is held clear of its own depth.
 * @return The fraction of the fragment that the light reaches.
 */
float sampleDirectionalShadow(in int index, in vec3 position, in vec3 normal) {

  const int cascades = directionalLights[index].cascades;
  if (cascades == 0) {
    return 1.0;
  }

  const vec2 size = 1.0 / vec2(textureSize(textureDirectionalShadows, 0).xy);

  for (int c = 0; c < cascades; c++) {

    vec3 coord;
    float edge;
    if (!directionalShadowCascade(index, c, position, normal, size, coord, edge)) {
      continue;
    }

    float lit = sampleDirectionalCascadeFaded(index, c, coord, edge, size);

    const float blend = edge / DIRECTIONAL_SHADOW_BLEND;
    if (blend < 1.0 && c + 1 < cascades) {

      // into the next, or, beyond the part of the world that the last spans, into no shadow at all
      vec3 next;
      float nextEdge;
      if (directionalShadowCascade(index, c + 1, position, normal, size, next, nextEdge)) {
        lit = mix(sampleDirectionalCascadeFaded(index, c + 1, next, nextEdge, size), lit, blend);
      } else if (directionalLights[index].fade > 0.0) {
        lit = mix(1.0, lit, blend);
      }
    }

    return lit;
  }

  return 1.0;
}

/**
 * @brief Samples a directional light's shadow maps for a distant fragment: once, in the last of its cascades, which
 * alone spans the world.
 * @return The fraction of the fragment that the light reaches.
 */
float sampleDirectionalShadowDistant(in int index, in vec3 position, in vec3 normal) {

  const int c = directionalLights[index].cascades - 1;
  if (c < 0) {
    return 1.0;
  }

  const vec2 size = 1.0 / vec2(textureSize(textureDirectionalShadows, 0).xy);

  vec3 coord;
  float edge;
  if (!directionalShadowCascade(index, c, position, normal, size, coord, edge)) {
    return 1.0;
  }

  const float lit = texture(textureDirectionalShadows, vec4(coord.xy, float(directionalLights[index].layer + c), coord.z));

  const float fade = directionalLights[index].fade;
  return fade > 0.0 ? mix(1.0, lit, clamp(edge / fade, 0.0, 1.0)) : lit;
}
#endif

/**
 * @brief Tests whether dynamic light j is enabled in the per-draw bitmask.
 */
bool dynamicLightActive(in uvec4 mask[MAX_DYNAMIC_LIGHTS / 128], in int j) {
  return (mask[j >> 7][(j >> 5) & 3] & (1u << (j & 31))) != 0u;
}

/**
 * @brief Declares the clustered static BSP light buffer.
 * @remarks A program opts in by defining BINDING_STORAGE_BSP_LIGHTS before
 * including this file.
 */
layout (std430, set = SAMPLER_SET, binding = BINDING_STORAGE_BSP_LIGHTS) readonly buffer bspLightsBlock {
  int numBspLights;
  Light bspLights[];
};

/**
 * @brief Declares the per-draw dynamic light buffer.
 * @remarks A program opts in by defining BINDING_STORAGE_DYNAMIC_LIGHTS before
 * including this file.
 */
layout (std430, set = SAMPLER_SET, binding = BINDING_STORAGE_DYNAMIC_LIGHTS) readonly buffer dynamicLightsBlock {
  int numDynamicLights;
  Light dynamicLights[];
};
