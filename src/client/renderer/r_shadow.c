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
 * See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#include "r_local.h"

RenderShadowAtlas renderShadowAtlas;

/**
 * @brief Per-face shadow uniform locals, pushed to vertex uniform slot 1.
 */
typedef struct {
  Mat4 model;
  Mat4 lightView;
  Vec4 lightOrigin;
  float lerp;
} RenderShadowLocals;

/**
 * @brief A directional light's shadow cascades.
 */
typedef struct {
  /**
   * @brief The transform from world space to the light's space, which looks down -z.
   */
  Mat4 view;

  /**
   * @brief Each cascade's extents in the light's space.
   */
  Box3 bounds[DIRECTIONAL_SHADOW_CASCADES];

  /**
   * @brief Each cascade's transform from world space to its shadow map.
   */
  Mat4 shadows[DIRECTIONAL_SHADOW_CASCADES];

  /**
   * @brief The world size of a texel of each cascade.
   */
  Vec4 texels;
} RenderDirectionalCascades;

/**
 * @brief Per-draw directional shadow uniform locals, pushed to vertex uniform slot 1, and the share
 * of a dissolving map model's shadow discarded with it.
 */
typedef struct {
  Mat4 model;
  Mat4 shadow;
  float lerp;
  float dissolve;
} RenderDirectionalShadowLocals;

/**
 * @brief Shadow draw pipelines, samplers, and per-face transient state.
 */
static struct {
  /**
   * @brief The shadow hash of the atlas tile contents, per light index.
   * @details A light whose hash is unchanged from the frame its tile was last drawn
   * may reuse that tile indefinitely. Zero for tiles that have never been drawn.
   */
  uint64_t hashes[MAX_LIGHTS];

  /**
   * @brief The opaque BSP shadow pipeline.
   */
  GraphicsPipeline *bspOpaquePipeline;

  /**
   * @brief The BSP shadow pipeline for alpha-tested materials, discarding
   * transparent texels so foliage, fences and grates cast holes.
   */
  GraphicsPipeline *bspAlphaTestPipeline;

  /**
   * @brief The mesh shadow pipeline.
   */
  GraphicsPipeline *meshOpaquePipeline;

  /**
   * @brief The mesh shadow pipeline for alpha-tested materials, discarding
   * transparent texels so foliage, fences and grates cast holes.
   */
  GraphicsPipeline *meshAlphaTestPipeline;

  /**
   * @brief The shadow-atlas clear pipeline.
   */
  GraphicsPipeline *clearPipeline;

  /**
   * @brief The BSP and mesh pipelines for directional light shadow maps, opaque and alpha-tested.
   */
  GraphicsPipeline *directionalBspPipeline;
  GraphicsPipeline *directionalBspAlphaTestPipeline;
  GraphicsPipeline *directionalMeshPipeline;
  GraphicsPipeline *directionalMeshAlphaTestPipeline;

  /**
   * @brief The directional shadow maps' depth format.
   */
  SDL_GPUTextureFormat directionalFormat;

  /**
   * @brief The single texel bound as the directional shadow maps until they are allocated.
   */
  Texture *directionalFallback;

  /**
   * @brief The layers of the directional shadow maps, a cascade's to each.
   */
  Uint32 directionalLayers;

  /**
   * @brief The directional lights' cascades, fit to the last view to draw their shadow maps,
   * whose subviews sample those same maps.
   */
  RenderDirectionalCascades directionalCascades[MAX_DIRECTIONAL_LIGHTS];

  /**
   * @brief The sampler used to bind alpha-tested materials' diffuse textures.
   */
  Sampler *repeatSampler;

  /**
   * @brief Cube-face view matrices for shadow lights.
   */
  Mat4 lightView[6];

  /**
   * @brief The cube face currently being rendered.
   */
  int32_t face;
} module;

/**
 * @brief Determines whether an entity hierarchy is the source of a light.
 */
static bool R_IsLightSource(const RenderLight *light, const RenderEntity *e) {

  while (e) {
    if (light->source && light->source == e->id) {
      return true;
    }
    e = e->parent;
  }

  return false;
}

/**
 * @brief Mixes the given bytes into an FNV-1a hash.
 */
static uint64_t R_HashShadowBytes(uint64_t hash, const void *bytes, size_t size) {

  const byte *b = bytes;

  while (size--) {
    hash = (hash ^ *b++) * 0x100000001b3ull;
  }

  return hash;
}

/**
 * @brief Mixes everything the shadow pass reads for one caster into the light's hash.
 */
static uint64_t R_HashLightEntity(uint64_t hash, const RenderEntity *e) {

  hash = R_HashShadowBytes(hash, &e->model, sizeof(e->model));
  hash = R_HashShadowBytes(hash, &e->matrix, sizeof(e->matrix));

  if (IS_MESH_MODEL(e->model)) {
    hash = R_HashShadowBytes(hash, &e->frame, sizeof(e->frame));
    hash = R_HashShadowBytes(hash, &e->oldFrame, sizeof(e->oldFrame));
    hash = R_HashShadowBytes(hash, &e->lerp, sizeof(e->lerp));
    hash = R_HashShadowBytes(hash, e->skins, e->model->mesh->numFaces * sizeof(e->skins[0]));
  }

  return hash;
}

/**
 * @brief Collects shadow-casting entities for one light, and hashes the inputs of its
 * shadow map so that an unchanged light may reuse its atlas tile.
 * @details The caster set is deliberately not culled against the view, so that the atlas
 * remains a function of world state alone and the hash holds still as the camera moves.
 * A hash of zero means the tile is left exactly as it is, which is only safe where the
 * shader cannot sample it: an occluded light illuminates nothing visible, and a light
 * that casts no shadows at all is given no tile. A light beyond the lighting distance
 * still hashes, and so still clears its tile once, because `bounds` may be clipped far
 * tighter than `radius`, by which the shader alone attenuates.
 */
