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

#include "r_local.h"

/**
 * @brief Additional BSP sampler slot for liquid warp textures.
 */
enum {
  BSP_SAMPLER_WARP = R_SAMPLER_MATERIAL_TOTAL,
  BSP_SAMPLER_SUBVIEW,
  BSP_SAMPLER_DIRECTIONAL_SHADOWS,
  BSP_SAMPLER_CLOUD_SHADOWS,
  BSP_NUM_SAMPLERS,
};

/**
 * @brief bsp_vs only samples the voxel caustics/occlusion and sky textures
 * (see material.glsl), at its own compact 0..2 binding numbering -- not the
 * fragment stage's absolute R_SAMPLER_VOXEL_CAUSTICS/OCCLUSION/SKY indices.
 */
enum {
  BSP_VERTEX_SAMPLER_VOXEL_CAUSTICS,
  BSP_VERTEX_SAMPLER_VOXEL_OCCLUSION,
  BSP_VERTEX_SAMPLER_SKY,
  BSP_NUM_VERTEX_SAMPLERS,
};

enum {
  BSP_UNIFORMS_GLOBALS,
  BSP_UNIFORMS_LOCALS,
  BSP_UNIFORMS_MATERIAL,
  BSP_NUM_UNIFORMS
};

/**
 * @brief Per-draw BSP uniforms, shared by both stages.
 */
typedef struct {
  Mat4 model;
  RenderActiveDynamicLights activeDynamicLights;

  /**
   * @brief The layer of textureSubviews this draw's faces sample, or `-1` for none.
   */
  int32_t subviewLayer;

  /**
   * @brief Whether that layer is stored mirrored in x, and so must be read back flipped.
   * @details A property of the view that drew the layer, not of the face's surface flags: a
   *   reflection mirrors its camera, and a refraction through the same face would not.
   */
  int32_t subviewMirrored;
} RenderBspUniformLocals;

#define MAX_STAGE_PIPELINES 16

/**
 * @brief BSP draw pipeline state and cached material-stage pipelines.
 */
static struct {
  /**
   * @brief Opaque BSP pipeline.
   */
  GraphicsPipeline *opaquePipeline;

  /**
   * @brief Alpha-test BSP pipeline.
   */
  GraphicsPipeline *alphaTestPipeline;

  /**
   * @brief Translucent BSP pipeline.
   */
  GraphicsPipeline *blendPipeline;

  /**
   * @brief Repeating linear sampler, for tiled material and stage textures.
   */
  Sampler *repeatSampler;

  /**
   * @brief Clamped linear sampler, for voxel and sky textures, and for the material textures of
   * draw elements that lie within them (`RenderBspDrawElements::clamp`).
   */
  Sampler *clampSampler;

  /**
   * @brief Whether a folded draw has bound its textures in the warp texture's sampler slot, which the draws that follow it expect to hold the warp's.
   */
  bool foldBound;

  /**
   * @brief Procedural warp texture.
   */
  Texture *warpTexture;

  /**
   * @brief Cached bound material state.
   */
  const RenderMaterial *material;
  int32_t surface;
  bool clamp;

  /**
   * @brief The locals as last pushed, so that the subview layer can be updated alone.
   */
  RenderBspUniformLocals locals;

  /**
   * @brief Cached material-stage pipelines.
   */
  RenderStagePipeline stagePipelines[MAX_STAGE_PIPELINES];
  int32_t numStagePipelines;
} module;

/**
 * @brief Pushes the per-model uniforms.
 * @details The subview layer resets to `-1` here, so a model holding no subview face never pushes
 * one; `R_PushBspSubviewLayer` sets it for the draws that do.
 */
static inline void R_PushBspUniformLocals(const RenderBspUniformLocals *locals, RenderPass *pass) {

  module.locals = *locals;
  module.locals.subviewLayer = -1;
  module.locals.subviewMirrored = 0;

  $(pass->commands, pushUniformData, SLOT_UNIFORMS_LOCALS, &module.locals, sizeof(module.locals));
}

/**
 * @brief Pushes the subview layer @p draw samples for @p view, if it differs from the one already
 * pushed.
 * @details The layer belongs to the draw elements rather than to the model, since a model may
 * hold several subview faces, so it is pushed only when it changes -- which for the overwhelming
 * majority of draws, none of which show a subview, is never.
 *
 * A subview always pushes `-1`, which is what keeps subviews from recursing: seen inside one, a
 * subview face falls back to its plain material. The layer belongs to the world's subview rather
 * than to the view being drawn, so one already drawn this frame would otherwise report its layer
 * here -- and subviews are bound the placeholder texture, not the subview texture they are being
 * drawn into, so the face would come out solid black rather than sampled.
 */
static inline void R_PushBspSubviewLayer(const RenderView *view, const RenderBspDrawElements *draw, RenderPass *pass) {

  const int32_t layer = draw->subview && view->type != VIEW_SUBVIEW ? draw->subview->layer : -1;

  const int32_t mirrored = layer >= 0 && draw->subview->view && draw->subview->view->mirrored;

  if (layer != module.locals.subviewLayer || mirrored != module.locals.subviewMirrored) {
    module.locals.subviewLayer = layer;
    module.locals.subviewMirrored = mirrored;

    $(pass->commands, pushUniformData, SLOT_UNIFORMS_LOCALS, &module.locals, sizeof(module.locals));
  }
}

