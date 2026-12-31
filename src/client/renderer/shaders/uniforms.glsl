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
#define MAX_DIRECTIONAL_SHADOW_CASCADES 8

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
   * @brief The world size of a shadow map texel in each of its cascades, nearest first, four to a
   * vector.
   */
  vec4 texels[MAX_DIRECTIONAL_SHADOW_CASCADES / 4];

  /**
   * @brief The count of its shadow cascades, or 0 if it casts no shadows, and the layer of the
   * directional shadow maps that its first is drawn to.
   */
  int cascades;
  int layer;

  /**
   * @brief How much of their shadows the clouds cast in its light, from 0, none, to 1, all.
   */
  float clouds;

  /**
   * @brief The share of its last cascade, in from each edge, across which its shadows fade out,
   * where that spans only a part of the world; or 0, where it spans the whole world.
   */
  float fade;

  /**
   * @brief The transforms from world space to each cascade's shadow map.
   */
  mat4 shadows[MAX_DIRECTIONAL_SHADOW_CASCADES];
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
   * @brief The distances from the eye at which the world begins to fade into the sky toward the
   * horizon, and at which it is lost in it, or 0 for no horizon. It sits with the fog in spirit,
   * but here in the padding that the directional lights' alignment leaves, so that no other
   * uniform moves.
   */
  vec2 fogHorizon;

  /**
   * @brief The directional lights.
   */
  DirectionalLight directionalLights[MAX_DIRECTIONAL_LIGHTS];

  /**
   * @brief The tint by which the sky's color is multiplied (xyz), and the share of the sky that the
   * fog veils (w).
   */
  vec4 skyTint;

  /**
   * @brief The direction toward the sun (xyz), and the cosine of the angular radius of its disc (w).
   */
  vec4 sunDirection;

  /**
   * @brief The color of the sun's disc (xyz), zero for none.
   */
  vec4 sunColor;

  /**
   * @brief The color of the glow about the sun (xyz), zero for none.
   */
  vec4 sunGlow;

  /**
   * @brief The share of what lies at and beyond the fog's far distance that the distance fog hides,
   * from 0 to 1: all of it, but at the edge of a cloud, where what is seen beyond the vapor about
   * the eye, the land as the sky, is veiled alike, and only as much as the vapor is thick.
   */
  float fogOpacity;

  /**
   * @brief The height beneath which the distance fog lies whole, as rain does beneath its clouds;
   * beyond any height that can be seen where the fog lies at every height. It and the next two sit
   * in the padding after the opacity, so that no other uniform moves.
   */
  float fogCeiling;

  /**
   * @brief The share of the distance fog that lies at every height, from 0 to 1: the vapor of a
   * cloud about the eye, which veils every line of sight alike.
   */
  float fogAbove;

  /**
   * @brief The height over which the distance fog thins by a factor of e above its ceiling.
   */
  float fogFalloff;

  /**
   * @brief The direction toward the moon (xyz), and the cosine of the angular radius of its disc (w).
   */
  vec4 moonDirection;

  /**
   * @brief The color of the moon's lit disc (xyz), zero for none, and the brightness of its halo (w).
   */
  vec4 moonColor;

  /**
   * @brief The map of the clouds' shadows: where its texels begin on the plane of the clouds'
   * bases, as they have drifted since it was drawn (xy), and the reciprocal of its extents (zw).
   */
  vec4 cloudShadowMap;

  /**
   * @brief How far across the plane of the clouds' bases a point is carried toward the light for
   * each unit that it rises to it (xy), the height of the plane (z), and the reciprocal of the
   * clouds' depth, from their bases to their tops (w).
   */
  vec4 cloudShadowProjection;

  /**
   * @brief The previous frame's view and projection, in one: where a point of the world was on the
   * screen that the ambient occlusion map was made from.
   */
  mat4 prevViewProjection;

  /**
   * @brief The ambient occlusion: its strength, or 0 where it is left out (x), and the distance beyond
   * which it has faded out (y).
   */
  vec4 ssao;
};

/**
 * @return The eye's position in world space, from the view matrix, which is rigid.
 */
vec3 viewOrigin(void) {
  return -(transpose(mat3(view)) * view[3].xyz);
}

#define EDGE_SAMPLES 16

/**
 * @return How much of the sky covers a point near the world's edge, from 0 to 1. The sky thickens
 * across a band, fog_edge wide, inside the world's horizontal bounds, and gathers along the line
 * of sight through it, measured across the ground, so that what is near the eye stays clear
 * wherever it is, as does the ground below it, while the world's edge fades into the sky from
 * anywhere. Crossing the whole band leaves 5% of what lies beyond it.
 * @param eye The eye, in world space.
 * @param position The point, in world space.
 */
float edgeFactor(in vec3 eye, in vec3 position) {

  if (fogParams.w <= 0.0) {
    return 0.0;
  }

  float density = 0.0;
  for (int i = 0; i < EDGE_SAMPLES; i++) {
    const vec2 p = mix(eye.xy, position.xy, (float(i) + 0.5) / float(EDGE_SAMPLES));
    const vec2 inside = min(p - fogBounds.xy, fogBounds.zw - p);
    density += 1.0 - smoothstep(0.0, fogParams.w, min(inside.x, inside.y));
  }

  // the density averages one half across the band, so that crossing it is an optical depth of 3
  const float depth = 6.0 * density / float(EDGE_SAMPLES) * distance(eye.xy, position.xy) / fogParams.w;

  return 1.0 - exp(-depth);
}

