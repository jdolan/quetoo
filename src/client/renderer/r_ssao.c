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
 * @brief The radius of the occlusion where neither the view nor the cvar gives one, in world units,
 * which are Quetoo's: a game of another scale sets the view's.
 */
#define R_SSAO_RADIUS 16.f

/**
 * @brief The distance, in radii of the occlusion, beyond which it has faded out: it is small there
 * and costs taps on the land.
 */
#define R_SSAO_FADE_FAR 48.f

/**
 * @brief The distance that the eye may move between two frames before the last one is not trusted.
 */
#define R_SSAO_CUT BSP_BLOCK_SIZE

/**
 * @brief The pass that a fullscreen draw makes, mirrored in ssao_fs.
 */
typedef enum {
  R_SSAO_OCCLUDE,
  R_SSAO_BLUR_X,
  R_SSAO_BLUR_Y,
} RenderSsaoPass;

/**
 * @brief A fullscreen draw's vertex.
 */
typedef struct {
  Vec2 position;
  Vec2 texcoord;
} RenderSsaoVertex;

/**
 * @brief The locals of a pass, mirrored in ssao_fs.
 */
typedef struct {
  /**
   * @brief The pass (x), the strength (y), the radius (z), and the distance of the fade (w).
   */
  Vec4 pass;

  /**
   * @brief The projection's first two diagonal terms (xy), and the near and far distances (zw).
   */
  Vec4 projection;

  /**
   * @brief The size of the target, in texels (xy) and the reciprocal of it (zw).
   */
  Vec4 size;
} RenderSsaoLocals;

static struct {

  /**
   * @brief The fullscreen draw's vertices.
   */
  Buffer *vertexBuffer;

  /**
   * @brief The pipeline of every pass, which differ in their locals alone.
   */
  GraphicsPipeline *pipeline;

  /**
   * @brief The nearest sampler, for depth and for the map.
   */
  Sampler *sampler;

  /**
   * @brief The sampler of lit surfaces, which read the map smoothly.
   */
  Sampler *linearSampler;

  /**
   * @brief The map and the target of its blur, at half the size of the scene's framebuffer, the map
   * ending in the first.
   */
  Framebuffer *framebuffers[2];

  /**
   * @brief Whether the map is drawn this frame, and the frame's radius and strength.
   */
  bool active;
  float radius, strength;

  /**
   * @brief Whether the last frame is one to make the map from: its depth, and the view and
   * projection that drew it.
   */
  bool previous;
  Mat4 previousViewProjection, viewProjection;
  Vec3 previousOrigin, origin;
  const void *previousWorld;
  SDL_Size previousSize;
} module;

/**
 * @return The texture of the ambient occlusion map, or the null texture, which the shaders do not
 * read where `RenderUniformBlock::ssao` is 0.
 */
Texture *R_SsaoTexture(void) {

  if (module.framebuffers[0]) {
    return $(module.framebuffers[0], resolveColorTexture, 0);
  }

  return renderContext.nullTexture;
}

/**
 * @return The sampler that a lit surface reads the map with.
 */
Sampler *R_SsaoSampler(void) {
  return module.linearSampler;
}

/**
 * @brief Fills the ambient occlusion's part of the global uniforms of a view, and keeps what the next frame
 * will have of it. The map is made from the last frame's depth, and read where the shaders find a surface's
 * place in that frame, so it is of the main view alone, and of one that has a frame before it to follow.
 */
