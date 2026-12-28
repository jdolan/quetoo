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
 * @file sky_far_vs.glsl
 * @brief Covers the view with one triangle at the far depth, for sky_fs to draw the sky wherever
 * nothing nearer is drawn: where the world is culled beyond its horizon, and nothing stands behind it.
 */

#include "uniforms.glsl"

layout (location = 0) out vec3 cubemapCoord;
layout (location = 1) out vec4 stageColor;

invariant gl_Position;

/**
 * @brief Places the triangle's vertex, and finds the line of sight through it.
 */
void main(void) {

  // a triangle twice the view's size, whose corner covers it
  const vec2 ndc = vec2(gl_VertexIndex == 1 ? 3.0 : -1.0, gl_VertexIndex == 2 ? 3.0 : -1.0);

  // a point on the line of sight through the vertex, from the eye without its translation, in
  // homogeneous coordinates. They are linear across the view, whatever the projection, a mirror's
  // oblique one included, so the direction that they scale is interpolated exactly, and sky_fs
  // normalizes it. The cubemap is addressed with x mirrored (see skyProjection)
  const vec4 point = inverse(projection3D * mat4(mat3(view))) * vec4(ndc, .5, 1.0);

  cubemapCoord = point.xyz * vec3(-1.0, 1.0, 1.0);
  stageColor = vec4(1.0);

  // the far depth, which the reversed depth range puts at 0
  gl_Position = vec4(ndc, 0.0, 1.0);
}
