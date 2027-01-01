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
 * @brief Vertex type for the fullscreen post-processing quad.
 */
typedef struct {
  Vec2 position;
  Vec2 texcoord;
} RenderPostVertex;

/**
 * @brief Post-processing stage selector.
 */
typedef enum {
  R_POST_BLOOM_EXTRACT,
  R_POST_BLOOM_BLUR_X,
  R_POST_BLOOM_BLUR_Y,
  R_POST_TONEMAP,
  R_POST_BLOOM_DOWNSAMPLE,
} RenderPostStage;

/**
 * @brief Tone mapping operator selector, by `r_tonemap`, mirrored in post_fs.
 */
typedef enum {
  R_TONEMAP_NONE,
  R_TONEMAP_ACES,
  R_TONEMAP_AGX,
  R_TONEMAP_NEUTRAL,
} RenderTonemap;

/**
 * @brief Per-pass post-processing uniforms.
 */
typedef struct {
  int32_t postStage;
  float bloom;
  float bloomThreshold;
  int32_t tonemap;
  float exposure;
  float padding[3];
} RenderPostLocals;

/**
 * @brief The post-processing state.
 */
static struct {
  /**
   * @brief Fullscreen quad vertex buffer.
   */
  Buffer *vertexBuffer;

  /**
   * @brief The bloom's framebuffers: the bright part of the scene at half its size, and the pair of a quarter of it, which the blur
   * ping-pongs between, and the glow is left in the second of.
   */
  Framebuffer *bloomFramebuffers[3];
  int32_t bloomWidth, bloomHeight;

  /**
   * @brief The size of the scene that the bloom's framebuffers were made for.
   */
  int32_t sceneWidth, sceneHeight;

  /**
   * @brief Bloom pipeline.
   */
  GraphicsPipeline *bloomPipeline;

  /**
   * @brief Composite pipeline.
   */
  GraphicsPipeline *compositePipeline;

  /**
   * @brief The composite pipeline for a player model view, which draws to a texture of its own, in
   * `R_VIEW_COLOR_FORMAT`, and not to the display.
   */
  GraphicsPipeline *playerModelPipeline;

  /**
   * @brief Sampler for scene and bloom textures.
   */
  Sampler *sampler;
} module;

/**
 * @brief Creates the bloom's framebuffers: half the scene's size, and two of a quarter of it.
 */
static void R_CreateBloomFramebuffers(int32_t width, int32_t height) {

  module.sceneWidth = width;
  module.sceneHeight = height;

  module.bloomWidth  = Maxi(width  / 2, 1);
  module.bloomHeight = Maxi(height / 2, 1);

  for (int32_t i = 0; i < 3; i++) {

    const int32_t divisor = i ? 2 : 1;

    module.bloomFramebuffers[i] = release(module.bloomFramebuffers[i]);

    module.bloomFramebuffers[i] = $(renderContext.device, createFramebuffer, &(GPU_FramebufferCreateInfo) {
      .size = MakeSize(Maxi(module.bloomWidth / divisor, 1), Maxi(module.bloomHeight / divisor, 1)),
      .colorAttachments = { { .format = SDL_GPU_TEXTUREFORMAT_R11G11B10_UFLOAT } },
      .numColorTargets = 1,
      .sampleCount = SDL_GPU_SAMPLECOUNT_1,
    });
  }
}

/**
 * @brief Runs a fullscreen post-processing pass.
 */
static void R_PostPass(Framebuffer *target, GraphicsPipeline *pipeline,
                       Texture *color, Texture *bloom,
                       int32_t width, int32_t height, const RenderPostLocals *locals) {

  CommandBuffer *commands = renderContext.device->commands;

  const SDL_GPUColorTargetInfo colorTarget =
      $(target, colorTargetInfo, 0, SDL_GPU_LOADOP_DONT_CARE, SDL_GPU_STOREOP_STORE);

  RenderPass *pass = $(commands, beginRenderPass, &colorTarget, 1, NULL);

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) width, .h = (float) height,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  $(pass, bindPipeline, pipeline);
  $(pass, bindVertexBuffers, 0, &(SDL_GPUBufferBinding) { .buffer = module.vertexBuffer->buffer }, 1);

  $(pass, bindFragmentSamplers, 0, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = color->texture, .sampler = module.sampler->sampler },
    { .texture = bloom->texture, .sampler = module.sampler->sampler },
  }, 2);

  $(commands, pushFragmentUniformData, 0, locals, sizeof(*locals));

  $(pass, drawPrimitives, 6, 1, 0, 0);

  release(pass);
}

