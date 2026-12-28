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

/**
 * @brief The number of samplers used by the sky pipeline.
 */
#define SKY_NUM_SAMPLERS R_SAMPLER_MATERIAL_TOTAL

enum {
  SKY_UNIFORMS_GLOBALS,
  SKY_UNIFORMS_MATERIAL,
};
#define SKY_NUM_UNIFORMS 2

/**
 * @brief The maximum number of cached material-stage pipelines (one per blend).
 */
#define MAX_STAGE_PIPELINES 16

/**
 * @brief The names of a sky family's layers, which name their images, `sky/<family>_<layer>`.
 */
static const char *skyLayerNames[SKY_LAYERS] = { "day", "golden", "night" };

/**
 * @brief The least change of a layer's weight, and of its yaw, in degrees, for which the layers are
 * blended again: under these, the change does not show.
 */
#define SKY_BLEND_WEIGHT_EPSILON (1.f / 512.f)
#define SKY_BLEND_YAW_EPSILON .05f

/**
 * @brief The uniforms of the blend of a sky family's layers into one face of its cubemap, which
 * `sky_blend_fs` declares.
 */
typedef struct {
  Vec4 weights;
  Vec4 yaws;
  int32_t face[4];
} RenderSkyBlendUniforms;

/**
 * @brief Sky rendering resources.
 */
static struct {
  /**
   * @brief The pipeline.
   */
  GraphicsPipeline *pipeline;

  /**
   * @brief The pipeline that draws the sky at the far depth, over the whole view, wherever nothing
   * nearer is drawn.
   */
  GraphicsPipeline *farPipeline;

  /**
   * @brief Repeating linear sampler, for tiled stage textures.
   */
  Sampler *repeatSampler;

  /**
   * @brief Clamped linear sampler, for the sky cubemap and voxel textures.
   */
  Sampler *clampSampler;

  /**
   * @brief Cached material-stage pipelines.
   */
  RenderStagePipeline stagePipelines[MAX_STAGE_PIPELINES];
  int32_t numStagePipelines;

  /**
   * @brief The pipeline that blends a sky family's layers into the sky's cubemap, a face at a time.
   */
  GraphicsPipeline *blendPipeline;
} module;

/**
 * @brief Returns the cached sky stage pipeline for the given blend mode.
 */
static GraphicsPipeline *R_SkyStagePipeline(MaterialBlend src, MaterialBlend dest) {

  RenderStagePipeline *p = module.stagePipelines;
  for (int32_t i = 0; i < module.numStagePipelines; i++, p++) {
    if (p->src == src && p->dest == dest) {
      return p->pipeline;
    }
  }

  if (module.numStagePipelines == MAX_STAGE_PIPELINES) {
    return NULL;
  }

  const SDL_GPUBlendFactor s = R_BlendFactor(src);
  const SDL_GPUBlendFactor d = R_BlendFactor(dest);

  SDL_GPUGraphicsPipelineCreateInfo info = GPU_GraphicsPipeline3D;
  info.multisample_state.sample_count = renderSceneSamples;
  info.depth_stencil_state.compare_op = DEPTH_TEST;

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_BACK;
  info.rasterizer_state.fill_mode = R_FillMode();
  info.rasterizer_state.front_face = SDL_GPU_FRONTFACE_CLOCKWISE;

  info.depth_stencil_state.enable_depth_write = false;

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = &(SDL_GPUVertexBufferDescription) {
      .slot = 0,
      .pitch = sizeof(RenderBspVertex),
      .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX,
    },
    .num_vertex_buffers = 1,
    .vertex_attributes = &(SDL_GPUVertexAttribute) {
      .location = 0,
      .buffer_slot = 0,
      .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3,
      .offset = offsetof(RenderBspVertex, position),
    },
    .num_vertex_attributes = 1,
  };

  info.target_info = (SDL_GPUGraphicsPipelineTargetInfo) {
    .color_target_descriptions = (SDL_GPUColorTargetDescription[]) {
      R_ViewColorTarget((SDL_GPUColorTargetBlendState) {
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
        .blend_state = { .enable_color_write_mask = true, .color_write_mask = 0 },
      },
    },
    .num_color_targets = 2,
    .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
    .has_depth_stencil_target = true,
  };

  GraphicsPipeline *pipeline = $(renderContext.device, loadGraphicsPipeline,
    "shaders/sky_vs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
      .num_uniform_buffers = SKY_NUM_UNIFORMS,
    },
    "shaders/sky_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
      .num_samplers = SKY_NUM_SAMPLERS,
      .num_uniform_buffers = SKY_NUM_UNIFORMS,
    },
    &info);

  module.stagePipelines[module.numStagePipelines++] = (typeof(module.stagePipelines[0])) {
    .src = src, .dest = dest, .depthWrite = false, .pipeline = pipeline,
  };

  return pipeline;
}

