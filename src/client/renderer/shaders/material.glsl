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

#define SURF_SLICK      0x2
#define SURF_SKY        0x4
#define SURF_LIQUID     0x8
#define SURF_BLEND_33   0x10
#define SURF_BLEND_66   0x20
#define SURF_BLEND_100  0x40
#define SURF_NO_DRAW    0x80
#define SURF_HINT       0x100
#define SURF_SKIP       0x200
#define SURF_ALPHA_TEST 0x400
#define SURF_PHONG      0x800
#define SURF_MATERIAL   0x1000
#define SURF_PORTAL     0x2000
#define SURF_REFLECT    0x4000

#define SURF_MASK_SUBVIEW     (SURF_PORTAL | SURF_REFLECT)
#define SURF_MASK_BLEND       (SURF_BLEND_33 | SURF_BLEND_66 | SURF_BLEND_100)
#define SURF_MASK_TRANSLUCENT (SURF_MASK_BLEND | SURF_ALPHA_TEST | SURF_MATERIAL)

#define STAGE_NONE          (0)
#define STAGE_TEXTURE       (1 << 0)
#define STAGE_BLEND         (1 << 1)
#define STAGE_COLOR         (1 << 2)
#define STAGE_SCROLL_S      (1 << 3)
#define STAGE_SCROLL_T      (1 << 4)
#define STAGE_SCALE_S       (1 << 5)
#define STAGE_SCALE_T       (1 << 6)
#define STAGE_ROTATE        (1 << 7)
#define STAGE_STRETCH       (1 << 8)
#define STAGE_PULSE         (1 << 9)
#define STAGE_ANIMATION     (1 << 10)
#define STAGE_ANIM_LERP     (1 << 11)
#define STAGE_TERRAIN       (1 << 12)
#define STAGE_DIRTMAP       (1 << 13)
#define STAGE_ENVMAP        (1 << 14)
#define STAGE_WARP          (1 << 15)
#define STAGE_LIGHTING      (1 << 16)
#define STAGE_LIGHTING_FLAT (1 << 17)
#define STAGE_EMISSIVE      (1 << 18)
#define STAGE_FLARE         (1 << 19)
#define STAGE_SHELL         (1 << 20)

#define STAGE_PORTAL        (1 << 21)
#define STAGE_REFLECT    (1 << 22)

#define STAGE_MASK_SUBVIEW  (STAGE_PORTAL | STAGE_REFLECT)

#define STAGE_FADE          (1 << 24)
#define STAGE_ENVMAP_SKY    (1 << 25)
#define STAGE_DETAIL        (1 << 26)
#define STAGE_DRAW          (1 << 30)

const float PI = 3.141592653589793115997963468544185161590576171875;
const float TWO_PI = PI * 2.0;

const float DIRTMAP[8] = float[](0.125, 0.250, 0.375, 0.500, 0.625, 0.750, 0.875, 1.000);

/**
 * @brief Defines the shared sampler bindings for the lit-material shader family.
 * @remarks Fragment stages declare and sample the full family (material,
 * shadow atlas, voxel/sky, stage). Vertex stages only ever sample the voxel
 * caustics/occlusion and sky textures (see ambientLight(), vertexCaustics()
 * in light.glsl) -- they get their own compact 0..2 numbering here so their
 * descriptor set's bindings stay contiguous from zero, satisfying both
 * Vulkan's descriptor-type consistency and SDL_shadercross's contiguous-
 * binding requirement for MSL/DXIL translation. Fragment-only samplers
 * (material, shadow atlas, stage, stage next) are not declared at all for
 * vertex stages, rather than relying on dead-code elimination.
 */
#if defined(FRAGMENT_SHADER)
  #define BINDING_SAMPLER_MATERIAL        0
  #define BINDING_SAMPLER_SHADOW_ATLAS_0  1
  #define BINDING_SAMPLER_SHADOW_ATLAS_1  2
  #define BINDING_SAMPLER_SHADOW_ATLAS_2  3
  #define BINDING_SAMPLER_SHADOW_ATLAS_3  4
  #define BINDING_SAMPLER_SHADOW_ATLAS_4  5
  #define BINDING_SAMPLER_SHADOW_ATLAS_5  6
  #define BINDING_SAMPLER_VOXEL_CAUSTICS  7
  #define BINDING_SAMPLER_VOXEL_OCCLUSION 8
  #define BINDING_SAMPLER_SKY             9
  #define BINDING_SAMPLER_STAGE           10
  #define BINDING_SAMPLER_STAGE_NEXT      11
