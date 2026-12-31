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
 * @brief Mesh has two samplers beyond the shared family (r_material.h): the directional lights'
 * shadow maps, and the map of the clouds' shadows.
 */
#define MESH_SAMPLER_DIRECTIONAL_SHADOWS R_SAMPLER_MATERIAL_TOTAL
#define MESH_SAMPLER_CLOUD_SHADOWS (MESH_SAMPLER_DIRECTIONAL_SHADOWS + 1)
#define MESH_SAMPLER_SSAO (MESH_SAMPLER_CLOUD_SHADOWS + 1)
#define MESH_NUM_SAMPLERS (MESH_SAMPLER_SSAO + 1)

/**
 * @brief mesh_vs only samples the voxel caustics/occlusion and sky textures
 * (see material.glsl), at its own compact 0..2 binding numbering -- not the
 * fragment stage's absolute R_SAMPLER_VOXEL_CAUSTICS/OCCLUSION/SKY indices.
 */
enum {
  MESH_VERTEX_SAMPLER_VOXEL_CAUSTICS,
  MESH_VERTEX_SAMPLER_VOXEL_OCCLUSION,
  MESH_VERTEX_SAMPLER_SKY,
  MESH_NUM_VERTEX_SAMPLERS,
};

enum {
  MESH_UNIFORMS_GLOBALS,
  MESH_UNIFORMS_LOCALS,
  MESH_UNIFORMS_MATERIAL,
  MESH_NUM_UNIFORMS
};

/**
 * @brief The maximum number of cached material-stage pipelines (one per blend).
 */
#define MAX_STAGE_PIPELINES 16

/**
 * @brief Mesh draw pipelines, samplers, and stage cache.
 */
static struct {
  /**
   * @brief The opaque mesh pipeline.
   */
  GraphicsPipeline *opaquePipeline;

  /**
   * @brief The pipeline of the ambient occlusion's map: depth alone, of one sample.
   */
  GraphicsPipeline *depthPipeline;

  /**
   * @brief The opaque pipeline for an entity that dissolves, whose shader discards the share of its pixels that are gone. The opaque one's
   * never discards, so that the GPU need not shade what is hidden.
   */
  GraphicsPipeline *dissolvePipeline;

  /**
   * @brief The alpha-test mesh pipeline.
   */
  GraphicsPipeline *alphaTestPipeline;

  /**
   * @brief The alpha-blended mesh pipeline, for faces whose material blends, or is alpha-tested,
   * which are seen from both sides.
   */
  GraphicsPipeline *blendPipeline;

  /**
   * @brief The alpha-blended mesh pipeline for an opaque face that blends because its entity does,
   * faded as a whole. It culls back faces, as the opaque pipeline does, so that the entity's far side
   * and its inside do not show through.
   */
  GraphicsPipeline *entityBlendPipeline;

  /**
   * @brief The opaque and alpha-test mesh pipelines for entities of instances, which read a third
   * vertex buffer of them at the instance rate.
   */
  GraphicsPipeline *opaqueInstancedPipeline;
  GraphicsPipeline *alphaTestInstancedPipeline;

  /**
   * @brief Repeating linear sampler, for tiled material and stage textures.
   */
  Sampler *repeatSampler;

  /**
   * @brief Clamped linear sampler, for voxel and sky textures.
   */
  Sampler *clampSampler;

  /**
   * @brief Default shell image.
   */
  RenderImage *shell;

  /**
   * @brief Fallback voxel textures for player-model views.
   */
  Texture *voxelCausticsFallback;
  Texture *voxelOcclusionFallback;

  /**
   * @brief The voxel of the open air, wholly exposed to the sky and occluded by nothing, and a clear sky,
   * the same in every direction, for a player model view lit as a model in the open air.
   */
  Texture *voxelOpenFallback;
  Texture *skyOpenFallback;
  Texture *skyFallback;

  /**
   * @brief Cached stage pipelines keyed by blend function.
   */
  RenderStagePipeline stagePipelines[MAX_STAGE_PIPELINES];
  int32_t numStagePipelines;

  /**
   * @brief The material, stage-draw flag and dynamic light mask for the face in progress.
   */
  const RenderMaterial *material;
  bool drawStages;
  const RenderActiveDynamicLights *activeDynamicLights;
} module;

/**
 * @brief Per-entity mesh vertex uniforms.
 */
typedef struct {
  Mat4 model;
  float lerp;
  float padding[3];
  Vec4 color;
  RenderActiveDynamicLights activeDynamicLights;
} RenderMeshLocals;

/**
 * @brief Per-entity mesh vertex uniforms of an entity of instances.
 */
typedef struct {
  RenderMeshLocals locals;

  /**
   * @brief The distance beyond which an instance is not drawn, and the width of the band in which
   * it dissolves, then the model's radius, and how fast it shivers in the wind.
   */
  Vec4 fade;

  RenderInstanceSway sway;

  /**
   * @brief For the distant version of a model, the distance within which an instance is not yet drawn,
   * and the width of the band in which it fades in, or none; the rest is padding.
   */
  Vec4 lod;
} RenderMeshInstancedLocals;

static_assert(offsetof(RenderMeshInstancedLocals, fade) == 160 && sizeof(RenderMeshInstancedLocals) == 480,
              "RenderMeshInstancedLocals must match localsBlock in mesh_vs.glsl");