/**
 * @return The locals of the pass that exposes and tone maps a view's scene, with so much bloom.
 */
static RenderPostLocals R_TonemapLocals(float bloom) {
  return (RenderPostLocals) {
    .postStage = R_POST_TONEMAP,
    .bloom = bloom,
    .tonemap = Clampf(r_tonemap->integer, R_TONEMAP_NONE, R_TONEMAP_NEUTRAL),
    .exposure = r_exposure->value,
  };
}

/**
 * @brief Applies bloom and tonemapping to the rendered scene, to the display, or to the view's `postFramebuffer` if it has one.
 */
void R_DrawPost(const RenderView *view) {

  if (!renderModels.world) {
    return;
  }

  CommandBuffer *commands = renderContext.device->commands;
  if (!commands) {
    return;
  }

  Framebuffer *scene = view->framebuffer;
  Framebuffer *target = view->postFramebuffer ?: renderContext.device->framebuffer;

  Texture *sceneColor = $(scene, resolveColorTexture, 0);

  if (scene->size.w != module.sceneWidth || scene->size.h != module.sceneHeight || !module.bloomFramebuffers[0]) {
    R_CreateBloomFramebuffers((int32_t) scene->size.w, (int32_t) scene->size.h);
  }

  const bool bloom = r_bloom->value > 0.f;

  if (bloom) {

    R_PushDebugGroup(commands, "Bloom");

    Framebuffer *half = module.bloomFramebuffers[0], *quarter[2] = { module.bloomFramebuffers[1], module.bloomFramebuffers[2] };

    const int32_t quarterWidth = (int32_t) quarter[0]->size.w, quarterHeight = (int32_t) quarter[0]->size.h;

    // the scene's bright part, at half its size
    R_PostPass(half, module.bloomPipeline,
               sceneColor, sceneColor,
               module.bloomWidth, module.bloomHeight,
               &(RenderPostLocals) {
                 .postStage = R_POST_BLOOM_EXTRACT,
                 .bloomThreshold = r_bloomThreshold->value,
                 .exposure = r_exposure->value,
               });

    // which is then a quarter of it, where it is blurred, a pass at that size reaching as far as two of the half size did
    Texture *halfColor = $(half, resolveColorTexture, 0);
    R_PostPass(quarter[1], module.bloomPipeline, halfColor, halfColor, quarterWidth, quarterHeight,
               &(RenderPostLocals) { .postStage = R_POST_BLOOM_DOWNSAMPLE });

    const int32_t iterations = Clampf((Clampf(r_bloomIterations->integer, 1, 8) + 3) / 4, 1, 2);
    for (int32_t i = 0; i < iterations; i++) {

      Texture *from = $(quarter[1], resolveColorTexture, 0);
      R_PostPass(quarter[0], module.bloomPipeline, from, from, quarterWidth, quarterHeight,
                 &(RenderPostLocals) { .postStage = R_POST_BLOOM_BLUR_X });

      from = $(quarter[0], resolveColorTexture, 0);
      R_PostPass(quarter[1], module.bloomPipeline, from, from, quarterWidth, quarterHeight,
                 &(RenderPostLocals) { .postStage = R_POST_BLOOM_BLUR_Y });
    }

    R_PopDebugGroup(commands);
  }

  const RenderPostLocals locals = R_TonemapLocals(r_bloom->value);

  R_PushDebugGroup(commands, "Tonemap");

  R_PostPass(target, view->postFramebuffer ? module.playerModelPipeline : module.compositePipeline,
             sceneColor,
             bloom ? $(module.bloomFramebuffers[2], resolveColorTexture, 0) : sceneColor,
             (int32_t) target->size.w, (int32_t) target->size.h,
             &locals);

  if (!view->postFramebuffer) {
    R_PresentComposited();
  }

  R_PopDebugGroup(commands);
}

/**
 * @brief Exposes and tone maps a player model view's scene into its `postFramebuffer`, as the world's
 * is to the display, so that a model looks in it as it does in the world: without bloom, whose glow
 * would spread across the view's edges.
 */