/**
 * @brief Draws one sky material stage.
 */
static void R_DrawSkyDrawElementsMaterialStage(const RenderView *view,
                                               const RenderBspDrawElements *draw,
                                               const RenderStage *stage,
                                               RenderPass *pass) {

  RenderMaterialUniforms uniforms;
  R_MaterialUniforms(draw->material, draw->surface, &uniforms);

  SDL_GPUTexture *texture, *textureNext;
  if (!R_StageUniforms(view, NULL, draw, stage, &uniforms, &texture, &textureNext)) {
    return;
  }

  GraphicsPipeline *pipeline = R_SkyStagePipeline(stage->def->blend.src, stage->def->blend.dest);
  if (!pipeline) {
    return;
  }

  $(pass, bindPipeline, pipeline);

  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = texture, .sampler = module.repeatSampler->sampler },
    { .texture = textureNext, .sampler = module.repeatSampler->sampler },
  }, 2);

  $(pass->commands, pushUniformData, SKY_UNIFORMS_MATERIAL, &uniforms, sizeof(uniforms));

  const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));
  $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);

  renderDiagnostics->bspTriangles += draw->numElements / 3;
}

/**
 * @brief Draws all active material stages for a sky draw-elements batch.
 */
static void R_DrawSkyDrawElementsMaterialStages(const RenderView *view,
                                                const RenderBspDrawElements *draw,
                                                RenderPass *pass) {

  const RenderMaterial *material = draw->material;
  if (!(material->def->stageFlags & STAGE_DRAW)) {
    return;
  }

  for (const RenderStage *stage = material->stages; stage; stage = stage->next) {

    if (!(stage->def->flags & STAGE_DRAW)) {
      continue;
    }

    R_DrawSkyDrawElementsMaterialStage(view, draw, stage, pass);
  }
}

/**
 * @return True if the view holds a skirt, land beyond the world's bounds, which the sky's faces must not hide.
 */