#elif defined(VERTEX_SHADER)
  #define BINDING_SAMPLER_VOXEL_CAUSTICS  0
  #define BINDING_SAMPLER_VOXEL_OCCLUSION 1
  #define BINDING_SAMPLER_SKY             2
#else
  #error "Define VERTEX_SHADER or FRAGMENT_SHADER when compiling shaders."
#endif

/**
 * @brief Defines the shared storage buffer bindings for lights and voxel clusters.
 * @remarks Including files must define BINDING_STORAGE_NUM_ACTIVE_SAMPLERS first.
 */
#define BINDING_STORAGE_BSP_LIGHTS           (BINDING_STORAGE_NUM_ACTIVE_SAMPLERS + 0)
#define BINDING_STORAGE_DYNAMIC_LIGHTS       (BINDING_STORAGE_NUM_ACTIVE_SAMPLERS + 1)
#define BINDING_STORAGE_VOXEL_LIGHT_DATA     (BINDING_STORAGE_NUM_ACTIVE_SAMPLERS + 2)
#define BINDING_STORAGE_VOXEL_LIGHT_INDICES  (BINDING_STORAGE_NUM_ACTIVE_SAMPLERS + 3)

#if defined(FRAGMENT_SHADER)
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_MATERIAL) uniform sampler2DArray textureMaterial;

/**
 * @brief Declares the six shadow atlas face samplers.
 */
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SHADOW_ATLAS_0) uniform sampler2DShadow textureShadowAtlas0;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SHADOW_ATLAS_1) uniform sampler2DShadow textureShadowAtlas1;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SHADOW_ATLAS_2) uniform sampler2DShadow textureShadowAtlas2;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SHADOW_ATLAS_3) uniform sampler2DShadow textureShadowAtlas3;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SHADOW_ATLAS_4) uniform sampler2DShadow textureShadowAtlas4;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SHADOW_ATLAS_5) uniform sampler2DShadow textureShadowAtlas5;

#endif

/**
 * @brief Declares the voxel caustics and occlusion volumes.
 */
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_VOXEL_CAUSTICS)  uniform sampler3D textureVoxelCaustics;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_VOXEL_OCCLUSION) uniform sampler3D textureVoxelOcclusion;

/**
 * @brief Declares the sky cubemap sampler.
 */
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_SKY) uniform samplerCube textureSky;

#if defined(FRAGMENT_SHADER)
/**
 * @return The sky's color in the direction, as the sky is drawn there, tinted, veiled and hazed
 * toward the horizon, without the sun's disc: its cubemap is addressed with x mirrored (see
 * skyProjection).
 */
vec3 skyColorToward(in vec3 dir) {
  const vec3 sky = skyLight(texture(textureSky, vec3(-dir.x, dir.y, dir.z)).rgb, dir);
  return mix(sky, fogColor.rgb, skyFogFactor(dir));
}

/**
 * @return The sky's color behind a point, along the line of sight from the eye. The world fades into
 * it at the horizon, so it must be hazed as sky_fs hazes it, or the far land stands out against the
 * sky behind it.
 */
vec3 skyColor(in vec3 position) {
  return skyColorToward(normalize(position - viewOrigin()));
}

/**
 * @brief The share of the light that a pane of glass reflects of what stands straight before it: 4% at
 * each of its two faces.
 */
#define GLASS_REFLECTANCE 0.08

/**
 * @return The sky as a pane of glass at the point reflects it to the eye, and in alpha how much of it: a
 * little of what stands straight before the glass, and all of it along the glass, by Schlick's law. Its two
 * faces reflect alike, so the normal may point to either.
 */
vec4 skyReflection(in vec3 position, in vec3 normal) {
  const vec3 dir = normalize(position - viewOrigin());
  const vec3 n = faceforward(normalize(normal), dir, normal);
  const float c = clamp(1.0 + dot(n, dir), 0.0, 1.0);
  return vec4(skyColorToward(reflect(dir, n)), mix(GLASS_REFLECTANCE, 1.0, c * c * c * c * c));
}
#endif

/**
 * @brief Declares the shared material and stage uniform block.
 * @remarks Field order must stay std140-compatible with RenderMaterialUniforms.
 */
