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
 * @brief Half the length of the square's side, and the distance of the light from its center, in world units.
 */
#define MATERIAL_VIEW_EXTENT 128.f
#define MATERIAL_VIEW_LIGHT_DISTANCE 192.f
#define MATERIAL_VIEW_LIGHT_RADIUS 512.f

/**
 * @brief The side of a face of the grey sky, in texels: its seventh mip level, which lights the world, is a single one.
 */
#define MATERIAL_VIEW_SKY_SIZE 64

/**
 * @brief A world of one square, in the XZ plane about the origin, that faces -Y, for the world's own drawing to shade as it
 * shades a map's: with a single block, open to the sky, unoccluded, and touched by no light of its own.
 */
static struct {
  RenderModel world;
  RenderModel worldspawn;

  RenderBspModel bsp;
  RenderBspInlineModel inlineModel;
  RenderBspBlock block;
  RenderBspDrawElements draw;
  RenderBspDrawElements depthPass;

  RenderBspVertex vertexes[4];

  RenderImage caustics, occlusion, sky;
} module;

/**
 * @brief Makes the grey sky, brighter toward its zenith, which neither tints the ambient light nor what metal mirrors.
 */
static Texture *R_CreateMaterialViewSky(void) {

  const int32_t size = MATERIAL_VIEW_SKY_SIZE;

  Color32 *data = Mem_Malloc(size * size * 6 * sizeof(Color32)), *out = data;

  for (int32_t face = 0; face < 6; face++) {
    for (int32_t i = 0; i < size; i++) {
      for (int32_t j = 0; j < size; j++, out++) {

        const float s = (j + .5f) / size * 2.f - 1.f;
        const float t = (i + .5f) / size * 2.f - 1.f;

        // the z of the texel's direction, by the faces of a cubemap
        const float z = ((const float []) { -s, s, t, -t, 1.f, -1.f })[face] / sqrtf(1.f + s * s + t * t);

        const byte grey = (byte) (Mixf(.35f, .7f, Maxf(z, 0.f)) * 255.f);
        *out = MakeColor32(grey, grey, grey, 255);
      }
    }
  }

  Texture *texture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_CUBE,
    .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
    .width = size,
    .height = size,
    .layer_count_or_depth = 6,
    .num_levels = 7,
    .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | SDL_GPU_TEXTUREUSAGE_COLOR_TARGET,
  }, data);

  Mem_Free(data);

  CommandBuffer *commands = $(renderContext.device, acquireCommandBuffer);
  $(commands, generateMipmaps, texture->texture);
  $(commands, submit);
  release(commands);

  return texture;
}

/**
 * @brief Makes the world, but for what depends on the material.
 */
static void R_InitMaterialView(void) {

  const uint32_t elements[] = { 0, 1, 2, 0, 2, 3 };

  RenderBspModel *bsp = &module.bsp;

  bsp->elementsBuffer = $(renderContext.device, createBufferWithConstMem, SDL_GPU_BUFFERUSAGE_INDEX, elements, sizeof(elements));

  const Box3 bounds = MakeBox3(MakeVec3(-MATERIAL_VIEW_EXTENT, -1.f, -MATERIAL_VIEW_EXTENT),
                               MakeVec3(MATERIAL_VIEW_EXTENT, 1.f, MATERIAL_VIEW_EXTENT));

  // as `R_LoadBspVoxels` has it for a map without voxels
  SDL_GPUTextureCreateInfo voxel = {
    .type = SDL_GPU_TEXTURETYPE_3D,
    .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
    .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER,
    .width = 1,
    .height = 1,
    .layer_count_or_depth = 1,
    .num_levels = 1,
    .sample_count = SDL_GPU_SAMPLECOUNT_1,
  };

  module.caustics.texture = $(renderContext.device, createTexture, &voxel, (const byte []) { 127, 127, 127, 255 });

  voxel.format = SDL_GPU_TEXTUREFORMAT_R8G8_UNORM;
  module.occlusion.texture = $(renderContext.device, createTexture, &voxel, (const byte []) { 0, 255 });

  module.sky.texture = R_CreateMaterialViewSky();

  bsp->voxels.size = MakeVec3i(1, 1, 1);
  bsp->voxels.numVoxels = 1;
  bsp->voxels.bounds = bounds;
  bsp->voxels.caustics = &module.caustics;
  bsp->voxels.occlusion = &module.occlusion;
  bsp->voxels.lightDataBuffer = renderLights.voxelFallbackBuffer;

  module.draw.numElements = module.depthPass.numElements = lengthof(elements);
  module.draw.bounds = module.depthPass.bounds = bounds;

  module.block.drawElements = &module.draw;
  module.block.numDrawElements = 1;
  module.block.visibleBounds = bounds;
  module.block.decals.triangles = $(alloc(Vector), initWithSize, sizeof(RenderDecalTriangle));

  module.inlineModel.visibleBounds = bounds;
  module.inlineModel.depthPassElements = &module.depthPass;
  module.inlineModel.drawElements = &module.draw;
  module.inlineModel.numDrawElements = 1;
  module.inlineModel.blocks = &module.block;
  module.inlineModel.numBlocks = 1;

  bsp->inlineModels = &module.inlineModel;
  bsp->numInlineModels = 1;
  bsp->blocks = &module.block;
  bsp->numBlocks = 1;
  bsp->drawElements = &module.draw;
  bsp->numDrawElements = 1;
  bsp->worldspawn = &module.worldspawn;

  module.worldspawn.type = MODEL_BSP_INLINE;
  module.worldspawn.bspInline = &module.inlineModel;
  module.worldspawn.bounds = bounds;

  module.world.type = MODEL_BSP;
  module.world.bsp = bsp;
  module.world.bounds = bounds;
}

