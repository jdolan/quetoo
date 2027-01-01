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
 * @file light.glsl
 * @brief Implements shared vertex and fragment lighting helpers for lit materials.
 * @remarks Include after common.glsl, material.glsl, and voxel.glsl.
 */

#include "light_types.glsl"

/**
 * @brief Blends full fragment lighting down to vertex lighting beyond lightingDistance.
 * @remarks Must match r_types.h.
 */
#define LIGHTING_LOD_BLEND_DIST 128.0

/**
 * @brief The distance beyond lightingDistance over which the parallax's relief flattens. It is not the lighting's
 * blend, and must not be joined to it again. A relief that ends within a few pixels is seen as a ring about the
 * viewer, as its texture jumps by the whole of its shift; per-pixel lighting that ends as quickly is not, by day,
 * and a blend this wide costs every lit fragment within it. The relief needs no per-pixel point lights to be drawn.
 */
#define PARALLAX_FADE_DIST 512.0

#if defined(FRAGMENT_SHADER)
/**
 * @return The parallax's relief at the fragment: 1 up to lightingDistance, flattening to 0 over PARALLAX_FADE_DIST.
 */
float parallaxRelief(in CommonFragment f) {
  return 1.0 - clamp((f.viewDist - lightingDistance) / PARALLAX_FADE_DIST, 0.0, 1.0);
}

/**
 * @brief 2D Poisson disk samples for PCF soft shadows.
 */
const vec2 poissonDisk[16] = vec2[](
  vec2( 0.2770745,  0.6951455),
  vec2(-0.5932785, -0.1203284),
  vec2( 0.4494750,  0.2469098),
  vec2(-0.1460639, -0.5679667),
  vec2( 0.6400498, -0.4071948),
  vec2(-0.3631914,  0.7935778),
  vec2( 0.1248857, -0.8975238),
  vec2(-0.7720318,  0.4438458),
  vec2( 0.8851806,  0.1653373),
  vec2(-0.5238012, -0.7260296),
  vec2( 0.3642682,  0.5968054),
  vec2(-0.8331701, -0.3328346),
  vec2( 0.5527260, -0.6985809),
  vec2(-0.2407123,  0.3153157),
  vec2( 0.7269405, -0.1430640),
  vec2(-0.6444675,  0.6444675)
);

/**
 * @brief Simple pseudo-random function for per-pixel rotation.
 */
float randomAngle(vec3 seed) {
  return fract(sin(dot(seed, vec3(12.9898, 78.233, 45.164))) * 43758.5453) * 6.283185;
}

/**
 * @brief Determine cubemap face index and compute face UV from direction vector.
 * @brief Computes the cubemap face and face UV for a light-to-fragment direction.
 */
void cubemapFaceUv(in vec3 dir, out int face, out vec2 faceUv, out float ma) {

  vec3 ad = abs(dir);
  float sc, tc;

  if (ad.x >= ad.y && ad.x >= ad.z) {
    ma = ad.x;
    if (dir.x > 0.0) {
      face = 0; sc = -dir.z; tc = -dir.y;
    } else {
      face = 1; sc = dir.z; tc = -dir.y;
    }
  } else if (ad.y >= ad.x && ad.y >= ad.z) {
    ma = ad.y;
    if (dir.y > 0.0) {
      face = 2; sc = dir.x; tc = dir.z;
    } else {
      face = 3; sc = dir.x; tc = -dir.z;
    }
  } else {
    ma = ad.z;
    if (dir.z > 0.0) {
      face = 4; sc = dir.x; tc = -dir.y;
    } else {
      face = 5; sc = -dir.x; tc = -dir.y;
    }
  }

  faceUv = vec2(sc, tc) / (2.0 * ma) + 0.5;
}

/**
 * @brief Resolves the directions in which a cube face's sc and tc coordinates increase.
 */
