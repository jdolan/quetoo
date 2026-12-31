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

RenderDepthPipeline renderDepthPipeline;

/**
 * @brief Draws the world's opaque geometry into the pass, with the pipeline, which must be of its target's samples.
 */
static void R_DrawWorldDepth(const RenderView *view, RenderPass *pass, GraphicsPipeline *pipeline) {

  const RenderBspModel *bsp = renderModels.world->bsp;

  const Mat4 model = Mat4_Identity();
  $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));
  $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, model.array, sizeof(model));

  $(pass, bindPipeline, pipeline);
  $(pass, bindVertexBuffers, 0, &(SDL_GPUBufferBinding) { .buffer = bsp->vertexBuffer->buffer }, 1);
  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) { .buffer = bsp->elementsBuffer->buffer }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  const RenderBspInlineModel *world = bsp->inlineModels;

  // where the view has a horizon, the world beyond it is culled, and its depth must go with it, or the
  // sky would not be drawn over the depth that it left. So the opaque faces that the lumped entry holds
  // are drawn a block at a time, culled as the passes that test against them cull them. The lumped entry
  // also leaves out the faces of CONTENTS_MIST, which a block's draw elements do not mark: no map with a
  // horizon has mist today, but one that does will have its mist in the depth until they are marked
  // and where the land has distant versions, a block at a time draws the version that they test against
  if (world->hasLods || (r_cull->value && R_HorizonDistance(view) < FLT_MAX)) {

    const RenderBspBlock *block = world->blocks;
    for (int32_t i = 0; i < world->numBlocks; i++, block++) {

      if (R_CullBox(view, block->visibleBounds)) {
        continue;
      }

      const int32_t lod = R_BspBlockLod(view, block);

      const RenderBspDrawElements *draw = block->drawElements;
      for (int32_t j = 0; j < block->numDrawElements; j++, draw++) {

        if (!R_IsBspLod(draw, lod)) {
          continue;
        }

        if (draw->surface & (SURF_SKY | SURF_MASK_BLEND | SURF_ALPHA_TEST | SURF_LIQUID | SURF_MATERIAL)) {
          continue;
        }

        const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));
        $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);
      }
    }

    return;
  }

  // The Z pre-pass has no sampler bindings, so only draw the lumped opaque entry (entry with
  // no material); alpha-tested faces are left to the color pass, same as before this refactor.
  const RenderBspDrawElements *draw = world->depthPassElements;
  for (int32_t i = 0; i < world->numDepthPassElements; i++, draw++) {

    if (draw->material) {
      continue;
    }

    const Uint32 firstIndex = (Uint32) ((uintptr_t) draw->elements / sizeof(uint32_t));
    $(pass, drawIndexedPrimitives, draw->numElements, 1, firstIndex, 0, 0);
  }

}


/**
 * @brief Draws world geometry into the view depth buffer.
 */
void R_DrawDepthPass(RenderView *view, CommandBuffer *commands) {

  if (!r_depthPass->integer) {
    return;
  }

  Framebuffer *framebuffer = view->framebuffer;

  const SDL_GPUDepthStencilTargetInfo depth = $(framebuffer, depthTargetInfo, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_STORE);

  RenderPass *pass = $(commands, beginRenderPass, NULL, 0, &depth);

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) framebuffer->size.w, .h = (float) framebuffer->size.h,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  R_DrawWorldDepth(view, pass, renderDepthPipeline.pipeline);

  pass = release(pass);
}

/**
 * @brief Draws what the main view will draw opaque, world and meshes, into a depth target of one sample, at the
 * target's size: the map that the ambient occlusion is made from, of this frame.
 * @details The first-person weapon keeps the depth range that the main pass draws it into. Meshes of instances,
 * and faces that blend or are cut out by their alpha, are left out.
 */
void R_DrawSsaoDepth(const RenderView *view, CommandBuffer *commands, Framebuffer *target) {

  const SDL_GPUDepthStencilTargetInfo depth = $(target, depthTargetInfo, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_STORE);

  RenderPass *pass = $(commands, beginRenderPass, NULL, 0, &depth);

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) target->size.w, .h = (float) target->size.h,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  R_DrawWorldDepth(view, pass, renderDepthPipeline.ssaoPipeline);

  R_DrawMeshEntitiesDepth(view, pass);

  pass = release(pass);
}

/**
 * @brief Builds the depth pre-pass pipeline from the depth_pass_vs/fs shaders.
 */
void R_InitDepthPass(void) {

  Shader *vertexShader = $(renderContext.device, loadShader, "shaders/depth_pass_vs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_uniform_buffers = 2,
  });

  Shader *fragmentShader = $(renderContext.device, loadShader, "shaders/depth_pass_fs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
  });

  SDL_GPUGraphicsPipelineCreateInfo info = GPU_GraphicsPipeline3D;
  info.multisample_state.sample_count = renderSceneSamples;
  info.depth_stencil_state.compare_op = DEPTH_TEST;
  info.vertex_shader = vertexShader->shader;
  info.fragment_shader = fragmentShader->shader;

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_BACK;
  info.rasterizer_state.front_face = SDL_GPU_FRONTFACE_CLOCKWISE;
  info.rasterizer_state.enable_depth_bias = true;
  info.rasterizer_state.depth_bias_constant_factor = -8.f;
  info.rasterizer_state.depth_bias_slope_factor = -8.f;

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
    .num_color_targets = 0,
    .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
    .has_depth_stencil_target = true,
  };

  renderDepthPipeline.pipeline = $(renderContext.device, createGraphicsPipeline, &info);

  // the ambient occlusion's map is of one sample, and of the geometry itself, which is not pulled nearer
  info.multisample_state.sample_count = SDL_GPU_SAMPLECOUNT_1;
  info.rasterizer_state.enable_depth_bias = false;
  renderDepthPipeline.ssaoPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(vertexShader);
  release(fragmentShader);
}

/**
 * @brief Releases the depth pre-pass pipeline.
 */
void R_ShutdownDepthPass(void) {
  renderDepthPipeline.pipeline = release(renderDepthPipeline.pipeline);
  renderDepthPipeline.ssaoPipeline = release(renderDepthPipeline.ssaoPipeline);
  renderDepthPipeline.fence = release(renderDepthPipeline.fence);
}

/**
 * @brief Rebuilds the depth pre-pass pipeline.
 */
void R_UpdateDepthPass(void) {
  R_ShutdownDepthPass();
  R_InitDepthPass();
}