void R_UpdateLightEntities(const RenderView *view, RenderLight *l, int32_t index) {

  l->numEntities = 0;
  l->hash = 0;

  if (l->flags & R_LIGHT_NO_SHADOW) {
    return;
  }

  if (l->occluded) {
    return;
  }

  uint64_t hash = 0xcbf29ce484222325ull;

  hash = R_HashShadowBytes(hash, &l->origin, sizeof(l->origin));
  hash = R_HashShadowBytes(hash, &l->radius, sizeof(l->radius));
  hash = R_HashShadowBytes(hash, &l->tile, sizeof(l->tile));
  hash = R_HashShadowBytes(hash, &r_alphaTest->value, sizeof(r_alphaTest->value));

  const bool bspLightGeometry = l->bspLight && l->bspLight->numDrawElements;
  hash = R_HashShadowBytes(hash, &bspLightGeometry, sizeof(bspLightGeometry));

  const Vec3 closestPoint = Box3_ClampPoint(l->bounds, view->origin);
  const float dist = Vec3_Distance(closestPoint, view->origin);

  if (dist <= r_lightingDistance->value + LIGHTING_LOD_BLEND_DIST) {

    const RenderEntity *e = view->entities;
    for (int32_t i = 0; i < view->numEntities; i++, e++) {

      if (e->model == NULL) {
        continue;
      }

      if (e->effects & (EF_NO_SHADOW | EF_BLEND)) {
        continue;
      }

      if (IS_MESH_MODEL(e->model) && !r_shadows->value) {
        continue;
      }

      if (R_IsLightSource(l, e)) {
        continue;
      }

      if (!Box3_Intersects(l->bounds, e->absModelBounds)) {
        continue;
      }

      // a light holds fewer casters than a view holds entities
      if (l->numEntities == lengthof(l->entities)) {
        Com_Debug(DEBUG_RENDERER, "Light @ %s has too many casters\n", vtos(l->origin));
        break;
      }

      l->entities[l->numEntities++] = e;

      hash = R_HashLightEntity(hash, e);
    }
  }

  l->hash = hash ?: 1;

  if (l->hash == module.hashes[index]) {
    renderDiagnostics->lightsCached++;
  }
}

/**
 * @brief Whether the light's atlas tile must be redrawn this frame.
 */
static bool R_LightShadowDirty(const RenderLight *l, int32_t index) {
  return l->hash && l->hash != module.hashes[index];
}

/**
 * @brief Draws one BSP draw elements entry for shadow casting, binding the alpha-test pipeline
 * and diffuse texture for alpha-tested entries, or the opaque pipeline otherwise.
 * @details The surface flags are consulted rather than the presence of a material, so that
 * this accepts a block's draw elements, which are batched per material, as well as the
 * depth pass elements, which lump all opaque faces under no material at all.
 * @return The pipeline now bound, so the caller can avoid redundant re-binds across calls.
 */
static GraphicsPipeline *R_DrawBspDrawElementsShadow(RenderPass *pass, const RenderBspDrawElements *draw, GraphicsPipeline *pipeline) {

  if (draw->surface & (SURF_SKY | SURF_MASK_BLEND | SURF_MATERIAL | SURF_LIQUID | SURF_MASK_NO_DRAW_ELEMENTS)) {
    return pipeline;
  }

  const bool alphaTest = (draw->surface & SURF_ALPHA_TEST) && draw->material;

  GraphicsPipeline *drawPipeline = alphaTest
    ? module.bspAlphaTestPipeline
    : module.bspOpaquePipeline;

  if (pipeline != drawPipeline) {
    pipeline = drawPipeline;
    $(pass, bindPipeline, pipeline);
  }

  if (alphaTest) {
    $(pass, bindFragmentSamplers, 0, &(SDL_GPUTextureSamplerBinding) {
      .texture = draw->material->texture->texture->texture,
      .sampler = module.repeatSampler->sampler,
    }, 1);

    const float alphaTestValue = draw->material->def->alphaTest * r_alphaTest->value;
    $(pass->commands, pushFragmentUniformData, SLOT_UNIFORMS_LOCALS, &alphaTestValue, sizeof(alphaTestValue));
  }

  const uint32_t firstIndex = (uint32_t) ((uintptr_t) draw->elements / sizeof(uint32_t));
  $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);

  return pipeline;
}

/**
 * @brief Draws the given BSP draw elements array, handling pipeline toggles for alpha-test.
 */
static void R_DrawBspDrawElementsShadows(RenderPass *pass, const RenderBspDrawElements *draw, int32_t count) {

  GraphicsPipeline *pipeline = module.bspOpaquePipeline;

  for (int32_t i = 0; i < count; i++, draw++) {
    pipeline = R_DrawBspDrawElementsShadow(pass, draw, pipeline);
  }

  if (pipeline != module.bspOpaquePipeline) {
    $(pass, bindPipeline, module.bspOpaquePipeline);
  }
}

/**
 * @brief Draws the shadow geometry of the blocks the light reaches.
 * @details Geometry beyond the light's radius can neither receive its light nor occlude it,
 * so only the blocks intersecting its bounds need be drawn. This is what quemap precomputes
 * per BSP light, done at runtime instead, for lights that have no such geometry: dynamic
 * lights, and the lights of a map being edited, which move.
 * @remarks Block bounds are in model space, so this is only valid for worldspawn.
 */
static void R_DrawBspBlocksShadows(RenderPass *pass, const RenderLight *l, const RenderBspInlineModel *in) {

  GraphicsPipeline *pipeline = module.bspOpaquePipeline;

  const RenderBspBlock *block = in->blocks;
  for (int32_t i = 0; i < in->numBlocks; i++, block++) {

    if (!Box3_Intersects(l->bounds, block->visibleBounds)) {
      continue;
    }

    const RenderBspDrawElements *draw = block->drawElements;
    for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {
      pipeline = R_DrawBspDrawElementsShadow(pass, draw, pipeline);
    }
  }

  if (pipeline != module.bspOpaquePipeline) {
    $(pass, bindPipeline, module.bspOpaquePipeline);
  }
}

/**
 * @brief Draws BSP inline-model shadow geometry for one light and entity.
 */
static void R_DrawBspEntityShadows(const RenderLight *l, const RenderEntity *e, RenderPass *pass) {

  const RenderBspInlineModel *in = e->model->bspInline;

  if (!in->numDepthPassElements) {
    return;
  }

  $(renderContext.device->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderShadowLocals) {
    .model = e->matrix,
    .lightView = module.lightView[module.face],
    .lightOrigin = Vec3_ToVec4(l->origin, l->radius),
    .lerp = 0.f,
  }, sizeof(RenderShadowLocals));

  if (IS_WORLDSPAWN(e->model)) {
    if (l->bspLight && l->bspLight->numDrawElements) {
      R_DrawBspDrawElementsShadows(pass, l->bspLight->drawElements, l->bspLight->numDrawElements);
    } else {
      R_DrawBspBlocksShadows(pass, l, in);
    }
  } else {
    R_DrawBspDrawElementsShadows(pass, in->depthPassElements, in->numDepthPassElements);
  }
}