static bool R_ViewHasSkirt(const RenderView *view) {

  const RenderEntity *e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {
    if (e->effects & EF_SKIRT) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Draws world sky surfaces with the active sky cubemap.
 */
void R_DrawSky(const RenderView *view, RenderPass *pass) {

  assert(renderModels.world);

  const RenderBspModel *bsp = renderModels.world->bsp;

  Framebuffer *framebuffer = view->framebuffer;

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) framebuffer->size.w, .h = (float) framebuffer->size.h,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  $(pass->commands, pushUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

  $(pass, bindPipeline, module.pipeline);
  $(pass, bindVertexBuffers, 0, &(SDL_GPUBufferBinding) { .buffer = bsp->vertexBuffer->buffer }, 1);
  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) { .buffer = bsp->elementsBuffer->buffer }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  $(pass, bindFragmentSamplers, R_SAMPLER_MATERIAL, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
    { .texture = renderShadowAtlas.textures[0]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[1]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[2]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[3]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[4]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[5]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = bsp->voxels.caustics->texture->texture, .sampler = module.clampSampler->sampler },
    { .texture = bsp->voxels.occlusion->texture->texture, .sampler = module.clampSampler->sampler },
  }, 9);

  $(pass, bindFragmentSamplers, R_SAMPLER_SKY, &(SDL_GPUTextureSamplerBinding) {
    .texture = bsp->sky->texture->texture,
    .sampler = module.clampSampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
  }, 2);

  // where the world is culled beyond its horizon, nothing is left behind it but the clear color: the
  // sky's faces are its walls and its ceiling, and the land hides none of them. So the sky is drawn
  // first at the far depth, as the world faded into it would have shown it, but for the sun's and
  // the moon's discs, which the faded land hid. Where the view holds a skirt, the land beyond the
  // world, the sky is drawn there alone, for its faces would hide the skirt behind them
  const bool skirt = R_ViewHasSkirt(view);

  if (skirt || (r_cull->value && R_HorizonDistance(view) < FLT_MAX)) {

    $(pass, bindPipeline, module.farPipeline);

    const RenderMaterialUniforms material = { .flags = STAGE_NONE };
    $(pass->commands, pushUniformData, SKY_UNIFORMS_MATERIAL, &material, sizeof(material));

    $(pass, drawPrimitives, 3, 1, 0, 0);
  }

  if (skirt) {
    return;
  }

  const RenderBspInlineModel *world = bsp->inlineModels;
  const RenderBspBlock *block = world->blocks;
  for (int32_t i = 0; i < world->numBlocks; i++, block++) {

    if (!(block->surface & SURF_SKY)) {
      continue;
    }

    const RenderBspDrawElements *draw = block->drawElements;
    for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

      if (!(draw->surface & SURF_SKY)) {
        continue;
      }

      if (!draw->material) {
        continue;
      }

      $(pass, bindPipeline, module.pipeline);

      RenderMaterialUniforms material;
      R_MaterialUniforms(draw->material, draw->surface, &material);
      $(pass->commands, pushUniformData, SKY_UNIFORMS_MATERIAL, &material, sizeof(material));

      const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));

      $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);

      renderDiagnostics->bspTriangles += draw->numElements / 3;
      renderDiagnostics->bspDrawElements++;

      if (r_drawMaterialStages->integer) {
        R_DrawSkyDrawElementsMaterialStages(view, draw, pass);
      }
    }
  }
}

/**
 * @return True if there is an image of the name, without its extension, in any of the formats that
 * images load from, so that one that there is not is not warned of.
 */
