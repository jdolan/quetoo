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

/**
 * @file sprite_vs.glsl
 * @brief Computes per-vertex lighting for billboard sprites and beams.
 */
#define BINDING_SAMPLER_VOXEL_OCCLUSION      0
#define BINDING_SAMPLER_SKY                  1
#define BINDING_SAMPLER_DIRECTIONAL_SHADOWS  2
#define BINDING_SAMPLER_CLOUD_SHADOWS        3

#define BINDING_STORAGE_BSP_LIGHTS           4
#define BINDING_STORAGE_DYNAMIC_LIGHTS       5
#define BINDING_STORAGE_VOXEL_LIGHT_DATA     6
#define BINDING_STORAGE_VOXEL_LIGHT_INDICES  7
#define BINDING_STORAGE_SPRITE_INSTANCES     8

#include "light_types.glsl"

layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_VOXEL_OCCLUSION) uniform sampler3D textureVoxelOcclusion;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SKY) uniform samplerCube textureSky;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_DIRECTIONAL_SHADOWS) uniform sampler2DArrayShadow textureDirectionalShadows;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_CLOUD_SHADOWS) uniform sampler2D textureCloudShadows;

layout (std430, set = SAMPLER_SET, binding = BINDING_STORAGE_VOXEL_LIGHT_DATA) readonly buffer voxelLightDataBlock {
  int voxelLightDataElements[];
};

layout (std430, set = SAMPLER_SET, binding = BINDING_STORAGE_VOXEL_LIGHT_INDICES) readonly buffer voxelLightIndicesBlock {
  int voxelLightIndices[];
};


/**
 * @brief Per-batch dynamic light mask for sprite draws.
 */
layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform spriteLocalsBlock {
  uvec4 activeDynamicLights[MAX_DYNAMIC_LIGHTS / 128];
};

/*
 * Sprites and beams reduce to the same quad, a center and two half axes, so both
 * arrive as one instance type. There is no vertex buffer: the four corners are
 * `center + (±a) + (±b)`, expanded here from gl_VertexIndex against the static
 * quad index buffer.
 */

/**
 * @brief One sprite or beam quad. Must match `RenderSpriteInstance`.
 */
struct SpriteInstance {
  vec4 center;
  vec4 a;
  vec4 b;
  vec4 texcoords;
  vec4 nextTexcoords;
  vec4 color;
};

layout (std430, set = SAMPLER_SET, binding = BINDING_STORAGE_SPRITE_INSTANCES) readonly buffer spriteInstancesBlock {
  SpriteInstance spriteInstances[];
};

/**
 * @brief The half axis signs and texture coordinate corners, by corner index.
 */
const vec2 SPRITE_SIGNS[4] = { vec2(1.0, -1.0), vec2(1.0, 1.0), vec2(-1.0, 1.0), vec2(-1.0, -1.0) };
const vec2 SPRITE_CORNERS[4] = { vec2(0.0, 0.0), vec2(1.0, 0.0), vec2(1.0, 1.0), vec2(0.0, 1.0) };

layout (location = 0) out vec2 outDiffusemap;
layout (location = 1) out vec2 outNextDiffusemap;
layout (location = 2) out vec4 outColor;
layout (location = 3) out float outLerp;
layout (location = 4) out float outLighting;
layout (location = 5) out vec3 outDiffuse;
layout (location = 6) out float outFog;
layout (location = 7) out float outSurface;

invariant gl_Position;

/**
 * @brief Resolves the integer voxel coordinate for a sprite vertex.
 */
ivec3 spriteVoxelXyz(in vec3 position) {
  const vec3 pos = position - voxels.mins.xyz;
  const ivec3 voxel = ivec3(floor(pos / BSP_VOXEL_SIZE));
  return clamp(voxel, ivec3(0), ivec3(voxels.size.xyz) - ivec3(1));
}

/**
 * @brief Computes distance-attenuated sprite lighting from one light, linear.
 */
vec3 spriteLight(in Light light, in vec3 position) {
  const float dist = distance(light.origin.xyz, position);
  const float atten = clamp(1.0 - dist / light.origin.w, 0.0, 1.0);
  return linearLightColor(light, atten);
}

/**
 * @return The ambient light at a sprite vertex, linear, from the sky, the ground and the voxels, as
 * `ambientLight` in light.glsl gives a mesh's: a sprite has no normal, so it takes half of the
 * sky's light and half of the ground's.
 */
vec3 spriteAmbient(in vec3 position) {

  const vec3 uvw = (position - voxels.mins.xyz) / (voxels.maxs.xyz - voxels.mins.xyz);
  const vec2 voxel = textureLod(textureVoxelOcclusion, uvw, 0.0).rg;

  const float occlusion = voxel.r;
  const float exposure = max(0.25, voxel.g);

  const vec3 sky = textureLod(textureSky, vec3(0.0, 0.0, 1.0), 6.0).rgb;
  return hemisphereAmbient(pow(vec3(2.0) + sky, vec3(2.0)) * ambient, 0.0, exposure * (1.0 - occlusion * ambientOcclusion));
}