layout (std140, set = UNIFORM_SET, binding = BINDING_UNIFORMS_MATERIAL) uniform materialBlock {

  /**
   * @brief The stage color.
   */
  vec4 color;

  /**
   * @brief The stage texture coordinate origin for rotations and stretches.
   */
  vec2 stOrigin;

  /**
   * @brief The stage stretch amplitude and frequency.
   */
  vec2 stretch;

  /**
   * @brief The stage scroll rate.
   */
  vec2 scroll;

  /**
   * @brief The stage scale factor.
   */
  vec2 scale;

  /**
   * @brief The stage terrain blending floor and ceiling.
   */
  vec2 terrain;

  /**
   * @brief The stage warp rate and intensity.
   */
  vec2 warp;

  /**
   * @brief The material surface flags (SURF_*).
   */
  int surface;

  /**
   * @brief The material alpha test threshold.
   */
  float alphaTest;

  /**
   * @brief The material roughness.
   */
  float roughness;

  /**
   * @brief The material hardness.
   */
  float hardness;

  /**
   * @brief The material specularity: the sharpness of its highlight, which the specularmap's
   * alpha scales per texel (see sampleMaterialSpecular).
   */
  float specularity;

  /**
   * @brief The material parallax.
   */
  float parallax;

  /**
   * @brief The height in the heightmap at which the face itself lies: what is higher rises above
   * it, and what is lower sinks below it.
   */
  float parallaxPlane;

  /**
   * @brief The stage flags.
   */
  int flags;

  /**
   * @brief The stage alpha pulse.
   */
  float pulse;

  /**
   * @brief Per-stage pulse drift offset in seconds.
   */
  float drift;

  /**
   * @brief The stage rotation rate in radians per second.
   */
  float rotate;

  /**
   * @brief The stage dirtmap intensity.
   */
  float dirtmap;

  /**
   * @brief The stage lighting intensity.
   */
  float lighting;

  /**
   * @brief The stage emissive intensity. Adds unlit stage color to output.
   */
  float emissive;

  /**
   * @brief The animation lerp factor [0, 1] between current and next frame.
   */
  float lerp;

  /**
   * @brief The stage shell radius.
   */
  float shell;

  /**
   * @brief The amount by which the normalmap moves an envmapped subview.
   */
  float envmap;

  /**
   * @brief The stage fade distances: full strength within fadeNear, gone beyond fadeFar.
   */
  float fadeNear, fadeFar;

  /**
   * @brief The stage color and alpha that leave the destination unchanged under the stage's blend
   * function, which the fog and a fading stage approach. A negative neutralColor means none exists.
   */
  float neutralColor, neutralAlpha;

  /**
   * @brief A detail stage's map: the world position of its north-west corner, and the share of the map that a world unit is.
   */
  float detailX, detailY, detailScale;

#if defined(MATERIAL_TINTS)
  /**
   * @brief Per-entity tint colors for player-skin colorization (mesh only).
   */
  vec4 tintColors[3];
#endif
} material;

#if defined(FRAGMENT_SHADER)
/**
 * @brief The material stage texture, and its next animation frame.
 */
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_STAGE)      uniform sampler2D textureStage;
layout (set = SAMPLER_SET, binding = BINDING_SAMPLER_STAGE_NEXT) uniform sampler2D textureStageNext;
#endif

/**
 * @return The alpha of a surface by its flags: a third or two thirds, if it blends so, or opaque.
 */
float surfaceAlpha(in int surface) {

  if ((surface & SURF_BLEND_33) == SURF_BLEND_33) {
    return 0.33;
  }

  return (surface & SURF_BLEND_66) == SURF_BLEND_66 ? 0.66 : 1.0;
}

/**
 * @brief Applies vertex-position adjustments for shell stages.
 */
void stageTransform(inout vec3 position, inout vec3 normal, inout vec3 tangent, inout vec3 bitangent) {

  if ((material.flags & STAGE_SHELL) == STAGE_SHELL) {
	  position += normal * material.shell;
  }
}

/**
 * @brief Applies per-stage vertex color and texture coordinate transforms.
 * @param inPosition The vertex position as supplied, for terrain blending.
 * @param position The vertex position in model space, after the stage transform.
 * @param normal The vertex normal in model space, after the stage transform.
 * @param viewModel The model to view matrix.
 * @details An envmapped texture takes its coordinates from the reflection of the eye about the
 * vertex normal, in model space, as Quake III's `tcGen environment` does: the reflection then
 * holds still while the view turns, and slides across the surface as the eye moves around it.
 * Model space is Quake's, so the reflection's left and up axes map to the coordinates. An
 * envmapped subview keeps the face's coordinates, since it reads the normalmap through them.
 */