/**
 * @brief Per-entity mesh vertex uniforms of an entity drawn once.
 */
typedef struct {
  RenderMeshLocals locals;

  /**
   * @brief The model's transform to the view, which the CPU concatenates more finely than the GPU.
   * @see R_ModelViewMatrix
   */
  Mat4 viewModel;
} RenderMeshEntityLocals;

static_assert(offsetof(RenderMeshEntityLocals, viewModel) == 160 && sizeof(RenderMeshEntityLocals) == 224,
              "RenderMeshEntityLocals must match localsBlock in mesh_vs.glsl");

/**
 * @brief Per-entity fragment locals.
 */
typedef struct {
  RenderActiveDynamicLights activeDynamicLights;
  float dissolve;
  float padding[3];
} RenderMeshFragmentLocals;

/**
 * @return True if a model's faces of the material are drawn from behind as well: those that blend, or are cut
 * out by their alpha.
 */
static bool R_MaterialIsTwoSided(const RenderMaterial *material) {
  return (material->def->surface & (SURF_MASK_BLEND | SURF_ALPHA_TEST)) != 0;
}

/**
 * @return The cached mesh stage pipeline for the blend function. A stage is drawn from both sides of a face
 * where its material is, so that a pane of glass reflects to those behind it as to those before it.
 */
static GraphicsPipeline *R_MeshStagePipeline(MaterialBlend src, MaterialBlend dest, bool twoSided) {

  RenderStagePipeline *p = module.stagePipelines;
  for (int32_t i = 0; i < module.numStagePipelines; i++, p++) {
    if (p->src == src && p->dest == dest && p->twoSided == twoSided) {
      return p->pipeline;
    }
  }

  if (module.numStagePipelines == MAX_STAGE_PIPELINES) {
    return NULL;
  }

  Shader *vertexShader = $(renderContext.device, loadShader, "shaders/mesh_vs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_samplers = MESH_NUM_VERTEX_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
  });

  Shader *fragmentShader = $(renderContext.device, loadShader, "shaders/mesh_fs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = MESH_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
  });

  const SDL_GPUBlendFactor s = R_BlendFactor(src);
  const SDL_GPUBlendFactor d = R_BlendFactor(dest);

  SDL_GPUGraphicsPipelineCreateInfo info = GPU_GraphicsPipeline3D;
  info.multisample_state.sample_count = renderSceneSamples;
  info.depth_stencil_state.compare_op = DEPTH_TEST;
  info.vertex_shader = vertexShader->shader;
  info.fragment_shader = fragmentShader->shader;

  info.rasterizer_state.cull_mode = twoSided ? SDL_GPU_CULLMODE_NONE : SDL_GPU_CULLMODE_BACK;
  info.rasterizer_state.fill_mode = R_FillMode();
  info.rasterizer_state.front_face = SDL_GPU_FRONTFACE_CLOCKWISE;

  info.depth_stencil_state.enable_depth_write = false;

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 1, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, normal) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, tangent) },
      { .location = 3, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, bitangent) },
      { .location = 4, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderMeshVertex, diffusemap) },
      { .location = 5, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 6, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, normal) },
      { .location = 7, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, tangent) },
      { .location = 8, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, bitangent) },
      { .location = 12, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT, .offset = offsetof(RenderMeshVertex, occlusion) },
    },
    .num_vertex_attributes = 10,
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

  GraphicsPipeline *pipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(vertexShader);
  release(fragmentShader);

  module.stagePipelines[module.numStagePipelines++] = (RenderStagePipeline) {
    .src = src, .dest = dest, .depthWrite = false, .twoSided = twoSided, .pipeline = pipeline,
  };

  return pipeline;
}

/**
 * @brief Draws one material stage for a mesh face.
 */
static void R_DrawMeshEntityMaterialStage(const RenderView *view,
                                          const RenderEntity *e,
                                          const RenderMeshFace *face,
                                          const RenderStage *stage,
                                          RenderPass *pass) {

  const RenderMaterial *material = module.material;

  RenderMeshMaterialUniforms uniforms = { 0 };
  R_MaterialUniforms(material, material->def->surface, &uniforms.material);

  SDL_GPUTexture *texture, *textureNext;
  if (!R_StageUniforms(view, e, NULL, stage, &uniforms.material, &texture, &textureNext)) {
    return;
  }

  if (stage->flags & STAGE_PULSE) {
    uniforms.material.drift = R_StageDriftHash(e->id, stage) * 2.f / stage->def->pulse.hz;
  }

  GraphicsPipeline *pipeline = R_MeshStagePipeline(stage->def->blend.src, stage->def->blend.dest,
                                                   R_MaterialIsTwoSided(material));
  if (!pipeline) {
    return;
  }

  $(pass, bindPipeline, pipeline);

  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = texture, .sampler = module.repeatSampler->sampler },
    { .texture = textureNext, .sampler = module.repeatSampler->sampler },
  }, 2);

  $(pass->commands, pushVertexUniformData, MESH_UNIFORMS_MATERIAL, &uniforms.material, sizeof(uniforms.material));
  $(pass->commands, pushFragmentUniformData, MESH_UNIFORMS_MATERIAL, &uniforms, sizeof(uniforms));

  const uint32_t firstIndex = (uint32_t) ((uintptr_t) face->indices / sizeof(uint32_t));
  $(pass, drawIndexedPrimitives, face->numElements, 1, firstIndex, 0, 0);

  renderDiagnostics->meshTriangles += face->numElements / 3;
}