/**
 * @return The fraction of a directional light that the clouds pass to a sprite vertex, as
 * `sampleCloudShadow` in light.glsl gives a mesh's.
 */
float spriteCloudShadow(in vec3 position, in float strength) {

  const vec2 plane = position.xy + cloudShadowProjection.xy * (cloudShadowProjection.z - position.z);
  const float lit = textureLod(textureCloudShadows, (plane - cloudShadowMap.xy) * cloudShadowMap.zw, 0.0).r;

  const float beneath = clamp(1.0 - (position.z - cloudShadowProjection.z) * cloudShadowProjection.w, 0.0, 1.0);

  return mix(1.0, lit, strength * beneath);
}

/**
 * @return The fraction of a directional light that reaches a sprite vertex, by one sample of the
 * first of its shadow cascades that holds the vertex, which is enough for light that is lerped
 * across a sprite, or all of it if none holds it. The light is read in place, as
 * `sampleDirectionalShadow` in light.glsl explains.
 */
float spriteDirectionalShadow(in int index, in vec3 position) {

  for (int c = 0; c < directionalLights[index].cascades; c++) {

    const vec4 clip = directionalLights[index].shadows[c] * vec4(position, 1.0);
    const vec3 coord = vec3(clip.x * 0.5 + 0.5, 0.5 - clip.y * 0.5, clip.z);

    if (any(lessThan(coord.xy, vec2(0.0))) || any(greaterThan(coord.xy, vec2(1.0)))) {
      continue;
    }

    const float layer = float(directionalLights[index].layer + c);
    return texture(textureDirectionalShadows, vec4(coord.xy, layer, coord.z));
  }

  return 1.0;
}

/**
 * @return The light that the directional lights, the sun and the moon, cast on a sprite vertex,
 * shadowed by the clouds and the world. A sprite has no normal: as with the other lights, it takes
 * all of it.
 */
vec3 spriteDirectionalLighting(in vec3 position) {

  vec3 diffuse = vec3(0.0);

  for (int i = 0; i < numDirectionalLights; i++) {

    float shadow = 1.0;

    if (directionalLights[i].clouds > 0.0) {
      shadow = spriteCloudShadow(position, directionalLights[i].clouds);
      if (shadow <= 0.0) {
        continue;
      }
    }

    shadow *= spriteDirectionalShadow(i, position);
    if (shadow <= 0.0) {
      continue;
    }

    diffuse += directionalLightColor(i) * shadow;
  }

  return diffuse;
}

/**
 * @brief Accumulates the ambient, directional, voxel and dynamic sprite lighting at a position.
 * @return The light, gamma-encoded, by which the sprite's color is multiplied.
 */
vec3 spriteLighting(in vec3 position) {

  vec3 diffuse = spriteAmbient(position) + spriteDirectionalLighting(position);

  const ivec3 voxel = spriteVoxelXyz(position);
  const int index = (voxel.z * int(voxels.size.y) + voxel.y) * int(voxels.size.x) + voxel.x;
  const ivec2 data = ivec2(voxelLightDataElements[index * 2 + 0], voxelLightDataElements[index * 2 + 1]);

  for (int i = 0; i < data.y; i++) {
    diffuse += spriteLight(bspLights[voxelLightIndices[data.x + i]], position);
  }

  for (int j = 0; j < numDynamicLights; j++) {
    if (dynamicLightActive(activeDynamicLights, j)) {
      diffuse += spriteLight(dynamicLights[j], position);
    }
  }

  // summed linear, and encoded again: the sprite's color is gamma-encoded, and a light that only
  // scales it scales it as much encoded as decoded, by the light encoded
  return lightToGamma(diffuse);
}

/**
 * @brief Passes sprite attributes through and evaluates per-vertex lighting.
 */
void main(void) {

  const uint corner = uint(gl_VertexIndex) & 3u;

  const SpriteInstance instance = spriteInstances[uint(gl_VertexIndex) >> 2];

  const vec2 signs = SPRITE_SIGNS[corner];
  const vec3 position = instance.center.xyz + instance.a.xyz * signs.x + instance.b.xyz * signs.y;

  outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, SPRITE_CORNERS[corner]);
  outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, SPRITE_CORNERS[corner]);
  outColor = instance.color;
  outLerp = instance.center.w;
  outLighting = instance.a.w;
  outSurface = instance.b.w;
  outDiffuse = spriteLighting(position);

  gl_Position = projection3D * view * vec4(position, 1.0);

  outFog = max(fogFactor(length((view * vec4(position, 1.0)).xyz), position), horizonFactor(position));
}