/**
 * @brief Draws BSP inline-model shadow geometry for one light to the current shadow tile.
 */
static void R_DrawBspEntitiesShadows(const RenderView *view, const RenderLight *l, RenderPass *pass) {

  const Uint32 ts = renderShadowAtlas.tileSize;

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = l->tile.x,
    .y = l->tile.y,
    .w = (float) ts,
    .h = (float) ts,
    .min_depth = 0.f,
    .max_depth = 1.f,
  });

  $(pass, setScissor, &(SDL_Rect) { (int32_t) l->tile.x, (int32_t) l->tile.y, ts, ts });

  for (int32_t i = 0; i < l->numEntities; i++) {

    const RenderEntity *e = l->entities[i];

    if (!IS_BSP_INLINE_MODEL(e->model)) {
      continue;
    }

    R_DrawBspEntityShadows(l, e, pass);
  }
}

/**
 * @brief
 */
static void R_DrawMeshEntityShadow(const RenderView *view, const RenderLight *l, const RenderEntity *e, RenderPass *pass) {

  const RenderMeshModel *mesh = e->model->mesh;

  if (!mesh->elementsBuffer) {
    return;
  }

  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
    .buffer = mesh->elementsBuffer->buffer
  }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  const uint32_t stride = sizeof(RenderMeshVertex);

  $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderShadowLocals) {
    .model = e->matrix,
    .lightView =  module.lightView[module.face],
    .lightOrigin = Vec3_ToVec4(l->origin, l->radius),
    .lerp = e->lerp,
  }, sizeof(RenderShadowLocals));

  const RenderMeshFace *face = mesh->faces;
  for (int32_t i = 0; i < mesh->numFaces; i++, face++) {

    const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
    if (!material) {
      continue;
    }

    if (material->def->surface & SURF_MASK_BLEND) {
      continue;
    }

    GraphicsPipeline *pipeline = module.meshOpaquePipeline;

    if (material->def->surface & SURF_ALPHA_TEST) {
      pipeline = module.meshAlphaTestPipeline;

      $(pass, bindFragmentSamplers, 0, &(SDL_GPUTextureSamplerBinding) {
        .texture = material->texture->texture->texture,
        .sampler = module.repeatSampler->sampler,
      }, 1);

      const float alphaTestValue = material->def->alphaTest * r_alphaTest->value;
      $(pass->commands, pushFragmentUniformData, SLOT_UNIFORMS_LOCALS, &alphaTestValue, sizeof(alphaTestValue));
    }

    $(pass, bindPipeline, pipeline);

    const uint32_t oldOffset = (uint32_t) (face->baseVertex + e->oldFrame * face->numVertexes) * stride;
    const uint32_t curOffset = (uint32_t) (face->baseVertex + e->frame * face->numVertexes) * stride;

    $(pass, bindVertexBuffers, 0, (SDL_GPUBufferBinding[]) {
      { .buffer = mesh->vertexBuffer->buffer, .offset = oldOffset },
      { .buffer = mesh->vertexBuffer->buffer, .offset = curOffset },
    }, 2);

    const uint32_t firstIndex = (uint32_t) ((uintptr_t) face->indices / sizeof(uint32_t));
    $(pass, drawIndexedPrimitives, face->numElements, 1, firstIndex, 0, 0);
  }
}

/**
 * @brief Draws mesh-entity shadow geometry for one light, on the cube face
 * currently tracked by module. Opaque and alpha-tested faces use
 * separate pipelines; translucent faces cast no shadow.
 */
static void R_DrawMeshEntitiesShadows(const RenderView *view, const RenderLight *l, RenderPass *pass) {

  const Uint32 ts = renderShadowAtlas.tileSize;

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = l->tile.x,
    .y = l->tile.y,
    .w = (float) ts,
    .h = (float) ts,
    .min_depth = 0.f,
    .max_depth = 1.f,
  });

  $(pass, setScissor, &(SDL_Rect) { (int32_t) l->tile.x, (int32_t) l->tile.y, ts, ts });

  for (int32_t j = 0; j < l->numEntities; j++) {
    const RenderEntity *e = l->entities[j];

    if (!IS_MESH_MODEL(e->model)) {
      continue;
    }

    R_DrawMeshEntityShadow(view, l, e, pass);
  }
}

/**
 * @brief Finds the depth, along the light, of the part of the world within a cascade's footprint.
 * @details The world's bounds, taken whole, span kilometres of depth along the light on a large
 * map, and the shadow map spreads its depth over that span, which a cascade near the view needs
 * only a little of. The world is convex, so its depth within the footprint is bounded by its edges clipped to the
 * footprint, and by the light's rays through the footprint's corners.
 * @param view The transform from world space to the light's space.
 * @param world The world's bounds, in world space.
 * @param footprint The cascade's extents across the light, in the light's space.
 * @param range Receives the least and greatest depth, in the light's space.
 * @return False if the footprint holds none of the world.
 */