/**
 * @brief Binds the state @p draw is drawn with: its pipeline, material and subview layer.
 * @param pipeline The pipeline to bind, or `NULL` to leave the bound one in place.
 * @details Material state is bound only when it changes, since draw elements arrive sorted by
 * material and surface. The subview layer keeps its own cache, because draw elements sharing a
 * material need not share a subview -- two portal faces cut from the same brush do not.
 */
static inline void R_BindBspDrawElements(const RenderView *view,
                                         const RenderBspDrawElements *draw,
                                         GraphicsPipeline *pipeline,
                                         RenderPass *pass) {

  if (draw->material != module.material || draw->surface != module.surface || draw->clamp != module.clamp) {
    module.material = draw->material;
    module.surface = draw->surface;
    module.clamp = draw->clamp;

    if (pipeline) {
      $(pass, bindPipeline, pipeline);
    }

    $(pass, bindFragmentSamplers, R_SAMPLER_MATERIAL, &(SDL_GPUTextureSamplerBinding) {
      .texture = draw->material->texture->texture->texture,
      .sampler = draw->clamp ? module.clampSampler->sampler : module.repeatSampler->sampler,
    }, 1);

    RenderMaterialUniforms material;
    R_MaterialUniforms(draw->material, draw->surface, &material);
    $(pass->commands, pushUniformData, BSP_UNIFORMS_MATERIAL, &material, sizeof(material));
  }

  R_PushBspSubviewLayer(view, draw, pass);
}

/**
 * @brief Returns the cached BSP material-stage pipeline for the given blend state. A detail stage draws with
 * its own variant of the fragment shader, which holds what it needs, and no other surface carries.
 */
static GraphicsPipeline *R_DrawBspMaterialStagePipeline(MaterialBlend src, MaterialBlend dest, bool depthWrite, bool detail, bool fold) {

  const RenderStagePipeline *p = module.stagePipelines;
  for (int32_t i = 0; i < module.numStagePipelines; i++, p++) {
    if (p->src == src && p->dest == dest && p->depthWrite == depthWrite && p->detail == detail && p->fold == fold) {
      return p->pipeline;
    }
  }

  if (module.numStagePipelines == MAX_STAGE_PIPELINES) {
    Com_Error(ERROR_DROP, "MAX_STAGE_PIPELINES\n");
  }

  Shader *vertexShader = $(renderContext.device, loadShader, "shaders/bsp_vs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_samplers = BSP_NUM_VERTEX_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = BSP_NUM_UNIFORMS,
  });

  Shader *fragmentShader = $(renderContext.device, loadShader, detail || fold ? "shaders/bsp_fs_detail" : "shaders/bsp_fs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = BSP_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = BSP_NUM_UNIFORMS,
  });

  const SDL_GPUBlendFactor s = R_BlendFactor(src);
  const SDL_GPUBlendFactor d = R_BlendFactor(dest);

  SDL_GPUGraphicsPipelineCreateInfo info = GPU_GraphicsPipeline3D;
  info.multisample_state.sample_count = renderSceneSamples;
  info.depth_stencil_state.compare_op = DEPTH_TEST;
  info.vertex_shader = vertexShader->shader;
  info.fragment_shader = fragmentShader->shader;

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_BACK;
  info.rasterizer_state.fill_mode = R_FillMode();
  info.rasterizer_state.front_face = SDL_GPU_FRONTFACE_CLOCKWISE;

  info.depth_stencil_state.enable_depth_write = depthWrite;

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = &(SDL_GPUVertexBufferDescription) {
      .slot = 0,
      .pitch = sizeof(RenderBspVertex),
      .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX,
    },
    .num_vertex_buffers = 1,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderBspVertex, position) },
      { .location = 1, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_SHORT4_NORM, .offset = offsetof(RenderBspVertex, normal) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_SHORT4_NORM, .offset = offsetof(RenderBspVertex, tangent) },
      { .location = 3, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderBspVertex, diffusemap) },
    },
    .num_vertex_attributes = 4,
  };

  info.target_info = (SDL_GPUGraphicsPipelineTargetInfo) {
    .color_target_descriptions = (SDL_GPUColorTargetDescription[]) {
      R_ViewColorTarget(fold ? GPU_BlendStateOpaque : (SDL_GPUColorTargetBlendState) {
        .enable_blend = true,
        .src_color_blendfactor = s,
        .dst_color_blendfactor = d,
        .color_blend_op = SDL_GPU_BLENDOP_ADD,
        .src_alpha_blendfactor = s,
        .dst_alpha_blendfactor = d,
        .alpha_blend_op = SDL_GPU_BLENDOP_ADD,
      }),
      {
        .format = SDL_GPU_TEXTUREFORMAT_R32_FLOAT,
        // a folded draw is the base pass, and writes the depth that the sprites read
        .blend_state = fold ? GPU_BlendStateOpaque : (SDL_GPUColorTargetBlendState) { .enable_color_write_mask = true, .color_write_mask = 0 },
      },
    },
    .num_color_targets = 2,
    .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
    .has_depth_stencil_target = true,
  };

  GraphicsPipeline *pipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(vertexShader);
  release(fragmentShader);

  RenderStagePipeline *out = &module.stagePipelines[module.numStagePipelines++];

  out->src = src;
  out->dest = dest;
  out->depthWrite = depthWrite;
  out->detail = detail;
  out->fold = fold;
  out->pipeline = pipeline;

  return out->pipeline;
}