void cubemapFaceAxes(in int face, out vec3 sAxis, out vec3 tAxis) {

  if (face == 0) {
    sAxis = vec3(0.0, 0.0, -1.0); tAxis = vec3(0.0, -1.0, 0.0);
  } else if (face == 1) {
    sAxis = vec3(0.0, 0.0, 1.0); tAxis = vec3(0.0, -1.0, 0.0);
  } else if (face == 2) {
    sAxis = vec3(1.0, 0.0, 0.0); tAxis = vec3(0.0, 0.0, 1.0);
  } else if (face == 3) {
    sAxis = vec3(1.0, 0.0, 0.0); tAxis = vec3(0.0, 0.0, -1.0);
  } else if (face == 4) {
    sAxis = vec3(1.0, 0.0, 0.0); tAxis = vec3(0.0, -1.0, 0.0);
  } else {
    sAxis = vec3(-1.0, 0.0, 0.0); tAxis = vec3(0.0, -1.0, 0.0);
  }
}

/**
 * @brief Samples the shadow atlas face texture selected by face.
 */
float sampleShadowFace(in int face, in vec3 uvw) {
  if (face == 0) {
    return texture(textureShadowAtlas0, uvw);
  } else if (face == 1) {
    return texture(textureShadowAtlas1, uvw);
  } else if (face == 2) {
    return texture(textureShadowAtlas2, uvw);
  } else if (face == 3) {
    return texture(textureShadowAtlas3, uvw);
  } else if (face == 4) {
    return texture(textureShadowAtlas4, uvw);
  } else {
    return texture(textureShadowAtlas5, uvw);
  }
}

/**
 * @brief Samples the shadow atlas for a light with PCF filtering.
 */
float sampleShadowAtlas(in Light light, in CommonVertex v, in CommonFragment f, in float atten) {

  if (light.tile.x < 0.0) {
    return 1.0;
  }

  vec2 texSize = vec2(textureSize(textureShadowAtlas0, 0).xy);
  float tilePx = texSize.x / float(SHADOW_ATLAS_LIGHTS_PER_ROW);
  vec2 tileOrigin = light.tile.xy / texSize;
  float tileUv = tilePx / texSize.x;

  vec3 lightToFrag = v.modelPosition - light.origin.xyz;
  float distToLight = length(lightToFrag);

  float lightSize = light.origin.w * 3.0;
  float filterRadius = lightSize * (distToLight / light.origin.w) * 0.005;

  // Offset the receiver along its normal to combat acne. Every PCF tap
  // below is compared against a single reference depth computed here, so
  // the offset must cover the worst-case depth variation across the
  // *entire* filter footprint (filterRadius), not just one texel --
  // otherwise grazing/curved surfaces alias against their neighboring taps.
  // Note: v.normal is view-space; v.modelNormal is the world/model-space
  // normal that actually matches v.modelPosition and light.origin here.
  float nDotL = max(dot(v.modelNormal, normalize(-lightToFrag)), 0.0);
  vec3 offsetPosition = v.modelPosition + v.modelNormal * filterRadius * (1.0 - nDotL);

  lightToFrag = offsetPosition - light.origin.xyz;
  distToLight = length(lightToFrag);
  float currentDepth = distToLight / light.origin.w;

  int face;
  vec2 fuv;
  float ma;
  cubemapFaceUv(lightToFrag, face, fuv, ma);

  // The filter is laid out in the plane of the fragment's own face, but each tap resolves its own
  // face. Clamped to one face, taps never see across its edge, and a shadow edge lying on a face
  // boundary, as grid-aligned geometry often does, is left unfiltered. The stored depth is radial,
  // so it compares the same in any face.
  vec3 sAxis, tAxis;
  cubemapFaceAxes(face, sAxis, tAxis);

  vec2 halfTexel = 0.5 / texSize;
  vec2 tileMin = tileOrigin + halfTexel;
  vec2 tileMax = tileOrigin + vec2(tileUv) - halfTexel;

  float importance = atten * clamp(1.0 - f.viewDist / 2048.0, 0.0, 1.0);
  int numSamples = max(1, shadowSamples / (importance > 0.3 ? 1 : (importance > 0.1 ? 2 : 4)));

  float s = f.shadowSinCos.x;
  float c = f.shadowSinCos.y;

  float shadow = 0.0;

  for (int i = 0; i < numSamples; i++) {
    vec2 rotated = vec2(c * poissonDisk[i].x - s * poissonDisk[i].y,
                        s * poissonDisk[i].x + c * poissonDisk[i].y);

    // the face's v is flipped into the atlas, so the filter's v runs against tc
    vec3 sampleDir = lightToFrag + (sAxis * rotated.x - tAxis * rotated.y) * filterRadius;

    int sampleFace;
    vec2 sampleFuv;
    float sampleMa;
    cubemapFaceUv(sampleDir, sampleFace, sampleFuv, sampleMa);

    sampleFuv.y = 1.0 - sampleFuv.y;

    vec2 atlasUv = tileOrigin + sampleFuv * vec2(tileUv);

    atlasUv = clamp(atlasUv, tileMin, tileMax);

    shadow += sampleShadowFace(sampleFace, vec3(atlasUv, currentDepth));
  }

  return shadow / float(numSamples);
}