/**
 * @brief Draws a shell stage for a mesh face.
 */
static void R_DrawMeshEntityShellEffect(const RenderView *view, const RenderEntity *e, const RenderMeshFace *face, RenderPass *pass) {

  if (!(e->effects & EF_SHELL)) {
    return;
  }

  if (!module.shell) {
    module.shell = R_LoadImage("textures/envmaps/white", IMG_PROGRAM);
    if (!module.shell) {
      return;
    }
  }

  for (const RenderStage *stage = module.material->stages; stage; stage = stage->next) {
    if (stage->def->flags & STAGE_SHELL) {
      R_DrawMeshEntityMaterialStage(view, e, face, stage, pass);
      return;
    }
  }

  const float radius = (e->effects & EF_WEAPON) ? .25f : 1.f;

  const MaterialStage def = {
    .flags = STAGE_COLOR | STAGE_SHELL
        | STAGE_SCALE_S | STAGE_SCALE_T
        | STAGE_SCROLL_S | STAGE_SCROLL_T
        | STAGE_LIGHTING | STAGE_LIGHTING_FLAT | STAGE_ENVMAP,
    .color = Color4fv(e->shell),
    .blend = { .src = BLEND_SRC_ALPHA, .dest = BLEND_ONE },
    .scroll = { 1.f, 1.f },
    .scale = { 2.f, 2.f },
    .shell = { radius },
    .lighting = { 1.f, STAGE_LIGHTING_MODE_FLAT },
  };

  const RenderStage defaultShell = {
    .def = &def,
    .flags = def.flags,
    .media = (RenderMedia *) module.shell,
  };

  R_DrawMeshEntityMaterialStage(view, e, face, &defaultShell, pass);
}

/**
 * @brief Draws a mesh face's material stages and shell effect.
 */
static void R_DrawMeshEntityMaterialStages(const RenderView *view, const RenderEntity *e, const RenderMeshFace *face, RenderPass *pass) {

  const RenderMaterial *material = module.material;

  if (!r_drawMaterialStages->integer) {
    return;
  }

  if (!(material->def->stageFlags & STAGE_DRAW) && !(e->effects & EF_SHELL)) {
    return;
  }

  for (const RenderStage *stage = material->stages; stage; stage = stage->next) {
    if (!(stage->def->flags & STAGE_DRAW)) {
      continue;
    }
    R_DrawMeshEntityMaterialStage(view, e, face, stage, pass);
  }

  R_DrawMeshEntityShellEffect(view, e, face, pass);
}

/**
 * @brief Binds per-face mesh uniforms and vertex buffers.
 */
static void R_BindMeshEntityFace(const RenderView *view, const RenderEntity *e, const RenderMeshModel *mesh, const RenderMeshFace *face, RenderPass *pass) {

  RenderMeshLocals locals = {
    .model = e->matrix,
    .lerp = e->lerp,
    .color = e->color,
  };

  if (e->effects & EF_MODULATE) {
    locals.color.xyz = Vec3_Scale(locals.color.xyz, r_modulateMesh->value);
  }

  memcpy(&locals.activeDynamicLights, module.activeDynamicLights, sizeof(locals.activeDynamicLights));

  if (e->instances) {
    const RenderMeshInstancedLocals instancedLocals = {
      .locals = locals,
      .fade = MakeVec4(e->fadeDistance, e->fadeDistance * R_ENTITY_DISSOLVE, R_InstanceModelRadius(e), e->sway.y),
      .sway = R_InstanceSway(view, e),
      .lod = MakeVec4(e->lodDistance, e->lodDistance * R_ENTITY_DISSOLVE, 0.f, 0.f),
    };
    $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &instancedLocals, sizeof(instancedLocals));
  } else {
    const RenderMeshEntityLocals entityLocals = {
      .locals = locals,
      .viewModel = R_ModelViewMatrix(view, e->matrix),
    };
    $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &entityLocals, sizeof(entityLocals));
  }

  const uint32_t stride = sizeof(RenderMeshVertex);
  const uint32_t oldOffset = (uint32_t) (face->baseVertex + e->oldFrame * face->numVertexes) * stride;
  const uint32_t curOffset = (uint32_t) (face->baseVertex + e->frame * face->numVertexes) * stride;

  $(pass, bindVertexBuffers, 0, (SDL_GPUBufferBinding[]) {
    { .buffer = mesh->vertexBuffer->buffer, .offset = oldOffset },
    { .buffer = mesh->vertexBuffer->buffer, .offset = curOffset },
  }, 2);

  if (e->instances) {
    $(pass, bindVertexBuffers, 2, &(SDL_GPUBufferBinding) { .buffer = e->instances->buffer->buffer }, 1);
  }
}

/**
 * @brief Draws a single mesh face.
 */
