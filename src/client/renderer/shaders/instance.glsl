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

#ifndef _INSTANCE_GLSL_
#define _INSTANCE_GLSL_

/**
 * @file instance.glsl
 * @brief The per-instance attributes of an instanced mesh draw, and the transforms they drive.
 * @remarks Include this in a vertex shader compiled with `-DINSTANCED`, after `uniforms.glsl`. The
 * attributes are read from a third vertex buffer, at the instance rate, laid out as
 * `RenderInstanceData` in `r_instance.c`, and numbered after the mesh's two frames' (0 to 8).
 */

/**
 * @brief The instance's origin, and its scale.
 */
layout (location = 9) in vec4 inInstanceOrigin;

/**
 * @brief The instance's angles, in degrees: pitch, yaw and roll.
 */
layout (location = 10) in vec4 inInstanceAngles;

/**
 * @brief The instance's color, which the entity's multiplies.
 */
layout (location = 11) in vec4 inInstanceColor;

/**
 * @return The matrix that rotates a model by the angles, scales it and places it at the origin, as
 * `Mat4_FromRotationTranslationScale` does. Its general case holds for those it takes apart, where
 * a zero angle makes the rest of its terms vanish. The columns here are the rows there.
 */
mat4 instanceMatrix(vec3 angles, vec3 origin, float scale) {

  const vec3 a = angles * (6.28318530717958647692 / 360.0);

  const float sp = sin(a.x), cp = cos(a.x);
  const float sy = sin(a.y), cy = cos(a.y);
  const float sr = sin(a.z), cr = cos(a.z);

  return mat4(
    vec4((cp * cy) * scale, (cp * sy) * scale, (-sp) * scale, 0.0),
    vec4((sr * sp * cy - cr * sy) * scale, (sr * sp * sy + cr * cy) * scale, (sr * cp) * scale, 0.0),
    vec4((cr * sp * cy + sr * sy) * scale, (cr * sp * sy - sr * cy) * scale, (cr * cp) * scale, 0.0),
    vec4(origin, 1.0)
  );
}

/**
 * @return The matrix that places the model at the instance.
 */
mat4 instanceMatrix(void) {
  return instanceMatrix(inInstanceAngles.xyz, inInstanceOrigin.xyz, inInstanceOrigin.w);
}

/**
 * @return The share of the instance's pixels, from 0 to 1, that dissolve as it nears the distance
 * beyond which it is not drawn. A map's models dissolve over the last eighth of that distance, and
 * so do an instance's, by their own distance rather than their batch's.
 * @param fade The distance, and the width of the band in which the instance dissolves, or a
 * distance of 0 for an instance that does not dissolve. Its other components are for the shaders
 * that cull by the model's radius.
 */
float instanceDissolve(vec4 fade, vec3 origin) {

  if (fade.x <= 0.0) {
    return 0.0;
  }

  return clamp((distance(origin, viewOrigin()) - (fade.x - fade.y)) / fade.y, 0.0, 1.0);
}

#endif
