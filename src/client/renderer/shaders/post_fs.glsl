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
 * Self-contained post program: the HDR scene color and the bloom texture at
 * fragment sampler slots 0, 1 (set 2), and the per-pass locals at fragment
 * uniform slot 0 (set 3).
 */

layout (set = 2, binding = 0) uniform sampler2D textureColorAttachment;
layout (set = 2, binding = 1) uniform sampler2D textureBloomAttachment;

layout (location = 0) in vertexData {
  vec2 texcoord;
} vertex;

layout (location = 0) out vec4 outColor;

#include "gamma.glsl"

/**
 * @brief Per-pass locals.
 */
layout (std140, set = 3, binding = 0) uniform localsBlock {
  int postStage;
  float bloom;
  float bloomThreshold;
  int tonemap;
  float exposure;
};

/**
 * @brief Post-processing stage selector, mirroring the RenderPostStage C enum.
 */
const int R_POST_BLOOM_EXTRACT = 0;
const int R_POST_BLOOM_BLUR_X  = 1;
const int R_POST_BLOOM_BLUR_Y  = 2;
const int R_POST_TONEMAP       = 3;
const int R_POST_BLOOM_DOWNSAMPLE = 4;

/**
 * @brief Tone mapping operator selector, mirroring the RenderTonemap C enum.
 */
const int R_TONEMAP_NONE    = 0;
const int R_TONEMAP_ACES    = 1;
const int R_TONEMAP_AGX     = 2;
const int R_TONEMAP_NEUTRAL = 3;

/**
 * @return The scene's color at a texture coordinate, exposed. The exposure is in stops of linear light, and the
 * scene is drawn gamma-encoded, as the display takes it.
 */
vec3 exposedColorAt(in vec2 texcoord) {
  return texture(textureColorAttachment, texcoord).rgb * exp2(exposure / GAMMA);
}

/**
 * @return The scene's color at this fragment, exposed.
 */
vec3 exposedColor(void) {
  return exposedColorAt(vertex.texcoord);
}

/**
 * @brief Extracts bright HDR regions for the bloom passes: what is past the threshold once it is exposed,
 * so that a threshold of 1 is the display's white, whatever the exposure.
 */
void bloomExtract(void) {

  // the four pixels of the scene that this one of half its size covers, each past the threshold on its own, and then averaged: a single pixel
  // of a glint or a tracer would otherwise flicker in and out of the sample that is taken of it as it moves
  const vec2 texel = 0.5 / textureSize(textureColorAttachment, 0);

  vec3 sum = max(exposedColorAt(vertex.texcoord + vec2(-texel.x, -texel.y)) - bloomThreshold, 0.0);
  sum += max(exposedColorAt(vertex.texcoord + vec2( texel.x, -texel.y)) - bloomThreshold, 0.0);
  sum += max(exposedColorAt(vertex.texcoord + vec2(-texel.x,  texel.y)) - bloomThreshold, 0.0);
  sum += max(exposedColorAt(vertex.texcoord + vec2( texel.x,  texel.y)) - bloomThreshold, 0.0);

  outColor = vec4(sum * 0.25, 1.0);
}

/**
 * @brief Halves the bloom's image again, from four taps that each average four pixels, so that the pixels it covers overlap those of its neighbors and
 * a bright point does not flicker as it crosses them.
 */
void bloomDownsample(void) {

  const vec2 texel = 1.0 / textureSize(textureBloomAttachment, 0);

  outColor = vec4((texture(textureBloomAttachment, vertex.texcoord + vec2(-texel.x, -texel.y)).rgb +
                   texture(textureBloomAttachment, vertex.texcoord + vec2( texel.x, -texel.y)).rgb +
                   texture(textureBloomAttachment, vertex.texcoord + vec2(-texel.x,  texel.y)).rgb +
                   texture(textureBloomAttachment, vertex.texcoord + vec2( texel.x,  texel.y)).rgb) * 0.25, 1.0);
}

/**
 * @brief Applies one axis of the separable bloom blur.
 */
