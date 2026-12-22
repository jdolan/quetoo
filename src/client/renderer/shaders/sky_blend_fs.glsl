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
 * @file sky_blend_fs.glsl
 * @brief Blends the layers of a sky family, its day's, its golden hour's and its night's, into one
 * face of the sky's cubemap, each turned about the zenith by its own yaw.
 */

layout (set = 2, binding = 0) uniform samplerCube textureDay;
layout (set = 2, binding = 1) uniform samplerCube textureGolden;
layout (set = 2, binding = 2) uniform samplerCube textureNight;

layout (std140, set = 3, binding = 0) uniform blendBlock {

  /**
   * @brief The weight of each layer: the day's, the golden hour's and the night's.
   */
  vec4 weights;

  /**
   * @brief The yaw, in radians, by which each layer is turned about the zenith.
   */
  vec4 yaws;

  /**
   * @brief The face drawn (x), as the GPU orders them, +x, -x, +y, -y, +z and -z, and its size in
   * texels (y).
   */
  ivec4 face;
};

layout (location = 0) out vec4 outColor;

/**
 * @return The direction, in the cubemap's own space, of the face's point at st, from -1 to 1 across
 * it, rightward and downward, as the GPU addresses its faces.
 */
vec3 faceDirection(in int index, in vec2 st) {

  switch (index) {
    case 0:
      return vec3(1.0, -st.y, -st.x);
    case 1:
      return vec3(-1.0, -st.y, st.x);
    case 2:
      return vec3(st.x, 1.0, st.y);
    case 3:
      return vec3(st.x, -1.0, -st.y);
    case 4:
      return vec3(st.x, -st.y, 1.0);
    default:
      return vec3(-st.x, -st.y, -1.0);
  }
}

/**
 * @return The direction turned by the yaw about the zenith. The cubemap is addressed with x mirrored
 * (see skyProjection), so that turning its direction this way turns the sky the other, by the yaw as
 * an entity's angle turns, toward +y from +x.
 */
vec3 turn(in vec3 dir, in float yaw) {

  const float c = cos(yaw), s = sin(yaw);

  return vec3(c * dir.x - s * dir.y, s * dir.x + c * dir.y, dir.z);
}

/**
 * @brief Blends the layers at this texel of the face.
 */
void main(void) {

  const vec2 st = gl_FragCoord.xy / float(face.y) * 2.0 - 1.0;
  const vec3 dir = faceDirection(face.x, st);

  vec3 color = vec3(0.0);

  if (weights.x > 0.0) {
    color += weights.x * textureLod(textureDay, turn(dir, yaws.x), 0.0).rgb;
  }

  if (weights.y > 0.0) {
    color += weights.y * textureLod(textureGolden, turn(dir, yaws.y), 0.0).rgb;
  }

  if (weights.z > 0.0) {
    color += weights.z * textureLod(textureNight, turn(dir, yaws.z), 0.0).rgb;
  }

  outColor = vec4(color, 1.0);
}
