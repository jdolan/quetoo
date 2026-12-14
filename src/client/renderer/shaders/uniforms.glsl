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

#ifndef _UNIFORMS_GLSL_
#define _UNIFORMS_GLSL_

/**
 * @file uniforms.glsl
 * @brief Declares shared descriptor bindings and renderer uniform blocks.
 * @remarks Define VERTEX_SHADER or FRAGMENT_SHADER before including this file.
 */
#if defined(VERTEX_SHADER)
  #define SAMPLER_SET 0
  #define UNIFORM_SET 1
#elif defined(FRAGMENT_SHADER)
  #define SAMPLER_SET 2
  #define UNIFORM_SET 3
#else
  #error "Define VERTEX_SHADER or FRAGMENT_SHADER when compiling shaders."
#endif

#define BINDING_UNIFORMS 0
#define BINDING_LOCALS   1

#define VIEW_UNKNOWN        0
#define VIEW_MAIN           1
#define VIEW_PLAYER_MODEL   2
#define VIEW_SUBVIEW        3

#define BSP_VOXEL_SIZE      32.0

#define MAX_BSP_LIGHTS 512
#define MAX_DYNAMIC_LIGHTS 512
#define MAX_LIGHTS (MAX_BSP_LIGHTS + MAX_DYNAMIC_LIGHTS)
#define MAX_DIRECTIONAL_LIGHTS 2
#define DIRECTIONAL_SHADOW_CASCADES 4

#define CONTENTS_NONE       0x0
#define CONTENTS_SOLID      0x1
#define CONTENTS_WINDOW     0x2
#define CONTENTS_DECORATION 0x4
#define CONTENTS_LAVA       0x8
#define CONTENTS_SLIME      0x10
#define CONTENTS_WATER      0x20
#define CONTENTS_MIST       0x40

#define CONTENTS_MASK_SOLID  (CONTENTS_SOLID | CONTENTS_WINDOW)
#define CONTENTS_MASK_LIQUID (CONTENTS_WATER | CONTENTS_LAVA | CONTENTS_SLIME)

/**
 * @brief Voxel grid bounds and dimensions.
 */
struct Voxels {
  /**
   * @brief World-space voxel minimums.
   */
  vec4 mins;

  /**
   * @brief World-space voxel maximums.
   */
  vec4 maxs;

  /**
   * @brief View origin in voxel space.
   */
  vec4 viewCoordinate;

  /**
   * @brief Voxel grid size.
   */
  vec4 size;
};

/**
 * @brief A directional light, such as the sun. Mirrors the C RenderDirectionalLightUniform.
 */
struct DirectionalLight {
  /**
   * @brief The direction toward the light.
   */
  vec4 direction;

  /**
   * @brief The light color (xyz) and intensity (w).
   */
  vec4 color;

  /**
   * @brief The world size of a shadow map texel in each cascade, or 0 if the light casts no
   * shadows.
   */
  vec4 texels;

  /**
   * @brief The transforms from world space to each cascade's shadow map.
   */
  mat4 shadows[DIRECTIONAL_SHADOW_CASCADES];
};

/**
 * @brief Per-frame renderer uniforms shared by all shaders.
 */