void R_DrawPlayerModelPost(const RenderView *view) {

  CommandBuffer *commands = renderContext.device->commands;
  if (!commands || !view->postFramebuffer) {
    return;
  }

  Texture *sceneColor = $(view->framebuffer, resolveColorTexture, 0);
  Framebuffer *target = view->postFramebuffer;

  // a multisampled target would keep the pass's color in some of its samples, and resolve to a
  // fraction of it, at a fraction of full alpha
  assert(target->sampleCount == SDL_GPU_SAMPLECOUNT_1);

  const RenderPostLocals locals = R_TonemapLocals(0.f);

  R_PushDebugGroup(commands, "Player model tonemap");

  R_PostPass(target, module.playerModelPipeline,
             sceneColor, sceneColor,
             (int32_t) target->size.w, (int32_t) target->size.h,
             &locals);

  R_PopDebugGroup(commands);
}

/**
 * @brief Creates a post-processing pipeline for the specified color format.
 */
static GraphicsPipeline *R_CreatePostPipeline(SDL_GPUTextureFormat format) {

  SDL_GPUGraphicsPipelineCreateInfo info = {
    .primitive_type = SDL_GPU_PRIMITIVETYPE_TRIANGLELIST,
    .vertex_input_state = {
      .vertex_buffer_descriptions = &(SDL_GPUVertexBufferDescription) {
        .slot = 0,
        .pitch = sizeof(RenderPostVertex),
        .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX,
      },
      .num_vertex_buffers = 1,
      .vertex_attributes = (SDL_GPUVertexAttribute[]) {
        {
          .location = 0,
          .buffer_slot = 0,
          .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2,
          .offset = offsetof(RenderPostVertex, position),
        },
        {
          .location = 1,
          .buffer_slot = 0,
          .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2,
          .offset = offsetof(RenderPostVertex, texcoord),
        },
      },
      .num_vertex_attributes = 2,
    },
    .rasterizer_state = {
      .fill_mode = SDL_GPU_FILLMODE_FILL,
      .cull_mode = SDL_GPU_CULLMODE_NONE,
      .front_face = SDL_GPU_FRONTFACE_COUNTER_CLOCKWISE,
    },
    .target_info = {
      .color_target_descriptions = &(SDL_GPUColorTargetDescription) {
        .format = format,
        .blend_state = GPU_BlendStateOpaque,
      },
      .num_color_targets = 1,
    },
  };

  return $(renderContext.device, loadGraphicsPipeline,
    "shaders/post_vs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    },
    "shaders/post_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
      .num_samplers = 2,
      .num_uniform_buffers = 1,
    },
    &info);
}

/**
 * @brief Initializes post-processing resources.
 */
void R_InitPost(void) {

  memset(&module, 0, sizeof(module));

  const RenderPostVertex vertexes[] = {
    { .position = MakeVec2(-1.f, -1.f), .texcoord = MakeVec2(0.f, 1.f) },
    { .position = MakeVec2( 1.f, -1.f), .texcoord = MakeVec2(1.f, 1.f) },
    { .position = MakeVec2( 1.f,  1.f), .texcoord = MakeVec2(1.f, 0.f) },
    { .position = MakeVec2(-1.f, -1.f), .texcoord = MakeVec2(0.f, 1.f) },
    { .position = MakeVec2( 1.f,  1.f), .texcoord = MakeVec2(1.f, 0.f) },
    { .position = MakeVec2(-1.f,  1.f), .texcoord = MakeVec2(0.f, 0.f) },
  };

  module.vertexBuffer = $(renderContext.device, createBufferWithConstMem, SDL_GPU_BUFFERUSAGE_VERTEX, vertexes, sizeof(vertexes));

  module.bloomPipeline = R_CreatePostPipeline(SDL_GPU_TEXTUREFORMAT_R11G11B10_UFLOAT);
  module.compositePipeline = R_CreatePostPipeline(renderContext.device->framebuffer->colorAttachments[0].format);
  module.playerModelPipeline = R_CreatePostPipeline(R_VIEW_COLOR_FORMAT);

  module.sampler = $(renderContext.device, createSamplerLinearClamp);
}

/**
 * @brief Shuts down post-processing resources.
 */
void R_ShutdownPost(void) {

  module.vertexBuffer = release(module.vertexBuffer);

  for (int32_t i = 0; i < 3; i++) {
    module.bloomFramebuffers[i] = release(module.bloomFramebuffers[i]);
  }

  module.bloomPipeline = release(module.bloomPipeline);
  module.compositePipeline = release(module.compositePipeline);
  module.playerModelPipeline = release(module.playerModelPipeline);
  module.sampler = release(module.sampler);
}

/**
 * @brief Rebuilds the post-processing pipelines and sampler.
 */
void R_UpdatePostPipeline(void) {
  R_ShutdownPost();
  R_InitPost();
}