static void R_DrawMeshEntityFace(const RenderView *view,
                                 const RenderEntity *e,
                                 const RenderMeshModel *mesh,
                                 const RenderMeshFace *face,
                                 RenderPass *pass) {

  const RenderMaterial *material = module.material;

  $(pass, bindFragmentSamplers, R_SAMPLER_MATERIAL, &(SDL_GPUTextureSamplerBinding) {
    .texture = material->texture->texture->texture,
    .sampler = module.repeatSampler->sampler,
  }, 1);

  RenderMeshMaterialUniforms materialUniforms;
  R_MaterialUniforms(material, material->def->surface, &materialUniforms.material);
  memcpy(materialUniforms.tintColors, e->tints, sizeof(materialUniforms.tintColors));

  for (size_t i = 0; i < lengthof(materialUniforms.tintColors); i++) {
    if (!e->tints[i].w) {
      materialUniforms.tintColors[i] = material->def->tintmapDefaults[i];
    }
  }
  $(pass->commands, pushVertexUniformData, MESH_UNIFORMS_MATERIAL, &materialUniforms.material, sizeof(materialUniforms.material));
  $(pass->commands, pushFragmentUniformData, MESH_UNIFORMS_MATERIAL, &materialUniforms, sizeof(materialUniforms));

  R_BindMeshEntityFace(view, e, mesh, face, pass);

  if (!(material->def->surface & SURF_MATERIAL)) {

    const uint32_t firstIndex = (uint32_t) ((uintptr_t) face->indices / sizeof(uint32_t));

    const int32_t numInstances = e->instances ? e->instances->count : 1;

    $(pass, drawIndexedPrimitives, face->numElements, numInstances, firstIndex, 0, 0);

    renderDiagnostics->meshDrawElements++;
    renderDiagnostics->meshTriangles += face->numElements / 3 * numInstances;

    if (e->instances) {
      renderDiagnostics->meshInstancedDraws++;
    }
  }

  if (module.drawStages) {
    R_DrawMeshEntityMaterialStages(view, e, face, pass);
  }
}

/**
 * @brief Draws a mesh face's material stages without the base face draw.
 */
static void R_DrawMeshEntityFaceMaterialStages(const RenderView *view,
                                               const RenderEntity *e,
                                               const RenderMeshModel *mesh,
                                               const RenderMeshFace *face,
                                               RenderPass *pass) {

  const RenderMaterial *material = module.material;

  $(pass, bindFragmentSamplers, R_SAMPLER_MATERIAL, &(SDL_GPUTextureSamplerBinding) {
    .texture = material->texture->texture->texture,
    .sampler = module.repeatSampler->sampler,
  }, 1);

  R_BindMeshEntityFace(view, e, mesh, face, pass);

  R_DrawMeshEntityMaterialStages(view, e, face, pass);
}

/**
 * @return True if the face draws blended: its material is translucent, or its entity is.
 */
static bool R_MeshEntityFaceBlends(const RenderEntity *e, const RenderMaterial *material) {
  return (material->def->surface & SURF_MASK_BLEND) || (e->effects & EF_BLEND);
}

/**
 * @brief Draws a mesh entity's opaque faces, alpha-tested faces and their material stages, or,
 * if `blend`, its blended faces, which are drawn after every mesh's opaque faces.
 * @return True if the entity has blended faces.
 */
