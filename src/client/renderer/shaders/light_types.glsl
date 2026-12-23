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
 * before including this file, and BINDING_SAMPLER_CLOUD_SHADOWS, with its sampler, for the clouds' shadows.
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
 * @brief Returns a light color scaled by intensity, modulate, and saturation.
 */
vec3 lightColor(in Light l) {
  vec3 color = l.color.rgb * l.color.a * modulate;
  float luma = dot(color, vec3(0.2126, 0.7152, 0.0722));
  return mix(vec3(luma), color, saturation);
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
  return toLinear(lightColor(l) * atten);
}

/**
 * @return A directional light's color, modulated and saturated as every other light is, linear.
 */
vec3 directionalLightColor(in int i) {
  vec3 color = directionalLights[i].color.rgb * directionalLights[i].color.a * modulate;
  color = mix(vec3(dot(color, vec3(0.2126, 0.7152, 0.0722))), color, saturation);
  return toLinear(color);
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