/**
 * @return The level of detail at which the view draws the block's land: 0 for the full one, and 1 for the nearest of its
 * distant versions. Every pass of the view asks the same, so that its depth, its shadows and its surfaces are of one.
 */
int32_t R_BspBlockLod(const RenderView *view, const RenderBspBlock *block) {

  if (!(block->surface & SURF_LOD) || !r_drawBspLod->integer) {
    return 0;
  }

  const float distance = Vec3_Distance(view->origin, Box3_ClampPoint(block->visibleBounds, view->origin)) * R_LodScale(view);

  float start = renderModels.world->bsp->lodDistance ?: Maxf(1.f, r_bspLodDistance->value);

  int32_t lod = 0;
  while (lod < BSP_LOD_LEVELS && distance >= start) {
    start *= BSP_LOD_SCALE;
    lod++;
  }

  return lod;
}

/**
 * @return Whether @p block is visible, culled or occluded when drawing @p view.
 * @details The main view has hardware occlusion queries, which subsume frustum culling. A
 * subview cannot use them at all -- they were resolved for a camera somewhere else
 * entirely -- so it culls its own frustum and nothing more. Either is culled by its horizon, to
 * the faces that it draws: its query's box is its node's, which reaches up into the sky.
 */
static inline RenderVisibility R_CullBspBlock(const RenderView *view, const RenderBspBlock *block) {

  if (r_cull->value && R_CullHorizon(view, block->visibleBounds)) {
    return VISIBILITY_CULLED;
  }

  if (view->type == VIEW_SUBVIEW) {
    return R_CullBox(view, block->visibleBounds) ? VISIBILITY_CULLED : VISIBILITY_VISIBLE;
  }

  return R_OcclusionQueryVisibility(block->query);
}

/**
 * @brief Draws one material stage for a BSP draw batch.
 */
static void R_DrawBspDrawElementsMaterialStage(const RenderView *view,
                                               const RenderEntity *entity,
                                               const RenderBspDrawElements *draw,
                                               const RenderStage *stage,
                                               bool depthWrite,
                                               RenderPass *pass) {

  RenderMaterialUniforms uniforms;
  R_MaterialUniforms(draw->material, draw->surface, &uniforms);

  SDL_GPUTexture *texture, *textureNext;
  if (!R_StageUniforms(view, entity, draw, stage, &uniforms, &texture, &textureNext)) {
    return;
  }

  GraphicsPipeline *pipeline = R_DrawBspMaterialStagePipeline(stage->def->blend.src, stage->def->blend.dest, depthWrite,
                                                               (stage->flags & STAGE_DETAIL) != 0, false);
  $(pass, bindPipeline, pipeline);

  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = texture, .sampler = module.repeatSampler->sampler },
    { .texture = textureNext, .sampler = module.repeatSampler->sampler },
  }, 2);

  $(pass->commands, pushUniformData, BSP_UNIFORMS_MATERIAL, &uniforms, sizeof(uniforms));

  const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));
  $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);

  renderDiagnostics->bspTriangles += draw->numElements / 3;
}

/**
 * @return True if the base pass draws the stages of @p draw in its own fragment, and they have no pass of their own. That is the
 * ground's, which is opaque, and not a subview or an inline model's, and whose material's stages all fold.
 */
static bool R_BspFolds(const RenderBspDrawElements *draw, SDL_GPUTexture *textures[3]) {

  if (!r_foldStages->integer || !draw->material->fold.flags || !r_drawMaterialStages->integer) {
    return false;
  }

  if (draw->surface & (SURF_SKY | SURF_MASK_BLEND | SURF_ALPHA_TEST | SURF_MASK_SUBVIEW | SURF_MATERIAL)) {
    return false;
  }

  return R_MaterialFolds(draw->material, textures);
}

/**
 * @brief Draws the opaque draw elements of a worldspawn block with their stages folded into the base pass, if the material's stages
 * fold and the block lies within some of them.
 * @return True if the draw was drawn, with its stages, so that nothing else draws it. False leaves it to the base pass as it is.
 */