static bool R_DrawMeshEntity(const RenderView *view, const RenderEntity *e, RenderPass *pass, bool blend) {

  const RenderMeshModel *mesh = e->model->mesh;
  assert(mesh);

  if (!mesh->vertexBuffer) {
    return false;
  }

  // an entity of instances draws its opaque and alpha-tested faces, and neither material stages nor
  // faces that blend, which would have to be sorted by instance
  const bool instanced = e->instances != NULL;

  if (instanced && (!e->instances->buffer || !e->instances->count)) {
    return false;
  }

  bool blends = false;
  const RenderMeshFace *face = mesh->faces;
  for (int32_t i = 0; i < mesh->numFaces; i++, face++) {
    const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
    if (material && R_MeshEntityFaceBlends(e, material)) {
      blends = true;
      break;
    }
  }

  if (instanced && blends) {
    Com_Debug(DEBUG_RENDERER, "%s: Instanced entity has faces that blend, which are not drawn\n", e->model->media.name);
    blends = false;
  }

  if (blend && !blends) {
    return false;
  }

  if (e->effects & EF_WEAPON) {
    $(pass, setViewport, &(SDL_GPUViewport) {
      .x = 0.f, .y = 0.f,
      .w = (float) view->framebuffer->size.w, .h = (float) view->framebuffer->size.h,
      .min_depth = .9f, .max_depth = 1.f,
    });
  }

  RenderMeshFragmentLocals fragmentLocals = { .dissolve = e->dissolve };
  memcpy(&fragmentLocals.activeDynamicLights, &e->activeDynamicLights, sizeof(fragmentLocals.activeDynamicLights));
  $(pass->commands, pushFragmentUniformData, MESH_UNIFORMS_LOCALS, &fragmentLocals, sizeof(fragmentLocals));

  module.activeDynamicLights = &fragmentLocals.activeDynamicLights;

  $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) {
    .buffer = mesh->elementsBuffer->buffer
  }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

  face = mesh->faces;
  for (int32_t i = 0; i < mesh->numFaces && !blend; i++, face++) {

    const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
    if (!material) {
      continue;
    }

    if (R_MeshEntityFaceBlends(e, material)) {
      continue;
    }

    if (!material->texture || !material->texture->texture) {
      continue;
    }

    if (material->def->surface & SURF_ALPHA_TEST) {
      continue;
    }

    $(pass, bindPipeline, instanced ? module.opaqueInstancedPipeline : e->dissolve ? module.dissolvePipeline : module.opaquePipeline);

    module.material = material;
    module.drawStages = false;
    R_DrawMeshEntityFace(view, e, mesh, face, pass);
  }

  face = mesh->faces;
  for (int32_t i = 0; i < mesh->numFaces && !blend; i++, face++) {

    const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
    if (!material) {
      continue;
    }

    if (R_MeshEntityFaceBlends(e, material)) {
      continue;
    }

    if (!material->texture || !material->texture->texture) {
      continue;
    }

    if (!(material->def->surface & SURF_ALPHA_TEST)) {
      continue;
    }

    $(pass, bindPipeline, instanced ? module.alphaTestInstancedPipeline : module.alphaTestPipeline);

    module.material = material;
    module.drawStages = false;
    R_DrawMeshEntityFace(view, e, mesh, face, pass);
  }

  if (r_drawMaterialStages->integer && !blend && !instanced) {

    face = mesh->faces;
    for (int32_t i = 0; i < mesh->numFaces; i++, face++) {

      const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
      if (!material) {
        continue;
      }

      if (R_MeshEntityFaceBlends(e, material)) {
        continue;
      }

      if (!material->texture || !material->texture->texture) {
        continue;
      }

      module.material = material;
      R_DrawMeshEntityFaceMaterialStages(view, e, mesh, face, pass);
    }
  }

  face = mesh->faces;
  for (int32_t i = 0; i < mesh->numFaces && blend; i++, face++) {

    const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, i);
    if (!material) {
      continue;
    }

    if (!R_MeshEntityFaceBlends(e, material)) {
      continue;
    }

    if (!material->texture || !material->texture->texture) {
      continue;
    }

    // a face that the opaque pipeline would cull from behind is culled from behind as it blends
    if (R_MaterialIsTwoSided(material)) {
      $(pass, bindPipeline, module.blendPipeline);
    } else {
      $(pass, bindPipeline, module.entityBlendPipeline);
    }

    module.material = material;
    module.drawStages = true;

    R_DrawMeshEntityFace(view, e, mesh, face, pass);
  }

  if (e->effects & EF_WEAPON) {
    $(pass, setViewport, &(SDL_GPUViewport) {
      .x = 0.f, .y = 0.f,
      .w = (float) view->framebuffer->size.w, .h = (float) view->framebuffer->size.h,
      .min_depth = 0.f, .max_depth = 1.f,
    });
  }

  if (!blend) {
    renderDiagnostics->meshModels++;

    if (instanced) {
      renderDiagnostics->meshInstances += e->instances->count;
    }
  }

  return blends;
}

/**
 * @brief A mesh entity to draw, and its distance from the view, by which they are sorted.
 */
typedef struct {
  const RenderEntity *entity;
  float distance;
} RenderMeshDraw;

/**
 * @brief Sorts opaque mesh entities nearest first, so that they hide what is behind them before it is shaded, and those of instances last:
 * the grass and leaves, which discard, and which the GPU must shade to learn what they hide.
 */
static int32_t R_DrawMeshEntities_nearest(const void *a, const void *b) {

  const RenderMeshDraw *x = a, *y = b;

  const bool xi = x->entity->instances != NULL, yi = y->entity->instances != NULL;
  if (xi != yi) {
    return xi ? 1 : -1;
  }

  return (x->distance > y->distance) - (x->distance < y->distance);
}

/**
 * @brief Sorts blended mesh entities farthest first.
 */
static int32_t R_DrawMeshEntities_farthest(const void *a, const void *b) {

  const RenderMeshDraw *x = a, *y = b;

  return (x->distance < y->distance) - (x->distance > y->distance);
}

/**
 * @brief Draws mesh entities for the view.
 */