bool R_SkyExists(const char *name) {

  const char *extensions[] = { "svg", "png", "jpg", "tga" };

  for (size_t i = 0; i < lengthof(extensions); i++) {
    if (Fs_Exists(va("%s.%s", name, extensions[i]))) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Finds the layer that draws each of a family's: its own, or, where the family lacks it, the
 * nearest in the day that it has.
 * @return False if the family has none.
 */
static bool R_BlendSky_layers(RenderImage *const family[SKY_LAYERS], RenderImage *layers[SKY_LAYERS]) {

  static const int32_t standIns[SKY_LAYERS][SKY_LAYERS] = {
    { SKY_LAYER_DAY, SKY_LAYER_GOLDEN, SKY_LAYER_NIGHT },
    { SKY_LAYER_GOLDEN, SKY_LAYER_DAY, SKY_LAYER_NIGHT },
    { SKY_LAYER_NIGHT, SKY_LAYER_GOLDEN, SKY_LAYER_DAY },
  };

  for (int32_t i = 0; i < SKY_LAYERS; i++) {
    layers[i] = NULL;
    for (int32_t j = 0; j < SKY_LAYERS && !layers[i]; j++) {
      layers[i] = family[standIns[i][j]];
    }
    if (!layers[i]) {
      return false;
    }
  }

  return true;
}

/**
 * @brief Draws the blend of the layers into each face of the sky's cubemap, and makes its mipmaps.
 */
static void R_BlendSky_draw(const RenderImage *sky, RenderImage *const layers[SKY_LAYERS],
                            const RenderSkyBlend *blend, CommandBuffer *commands) {

  R_PushDebugGroup(commands, "Sky blend");

  RenderSkyBlendUniforms uniforms = {
    .weights = MakeVec4(blend->weights[0], blend->weights[1], blend->weights[2], 0.f),
    .yaws = MakeVec4(Radians(blend->yaws[0]), Radians(blend->yaws[1]), Radians(blend->yaws[2]), 0.f),
    .face = { 0, sky->width, 0, 0 },
  };

  for (int32_t face = 0; face < 6; face++) {

    const SDL_GPUColorTargetInfo target = {
      .texture = sky->texture->texture,
      .mip_level = 0,
      .layer_or_depth_plane = (Uint32) face,
      .load_op = SDL_GPU_LOADOP_DONT_CARE,
      .store_op = SDL_GPU_STOREOP_STORE,
    };

    RenderPass *pass = $(commands, beginRenderPass, &target, 1, NULL);

    $(pass, bindPipeline, module.blendPipeline);

    $(pass, bindFragmentSamplers, 0, (SDL_GPUTextureSamplerBinding[]) {
      { .texture = layers[SKY_LAYER_DAY]->texture->texture, .sampler = module.clampSampler->sampler },
      { .texture = layers[SKY_LAYER_GOLDEN]->texture->texture, .sampler = module.clampSampler->sampler },
      { .texture = layers[SKY_LAYER_NIGHT]->texture->texture, .sampler = module.clampSampler->sampler },
    }, 3);

    uniforms.face[0] = face;
    $(commands, pushFragmentUniformData, 0, &uniforms, sizeof(uniforms));

    $(pass, drawPrimitives, 3, 1, 0, 0);

    pass = release(pass);
  }

  $(commands, generateMipmaps, sky->texture->texture);

  R_PopDebugGroup(commands);
}

/**
 * @brief Loads the layers of the sky family of the name, those of them that there are, and creates
 * the cubemap that the view blends them into, as large as the largest of them, holding the day's
 * alone until the view first asks for a blend.
 * @return The cubemap, or `NULL` if there is no such family.
 */
RenderImage *R_LoadSkyFamily(const char *name, RenderImage *family[SKY_LAYERS]) {

  int32_t size = 0;
  for (int32_t i = 0; i < SKY_LAYERS; i++) {
    const char *layer = va("sky/%s_%s", name, skyLayerNames[i]);
    family[i] = R_SkyExists(layer) ? R_LoadImage(layer, IMG_SKY_LAYER) : NULL;
    if (family[i]) {
      size = Maxi(size, family[i]->width);
    }
  }

  if (size == 0) {
    return NULL;
  }

  // the family's blend, if it is loaded still: a second of the same name would free the first, which a
  // model may still depend on
  RenderImage *blend = (RenderImage *) R_FindMedia(va("sky/%s_blend", name), R_MEDIA_IMAGE);
  if (blend) {
    return blend;
  }

  RenderImage *sky = (RenderImage *) R_AllocMedia(va("sky/%s_blend", name), sizeof(RenderImage), R_MEDIA_IMAGE);
  sky->media.Free = R_FreeImage;
  sky->type = IMG_CUBEMAP;
  sky->width = sky->height = size;
  sky->depth = 6;

  // its mipmaps are those of a cubemap that is loaded, which the shaders' lookups of the sky's ambient
  // light expect
  const int32_t levels = Mini(8, (int32_t) floorf(log2f((float) size)) + 1);

  sky->texture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_CUBE,
    .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
    .width = (Uint32) size,
    .height = (Uint32) size,
    .layer_count_or_depth = 6,
    .num_levels = (Uint32) levels,
    .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | SDL_GPU_TEXTUREUSAGE_COLOR_TARGET,
  }, NULL);

  $(sky->texture, setName, sky->media.name);

  // so that nothing that samples it before the first view's blend finds it uninitialized
  RenderImage *layers[SKY_LAYERS];
  if (module.blendPipeline && R_BlendSky_layers(family, layers)) {
    CommandBuffer *commands = $(renderContext.device, acquireCommandBuffer);
    R_BlendSky_draw(sky, layers, &(const RenderSkyBlend) { .weights = { 1.f } }, commands);
    $(commands, submit);
    release(commands);
  }

  R_RegisterMedia((RenderMedia *) sky);

  Com_Debug(DEBUG_RENDERER, "Loaded sky family %s: %s%s%s\n", name,
            family[SKY_LAYER_DAY] ? "day " : "",
            family[SKY_LAYER_GOLDEN] ? "golden " : "",
            family[SKY_LAYER_NIGHT] ? "night" : "");

  return sky;
}

