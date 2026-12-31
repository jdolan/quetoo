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
 * The screen-space ambient occlusion: from the last frame's depth, which every lit surface writes
 * (`gl_FragCoord.z` of the main pass, resolved), a map at half the scene's size of how much of the
 * hemisphere over each point the near geometry covers, and then two passes that blur it along each
 * axis without crossing an edge of depth. The map holds the occlusion in red, and the point's
 * distance from the eye in green, by which a lit surface finds that the map is of it.
 *
 * Self-contained, as post_fs is: the input at fragment sampler slot 0 (set 2), and the pass's
 * locals at fragment uniform slot 0 (set 3).
 */

layout (set = 2, binding = 0) uniform sampler2D textureInput;

layout (location = 0) in vertexData {
  vec2 texcoord;
} vertex;

layout (location = 0) out vec4 outColor;

/**
 * @brief Per-pass locals, mirroring the RenderSsaoLocals C struct.
 */
layout (std140, set = 3, binding = 0) uniform localsBlock {
  vec4 pass;        // the pass, the strength, the radius, and the distance beyond which it fades out
  vec4 projection;  // the projection's first two diagonal terms, and the near and far distances
  vec4 size;        // the target's size in texels, and the reciprocal of it
};

const int PASS_OCCLUDE = 0;
const int PASS_BLUR_X  = 1;
const int PASS_BLUR_Y  = 2;

#define TAPS 8

/**
 * @return The depth of the reversed projection that a depth written to the target is of. The first-person weapon is
 * drawn into the nearest tenth of the range (1 to 0.9), so that it is never cut by the world, and is spread
 * back over the whole of it here: what is nearer than that to the eye, in the world, is not seen.
 */
float weaponDepth(in float d) {
  return d >= 0.9 ? (d - 0.9) * 10.0 : d;
}

/**
 * @return The distance along the view axis of the surface that depth `d` of the reversed projection is
 * of, or the far distance where nothing was drawn.
 */
float eyeDepth(in float d) {
  const float n = projection.z, f = projection.w;
  return n * f / (weaponDepth(d) * (f - n) + n);
}

/**
 * @return The point in view space, x right, y up, z forward, of the surface of eye depth `e` at `uv`.
 */
vec3 viewPosition(in vec2 uv, in float e) {
  const vec2 ndc = vec2(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0);
  return vec3(ndc.x * e / projection.x, ndc.y * e / projection.y, e);
}

/**
 * @return The depth that the last frame holds at `uv`, from the full-size texel that it falls in. The map is of
 * half the size, so that the centre of one of its texels is the corner of four of the depth's: a filtered or
 * rounded fetch there takes now one of them and now another, by the rounding alone, which is rows.
 */
float sampleRaw(in vec2 uv) {
  const ivec2 s = textureSize(textureInput, 0);
  return texelFetch(textureInput, clamp(ivec2(uv * vec2(s)), ivec2(0), s - 1), 0).r;
}

/**
 * @return The eye depth of the last frame at `uv`.
 */
float sampleEye(in vec2 uv) {
  return eyeDepth(sampleRaw(uv));
}

/**
 * @return The point in view space of what the last frame holds at `uv`, placed at the centre of the texel that it
 * was read from.
 */
vec3 samplePosition(in vec2 uv) {
  const vec2 s = vec2(textureSize(textureInput, 0));
  return viewPosition((floor(uv * s) + 0.5) / s, sampleEye(uv));
}

/**
 * @return A pseudo-random number from 0 to 1 for the pixel, as an interleaved gradient noise, which a
 * blur of four by four takes out.
 */
