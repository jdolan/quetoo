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

layout (location = 0) in vec3 inPosition;

#ifdef MESH
/**
 * @brief Compiled with -DMESH, it draws a mesh entity's depth, for the ambient occlusion's map: the two animation
 * frames at locations 0 and 5, as mesh_vs has them, and its locals, from which it needs the lerp and the model's
 * transform to the view.
 */
layout (location = 5) in vec3 inNextPosition;

layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform localsBlock {
  mat4 model;
  float lerp;
  float padding0, padding1, padding2;
  vec4 color;
  uvec4 activeDynamicLights[MAX_DYNAMIC_LIGHTS / 128];
  mat4 viewModel;
};

invariant gl_Position;

/**
 * @brief Transforms vertices of a mesh for the map.
 */
void main(void) {
  gl_Position = projection3D * viewModel * vec4(mix(inPosition, inNextPosition, lerp), 1.0);
}
#else

/**
 * @brief Per-draw model transform.
 */
layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform localsBlock {
  mat4 model;
};

invariant gl_Position;

/**
 * @brief Transforms vertices for the depth pre-pass.
 */
void main(void) {

  mat4 viewModel = view * model;

  gl_Position = projection3D * viewModel * vec4(inPosition, 1.0);
}
#endif