static bool R_DrawFoldedBspDrawElements(const RenderView *view, const RenderBspBlock *block, const RenderBspDrawElements *draw, RenderPass *pass) {

  SDL_GPUTexture *textures[3];
  if (!R_BspFolds(draw, textures)) {
    return false;
  }

  const Vec3 closest = Box3_ClampPoint(block->visibleBounds, view->origin);

  RenderMaterialUniforms uniforms;
  if (!R_FoldUniforms(draw->material, draw->surface, Vec3_Distance(closest, view->origin), &uniforms)) {
    return false;
  }

  $(pass, bindPipeline, R_DrawBspMaterialStagePipeline(BLEND_ONE, BLEND_ZERO, true, false, true));

  $(pass, bindFragmentSamplers, R_SAMPLER_MATERIAL, &(SDL_GPUTextureSamplerBinding) {
    .texture = draw->material->texture->texture->texture,
    .sampler = draw->clamp ? module.clampSampler->sampler : module.repeatSampler->sampler,
  }, 1);

  // the detail stage's texture and map, and the texture of those that darken, which are in the stage slots and the warp's
  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = textures[0], .sampler = module.repeatSampler->sampler },
    { .texture = textures[1], .sampler = module.repeatSampler->sampler },
    { .texture = textures[2], .sampler = module.repeatSampler->sampler },
  }, 3);

  $(pass->commands, pushUniformData, BSP_UNIFORMS_MATERIAL, &uniforms, sizeof(uniforms));

  R_PushBspSubviewLayer(view, draw, pass);

  const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));
  $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);

  renderDiagnostics->bspTriangles += draw->numElements / 3;

  // the state that the next draw finds bound is not the one that it would have had
  module.material = NULL;

  module.foldBound = true;

  return true;
}

/**
 * @brief Draws all active material stages for a BSP draw batch.
 * @param block The worldspawn block that holds @p draw, or `NULL`. Its bounds are in world space,
 * so a fading stage can be skipped for a block that lies wholly beyond the stage's far distance.
 */
static void R_DrawBspDrawElementsMaterialStages(const RenderView *view,
                                                const RenderEntity *entity,
                                                const RenderBspBlock *block,
                                                const RenderBspDrawElements *draw,
                                                bool depthWrite,
                                                RenderPass *pass) {

  const RenderMaterial *material = draw->material;
  if (!(material->def->stageFlags & STAGE_DRAW)) {
    return;
  }

  // the base pass drew the stages that fold, or left out those that the block is past
  if (block) {
    SDL_GPUTexture *textures[3];
    if (R_BspFolds(draw, textures)) {
      return;
    }
  }

  if (draw->material != module.material || draw->surface != module.surface || draw->clamp != module.clamp) {
    module.material = draw->material;
    module.surface = draw->surface;
    module.clamp = draw->clamp;

    $(pass, bindFragmentSamplers, R_SAMPLER_MATERIAL, &(SDL_GPUTextureSamplerBinding) {
      .texture = draw->material->texture->texture->texture,
      .sampler = draw->clamp ? module.clampSampler->sampler : module.repeatSampler->sampler,
    }, 1);
  }

  R_PushBspSubviewLayer(view, draw, pass);

  float blockDistance = -1.f;

  for (const RenderStage *stage = material->stages; stage; stage = stage->next) {

    if (!(stage->def->flags & STAGE_DRAW)) {
      continue;
    }

    if (block && (stage->def->flags & STAGE_FADE)) {

      if (blockDistance < 0.f) {
        const Vec3 closest = Box3_ClampPoint(block->visibleBounds, view->origin);
        blockDistance = Vec3_Distance(closest, view->origin);
      }

      if (blockDistance > stage->def->fade.end) {
        continue;
      }
    }

    R_DrawBspDrawElementsMaterialStage(view, entity, draw, stage, depthWrite, pass);
  }
}

/**
 * @brief Draws material stages for a BSP inline model entity.
 */
static void R_DrawBspEntityMaterialStages(const RenderView *view, const RenderEntity *entity, RenderPass *pass) {

  RenderBspUniformLocals locals = {
    .model = entity->matrix,
  };

  const RenderBspInlineModel *in = entity->model->bspInline;

  if (!IS_WORLDSPAWN(entity->model)) {
    memcpy(&locals.activeDynamicLights, &entity->activeDynamicLights, sizeof(locals.activeDynamicLights));
    R_PushBspUniformLocals(&locals, pass);
  }

  const RenderBspBlock *block = in->blocks;
  for (int32_t i = 0; i < in->numBlocks; i++, block++) {

    if (IS_WORLDSPAWN(entity->model)) {

      if (R_CullBspBlock(view, block)) {
        continue;
      }

      memcpy(&locals.activeDynamicLights, &block->activeDynamicLights, sizeof(locals.activeDynamicLights));
      R_PushBspUniformLocals(&locals, pass);
    }

    const int32_t lod = R_BspBlockLod(view, block);

    const RenderBspDrawElements *draw = block->drawElements;
    for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

      if (!R_IsBspLod(draw, lod)) {
        continue;
      }

      if (draw->surface & (SURF_SKY | SURF_MASK_BLEND)) {
        continue;
      }

      R_DrawBspDrawElementsMaterialStages(view, entity, IS_WORLDSPAWN(entity->model) ? block : NULL, draw, true, pass);
    }
  }
}