static bool R_DirectionalDepthRange(const Mat4 view, const Box3 world, const Box3 footprint, Vec2 *range) {

  const float parallel = 1e-6f;

  Vec3 points[8];
  Box3_ToPoints(world, points);

  for (int32_t i = 0; i < 8; i++) {
    points[i] = Mat4_Transform(view, points[i]);
  }

  float lo = FLT_MAX, hi = -FLT_MAX;

  // the world's edges, clipped to the footprint
  for (int32_t i = 0; i < 8; i++) {
    for (int32_t axis = 1; axis < 8; axis <<= 1) {

      if (i & axis) {
        continue;
      }

      const Vec3 a = points[i], b = points[i | axis];
      const Vec3 d = Vec3_Subtract(b, a);

      float t0 = 0.f, t1 = 1.f;
      bool inside = true;

      for (int32_t k = 0; k < 2 && inside; k++) {
        const float p = k ? d.y : d.x;
        const float o = k ? a.y : a.x;
        const float min = k ? footprint.mins.y : footprint.mins.x;
        const float max = k ? footprint.maxs.y : footprint.maxs.x;

        if (fabsf(p) < parallel) {
          inside = o >= min && o <= max;
        } else {
          const float u = (min - o) / p, v = (max - o) / p;
          t0 = Maxf(t0, Minf(u, v));
          t1 = Minf(t1, Maxf(u, v));
          inside = t0 <= t1;
        }
      }

      if (inside) {
        const float z0 = a.z + d.z * t0, z1 = a.z + d.z * t1;
        lo = Minf(lo, Minf(z0, z1));
        hi = Maxf(hi, Maxf(z0, z1));
      }
    }
  }

  // the light's rays through the footprint's corners, which may cross the world's faces
  const Mat4 inverse = Mat4_Inverse(view);

  for (int32_t i = 0; i < 4; i++) {
    const float x = (i & 1) ? footprint.maxs.x : footprint.mins.x;
    const float y = (i & 2) ? footprint.maxs.y : footprint.mins.y;

    const Vec3 origin = Mat4_Transform(inverse, MakeVec3(x, y, 0.f));
    const Vec3 dir = Vec3_Subtract(Mat4_Transform(inverse, MakeVec3(x, y, 1.f)), origin);

    float t0 = -FLT_MAX, t1 = FLT_MAX;
    bool hit = true;

    for (int32_t axis = 0; axis < 3 && hit; axis++) {
      const float o = origin.xyz[axis], p = dir.xyz[axis];
      const float min = world.mins.xyz[axis], max = world.maxs.xyz[axis];

      if (fabsf(p) < parallel) {
        hit = o >= min && o <= max;
      } else {
        const float u = (min - o) / p, v = (max - o) / p;
        t0 = Maxf(t0, Minf(u, v));
        t1 = Minf(t1, Maxf(u, v));
        hit = t0 <= t1;
      }
    }

    // the direction is a unit vector, so the ray's parameter is the depth
    if (hit) {
      lo = Minf(lo, t0);
      hi = Maxf(hi, t1);
    }
  }

  if (lo > hi) {
    return false;
  }

  *range = MakeVec2(lo, hi);
  return true;
}

/**
 * @brief Fits the light's cascades to the view: each but the last to a farther slice of the view,
 * out to `r_shadowDirectionalDistance`, and the last to the whole world.
 * @details A slice is fit with the sphere about it, whose size does not change as the view turns,
 * and the sphere's center is snapped to the cascade's texels, so that the edges of its shadows
 * hold still as the view moves. Every cascade spans the world's depth along the light, to take in
 * all that may cast a shadow into it.
 */
static void R_FitDirectionalCascades(const RenderView *view, const RenderLight *l, int32_t index) {

  RenderDirectionalCascades *out = &module.directionalCascades[index];

  const Vec3 dir = Vec3_Normalize(l->direction);
  const Vec3 up = fabsf(dir.z) > .99f ? MakeVec3(1.f, 0.f, 0.f) : MakeVec3(0.f, 0.f, 1.f);

  out->view = Mat4_LookAt(Vec3_Zero(), dir, up);

  const Box3 world = Mat4_TransformBounds(out->view, renderModels.world->bounds);

  const Mat4 clip = MakeMat4((const float[]) {
    1.f, 0.f, 0.f, 0.f,
    0.f, 1.f, 0.f, 0.f,
    0.f, 0.f, .5f, 0.f,
    0.f, 0.f, .5f, 1.f
  });

  const float size = renderShadowAtlas.directionalSize;

  // the squared slope of the view frustum's corners, from its axis
  const float aspect = view->viewport.z / (float) view->viewport.w;
  const float tanY = tanf(Radians(view->fov.y));
  const float slope = tanY * tanY * (1.f + aspect * aspect);

  const float distance = Maxf(NEAR_DIST * 2.f, r_shadowDirectionalDistance->value);

  float near = NEAR_DIST;
  for (int32_t i = 0; i < DIRECTIONAL_SHADOW_CASCADES; i++) {

    Box3 bounds = world;
    float texel;

    if (i < DIRECTIONAL_SHADOW_CASCADES - 1) {

      // split mostly logarithmically, eased toward evenly, so that the nearer slices are shallow
      const float t = (i + 1) / (float) (DIRECTIONAL_SHADOW_CASCADES - 1);
      const float far = Mixf(Mixf(NEAR_DIST, distance, t), NEAR_DIST * powf(distance / NEAR_DIST, t), .75f);

      // the center of the smallest sphere about the slice, along the view's axis
      const float d = Minf(far, (far + near) * (1.f + slope) * .5f);
      const float radius = sqrtf(Maxf((far - d) * (far - d) + slope * far * far,
                                      (d - near) * (d - near) + slope * near * near));

      texel = 2.f * radius / size;

      Vec3 center = Mat4_Transform(out->view, Vec3_Fmaf(view->origin, d, view->forward));
      center.x = floorf(center.x / texel) * texel;
      center.y = floorf(center.y / texel) * texel;

      bounds.mins.x = center.x - radius;
      bounds.mins.y = center.y - radius;
      bounds.maxs.x = center.x + radius;
      bounds.maxs.y = center.y + radius;

      // spend the depth buffer on the part of the world this cascade can see, padded by the
      // cascade's own width for casters, such as aircraft, that rise above the world's bounds
      Vec2 depth;
      if (R_DirectionalDepthRange(out->view, renderModels.world->bounds, bounds, &depth)) {
        bounds.mins.z = Maxf(world.mins.z, depth.x - radius * 2.f);
        bounds.maxs.z = Minf(world.maxs.z, depth.y + radius * 2.f);
      }

      near = far;
    } else {
      const Vec3 extent = Box3_Size(world);
      texel = Maxf(extent.x, extent.y) / size;
    }

    // the light looks down -z, so the nearest of the bounds is the greatest z
    const Mat4 ortho = Mat4_FromOrtho(bounds.mins.x, bounds.maxs.x, bounds.mins.y, bounds.maxs.y, -bounds.maxs.z, -bounds.mins.z);

    out->bounds[i] = bounds;
    out->shadows[i] = Mat4_Concat(clip, Mat4_Concat(ortho, out->view));
    out->texels.xyzw[i] = texel;
  }
}