void R_DrawMeshEntities(const RenderView *view, RenderPass *pass) {

  // The player model preview must never bind the current world's voxel/sky
  // data: its view origin has no relation to the loaded map's lighting, so
  // doing so would produce seemingly random lighting on the preview model.
  const RenderBspModel *bsp = view->type == VIEW_PLAYER_MODEL ? NULL : renderModels.world->bsp;
  Framebuffer *framebuffer = view->framebuffer;

  $(pass, setViewport, &(SDL_GPUViewport) {
    .x = 0.f, .y = 0.f,
    .w = (float) framebuffer->size.w, .h = (float) framebuffer->size.h,
    .min_depth = 0.f, .max_depth = 1.f,
  });

  $(pass->commands, pushUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

  $(pass, bindPipeline, module.opaquePipeline);

  $(pass, bindFragmentSamplers, R_SAMPLER_SHADOW_ATLAS_0, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderShadowAtlas.textures[0]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[1]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[2]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[3]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[4]->texture, .sampler = renderShadowAtlas.sampler->sampler },
    { .texture = renderShadowAtlas.textures[5]->texture, .sampler = renderShadowAtlas.sampler->sampler },
  }, 6);

  Texture *caustics = bsp ? bsp->voxels.caustics->texture : module.voxelCausticsFallback;
  Texture *occlusion = bsp ? bsp->voxels.occlusion->texture : module.voxelOcclusionFallback;
  Texture *sky = bsp ? bsp->sky->texture : module.skyFallback;

  if (!bsp && (view->flags & VIEW_FLAG_OPEN_SKY)) {
    sky = module.skyOpenFallback;
    occlusion = module.voxelOpenFallback;
  }

  $(pass, bindFragmentSamplers, R_SAMPLER_VOXEL_CAUSTICS, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = caustics->texture, .sampler = module.clampSampler->sampler },
    { .texture = occlusion->texture, .sampler = module.clampSampler->sampler },
  }, 2);

  $(pass, bindFragmentSamplers, R_SAMPLER_SKY, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = sky->texture, .sampler = module.clampSampler->sampler },
  }, 1);

  $(pass, bindVertexSamplers, MESH_VERTEX_SAMPLER_VOXEL_CAUSTICS, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = caustics->texture, .sampler = module.clampSampler->sampler },
    { .texture = occlusion->texture, .sampler = module.clampSampler->sampler },
    { .texture = sky->texture, .sampler = module.clampSampler->sampler },
  }, 3);

  $(pass, bindFragmentSamplers, R_SAMPLER_STAGE, (SDL_GPUTextureSamplerBinding[]) {
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
    { .texture = renderContext.nullTexture->texture, .sampler = module.repeatSampler->sampler },
  }, 2);

  $(pass, bindFragmentSamplers, MESH_SAMPLER_DIRECTIONAL_SHADOWS, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_DirectionalShadowTexture(view)->texture,
    .sampler = renderShadowAtlas.sampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, MESH_SAMPLER_CLOUD_SHADOWS, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_CloudShadowTexture(),
    .sampler = renderShadowAtlas.cloudSampler->sampler,
  }, 1);

  $(pass, bindFragmentSamplers, MESH_SAMPLER_SSAO, &(SDL_GPUTextureSamplerBinding) {
    .texture = R_SsaoTexture()->texture,
    .sampler = R_SsaoSampler()->sampler,
  }, 1);

  SDL_GPUBuffer *storage[] = {
    renderLights.bspBuffer->buffer,
    renderLights.dynamicBuffer->buffer,
    bsp && bsp->voxels.lightDataBuffer ? bsp->voxels.lightDataBuffer->buffer : renderLights.voxelFallbackBuffer->buffer,
    bsp && bsp->voxels.lightIndicesBuffer ? bsp->voxels.lightIndicesBuffer->buffer : renderLights.voxelFallbackBuffer->buffer,
  };
  $(pass, bindFragmentStorageBuffers, R_STORAGE_BSP_LIGHTS, storage, R_STORAGE_MATERIAL_TOTAL);
  $(pass, bindVertexStorageBuffers, R_STORAGE_BSP_LIGHTS, storage, R_STORAGE_MATERIAL_TOTAL);

  static RenderMeshDraw opaque[MAX_VIEW_ENTITIES], blended[MAX_VIEW_ENTITIES];
  int32_t numOpaque = 0, numBlended = 0;

  const RenderEntity *e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {

    if (!IS_MESH_MODEL(e->model)) {
      continue;
    }

    if (e->effects & EF_NO_DRAW) {
      continue;
    }

    const RenderVisibility visibility = R_CullEntity(view, e);
    renderDiagnostics->entities[visibility]++;

    if (visibility != VISIBILITY_VISIBLE) {
      continue;
    }

    const Vec3 nearest = Box3_IsNull(e->absModelBounds) ? e->origin : Box3_ClampPoint(e->absModelBounds, view->origin);

    opaque[numOpaque++] = (RenderMeshDraw) {
      .entity = e,
      .distance = Vec3_DistanceSquared(nearest, view->origin),
    };
  }

  qsort(opaque, numOpaque, sizeof(RenderMeshDraw), R_DrawMeshEntities_nearest);

  for (int32_t i = 0; i < numOpaque; i++) {

    e = opaque[i].entity;

    if (R_DrawMeshEntity(view, e, pass, false)) {
      blended[numBlended++] = (RenderMeshDraw) {
        .entity = e,
        .distance = Vec3_DistanceSquared(e->origin, view->origin),
      };
    }
  }

  // blended faces are drawn after every mesh's opaque faces, which they must not hide, farthest first
  qsort(blended, numBlended, sizeof(RenderMeshDraw), R_DrawMeshEntities_farthest);

  for (int32_t i = 0; i < numBlended; i++) {
    R_DrawMeshEntity(view, blended[i].entity, pass, true);
  }
}

/**
 * @brief Draws the depth of the mesh entities that the main view draws opaque, into the ambient occlusion's map.
 * @details Entities of instances, which sway and fade by their own shader, and faces that blend or are cut out
 * by their alpha, are left out: they are not in the map, and so take no occlusion, and give none.
 */