/**
 * @brief Draws the opaque draw elements in a BSP block.
 */
static void R_DrawOpaqueBspBlock(const RenderView *view, const RenderBspBlock *block, bool world, RenderPass *pass) {

  const int32_t lod = R_BspBlockLod(view, block);

  const RenderBspDrawElements *draw = block->drawElements;
  for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

    if (!R_IsBspLod(draw, lod)) {
      continue;
    }

    if (draw->surface & (SURF_SKY | SURF_MASK_BLEND | SURF_ALPHA_TEST)) {
      continue;
    }

    if (world && R_DrawFoldedBspDrawElements(view, block, draw, pass)) {
      renderDiagnostics->bspDrawElements++;
      continue;
    }

    R_BindBspDrawElements(view, draw, module.opaquePipeline, pass);

    const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));

    if (!(draw->surface & SURF_MATERIAL)) {
      $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);
      renderDiagnostics->bspTriangles += draw->numElements / 3;
    }

    renderDiagnostics->bspDrawElements++;
  }
}

/**
 * @brief Draws the alpha-tested draw elements in a BSP block.
 */
static void R_DrawAlphaTestBspBlock(const RenderView *view, const RenderBspBlock *block, RenderPass *pass) {

  const int32_t lod = R_BspBlockLod(view, block);

  const RenderBspDrawElements *draw = block->drawElements;
  for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

    if (!R_IsBspLod(draw, lod)) {
      continue;
    }

    if (!(draw->surface & SURF_ALPHA_TEST) || (draw->surface & SURF_MASK_BLEND)) {
      continue;
    }

    R_BindBspDrawElements(view, draw, NULL, pass);

    const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));

    if (!(draw->surface & SURF_MATERIAL)) {
      $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);
      renderDiagnostics->bspTriangles += draw->numElements / 3;
    }

    renderDiagnostics->bspDrawElements++;
  }
}

/**
 * @brief Draws opaque geometry for a BSP inline model entity.
 */
static void R_DrawOpaqueBspEntity(const RenderView *view, const RenderEntity *entity, RenderPass *pass) {

  RenderBspUniformLocals locals = {
    .model = entity->matrix,
  };

  const RenderBspInlineModel *in = entity->model->bspInline;

  if (!IS_WORLDSPAWN(entity->model)) {
    memcpy(&locals.activeDynamicLights, &entity->activeDynamicLights, sizeof(locals.activeDynamicLights));
    R_PushBspUniformLocals(&locals, pass);
  }

  const RenderBspBlock *block = in->blocks;
  for (int32_t i = 0; i < in->numBlocks; i++, block++) {

    if (IS_WORLDSPAWN(entity->model)) {

      const RenderVisibility visibility = R_CullBspBlock(view, block);
      renderDiagnostics->blocks[visibility]++;

      if (visibility != VISIBILITY_VISIBLE) {
        continue;
      }

      memcpy(&locals.activeDynamicLights, &block->activeDynamicLights, sizeof(locals.activeDynamicLights));
      R_PushBspUniformLocals(&locals, pass);
    }

    R_DrawOpaqueBspBlock(view, block, IS_WORLDSPAWN(entity->model), pass);
  }

  renderDiagnostics->bspInlineModels++;
}

/**
 * @brief Draws alpha-tested geometry for a BSP inline model entity.
 */
static void R_DrawAlphaTestBspEntity(const RenderView *view, const RenderEntity *entity, RenderPass *pass) {

  RenderBspUniformLocals locals = {
    .model = entity->matrix,
  };

  const RenderBspInlineModel *in = entity->model->bspInline;

  if (!IS_WORLDSPAWN(entity->model)) {
    memcpy(&locals.activeDynamicLights, &entity->activeDynamicLights, sizeof(locals.activeDynamicLights));
    R_PushBspUniformLocals(&locals, pass);
  }

  const RenderBspBlock *block = in->blocks;
  for (int32_t i = 0; i < in->numBlocks; i++, block++) {

    if (IS_WORLDSPAWN(entity->model)) {

      if (R_CullBspBlock(view, block)) {
        continue;
      }

      memcpy(&locals.activeDynamicLights, &block->activeDynamicLights, sizeof(locals.activeDynamicLights));
      R_PushBspUniformLocals(&locals, pass);
    }

    R_DrawAlphaTestBspBlock(view, block, pass);
  }
}


/**
 * @brief Draws opaque, alpha-tested, and material-stage BSP inline model geometry.
 */
