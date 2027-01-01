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
 * @brief The locals of an entity of instances, which `shadow_vs` reads as its `fade`: no distance
 * or band, as the point lights' shadows do not dissolve, but the model's radius, with which it
 * culls the instances that cannot reach the light.
 */
typedef struct {
  Mat4 model;
  Mat4 lightView;
  Vec4 lightOrigin;
  float lerp;
  float padding[3];
  Vec4 fade;
} RenderShadowInstancedLocals;

static_assert(offsetof(RenderShadowInstancedLocals, fade) == 160 && sizeof(RenderShadowInstancedLocals) == 176,
              "RenderShadowInstancedLocals must match localsBlock in shadow_vs.glsl");

/**
 * @brief A directional light's shadow cascades.
 */
typedef struct {
  /**
   * @brief The transform from world space to the light's space, which looks down -z.
   */
  Mat4 view;

  /**
   * @brief The count of cascades.
   */
  int32_t cascades;

  /**
   * @brief Each cascade's extents in the light's space.
   */
  Box3 bounds[MAX_DIRECTIONAL_SHADOW_CASCADES];

  /**
   * @brief Each cascade's transform from world space to its shadow map.
   */
  Mat4 shadows[MAX_DIRECTIONAL_SHADOW_CASCADES];

  /**
   * @brief The world size of a texel of each cascade.
   */
  float texels[MAX_DIRECTIONAL_SHADOW_CASCADES];

  /**
   * @brief Whether each cascade is drawn this frame, or keeps the map, and the transform to it, that it has.
   */
  bool redraw[MAX_DIRECTIONAL_SHADOW_CASCADES];

  /**
   * @brief The light's direction, and the first of its layers, when its farthest cascade was last fit: with another of
   * either, no cascade may keep its map. Zero until the light first casts shadows in a world.
   */
  Vec3 direction;
  int32_t layer;

  /**
   * @brief The count of frames that the light has been fit for, by which its farthest cascades take turns.
   */
  uint32_t frame;

  /**
   * @brief The share of the last cascade, in from each of its edges, across which its shadows fade
   * out, where it spans only the world's `shadow_bounds`; or 0, where it spans the whole world.
   */
  float fade;
} RenderDirectionalCascades;

/**
 * @brief The frames for which the farthest cascade keeps its map, and the one before it, whose shadows are so far off
 * that a frame's movement is less than a texel of theirs. They are never drawn in the same frame.
 */
#define R_SHADOW_FARTHEST_FRAMES 8
#define R_SHADOW_FAR_FRAMES 2

/**
 * @brief The least width, in units, of a world whose farthest cascades keep their maps. In a smaller one they cover what
 * is near enough, and sharply enough, that a player who runs would be seen to leave their shadow behind, and be shaded by
 * it.
 */
#define R_SHADOW_KEEP_WORLD 12288.f

/**
 * @brief The cosine of the angle that a light may turn while its cascades keep their maps, which the sun takes minutes
 * to turn, and another light in its place does not keep to.
 */
#define R_SHADOW_KEEP_COSINE .99999f

/**
 * @brief The least size, in texels of a cascade that keeps its map, of a mesh that casts into it. A smaller one, as an
 * aircraft is in the farthest, casts a texel or two, and by moving away from them could fall into its own shadow.
 */
#define R_SHADOW_KEEP_TEXELS 4.f

/**
 * @brief The width of the band beyond the world's `shadow_bounds`, as a share of their larger side,
 * across the light, over which the sun's shadows fade out, so that they end on no line across the
 * land beyond: a kilometre or so on a map 16 km across.
 */
#define R_SHADOW_BOUNDS_FADE (1.f / 16.f)

/**
 * @brief The size of a player model view's directional shadow maps, whose one cascade spans only its
 * models: an aircraft's wingspan across 2048 texels is as fine as the world's nearest cascade.
 */
#define R_PLAYER_MODEL_SHADOW_SIZE 2048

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
 * @brief The locals of an entity of instances, whose `fade` is the distance beyond which they are
 * not drawn, the width of the band in which they dissolve, the model's radius, and how fast they shiver in
 * the wind, which leans them as it does what casts them.
 */
typedef struct {
  Mat4 model;
  Mat4 shadow;
  float lerp;
  float dissolve;
  float padding[2];
  Vec4 fade;
  RenderInstanceSway sway;
} RenderDirectionalShadowInstancedLocals;

static_assert(offsetof(RenderDirectionalShadowInstancedLocals, fade) == 144 && sizeof(RenderDirectionalShadowInstancedLocals) == 448,
              "RenderDirectionalShadowInstancedLocals must match localsBlock in shadow_directional_vs.glsl");

/**
 * @brief The shadow maps of a kind of view's directional lights.
 */
