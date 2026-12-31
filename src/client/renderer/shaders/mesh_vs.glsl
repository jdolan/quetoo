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
 * The mesh program: animated (two-frame lerp) geometry with full per-fragment
 * material lighting, sharing the BSP fragment stack (common/material/voxel/light).
 * The two animation frames are supplied as two vertex buffer bindings (the same
 * model buffer at two frame offsets): locations 0..4 are the old frame, 5..8 the
 * current frame; diffusemap (4) and the baked occlusion (12) do not animate.
 *
 * Compiled with -DINSTANCED, it draws one placement of the model per instance of a third vertex
 * buffer (see instance.glsl), at locations 9..11, in a single draw. A placement's matrix then
 * precedes the entity's, which is the model's own transform alone, and a placement beyond the
 * entity's fade distance is collapsed away; the dissolve toward it is passed to the fragment
 * stage, by placement, where an ordinary entity's is a uniform.
 *
 * An ordinary entity is given its transform to the view as well, which the CPU concatenates from
 * the model's offset from the eye (see R_ModelViewMatrix). Concatenated here, in float, view and
 * model each carry a translation as large as the eye is far from the world's origin, which all but
 * cancel, and leave the rounding of thousands of metres in what is a hand's breadth from the eye.
 */

#include "uniforms.glsl"

#define BINDING_UNIFORMS_MATERIAL           2
#define BINDING_STORAGE_NUM_ACTIVE_SAMPLERS 3

#include "common.glsl"
#include "material.glsl"
#include "voxel.glsl"

#ifdef INSTANCED
#include "instance.glsl"
#endif

layout (location = 0) in vec3 inPosition;
layout (location = 1) in vec3 inNormal;
layout (location = 2) in vec3 inTangent;
layout (location = 3) in vec3 inBitangent;
layout (location = 4) in vec2 inDiffusemap;

layout (location = 5) in vec3 inNextPosition;
layout (location = 6) in vec3 inNextNormal;
layout (location = 7) in vec3 inNextTangent;
layout (location = 8) in vec3 inNextBitangent;

layout (location = 12) in float inOcclusion;

/**
 * @brief Declares the per-entity mesh locals block.
 * @remarks Uses scalar padding to stay std140-compatible with RenderMeshEntityLocals, and with
 * RenderMeshInstancedLocals when INSTANCED.
 */
layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform localsBlock {
#ifdef INSTANCED
  mat4 entityModel;
#else
  mat4 model;
#endif
  float lerp;
  float padding0, padding1, padding2;
  vec4 color;
  uvec4 activeDynamicLights[MAX_DYNAMIC_LIGHTS / 128];
#ifdef INSTANCED
  vec4 fade;
  vec4 wind;
  vec4 gusts;
  InstanceWake wakes[MAX_INSTANCE_WAKES];
  vec4 lod;
#else
  mat4 viewModel;
#endif
};

#include "light.glsl"

layout (location = 0) out CommonVertex vertex;

#ifdef INSTANCED
layout (location = 12) flat out float outDissolve;
#endif

layout (location = 13) out float outOcclusion;

invariant gl_Position;

/**
 * @brief Lerps the two animation frames and emits the shared CommonVertex.
 */
void main(void) {

#ifdef INSTANCED
  outDissolve = instanceDissolve(fade, lod, inInstanceOrigin.xyz);

  if (outDissolve >= 1.0 || outDissolve <= -1.0) {
    gl_Position = vec4(2.0, 2.0, 2.0, 1.0);
    return;
  }

  const mat4 model = instanceMatrix() * entityModel;
  const mat4 viewModel = view * model;
#endif

  vec4 position = vec4(mix(inPosition, inNextPosition, lerp), 1.0);
  vec4 normal = vec4(mix(inNormal, inNextNormal, lerp), 0.0);
  vec4 tangent = vec4(mix(inTangent, inNextTangent, lerp), 0.0);
  vec4 bitangent = vec4(mix(inBitangent, inNextBitangent, lerp), 0.0);

  stageTransform(position.xyz, normal.xyz, tangent.xyz, bitangent.xyz);

#ifdef INSTANCED
  // in the model's own space, so that all that follows takes it with the rest
  const vec3 sway = instanceSway(vec3(model * position), wind, gusts, wakes, fade.w);
  position.xyz += (transpose(mat3(model)) * sway) / dot(model[0].xyz, model[0].xyz);
#endif

  vertex.modelPosition = vec3(model * position);
  vertex.modelNormal = normalize(vec3(model * normal));
  vertex.position = vec3(viewModel * position);
  vertex.normal = normalize(vec3(viewModel * normal));
  vertex.tangent = normalize(vec3(viewModel * tangent));
  vertex.bitangent = normalize(vec3(viewModel * bitangent));
  vertex.diffusemap = inDiffusemap;
  outOcclusion = inOcclusion;
  vertex.voxel = voxelUvw(vec3(model * position));
#ifdef INSTANCED
  vertex.color = color * inInstanceColor;
#else
  vertex.color = color;
#endif
  vertex.color.a *= surfaceAlpha(material.surface);

  stageVertex(inPosition, position.xyz, normal.xyz, viewModel, vertex);

  vertexLighting(vertex);

  gl_Position = projection3D * viewModel * position;
}