void stageVertex(in vec3 inPosition, in vec3 position, in vec3 normal, in mat4 viewModel, inout CommonVertex vertex) {

  bool envmap = (material.flags & STAGE_ENVMAP) == STAGE_ENVMAP &&
                (material.flags & STAGE_MASK_SUBVIEW) == 0;

  if (envmap) {
    vec3 eye = inverse(viewModel)[3].xyz;
    vec3 viewer = normalize(eye - position);
    vec3 n = normalize(normal);
    vec3 reflected = n * 2.0 * dot(n, viewer) - viewer;
    vertex.diffusemap = vec2(0.5 + reflected.y * 0.5, 0.5 - reflected.z * 0.5);
  }

  if ((material.flags & STAGE_STRETCH) == STAGE_STRETCH) {
	  float p = 1.0 + sin(ticks * .001 * material.stretch.y * PI) * material.stretch.x * .5;

	  mat2 matrix;
	  vec2 translate;
	  matrix[0][0] = p;
	  matrix[1][0] = 0;
	  translate[0] = material.stOrigin.x - material.stOrigin.x * p;

	  matrix[0][1] = 0;
	  matrix[1][1] = p;
	  translate[1] = material.stOrigin.y - material.stOrigin.y * p;

	  vertex.diffusemap[0] = vertex.diffusemap[0] * matrix[0][0] + vertex.diffusemap[1] * matrix[1][0] + translate[0];
	  vertex.diffusemap[1] = vertex.diffusemap[0] * matrix[0][1] + vertex.diffusemap[1] * matrix[1][1] + translate[1];
  }

  if ((material.flags & STAGE_ROTATE) == STAGE_ROTATE) {
	  float theta = ticks * 0.001 * material.rotate * TWO_PI;
    vec2 stOrigin = envmap ? vec2(0.5) : material.stOrigin;

	  vertex.diffusemap = vertex.diffusemap - stOrigin;
	  vertex.diffusemap = mat2(cos(theta), -sin(theta), sin(theta),  cos(theta)) * vertex.diffusemap;
	  vertex.diffusemap = vertex.diffusemap + stOrigin;
  }

  if ((material.flags & STAGE_SCROLL_S) == STAGE_SCROLL_S) {
    vertex.diffusemap.s += material.scroll.s * ticks * 0.001;
  }

  if ((material.flags & STAGE_SCROLL_T) == STAGE_SCROLL_T) {
    vertex.diffusemap.t += material.scroll.t * ticks * 0.001;
  }

  if ((material.flags & STAGE_SCALE_S) == STAGE_SCALE_S) {
    vertex.diffusemap.s *= material.scale.s;
  }

  if ((material.flags & STAGE_SCALE_T) == STAGE_SCALE_T) {
    vertex.diffusemap.t *= material.scale.t;
  }

  if ((material.flags & STAGE_COLOR) == STAGE_COLOR) {
	  vertex.color = material.color;
  }

  if ((material.flags & STAGE_PULSE) == STAGE_PULSE) {
	  vertex.color.a *= (sin((ticks * .001 + material.drift) * material.pulse * PI) + 1.0) * .5;
  }

  if ((material.flags & STAGE_TERRAIN) == STAGE_TERRAIN) {
	  float z = clamp(inPosition.z, material.terrain.x, material.terrain.y);
	  vertex.color.a *= (z - material.terrain.x) / (material.terrain.y - material.terrain.x);
  }

  if ((material.flags & STAGE_DIRTMAP) == STAGE_DIRTMAP) {
	  int index = int(inPosition.x) + int(inPosition.y) + int(inPosition.z);
	  vertex.color.a *= DIRTMAP[index % DIRTMAP.length()] * material.dirtmap;
  }
}

#if defined(FRAGMENT_SHADER)
/**
 * @brief Samples the diffuse material layer.
 */
vec4 sampleMaterialDiffuse(in vec2 texcoord) {
  return texture(textureMaterial, vec3(texcoord, 0));
}

/**
 * @brief Samples and transforms the material normal map.
 */
vec3 sampleMaterialNormal(in vec2 texcoord, in mat3 tbn) {
  vec3 normalmap = texture(textureMaterial, vec3(texcoord, 1)).xyz * 2.0 - 1.0;
  vec3 roughness = vec3(vec2(material.roughness), 1.0);
  return normalize(tbn * (normalmap * roughness));
}

