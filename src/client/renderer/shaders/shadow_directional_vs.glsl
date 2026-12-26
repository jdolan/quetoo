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
 * @file shadow_directional_vs.glsl
 * @brief Transforms shadow caster vertices into a directional light's orthographic shadow map.
 * @remarks Compiled with -DINSTANCED, it draws a placement of the caster for each instance of a
 * third vertex buffer (see instance.glsl), and collapses those beyond the entity's fade distance,
 * dissolving the shadows of those nearing it with them, by placement, as mesh_vs does.
 */

#include "uniforms.glsl"

#ifdef INSTANCED
#include "instance.glsl"
#endif

layout (location = 0) in vec3 inPosition;
layout (location = 1) in vec3 inNextPosition;
#ifdef ALPHA_TEST
layout (location = 2) in vec2 inDiffusemap;
#endif

/**
 * @brief Per-draw model transform, the transform from world space to the shadow map, and the share
 * of a dissolving map model's shadow discarded with it.
 */
layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform localsBlock {
#ifdef INSTANCED
  mat4 entityModel;
#else
  mat4 model;
#endif
  mat4 shadow;
  float lerp;
  float dissolve;
#ifdef INSTANCED
  vec4 fade;
  vec4 wind;
  vec4 gusts;
  InstanceWake wakes[MAX_INSTANCE_WAKES];
#endif
};

#ifdef ALPHA_TEST
layout (location = 0) out vec2 outDiffusemap;
#endif

layout (location = 1) flat out float outDissolve;

invariant gl_Position;

/**
 * @brief Outputs the caster's position in the shadow map, whose depth is linear.
 */
void main(void) {

#ifdef ALPHA_TEST
  outDiffusemap = inDiffusemap;
#endif

#ifdef INSTANCED
  outDissolve = instanceDissolve(fade, inInstanceOrigin.xyz);

  if (outDissolve >= 1.0) {
    gl_Position = vec4(2.0, 2.0, 2.0, 1.0);
    return;
  }

  const mat4 model = instanceMatrix() * entityModel;
#else
  outDissolve = dissolve;
#endif

#ifdef INSTANCED
  vec4 position = model * vec4(mix(inPosition, inNextPosition, lerp), 1.0);
  position.xyz += instanceSway(position.xyz, wind, gusts, wakes, fade.w);

  gl_Position = shadow * position;
#else
  gl_Position = shadow * model * vec4(mix(inPosition, inNextPosition, lerp), 1.0);
#endif
}