/**
 * @return How much of the sky covers a point by its distance from the eye, from 0 to 1: none
 * nearer than fog_horizon's first distance, and all of it beyond its second. It is measured from
 * the eye, not the world's bounds, so that the land is lost in the sky toward the horizon from
 * anywhere, however large the world is, and a world's edge is hidden from where it is far off.
 * @param eye The eye, in world space.
 * @param position The point, in world space.
 */
float distanceFactor(in vec3 eye, in vec3 position) {

  if (fogHorizon.y <= 0.0) {
    return 0.0;
  }

  return smoothstep(fogHorizon.x, max(fogHorizon.y, fogHorizon.x + 1.0), distance(eye, position));
}

/**
 * @return How much of the sky covers a point, from 0 to 1, which the world then takes the sky's
 * color for, or fades out by: the greater of the sky at the horizon and at the world's edges.
 * Near a wall the edge may hide what the horizon has not yet, and far off the horizon hides what
 * no edge is near. They are one haze reckoned two ways, not two hazes, so the stronger is taken:
 * their sum would thicken it where they overlap, and show the band at the edge as a step in it.
 * @param position The point, in world space.
 */
float horizonFactor(in vec3 position) {

  // most of Quetoo's maps have no fog of any kind, and need not find the eye to learn so
  if (fogColor.a <= 0.0) {
    return 0.0;
  }

  const vec3 eye = viewOrigin();

  return fogColor.a * max(distanceFactor(eye, position), edgeFactor(eye, position));
}

/**
 * @return The distance fog's density at the height, from 0 to 1: all of it beneath its ceiling, as
 * rain falls beneath its clouds, and above it thinning by a factor of e in each `fogFalloff`, so
 * that it has no top to be seen.
 */
float fogDensity(in float z) {
  return exp(-max(z - fogCeiling, 0.0) / fogFalloff);
}

/**
 * @return The distance fog between two heights, `low` beneath `high`: the integral of its density
 * over them, which is their difference beneath the ceiling, and its falloff's share of its density
 * at each end above it.
 */
float fogColumn(in float low, in float high) {

  const float beneath = min(high, fogCeiling) - min(low, fogCeiling);
  const float above = fogFalloff * (fogDensity(max(low, fogCeiling)) - fogDensity(max(high, fogCeiling)));

  return beneath + above;
}

/**
 * @return The share of the line of sight from the eye to the point that runs through the distance
 * fog, from 0 to 1: its mean density along the line, which the heights of its ends give exactly,
 * as the density varies with the height alone. The share of the fog that lies at every height
 * reaches all of it.
 */
float fogLayer(in vec3 position) {

  const float eye = viewOrigin().z;
  const float low = min(eye, position.z), high = max(eye, position.z);

  const float span = high - low;
  const float mean = span > 1.0 ? fogColumn(low, high) / span : fogDensity(.5 * (low + high));

  return mix(mean, 1.0, fogAbove);
}

/**
 * @return How much of the distance fog lies between the eye and a point at the distance, from 0
 * to 1: no more than its opacity, however far, and only for the share of the line of sight to it
 * that runs through the fog.
 * @param dist The distance from the eye to the point.
 * @param position The point, in world space.
 */
float fogFactor(in float dist, in vec3 position) {
  return fogColor.a * fogOpacity * smoothstep(fogParams.x, max(fogParams.y, fogParams.x + 1.0), dist * fogLayer(position));
}

/**
 * @return How much the distance fog hazes the sky in the direction: as much as it hides the distance
 * at and below the horizon, and none above the haze's elevation. Without distance fog, there is no
 * haze. Above the horizon, a line of sight runs through only the column of fog over the eye, along
 * it, which thins the haze as the eye climbs toward the ceiling and above it, and least toward the
 * zenith; toward the horizon the column is ever longer, and the haze whole, as below it.
 */
float hazeFactor(in vec3 dir) {

  if (fogParams.z <= 0.0) {
    return 0.0;
  }

  const vec3 d = normalize(dir);

  float layer = 1.0;
  if (d.z > 0.0) {
    const float eye = viewOrigin().z;
    const float column = max(fogCeiling - eye, 0.0) + fogFalloff * fogDensity(max(eye, fogCeiling));
    layer = clamp(column / (d.z * fogParams.y), 0.0, 1.0);
  }
  layer = mix(layer, 1.0, fogAbove);

  return fogColor.a * fogOpacity * (1.0 - smoothstep(0.0, fogParams.z, d.z)) * layer;
}

/**
 * @return The sky's color in the direction, from the color of its own texture there: tinted, with
 * the glow of the sun about the sun, broadest along the horizon. It is what the sky is drawn with,
 * and what the world fades into toward the horizon.
 * @param color The sky's own color in the direction.
 * @param dir The direction, in world space, a unit vector.
 */
vec3 skyLight(in vec3 color, in vec3 dir) {

  const float c = max(dot(dir, sunDirection.xyz), 0.0);
  const float horizon = 1.0 - abs(dir.z);

  const float c4 = c * c * c * c;
  const float c64 = pow(c, 64.0);

  return color * skyTint.rgb + sunGlow.rgb * (c4 * horizon * horizon + .5 * c64);
}

/**
 * @return How much of the sky in the direction the fog veils, from 0 to 1: the haze toward the
 * horizon, or as much of the whole sky as the view's fog veils, whichever is the more.
 */
float skyFogFactor(in vec3 dir) {
  return max(hazeFactor(dir), fogColor.a * skyTint.w);
}

#endif // _UNIFORMS_GLSL_