/**
 * @return The reflectance at an angle, by Schlick's law: it rises toward 1 at a grazing one, but not for a surface whose
 * own is under 0.02, which no real material's is, so that a black specularmap reflects nothing at any angle.
 * @param f0 The reflectance at normal incidence, linear.
 * @param cosine The cosine between the view and the normal that mirrors it.
 */
vec3 fresnelSchlick(in vec3 f0, in float cosine) {
  const float c = 1.0 - clamp(cosine, 0.0, 1.0);
  const float c2 = c * c;
  const float f90 = clamp(50.0 * max(f0.r, max(f0.g, f0.b)), 0.0, 1.0);
  return f0 + max(vec3(0.0), vec3(f90) - f0) * (c2 * c2 * c);
}

/**
 * @brief Evaluates the normalized Blinn-Phong specular contribution for a light, linear.
 * @details The Blinn lobe as a distribution of microfacets, scaled by `(p + 2) / 2`, with Schlick's Fresnel and Smith's
 * visibility term, by which the facets of a rough surface shadow and hide one another at a grazing angle. It reflects the
 * same energy however sharp it is: a sharp highlight is small and bright, and a dull one wide and dim. The roughness that
 * the visibility takes is the one whose lobe is as wide as the power's. The pi of the normalization is in the light's
 * color, as it is for the diffuse.
 * @param lightColor The light's color, linear, with its attenuation and shadow.
 * @param lightDir The direction to the light.
 */
vec3 blinnPhong(in vec3 lightColor, in vec3 lightDir, in CommonFragment f) {

  // no highlight of a light behind the surface, even for one that is lit from both sides
  const float lambert = max(0.0, dot(lightDir, f.normalSample));

  const vec3 halfDir = normalize(lightDir + f.viewDir);
  const float cosine = max(0.0, dot(halfDir, f.viewDir));
  const float power = f.specularSample.w;

  // a normal that the normalmap turns away from the eye is seen edge on
  const float viewCosine = max(0.0, dot(f.viewDir, f.normalSample));

  const float a2 = 2.0 / (power + 2.0);
  const float shadowing = viewCosine * sqrt(lambert * lambert * (1.0 - a2) + a2);
  const float masking = lambert * sqrt(viewCosine * viewCosine * (1.0 - a2) + a2);
  const float visibility = 0.5 / max(shadowing + masking, 0.0001);

  const float lobe = (power + 2.0) / 2.0 * pow(max(0.0, dot(halfDir, f.normalSample)), power) * visibility;

  return lightColor * fresnelSchlick(f.specularSample.rgb, cosine) * (lobe * lambert);
}
#endif

