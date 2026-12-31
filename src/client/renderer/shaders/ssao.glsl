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
 * @file The screen-space ambient occlusion that a lit surface takes, from the map that `ssao_fs` makes of the
 * last frame's depth. Included after uniforms.glsl by a fragment program that declares `textureSsao`.
 */

/**
 * @return The share of the ambient light that reaches the point of the world, from 1 to 0, or 1 where the map does
 * not hold it. The map is of the last frame, so the point is found where that frame drew it: by the last view and
 * projection, if it stood still, and if it did not, as the surfaces that ride with the view do not, where it is on
 * the screen now. The map's depth says which of the two is of this surface.
 * @param position The point, in world space.
 */
float ssaoFactor(in vec3 position) {

  if (ssao.x <= 0.0) {
    return 1.0;
  }

  const vec4 last = prevViewProjection * vec4(position, 1.0);

  if (last.w > 0.0) {
    const vec2 uv = vec2(last.x / last.w * 0.5 + 0.5, 0.5 - last.y / last.w * 0.5);
    if (all(greaterThanEqual(uv, vec2(0.0))) && all(lessThanEqual(uv, vec2(1.0)))) {
      const vec2 s = textureLod(textureSsao, uv, 0.0).rg;
      if (abs(s.g - last.w) < 0.03 * last.w + 0.05) {
        return s.r;
      }
    }
  }

  const float n = depthRange.x, f = depthRange.y;
  // the first-person weapon is drawn into the nearest tenth of the depth range (see ssao_fs)
  const float d = gl_FragCoord.z >= 0.9 ? (gl_FragCoord.z - 0.9) * 10.0 : gl_FragCoord.z;
  const float e = n * f / (d * (f - n) + n);

  const vec2 s = textureLod(textureSsao, gl_FragCoord.xy / vec2(viewport.zw), 0.0).rg;
  if (abs(s.g - e) < 0.03 * e + 0.05) {
    return s.r;
  }

  return 1.0;
}