void R_DrawOpaqueBspEntities(const RenderView *view, RenderPass *pass) {

  assert(renderModels.world);

  R_DrawSky(view, pass);

  const RenderBspModel *bsp = renderModels.world->bsp;
  Framebuffer *framebuffer = view->framebuffer;

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) framebuffer->size.w, .h = (float) framebuffer->size.h,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  $(pass->commands, pushUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

  module.material = NULL;

  $(pass, bindPipeline, module.opaquePipeline);
  $(pass, bindVertexBuffers, 0, &(SDL_GPUBufferBinding) { .buffer = bsp->vertexBuffer->buffer }, 1);
  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) { .buffer = bsp->elementsBuffer->buffer }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  $(pass, bindVertexSamplers, BSP_VERTEX_SAMPLER_VOXEL_CAUSTICS, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = bsp->voxels.caustics->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->voxels.occlusion->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->sky->texture->texture, .sampler = module.clampSampler->sampler },
  }, 3);

  $(pass, bindFragmentSamplers, R_SAMPLER_SHADOW_ATLAS_0, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderShadowAtlas.textures[0]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[1]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[2]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[3]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[4]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[5]->texture, .sampler = renderShadowAtlas.sampler->sampler },
  }, 6);

  $(pass, bindFragmentSamplers, R_SAMPLER_VOXEL_CAUSTICS, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = bsp->voxels.caustics->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->voxels.occlusion->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->sky->texture->texture, .sampler = module.clampSampler->sampler },
  }, 3);

  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
  }, 2);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_WARP, &(SDL_GPUTextureSamplerBinding) {
    .texture = module.warpTexture->texture,
    .sampler = module.repeatSampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_SUBVIEW, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_SubviewTexture(view),
    .sampler = module.clampSampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_DIRECTIONAL_SHADOWS, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_DirectionalShadowTexture(view)->texture,
    .sampler = renderShadowAtlas.sampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_CLOUD_SHADOWS, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_CloudShadowTexture(),
    .sampler = renderShadowAtlas.cloudSampler->sampler,
  }, 1);

  SDL_GPUBuffer *storage[] = {
    renderLights.bspBuffer->buffer,
    renderLights.dynamicBuffer->buffer,
    bsp->voxels.lightDataBuffer->buffer,
    bsp->voxels.lightIndicesBuffer ? bsp->voxels.lightIndicesBuffer->buffer : renderLights.voxelFallbackBuffer->buffer,
  };
  $(pass, bindFragmentStorageBuffers, R_STORAGE_BSP_LIGHTS, storage, R_STORAGE_MATERIAL_TOTAL);
  $(pass, bindVertexStorageBuffers, R_STORAGE_BSP_LIGHTS, storage, R_STORAGE_MATERIAL_TOTAL);

  const RenderEntity *e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {

    if (!IS_BSP_INLINE_MODEL(e->model)) {
      continue;
    }

    if (e->effects & EF_NO_DRAW) {
      continue;
    }

    if (!IS_WORLDSPAWN(e->model)) {
      const RenderVisibility visibility = R_CullEntity(view, e);
      renderDiagnostics->entities[visibility]++;

      if (visibility != VISIBILITY_VISIBLE) {
        continue;
      }
    }

    R_DrawOpaqueBspEntity(view, e, pass);
  }

  // the draws after the folded ones, whose stages warp, read the warp texture where they left the ground's
  if (module.foldBound) {
    module.foldBound = false;

    $(pass, bindFragmentSamplers, BSP_SAMPLER_WARP, &(SDL_GPUTextureSamplerBinding) {
      .texture = module.warpTexture->texture,
      .sampler = module.repeatSampler->sampler,
    }, 1);
  }

  module.material = NULL;

  $(pass, bindPipeline, module.alphaTestPipeline);

  e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {

    if (!IS_BSP_INLINE_MODEL(e->model)) {
      continue;
    }

    if (e->effects & EF_NO_DRAW) {
      continue;
    }

    if (!IS_WORLDSPAWN(e->model) && R_CullEntity(view, e)) {
      continue;
    }

    R_DrawAlphaTestBspEntity(view, e, pass);
  }

  if (r_drawMaterialStages->integer) {

    module.material = NULL;

    e = view->entities;
    for (int32_t i = 0; i < view->numEntities; i++, e++) {

      if (!IS_BSP_INLINE_MODEL(e->model)) {
        continue;
      }

      if (e->effects & EF_NO_DRAW) {
        continue;
      }

      if (!IS_WORLDSPAWN(e->model) && R_CullEntity(view, e)) {
        continue;
      }

      R_DrawBspEntityMaterialStages(view, e, pass);
    }
  }
}

/**
 * @brief Draws the translucent draw elements in a BSP block.
 */
static void R_DrawBlendBspBlock(const RenderView *view, const RenderEntity *entity, const RenderBspBlock *block, RenderPass *pass) {

  const int32_t lod = R_BspBlockLod(view, block);

  const RenderBspDrawElements *draw = block->drawElements;
  for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

    if (!R_IsBspLod(draw, lod)) {
      continue;
    }

    if (!(draw->surface & SURF_MASK_BLEND) || (draw->surface & SURF_SKY)) {
      continue;
    }

    R_BindBspDrawElements(view, draw, module.blendPipeline, pass);

    const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));
    $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);

    renderDiagnostics->bspTriangles += draw->numElements / 3;
    renderDiagnostics->bspDrawElements++;

    if (r_drawMaterialStages->integer) {
      R_DrawBspDrawElementsMaterialStages(view, entity, IS_WORLDSPAWN(entity->model) ? block : NULL, draw, false, pass);

      module.material = NULL;
    }
  }
}