/**
 * @brief Samples the specular map with Toksvig filtering.
 * @return The specular color in rgb, and the Blinn exponent in w.
 * @details The map's rgb is the specular color, scaled by the material's hardness. Its alpha is the
 * gloss: it scales the material's specularity, so that the exponent is
 * `(1 + specularity * alpha)^4`, and one texture can hold metal, lacquer, linen and rubber, each
 * with a highlight of its own sharpness. The material's specularity is the sharpest, at alpha 1.
 * An opaque map, a JPEG's or one that the renderer derives from the diffusemap, shines at the
 * material's specularity throughout, as every map did before the alpha was read. The alpha is in
 * the sample that the color is, so the gloss costs no fetch: it is filtered and mipmapped with
 * the color, and Toksvig then lowers the exponent it gives where the normalmap varies, as far as it does
 * in the mip level that is on the screen: the ripples of water that a pixel far below spans average to a
 * normal that hardly tilts, and under a sharp highlight it flips the pixel from bright to dark each frame.
 */
vec4 sampleMaterialSpecular(in vec2 texcoord) {
  const vec4 texel = texture(textureMaterial, vec3(texcoord, 2));

  vec4 specularmap;
  specularmap.rgb = texel.rgb * material.hardness;

  vec3 roughness = vec3(vec2(material.roughness), 1.0);
  vec3 normalmap0 = (textureLod(textureMaterial, vec3(texcoord, 1), 0.0).xyz * 2.0 - 1.0) * roughness;
  const float lod = max(1.0, textureQueryLod(textureMaterial, texcoord).x);
  vec3 normalmap1 = (textureLod(textureMaterial, vec3(texcoord, 1), lod).xyz * 2.0 - 1.0) * roughness;

  float power = pow(1.0 + material.specularity * texel.a, 4.0);
  specularmap.w = power * min(toksvigGloss(normalmap0, power), toksvigGloss(normalmap1, power));

  return specularmap;
}

/**
 * @brief Samples the material heightmap.
 */
float sampleMaterialHeightmap(in vec2 texcoord, in float lod) {
  return textureLod(textureMaterial, vec3(texcoord, 1), lod).w;
}

/**
 * @brief Samples the material displacement map.
 */
float sampleMaterialDisplacement(in vec2 texcoord, in float lod) {
  return 1.0 - sampleMaterialHeightmap(texcoord, lod);
}

/**
 * @brief Samples the active material stage texture.
 */
vec4 sampleMaterialStage(in vec2 texcoord) {
  if ((material.flags & STAGE_ANIM_LERP) == STAGE_ANIM_LERP) {
    return mix(texture(textureStage, texcoord), texture(textureStageNext, texcoord), material.lerp);
  }
  return texture(textureStage, texcoord);
}

/**
 * @brief A hash of a lattice point, from PCG: the same on every GPU, and in the offline look's numpy.
 */
uint detailHash(in ivec2 cell) {
  uvec2 q = uvec2(cell) * 1664525u + 1013904223u;
  q.x += q.y * 1664525u;
  q.y += q.x * 1664525u;
  q ^= q >> 16u;
  q.x += q.y * 1664525u;
  q.y += q.x * 1664525u;
  q ^= q >> 16u;
  return q.x ^ q.y;
}

/**
 * @brief Value noise from 0 to 1, smooth, with features about a unit across, and no repeat.
 */
float detailNoise(in vec2 p) {
  const vec2 f = fract(p);
  const ivec2 c = ivec2(floor(p));
  const vec2 u = f * f * (3.0 - 2.0 * f);
  const float a = float(detailHash(c) >> 8u) * (1.0 / 16777216.0);
  const float b = float(detailHash(c + ivec2(1, 0)) >> 8u) * (1.0 / 16777216.0);
  const float d = float(detailHash(c + ivec2(0, 1)) >> 8u) * (1.0 / 16777216.0);
  const float e = float(detailHash(c + ivec2(1, 1)) >> 8u) * (1.0 / 16777216.0);
  return mix(mix(a, b, u.x), mix(d, e, u.x), u.y);
}

/**
 * @brief Samples one of the two tiles that a detail stage's texture holds, the gravel above and the rock below, each repeating at its own scale.
 * @details The repeat is taken by hand, so that the gradients are of the coordinate as it runs on, and the filter does not meet the seam, which a half
 * texel's inset keeps from the other tile.
 * @param q The coordinate, in tiles.
 * @param row 0 for the gravel, 1 for the rock.
 */
