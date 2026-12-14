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
 * The mesh fragment program: full per-fragment material lighting (normal maps,
 * Blinn-Phong specular, shadows, clustered voxel + dynamic lights), sharing the
 * BSP fragment stack and its descriptor layout (see bsp_fs). Unlike BSP surfaces,
 * mesh entity normal maps never carry a heightmap, so there is no parallax
 * occlusion mapping or parallax self-shadowing here -- fragment.parallax is
 * always just the plain diffusemap texcoord. Material stages and the EF_SHELL
 * overlay share this shader with the base pass via a runtime branch on
 * material.flags, exactly like bsp_fs -- see main() below.
 */

#define MATERIAL_TINTS

#include "uniforms.glsl"

#define BINDING_SAMPLER_DIRECTIONAL_SHADOWS 12
#define BINDING_STORAGE_NUM_ACTIVE_SAMPLERS 13
#define BINDING_UNIFORMS_MATERIAL           2

#include "common.glsl"
#include "material.glsl"
#include "voxel.glsl"

layout (std140, set = UNIFORM_SET, binding = BINDING_LOCALS) uniform meshLocalsBlock {
  uvec4 activeDynamicLights[MAX_DYNAMIC_LIGHTS / 128];
  float dissolve;
};

// an instanced draw's placements dissolve each by its own distance, which its vertex stage finds
#ifdef INSTANCED
layout (location = 12) flat in float inDissolve;
#define DISSOLVE inDissolve
#else
#define DISSOLVE dissolve
#endif

/**
 * @brief The directional lights' shadow maps, one layer per light.
 */
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_DIRECTIONAL_SHADOWS) uniform sampler2DArrayShadow textureDirectionalShadows;

#include "light.glsl"

layout (location = 0) in CommonVertex vertex;

layout (location = 0) out vec4 outColor;

layout (location = 1) out float outDepth;

CommonFragment fragment;

/**
 * @brief Computes per-fragment mesh lighting, blending down to vertex
 * lighting as distance from the camera increases (see fragmentLightingLod).
 */
void meshFragmentLighting(in CommonVertex vertex, inout CommonFragment fragment) {
  fragmentLightingLod(vertex, fragment);
}

/**
 * @brief Shades either the base mesh material pass or a material stage overlay.
 */
void main(void) {

  outDepth = gl_FragCoord.z;

  // a map's model dissolves toward the entity distance, solid but for a share of its pixels
  if (DISSOLVE > 0.0 && dither(gl_FragCoord.xy) < DISSOLVE) {
    discard;
  }

  if (wireframe != 0) {
    outColor = vec4(1.0);
    return;
  }

  fragment.viewDir = normalize(-vertex.position);
  fragment.viewDist = length(vertex.position);

  fragment.parallax = vertex.diffusemap;

  if (material.flags == STAGE_NONE) {

    fragment.diffuseSample = sampleMaterialDiffuse(fragment.parallax);

#ifdef ALPHA_TEST
    if ((material.surface & SURF_ALPHA_TEST) == SURF_ALPHA_TEST) {
      if (fragment.diffuseSample.a < material.alphaTest) {
        discard;
      }
    }
#endif

    vec4 tintmap = sampleMaterialTint(fragment.parallax);
    fragment.diffuseSample.rgb *= 1.0 - tintmap.a;
    fragment.diffuseSample.rgb += (material.tintColors[0] * tintmap.r).rgb * tintmap.a;
    fragment.diffuseSample.rgb += (material.tintColors[1] * tintmap.g).rgb * tintmap.a;
    fragment.diffuseSample.rgb += (material.tintColors[2] * tintmap.b).rgb * tintmap.a;

    if (drawVoxels == 2) {
      fragment.diffuseSample.rgb = voxelHeatTint(vertex.modelPosition, fragment.diffuseSample.rgb);
    }

    outColor = fragment.diffuseSample * vertex.color;

    meshFragmentLighting(vertex, fragment);

    outColor.rgb *= (fragment.ambient + fragment.diffuse);
    outColor.rgb += fragment.specular;

    outColor.rgb = mix(outColor.rgb, fogColor.rgb, fogFactor(fragment.viewDist));
    outColor.rgb = mix(outColor.rgb, skyColor(vertex.modelPosition), horizonFactor(vertex.modelPosition));

  } else {

    fragment.diffuseSample = sampleMaterialStage(fragment.parallax) * vertex.color;

    if (drawVoxels == 2) {
      fragment.diffuseSample.rgb = voxelHeatTint(vertex.modelPosition, fragment.diffuseSample.rgb);
    }

    outColor = fragment.diffuseSample;

    if ((material.flags & STAGE_LIGHTING) == STAGE_LIGHTING) {
      meshFragmentLighting(vertex, fragment);
      outColor.rgb *= mix(vec3(1.0), fragment.ambient + fragment.diffuse, material.lighting);
      outColor.rgb += fragment.specular * material.lighting;
    }

    if ((material.flags & STAGE_EMISSIVE) == STAGE_EMISSIVE) {
      outColor.rgb += fragment.diffuseSample.rgb * material.emissive;
    }

    // a stage is drawn over the fogged base, so the fog takes its part of it, as a fading stage's
    // distance does, by approaching the value that leaves the destination as it is, which the
    // blend function decides: scaling its color alone would darken the base under an alpha blend,
    // and blacken it under a multiplicative one
    const float fog = fogFactor(fragment.viewDist), horizon = horizonFactor(vertex.modelPosition);

    float fade = 1.0;
    if ((material.flags & STAGE_FADE) == STAGE_FADE) {
      fade = 1.0 - smoothstep(material.fadeNear, material.fadeFar, fragment.viewDist);
    }

    if (material.neutralColor < 0.0) {
      // an opaque stage replaces the base, so it is fogged as the base is, and fading, which it
      // can not, it drops out
      if (fade < 0.5) {
        discard;
      }
      outColor.rgb = mix(outColor.rgb, fogColor.rgb, fog);
      outColor.rgb = mix(outColor.rgb, skyColor(vertex.modelPosition), horizon);
    } else {
      outColor = mix(vec4(vec3(material.neutralColor), material.neutralAlpha), outColor, (1.0 - fog) * (1.0 - horizon) * fade);
    }
  }

  if (drawVoxels == 1) {
    outColor.rgb = voxelHeat(vertex.modelPosition);
  }
}