void R_SsaoUniforms(const RenderView *view, struct RenderUniformBlock *out) {

  out->prevViewProjection = Mat4_Identity();
  out->ssao = Vec4_Zero();

  if (view->type != VIEW_MAIN || !view->framebuffer) {
    return;
  }

  out->prevViewProjection = module.previousViewProjection;
  module.viewProjection = Mat4_Concat(out->projection3D, out->view);
  module.origin = view->origin;

  module.radius = r_ssaoRadius->value > 0.f ? r_ssaoRadius->value : (view->ssaoRadius > 0.f ? view->ssaoRadius : R_SSAO_RADIUS);
  module.strength = Clampf(r_ssaoStrength->value, 0.f, 4.f);

  // a frame that was of another world, another size or somewhere else is not one to follow
  const Framebuffer *framebuffer = view->framebuffer;
  if (module.previous &&
      (module.previousWorld != renderModels.world ||
       module.previousSize.w != framebuffer->size.w || module.previousSize.h != framebuffer->size.h ||
       Vec3_Distance(module.previousOrigin, view->origin) > R_SSAO_CUT)) {
    module.previous = false;
  }

  module.active = r_ssao->integer && module.strength > 0.f && module.previous;

  if (module.active) {
    out->ssao = MakeVec4(module.strength, module.radius * R_SSAO_FADE_FAR, r_ssao->integer == 2 ? 1.f : 0.f, 0.f);
  }
}

/**
 * @brief Runs one pass of the occlusion over a half-size target.
 */
static void R_SsaoPass(Framebuffer *target, Texture *input, RenderSsaoPass pass, const RenderSsaoLocals *base) {

  CommandBuffer *commands = renderContext.device->commands;

  const SDL_GPUColorTargetInfo colorTarget = $(target, colorTargetInfo, 0, SDL_GPU_LOADOP_DONT_CARE, SDL_GPU_STOREOP_STORE);

  RenderPass *renderPass = $(commands, beginRenderPass, &colorTarget, 1, NULL);

  $(renderPass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) target->size.w, .h = (float) target->size.h,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  $(renderPass, bindPipeline, module.pipeline);
  $(renderPass, bindVertexBuffers, 0, &(SDL_GPUBufferBinding) { .buffer = module.vertexBuffer->buffer }, 1);

  $(renderPass, bindFragmentSamplers, 0, &(SDL_GPUTextureSamplerBinding) {
    .texture = input->texture, .sampler = module.sampler->sampler,
  }, 1);

  RenderSsaoLocals locals = *base;
  locals.pass.x = (float) pass;
  $(commands, pushFragmentUniformData, 0, &locals, sizeof(locals));

  $(renderPass, drawPrimitives, 6, 1, 0, 0);

  release(renderPass);
}

/**
 * @brief Makes the ambient occlusion map of the main view from the last frame's depth, which the frame's lit
 * surfaces then read. It is half the size of the scene, and blurred where its depth does not change.
 */
void R_DrawSsao(const RenderView *view) {

  if (!module.active) {
    return;
  }

  CommandBuffer *commands = renderContext.device->commands;
  if (!commands) {
    return;
  }

  Framebuffer *scene = view->framebuffer;

  const SDL_Size size = MakeSize(Maxi((int32_t) scene->size.w / 2, 1), Maxi((int32_t) scene->size.h / 2, 1));

  if (!module.framebuffers[0] || module.framebuffers[0]->size.w != size.w || module.framebuffers[0]->size.h != size.h) {

    for (int32_t i = 0; i < 2; i++) {
      module.framebuffers[i] = release(module.framebuffers[i]);
      module.framebuffers[i] = $(renderContext.device, createFramebuffer, &(GPU_FramebufferCreateInfo) {
        .size = size,
        .colorAttachments = { { .format = SDL_GPU_TEXTUREFORMAT_R16G16_FLOAT } },
        .numColorTargets = 1,
        .sampleCount = SDL_GPU_SAMPLECOUNT_1,
      });
    }
  }

  const Mat4 *projection = &renderUniforms.block.projection3D;

  RenderSsaoLocals locals = {
    .pass = MakeVec4(0.f, module.strength, module.radius, module.radius * R_SSAO_FADE_FAR),
    .projection = MakeVec4(projection->array[0], projection->array[5], renderUniforms.block.depthRange.x, renderUniforms.block.depthRange.y),
    .size = MakeVec4((float) size.w, (float) size.h, 1.f / (float) size.w, 1.f / (float) size.h),
  };

  R_PushDebugGroup(commands, "Ambient occlusion");

  R_SsaoPass(module.framebuffers[0], $(scene, previousColorTexture, 1), R_SSAO_OCCLUDE, &locals);
  R_SsaoPass(module.framebuffers[1], $(module.framebuffers[0], resolveColorTexture, 0), R_SSAO_BLUR_X, &locals);
  R_SsaoPass(module.framebuffers[0], $(module.framebuffers[1], resolveColorTexture, 0), R_SSAO_BLUR_Y, &locals);

  R_PopDebugGroup(commands);
}