vec3 detailTile(in vec2 q, in float row) {
  // the inset is half a texel of the mip that the filter reads, or the filter, which blurs over more than a texel in the distance, reaches the other tile
  const vec2 dx = dFdx(q), dy = dFdy(q);
  const float level = log2(max(max(length(dx), length(dy)) * 1024.0, 1.0));
  const float inset = 0.5 * exp2(level) / 1024.0;
  const vec2 f = clamp(fract(q), vec2(inset), vec2(1.0 - inset));
  return textureGrad(textureStage, vec2(f.x, (f.y + row) * 0.5), dx * vec2(1.0, 0.5), dy * vec2(1.0, 0.5)).rgb;
}

/**
 * @brief The ground's detail near the eye, from the painter's detail map (`terrainfu detailmap`): road edges, a worn verge, ruts.
 * @details The map's red is the road's half width, a sixteenth of a unit a step (the widest road in reach of the pixel, so that it is plain at the road's
 * edge, and large at a square or a junction), its green the direction, its blue the road's edge as a signed distance (128 at the edge, a quarter of a unit a
 * step, more inside the road), and its alpha the distance to the nearest hedge or wall. The distance is filtered, which a signed one survives where an
 * unsigned one would round off its kink. The road is the stage's own texture, whose colors the season's material chooses; it is modulated, never tinted.
 * @return The stage's color, with its cover in alpha, to be blended over the ground by `src_alpha one_minus_src_alpha`.
 */