/**
 * @brief Computes ambient lighting, linear, from the sky cubemap, the ground and voxel data.
 */
vec3 ambientLight(in CommonVertex v) {

  const vec3 normal = normalize(v.modelNormal);
  return hemisphereAmbient(textureLod(textureSky, normal, 6).rgb, normal.z, v.voxel);
}

/**
 * @brief Computes unshadowed diffuse vertex lighting from one light, linear.
 */
vec3 vertexLight(in CommonVertex v, in Light light) {

  vec3 lightDir = light.origin.xyz - v.modelPosition;
  float dist = length(lightDir);
  float radius = light.origin.w;
  float atten = clamp(1.0 - dist / radius, 0.0, 1.0);

  if (atten <= 0.0) {
    return vec3(0.0);
  }

  lightDir = normalize(lightDir);
  float lambert = dot(v.modelNormal, lightDir);
  lambert = bool(material.surface & (SURF_MASK_BLEND | SURF_LIQUID)) ? abs(lambert) : max(0.0, lambert);
  return linearLightColor(light, atten) * lambert;
}

/**
 * @brief Caches the vertex caustics strength.
 */
void vertexCaustics(inout CommonVertex v) {
  v.caustics = length(voxelCaustics(v.voxel));
}

/**
 * @brief Accumulates the vertex lighting fallback for a draw.
 */
void vertexLighting(inout CommonVertex v) {

  v.ambient = ambientLight(v);
  v.diffuse = vec3(0.0);

  if (editor == 0) {
    ivec3 voxelCoord = voxelXyz(v.modelPosition);
    ivec2 data = voxelLightData(voxelCoord);

    for (int i = 0; i < data.y; i++) {
      int index = voxelLightIndex(data.x + i);
      v.diffuse += vertexLight(v, bspLights[index]);
    }
  }

  for (int j = 0; j < numDynamicLights; j++) {
    if (dynamicLightActive(activeDynamicLights, j)) {
      v.diffuse += vertexLight(v, dynamicLights[j]);
    }
  }

  vertexCaustics(v);
}

#if defined(FRAGMENT_SHADER)
/**
 * @brief Applies animated caustics to the fragment diffuse lighting.
 */
void fragmentCaustics(in CommonVertex v, inout CommonFragment f) {

  vec3 causticsSample = voxelCaustics(v.voxel);

  float causticsStrength = length(causticsSample);
  if (causticsStrength == 0.0) {
    return;
  }

  vec3 causticsDir = normalize(mat3(view) * causticsSample);
  float facing = dot(v.normal, causticsDir);
  float backface = facing < -0.25 ? 0.25 : 1.0;
  f.caustics = causticsStrength * backface;

  if (f.caustics == 0.0) {
    return;
  }

  float noise = noise3d(v.modelPosition * .05 + (ticks / 1000.0) * 0.5);

  float thickness = 0.02;
  float glow = 5.0;

  noise = clamp(pow((1.0 - abs(noise)) + thickness, glow), 0.0, 1.0);

  vec3 light = f.ambient + f.diffuse;
  f.diffuse += max(vec3(0.0), light * f.caustics * noise);
}

#if defined(PARALLAX_SELF_SHADOW)

#define PARALLAX_SHADOW_SAMPLES_PER_TEXEL 2.0
#define PARALLAX_SHADOW_MAX_SAMPLES 16.0
#define PARALLAX_SHADOW_STRENGTH 32.0

/**
 * @brief Raymarches parallax self-shadowing along the light direction.
 */