float noise(in vec2 pixel) {
  // a 4 by 4 ordered pattern, which a blur of exactly four texels each way takes out
  const ivec2 c = ivec2(pixel) & 3;
  const int bayer[16] = int[16](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
  return (float(bayer[c.y * 4 + c.x]) + 0.5) / 16.0;
}

/**
 * @return The occlusion at `uv`, and the distance of its point from the eye.
 */
vec2 occlude(in vec2 uv) {

  // a weapon in the hand fills the near view, and the detail to bring out in it is small
  const bool weapon = sampleRaw(uv) >= 0.9;
  const float radius = weapon ? pass.z * 0.125 : pass.z;
  const float e0 = sampleEye(uv);

  // nothing was drawn here, or it is too far for the occlusion to show
  if (e0 >= pass.w) {
    return vec2(1.0, min(e0, 60000.0));
  }

  const vec3 p = samplePosition(uv);

  // the surface's normal, from the neighbor on each axis that is nearer in depth: across an edge, it is
  // that of the surface and not of the gap
  const vec2 t = size.zw;
  const float el = sampleEye(uv - vec2(t.x, 0.0)), er = sampleEye(uv + vec2(t.x, 0.0));
  const float eu = sampleEye(uv - vec2(0.0, t.y)), ed = sampleEye(uv + vec2(0.0, t.y));

  const vec3 dx = abs(el - e0) < abs(er - e0) ? p - samplePosition(uv - vec2(t.x, 0.0)) : samplePosition(uv + vec2(t.x, 0.0)) - p;
  const vec3 dy = abs(eu - e0) < abs(ed - e0) ? p - samplePosition(uv - vec2(0.0, t.y)) : samplePosition(uv + vec2(0.0, t.y)) - p;

  // dx runs right and dy down the screen, in a view that looks along +z: this faces the eye
  vec3 normal = cross(dx, dy);
  if (dot(normal, normal) < 1.0e-12) {
    return vec2(1.0, min(e0, 60000.0));
  }
  normal = normalize(normal);

  // the radius on the screen, in half the height of the view, kept to a few texels and not many
  const vec2 reach = clamp(radius * projection.xy / e0 * 0.5, 2.0 * t, 48.0 * t);

  const float angle = noise(gl_FragCoord.xy) * 6.2831853;

  float sum = 0.0;
  for (int i = 0; i < TAPS; i++) {

    // a spiral of the disk, each tap at its own distance and turn
    const float a = angle + float(i) * 2.399963;
    const float r = sqrt((float(i) + 0.5) / float(TAPS));
    const vec2 st = uv + vec2(cos(a), sin(a)) * r * reach;

    const float es = sampleEye(st);
    if (es >= pass.w * 2.0) {
      continue;
    }

    const vec3 v = samplePosition(st) - p;
    const float len2 = dot(v, v);

    // what stands in the hemisphere above the surface, near enough to cover it, and not so far off that
    // it is another surface altogether: the depth of a silhouette is the mean of what is on both sides
    const float range = 1.0 - smoothstep(radius, 2.0 * radius, sqrt(len2));
    // and above it by an angle, so that a surface's own curve is not an occluder of it
    const float height = dot(normal, v) - 0.1 * sqrt(len2);
    sum += max(height - 0.05 * radius, 0.0) / (len2 + 0.01 * radius * radius) * radius * range;
  }

  const float occlusion = clamp(sum * 2.0 / float(TAPS), 0.0, 1.0);

  // faded out with distance, where it is small, and is not worth its taps
  const float fade = 1.0 - smoothstep(0.5 * pass.w, pass.w, e0);

  return vec2(max(1.0 - pass.y * occlusion * fade, 0.0), min(e0, 60000.0));
}

/**
 * @return The map blurred along `axis`, over the points that are of the surface of this one.
 */
vec2 blur(in vec2 uv, in vec2 axis) {

  const vec2 center = textureLod(textureInput, uv, 0.0).rg;

  // the four texels from two before to one after, which are every phase of the pattern once; the tolerance of
  // depth grows with the distance, as a surface seen at a grazing angle runs away
  float sum = center.r, weights = 1.0;
  for (int i = -2; i <= 1; i++) {
    if (i == 0) {
      continue;
    }
    const vec2 tap = textureLod(textureInput, uv + axis * float(i), 0.0).rg;
    // a tap within the tolerance counts in full, and one within twice it in part: a hard step of depth, as at
    // the foot of a strut, leaves no taps of its own surface to take the pattern out
    const float tolerance = float(abs(i)) * (0.03 * center.g + 0.25 * pass.z);
    const float w = 1.0 - smoothstep(tolerance, 2.0 * tolerance, abs(tap.g - center.g));
    sum += tap.r * w;
    weights += w;
  }

  return vec2(sum / weights, center.g);
}

/**
 * @brief Makes the occlusion, or blurs it.
 */
void main(void) {

  const int stage = int(pass.x + 0.5);

  if (stage == PASS_OCCLUDE) {
    outColor = vec4(occlude(vertex.texcoord), 0.0, 1.0);
  } else if (stage == PASS_BLUR_X) {
    outColor = vec4(blur(vertex.texcoord, vec2(size.z, 0.0)), 0.0, 1.0);
  } else {
    outColor = vec4(blur(vertex.texcoord, vec2(0.0, size.w)), 0.0, 1.0);
  }
}