/**
 * @brief Writes the view's directional lights, and the transforms to their shadow maps, to the
 * uniforms. The lights are added while the scene is populated, after the uniforms are first
 * built, so this runs with the rest of the lights.
 * @details A subview draws no shadow maps of its own: it samples those of the view that does, by
 * that view's cascades, which were fit before it, in its frame or the last.
 */
void R_UpdateDirectionalLights(const RenderView *view) {

  struct RenderUniformBlock *block = &renderUniforms.block;

  block->numDirectionalLights = view->numDirectionalLights;

  const RenderLight *l = view->directionalLights;
  for (int32_t i = 0; i < view->numDirectionalLights; i++, l++) {

    RenderDirectionalLightUniform *out = &block->directionalLights[i];

    out->direction = Vec3_ToVec4(Vec3_Negate(Vec3_Normalize(l->direction)), 0.f);
    out->color = Vec3_ToVec4(l->color, l->intensity);

    if ((l->flags & R_LIGHT_NO_SHADOW) || !renderModels.world) {
      out->texels = Vec4_Zero();
      continue;
    }

    if (view->type != VIEW_SUBVIEW) {
      R_FitDirectionalCascades(view, l, i);
    }

    out->texels = module.directionalCascades[i].texels;
    memcpy(out->shadows, module.directionalCascades[i].shadows, sizeof(out->shadows));
  }
}

/**
 * @brief Whether the entity casts a shadow from a directional light, by the rules of the others.
 */
static bool R_IsDirectionalShadowCaster(const RenderEntity *e) {

  if (e->model == NULL) {
    return false;
  }

  if (e->effects & (EF_NO_SHADOW | EF_BLEND)) {
    return false;
  }

  if (IS_MESH_MODEL(e->model) && !r_shadows->value) {
    return false;
  }

  return true;
}

/**
 * @brief Binds the alpha-tested material's diffuse texture and threshold for the next draw.
 */
static void R_BindDirectionalAlphaTest(RenderPass *pass, const RenderMaterial *material) {

  $(pass, bindFragmentSamplers, 0, &(SDL_GPUTextureSamplerBinding) {
    .texture = material->texture->texture->texture,
    .sampler = module.repeatSampler->sampler,
  }, 1);

  const float alphaTest = material->def->alphaTest * r_alphaTest->value;
  $(pass->commands, pushFragmentUniformData, SLOT_UNIFORMS_LOCALS, &alphaTest, sizeof(alphaTest));
}

/**
 * @brief Draws a BSP inline model into a directional light's shadow map.
 * @details The blocks' draw elements carry their surface flags, which the lumped depth pass
 * elements do not, so that sky, which would otherwise shade the whole world, can be skipped.
 * @return The pipeline now bound, so the caller can avoid redundant re-binds across calls.
 */
static GraphicsPipeline *R_DrawDirectionalBspEntityShadow(const RenderEntity *e, const Mat4 shadow, RenderPass *pass, GraphicsPipeline *pipeline) {

  const RenderBspInlineModel *in = e->model->bspInline;

  $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderDirectionalShadowLocals) {
    .model = e->matrix,
    .shadow = shadow,
    .lerp = 0.f,
  }, sizeof(RenderDirectionalShadowLocals));

  const RenderBspBlock *block = in->blocks;
  for (int32_t i = 0; i < in->numBlocks; i++, block++) {

    const RenderBspDrawElements *draw = block->drawElements;
    for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

      if (draw->surface & (SURF_SKY | SURF_MASK_BLEND | SURF_MATERIAL | SURF_LIQUID | SURF_MASK_NO_DRAW_ELEMENTS)) {
        continue;
      }

      const bool alphaTest = (draw->surface & SURF_ALPHA_TEST) && draw->material;

      GraphicsPipeline *drawPipeline = alphaTest
        ? module.directionalBspAlphaTestPipeline
        : module.directionalBspPipeline;

      if (pipeline != drawPipeline) {
        pipeline = drawPipeline;
        $(pass, bindPipeline, pipeline);
      }

      if (alphaTest) {
        R_BindDirectionalAlphaTest(pass, draw->material);
      }

      const uint32_t firstIndex = (uint32_t) ((uintptr_t) draw->elements / sizeof(uint32_t));
      $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);
    }
  }

  return pipeline;
}

/**
 * @brief Draws a mesh entity into a directional light's shadow map. Translucent faces cast no
 * shadow.
 * @return The pipeline now bound, so the caller can avoid redundant re-binds across calls.
 */
static GraphicsPipeline *R_DrawDirectionalMeshEntityShadow(const RenderEntity *e, const Mat4 shadow, RenderPass *pass, GraphicsPipeline *pipeline) {

  const RenderMeshModel *mesh = e->model->mesh;

  if (!mesh->elementsBuffer) {
    return pipeline;
  }

  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
    .buffer = mesh->elementsBuffer->buffer
  }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderDirectionalShadowLocals) {
    .model = e->matrix,
    .shadow = shadow,
    .lerp = e->lerp,
    .dissolve = e->dissolve,
  }, sizeof(RenderDirectionalShadowLocals));

  const uint32_t stride = sizeof(RenderMeshVertex);

  const RenderMeshFace *face = mesh->faces;
  for (int32_t i = 0; i < mesh->numFaces; i++, face++) {

    const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
    if (!material) {
      continue;
    }

    if (material->def->surface & SURF_MASK_BLEND) {
      continue;
    }

    const bool alphaTest = material->def->surface & SURF_ALPHA_TEST;

    GraphicsPipeline *drawPipeline = alphaTest
      ? module.directionalMeshAlphaTestPipeline
      : module.directionalMeshPipeline;

    if (pipeline != drawPipeline) {
      pipeline = drawPipeline;
      $(pass, bindPipeline, pipeline);
    }

    if (alphaTest) {
      R_BindDirectionalAlphaTest(pass, material);
    }

    const uint32_t oldOffset = (uint32_t) (face->baseVertex + e->oldFrame * face->numVertexes) * stride;
    const uint32_t curOffset = (uint32_t) (face->baseVertex + e->frame * face->numVertexes) * stride;

    $(pass, bindVertexBuffers, 0, (SDL_GPUBufferBinding[]) {
      { .buffer = mesh->vertexBuffer->buffer, .offset = oldOffset },
      { .buffer = mesh->vertexBuffer->buffer, .offset = curOffset },
    }, 2);

    const uint32_t firstIndex = (uint32_t) ((uintptr_t) face->indices / sizeof(uint32_t));
    $(pass, drawIndexedPrimitives, face->numElements, 1, firstIndex, 0, 0);
  }

  return pipeline;
}