typedef struct {
  /**
   * @brief The maps, or the fallback's texel until a light of such a view first casts shadows, and their
   * layers, a cascade's to each.
   */
  Texture *texture;
  Uint32 layers;

  /**
   * @brief The lights' cascades, fit to the last such view to draw its maps.
   */
  RenderDirectionalCascades cascades[MAX_DIRECTIONAL_LIGHTS];
} RenderDirectionalShadows;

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
   * @brief The mesh shadow pipelines for entities of instances, which read a third vertex buffer of
   * them at the instance rate.
   */
  GraphicsPipeline *meshOpaqueInstancedPipeline;
  GraphicsPipeline *meshAlphaTestInstancedPipeline;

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
   * @brief The directional mesh pipelines for entities of instances.
   */
  GraphicsPipeline *directionalMeshInstancedPipeline;
  GraphicsPipeline *directionalMeshAlphaTestInstancedPipeline;

  /**
   * @brief The single texel bound as the directional shadow maps until they are allocated.
   */
  Texture *directionalFallback;

  /**
   * @brief The directional shadow maps of the world's views, whose subviews sample those same maps; and of
   * player model views, which are apart, because the world's subviews may sample the world's before the next
   * frame draws them anew.
   */
  RenderDirectionalShadows worldShadows, playerModelShadows;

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

  /**
   * @brief The transfer buffer that the map of the clouds' shadows is uploaded through, and the
   * texels, the revision and the size of the map that it last uploaded, which the client game draws
   * anew only from time to time.
   */
  TransferBuffer *cloudTransfer;
  const uint8_t *cloudTexels;
  uint32_t cloudRevision;
  int32_t cloudSize;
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

  // a buffer's placements change in place, as grass refills, so the buffer alone does not say what
  // was drawn from it
  if (e->instances) {
    hash = R_HashShadowBytes(hash, &e->instances, sizeof(e->instances));
    hash = R_HashShadowBytes(hash, &e->instances->generation, sizeof(e->instances->generation));
    hash = R_HashShadowBytes(hash, &e->instances->count, sizeof(e->instances->count));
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

  // the light's shadows are kept from frame to frame, and are of the full land
  if (draw->surface & (SURF_SKY | SURF_MASK_BLEND | SURF_MATERIAL | SURF_LIQUID | SURF_LOD | SURF_MASK_NO_DRAW_ELEMENTS)) {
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
  renderDiagnostics->shadowDraws++;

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

  const bool instanced = e->instances != NULL;

  if (instanced && (!e->instances->buffer || !e->instances->count)) {
    return;
  }

  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
    .buffer = mesh->elementsBuffer->buffer
  }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  const uint32_t stride = sizeof(RenderMeshVertex);

  if (instanced) {
    $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderShadowInstancedLocals) {
      .model = e->matrix,
      .lightView =  module.lightView[module.face],
      .lightOrigin = Vec3_ToVec4(l->origin, l->radius),
      .lerp = e->lerp,
      .fade = MakeVec4(0.f, 0.f, R_InstanceModelRadius(e), 0.f),
    }, sizeof(RenderShadowInstancedLocals));

    $(pass, bindVertexBuffers, 2, &(SDL_GPUBufferBinding) { .buffer = e->instances->buffer->buffer }, 1);
  } else {
    $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderShadowLocals) {
      .model = e->matrix,
      .lightView =  module.lightView[module.face],
      .lightOrigin = Vec3_ToVec4(l->origin, l->radius),
      .lerp = e->lerp,
    }, sizeof(RenderShadowLocals));
  }

  const RenderMeshFace *face = mesh->faces;
  for (int32_t i = 0; i < mesh->numFaces; i++, face++) {

    const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
    if (!material) {
      continue;
    }

    if (material->def->surface & SURF_MASK_BLEND) {
      continue;
    }

    GraphicsPipeline *pipeline = instanced ? module.meshOpaqueInstancedPipeline : module.meshOpaquePipeline;

    if (material->def->surface & SURF_ALPHA_TEST) {
      pipeline = instanced ? module.meshAlphaTestInstancedPipeline : module.meshAlphaTestPipeline;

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
    $(pass, drawIndexedPrimitives, face->numElements, instanced ? e->instances->count : 1, firstIndex, 0, 0);
    renderDiagnostics->shadowDraws++;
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
 * @return The count of a directional light's shadow cascades.
 */
static int32_t R_DirectionalShadowCascades(void) {
  return Mini(Maxi(r_shadowDirectionalCascades->integer, 2), MAX_DIRECTIONAL_SHADOW_CASCADES);
}

/**
 * @return The view of a directional light, from the origin, along its direction.
 */
static Mat4 R_DirectionalLightView(const RenderLight *l) {

  const Vec3 dir = Vec3_Normalize(l->direction);
  const Vec3 up = fabsf(dir.z) > .99f ? MakeVec3(1.f, 0.f, 0.f) : MakeVec3(0.f, 0.f, 1.f);

  return Mat4_LookAt(Vec3_Zero(), dir, up);
}

/**
 * @brief Sets a cascade to the bounds, in its light's view, whose texels are so wide.
 */
static void R_SetDirectionalCascade(RenderDirectionalCascades *out, int32_t cascade, const Box3 bounds, float texel) {

  const Mat4 clip = MakeMat4((const float[]) {
    1.f, 0.f, 0.f, 0.f,
    0.f, 1.f, 0.f, 0.f,
    0.f, 0.f, .5f, 0.f,
    0.f, 0.f, .5f, 1.f
  });

  // the light looks down -z, so the nearest of the bounds is the greatest z
  const Mat4 ortho = Mat4_FromOrtho(bounds.mins.x, bounds.maxs.x, bounds.mins.y, bounds.maxs.y, -bounds.maxs.z, -bounds.mins.z);

  out->bounds[cascade] = bounds;
  out->shadows[cascade] = Mat4_Concat(clip, Mat4_Concat(ortho, out->view));
  out->texels[cascade] = texel;
}

/**
 * @brief Fits the light's cascades to the view: each but the last a square across the light, about
 * the view, a quarter the size of the next, the farthest reaching `r_shadowDirectionalDistance` from
 * it; and the last the whole world, or the part of it that the world's `shadow_bounds` names.
 * @details The squares depend on nothing but where the view is: not on the way that it looks, nor on
 * its field of view, so that turning, banking and zooming move no cascade's edge across the world.
 * As each is a quarter the size of the next, the texels of the cascade that draws a shadow are about
 * the same size on screen wherever it falls. Each square is held to whole texels from the view's
 * `shadowAnchor`, so that its texels move only as the anchor does, and the edges of the shadows on
 * what holds still with the anchor hold still: the world's, for the world's origin, or the view's
 * own subject's, for its own. Every cascade spans the world's depth along the light, to take in all
 * that may cast a shadow into it.
 */
static void R_FitWorldCascades(const RenderView *view, const RenderLight *l, int32_t index, int32_t layer) {

  RenderDirectionalCascades *out = &module.worldShadows.cascades[index];

  out->view = R_DirectionalLightView(l);

  const Box3 world = Mat4_TransformBounds(out->view, renderModels.world->bounds);

  const float size = renderShadowAtlas.directionalSize;
  const float distance = Maxf(1.f, r_shadowDirectionalDistance->value);

  const Vec3 eye = Mat4_Transform(out->view, view->origin);
  const Vec3 anchor = Mat4_Transform(out->view, view->shadowAnchor);

  const int32_t cascades = R_DirectionalShadowCascades();
  const Vec3 direction = Vec3_Normalize(l->direction);

  const Vec3 across = Box3_Size(renderModels.world->bounds);
  const bool large = Maxf(across.x, across.y) >= R_SHADOW_KEEP_WORLD;

  const bool keep = large && r_shadowDirectionalKeep->integer && out->cascades == cascades && out->layer == layer &&
                    Vec3_Dot(out->direction, direction) >= R_SHADOW_KEEP_COSINE;

  if (!keep) {
    out->direction = direction;
    out->layer = layer;
    out->fade = 0.f;
  }

  out->cascades = cascades;

  out->frame++;

  for (int32_t i = 0; i < out->cascades; i++) {

    out->redraw[i] = true;

    if (keep && i == out->cascades - 1) {
      out->redraw[i] = out->frame % R_SHADOW_FARTHEST_FRAMES == 1;
    } else if (keep && i == out->cascades - 2) {
      out->redraw[i] = out->frame % R_SHADOW_FAR_FRAMES == 0;
    }

    if (!out->redraw[i]) {
      continue;
    }

    if (i == out->cascades - 1) {
      out->direction = direction;
    }

    Box3 bounds = world;
    float texel;

    if (i < out->cascades - 1) {
      const float half = distance / powf(4.f, (float) (out->cascades - 2 - i));
      texel = 2.f * half / size;

      const float x = anchor.x + roundf((eye.x - anchor.x) / texel) * texel;
      const float y = anchor.y + roundf((eye.y - anchor.y) / texel) * texel;

      bounds.mins.x = x - half;
      bounds.mins.y = y - half;
      bounds.maxs.x = x + half;
      bounds.maxs.y = y + half;
    } else {
      const Box3 part = renderModels.world->bsp->shadowBounds;
      if (!Box3_IsNull(part)) {
        const Box3 square = Mat4_TransformBounds(out->view, part);

        const Vec3 sides = Box3_Size(square);
        const float band = Maxf(sides.x, sides.y) * R_SHADOW_BOUNDS_FADE;

        bounds.mins.x = square.mins.x - band;
        bounds.mins.y = square.mins.y - band;
        bounds.maxs.x = square.maxs.x + band;
        bounds.maxs.y = square.maxs.y + band;

        out->fade = band / (Maxf(sides.x, sides.y) + 2.f * band);
      }

      const Vec3 extent = Box3_Size(bounds);
      texel = Maxf(extent.x, extent.y) / size;
    }

    R_SetDirectionalCascade(out, i, bounds, texel);
  }
}

/**
 * @brief Fits a player model view's directional light's one cascade to its models, which are all that
 * there is for its light to shadow: they stand in no world, about which the world's cascades are fit.
 */
static void R_FitPlayerModelCascades(const RenderView *view, const RenderLight *l, int32_t index) {

  RenderDirectionalCascades *out = &module.playerModelShadows.cascades[index];

  out->view = R_DirectionalLightView(l);

  Box3 bounds = Box3_Null();

  const RenderEntity *e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {
    if (IS_MESH_MODEL(e->model)) {
      bounds = Box3_Union(bounds, Mat4_TransformBounds(out->view, e->absModelBounds));
    }
  }

  if (Box3_IsNull(bounds)) {
    bounds = Box3_FromCenterRadius(Vec3_Zero(), 1.f);
  }

  // square, so that a texel is as wide as it is tall, and a little larger, so that the filter's taps
  // at the edges fall within it
  const Vec3 center = Box3_Center(bounds);
  const Vec3 size = Box3_Size(bounds);
  const float half = Maxf(size.x, size.y) * .5f * 1.05f;

  bounds.mins.x = center.x - half;
  bounds.maxs.x = center.x + half;
  bounds.mins.y = center.y - half;
  bounds.maxs.y = center.y + half;

  const float depth = Maxf(size.z * .05f, 1.f);
  bounds.mins.z -= depth;
  bounds.maxs.z += depth;

  out->cascades = 1;
  out->redraw[0] = true;
  R_SetDirectionalCascade(out, 0, bounds, 2.f * half / R_PLAYER_MODEL_SHADOW_SIZE);
}

/**
 * @return The shadow maps of the view's directional lights: a player model view's own, else the world's.
 */
static RenderDirectionalShadows *R_DirectionalShadows(const RenderView *view) {
  return view->type == VIEW_PLAYER_MODEL ? &module.playerModelShadows : &module.worldShadows;
}

/**
 * @see r_shadow.h
 */
Texture *R_DirectionalShadowTexture(const RenderView *view) {
  return R_DirectionalShadows(view)->texture;
}

/**
 * @brief The cosine of the angle within which a directional light is the one that the map of the
 * clouds' shadows was drawn along: some 10 degrees, as the sun moves on between the client game's
 * maps, and a second sun is not.
 */
#define R_CLOUD_SHADOW_ALIGNMENT .985f

/**
 * @return How much of their shadows the clouds cast in the view's directional lights that cast
 * shadows, from 0 to 1: none where the client game gives the view no map of them, or `r_cloudShadows`
 * is 0, and none in a view of no world, as the player model's.
 */
float R_CloudShadowStrength(const RenderView *view) {

  const RenderCloudShadows *clouds = &view->cloudShadows;

  if (!clouds->texels || clouds->size < 2 || !renderModels.world || view->type == VIEW_PLAYER_MODEL) {
    return 0.f;
  }

  if (clouds->direction.z <= 0.f || clouds->top <= clouds->base) {
    return 0.f;
  }

  if (clouds->maxs.x <= clouds->mins.x || clouds->maxs.y <= clouds->mins.y) {
    return 0.f;
  }

  return Clampf01(clouds->strength) * Clampf01(r_cloudShadows->value);
}

/**
 * @return The map of the clouds' shadows to bind, or a single white texel, all of the light, until
 * the client game first draws one. Nothing samples it unless the view's clouds cast shadows.
 */
SDL_GPUTexture *R_CloudShadowTexture(void) {
  return (renderShadowAtlas.clouds ?: renderContext.nullTexture)->texture;
}

/**
 * @brief Uploads the map of the clouds' shadows that the client game has given the view, if it has
 * drawn it anew since it was last uploaded: from time to time, not each frame, as the clouds drift
 * and the light turns. It is uploaded before the view's scene is drawn, with its depth, so that it
 * and its subviews read the map that their uniforms describe.
 */
void R_UpdateCloudShadows(const RenderView *view, CommandBuffer *commands) {

  if (R_CloudShadowStrength(view) <= 0.f) {
    return;
  }

  const RenderCloudShadows *clouds = &view->cloudShadows;

  if (clouds->texels == module.cloudTexels && clouds->revision == module.cloudRevision && clouds->size == module.cloudSize) {
    return;
  }

  const Uint32 size = (Uint32) clouds->size;

  if (clouds->size != module.cloudSize || !renderShadowAtlas.clouds) {

    release(renderShadowAtlas.clouds);
    release(module.cloudTransfer);

    renderShadowAtlas.clouds = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
      .type = SDL_GPU_TEXTURETYPE_2D,
      .format = SDL_GPU_TEXTUREFORMAT_R8_UNORM,
      .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER,
      .width = size,
      .height = size,
      .layer_count_or_depth = 1,
      .num_levels = 1,
      .sample_count = SDL_GPU_SAMPLECOUNT_1,
    }, NULL);

    $(renderShadowAtlas.clouds, setName, "cloud shadows");

    module.cloudTransfer = $(renderContext.device, createTransferBuffer, &(SDL_GPUTransferBufferCreateInfo) {
      .usage = SDL_GPU_TRANSFERBUFFERUSAGE_UPLOAD,
      .size = size * size,
    });
  }

  $(module.cloudTransfer, write, clouds->texels, size * size, true);

  CopyPass *pass = $(commands, beginCopyPass);

  $(pass, uploadTexture, &(SDL_GPUTextureTransferInfo) {
    .transfer_buffer = module.cloudTransfer->buffer,
    .pixels_per_row = size,
    .rows_per_layer = size,
  }, &(SDL_GPUTextureRegion) {
    .texture = renderShadowAtlas.clouds->texture,
    .w = size,
    .h = size,
    .d = 1,
  }, true);

  pass = release(pass);

  module.cloudTexels = clouds->texels;
  module.cloudRevision = clouds->revision;
  module.cloudSize = clouds->size;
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

  // the shadow maps' layers are the casting lights', in order: one that casts none takes none
  int32_t caster = 0;

  const RenderLight *l = view->directionalLights;
  for (int32_t i = 0; i < view->numDirectionalLights; i++, l++) {

    RenderDirectionalLightUniform *out = &block->directionalLights[i];

    out->direction = Vec3_ToVec4(Vec3_Negate(Vec3_Normalize(l->direction)), 0.f);
    out->color = Vec3_ToVec4(l->color, l->intensity);

    memset(out->texels, 0, sizeof(out->texels));
    out->cascades = out->layer = 0;
    out->clouds = out->fade = 0.f;

    // a player model view casts its own, with or without a world
    if ((l->flags & R_LIGHT_NO_SHADOW) || (!renderModels.world && view->type != VIEW_PLAYER_MODEL)) {
      continue;
    }

    // the clouds shadow the light that their map was drawn along, which the world's shadows are
    // cast in, and not a soft one, nor another sun's
    const float clouds = R_CloudShadowStrength(view);
    if (clouds > 0.f) {
      const Vec3 toward = Vec3_Negate(Vec3_Normalize(l->direction));
      if (Vec3_Dot(toward, Vec3_Normalize(view->cloudShadows.direction)) > R_CLOUD_SHADOW_ALIGNMENT) {
        out->clouds = clouds;
      }
    }

    if (view->type == VIEW_PLAYER_MODEL) {
      R_FitPlayerModelCascades(view, l, i);
    } else if (view->type != VIEW_SUBVIEW) {
      R_FitWorldCascades(view, l, i, caster * R_DirectionalShadowCascades());
    }

    const RenderDirectionalCascades *cascades = &R_DirectionalShadows(view)->cascades[i];
    for (int32_t c = 0; c < cascades->cascades; c++) {
      out->texels[c / 4].xyzw[c % 4] = cascades->texels[c];
    }

    out->cascades = cascades->cascades;
    out->layer = caster++ * cascades->cascades;
    out->fade = cascades->fade;
    memcpy(out->shadows, cascades->shadows, sizeof(out->shadows));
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
 * @return Whether a box, in the space that @p matrix takes to the light's, may cast a shadow into the
 * light's cascade: whether it lies within the cascade's square, across the light. The square spans
 * the world's whole depth along the light, so that it takes in what stands outside it on the ground,
 * toward the light, and shades the ground within it, as a tall thing at its edge does.
 */
static bool R_IsDirectionalCascadeBox(const RenderDirectionalCascades *cascades, int32_t cascade, const Mat4 matrix, const Box3 bounds) {
  return Box3_Intersects(Mat4_TransformBounds(matrix, bounds), cascades->bounds[cascade]);
}

/**
 * @brief Draws a BSP inline model into a directional light's shadow map.
 * @details The blocks' draw elements carry their surface flags, which the lumped depth pass
 * elements do not, so that sky, which would otherwise shade the whole world, can be skipped. A block,
 * and then a draw, that lies outside the cascade's square is skipped too, as it can cast nothing into
 * it: a near cascade draws the few that the view stands among, and not the world.
 * @return The pipeline now bound, so the caller can avoid redundant re-binds across calls.
 */
static GraphicsPipeline *R_DrawDirectionalBspEntityShadow(const RenderView *view, const RenderDirectionalCascades *cascades, int32_t cascade,
                                                          const RenderEntity *e, RenderPass *pass, GraphicsPipeline *pipeline) {

  const RenderBspInlineModel *in = e->model->bspInline;

  $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderDirectionalShadowLocals) {
    .model = e->matrix,
    .shadow = cascades->shadows[cascade],
    .lerp = 0.f,
  }, sizeof(RenderDirectionalShadowLocals));

  // the blocks' bounds, and their draws', are in the model's space
  const Mat4 matrix = Mat4_Concat(cascades->view, e->matrix);

  const RenderBspBlock *block = in->blocks;
  for (int32_t i = 0; i < in->numBlocks; i++, block++) {

    if (!R_IsDirectionalCascadeBox(cascades, cascade, matrix, block->visibleBounds)) {
      continue;
    }

    const int32_t lod = R_BspBlockLod(view, block);

    const RenderBspDrawElements *draw = block->drawElements;
    for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

      if (!R_IsBspLod(draw, lod)) {
        continue;
      }

      if (draw->surface & (SURF_SKY | SURF_MASK_BLEND | SURF_MATERIAL | SURF_LIQUID | SURF_MASK_NO_DRAW_ELEMENTS)) {
        continue;
      }

      if (!R_IsDirectionalCascadeBox(cascades, cascade, matrix, draw->bounds)) {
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
      renderDiagnostics->shadowDraws++;
    }
  }

  return pipeline;
}