float parallaxSelfShadow(in vec3 lightDir, in CommonVertex v, in CommonFragment f) {

  vec3 dir = normalize(vec3(dot(lightDir, v.tangent), dot(lightDir, v.bitangent), dot(lightDir, v.normal)));

  vec2 offset = (dir.xy / max(dir.z, 0.1)) * material.parallax * material.parallax;

  float sweep = length(offset) / exp2(f.texLod);
  float fade = linearstep(PARALLAX_FADE_MIN_PIXELS, PARALLAX_FADE_MAX_PIXELS, sweep);
  if (fade <= 0.0) {
    return 1.0;
  }

  float height = sampleMaterialHeightmap(f.parallax, f.texLod);
  float rise = 1.0 - height;

  offset *= fade * rise;
  sweep *= fade * rise;

  float numSamples = clamp(ceil(sweep * PARALLAX_SHADOW_SAMPLES_PER_TEXEL * parallaxShadowSamples),
                           1.0, PARALLAX_SHADOW_MAX_SAMPLES * parallaxShadowSamples);

  vec2 texel = 1.0 / textureSize(textureMaterial, 0).xy;
  vec3 delta = vec3(offset * texel, rise) / numSamples;
  vec3 texcoord = vec3(f.parallax, height);

  float occlusion = 0.0;
  for (int i = 0; i < int(numSamples) && occlusion * PARALLAX_SHADOW_STRENGTH < 1.0; i++) {
    texcoord += delta;
    occlusion = max(occlusion, sampleMaterialHeightmap(texcoord.xy, f.texLod) - texcoord.z);
  }

  return clamp(1.0 - occlusion * PARALLAX_SHADOW_STRENGTH, 0.0, 1.0);
}
#endif

/**
 * @brief Accumulates diffuse, specular, and shadowing from one light, linear.
 */
void fragmentLight(in CommonVertex v, inout CommonFragment f, in Light light) {

  vec3 dir = light.origin.xyz - v.modelPosition;
  float dist = length(dir);
  float radius = light.origin.w;
  float atten = clamp(1.0 - dist / radius, 0.0, 1.0);
  if (atten <= 0.0) {
    return;
  }

  dir = normalize(view * vec4(dir, 0.0)).xyz;

  bool isBlend = bool(material.surface & SURF_MASK_BLEND);
  bool isLiquid = bool(material.surface & SURF_LIQUID);
  bool isStage = bool(material.flags != STAGE_NONE);

  float lambert = dot(dir, f.normalSample);
  lambert = isBlend || isLiquid || isStage ? abs(lambert) : max(0.0, lambert);

  if (atten * lambert <= 0.0) {
    return;
  }

  vec3 color = linearLightColor(light, atten);

  float shadow = sampleShadowAtlas(light, v, f, atten);
  if (shadow <= 0.0) {
    return;
  }

#if defined(PARALLAX_SELF_SHADOW)
  if (!isStage && parallaxShadow != 0) {
    shadow *= parallaxSelfShadow(dir, v, f);
    if (shadow <= 0.0) {
      return;
    }
  }
#endif

  f.diffuse += color * lambert * shadow;
  f.specular += blinnPhong(color * shadow, dir, f);
}

/**
 * @brief Accumulates full fragment lighting for the active BSP and dynamic lights.
 */
void fragmentLighting(in CommonVertex v, inout CommonFragment f) {

  f.ambient = ambientLight(v);
  f.diffuse = vec3(0.0);
  f.specular = vec3(0.0);

  if (editor == 0) {
    ivec3 voxelCoord = voxelXyz(v.modelPosition);
    ivec2 data = voxelLightData(voxelCoord);

    for (int i = 0; i < data.y; i++) {
      int index = voxelLightIndex(data.x + i);
      fragmentLight(v, f, bspLights[index]);
    }
  }

  for (int j = 0; j < numDynamicLights; j++) {
    if (dynamicLightActive(activeDynamicLights, j)) {
      fragmentLight(v, f, dynamicLights[j]);
    }
  }

  fragmentCaustics(v, f);
}

/**
 * @brief Accumulates diffuse, specular, and shadowing from the directional lights, linear.
 */
