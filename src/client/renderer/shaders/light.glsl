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
 */
#define LIGHTING_LOD_BLEND_DIST 128.0

#if defined(FRAGMENT_SHADER)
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
 * @brief Evaluates the Blinn specular term.
 */
float blinn(in vec3 lightDir, in CommonFragment f) {
  return pow(max(0.0, dot(normalize(lightDir + f.viewDir), f.normalSample)), f.specularSample.w);
}

/**
 * @brief Evaluates the Blinn-Phong specular contribution for a light.
 */
vec3 blinnPhong(in vec3 lightColor, in vec3 lightDir, in CommonFragment f) {
  return lightColor * f.specularSample.rgb * blinn(lightDir, f);
}
#endif

/**
 * @brief Computes ambient lighting, linear, from the sky cubemap, the ground and voxel data.
 */
vec3 ambientLight(in CommonVertex v) {

  float occlusion = voxelOcclusion(v.voxel);
  float exposure = voxelExposure(v.voxel);

  vec3 normal = normalize(v.modelNormal);
  vec3 sky = textureLod(textureSky, normal, 6).rgb;
  return hemisphereAmbient(pow(vec3(2.0) + sky, vec3(2.0)) * ambient, normal.z,
                           exposure * (1.0 - occlusion * ambientOcclusion));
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

#if defined(BINDING_SAMPLER_DIRECTIONAL_SHADOWS)
/**
 * @brief The fraction of a cascade's square, in from each of its edges, across which its shadows
 * fade into the next's, so that the step between their texels shows as no line.
 */
#define DIRECTIONAL_SHADOW_BLEND 0.1

/**
 * @brief Finds the fragment in one of the light's cascades.
 * @param coord The fragment's place in the cascade's shadow map, and its depth there.
 * @param edge How far in the fragment lies from the nearest edge of the cascade's square, past the
 * margin that its 3x3 kernel needs, as a fraction of the square.
 * @return True if the cascade holds the fragment and its kernel.
 */
bool directionalShadowCascade(in int index, in int c, in vec3 position, in vec3 normal,
                              in vec2 size, out vec3 coord, out float edge) {

  // offset along the normal by a texel, so that a lit surface clears its own depth
  const float texel = directionalLights[index].texels[c / 4][c % 4];
  const vec4 clip = directionalLights[index].shadows[c] * vec4(position + normal * texel, 1.0);

  coord = vec3(clip.x * 0.5 + 0.5, 0.5 - clip.y * 0.5, clip.z);
  edge = min(min(coord.x, coord.y), min(1.0 - coord.x, 1.0 - coord.y)) - size.x * 2.0;

  return edge >= 0.0;
}

/**
 * @brief Samples one of the light's cascades with a 3x3 PCF kernel.
 * @return The fraction of the fragment that the light reaches.
 */
float sampleDirectionalCascade(in int index, in int c, in vec3 coord, in vec2 size) {

  const float layer = float(directionalLights[index].layer + c);

  float lit = 0.0;
  for (int x = -1; x <= 1; x++) {
    for (int y = -1; y <= 1; y++) {
      lit += texture(textureDirectionalShadows, vec4(coord.xy + vec2(x, y) * size, layer, coord.z));
    }
  }

  return lit / 9.0;
}

/**
 * @brief Samples a directional light's shadow maps, in the first, and so the sharpest, of its
 * cascades that holds the fragment, faded into the next across the outer edge of its square.
 * @details The light is read where it lies in the uniforms, by its index, and never copied: a copy
 * of its eight cascades' matrices, indexed by a cascade that the loop finds as it runs, is kept in
 * memory rather than registers, for every fragment, and cost the frame four times over.
 * @return The fraction of the fragment that the light reaches.
 */
float sampleDirectionalShadow(in int index, in CommonVertex v) {

  const int cascades = directionalLights[index].cascades;
  if (cascades == 0) {
    return 1.0;
  }

  const vec2 size = 1.0 / vec2(textureSize(textureDirectionalShadows, 0).xy);
  const vec3 normal = normalize(v.modelNormal);

  for (int c = 0; c < cascades; c++) {

    vec3 coord;
    float edge;
    if (!directionalShadowCascade(index, c, v.modelPosition, normal, size, coord, edge)) {
      continue;
    }

    float lit = sampleDirectionalCascade(index, c, coord, size);

    const float blend = edge / DIRECTIONAL_SHADOW_BLEND;
    if (blend < 1.0 && c + 1 < cascades) {

      vec3 next;
      float nextEdge;
      if (directionalShadowCascade(index, c + 1, v.modelPosition, normal, size, next, nextEdge)) {
        lit = mix(sampleDirectionalCascade(index, c + 1, next, size), lit, blend);
      }
    }

    return lit;
  }

  return 1.0;
}
#endif

#if defined(BINDING_SAMPLER_CLOUD_SHADOWS)
/**
 * @brief Samples the map of the clouds' shadows where the line from the point toward the light that
 * it was drawn along crosses the plane of their bases, once, and with no derivatives, as the lights
 * that read it may be skipped by their neighbors.
 * @param strength How much of their shadows the clouds cast in the light.
 * @return The fraction of the light that the clouds pass to the point: what the map holds, but the
 * more of it the higher the point is within them, and all of it above them.
 */
float sampleCloudShadow(in vec3 position, in float strength) {

  const vec2 plane = position.xy + cloudShadowProjection.xy * (cloudShadowProjection.z - position.z);
  const float lit = textureLod(textureCloudShadows, (plane - cloudShadowMap.xy) * cloudShadowMap.zw, 0.0).r;

  const float beneath = clamp(1.0 - (position.z - cloudShadowProjection.z) * cloudShadowProjection.w, 0.0, 1.0);

  return mix(1.0, lit, strength * beneath);
}
#endif

/**
 * @brief Accumulates diffuse, specular, and shadowing from the directional lights, linear.
 */
void fragmentDirectionalLighting(in CommonVertex v, inout CommonFragment f) {

  bool isBlend = bool(material.surface & SURF_MASK_BLEND);
  bool isLiquid = bool(material.surface & SURF_LIQUID);
  bool isStage = bool(material.flags != STAGE_NONE);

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
    shadow *= sampleDirectionalShadow(i, v);
    if (shadow <= 0.0) {
      continue;
    }
#endif

    const vec3 color = directionalLightColor(i);

    f.diffuse += color * lambert * shadow;
    f.specular += blinnPhong(color * shadow, dir, f);
  }
}