/**
 * @return The blend of the layers that the view asks for, made whole: its weights, of the layers that
 * are, which stand in for those that are not, summed to 1; or the day's alone, if it asks for none.
 */
static RenderSkyBlend R_BlendSky_resolve(const RenderSkyBlend *in) {

  RenderSkyBlend out = *in;

  float total = 0.f;
  for (int32_t i = 0; i < SKY_LAYERS; i++) {
    out.weights[i] = Maxf(0.f, out.weights[i]);
    total += out.weights[i];
  }

  if (total <= 0.f) {
    return (RenderSkyBlend) { .weights = { 1.f } };
  }

  for (int32_t i = 0; i < SKY_LAYERS; i++) {
    out.weights[i] /= total;
  }

  return out;
}

/**
 * @return True if the two blends differ by more than shows.
 */
static bool R_BlendSky_differs(const RenderSkyBlend *a, const RenderSkyBlend *b) {

  for (int32_t i = 0; i < SKY_LAYERS; i++) {
    if (fabsf(a->weights[i] - b->weights[i]) > SKY_BLEND_WEIGHT_EPSILON) {
      return true;
    }
    const float yaw = fabsf(fmodf(a->yaws[i] - b->yaws[i] + 540.f, 360.f) - 180.f);
    if (a->weights[i] > 0.f && yaw > SKY_BLEND_YAW_EPSILON) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Blends the layers of the world's sky family into its sky's cubemap, as the view asks, and
 * makes its mipmaps, before anything samples it this frame: only when the blend has changed by enough
 * to show. A sky of one cubemap is left as it is.
 */
void R_BlendSky(const RenderView *view, CommandBuffer *commands) {

  if (!renderModels.world || !module.blendPipeline) {
    return;
  }

  RenderBspModel *bsp = renderModels.world->bsp;

  RenderImage *layers[SKY_LAYERS];
  if (!R_BlendSky_layers(bsp->skyLayers, layers)) {
    return;
  }

  const RenderSkyBlend blend = R_BlendSky_resolve(&view->skyBlend);
  if (bsp->skyBlended && !R_BlendSky_differs(&blend, &bsp->skyBlend)) {
    return;
  }

  R_BlendSky_draw(bsp->sky, layers, &blend, commands);

  bsp->skyBlend = blend;
  bsp->skyBlended = true;
}

/**
 * @brief Builds the pipeline that blends a sky family's layers into its cubemap: a triangle that
 * covers a face, which the fragment shader finds the direction of each texel of.
 */
static void R_InitSkyBlendPipeline(void) {

  SDL_GPUGraphicsPipelineCreateInfo info = {
    .primitive_type = SDL_GPU_PRIMITIVETYPE_TRIANGLELIST,
    .rasterizer_state = {
      .fill_mode = SDL_GPU_FILLMODE_FILL,
      .cull_mode = SDL_GPU_CULLMODE_NONE,
      .front_face = SDL_GPU_FRONTFACE_COUNTER_CLOCKWISE,
    },
    .target_info = {
      .color_target_descriptions = (SDL_GPUColorTargetDescription[]) {
        {
          .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
          .blend_state = GPU_BlendStateOpaque,
        },
      },
      .num_color_targets = 1,
    },
  };

  module.blendPipeline = $(renderContext.device, loadGraphicsPipeline,
    "shaders/shadow_clear_vs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    },
    "shaders/sky_blend_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
      .num_samplers = SKY_LAYERS,
      .num_uniform_buffers = 1,
    },
    &info);
}

/**
 * @brief Builds the sky pipeline (position-only vertex input) and cubemap sampler.
 */
static void R_InitSkyPipeline(void) {

  SDL_GPUGraphicsPipelineCreateInfo info = GPU_GraphicsPipeline3D;
  info.multisample_state.sample_count = renderSceneSamples;
  info.depth_stencil_state.compare_op = DEPTH_TEST;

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
    .vertex_attributes = &(SDL_GPUVertexAttribute) {
      .location = 0,
      .buffer_slot = 0,
      .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3,
      .offset = offsetof(RenderBspVertex, position),
    },
    .num_vertex_attributes = 1,
  };

  info.target_info = (SDL_GPUGraphicsPipelineTargetInfo) {
    .color_target_descriptions = (SDL_GPUColorTargetDescription[]) {
      R_ViewColorTarget(GPU_BlendStateOpaque),
      {
        .format = SDL_GPU_TEXTUREFORMAT_R32_FLOAT,
        .blend_state = GPU_BlendStateOpaque,
      },
    },
    .num_color_targets = 2,
    .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
    .has_depth_stencil_target = true,
  };

  module.pipeline = $(renderContext.device, loadGraphicsPipeline,
    "shaders/sky_vs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
      .num_uniform_buffers = SKY_NUM_UNIFORMS,
    },
    "shaders/sky_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
      .num_samplers = SKY_NUM_SAMPLERS,
      .num_uniform_buffers = SKY_NUM_UNIFORMS,
    },
    &info);

  module.clampSampler = $(renderContext.device, createSamplerLinearClamp);
  module.repeatSampler = $(renderContext.device, createSamplerLinearRepeat);
}