layout (std140, set = UNIFORM_SET, binding = BINDING_UNIFORMS) uniform uniformsBlock {
  /**
   * @brief Viewport rectangle in device pixels.
   */
  ivec4 viewport;

  /**
   * @brief 3D projection matrix.
   */
  mat4 projection3D;

  /**
   * @brief View matrix.
   */
  mat4 view;

  /**
   * @brief Sky projection matrix.
   */
  mat4 skyProjection;

  /**
   * @brief Light projection matrix.
   */
  mat4 lightProjection;

  /**
   * @brief Voxel grid parameters.
   */
  Voxels voxels;

  /**
   * @brief The fog's color, its alpha 1 when there is fog, and 0 when there is none.
   */
  vec4 fogColor;

  /**
   * @brief The distances at which the fog begins and hides everything, the sine of the
   * elevation to which it hazes the sky, and the distance over which the world's edges fade.
   */
  vec4 fogParams;

  /**
   * @brief The world's horizontal bounds (mins.xy, maxs.xy), which the edge fog fades toward.
   */
  vec4 fogBounds;

  /**
   * @brief View depth range in world units.
   */
  vec2 depthRange;

  /**
   * @brief Active view identifier.
   */
  int viewType;

  /**
   * @brief Renderer time in milliseconds.
   */
  int ticks;

  /**
   * @brief Ambient lighting modulation, per channel.
   */
  vec3 ambient;

  /**
   * @brief Modulation scalar.
   */
  float modulate;

  /**
   * @brief Saturation scalar.
   */
  float saturation;

  /**
   * @brief Caustics scalar.
   */
  float caustics;

  /**
   * @brief Ambient occlusion scalar.
   */
  float ambientOcclusion;

  /**
   * @brief Vertex-lighting distance threshold.
   */
  float lightingDistance;

  /**
   * @brief Maximum adaptive PCF tap count.
   */
  int shadowSamples;

  /**
   * @brief Non-zero when parallax self-shadows are enabled.
   */
  int parallaxShadow;

  /**
   * @brief Parallax raymarch sampling density and maximum scalars.
   */
  float parallaxSamples;
  float parallaxShadowSamples;

  /**
   * @brief Parallax binary-refinement step count.
   */
  int parallaxRefineSteps;

  /**
   * @brief Editor debug flags.
   */
  int editor;

  /**
   * @brief Developer debug flags.
   */
  int developer;

  /**
   * @brief Non-zero when world geometry is drawn as wireframe, in white, with no sampling.
   */
  int wireframe;

  /**
   * @brief Voxel light heatmap mode: 0 is off, 1 flat shades, and 2 tints the diffuse color.
   */
  int drawVoxels;

  /**
   * @brief The count of directional lights.
   */
  int numDirectionalLights;

  /**
   * @brief The directional lights.
   */
  DirectionalLight directionalLights[MAX_DIRECTIONAL_LIGHTS];
};

#define EDGE_FOG_SAMPLES 16

/**
 * @return How much of the edge fog lies between the eye and a point, from 0 to 1. The fog thickens
 * across a band, fog_edge wide, inside the world's horizontal bounds, and gathers along the line
 * of sight through it, measured across the ground, so that what is near the eye stays clear
 * wherever it is, as does the ground below it, while the world's edge is hidden from anywhere.
 * Crossing the whole band leaves 5% of what lies beyond it.
 * @param position The point, in world space.
 */
float edgeFogFactor(in vec3 position) {

  const vec2 eye = -(transpose(mat3(view)) * view[3].xyz).xy;

  float density = 0.0;
  for (int i = 0; i < EDGE_FOG_SAMPLES; i++) {
    const vec2 p = mix(eye, position.xy, (float(i) + 0.5) / float(EDGE_FOG_SAMPLES));
    const vec2 inside = min(p - fogBounds.xy, fogBounds.zw - p);
    density += 1.0 - smoothstep(0.0, fogParams.w, min(inside.x, inside.y));
  }

  // the density averages one half across the band, so that crossing it is an optical depth of 3
  const float depth = 6.0 * density / float(EDGE_FOG_SAMPLES) * distance(eye, position.xy) / fogParams.w;

  return 1.0 - exp(-depth);
}

/**
 * @return How much of the fog lies between the eye and a point at the distance, from 0 to 1: the
 * greater of the distance fog, and the edge fog, so that the land meets the hazed sky at the
 * world's horizontal bounds.
 * @param dist The distance from the eye to the point.
 * @param position The point, in world space.
 */
float fogFactor(in float dist, in vec3 position) {

  float fog = smoothstep(fogParams.x, max(fogParams.y, fogParams.x + 1.0), dist);

  if (fogParams.w > 0.0) {
    fog = max(fog, edgeFogFactor(position));
  }

  return fogColor.a * fog;
}

/**
 * @return How much the fog hazes the sky in the direction: all of it at and below the horizon,
 * and none above the haze's elevation.
 */
float hazeFactor(in vec3 dir) {
  return fogColor.a * (1.0 - smoothstep(0.0, max(fogParams.z, 0.001), normalize(dir).z));
}

#endif // _UNIFORMS_GLSL_