vec4 detailStage(in vec3 modelPosition, in vec3 modelNormal) {

  const vec2 uv = vec2(modelPosition.x - material.detailX, material.detailY - modelPosition.y) * material.detailScale;
  const vec2 p = modelPosition.xy;

  // every sample is taken before the map's edge is tested, for the derivatives' sake
  const vec2 inside = clamp(uv, vec2(0.0), vec2(1.0));
  const vec4 filtered = texture(textureStageNext, inside);

  // the edge is not a ruler's: moved by a noise of a few decimeters at two scales, which also hides the stair of the painting
  const float wander = (detailNoise(p * 1.7) - 0.5) * 0.5 + (detailNoise(p * 0.45 + 17.0) - 0.5) * 0.9;
  const float painted = (filtered.b * 255.0 - 128.0) * 0.25;
  const float edge = painted + wander;
  const float width = max(fwidth(edge), 0.02);
  const float half_width = filtered.r * 255.0 / 16.0;

  const float road = smoothstep(-width, width, edge);

  // tufts of the verge bite into the road's edge, and the verge itself is patchy
  const float tufts = detailNoise(p * 3.1 + 5.0);
  const float verge = smoothstep(-2.4 + 1.6 * tufts, -0.2 + 0.6 * tufts, edge) * (1.0 - road) * (0.3 + 0.7 * detailNoise(p * 0.9 + 9.0));

  // the stage's texture, at two scales that do not divide each other, the second turned, so that it does not repeat in any way that the eye can find
  const vec3 gravel = detailTile(p * 0.233, 0.0);
  const vec3 broad = detailTile(vec2(p.y, -p.x) * 0.0617 + 0.31, 0.0);
  const float light = 0.65 + 0.7 * dot(broad, vec3(0.333));
  vec3 color = gravel * light;

  // two ruts, a meter and a half apart about the road's middle, and always that far apart: the pair wanders together, by one slow noise. The coordinate across
  // the road is signed by the edge's gradient against the road's normal, which the map's direction gives. Each rut is a soft band, faintly darker than the
  // gravel and strong here and gone there; none where the road is a square or a junction, whose half width is large. A side road has patchy grass between
  // them, in the verge's own muted green.
  const vec2 texel = 1.0 / vec2(textureSize(textureStageNext, 0));
  const float rise = texture(textureStageNext, inside + vec2(texel.x, 0.0)).b - texture(textureStageNext, inside - vec2(texel.x, 0.0)).b;
  const float run = texture(textureStageNext, inside - vec2(0.0, texel.y)).b - texture(textureStageNext, inside + vec2(0.0, texel.y)).b;
  const float bearing = float(floor(filtered.g * 255.0 + 0.5)) * (3.14159265 / 256.0);
  const vec2 normal = vec2(-sin(bearing), cos(bearing));
  const float across = (half_width - painted) * (dot(vec2(rise, run), normal) > 0.0 ? -1.0 : 1.0) - 0.4 * (detailNoise(p * 0.11 + 3.0) - 0.5);
  const float lane = 1.0 - smoothstep(3.6, 5.0, half_width);
  const float rutsLeft = 1.0 - smoothstep(0.0, 0.3, abs(across + 0.75));
  const float rutsRight = 1.0 - smoothstep(0.0, 0.3, abs(across - 0.75));
  const float use = smoothstep(0.25, 0.65, detailNoise(p * 0.07 + 41.0));
  const float ruts = max(rutsLeft, rutsRight) * use * lane * road;
  const float patches = smoothstep(0.45, 0.7, detailNoise(p * 0.8 + 71.0)) * smoothstep(0.3, 0.6, detailNoise(p * 0.13 + 5.0));
  const float strip = (1.0 - smoothstep(0.25, 0.65, abs(across))) * (1.0 - smoothstep(3.4, 3.8, half_width)) * lane * road * patches;
  color *= 1.0 - 0.13 * ruts;
  color = mix(color, color * vec3(0.72, 0.8, 0.5), 0.6 * strip);

  // the verge is the same ground, worn and darker, with the grass coming up through it
  color = mix(color, color * vec3(0.72, 0.8, 0.5), verge * 0.9);

  float alpha = max(road * 0.95, verge * 0.55);
  alpha *= step(0.0, uv.x) * step(uv.x, 1.0) * step(0.0, uv.y) * step(uv.y, 1.0);

  // the foot of a hedge or a wall, from the map's alpha, its distance to the line: a soft darkening of the ground a meter or two to either side, with no hard
  // edge, for the hedge's models and the grass to stand in
  const float line = filtered.a * 255.0 * 0.25;
  const float lean = (detailNoise(p * 0.7 + 83.0) - 0.5) * 1.6;
  const float foot = (1.0 - smoothstep(1.0 + lean, 3.0 + lean, line)) * (1.0 - step(60.0, line));
  color = mix(color, gravel * vec3(0.3, 0.27, 0.19), foot);
  alpha = max(alpha, foot * 0.4);

  // bare rock on the steep face, from the geometry's own slope (so it keeps to the face and is as crisp as the ground's triangles): from about 27 degrees,
  // wholly by 42, where the painter's bare chalk is, which it covers. The rock is the stage's second tile, laid from the side: by the height and along the
  // face, in the two upright planes, each by how squarely the face stands to it, so that it is not stretched down a steep face as it is from above. Its
  // layers run level. A broad pass of it at another scale, and a patchy darkening, keep it from being even.
  const vec3 n = normalize(modelNormal);
  // the edge is ragged, but only as far as a narrow band about the rock's own border: the noise is held to a few hundredths of the slope, so that no fleck of it
  // reaches down a plain hillside, whose field is not rock at any slope that a plow works. From about 35 degrees, wholly by 45
  const float ragged = clamp((detailNoise(p * 0.6 + 23.0) - 0.5) * 0.05 + (detailNoise(p * 2.7 + 5.0) - 0.5) * 0.04 + (detailNoise(p * 9.0 + 71.0) - 0.5) * 0.03, -0.035, 0.035);
  const float steep = smoothstep(0.82, 0.70, n.z + ragged);
  vec2 side = pow(abs(n.xy), vec2(4.0));
  side /= side.x + side.y + 0.0001;
  const float tile = 0.2, wide = 0.043;
  const vec2 along = vec2(mix(p.y, p.x, side.x), modelPosition.z);
  // laid from above where the face is gently sloped, as stone is on a hillside, and from the side as it steepens
  const float above = smoothstep(0.5, 0.8, n.z);
  const vec3 rockFine = mix(mix(detailTile(vec2(p.x, modelPosition.z) * tile, 1.0), detailTile(vec2(p.y, modelPosition.z) * tile, 1.0), side.x), detailTile(p * tile, 1.0), above);
  const vec3 rockWide = mix(mix(detailTile(vec2(p.x, modelPosition.z) * wide + 0.37, 1.0), detailTile(vec2(p.y, modelPosition.z) * wide + 0.37, 1.0), side.x), detailTile(p * wide + 0.37, 1.0), above);
  const float patchy = 0.6 * detailNoise(p * 0.35 + 61.0) + 0.4 * detailNoise(vec2(p.x + p.y, modelPosition.z) * 0.9 + 37.0);

  // the texture's grain, stretched in contrast, in a warm gray, as the chalk country's stone
  const float grain = dot(rockFine, vec3(0.333));
  vec3 rock = vec3(0.62, 0.57, 0.5) * (0.3 + 1.5 * grain) * (0.65 + 0.7 * dot(rockWide, vec3(0.333)));

  // ledges: level strata, warped along the face, each darkest at its foot under a lighter lip; and cracks, thin dark lines that wander down it
  const float warp = 2.0 * detailNoise(vec2(along.x * 0.17, modelPosition.z * 0.05) + 13.0);
  const float strata = fract(modelPosition.z * 0.2 + warp + 0.5 * detailNoise(vec2(along.x * 0.3, 3.0)));
  const float broken = smoothstep(0.4, 0.62, detailNoise(vec2(along.x * 0.33, modelPosition.z * 0.27) + 29.0));
  const float ledge = (smoothstep(0.0, 0.05, strata) * (1.0 - smoothstep(0.05, 0.12, strata)) * 0.55 + smoothstep(0.9, 1.0, strata) * 0.4) * broken;
  const float c1 = 1.0 - smoothstep(0.0, 0.012, abs(detailNoise(vec2(along.x * 0.8 + 0.3 * modelPosition.z, modelPosition.z * 0.35) + 91.0) - 0.5));
  const float c2 = 1.0 - smoothstep(0.0, 0.018, abs(detailNoise(vec2(along.x * 2.1, modelPosition.z * 1.3) + 47.0) - 0.5));
  rock *= 1.0 - 0.5 * ledge;
  rock *= 1.0 - 0.55 * max(c1, 0.6 * c2);
  rock *= 0.8 + 0.4 * patchy;

  // its edge breaks up: the rock takes over from the ground early, so that the ground's own shade does not show at the edge
  // the stage's color, which sets the road's tone to the ground's, is not the rock's
  color = mix(color, rock / max(material.color.rgb, vec3(0.05)), steep);
  alpha = max(alpha, smoothstep(0.05, 0.5, steep));

  return vec4(color, alpha);
}