/**
 * @brief Builds the pipeline that draws the sky at the far depth: one triangle over the view, with
 * no vertex input, which passes the depth test only where the depth is still clear.
 */
static void R_InitSkyFarPipeline(void) {

  SDL_GPUGraphicsPipelineCreateInfo info = GPU_GraphicsPipeline3D;
  info.multisample_state.sample_count = renderSceneSamples;
  info.depth_stencil_state.compare_op = DEPTH_TEST;
  info.depth_stencil_state.enable_depth_write = false;

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_NONE;
  info.rasterizer_state.fill_mode = R_FillMode();

  info.vertex_input_state = (SDL_GPUVertexInputState) { 0 };

  info.target_info = (SDL_GPUGraphicsPipelineTargetInfo) {
    .color_target_descriptions = (SDL_GPUColorTargetDescription[]) {
      R_ViewColorTarget(GPU_BlendStateOpaque),
      {
        .format = SDL_GPU_TEXTUREFORMAT_R32_FLOAT,
        .blend_state = GPU_BlendStateOpaque,
      },
    },
    .num_color_targets = 2,
    .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
    .has_depth_stencil_target = true,
  };

  module.farPipeline = $(renderContext.device, loadGraphicsPipeline,
    "shaders/sky_far_vs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
      .num_uniform_buffers = 1,
    },
    "shaders/sky_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
      .num_samplers = SKY_NUM_SAMPLERS,
      .num_uniform_buffers = SKY_NUM_UNIFORMS,
    },
    &info);
}

/**
 * @brief Initializes the sky subsystem and sky pipeline.
 */
void R_InitSky(void) {

  memset(&module, 0, sizeof(module));

  R_InitSkyPipeline();

  R_InitSkyFarPipeline();

  R_InitSkyBlendPipeline();
}

/**
 * @brief Shuts down the sky subsystem, releasing the pipeline and sampler.
 */
void R_ShutdownSky(void) {

  module.pipeline = release(module.pipeline);
  module.farPipeline = release(module.farPipeline);
  module.blendPipeline = release(module.blendPipeline);
  module.clampSampler = release(module.clampSampler);
  module.repeatSampler = release(module.repeatSampler);

  for (int32_t i = 0; i < module.numStagePipelines; i++) {
    module.stagePipelines[i].pipeline = release(module.stagePipelines[i].pipeline);
  }

  module.numStagePipelines = 0;
}

/**
 * @brief Rebuilds sky pipeline resources.
 */
void R_UpdateSky(void) {

  R_ShutdownSky();
  R_InitSky();
}