/**
 * @brief Creates the directional lights' shadow maps, a layer for each.
 */
static Texture *R_CreateDirectionalShadowTexture(Uint32 size, Uint32 layers) {

  Texture *texture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_2D_ARRAY,
    .format = module.directionalFormat,
    .usage = SDL_GPU_TEXTUREUSAGE_DEPTH_STENCIL_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER,
    .width = size,
    .height = size,
    .layer_count_or_depth = layers,
    .num_levels = 1,
    .sample_count = SDL_GPU_SAMPLECOUNT_1,
  }, NULL);

  $(texture, setName, "directional shadows");
  return texture;
}

/**
 * @brief Whether the entity may cast a shadow into the light's cascade: whether it is within the
 * cascade's extents, across the light.
 */
static bool R_IsDirectionalCascadeCaster(const RenderEntity *e, int32_t index, int32_t cascade) {

  if (cascade == DIRECTIONAL_SHADOW_CASCADES - 1) {
    return true;
  }

  const Box3 bounds = Mat4_TransformBounds(module.directionalCascades[index].view, e->absModelBounds);
  return Box3_Intersects(bounds, module.directionalCascades[index].bounds[cascade]);
}

/**
 * @brief Renders the shadow maps of the view's directional lights.
 * @details The nearer cascades follow the view, and anything moving anywhere may be in the
 * farthest, so all are redrawn every frame. The maps are allocated when the view's directional
 * lights first cast shadows, so that a world without them spends no memory on them.
 */
static void R_DrawDirectionalShadows(const RenderView *view) {

  if (!view->numDirectionalLights || !renderModels.world) {
    return;
  }

  const Uint32 layers = view->numDirectionalLights * DIRECTIONAL_SHADOW_CASCADES;
  if (module.directionalLayers < layers) {
    if (renderShadowAtlas.directional != module.directionalFallback) {
      release(renderShadowAtlas.directional);
    }
    renderShadowAtlas.directional = R_CreateDirectionalShadowTexture(renderShadowAtlas.directionalSize, layers);
    module.directionalLayers = layers;
  }

  CommandBuffer *commands = renderContext.device->commands;
  const RenderBspModel *bsp = renderModels.world->bsp;

  const RenderLight *l = view->directionalLights;
  for (int32_t i = 0; i < view->numDirectionalLights; i++, l++) {

    if (l->flags & R_LIGHT_NO_SHADOW) {
      continue;
    }

    for (int32_t c = 0; c < DIRECTIONAL_SHADOW_CASCADES; c++) {

      const Mat4 shadow = module.directionalCascades[i].shadows[c];

      RenderPass *pass = $(commands, beginRenderPass, NULL, 0, &(SDL_GPUDepthStencilTargetInfo) {
        .texture = renderShadowAtlas.directional->texture,
        .clear_depth = 1.f,
        .load_op = SDL_GPU_LOADOP_CLEAR,
        .store_op = SDL_GPU_STOREOP_STORE,
        .layer = (Uint8) (i * DIRECTIONAL_SHADOW_CASCADES + c),
      });

      $(commands, pushUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

      $(pass, bindVertexBuffers, 0, (SDL_GPUBufferBinding[]) {
        { .buffer = bsp->vertexBuffer->buffer },
        { .buffer = bsp->vertexBuffer->buffer },
      }, 2);

      $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
        .buffer = bsp->elementsBuffer->buffer
      }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

      GraphicsPipeline *pipeline = NULL;

      const RenderEntity *e = view->entities;
      for (int32_t j = 0; j < view->numEntities; j++, e++) {
        if (R_IsDirectionalShadowCaster(e) && IS_BSP_INLINE_MODEL(e->model) && R_IsDirectionalCascadeCaster(e, i, c)) {
          pipeline = R_DrawDirectionalBspEntityShadow(e, shadow, pass, pipeline);
        }
      }

      e = view->entities;
      for (int32_t j = 0; j < view->numEntities; j++, e++) {
        if (R_IsDirectionalShadowCaster(e) && IS_MESH_MODEL(e->model) && R_IsDirectionalCascadeCaster(e, i, c)) {
          pipeline = R_DrawDirectionalMeshEntityShadow(e, shadow, pass, pipeline);
        }
      }

      pass = release(pass);
    }
  }
}

/**
 * @brief Renders shadow maps for lights that need a redraw.
 */
void R_DrawShadows(const RenderView *view) {

  R_DrawDirectionalShadows(view);

  CommandBuffer *commands = renderContext.device->commands;

  const RenderBspModel *bsp = renderModels.world ? renderModels.world->bsp : NULL;

  for (int32_t face = 0; face < 6; face++) {

    module.face = face;

    const SDL_GPUDepthStencilTargetInfo depth = {
      .texture = renderShadowAtlas.textures[face]->texture,
      .load_op = SDL_GPU_LOADOP_LOAD,
      .store_op = SDL_GPU_STOREOP_STORE,
    };

    RenderPass *pass = $(commands, beginRenderPass, NULL, 0, &depth);

    const Uint32 ts = renderShadowAtlas.tileSize;

    $(pass, bindPipeline, module.clearPipeline);

    const RenderLight *l = view->lights;
    for (int32_t i = 0; i < view->numLights; i++, l++) {

      if (!R_LightShadowDirty(l, i)) {
        continue;
      }

      $(pass, setViewport, &(SDL_GPUViewport) {
        .x = l->tile.x,
        .y = l->tile.y,
        .w = (float) ts,
        .h = (float) ts,
        .min_depth = 0.f,
        .max_depth = 1.f,
      });

      $(pass, setScissor, &(SDL_Rect) { (int32_t) l->tile.x, (int32_t) l->tile.y, ts, ts });

      $(pass, drawPrimitives, 3, 1, 0, 0);
    }

    $(pass, bindPipeline, module.bspOpaquePipeline);

    if (bsp) {
      $(pass, bindVertexBuffers, 0, (SDL_GPUBufferBinding[]) {
        { .buffer = bsp->vertexBuffer->buffer },
        { .buffer = bsp->vertexBuffer->buffer },
      }, 2);

      $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
        .buffer = bsp->elementsBuffer->buffer
      }, SDL_GPU_INDEXELEMENTSIZE_32BIT);
    }

    $(commands, pushUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

    l = view->lights;
    for (int32_t i = 0; i < view->numLights; i++, l++) {

      if (!R_LightShadowDirty(l, i)) {
        continue;
      }

      if (bsp) {
        R_DrawBspEntitiesShadows(view, l, pass);
      }
    }

    l = view->lights;
    for (int32_t i = 0; i < view->numLights; i++, l++) {

      if (!R_LightShadowDirty(l, i)) {
        continue;
      }

      R_DrawMeshEntitiesShadows(view, l, pass);
    }

    pass = release(pass);
  }

  const RenderLight *l = view->lights;
  for (int32_t i = 0; i < view->numLights; i++, l++) {
    if (R_LightShadowDirty(l, i)) {
      module.hashes[i] = l->hash;
    }
  }
}