/**
 * @brief Samples the material tint map, which is empty for a material without its layer.
 */
vec4 sampleMaterialTint(in vec2 texcoord) {

  if (textureSize(textureMaterial, 0).z < 4) {
    return vec4(0.0);
  }

  return texture(textureMaterial, vec3(texcoord, 3));
}

/**
 * @brief Fogs and fades a material stage's color, which is drawn over the fogged base.
 * @param color The stage's color, in and out.
 * @param viewDist The fragment's distance from the eye.
 * @param modelPosition The fragment's position in model space, by which the horizon is found.
 */
void fogMaterialStage(inout vec4 color, in float viewDist, in vec3 modelPosition) {

  // a stage is drawn over the fogged base, so the fog takes its part of it, as a fading stage's
  // distance does, by approaching the value that leaves the destination as it is, which the
  // blend function decides: scaling its color alone would darken the base under an alpha blend,
  // and blacken it under a multiplicative one
  const float fog = fogFactor(viewDist, modelPosition), horizon = horizonFactor(modelPosition);

  float fade = 1.0;
  if ((material.flags & STAGE_FADE) == STAGE_FADE) {
    fade = 1.0 - smoothstep(material.fadeNear, material.fadeFar, viewDist);
  }

  if ((material.flags & STAGE_DETAIL) == STAGE_DETAIL) {
    // a detail stage is blended by its alpha, which alone gives way to the fade: its color is fogged as the ground under it is, so that it keeps the ground's tone
    // at any distance, and not taken toward the neutral color, which would darken it twice over in the fade, by the alpha it blends with and by the color it blends in
    color.rgb = mix(color.rgb, fogColor.rgb, fog);
    color.rgb = mix(color.rgb, skyColor(modelPosition), horizon);
    color.a *= fade;
    return;
  }

  if (material.neutralColor < 0.0) {
    // an opaque stage replaces the base, so it is fogged as the base is, and fading, which it
    // can not, it drops out
    if (fade < 0.5) {
      discard;
    }
    color.rgb = mix(color.rgb, fogColor.rgb, fog);
    color.rgb = mix(color.rgb, skyColor(modelPosition), horizon);
  } else {
    color = mix(vec4(vec3(material.neutralColor), material.neutralAlpha), color, (1.0 - fog) * (1.0 - horizon) * fade);
  }
}
#endif
