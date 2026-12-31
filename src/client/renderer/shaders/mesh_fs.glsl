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
#define BINDING_SAMPLER_CLOUD_SHADOWS       13
#define BINDING_STORAGE_NUM_ACTIVE_SAMPLERS 14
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

/**
 * @brief The map of the clouds' shadows, the fraction of the sun's light that passes them.
 */
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_CLOUD_SHADOWS) uniform sampler2D textureCloudShadows;

#include "light.glsl"

layout (location = 0) in CommonVertex vertex;

/**
 * @brief The share of the ambient light that the model itself keeps from the fragment, as it was baked.
 */
layout (location = 13) in float inOcclusion;

layout (location = 0) out vec4 outColor;

layout (location = 1) out float outDepth;

CommonFragment fragment;

/**
 * @brief Computes per-fragment mesh lighting, blending down to vertex
 * lighting as distance from the camera increases (see fragmentLightingLod).
 * The model's baked occlusion keeps the ambient light alone from it, near or far.
 */
void meshFragmentLighting(in CommonVertex vertex, inout CommonFragment fragment) {
  fragmentLightingLod(vertex, fragment);
  fragment.ambient *= 1.0 - inOcclusion * ambientOcclusion;
}

/**
 * @return The color with the sky's reflection added: along the reflected view, as sharp as the highlight is, and as
 * much as the surface is glossy, by its reflectance and Schlick's law, and as little as the model keeps of the open
 * sky from it. Below the horizon it is the ground's light. It is brought most of the way to its own luminance, for
 * steel that is grey and not the sky's blue.
 * @param color The lit color, encoded.
 * @param occlusion The model's baked occlusion.
 */
vec3 skyReflected(in vec3 color, in CommonFragment f, in float occlusion) {

  const float weight = 1.0 - clamp((f.viewDist - lightingDistance) / LIGHTING_LOD_BLEND_DIST, 0.0, 1.0);
  if (weight <= 0.0) {
    return color;
  }

  // the specularmap's color and its gloss, which is its alpha; the hardness scales a highlight's peak, and a reflectance is
  // not one, so that it is left out here
  const vec4 texel = texture(textureMaterial, vec3(f.parallax, 2));
  const float gloss = pow(texel.a, 4.0);

  // the normal and the view are in the eye's space; the sky is addressed in the world's, which the view's rotation carries
  const vec3 reflected = transpose(mat3(view)) * reflect(-f.viewDir, f.normalSample);

  // a sharp highlight is a sharp mirror, and a dull one a blur of the whole sky, at the sixth mip level
  const float lod = clamp(7.0 - log2(f.specularSample.w + 1.0), 0.0, 6.0);

  const vec3 sky = toLinear(skyColorTowardLod(reflected, lod));
  vec3 reflection = mix(groundLight(), sky, smoothstep(-0.1, 0.1, reflected.z));
  reflection = mix(vec3(dot(reflection, vec3(0.2126, 0.7152, 0.0722))), reflection, 0.15);

  const float c = 1.0 - clamp(dot(f.normalSample, f.viewDir), 0.0, 1.0);
  const float c2 = c * c;
  const vec3 f0 = clamp(toLinear(texel.rgb) * material.skyReflection, vec3(0.0), vec3(1.0));
  const vec3 fresnel = f0 + (vec3(1.0) - f0) * (c2 * c2 * c);

  const vec3 added = fresnel * reflection * gloss * (1.0 - occlusion * ambientOcclusion) * weight;

  return toGamma(toLinear(color) + added);
}

/**
 * @brief Shades either the base mesh material pass or a material stage overlay.
 */
void main(void) {

  outDepth = gl_FragCoord.z;

  // the variants that discard are for what needs it alone: a GPU that finds the hidden pixels before it shades them, as Apple's does, can not do
  // so behind a shader that may, and shaded the ground that the cockpit hides
#if defined(ALPHA_TEST) || defined(INSTANCED)
  // a map's model dissolves toward the entity distance, solid but for a share of its pixels
  if (DISSOLVE > 0.0 && dither(gl_FragCoord.xy) < DISSOLVE) {
    discard;
  }

  // a model's distant version fades in by the pixels that the model leaves as it fades out, which a
  // negative dissolve is the share of
  if (DISSOLVE < 0.0 && dither(gl_FragCoord.xy) >= 1.0 + DISSOLVE) {
    discard;
  }
#endif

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

    outColor.rgb = litColor(outColor.rgb, fragment.ambient + fragment.diffuse, fragment.specular);

    // a surface that mirrors the sky, which a material asks for, within the distance that it is lit by its maps
    if (material.skyReflection > 0.0) {
      outColor.rgb = skyReflected(outColor.rgb, fragment, inOcclusion);
    }

    outColor.rgb = mix(outColor.rgb, fogColor.rgb, fogFactor(fragment.viewDist, vertex.modelPosition));

    // the sky is sought only where the world fades into it, which most of what is seen does not
    const float horizon = horizonFactor(vertex.modelPosition);
    if (horizon > 0.0) {
      outColor.rgb = mix(outColor.rgb, skyColor(vertex.modelPosition), horizon);
    }

  } else {

    if ((material.flags & STAGE_ENVMAP_SKY) == STAGE_ENVMAP_SKY) {
      fragment.diffuseSample = skyReflection(vertex.modelPosition, vertex.modelNormal) * vertex.color;
    } else {
      fragment.diffuseSample = sampleMaterialStage(fragment.parallax) * vertex.color;
    }

    if (drawVoxels == 2) {
      fragment.diffuseSample.rgb = voxelHeatTint(vertex.modelPosition, fragment.diffuseSample.rgb);
    }

    outColor = fragment.diffuseSample;

    if ((material.flags & STAGE_LIGHTING) == STAGE_LIGHTING) {
      meshFragmentLighting(vertex, fragment);
      const vec3 light = mix(vec3(1.0), fragment.ambient + fragment.diffuse, material.lighting);
      outColor.rgb = litColor(outColor.rgb, light, fragment.specular * material.lighting);
    }

    if ((material.flags & STAGE_EMISSIVE) == STAGE_EMISSIVE) {
      outColor.rgb += fragment.diffuseSample.rgb * material.emissive;
    }

    fogMaterialStage(outColor, fragment.viewDist, vertex.modelPosition);
  }

  if (drawVoxels == 1) {
    outColor.rgb = voxelHeat(vertex.modelPosition);
  }
}