/**
 * @brief Draws a mesh entity into a directional light's shadow map. Translucent faces cast no
 * shadow.
 * @return The pipeline now bound, so the caller can avoid redundant re-binds across calls.
 */
static GraphicsPipeline *R_DrawDirectionalMeshEntityShadow(const RenderView *view, const RenderEntity *e, const Mat4 shadow, RenderPass *pass, GraphicsPipeline *pipeline) {

  const RenderMeshModel *mesh = e->model->mesh;

  if (!mesh->elementsBuffer) {
    return pipeline;
  }

  const bool instanced = e->instances != NULL;

  if (instanced && (!e->instances->buffer || !e->instances->count)) {
    return pipeline;
  }

  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
    .buffer = mesh->elementsBuffer->buffer
  }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  if (instanced) {
    $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderDirectionalShadowInstancedLocals) {
      .model = e->matrix,
      .shadow = shadow,
      .lerp = e->lerp,
      .fade = MakeVec4(e->fadeDistance, e->fadeDistance * R_ENTITY_DISSOLVE, R_InstanceModelRadius(e), e->sway.y),
      .sway = R_InstanceSway(view, e),
    }, sizeof(RenderDirectionalShadowInstancedLocals));

    $(pass, bindVertexBuffers, 2, &(SDL_GPUBufferBinding) { .buffer = e->instances->buffer->buffer }, 1);
  } else {
    $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &(const RenderDirectionalShadowLocals) {
      .model = e->matrix,
      .shadow = shadow,
      .lerp = e->lerp,
      .dissolve = e->dissolve,
    }, sizeof(RenderDirectionalShadowLocals));
  }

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
      ? (instanced ? module.directionalMeshAlphaTestInstancedPipeline : module.directionalMeshAlphaTestPipeline)
      : (instanced ? module.directionalMeshInstancedPipeline : module.directionalMeshPipeline);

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
    $(pass, drawIndexedPrimitives, face->numElements, instanced ? e->instances->count : 1, firstIndex, 0, 0);
    renderDiagnostics->shadowDraws++;
  }

  return pipeline;
}