/**
 * @brief Samples the material's normal and specular maps for the fragment, its specular color
 * decoded to linear.
 */
void sampleFragmentMaterial(in CommonVertex v, inout CommonFragment f) {

  if ((material.flags & STAGE_LIGHTING_FLAT) == STAGE_LIGHTING_FLAT) {
    f.normalSample = normalize(v.normal);
    f.specularSample = vec4(f.diffuseSample.rgb, pow(1.0 + material.specularity, 4.0));
  } else {
    f.normalSample = sampleMaterialNormal(f.parallax, mat3(v.tangent, v.bitangent, v.normal));
    f.specularSample = sampleMaterialSpecular(f.parallax);
  }

  // the specular color reflects linear light
  f.specularSample.rgb = lightToLinear(f.specularSample.rgb);
}

/**
 * @brief Computes full fragment lighting, blending down to vertex lighting as
 * fragment.viewDist approaches lightingDistance. Directional lights reach every fragment, near
 * or far, so they are never blended down.
 */
void fragmentLightingLod(in CommonVertex v, inout CommonFragment f) {

  const float lightingLod = clamp((f.viewDist - lightingDistance) / LIGHTING_LOD_BLEND_DIST, 0.0, 1.0);

  if (lightingLod >= 1.0) {
    f.ambient = v.ambient;
    f.diffuse = v.diffuse;
    f.specular = vec3(0.0);

    if (numDirectionalLights > 0) {
      sampleFragmentMaterial(v, f);
      fragmentDirectionalLighting(v, f);
    }
    return;
  }

  sampleFragmentMaterial(v, f);

  float angle = randomAngle(v.modelPosition);
  f.shadowSinCos = vec2(sin(angle), cos(angle));

  fragmentLighting(v, f);

  f.ambient = mix(f.ambient, v.ambient, lightingLod);
  f.diffuse = mix(f.diffuse, v.diffuse, lightingLod);
  f.specular *= 1.0 - lightingLod;

  fragmentDirectionalLighting(v, f);
}
#endif