/**
 * @brief Called after the main view is drawn, whose depth is the next frame's to make its map from.
 */
void R_EndSsao(const RenderView *view) {

  if (view->type != VIEW_MAIN) {
    return;
  }

  module.previousViewProjection = module.viewProjection;
  module.previousOrigin = module.origin;
  module.previousWorld = renderModels.world;
  module.previousSize = view->framebuffer->size;
  module.previous = true;
  module.active = false;
}

/**
 * @brief Creates the pipeline of the passes.
 */
void R_InitSsao(void) {

  memset(&module, 0, sizeof(module));

  const RenderSsaoVertex vertexes[] = {
    { .position = MakeVec2(-1.f, -1.f), .texcoord = MakeVec2(0.f, 1.f) },
    { .position = MakeVec2( 1.f, -1.f), .texcoord = MakeVec2(1.f, 1.f) },
    { .position = MakeVec2( 1.f,  1.f), .texcoord = MakeVec2(1.f, 0.f) },
    { .position = MakeVec2(-1.f, -1.f), .texcoord = MakeVec2(0.f, 1.f) },
    { .position = MakeVec2( 1.f,  1.f), .texcoord = MakeVec2(1.f, 0.f) },
    { .position = MakeVec2(-1.f,  1.f), .texcoord = MakeVec2(0.f, 0.f) },
  };

  module.vertexBuffer = $(renderContext.device, createBufferWithConstMem, SDL_GPU_BUFFERUSAGE_VERTEX, vertexes, sizeof(vertexes));

  SDL_GPUGraphicsPipelineCreateInfo info = {
    .primitive_type = SDL_GPU_PRIMITIVETYPE_TRIANGLELIST,
    .vertex_input_state = {
      .vertex_buffer_descriptions = &(SDL_GPUVertexBufferDescription) {
        .slot = 0,
        .pitch = sizeof(RenderSsaoVertex),
        .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX,
      },
      .num_vertex_buffers = 1,
      .vertex_attributes = (SDL_GPUVertexAttribute[]) {
        { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderSsaoVertex, position) },
        { .location = 1, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderSsaoVertex, texcoord) },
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
        .format = SDL_GPU_TEXTUREFORMAT_R16G16_FLOAT,
        .blend_state = GPU_BlendStateOpaque,
      },
      .num_color_targets = 1,
    },
  };

  module.pipeline = $(renderContext.device, loadGraphicsPipeline,
    "shaders/post_vs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    },
    "shaders/ssao_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
      .num_samplers = 1,
      .num_uniform_buffers = 1,
    },
    &info);

  module.sampler = $(renderContext.device, createSamplerNearestClamp);
  module.linearSampler = $(renderContext.device, createSamplerLinearClamp);
}

/**
 * @brief Releases the passes' resources.
 */
void R_ShutdownSsao(void) {

  module.vertexBuffer = release(module.vertexBuffer);
  module.pipeline = release(module.pipeline);
  module.sampler = release(module.sampler);
  module.linearSampler = release(module.linearSampler);

  for (int32_t i = 0; i < 2; i++) {
    module.framebuffers[i] = release(module.framebuffers[i]);
  }

  module.previous = false;
}