/**
 * @brief Draws translucent geometry for a BSP inline model entity.
 */
static void R_DrawBlendBspEntity(const RenderView *view, const RenderEntity *entity, RenderPass *pass) {

  RenderBspUniformLocals locals = {
    .model = entity->matrix,
  };

  const RenderBspInlineModel *in = entity->model->bspInline;

  if (!IS_WORLDSPAWN(entity->model)) {
    memcpy(&locals.activeDynamicLights, &entity->activeDynamicLights, sizeof(locals.activeDynamicLights));
    R_PushBspUniformLocals(&locals, pass);
  }

  const RenderBspBlock *block = in->blocks;
  for (int32_t i = 0; i < in->numBlocks; i++, block++) {

    if (!(block->surface & SURF_MASK_BLEND)) {
      continue;
    }

    if (IS_WORLDSPAWN(entity->model)) {

      if (R_CullBspBlock(view, block)) {
        continue;
      }

      memcpy(&locals.activeDynamicLights, &block->activeDynamicLights, sizeof(locals.activeDynamicLights));
      R_PushBspUniformLocals(&locals, pass);
    }

    R_DrawBlendBspBlock(view, entity, block, pass);
  }
}

/**
 * @brief Draws translucent BSP inline model geometry.
 */
void R_DrawBlendBspEntities(const RenderView *view, RenderPass *pass) {

  assert(renderModels.world);

  const RenderBspModel *bsp = renderModels.world->bsp;

  Framebuffer *framebuffer = view->framebuffer;

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) framebuffer->size.w, .h = (float) framebuffer->size.h,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  $(pass->commands, pushUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

  module.material = NULL;

  $(pass, bindPipeline, module.blendPipeline);
  $(pass, bindVertexBuffers, 0, &(SDL_GPUBufferBinding) { .buffer = bsp->vertexBuffer->buffer }, 1);
  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) { .buffer = bsp->elementsBuffer->buffer }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  $(pass, bindVertexSamplers, BSP_VERTEX_SAMPLER_VOXEL_CAUSTICS, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = bsp->voxels.caustics->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->voxels.occlusion->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->sky->texture->texture, .sampler = module.clampSampler->sampler },
  }, 3);

  $(pass, bindFragmentSamplers, R_SAMPLER_SHADOW_ATLAS_0, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderShadowAtlas.textures[0]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[1]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[2]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[3]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[4]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[5]->texture, .sampler = renderShadowAtlas.sampler->sampler },
  }, 6);

  $(pass, bindFragmentSamplers, R_SAMPLER_VOXEL_CAUSTICS, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = bsp->voxels.caustics->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->voxels.occlusion->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->sky->texture->texture, .sampler = module.clampSampler->sampler },
  }, 3);

  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
  }, 2);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_WARP, &(SDL_GPUTextureSamplerBinding) {
    .texture = module.warpTexture->texture,
    .sampler = module.repeatSampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_SUBVIEW, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_SubviewTexture(view),
    .sampler = module.clampSampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_DIRECTIONAL_SHADOWS, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_DirectionalShadowTexture(view)->texture,
    .sampler = renderShadowAtlas.sampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, BSP_SAMPLER_CLOUD_SHADOWS, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_CloudShadowTexture(),
    .sampler = renderShadowAtlas.cloudSampler->sampler,
  }, 1);

  SDL_GPUBuffer *storage[] = {
    renderLights.bspBuffer->buffer,
    renderLights.dynamicBuffer->buffer,
    bsp->voxels.lightDataBuffer->buffer,
    bsp->voxels.lightIndicesBuffer ? bsp->voxels.lightIndicesBuffer->buffer : renderLights.voxelFallbackBuffer->buffer,
  };
  $(pass, bindFragmentStorageBuffers, R_STORAGE_BSP_LIGHTS, storage, R_STORAGE_MATERIAL_TOTAL);
  $(pass, bindVertexStorageBuffers, R_STORAGE_BSP_LIGHTS, storage, R_STORAGE_MATERIAL_TOTAL);

  const RenderEntity *e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {

    if (!IS_BSP_INLINE_MODEL(e->model)) {
      continue;
    }

    if (e->effects & EF_NO_DRAW) {
      continue;
    }

    if (!IS_WORLDSPAWN(e->model) && R_CullEntity(view, e)) {
      continue;
    }

    R_DrawBlendBspEntity(view, e, pass);
  }
}

/**
 * @brief Creates the BSP draw pipelines and samplers.
 */