/**
 * @brief Invalidates all cached shadow atlas tiles.
 */
void R_ClearShadows(void) {

  memset(module.hashes, 0, sizeof(module.hashes));
}

/**
 * @return The finest depth format the device can render and sample the directional shadow maps in.
 * @details The cascades follow the view and refit their depth along the light as they go, so with
 * 16 bits the steps of the depth buffer moved nearly every frame, and where caster and receiver
 * meet at almost the same depth, as at the foot of a wall, the shadow flickered. A float's steps
 * are far finer than any bias, and 24 bits' fine enough; every device has one or the other, as a
 * depth target at least.
 */
static SDL_GPUTextureFormat R_DirectionalShadowFormat(void) {

  const SDL_GPUTextureUsageFlags usage = SDL_GPU_TEXTUREUSAGE_DEPTH_STENCIL_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER;

  const SDL_GPUTextureFormat formats[] = {
    SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
    SDL_GPU_TEXTUREFORMAT_D24_UNORM,
  };

  for (size_t i = 0; i < lengthof(formats); i++) {
    if ($(renderContext.device, textureSupportsFormat, formats[i], SDL_GPU_TEXTURETYPE_2D_ARRAY, usage)) {
      return formats[i];
    }
  }

  Com_Warn("Neither 32-bit float nor 24-bit depth can be sampled; the sun's shadows may flicker\n");
  return SDL_GPU_TEXTUREFORMAT_D16_UNORM;
}

/**
 * @brief Initializes shadow atlas textures, samplers, and pipelines.
 */