void fragmentDirectionalLighting(in CommonVertex v, inout CommonFragment f) {

  bool isBlend = bool(material.surface & SURF_MASK_BLEND);
  bool isLiquid = bool(material.surface & SURF_LIQUID);
  bool isStage = bool(material.flags != STAGE_NONE);

#if defined(PARALLAX_SELF_SHADOW)
  // the relief's own shadow flattens with the relief: the sun lights every fragment, near or far, and would
  // otherwise march the height map to the horizon, for a relief that is not drawn there
  const float relief = parallaxRelief(f);
#endif

  for (int i = 0; i < numDirectionalLights; i++) {

    // the light is read in place, not copied, as sampleDirectionalShadow explains
    const vec3 dir = normalize(view * vec4(directionalLights[i].direction.xyz, 0.0)).xyz;

    float lambert = dot(dir, f.normalSample);
    lambert = isBlend || isLiquid || isStage ? abs(lambert) : max(0.0, lambert);

    if (lambert <= 0.0) {
      continue;
    }

    float shadow = 1.0;

    // the clouds first: a single texel, which spares the shadow maps' nine where they hide the light
#if defined(BINDING_SAMPLER_CLOUD_SHADOWS)
    if (directionalLights[i].clouds > 0.0) {
      shadow = sampleCloudShadow(v.modelPosition, directionalLights[i].clouds);
      if (shadow <= 0.0) {
        continue;
      }
    }
#endif

#if defined(BINDING_SAMPLER_DIRECTIONAL_SHADOWS)
    shadow *= sampleDirectionalShadow(i, v.modelPosition, normalize(v.modelNormal));
    if (shadow <= 0.0) {
      continue;
    }
#endif

#if defined(PARALLAX_SELF_SHADOW)
    if (!isStage && parallaxShadow != 0 && material.parallax != 0.0 && relief > 0.0) {
      shadow *= mix(1.0, parallaxSelfShadow(dir, v, f), relief);
      if (shadow <= 0.0) {
        continue;
      }
    }
#endif

    const vec3 color = directionalLightColor(i);

    f.diffuse += color * lambert * shadow;
    f.specular += blinnPhong(color * shadow, dir, f);
  }
}

/**
 * @return The diffuse light of the directional lights, linear, on a fragment beyond lightingDistance: by the surface's
 * own normal, without its material's maps or a specular, and with a single sample of the shadow maps.
 */
vec3 distantDirectionalLighting(in CommonVertex v) {

  const bool isFacing = material.flags == STAGE_NONE && (material.surface & (SURF_MASK_BLEND | SURF_LIQUID)) == 0;
  const vec3 normal = normalize(v.modelNormal);

  vec3 diffuse = vec3(0.0);

  for (int i = 0; i < numDirectionalLights; i++) {

    float lambert = dot(directionalLights[i].direction.xyz, normal);
    lambert = isFacing ? max(0.0, lambert) : abs(lambert);

    if (lambert <= 0.0) {
      continue;
    }

    float shadow = 1.0;

#if defined(BINDING_SAMPLER_CLOUD_SHADOWS)
    if (directionalLights[i].clouds > 0.0) {
      shadow = sampleCloudShadow(v.modelPosition, directionalLights[i].clouds);
    }
#endif

#if defined(BINDING_SAMPLER_DIRECTIONAL_SHADOWS)
    if (shadow > 0.0) {
      shadow *= sampleDirectionalShadowDistant(i, v.modelPosition, normal);
    }
#endif

    diffuse += directionalLightColor(i) * lambert * shadow;
  }

  return diffuse;
}

/**
 * @brief Samples the material's normal and specular maps for the fragment, its specular color
 * decoded to linear.
 */
