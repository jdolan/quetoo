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
 * @file The screen-space ambient occlusion that a lit surface takes, from the map that `ssao_fs` makes of this
 * frame's depth. Included after uniforms.glsl by a fragment program that declares `textureSsao`.
 */

/**
 * @return The share of the ambient light that reaches the surface being drawn, from 1 to 0, or 1 where the map does
 * not hold it. The map is of this frame's own depth, at half its size: the four of its texels about the fragment are
 * taken, each as near to the fragment as it is by bilinear weight, and as likely to be of its surface as its depth is
 * near the fragment's, so that across an edge the side that the fragment is on is the one that counts, and where
 * none is near, the nearest is.
 */
float ssaoFactor() {

  if (ssao.x <= 0.0) {
    return 1.0;
  }

  const float n = depthRange.x, f = depthRange.y;
  // the first-person weapon is drawn into the nearest tenth of the depth range (see ssao_fs)
  const float d = gl_FragCoord.z >= 0.9 ? (gl_FragCoord.z - 0.9) * 10.0 : gl_FragCoord.z;
  const float e = n * f / (d * (f - n) + n);

  const ivec2 size = textureSize(textureSsao, 0);
  const vec2 p = gl_FragCoord.xy / vec2(viewport.zw) * vec2(size) - 0.5;
  const ivec2 base = ivec2(floor(p));
  const vec2 t = p - vec2(base);
  const float tolerance = 0.03 * e + 0.05;

  float sum = 0.0, weights = 0.0;
  for (int i = 0; i < 4; i++) {
    const ivec2 o = ivec2(i & 1, i >> 1);
    const vec2 s = texelFetch(textureSsao, clamp(base + o, ivec2(0), size - 1), 0).rg;
    const vec2 b = mix(vec2(1.0) - t, t, vec2(o));
    const float q = (s.g - e) / tolerance;
    const float w = (b.x * b.y + 0.001) / ((1.0 + q * q) * (1.0 + q * q));
    sum += s.r * w;
    weights += w;
  }

  return sum / weights;
}