void R_InitShadows(void) {

  memset(&module, 0, sizeof(module));

  module.directionalFormat = R_DirectionalShadowFormat();

  memset(&renderShadowAtlas, 0, sizeof(renderShadowAtlas));

  renderShadowAtlas.tileSize = Maxi(r_shadowTileSize->integer, 128);

  const Uint32 atlasSize = SHADOW_ATLAS_LIGHTS_PER_ROW * renderShadowAtlas.tileSize;

  for (int32_t face = 0; face < 6; face++) {
    renderShadowAtlas.textures[face] = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
      .type = SDL_GPU_TEXTURETYPE_2D,
      .format = SDL_GPU_TEXTUREFORMAT_D16_UNORM,
      .usage = SDL_GPU_TEXTUREUSAGE_DEPTH_STENCIL_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER,
      .width = atlasSize,
      .height = atlasSize,
      .layer_count_or_depth = 1,
      .num_levels = 1,
      .sample_count = SDL_GPU_SAMPLECOUNT_1,
    }, NULL);

    $(renderShadowAtlas.textures[face], setName, va("shadow atlas %d", face));
  }

  renderShadowAtlas.sampler = $(renderContext.device, createSamplerShadowCompare);

  Shader *vertexShader = $(renderContext.device, loadShader, "shaders/shadow_vs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_uniform_buffers = 2,
  });

  Shader *fragmentShader = $(renderContext.device, loadShader, "shaders/shadow_fs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_uniform_buffers = 1,
  });

  SDL_GPUGraphicsPipelineCreateInfo info = {
    .vertex_shader = vertexShader->shader,
    .fragment_shader = fragmentShader->shader,
    .primitive_type = SDL_GPU_PRIMITIVETYPE_TRIANGLELIST,
    .vertex_input_state = {
      .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
        { .slot = 0, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
        { .slot = 1, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      },
      .num_vertex_buffers = 2,
      .vertex_attributes = (SDL_GPUVertexAttribute[]) {
        { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
        { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
      },
      .num_vertex_attributes = 2,
    },
    .rasterizer_state = {
      .fill_mode = SDL_GPU_FILLMODE_FILL,
      .cull_mode = SDL_GPU_CULLMODE_NONE,
      .front_face = SDL_GPU_FRONTFACE_COUNTER_CLOCKWISE,
      .enable_depth_clip = false,
    },
    .depth_stencil_state = {
      .compare_op = SDL_GPU_COMPAREOP_LESS_OR_EQUAL,
      .enable_depth_test = true,
      .enable_depth_write = true,
    },
    .target_info = {
      .num_color_targets = 0,
      .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D16_UNORM,
      .has_depth_stencil_target = true,
    },
  };

  module.bspOpaquePipeline = $(renderContext.device, createGraphicsPipeline, &info);

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
    },
    .num_vertex_attributes = 2,
  };

  module.meshOpaquePipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(vertexShader);
  release(fragmentShader);

  Shader *alphaTestVertexShader = $(renderContext.device, loadShader, "shaders/shadow_vs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_uniform_buffers = 2,
  });

  Shader *alphaTestFragmentShader = $(renderContext.device, loadShader, "shaders/shadow_fs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = 1,
    .num_uniform_buffers = 2,
  });

  info.vertex_shader = alphaTestVertexShader->shader;
  info.fragment_shader = alphaTestFragmentShader->shader;
  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderMeshVertex, diffusemap) },
    },
    .num_vertex_attributes = 3,
  };

  module.meshAlphaTestPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
      { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderBspVertex, diffusemap) },
    },
    .num_vertex_attributes = 3,
  };

  module.bspAlphaTestPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(alphaTestVertexShader);
  release(alphaTestFragmentShader);

  Shader *directionalVertexShader = $(renderContext.device, loadShader, "shaders/shadow_directional_vs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_uniform_buffers = 2,
  });

  Shader *directionalFragmentShader = $(renderContext.device, loadShader, "shaders/shadow_directional_fs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
  });

  // a directional map's depth is the rasterized depth of an orthographic projection, and so
  // linear; the slope-scaled bias keeps surfaces at a glancing angle to the light clear of their
  // own shadow, across the 3x3 kernel and the receiver's normal offset
  SDL_GPUGraphicsPipelineCreateInfo directionalInfo = info;
  directionalInfo.vertex_shader = directionalVertexShader->shader;
  directionalInfo.fragment_shader = directionalFragmentShader->shader;
  directionalInfo.rasterizer_state.enable_depth_bias = true;
  directionalInfo.rasterizer_state.depth_bias_constant_factor = 1.f;
  directionalInfo.rasterizer_state.depth_bias_slope_factor = 3.f;
  directionalInfo.target_info.depth_stencil_format = module.directionalFormat;
  directionalInfo.target_info.has_depth_stencil_target = true;

  directionalInfo.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
      { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
    },
    .num_vertex_attributes = 2,
  };

  module.directionalBspPipeline = $(renderContext.device, createGraphicsPipeline, &directionalInfo);

  directionalInfo.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
    },
    .num_vertex_attributes = 2,
  };

  module.directionalMeshPipeline = $(renderContext.device, createGraphicsPipeline, &directionalInfo);

  release(directionalVertexShader);
  release(directionalFragmentShader);

  Shader *directionalAlphaTestVertexShader = $(renderContext.device, loadShader, "shaders/shadow_directional_vs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_uniform_buffers = 2,
  });

  Shader *directionalAlphaTestFragmentShader = $(renderContext.device, loadShader, "shaders/shadow_directional_fs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = 1,
    .num_uniform_buffers = 2,
  });

  directionalInfo.vertex_shader = directionalAlphaTestVertexShader->shader;
  directionalInfo.fragment_shader = directionalAlphaTestFragmentShader->shader;

  directionalInfo.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderBspVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
      { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderBspVertex, diffusemap) },
    },
    .num_vertex_attributes = 3,
  };

  module.directionalBspAlphaTestPipeline = $(renderContext.device, createGraphicsPipeline, &directionalInfo);

  directionalInfo.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderMeshVertex, diffusemap) },
    },
    .num_vertex_attributes = 3,
  };

  module.directionalMeshAlphaTestPipeline = $(renderContext.device, createGraphicsPipeline, &directionalInfo);

  release(directionalAlphaTestVertexShader);
  release(directionalAlphaTestFragmentShader);

  renderShadowAtlas.directionalSize = Clampf(r_shadowDirectionalSize->integer, 1024, 8192);

  module.directionalFallback = R_CreateDirectionalShadowTexture(1, 1);
  renderShadowAtlas.directional = module.directionalFallback;

  module.repeatSampler = $(renderContext.device, createSamplerLinearRepeat);

  SDL_GPUGraphicsPipelineCreateInfo clearInfo = {
    .primitive_type = SDL_GPU_PRIMITIVETYPE_TRIANGLELIST,
    .rasterizer_state = {
      .fill_mode = SDL_GPU_FILLMODE_FILL,
      .cull_mode = SDL_GPU_CULLMODE_NONE,
      .front_face = SDL_GPU_FRONTFACE_COUNTER_CLOCKWISE,
    },
    .depth_stencil_state = {
      .compare_op = SDL_GPU_COMPAREOP_ALWAYS,
      .enable_depth_test = true,
      .enable_depth_write = true,
    },
    .target_info = {
      .num_color_targets = 0,
      .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D16_UNORM,
      .has_depth_stencil_target = true,
    },
  };

  module.clearPipeline = $(renderContext.device, loadGraphicsPipeline,
    "shaders/shadow_clear_vs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    },
    "shaders/shadow_clear_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    },
    &clearInfo);

  module.lightView[0] = Mat4_LookAt(Vec3_Zero(), MakeVec3( 1.f,  0.f,  0.f), MakeVec3(0.f, -1.f,  0.f));
  module.lightView[1] = Mat4_LookAt(Vec3_Zero(), MakeVec3(-1.f,  0.f,  0.f), MakeVec3(0.f, -1.f,  0.f));
  module.lightView[2] = Mat4_LookAt(Vec3_Zero(), MakeVec3( 0.f,  1.f,  0.f), MakeVec3(0.f,  0.f,  1.f));
  module.lightView[3] = Mat4_LookAt(Vec3_Zero(), MakeVec3( 0.f, -1.f,  0.f), MakeVec3(0.f,  0.f, -1.f));
  module.lightView[4] = Mat4_LookAt(Vec3_Zero(), MakeVec3( 0.f,  0.f,  1.f), MakeVec3(0.f, -1.f,  0.f));
  module.lightView[5] = Mat4_LookAt(Vec3_Zero(), MakeVec3( 0.f,  0.f, -1.f), MakeVec3(0.f, -1.f,  0.f));
}

/**
 * @brief Shuts down all shadow mapping resources.
 */
void R_ShutdownShadows(void) {

  module.bspOpaquePipeline = release(module.bspOpaquePipeline);
  module.bspAlphaTestPipeline = release(module.bspAlphaTestPipeline);
  module.meshOpaquePipeline = release(module.meshOpaquePipeline);
  module.meshAlphaTestPipeline = release(module.meshAlphaTestPipeline);
  module.clearPipeline = release(module.clearPipeline);
  module.directionalBspPipeline = release(module.directionalBspPipeline);
  module.directionalBspAlphaTestPipeline = release(module.directionalBspAlphaTestPipeline);
  module.directionalMeshPipeline = release(module.directionalMeshPipeline);
  module.directionalMeshAlphaTestPipeline = release(module.directionalMeshAlphaTestPipeline);
  module.repeatSampler = release(module.repeatSampler);

  if (renderShadowAtlas.directional != module.directionalFallback) {
    release(renderShadowAtlas.directional);
  }
  renderShadowAtlas.directional = NULL;
  module.directionalLayers = 0;
  module.directionalFallback = release(module.directionalFallback);
  renderShadowAtlas.sampler = release(renderShadowAtlas.sampler);

  for (int32_t face = 0; face < 6; face++) {
    renderShadowAtlas.textures[face] = release(renderShadowAtlas.textures[face]);
  }
}