void R_DrawMeshEntitiesDepth(const RenderView *view, RenderPass *pass) {

  $(pass, bindPipeline, module.depthPipeline);
  $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_GLOBALS, &renderUniforms.block, sizeof(renderUniforms.block));

  bool weapon = false;

  const RenderEntity *e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {

    if (!IS_MESH_MODEL(e->model) || (e->effects & EF_NO_DRAW) || e->instances) {
      continue;
    }

    const RenderMeshModel *mesh = e->model->mesh;
    if (!mesh->vertexBuffer || R_CullEntity(view, e) != VISIBILITY_VISIBLE) {
      continue;
    }

    if (weapon != ((e->effects & EF_WEAPON) != 0)) {
      weapon = !weapon;
      $(pass, setViewport, &(SDL_GPUViewport) {
        .x = 0.f, .y = 0.f,
        .w = (float) view->framebuffer->size.w, .h = (float) view->framebuffer->size.h,
        .min_depth = weapon ? .9f : 0.f, .max_depth = 1.f,
      });
    }

    const RenderMeshLocals locals = { .model = e->matrix, .lerp = e->lerp };
    const RenderMeshEntityLocals entityLocals = { .locals = locals, .viewModel = R_ModelViewMatrix(view, e->matrix) };
    $(pass->commands, pushVertexUniformData, SLOT_UNIFORMS_LOCALS, &entityLocals, sizeof(entityLocals));

    $(pass, bindIndexBuffer, &(SDL_GPUBufferBinding) { .buffer = mesh->elementsBuffer->buffer }, SDL_GPU_INDEXELEMENTSIZE_32BIT);

    const RenderMeshFace *face = mesh->faces;
    for (int32_t j = 0; j < mesh->numFaces; j++, face++) {

      const RenderMaterial *material = R_MeshEntityFaceMaterial(e, face, j);
      if (!material || R_MeshEntityFaceBlends(e, material)) {
        continue;
      }

      if (!material->texture || !material->texture->texture || (material->def->surface & SURF_ALPHA_TEST)) {
        continue;
      }

      const uint32_t stride = sizeof(RenderMeshVertex);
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

}

/**
 * @brief Initializes the mesh pipelines and samplers.
 */
void R_InitMeshPipeline(void) {

  Shader *vertexShader = $(renderContext.device, loadShader, "shaders/mesh_vs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_samplers = MESH_NUM_VERTEX_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
  });

  Shader *fragmentShader = $(renderContext.device, loadShader, "shaders/mesh_fs", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = MESH_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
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
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
    },
    .num_vertex_buffers = 2,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 1, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, normal) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, tangent) },
      { .location = 3, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, bitangent) },
      { .location = 4, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderMeshVertex, diffusemap) },
      { .location = 5, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 6, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, normal) },
      { .location = 7, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, tangent) },
      { .location = 8, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, bitangent) },
      { .location = 12, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT, .offset = offsetof(RenderMeshVertex, occlusion) },
    },
    .num_vertex_attributes = 10,
  };

  SDL_GPUColorTargetDescription colorTargets[] = {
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

  // the ambient occlusion's map: the same two frames, drawn to depth alone, of one sample
  {
    Shader *depthVertexShader = $(renderContext.device, loadShader, "shaders/depth_pass_vs_mesh", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_VERTEX,
      .num_uniform_buffers = 2,
    });

    Shader *depthFragmentShader = $(renderContext.device, loadShader, "shaders/depth_pass_fs", &(SDL_GPUShaderCreateInfo) {
      .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    });

    SDL_GPUGraphicsPipelineCreateInfo depthInfo = info;
    depthInfo.multisample_state.sample_count = SDL_GPU_SAMPLECOUNT_1;
    depthInfo.vertex_shader = depthVertexShader->shader;
    depthInfo.fragment_shader = depthFragmentShader->shader;
    depthInfo.vertex_input_state.vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 5, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
    };
    depthInfo.vertex_input_state.num_vertex_attributes = 2;
    depthInfo.target_info = (SDL_GPUGraphicsPipelineTargetInfo) {
      .num_color_targets = 0,
      .depth_stencil_format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT,
      .has_depth_stencil_target = true,
    };

    module.depthPipeline = $(renderContext.device, createGraphicsPipeline, &depthInfo);

    release(depthVertexShader);
    release(depthFragmentShader);
  }

  Shader *alphaTestFragmentShader = $(renderContext.device, loadShader, "shaders/mesh_fs_alpha_test", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = MESH_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
  });

  info.fragment_shader = alphaTestFragmentShader->shader;
  module.dissolvePipeline = $(renderContext.device, createGraphicsPipeline, &info);

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_NONE;
  module.alphaTestPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  // an entity of instances reads their origin, angles, scale and color from a third vertex buffer,
  // at the instance rate
  Shader *instancedVertexShader = $(renderContext.device, loadShader, "shaders/mesh_vs_instanced", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_VERTEX,
    .num_samplers = MESH_NUM_VERTEX_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
  });

  Shader *instancedFragmentShader = $(renderContext.device, loadShader, "shaders/mesh_fs_instanced", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = MESH_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
  });

  Shader *instancedAlphaTestFragmentShader = $(renderContext.device, loadShader, "shaders/mesh_fs_alpha_test_instanced", &(SDL_GPUShaderCreateInfo) {
    .stage = SDL_GPU_SHADERSTAGE_FRAGMENT,
    .num_samplers = MESH_NUM_SAMPLERS,
    .num_storage_buffers = R_STORAGE_MATERIAL_TOTAL,
    .num_uniform_buffers = MESH_NUM_UNIFORMS,
  });

  const SDL_GPUVertexInputState vertexInput = info.vertex_input_state;

  info.vertex_shader = instancedVertexShader->shader;

  info.vertex_input_state = (SDL_GPUVertexInputState) {
    .vertex_buffer_descriptions = (SDL_GPUVertexBufferDescription[]) {
      { .slot = 0, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 1, .pitch = sizeof(RenderMeshVertex), .input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX },
      { .slot = 2, .pitch = RENDER_INSTANCE_DATA_SIZE, .input_rate = SDL_GPU_VERTEXINPUTRATE_INSTANCE },
    },
    .num_vertex_buffers = 3,
    .vertex_attributes = (SDL_GPUVertexAttribute[]) {
      { .location = 0, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 1, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, normal) },
      { .location = 2, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, tangent) },
      { .location = 3, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, bitangent) },
      { .location = 4, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT2, .offset = offsetof(RenderMeshVertex, diffusemap) },
      { .location = 5, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, position) },
      { .location = 6, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, normal) },
      { .location = 7, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, tangent) },
      { .location = 8, .buffer_slot = 1, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3, .offset = offsetof(RenderMeshVertex, bitangent) },
      { .location = 9, .buffer_slot = 2, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4, .offset = 0 },
      { .location = 10, .buffer_slot = 2, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4, .offset = 16 },
      { .location = 11, .buffer_slot = 2, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4, .offset = 32 },
      { .location = 12, .buffer_slot = 0, .format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT, .offset = offsetof(RenderMeshVertex, occlusion) },
    },
    .num_vertex_attributes = 13,
  };

  info.fragment_shader = instancedAlphaTestFragmentShader->shader;
  module.alphaTestInstancedPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_BACK;

  info.fragment_shader = instancedFragmentShader->shader;
  module.opaqueInstancedPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(instancedVertexShader);
  release(instancedFragmentShader);
  release(instancedAlphaTestFragmentShader);

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_NONE;
  info.vertex_shader = vertexShader->shader;
  info.vertex_input_state = vertexInput;
  info.fragment_shader = alphaTestFragmentShader->shader;

  // blended faces test the depth of what is behind them, but neither write it nor hide what is
  // drawn after them, and leave the linear depth to the opaque surface behind them
  colorTargets[0].blend_state = GPU_BlendStateAlpha;
  colorTargets[1].blend_state = (SDL_GPUColorTargetBlendState) { .enable_color_write_mask = true, .color_write_mask = 0 };
  info.depth_stencil_state.enable_depth_write = false;

  module.blendPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  info.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_BACK;
  module.entityBlendPipeline = $(renderContext.device, createGraphicsPipeline, &info);

  release(vertexShader);
  release(fragmentShader);
  release(alphaTestFragmentShader);

  module.repeatSampler = $(renderContext.device, createSamplerLinearRepeat);
  module.clampSampler = $(renderContext.device, createSamplerLinearClamp);

  const Uint8 causticsTexel[4] = { 128, 128, 128, 255 };
  module.voxelCausticsFallback = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_3D,
    .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
    .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER,
    .width = 1, .height = 1, .layer_count_or_depth = 1,
    .num_levels = 1,
    .sample_count = SDL_GPU_SAMPLECOUNT_1,
  }, causticsTexel);

  const Uint8 occlusionTexel[2] = { 0, 0 };
  module.voxelOcclusionFallback = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_3D,
    .format = SDL_GPU_TEXTUREFORMAT_R8G8_UNORM,
    .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER,
    .width = 1, .height = 1, .layer_count_or_depth = 1,
    .num_levels = 1,
    .sample_count = SDL_GPU_SAMPLECOUNT_1,
  }, occlusionTexel);

  const Uint8 openTexel[2] = { 0, 255 };
  module.voxelOpenFallback = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_3D,
    .format = SDL_GPU_TEXTUREFORMAT_R8G8_UNORM,
    .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER,
    .width = 1, .height = 1, .layer_count_or_depth = 1,
    .num_levels = 1,
    .sample_count = SDL_GPU_SAMPLECOUNT_1,
  }, openTexel);

  module.skyFallback = $(renderContext.device, createSolidColorTexture, SDL_GPU_TEXTURETYPE_CUBE, 6, 0x00000000);
  module.skyOpenFallback = $(renderContext.device, createSolidColorTexture, SDL_GPU_TEXTURETYPE_CUBE, 6, 0xffd0a078);
}