/**
 * @brief Gives the square the material, as the compiler gives one to a face, with its texture from the top left corner.
 */
static void R_UpdateMaterialView(RenderMaterial *material, float scale) {

  const int32_t surface = material->def->surface;

  module.draw.material = material;
  module.draw.surface = module.block.surface = surface;

  const Vec2 st = MakeVec2(2.f * MATERIAL_VIEW_EXTENT / (material->texture->width * scale),
                           2.f * MATERIAL_VIEW_EXTENT / (material->texture->height * scale));

  module.draw.stOrigin = Vec2_Zero();
  if (material->def->stageFlags & (STAGE_STRETCH | STAGE_ROTATE)) {
    module.draw.stOrigin = Vec2_Scale(st, .5f);
  }

  module.draw.clamp = st.x <= 1.f && st.y <= 1.f;

  // the depth pass takes the opaque faces alone, as the compiler lumps them
  const int32_t clear = SURF_SKY | SURF_MASK_BLEND | SURF_ALPHA_TEST | SURF_LIQUID | SURF_MATERIAL;
  module.inlineModel.numDepthPassElements = (surface & clear) ? 0 : 1;

  RenderBspVertex vertexes[4];
  memset(vertexes, 0, sizeof(vertexes));

  for (int32_t i = 0; i < 4; i++) {

    // clockwise from the top left, as the square is seen
    const float s = i == 1 || i == 2, t = i >= 2;

    vertexes[i].position = MakeVec3((s * 2.f - 1.f) * MATERIAL_VIEW_EXTENT, 0.f, (1.f - t * 2.f) * MATERIAL_VIEW_EXTENT);
    vertexes[i].normal = Vec4_Snorm(MakeVec4(0.f, -1.f, 0.f, 0.f));
    vertexes[i].tangent = Vec4_Snorm(MakeVec4(1.f, 0.f, 0.f, -1.f));
    vertexes[i].diffusemap = MakeVec2(s * st.x, t * st.y);
  }

  if (module.bsp.vertexBuffer == NULL || memcmp(vertexes, module.vertexes, sizeof(vertexes))) {
    memcpy(module.vertexes, vertexes, sizeof(vertexes));

    release(module.bsp.vertexBuffer);
    module.bsp.vertexBuffer = $(renderContext.device, createBufferWithConstMem, SDL_GPU_BUFFERUSAGE_VERTEX, vertexes, sizeof(vertexes));
  }
}

/**
 * @brief Draws a material on a square, with the world's own shading, to the view's framebuffer, and composites it to its
 * `postFramebuffer`.
 * @details What is drawn of a map is drawn of a world of this one square, which takes the place of the map's for the span of this
 * function alone. Its view is a subview's, which asks nothing of the occlusion queries, whose results are the map's, and its lights MUST
 * cast no shadow, so that no shadow map, nor what is kept of one from frame to frame, is touched. What a map's surface
 * has of its own, and the square does not, is neutral: nothing occludes it, or shadows it, and there is no fog, no caustics, and no
 * portal or reflection to show. The cvars that scale a map's light do not scale the square's, but those that expose the scene, tone map it and
 * bloom it, and those that scale materials, are the player's.
 * @param view The view, with its framebuffers, its camera, its ambient and its lights.
 * @param scale The world units that a texel of the diffusemap covers, as a map's texture scale.
 * @param sky The name of the sky that lights the square and that metal mirrors, or empty for a grey one.
 */
void R_DrawMaterialView(RenderView *view, RenderMaterial *material, float scale, const char *sky) {

  CommandBuffer *commands = renderContext.device->commands;
  if (commands == NULL) {
    return;
  }

  if (module.bsp.elementsBuffer == NULL) {
    R_InitMaterialView();
  }

  R_UpdateMaterialView(material, scale);

  RenderImage *image = *sky ? R_LoadImage(va("sky/%s", sky), IMG_CUBEMAP) : NULL;
  module.bsp.sky = image ?: &module.sky;

  view->type = VIEW_SUBVIEW;
  view->shadowAnchor = view->origin;

  RenderModel *world = renderModels.world;
  renderModels.world = &module.world;

  R_AddEntity(view, &(RenderEntity) {
    .model = &module.worldspawn,
    .scale = 1.f,
    .effects = EF_WORLD,
  });

  renderDiagnostics = &view->diagnostics;

  R_UpdateFrustum(view);

  R_UpdateUniforms(view);

  renderUniforms.block.ambient = view->ambient;
  renderUniforms.block.modulate = 1.f;
  renderUniforms.block.saturation = 1.f;
  renderUniforms.block.caustics = 0.f;
  renderUniforms.block.lightingDistance = MAX_WORLD_DIST;

  R_DrawDepthPass(view, commands);

  R_DrawMainView(view);

  R_DrawPost(view);

  renderModels.world = world;
}

/**
 * @brief Releases the square's world.
 */
void R_ShutdownMaterialView(void) {

  release(module.block.decals.triangles);

  release(module.bsp.vertexBuffer);
  release(module.bsp.elementsBuffer);

  release(module.caustics.texture);
  release(module.occlusion.texture);
  release(module.sky.texture);

  memset(&module, 0, sizeof(module));
}