void bloomBlur(void) {

  const float offsets[3] = float[](0.0, 1.3846153846, 3.2307692308);
  const float weights[3] = float[](0.2270270270, 0.3162162162, 0.0702702703);

  vec2 texel = 1.0 / textureSize(textureBloomAttachment, 0);

  outColor = texture(textureBloomAttachment, vertex.texcoord) * weights[0];

  if (postStage == R_POST_BLOOM_BLUR_X) {
    for (int i = 1; i < 3; i++) {
      outColor += texture(textureBloomAttachment, vertex.texcoord + vec2(texel.x * offsets[i], 0.0)) * weights[i];
      outColor += texture(textureBloomAttachment, vertex.texcoord - vec2(texel.x * offsets[i], 0.0)) * weights[i];
    }
  } else {
    for (int i = 1; i < 3; i++) {
      outColor += texture(textureBloomAttachment, vertex.texcoord + vec2(0.0, texel.y * offsets[i])) * weights[i];
      outColor += texture(textureBloomAttachment, vertex.texcoord - vec2(0.0, texel.y * offsets[i])) * weights[i];
    }
  }

  outColor.a = 1.0;
}

/**
 * @brief Krzysztof Narkowicz's fit of the ACES filmic curve, from linear light to linear light.
 */
vec3 tonemapAces(vec3 x) {
  return clamp((x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14), 0.0, 1.0);
}

/**
 * @brief Troy Sobotka's AgX, in Benjamin Wrensch's polynomial fit of its default contrast, from linear light to
 * display-encoded colour.
 */
vec3 tonemapAgx(vec3 x) {

  const mat3 inset = mat3(
    0.842479062253094, 0.0423282422610123, 0.0423756549057051,
    0.0784335999999992, 0.878468636469772, 0.0784336,
    0.0792237451477643, 0.0791661274605434, 0.879142973793104);

  const mat3 outset = mat3(
    1.19687900512017, -0.0528968517574562, -0.0529716355144438,
    -0.0980208811401368, 1.15190312990417, -0.0980434501171241,
    -0.0990297440797205, -0.0989611768448433, 1.15107367264116);

  const float minEv = -12.47393;
  const float maxEv = 4.026069;

  x = inset * x;
  x = clamp(log2(max(x, vec3(1e-10))), minEv, maxEv);
  x = (x - minEv) / (maxEv - minEv);

  const vec3 x2 = x * x;
  const vec3 x4 = x2 * x2;
  x = 15.5 * x4 * x2 - 40.14 * x4 * x + 31.96 * x4 - 6.868 * x2 * x + 0.4298 * x2 + 0.1191 * x - 0.00232;

  return clamp(outset * x, 0.0, 1.0);
}

/**
 * @brief The Khronos PBR Neutral curve, from linear light to linear light: below its knee it changes nothing but
 * the darkest shades, and above it it rolls highlights off toward white, keeping their hue.
 */
vec3 tonemapNeutral(vec3 color) {

  const float startCompression = 0.8 - 0.04;
  const float desaturation = 0.15;

  const float x = min(color.r, min(color.g, color.b));
  const float offset = x < 0.08 ? x - 6.25 * x * x : 0.04;
  color -= offset;

  const float peak = max(color.r, max(color.g, color.b));
  if (peak < startCompression) {
    return color;
  }

  const float d = 1.0 - startCompression;
  const float newPeak = 1.0 - d * d / (peak + d - startCompression);
  color *= newPeak / peak;

  const float g = 1.0 - 1.0 / (desaturation * (peak - newPeak) + 1.0);
  return mix(color, vec3(newPeak), g);
}

/**
 * @brief Combines the scene's exposed color and its bloom, and maps it to the display by the operator that
 * `tonemap` selects, or with none, clamps it.
 */
void composite(void) {

  vec3 glow  = texture(textureBloomAttachment, vertex.texcoord).rgb;
  vec3 color = max(exposedColor() + glow * bloom, 0.0);

  if (tonemap == R_TONEMAP_NONE) {
    color = clamp(color, 0.0, 1.0);
  } else {
    // a tone mapping curve takes linear light
    color = toLinear(color);

    if (tonemap == R_TONEMAP_AGX) {
      color = tonemapAgx(color);
    } else {
      color = tonemap == R_TONEMAP_NEUTRAL ? tonemapNeutral(color) : tonemapAces(color);
      color = toGamma(clamp(color, 0.0, 1.0));
    }
  }

  outColor = vec4(color, 1.0);
}

/**
 * @brief Runs the selected post-processing stage.
 */
void main(void) {

  if (postStage == R_POST_BLOOM_EXTRACT) {
    bloomExtract();
  } else if (postStage == R_POST_BLOOM_DOWNSAMPLE) {
    bloomDownsample();
  } else if (postStage == R_POST_BLOOM_BLUR_X || postStage == R_POST_BLOOM_BLUR_Y) {
    bloomBlur();
  } else {
    composite();
  }
}