void R_InitBspPipeline(void) {

  Shader *vertexShader = $(renderContext.device, loadShader, "shaders/bsp_vs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_samplers = BSP_NUM_VERTEX_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = BSP_NUM_UNIFORMS,
  });

  Shader *fragmentShader = $(renderContext.device, loadShader, "shaders/bsp_fs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = BSP_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = BSP_NUM_UNIFORMS,
  });

  SDL_GPUGraphicsPipelineCreateInfo info = GPU_GraphicsPipeline3D;
  info.multisample_state.sample_count = renderSceneSamples;
  info.depth_stencil_state.compare_op = DEPTH_TEST;
  info.vertex_shader = vertexShader->shader;
  info.fragment_shader = fragmentShader->shader;

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_BACK;
  info.rasterizer_state.fill_mode = R_FillMode();
  info.rasterizer_state.front_face = SDL_GPU_FRONTFACE_CLOCKWISE;

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = &(SDL_GPUVertexBufferDescription) {
      .slot = 0,
      .pitch = sizeof(RenderBspVertex),
      .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX,
    },
    .num_vertex_buffers = 1,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      {
        .location = 0,
        .buffer_slot = 0,
        .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3,
        .offset = offsetof(RenderBspVertex, position),
      },
      {
        .location = 1,
        .buffer_slot = 0,
        .format = SDL_GPU_VERTEXELEMENTFORMAT_SHORT4_NORM,
        .offset = offsetof(RenderBspVertex, normal),
      },
      {
        .location = 2,
        .buffer_slot = 0,
        .format = SDL_GPU_VERTEXELEMENTFORMAT_SHORT4_NORM,
        .offset = offsetof(RenderBspVertex, tangent),
      },
      {
        .location = 3,
        .buffer_slot = 0,
        .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2,
        .offset = offsetof(RenderBspVertex, diffusemap),
      },
    },
    .num_vertex_attributes = 4,
  };

  SDL_GPUColorTargetDescription colorTargets[2] = {
    R_ViewColorTarget(GPU_BlendStateOpaque),
    { .format = SDL_GPU_TEXTUREFORMAT_R32_FLOAT, .blend_state = GPU_BlendStateOpaque },
  };

  info.target_info = (SDL_GPUGraphicsPipelineTargetInfo) {
    .color_target_descriptions = colorTargets,
    .num_color_targets = 2,
    .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
    .has_depth_stencil_target = true,
  };

  module.opaquePipeline = $(renderContext.device, createGraphicsPipeline, &info);

  Shader *alphaTestFragmentShader = $(renderContext.device, loadShader, "shaders/bsp_fs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = BSP_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = BSP_NUM_UNIFORMS,
  });

  info.fragment_shader = alphaTestFragmentShader->shader;
  module.alphaTestPipeline = $(renderContext.device, createGraphicsPipeline, &info);
  release(alphaTestFragmentShader);

  info.fragment_shader = fragmentShader->shader;
  colorTargets[0].blend_state = GPU_BlendStateAlpha;
  colorTargets[1].blend_state = (SDL_GPUColorTargetBlendState) {
    .enable_color_write_mask = true, .color_write_mask = 0,
  };
  info.depth_stencil_state.enable_depth_write = false;
  module.blendPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(vertexShader);
  release(fragmentShader);

  module.repeatSampler = $(renderContext.device, createSamplerLinearRepeat);
  module.clampSampler = $(renderContext.device, createSamplerLinearClamp);

  #define WARP_IMAGE_SIZE 16
  byte data[WARP_IMAGE_SIZE][WARP_IMAGE_SIZE][4];

  // from a seed of its own, so that liquids ripple alike each time the game runs, and pictures of them compare
  uint32_t seed = 1;

  for (int32_t i = 0; i < WARP_IMAGE_SIZE; i++) {
    for (int32_t j = 0; j < WARP_IMAGE_SIZE; j++) {
      seed = seed * 1664525u + 1013904223u;
      data[i][j][0] = (byte) ((seed >> 16) % 48);
      seed = seed * 1664525u + 1013904223u;
      data[i][j][1] = (byte) ((seed >> 16) % 48);
      data[i][j][2] = 0;
      data[i][j][3] = 255;
    }
  }

  module.warpTexture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_2D,
    .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
    .width = WARP_IMAGE_SIZE,
    .height = WARP_IMAGE_SIZE,
    .layer_count_or_depth = 1,
    .num_levels = 5,
    .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | SDL_GPU_TEXTUREUSAGE_COLOR_TARGET,
  }, data);
  #undef WARP_IMAGE_SIZE

  CommandBuffer *commands = $(renderContext.device, acquireCommandBuffer);
  $(commands, generateMipmaps, module.warpTexture->texture);
  $(commands, submit);
  release(commands);
}

/**
 * @brief Releases the BSP draw pipelines and samplers.
 */
void R_ShutdownBspPipeline(void) {
  module.opaquePipeline = release(module.opaquePipeline);
  module.alphaTestPipeline = release(module.alphaTestPipeline);
  module.blendPipeline = release(module.blendPipeline);
  module.repeatSampler = release(module.repeatSampler);
  module.clampSampler = release(module.clampSampler);
  module.warpTexture = release(module.warpTexture);

  for (int32_t i = 0; i < module.numStagePipelines; i++) {
    module.stagePipelines[i].pipeline = release(module.stagePipelines[i].pipeline);
  }
  
  module.numStagePipelines = 0;
}

/**
 * @brief Rebuilds the BSP draw pipelines and samplers.
 */
void R_UpdateBspPipeline(void) {
  R_ShutdownBspPipeline();
  R_InitBspPipeline();
}