/**
 * @brief Creates the directional lights' shadow maps, a layer for each cascade of each.
 * @details Each cascade spans the world's depth along the light, which 16 bits would step through
 * by tens of centimetres on a map built a unit to the metre, so that thin parts lose their shadows,
 * and the depth bias, a step, lifts every shadow off its caster by as much. In 32 bits of float, a
 * step is a millimetre or less.
 */
static Texture *R_CreateDirectionalShadowTexture(Uint32 size, Uint32 layers) {

  Texture *texture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_2D_ARRAY,
    .format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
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
 * @brief Renders the shadow maps of the view's directional lights.
 * @details The nearer cascades follow the view and all that moves about it, and are redrawn every frame. The
 * two farthest of a large world keep their maps for some frames, by `R_FitWorldCascades`. The maps are allocated when the view's directional
 * lights first cast shadows, so that a world without them spends no memory on them.
 */
static void R_DrawDirectionalShadows(const RenderView *view) {

  const bool world = view->type != VIEW_PLAYER_MODEL;

  if (!view->numDirectionalLights || (world && !renderModels.world)) {
    return;
  }

  int32_t casters = 0;
  for (int32_t i = 0; i < view->numDirectionalLights; i++) {
    casters += !(view->directionalLights[i].flags & R_LIGHT_NO_SHADOW);
  }

  if (!casters) {
    return;
  }

  // a player model view's light has one cascade
  RenderDirectionalShadows *shadows = R_DirectionalShadows(view);

  bool created = false;

  const Uint32 layers = (Uint32) casters * (world ? R_DirectionalShadowCascades() : 1);
  if (shadows->layers < layers) {
    if (shadows->texture != module.directionalFallback) {
      release(shadows->texture);
    }
    shadows->texture = R_CreateDirectionalShadowTexture(world ? renderShadowAtlas.directionalSize : R_PLAYER_MODEL_SHADOW_SIZE, layers);
    shadows->layers = layers;
    created = true;
  }

  CommandBuffer *commands = renderContext.device->commands;
  const RenderBspModel *bsp = world ? renderModels.world->bsp : NULL;

  int32_t caster = 0;

  const RenderLight *l = view->directionalLights;
  for (int32_t i = 0; i < view->numDirectionalLights; i++, l++) {

    if (l->flags & R_LIGHT_NO_SHADOW) {
      continue;
    }

    const RenderDirectionalCascades *cascades = &R_DirectionalShadows(view)->cascades[i];
    const int32_t first = caster++ * cascades->cascades;

    for (int32_t c = 0; c < cascades->cascades; c++) {

      if (!cascades->redraw[c] && !created) {
        continue;
      }

      const Mat4 shadow = cascades->shadows[c];

      RenderPass *pass = $(commands, beginRenderPass, NULL, 0, &(SDL_GPUDepthStencilTargetInfo) {
        .texture = shadows->texture->texture,
        .clear_depth = 1.f,
        .load_op = SDL_GPU_LOADOP_CLEAR,
        .store_op = SDL_GPU_STOREOP_STORE,
        .layer = (Uint8) (first + c),
      });

      $(commands, pushUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

      GraphicsPipeline *pipeline = NULL;

      const float least = cascades->texels[c] * R_SHADOW_KEEP_TEXELS;

      // the world's inline models, which a player model view has none of
      if (bsp) {
        $(pass, bindVertexBuffers, 0, (SDL_GPUBufferBinding[]) {
          { .buffer = bsp->vertexBuffer->buffer },
          { .buffer = bsp->vertexBuffer->buffer },
        }, 2);

        $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
          .buffer = bsp->elementsBuffer->buffer
        }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

        const RenderEntity *e = view->entities;
        for (int32_t j = 0; j < view->numEntities; j++, e++) {
          if (R_IsDirectionalShadowCaster(e) && IS_BSP_INLINE_MODEL(e->model) && R_IsDirectionalCascadeBox(cascades, c, cascades->view, e->absModelBounds)) {
            pipeline = R_DrawDirectionalBspEntityShadow(view, cascades, c, e, pass, pipeline);
          }
        }
      }

      const RenderEntity *e = view->entities;
      for (int32_t j = 0; j < view->numEntities; j++, e++) {
        if (R_IsDirectionalShadowCaster(e) && IS_MESH_MODEL(e->model) && R_IsDirectionalCascadeBox(cascades, c, cascades->view, e->absModelBounds)) {

          if (world && c == cascades->cascades - 1 && !e->instances && Vec3_Length(Box3_Size(e->absModelBounds)) < least) {
            continue;
          }

          pipeline = R_DrawDirectionalMeshEntityShadow(view, e, shadow, pass, pipeline);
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

  // the world's directional maps are of the last world, until each is drawn anew
  memset(module.worldShadows.cascades, 0, sizeof(module.worldShadows.cascades));

  // and the map of the clouds' shadows, which a client game that loads anew may give again
  module.cloudTexels = NULL;
  module.cloudRevision = 0;
}

/**
 * @brief Creates a mesh shadow pipeline for entities of instances: the base's, with the vertex
 * shader that reads their origin, angles and scale from a third vertex buffer, at the instance rate.
 * @param base The pipeline's state, its fragment shader included.
 * @param vertexShader The name of the instanced vertex shader.
 * @param alphaTest Whether the shader also reads the diffusemap, to discard the texels that are clear.
 */
static GraphicsPipeline *R_CreateInstancedShadowPipeline(const SDL_GPUGraphicsPipelineCreateInfo *base,
                                                         const char *vertexShader,
                                                         bool alphaTest) {

  Shader *shader = $(renderContext.device, loadShader, vertexShader, &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_uniform_buffers = 2,
  });

  SDL_GPUVertexAttribute attributes[6] = {
    { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
    { .location = 1, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
  };
  Uint32 numAttributes = 2;

  if (alphaTest) {
    attributes[numAttributes++] = (SDL_GPUVertexAttribute) {
      .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderMeshVertex, diffusemap)
    };
  }

  attributes[numAttributes++] = (SDL_GPUVertexAttribute) { .location = 9, .buffer_slot = 2, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4, .offset = 0 };
  attributes[numAttributes++] = (SDL_GPUVertexAttribute) { .location = 10, .buffer_slot = 2, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4, .offset = 16 };
  attributes[numAttributes++] = (SDL_GPUVertexAttribute) { .location = 11, .buffer_slot = 2, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4, .offset = 32 };

  SDL_GPUGraphicsPipelineCreateInfo info = *base;
  info.vertex_shader = shader->shader;

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 2, .pitch = RENDER_INSTANCE_DATA_SIZE, .input_rate = SDL_GPU_VERTEXINPUTRATE_INSTANCE },
    },
    .num_vertex_buffers = 3,
    .vertex_attributes = attributes,
    .num_vertex_attributes = numAttributes,
  };

  GraphicsPipeline *pipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(shader);

  return pipeline;
}

/**
 * @brief Initializes shadow atlas textures, samplers, and pipelines.
 */
void R_InitShadows(void) {

  memset(&module, 0, sizeof(module));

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

  renderShadowAtlas.cloudSampler = $(renderContext.device, createSamplerLinearClamp);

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
  module.meshOpaqueInstancedPipeline = R_CreateInstancedShadowPipeline(&info, "shaders/shadow_vs_instanced", false);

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
  module.meshAlphaTestInstancedPipeline = R_CreateInstancedShadowPipeline(&info, "shaders/shadow_vs_alpha_test_instanced", true);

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
  // own shadow
  SDL_GPUGraphicsPipelineCreateInfo directionalInfo = info;
  directionalInfo.vertex_shader = directionalVertexShader->shader;
  directionalInfo.fragment_shader = directionalFragmentShader->shader;
  directionalInfo.rasterizer_state.enable_depth_bias = true;
  directionalInfo.rasterizer_state.depth_bias_constant_factor = 1.f;
  directionalInfo.rasterizer_state.depth_bias_slope_factor = 2.f;
  directionalInfo.target_info.depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT;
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
  module.directionalMeshInstancedPipeline = R_CreateInstancedShadowPipeline(&directionalInfo, "shaders/shadow_directional_vs_instanced", false);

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
  module.directionalMeshAlphaTestInstancedPipeline = R_CreateInstancedShadowPipeline(&directionalInfo, "shaders/shadow_directional_vs_alpha_test_instanced", true);

  release(directionalAlphaTestVertexShader);
  release(directionalAlphaTestFragmentShader);

  renderShadowAtlas.directionalSize = Clampf(r_shadowDirectionalSize->integer, 1024, 8192);

  module.directionalFallback = R_CreateDirectionalShadowTexture(1, 1);
  module.worldShadows.texture = module.playerModelShadows.texture = module.directionalFallback;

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
  module.meshOpaqueInstancedPipeline = release(module.meshOpaqueInstancedPipeline);
  module.meshAlphaTestInstancedPipeline = release(module.meshAlphaTestInstancedPipeline);
  module.clearPipeline = release(module.clearPipeline);
  module.directionalBspPipeline = release(module.directionalBspPipeline);
  module.directionalBspAlphaTestPipeline = release(module.directionalBspAlphaTestPipeline);
  module.directionalMeshPipeline = release(module.directionalMeshPipeline);
  module.directionalMeshAlphaTestPipeline = release(module.directionalMeshAlphaTestPipeline);
  module.directionalMeshInstancedPipeline = release(module.directionalMeshInstancedPipeline);
  module.directionalMeshAlphaTestInstancedPipeline = release(module.directionalMeshAlphaTestInstancedPipeline);
  module.repeatSampler = release(module.repeatSampler);

  RenderDirectionalShadows *shadows[] = { &module.worldShadows, &module.playerModelShadows };
  for (size_t i = 0; i < lengthof(shadows); i++) {
    if (shadows[i]->texture != module.directionalFallback) {
      release(shadows[i]->texture);
    }
    shadows[i]->texture = NULL;
    shadows[i]->layers = 0;
  }

  module.directionalFallback = release(module.directionalFallback);
  renderShadowAtlas.sampler = release(renderShadowAtlas.sampler);

  renderShadowAtlas.clouds = release(renderShadowAtlas.clouds);
  renderShadowAtlas.cloudSampler = release(renderShadowAtlas.cloudSampler);
  module.cloudTransfer = release(module.cloudTransfer);
  module.cloudTexels = NULL;
  module.cloudRevision = 0;
  module.cloudSize = 0;

  for (int32_t face = 0; face < 6; face++) {
    renderShadowAtlas.textures[face] = release(renderShadowAtlas.textures[face]);
  }
}