void sampleFragmentMaterial(in CommonVertex v, inout CommonFragment f) {

  if ((material.flags & STAGE_LIGHTING_FLAT) == STAGE_LIGHTING_FLAT) {
    f.normalSample = normalize(v.normal);
    // the reflectance that R_CreateSpecularmap derives from a diffusemap
    const float power = pow(1.0 + material.specularity, 4.0);
    f.specularSample = vec4(f.diffuseSample.rgb * pow(8.0 / (power + 2.0), 1.0 / 2.2), power);
  } else {
    f.normalSample = sampleMaterialNormal(f.parallax, mat3(v.tangent, v.bitangent, v.normal));
    f.specularSample = sampleMaterialSpecular(f.parallax);
  }

  // the specular color reflects linear light
  f.specularSample.rgb = toLinear(f.specularSample.rgb);
}

#if defined(FRAGMENT_SHADER)
/**
 * @return The color with the sky's reflection added: along the reflected view, as sharp as the highlight is, and as
 * much as the surface is glossy, by its reflectance and Schlick's law, and as little as it is shut from the open
 * sky. Below the horizon it is the ground's light. It is brought most of the way to its own luminance, for
 * steel that is grey and not the sky's blue.
 * @param color The lit color, encoded.
 * @param occlusion How much of the open sky the surface is shut from, from 0 to 1: a model's baked occlusion, or the world's voxel's.
 */
vec3 skyReflected(in vec3 color, in CommonFragment f, in float occlusion) {

  const float weight = 1.0 - clamp((f.viewDist - lightingDistance) / LIGHTING_LOD_BLEND_DIST, 0.0, 1.0);
  if (weight <= 0.0) {
    return color;
  }

  // the gloss is the specularmap's alpha
  const float gloss = pow(texture(textureMaterial, vec3(f.parallax, 2)).a, 4.0);

  // the normal and the view are in the eye's space; the sky is addressed in the world's, which the view's rotation carries
  const vec3 reflected = transpose(mat3(view)) * reflect(-f.viewDir, f.normalSample);

  // a sharp highlight is a sharp mirror, and a dull one a blur of the whole sky, at the sixth mip level
  const float lod = clamp(7.0 - log2(f.specularSample.w + 1.0), 0.0, 6.0);

  const vec3 sky = toLinear(skyColorTowardLod(reflected, lod));
  vec3 reflection = mix(groundLight(), sky, smoothstep(-0.1, 0.1, reflected.z));
  reflection = mix(vec3(dot(reflection, vec3(0.2126, 0.7152, 0.0722))), reflection, 0.15);

  const vec3 fresnel = fresnelSchlick(f.specularSample.rgb, dot(f.normalSample, f.viewDir));

  const vec3 added = fresnel * reflection * gloss * (1.0 - occlusion * ambientOcclusion) * weight;

  return toGamma(toLinear(color) + added);
}

#endif

/**
 * @brief Computes full fragment lighting, blending down to vertex lighting, and to the directional lights by the
 * surface's own normal, as fragment.viewDist passes lightingDistance.
 */
void fragmentLightingLod(in CommonVertex v, inout CommonFragment f) {

  const float lightingLod = clamp((f.viewDist - lightingDistance) / LIGHTING_LOD_BLEND_DIST, 0.0, 1.0);

  // The material's maps are sampled only on this side of the branch, where a fragment whose neighbors take the other
  // has no mip level that is defined. Such a one is at the blend's far end, where what is lit by them has no weight.
  if (lightingLod < 1.0) {
    sampleFragmentMaterial(v, f);

    float angle = randomAngle(v.modelPosition);
    f.shadowSinCos = vec2(sin(angle), cos(angle));

    fragmentLighting(v, f);
    fragmentDirectionalLighting(v, f);
  } else {
    f.ambient = vec3(0.0);
    f.diffuse = vec3(0.0);
    f.specular = vec3(0.0);
  }

  if (lightingLod > 0.0) {
    f.ambient = mix(f.ambient, v.ambient, lightingLod);
    f.diffuse = mix(f.diffuse, v.diffuse + distantDirectionalLighting(v), lightingLod);
    f.specular *= 1.0 - lightingLod;
  }
}
#endif