/**
 * @brief Releases the mesh pipelines and samplers.
 */
void R_ShutdownMeshPipeline(void) {
  module.opaquePipeline = release(module.opaquePipeline);
  module.depthPipeline = release(module.depthPipeline);
  module.dissolvePipeline = release(module.dissolvePipeline);
  module.alphaTestPipeline = release(module.alphaTestPipeline);
  module.blendPipeline = release(module.blendPipeline);
  module.entityBlendPipeline = release(module.entityBlendPipeline);
  module.opaqueInstancedPipeline = release(module.opaqueInstancedPipeline);
  module.alphaTestInstancedPipeline = release(module.alphaTestInstancedPipeline);
  module.repeatSampler = release(module.repeatSampler);
  module.clampSampler = release(module.clampSampler);
  module.voxelCausticsFallback = release(module.voxelCausticsFallback);
  module.voxelOcclusionFallback = release(module.voxelOcclusionFallback);
  module.voxelOpenFallback = release(module.voxelOpenFallback);
  module.skyFallback = release(module.skyFallback);
  module.skyOpenFallback = release(module.skyOpenFallback);

  for (int32_t i = 0; i < module.numStagePipelines; i++) {
    release(module.stagePipelines[i].pipeline);
  }

  module.numStagePipelines = 0;
}

/**
 * @brief Rebuilds the mesh pipelines and samplers.
 */
void R_UpdateMeshPipeline(void) {
  R_ShutdownMeshPipeline();
  R_InitMeshPipeline();
}
