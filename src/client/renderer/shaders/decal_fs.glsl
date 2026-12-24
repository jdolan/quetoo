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

#include "uniforms.glsl"

/*
 * Decals are their own dense descriptor family: the decal atlas, the voxel
 * occlusion, the sky, the directional lights' shadows and the clouds' at samplers
 * 0 to 4, and the BSP lights, dynamic lights, voxel light-data and voxel light-index
 * storage buffers at the contiguous bindings 5 to 8. The light data is a
 * storage buffer of per-voxel (first_index, count) pairs rather than an
 * RG32I isampler3D because D3D12 cannot sample integer formats. No normal
 * maps -- decals take the ambient light of the surface they lie on, and the
 * sun's and the moon's as it does, shadows and all; and clustered voxel diffuse
 * plus a per-draw dynamic light tail, both unshadowed Lambert.
 *
 * The lifetime fade is applied to the vertex colour in decal_vs, which is where
 * the decal's instance is read.
 */
#define BINDING_SAMPLER_DIFFUSEMAP           0
#define BINDING_SAMPLER_VOXEL_OCCLUSION      1
#define BINDING_SAMPLER_SKY                  2
#define BINDING_SAMPLER_DIRECTIONAL_SHADOWS  3
#define BINDING_SAMPLER_CLOUD_SHADOWS        4

#define BINDING_STORAGE_BSP_LIGHTS           5
#define BINDING_STORAGE_DYNAMIC_LIGHTS       6
#define BINDING_STORAGE_VOXEL_LIGHT_DATA     7
#define BINDING_STORAGE_VOXEL_LIGHT_INDICES  8

layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_DIFFUSEMAP) uniform sampler2D textureDiffusemap;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_VOXEL_OCCLUSION) uniform sampler3D textureVoxelOcclusion;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SKY) uniform samplerCube textureSky;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_DIRECTIONAL_SHADOWS) uniform sampler2DArrayShadow textureDirectionalShadows;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_CLOUD_SHADOWS) uniform sampler2D textureCloudShadows;

#include "voxel.glsl"
#include "light_types.glsl"

/**
 * @brief Per-draw dynamic light mask.
 */
layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform decalLocalsBlock {
  uvec4 activeDynamicLights[MAX_DYNAMIC_LIGHTS / 128];
};

layout (location = 0) in vec3 inModelPosition;
layout (location = 1) in vec3 inModelNormal;
layout (location = 2) in vec2 inTexcoord;
layout (location = 3) in vec4 inColor;
layout (location = 4) in float inFog;
layout (location = 5) in float inHorizon;

layout (location = 0) out vec4 outColor;

/**
 * @brief Unshadowed Lambert diffuse contribution from a single light, linear.
 */
vec3 decalLight(in Light light, in vec3 normal) {

  const vec3 dir = light.origin.xyz - inModelPosition;
  const float dist = length(dir);
  const float radius = light.origin.w;

  const float atten = clamp(1.0 - dist / radius, 0.0, 1.0);
  if (atten <= 0.0) {
    return vec3(0.0);
  }

  const float lambert = max(0.0, dot(normal, dir / dist));

  return linearLightColor(light, atten) * lambert;
}

/**
 * @return The light of the directional lights, the sun and the moon, linear, as
 * `fragmentDirectionalLighting` in light.glsl gives it to the surface beneath.
 */
vec3 decalDirectionalLight(in vec3 normal) {

  vec3 light = vec3(0.0);

  for (int i = 0; i < numDirectionalLights; i++) {

    const float lambert = max(0.0, dot(directionalLights[i].direction.xyz, normal));
    if (lambert <= 0.0) {
      continue;
    }

    float shadow = 1.0;
    if (directionalLights[i].clouds > 0.0) {
      shadow = sampleCloudShadow(inModelPosition, directionalLights[i].clouds);
      if (shadow <= 0.0) {
        continue;
      }
    }

    shadow *= sampleDirectionalShadow(i, inModelPosition, normal);

    light += directionalLightColor(i) * lambert * shadow;
  }

  return light;
}

/**
 * @brief Shades decal fragments with ambient, directional, voxel and dynamic lighting.
 */
void main(void) {

  const vec4 diffuse = texture(textureDiffusemap, inTexcoord);

  const vec3 normal = normalize(inModelNormal);

  // as ambientLight gives the surface beneath
  vec3 light = hemisphereAmbient(textureLod(textureSky, normal, 6).rgb, normal.z, voxelUvw(inModelPosition));

  light += decalDirectionalLight(normal);

  const ivec2 data = voxelLightData(voxelXyz(inModelPosition));

  for (int i = 0; i < data.y; i++) {
    light += decalLight(bspLights[voxelLightIndex(data.x + i)], normal);
  }

  for (int j = 0; j < numDynamicLights; j++) {
    if (dynamicLightActive(activeDynamicLights, j)) {
      light += decalLight(dynamicLights[j], normal);
    }
  }

  // summed linear, and encoded again, by which the decal's gamma-encoded color is scaled
  outColor = diffuse * inColor;
  outColor.rgb *= toGamma(light);
  outColor.rgb = mix(outColor.rgb, fogColor.rgb, inFog);

  // near the world's edge, the surface beneath fades into the sky, and the decal with it
  outColor.a *= 1.0 - inHorizon;
}
