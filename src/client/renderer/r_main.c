/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006-2011 Quetoo.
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

RenderConfig renderConfig;
RenderUniforms renderUniforms;
RenderDiagnostics *renderDiagnostics;

Cvar *r_alphaTest;
Cvar *r_cull;
Cvar *r_debugGroups;
Cvar *r_depthPass;
Cvar *r_drawBspBlocks;
Cvar *r_drawOcclusionQueries;
Cvar *r_drawBspNormals;
Cvar *r_drawBspVoxels;
Cvar *r_drawEntityBounds;
Cvar *r_drawLightBounds;
Cvar *r_drawMaterialStages;
Cvar *r_foldStages;
Cvar *r_frameStats;
Cvar *r_drawWireframe;
Cvar *r_drawBspLod;
Cvar *r_bspLodDistance;
Cvar *r_drawMeshLod;
Cvar *r_occlude;
Cvar *r_portals;
Cvar *r_reflections;
Cvar *r_subviewQuality;

Cvar *r_ambient;
Cvar *r_ambientOcclusion;
Cvar *r_ssao;
Cvar *r_ssaoRadius;
Cvar *r_ssaoStrength;
Cvar *r_anisotropy;
Cvar *r_antialias;
Cvar *r_bloom;
Cvar *r_bloomIterations;
Cvar *r_bloomThreshold;
Cvar *r_exposure;
Cvar *r_caustics;
Cvar *r_cloudShadows;
Cvar *r_fog;
Cvar *r_fogNear;
Cvar *r_fogFar;
Cvar *r_horizonDistance;
Cvar *r_framebufferScale;
Cvar *r_fullscreen;
Cvar *r_gpuDriver;
Cvar *r_hardness;
Cvar *r_lightingDistance;
Cvar *r_modulate;
Cvar *r_modulateMesh;
Cvar *r_saturation;
Cvar *r_parallax;
Cvar *r_parallaxQuality;
Cvar *r_parallaxShadow;
Cvar *r_parallaxShadowQuality;
Cvar *r_roughness;
Cvar *r_screenshotFormat;
Cvar *r_shadows;
Cvar *r_shadowQuality;
Cvar *r_shadowTileSize;
Cvar *r_shadowDirectionalCascades;
Cvar *r_shadowDirectionalDistance;
Cvar *r_shadowDirectionalKeep;
Cvar *r_shadowDirectionalSize;
Cvar *r_specularity;
Cvar *r_swapInterval;
Cvar *r_textureCompression;
Cvar *r_tonemap;
Cvar *r_windowHeight;
Cvar *r_windowWidth;

/**
 * @brief MSAA sample count for the 3D scene.
 */
SDL_GPUSampleCount renderSceneSamples = SDL_GPU_SAMPLECOUNT_1;

int32_t R_QualityLevel(const Cvar *quality) {
  return clamp(quality->integer, 1, 3);
}

float R_QualityScale(const Cvar *quality) {
  return (float) (1 << (R_QualityLevel(quality) - 1)) * .25f;
}

/**
 * @brief Maps the r_antialias cvar to an SDL_gpu sample count.
 */
SDL_GPUSampleCount R_SampleCount(void) {
  switch (r_antialias->integer) {
    case 2:  return SDL_GPU_SAMPLECOUNT_2;
    case 4:  return SDL_GPU_SAMPLECOUNT_4;
    case 8:  return SDL_GPU_SAMPLECOUNT_8;
    default: return SDL_GPU_SAMPLECOUNT_1;
  }
}

/**
 * @brief The view's matrix: its rotation from its axes alone, and its translation by that rotation of
 * its origin, summed in double.
 * @details `Mat4_LookAt` of the origin and the point a unit ahead of it rounds that point to the
 * floats about the origin, half a millimetre apart 6 km from the world's origin, which turned the
 * view by as much as a quarter of a milliradian, and by a different amount each frame as it turned.
 */
Mat4 R_ViewMatrix(const RenderView *view) {

  Mat4 m = Mat4_LookAt(Vec3_Zero(), view->forward, view->up);

  for (int32_t i = 0; i < 3; i++) {
    m.m[3][i] = (float) -((double) m.m[0][i] * view->origin.x +
                          (double) m.m[1][i] * view->origin.y +
                          (double) m.m[2][i] * view->origin.z);
  }

  return m;
}

/**
 * @brief The matrix that takes a model to the view: the view's matrix and the model's, concatenated,
 * with the translation taken from the model's offset from the view's origin, in double.
 * @details Concatenated in float, as the shaders do, each translation is as large as the origins are
 * far from the world's, and the two all but cancel: what is left, a model's place before the eye,
 * carries the rounding of thousands of metres, a millimetre or so 6 km out, and differently each
 * frame as the two move. A cockpit, a hand's breadth from the eye and flown with it, shook by as much
 * as a pixel. The offset of one float from another is exact in double, and the cockpit holds still.
 */
Mat4 R_ModelViewMatrix(const RenderView *view, const Mat4 model) {

  const Mat4 v = R_ViewMatrix(view);

  Mat4 m = Mat4_Concat(v, model);

  for (int32_t i = 0; i < 3; i++) {
    double t = 0.0;
    for (int32_t j = 0; j < 3; j++) {
      t += (double) v.m[j][i] * ((double) model.m[3][j] - (double) view->origin.xyz[j]);
    }
    m.m[3][i] = (float) t;
  }

  return m;
}

/**
 * @return @p view's clip plane in the space of @p viewMatrix, as a plane whose front is kept.
 * @remarks Derived through the view matrix rather than from the view's own basis vectors, which
 * do not all agree with the axes `Mat4_LookAt` derives for it. The matrix is rigid, so the normal
 * rotates by it and a point on the plane transforms by it.
 */
static Vec4 R_ViewClipPlane(const RenderView *view, const Mat4 viewMatrix) {

  const Vec3 normal = view->clipPlane.xyz;

  const Vec3 n = Vec3_Normalize(Mat4_RotateVector(viewMatrix, normal));
  const Vec3 p = Mat4_Transform(viewMatrix, Vec3_Scale(normal, view->clipPlane.w));

  return Vec3_ToVec4(n, -Vec3_Dot(p, n));
}

/**
 * @brief Skews @p projection so that its near plane becomes @p plane, given in view space.
 * @details Clipping geometrically rather than discarding fragments, which would cost the depth
 * pre-pass its early-out in every view sharing these shaders. Depth precision is skewed in
 * exchange, which no subview reads: it runs no depth pre-pass, and nothing samples the depth copy
 * it writes.
 * @remarks See Lengyel, "Oblique View Frustum Depth Projection and Clipping".
 */
static Mat4 R_ObliqueProjection(Mat4 projection, const Vec4 plane) {

  const Vec4 q = MakeVec4((SignOf(plane.x) + projection.m[2][0]) / projection.m[0][0],
                          (SignOf(plane.y) + projection.m[2][1]) / projection.m[1][1],
                          -1.f,
                          (1.f + projection.m[2][2]) / projection.m[3][2]);

  const float d = plane.x * q.x + plane.y * q.y + plane.z * q.z + plane.w * q.w;
  const Vec4 c = Vec4_Scale(plane, 2.f / d);

  projection.m[0][2] = c.x;
  projection.m[1][2] = c.y;
  projection.m[2][2] = c.z + 1.f;
  projection.m[3][2] = c.w;

  return projection;
}

/**
 * @return The view's horizon, `fog_horizon`: the distances from the eye at which the world begins to
 * fade into the sky behind it, and at which it is lost in it, or zero for none. `r_horizonDistance`
 * may bring it nearer or push it farther, its near distance in proportion, or remove it. A map without
 * one gets none: its sky was not chosen to meet the land.
 */
Vec2 R_ViewHorizon(const RenderView *view) {

  Vec2 horizon = view->fogHorizon;
  if (horizon.y > horizon.x && r_horizonDistance->value >= 0.f) {
    horizon = Vec2_Scale(horizon, r_horizonDistance->value / horizon.y);
  }

  return horizon.y > horizon.x ? horizon : Vec2_Zero();
}

/**
 * @brief Updates the global uniform buffer object with view and projection matrices for the current frame.
 */
void R_UpdateUniforms(const RenderView *view) {

  struct RenderUniformBlock *out = &renderUniforms.block;
  memset(out, 0, sizeof(*out));

  if (view) {
    out->viewport = view->viewport;

    const float aspect = view->viewport.z / (float) view->viewport.w;

    const float nearDistance = view->nearDistance ?: NEAR_DIST;

    // the frustum's extents are at its near plane
    const float ymax = nearDistance * tanf(Radians(view->fov.y));
    const float ymin = -ymax;

    const float xmin = ymin * aspect;
    const float xmax = ymax * aspect;

    const Mat4 clip = MakeMat4((const float[]) {
      1.f, 0.f, 0.f, 0.f,
      0.f, 1.f, 0.f, 0.f,
      0.f, 0.f, .5f, 0.f,
      0.f, 0.f, .5f, 1.f
    });

    // the view's depth is reversed (see DEPTH_FAR); the point lights' shadows keep their own
    const Mat4 reversedClip = MakeMat4((const float[]) {
      1.f, 0.f, 0.f, 0.f,
      0.f, 1.f, 0.f, 0.f,
      0.f, 0.f, -.5f, 0.f,
      0.f, 0.f, .5f, 1.f
    });

    out->view = R_ViewMatrix(view);

    Mat4 projection = Mat4_FromFrustum(xmin, xmax, ymin, ymax, nearDistance, MAX_WORLD_DIST);

    // skewed before the clip matrix, whose depth remap the formula's frustum terms do not survive
    if (!Vec4_Equal(view->clipPlane, Vec4_Zero())) {
      projection = R_ObliqueProjection(projection, R_ViewClipPlane(view, out->view));
    }

    out->projection3D = Mat4_Concat(reversedClip, projection);

    out->skyProjection = Mat4_FromScale3(MakeVec3(-1.f, 1.f, 1.f));
    out->skyProjection = Mat4_ConcatTranslation(out->skyProjection, Vec3_Negate(view->origin));

    out->lightProjection = Mat4_Concat(clip, Mat4_FromFrustum(-1.f, 1.f, -1.f, 1.f, NEAR_DIST, MAX_WORLD_DIST));

    out->depthRange.x = nearDistance;
    out->depthRange.y = MAX_WORLD_DIST;
    out->viewType = view->type;
    out->ticks = view->ticks;
    out->ambient = Vec3_Scale(view->ambient, r_ambient->value);

    // the map's fog, which the cvars may thin, or bring nearer or push farther
    const float fogNear = r_fogNear->value < 0.f ? view->fogNear : r_fogNear->value;
    const float fogFar = r_fogFar->value < 0.f ? view->fogFar : r_fogFar->value;
    const bool distanceFog = view->fogFar > view->fogNear && fogFar > fogNear;
    const bool edgeFog = view->fogEdge > 0.f && renderModels.world;

    const Vec2 horizon = R_ViewHorizon(view);
    const bool horizonFog = horizon.y > horizon.x;

    const bool fog = distanceFog || edgeFog || horizonFog;
    out->fogColor = Vec3_ToVec4(view->fogColor, fog ? Clampf01(r_fog->value) : 0.f);
    out->fogOpacity = view->fogOpacity > 0.f ? Minf(view->fogOpacity, 1.f) : 1.f;

    // a fog with no ceiling lies at every height: its ceiling is beyond any that can be seen
    out->fogCeiling = view->fogCeiling != 0.f ? view->fogCeiling : MAX_WORLD_DIST * 4.f;
    out->fogAbove = Clampf01(view->fogAbove);
    out->fogFalloff = Maxf(view->fogFalloff, 1.f);

    // without distance fog, push its ramp beyond anything that can be seen
    out->fogParams = MakeVec4(distanceFog ? fogNear : MAX_WORLD_DIST * 2.f,
                              distanceFog ? fogFar : MAX_WORLD_DIST * 4.f,
                              distanceFog ? sinf(Radians(view->fogHaze)) : 0.f,
                              edgeFog ? view->fogEdge : 0.f);

    out->fogBounds = edgeFog
      ? MakeVec4(renderModels.world->bounds.mins.x, renderModels.world->bounds.mins.y,
                 renderModels.world->bounds.maxs.x, renderModels.world->bounds.maxs.y)
      : Vec4_Zero();
    out->fogHorizon = horizonFog ? horizon : Vec2_Zero();

    // the sky as the view tints it, untinted unless it is told; and its sun, if it has one
    const Vec3 skyTint = Vec3_Equal(view->skyTint, Vec3_Zero()) ? Vec3_One() : view->skyTint;
    out->skyTint = Vec3_ToVec4(skyTint, Clampf01(view->skyFog));

    const Vec3 sun = Vec3_Equal(view->sunDirection, Vec3_Zero()) ? Vec3_Up() : Vec3_Normalize(view->sunDirection);
    out->sunDirection = Vec3_ToVec4(sun, cosf(Radians(R_SUN_RADIUS)));
    out->sunColor = Vec3_ToVec4(Vec3_Maxf(view->sunColor, Vec3_Zero()), 0.f);
    out->sunGlow = Vec3_ToVec4(Vec3_Maxf(view->sunGlow, Vec3_Zero()), 0.f);

    const Vec3 moon = Vec3_Equal(view->moonDirection, Vec3_Zero()) ? Vec3_Up() : Vec3_Normalize(view->moonDirection);
    out->moonDirection = Vec3_ToVec4(moon, cosf(Radians(R_MOON_RADIUS)));
    out->moonColor = Vec3_ToVec4(Vec3_Maxf(view->moonColor, Vec3_Zero()), Maxf(view->moonHalo, 0.f));

    // the clouds' shadows, if the client game draws any: where the map lies on the plane of their
    // bases, as they have drifted since it was drawn, and the line along which it was drawn
    if (R_CloudShadowStrength(view) > 0.f) {
      const RenderCloudShadows *clouds = &view->cloudShadows;
      const Vec3 dir = Vec3_Normalize(clouds->direction);

      out->cloudShadowMap = MakeVec4(clouds->mins.x + clouds->offset.x,
                                     clouds->mins.y + clouds->offset.y,
                                     1.f / (clouds->maxs.x - clouds->mins.x),
                                     1.f / (clouds->maxs.y - clouds->mins.y));

      out->cloudShadowProjection = MakeVec4(dir.x / dir.z, dir.y / dir.z, clouds->base, 1.f / (clouds->top - clouds->base));
    }
    out->modulate = r_modulate->value;
    out->saturation = r_saturation->value;
    out->caustics = r_caustics->value;
    out->ambientOcclusion = r_ambientOcclusion->value;
    R_SsaoUniforms(view, out);
    out->lightingDistance = r_lightingDistance->value;
    out->editor = editor->integer;
    out->developer = developer->integer;
    out->wireframe = r_drawWireframe->integer;
    out->drawVoxels = view->type == VIEW_PLAYER_MODEL ? 0 : r_drawBspVoxels->integer;
    out->parallaxShadow = r_parallaxShadow->integer;
    out->shadowSamples = (int32_t) (8.f * R_QualityScale(r_shadowQuality));
    out->parallaxSamples = R_QualityScale(r_parallaxQuality);
    out->parallaxShadowSamples = R_QualityScale(r_parallaxShadowQuality);
    out->parallaxRefineSteps = 1 << (R_QualityLevel(r_parallaxQuality) - 1);

    // the player model preview must land all of its lookups on the one voxel of the fallback
    // buffers: clamping to a zero-sized grid would not, since clamp() with a low bound above
    // its high bound is undefined, and a zero-sized box would not either, since voxel_uvw
    // divides by it
    if (view->type == VIEW_PLAYER_MODEL) {
      out->voxels.mins = MakeVec4(0.f, 0.f, 0.f, 0.f);
      out->voxels.maxs = MakeVec4(1.f, 1.f, 1.f, 0.f);
      out->voxels.size = MakeVec4(1.f, 1.f, 1.f, 0.f);
    } else {
      const RenderBspVoxels *voxels = &renderModels.world->bsp->voxels;

      out->voxels.mins = Vec3_ToVec4(voxels->bounds.mins, 0.f);
      out->voxels.maxs = Vec3_ToVec4(voxels->bounds.maxs, 0.f);

      const Vec3 pos = Vec3_Subtract(view->origin, voxels->bounds.mins);
      const Vec3 extents = Box3_Size(voxels->bounds);

      out->voxels.viewCoordinate = Vec3_ToVec4(Vec3_Divide(pos, extents), 0.f);
      out->voxels.size = Vec3_ToVec4(Vec3i_CastVec3(voxels->size), 0.f);
    }
  }
}

/**
 * @brief Whether this frame's present framebuffer has been cleared, or drawn over whole (see `R_ClearPresent`).
 */
static bool presentCleared;

/**
 * @brief Notes that the scene's composite has drawn over the present framebuffer, whole.
 */
void R_PresentComposited(void) {
  presentCleared = true;
}

/**
 * @brief The times that `r_frameStats` collects, in milliseconds.
 */
static struct {
  uint64_t begin;
  int32_t frames, slow;
  double all[3], slowSum[3];
} frameStats;

/**
 * @brief Applies @c r_swapInterval to the device's swapchain present mode.
 */
static void R_UpdateSwapInterval(void) {

  SDL_GPUPresentMode mode;
  switch (r_swapInterval->integer) {
    case -1: mode = SDL_GPU_PRESENTMODE_MAILBOX;   break;
    case  0: mode = SDL_GPU_PRESENTMODE_IMMEDIATE; break;
    default: mode = SDL_GPU_PRESENTMODE_VSYNC;     break;
  }

  if (mode != SDL_GPU_PRESENTMODE_VSYNC && !$(renderContext.device, supportsPresentMode, mode)) {
    Com_Warn("Present mode %d unsupported by this device, falling back to VSYNC\n", mode);
    $(renderContext.device, setSwapchainParameters, SDL_GPU_SWAPCHAINCOMPOSITION_SDR, SDL_GPU_PRESENTMODE_VSYNC);
    return;
  }

  if (!$(renderContext.device, setSwapchainParameters, SDL_GPU_SWAPCHAINCOMPOSITION_SDR, mode)) {
    Com_Warn("Failed to set present mode %d: %s\n", mode, SDL_GetError());
  }
}

/**
 * @return The fill mode the world is rasterized with.
 * @details Fill mode is pipeline state under SDL_GPU, so this is read where a pipeline is built
 * rather than where one is bound, and `r_drawWireframe` rebuilds them all when it changes.
 * @remarks Vulkan gates line fill behind a device feature. SDL falls back to filled where it is
 * missing, so the cvar is quietly ignored on such a device rather than failing to build.
 */
SDL_GPUFillMode R_FillMode(void) {
  return r_drawWireframe->integer ? SDL_GPU_FILLMODE_LINE : SDL_GPU_FILLMODE_FILL;
}

/**
 * @brief Rebuilds every pipeline whose creation info is derived from a
 * pipeline-bound cvar (@c r_antialias, @c r_anisotropy, ...).
 */
static void R_UpdatePipelines(void) {

  R_UpdateBspPipeline();

  R_UpdateMeshPipeline();

  R_UpdateDepthPass();

  R_UpdateDraw3DPipeline();

  R_UpdateSky();

  R_UpdateSpritePipeline();

  R_UpdateDecalPipeline();

  R_UpdatePostPipeline();
}

/**
 * @brief Called at the beginning of each render frame.
 */
void R_BeginFrame(void) {

  if (r_framebufferScale->modified) {
    SDL_PushEvent(&(SDL_Event) {
      .type = SDL_EVENT_WINDOW_PIXEL_SIZE_CHANGED,
    });
    r_framebufferScale->modified = false;
  }

  if (r_antialias->modified) {
    const SDL_GPUSampleCount samples = R_SampleCount();
    if (samples != renderSceneSamples) {
      renderSceneSamples = samples;
      R_UpdatePipelines();
      SDL_PushEvent(&(SDL_Event) {
        .type = SDL_EVENT_WINDOW_PIXEL_SIZE_CHANGED,
      });
    }
    r_antialias->modified = false;
  }

  if (r_drawWireframe->modified) {
    R_UpdatePipelines();
    r_drawWireframe->modified = false;
  }

  if (r_anisotropy->modified) {
    r_anisotropy->value = Clampf(r_anisotropy->value, 0.f, 16.f);
    renderContext.device->maxAnisotropy = r_anisotropy->value;
    R_UpdatePipelines();
    r_anisotropy->modified = false;
  }

  if (r_swapInterval->modified) {
    r_swapInterval->value = Clampf(r_swapInterval->value, -1.f, 1.f);
    R_UpdateSwapInterval();
    r_swapInterval->modified = false;
  }

  $(renderContext.device, beginFrame);

  presentCleared = false;

  frameStats.begin = SDL_GetPerformanceCounter();
}

/**
 * @brief Initializes the view, preparing it for a new frame.
 */
void R_InitView(RenderView *view) {

  view->ticks = (uint32_t) SDL_GetTicks();
  view->numBeams = 0;
  view->numSubviews = 0;
  view->clipPlane = Vec4_Zero();
  view->numEntities = 0;
  view->numLights = 0;
  view->numDirectionalLights = 0;
  view->numSprites = 0;
  view->numSpriteInstances = 0;
  view->numDecals = 0;
  view->nearDistance = 0.f;
  view->cloudShadows = (RenderCloudShadows) { 0 };

  memset(&view->diagnostics, 0, sizeof(view->diagnostics));
}

/**
 * @brief Opens a labelled GPU debug group on @p commands, if `r_debugGroups` is set.
 */
void R_PushDebugGroup(const CommandBuffer *commands, const char *name) {

  if (r_debugGroups->integer) {
    $(commands, pushDebugGroup, name);
  }
}

/**
 * @brief Closes the GPU debug group opened by `R_PushDebugGroup`.
 */
void R_PopDebugGroup(const CommandBuffer *commands) {

  if (r_debugGroups->integer) {
    $(commands, popDebugGroup);
  }
}

/**
 * @brief Renders the depth pre-pass and occlusion queries for the view.
 */
void R_DrawViewDepth(RenderView *view) {

  renderDiagnostics = &view->diagnostics;

  R_UpdateFrustum(view);

  R_UpdateUniforms(view);

  CommandBuffer *commands = $(renderContext.device, acquireCommandBuffer);

  // a sky family's layers, blended for the time of day, before anything samples the sky
  R_BlendSky(view, commands);

  // and the clouds' shadows, if they were drawn anew, before anything is lit
  R_UpdateCloudShadows(view, commands);

  R_PushDebugGroup(commands, "Depth pass");
  R_DrawDepthPass(view, commands);
  R_PopDebugGroup(commands);

  R_PushDebugGroup(commands, "Occlusion queries");
  R_DrawOcclusionQueries(view, commands);
  R_PopDebugGroup(commands);

  if (renderDepthPipeline.fence) {
    $(commands, submit);
  } else {
    renderDepthPipeline.fence = $(commands, submitAndFence);
  }

  release(commands);
}

/**
 * @brief Draws the main view.
 */
void R_DrawMainView(RenderView *view) {

  assert(view);

  renderDiagnostics = &view->diagnostics;

  CommandBuffer *commands = renderContext.device->commands;
  if (!commands) {
    return;
  }

  R_PushDebugGroup(commands, "Scene upload");
  {
    CopyPass *pass = $(commands, beginCopyPass);

    R_UpdateLights(view, pass);

    R_UpdateEntities(view, pass);

    R_UpdateSprites(view, pass);

    R_UpdateDecals(view, pass);

    R_UpdateDraw3D(view, pass);

    pass = release(pass);
  }
  R_PopDebugGroup(commands);

  R_PushDebugGroup(commands, "Shadows");
  R_DrawShadows(view);
  R_PopDebugGroup(commands);

  R_DrawSsao(view);

  Framebuffer *framebuffer = view->framebuffer;

  const SDL_GPUColorTargetInfo color[] = {
    $(framebuffer, colorTargetInfo, 0, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_STORE),
    $(framebuffer, colorTargetInfo, 1, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_STORE),
  };

  const SDL_GPULoadOp depthLoadop = r_depthPass->integer ? SDL_GPU_LOADOP_LOAD : SDL_GPU_LOADOP_CLEAR;
  const SDL_GPUDepthStencilTargetInfo depth = $(framebuffer, depthTargetInfo, depthLoadop, SDL_GPU_STOREOP_DONT_CARE);

  R_PushDebugGroup(commands, "Main view");
  {
    RenderPass *pass = $(commands, beginRenderPass, color, 2, &depth);

    R_DrawEntities(view, pass);

    R_PushDebugGroup(commands, "Sprites");
    R_DrawSprites(view, pass);
    R_PopDebugGroup(commands);

    R_Draw3D(view, pass);

    pass = release(pass);
  }
  R_PopDebugGroup(commands);

  R_EndSsao(view);

  $(framebuffer, swap);
}

/**
 * @brief Draws the player-model preview view.
 */
void R_DrawPlayerModelView(RenderView *view) {

  assert(view);

  renderDiagnostics = &view->diagnostics;

  CommandBuffer *commands = renderContext.device->commands;
  if (!commands) {
    return;
  }

  R_UpdateUniforms(view);

  {
    CopyPass *pass = $(commands, beginCopyPass);

    R_UpdateLights(view, pass);

    R_UpdateEntities(view, pass);

    pass = release(pass);
  }

  R_DrawShadows(view);

  Framebuffer *framebuffer = view->framebuffer;

  const SDL_GPUColorTargetInfo color[] = {
    $(framebuffer, colorTargetInfo, 0, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_STORE),
    $(framebuffer, colorTargetInfo, 1, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_DONT_CARE),
  };
  const SDL_GPUDepthStencilTargetInfo depth =
    $(framebuffer, depthTargetInfo, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_DONT_CARE);

  RenderPass *pass = $(commands, beginRenderPass, color, 2, &depth);

  R_DrawMeshEntities(view, pass);

  pass = release(pass);

  R_DrawPlayerModelPost(view);

  $(framebuffer, swap);
}

/**
 * @brief Clears the framebuffer that the frame is presented from, unless something has covered it already. The scene's composite does,
 * entirely, and what draws over it, the interface, loads it, so that a frame with a scene has no clear pass for the whole screen to store and
 * then overwrite. A frame without one, the menus and the console, clears it before the first thing draws.
 */
void R_ClearPresent(void) {

  CommandBuffer *commands = renderContext.device->commands;
  if (!commands || presentCleared) {
    return;
  }

  const Framebuffer *fb = renderContext.device->framebuffer;
  RenderPass *pass = $(commands, beginRenderPassWithFramebuffer, fb, SDL_GPU_LOADOP_CLEAR, SDL_GPU_STOREOP_STORE);
  pass = release(pass);

  presentCleared = true;
}

/**
 * @brief Called at the end of each render frame.
 */
void R_EndFrame(void) {

  R_ClearPresent();

  if (renderContext.device->commands) {

    if (r_frameStats->integer) {
      const double ms = 1000.0 / SDL_GetPerformanceFrequency();

      // the fence that the swapchain's acquire would wait on, waited on here to tell it from the drawable, which `endFrame` then waits for
      const uint64_t a = SDL_GetPerformanceCounter();
      $(renderContext.device, waitForSwapchain);
      const uint64_t b = SDL_GetPerformanceCounter();
      $(renderContext.device, endFrame);
      const uint64_t c = SDL_GetPerformanceCounter();

      const double encode = (a - frameStats.begin) * ms, fence = (b - a) * ms, present = (c - b) * ms;

      frameStats.frames++;
      frameStats.all[0] += encode, frameStats.all[1] += fence, frameStats.all[2] += present;

      if (encode + fence + present > 9.0) {
        frameStats.slow++;
        frameStats.slowSum[0] += encode, frameStats.slowSum[1] += fence, frameStats.slowSum[2] += present;
      }

      if (frameStats.frames == 600) {
        const double n = frameStats.frames, s = Maxf(frameStats.slow, 1);
        Com_Print("frames %d: %d over 9 ms\n  all:  encode %.2f fence %.2f present %.2f ms\n  slow: encode %.2f fence %.2f present %.2f ms\n",
                  frameStats.frames, frameStats.slow,
                  frameStats.all[0] / n, frameStats.all[1] / n, frameStats.all[2] / n,
                  frameStats.slowSum[0] / s, frameStats.slowSum[1] / s, frameStats.slowSum[2] / s);
        memset(&frameStats, 0, sizeof(frameStats));
      }
    } else {
      $(renderContext.device, endFrame);
    }

    R_ReadVideoFrame();
  }
}

/**
 * @brief Initializes console variables and commands for the renderer.
 */
static void R_InitLocal(void) {

  r_alphaTest = Cvar_Add("r_alphaTest", "1", CVAR_DEVELOPER, "Controls alpha test (developer tool).");
  r_cull = Cvar_Add("r_cull", "1", CVAR_DEVELOPER, "Controls bounded box culling routines (developer tool).");
  r_debugGroups = Cvar_Add("r_debugGroups", "0", CVAR_DEVELOPER, "Labels GPU passes for frame capture and Metal System Trace (developer tool).");
  r_drawBspBlocks = Cvar_Add("r_drawBspBlocks", "0", CVAR_DEVELOPER, "Controls the rendering of BSP block boundaries (developer tool).");
  r_drawOcclusionQueries = Cvar_Add("r_drawOcclusionQueries", "0", CVAR_DEVELOPER, "Controls the rendering of occlusion query bounding boxes (developer tool).");
  r_drawBspNormals = Cvar_Add("r_drawBspNormals", "0", CVAR_DEVELOPER, "Controls the rendering of BSP vertex normals (developer tool).");
  r_drawBspVoxels = Cvar_Add("r_drawBspVoxels", "0", CVAR_DEVELOPER, "Draws a heatmap of the lights affecting each voxel: 1 flat shades, 2 tints the diffuse color (developer tool).");
  r_drawEntityBounds = Cvar_Add("r_drawEntityBounds", "0", CVAR_DEVELOPER, "Controls the rendering of entity bounding boxes (developer tool).");
  r_drawLightBounds = Cvar_Add("r_drawLightBounds", "0", CVAR_DEVELOPER, "Controls the rendering of light source bounding boxes (developer tool).");
  r_frameStats = Cvar_Add("r_frameStats", "0", CVAR_DEVELOPER, "Prints, every 600 frames, where the frames over 9 ms spent their time: encoding, waiting on the swapchain's fence, and presenting (developer tool).");
  r_foldStages = Cvar_Add("r_foldStages", "1", CVAR_DEVELOPER, "Draws the ground's material stages in the fragment of its base pass, where its stages are of kinds that fold (developer tool).");
  r_drawMaterialStages = Cvar_Add("r_drawMaterialStages", "1", CVAR_DEVELOPER, "Controls the rendering of material stage effects (developer tool).");
  r_depthPass = Cvar_Add("r_depthPass", "1", CVAR_DEVELOPER, "Controls the rendering of the depth pass (developer tool).");
  r_drawBspLod = Cvar_Add("r_drawBspLod", "1", CVAR_DEVELOPER, "Controls the drawing of distant land with fewer triangles (developer tool).");
  r_bspLodDistance = Cvar_Add("r_bspLodDistance", "1024", CVAR_ARCHIVE, "Controls the distance, in world units, from which land is drawn with fewer triangles. The next version begins at four times as far.");
  r_drawMeshLod = Cvar_Add("r_drawMeshLod", "1", CVAR_DEVELOPER, "Controls the drawing of distant models with fewer triangles (developer tool).");
  r_occlude = Cvar_Add("r_occlude", "1", CVAR_DEVELOPER, "Controls the rendering of occlusion queries (developer tool).");
  r_drawWireframe = Cvar_Add("r_drawWireframe", "0", CVAR_DEVELOPER, "Draws world geometry as wireframe (developer tool).");
  r_portals = Cvar_Add("r_portals", "1", CVAR_ARCHIVE, "Controls rendering the view through portal surfaces.");
  r_reflections = Cvar_Add("r_reflections", "1", CVAR_ARCHIVE, "Controls rendering reflections in reflective surfaces.");
  r_subviewQuality = Cvar_Add("r_subviewQuality", "3", CVAR_ARCHIVE, "Portal and reflection resolution per axis: 1 = quarter, 2 = third, 3 = half.");

  r_ambient = Cvar_Add("r_ambient", "1", CVAR_ARCHIVE, "Controls the intensity of ambient lighting.");
  r_ssao = Cvar_Add("r_ssao", "1", CVAR_ARCHIVE, "Screen-space ambient occlusion of the ambient light, from the last frame's depth. 0 = disabled.");
  r_ssaoRadius = Cvar_Add("r_ssaoRadius", "0", CVAR_ARCHIVE, "The radius of the screen-space ambient occlusion, in world units. 0 = the game's own.");
  r_ssaoStrength = Cvar_Add("r_ssaoStrength", "1", CVAR_ARCHIVE, "The strength of the screen-space ambient occlusion. 0 = none, 1 = full.");
  r_ambientOcclusion = Cvar_Add("r_ambientOcclusion", "1", CVAR_ARCHIVE, "Controls the intensity of ambient occlusion. 0 = disabled, 1 = full.");
  r_anisotropy = Cvar_Add("r_anisotropy", "16", CVAR_ARCHIVE | CVAR_R_MEDIA, "Controls anisotropic texture filtering.");
  r_antialias = Cvar_Add("r_antialias", "0", CVAR_ARCHIVE, "MSAA sample count (0 = disabled, 2, 4, 8).");
  r_bloom = Cvar_Add("r_bloom", "4", CVAR_ARCHIVE, "Controls the intensity of bloom. 0 disables bloom.");
  r_bloomIterations = Cvar_Add("r_bloomIterations", "8", CVAR_ARCHIVE, "Controls the number of bloom blur iterations. Higher values produce softer, wider bloom.");
  r_bloomThreshold = Cvar_Add("r_bloomThreshold", "1.0", CVAR_ARCHIVE, "Controls the brightness above which bloom is applied, once the scene is exposed: 1 is the display's white.");
  r_exposure = Cvar_Add("r_exposure", "1", CVAR_ARCHIVE, "Controls the exposure of the scene, in stops: 1 doubles its light, and -1 halves it.");
  r_caustics = Cvar_Add("r_caustics", "1", CVAR_ARCHIVE, "Controls the intensity of liquid caustic effects.");
  r_cloudShadows = Cvar_Add("r_cloudShadows", "1", CVAR_ARCHIVE, "Scales the shadows that clouds cast in the sun's and the moon's light, where a game has clouds: 1 for all of them, 0 for none, which spares drawing them.");
  r_fog = Cvar_Add("r_fog", "1", CVAR_ARCHIVE, "Scales the density of the map's fog, from 0 for none to 1 for as the map sets it.");
  r_fogNear = Cvar_Add("r_fogNear", "-1", 0, "Overrides the distance at which the map's fog begins, unless negative.");
  r_fogFar = Cvar_Add("r_fogFar", "-1", 0, "Overrides the distance at which the map's fog hides everything, unless negative.");
  r_horizonDistance = Cvar_Add("r_horizonDistance", "-1", CVAR_ARCHIVE, "Overrides the distance at which a map's horizon, its fog_horizon, hides the land in the sky, unless negative, and moves the distance at which the land begins to fade with it, in proportion. 0 removes the horizon. A map without one has none.");
  r_framebufferScale = Cvar_Add("r_framebufferScale", "1", CVAR_ARCHIVE, "Controls the render scale of 3D elements.");
  r_fullscreen = Cvar_Add("r_fullscreen", "1", CVAR_ARCHIVE | CVAR_R_CONTEXT, "Controls fullscreen mode. 1 = borderless, 2 = exclusive.");
  r_gpuDriver = Cvar_Add("r_gpuDriver", "", CVAR_NO_SET, "Forces the SDL_gpu backend driver: \"vulkan\", \"direct3d12\" or \"metal\". Empty lets SDL choose. Set via +set at the command line.");
  r_hardness = Cvar_Add("r_hardness", "1", CVAR_ARCHIVE, "Controls the hardness of bump-mapping effects.");
  r_lightingDistance = Cvar_Add("r_lightingDistance", "2048", CVAR_ARCHIVE, "Distance threshold for vertex lighting.");
  r_modulate = Cvar_Add("r_modulate", "1", CVAR_ARCHIVE, "Controls the brightness of static lighting.");
  r_modulateMesh = Cvar_Add("r_modulateMesh", "1", CVAR_ARCHIVE, "Controls the brightness of players and items, to increase their visibility.");
  r_saturation = Cvar_Add("r_saturation", "1", CVAR_ARCHIVE, "Controls the color saturation of the rendered scene. 0 = grayscale, 1 = normal, 2 = vivid.");
  r_parallax = Cvar_Add("r_parallax", "1", CVAR_ARCHIVE, "Controls the intensity of parallax effects.");
  r_parallaxQuality = Cvar_Add("r_parallaxQuality", "3", CVAR_ARCHIVE, "Parallax quality: 1 = 16 samples / half relief, 2 = 32 samples / three-quarter relief, 3 = 64 samples / full relief.");
  r_parallaxShadow = Cvar_Add("r_parallaxShadow", "1", CVAR_ARCHIVE, "Enables parallax self-shadows.");
  r_parallaxShadowQuality = Cvar_Add("r_parallaxShadowQuality", "3", CVAR_ARCHIVE, "Parallax self-shadow quality: 1 = 4, 2 = 8, 3 = 16 samples maximum.");
  r_roughness = Cvar_Add("r_roughness", "1", CVAR_ARCHIVE, "Controls the roughness of bump-mapping effects.");
  r_screenshotFormat = Cvar_Add("r_screenshotFormat", "jpg", CVAR_ARCHIVE, "Set your preferred screenshot format. Supports \"jpg\", \"png\", or \"tga\".");
  r_shadows = Cvar_Add("r_shadows", "1", CVAR_ARCHIVE, "Controls shadowmap rendering.");
  r_shadowQuality = Cvar_Add("r_shadowQuality", "3", CVAR_ARCHIVE, "Shadow PCF quality: 1 = 2, 2 = 4, 3 = 8 taps maximum.");
  r_shadowTileSize = Cvar_Add("r_shadowTileSize", "256", CVAR_ARCHIVE | CVAR_R_CONTEXT, "Controls shadow atlas tile resolution (128-512).");
  r_shadowDirectionalCascades = Cvar_Add("r_shadowDirectionalCascades", "4", CVAR_ARCHIVE, "The count of a directional light's shadow cascades, such as the sun's (2-8): squares about the view, each a quarter the size of the next, and the last the whole world, or the part of it that the map's shadow_bounds names. More reach nearer the view, and sharpen its shadows there.");
  r_shadowDirectionalDistance = Cvar_Add("r_shadowDirectionalDistance", "1024", CVAR_ARCHIVE, "The distance from the view, across the light, to which a directional light's shadow cascades about the view reach. Beyond it, one shadow map covers the whole world.");
  r_shadowDirectionalKeep = Cvar_Add("r_shadowDirectionalKeep", "1", CVAR_DEVELOPER, "Controls whether a directional light's two farthest shadow cascades are kept for some frames, not drawn every frame (developer tool).");
  r_shadowDirectionalSize = Cvar_Add("r_shadowDirectionalSize", "4096", CVAR_ARCHIVE | CVAR_R_CONTEXT, "Controls the resolution of each of a directional light's shadow cascades, such as the sun's (1024-8192).");
  r_specularity = Cvar_Add("r_specularity", "1", CVAR_ARCHIVE, "Controls the specularity of bump-mapping effects.");
  r_swapInterval = Cvar_Add("r_swapInterval", "1", CVAR_ARCHIVE, "Controls vertical refresh synchronization. 0 disables, 1 enables, -1 enables mailbox (low latency, no tearing).");
  r_textureCompression = Cvar_Add("r_textureCompression", "1", CVAR_ARCHIVE | CVAR_R_MEDIA, "Compresses material textures to a quarter of their memory, saving each in your user folder the first time it loads. 0 keeps them as they are.");
  r_tonemap = Cvar_Add("r_tonemap", "0", CVAR_ARCHIVE, "Selects the tone mapping operator, which maps the scene's light to the display: 0 none, which clips it; 1 ACES; 2 AgX; 3 Khronos PBR Neutral.");
  r_windowHeight = Cvar_Add("r_windowHeight", "1080", CVAR_ARCHIVE | CVAR_R_CONTEXT, "Controls the window height for windowed mode.");
  r_windowWidth = Cvar_Add("r_windowWidth", "1920", CVAR_ARCHIVE | CVAR_R_CONTEXT, "Controls the window width for windowed mode.");

  Cvar_ClearAll(CVAR_R_MASK);

  Cmd_Add("r_dumpImages", R_DumpImages_f, CMD_RENDERER, "Dump all loaded images to disk (developer tool).");
  Cmd_Add("r_listMedia", R_ListMedia_f, CMD_RENDERER, "List all currently loaded media (developer tool).");
  Cmd_Add("r_saveMaterials", R_SaveMaterials_f, CMD_RENDERER, "Write all of the loaded map materials to disk (developer tool).");
  Cmd_Add("r_saveMeshConfigs", R_SaveMeshConfigs_f, CMD_RENDERER, "Write the world configs of all edited mesh models to disk (developer tool).");
  Cmd_Add("r_screenshot", R_Screenshot_f, CMD_SYSTEM | CMD_RENDERER, "Take a screenshot.");
}

/**
 * @brief Populates the GL config structure by querying the implementation.
 */
static void R_InitConfig(void) {

  memset(&renderConfig, 0, sizeof(renderConfig));

  renderConfig.renderer = SDL_GetGPUDeviceDriver(renderContext.device->device);

  const SDL_PropertiesID properties = SDL_GetGPUDeviceProperties(renderContext.device->device);
  if (properties == 0) {
    Com_Warn("Failed to query GPU device properties: %s\n", SDL_GetError());
  }

  renderConfig.device = SDL_GetStringProperty(properties, SDL_PROP_GPU_DEVICE_NAME_STRING, "unknown");
  renderConfig.vendor = SDL_GetStringProperty(properties, SDL_PROP_GPU_DEVICE_DRIVER_NAME_STRING, "unknown");
  renderConfig.version = SDL_GetStringProperty(properties, SDL_PROP_GPU_DEVICE_DRIVER_VERSION_STRING, "unknown");

  renderConfig.maxTexunits = 16;
  renderConfig.maxTextureSize = 16384;
  renderConfig.max3dTextureSize = 2048;
  renderConfig.maxUniformBlockSize = 65536;

  Com_Print(  "  Renderer:   ^2%s^7\n", renderConfig.renderer);
  Com_Print(  "  Device:     ^2%s^7\n", renderConfig.device);
  Com_Print(  "  Vendor:     ^2%s^7\n", renderConfig.vendor);
  Com_Print(  "  Version:    ^2%s^7\n", renderConfig.version);
}

/**
 * @brief Creates the ObjectivelyGPU render device and initializes the renderer.
 */
void R_Init(void) {

  Com_Print("Video initialization...\n");

  R_InitLocal();

  R_InitContext();

  R_UpdateSwapInterval();
  r_swapInterval->modified = false;

  renderSceneSamples = R_SampleCount();

  R_InitConfig();
  
  R_InitImages();
  
  R_InitMedia();
  
  R_InitLights();
  
  R_InitShadows();
  
  R_InitBspPipeline();
  
  R_InitModels();
  
  R_InitDepthPass();
  
  R_InitOcclusionQueries();
  
  R_InitDraw3D();
  
  R_InitSprites();
  
  R_InitDecals();
  
  R_InitSky();

  R_InitSubviews();

  R_InitPost();
  R_InitSsao();

  const SDL_Rect bounds = renderContext.windowBounds;
  const float density = renderContext.displayMode->pixel_density;

  Com_Print("Video initialized %dx%d (%dx%d)\n", bounds.w, bounds.h,
            (int32_t) (bounds.w * density), (int32_t) (bounds.h * density));
}

/**
 * @brief Shuts down the renderer and frees its resources.
 */
void R_Shutdown(void) {

  Cmd_RemoveAll(CMD_RENDERER);

  R_FlushVideoFrames();

  R_ShutdownDraw3D();
  R_ShutdownSsao();
  R_ShutdownPost();
  R_ShutdownDepthPass();

  R_ShutdownModels();

  R_ShutdownShadows();

  R_ShutdownSky();

  R_ShutdownSubviews();

  R_ShutdownSprites();

  R_ShutdownDecals();

  R_ShutdownInstances();

  R_ShutdownBspPipeline();

  R_ShutdownLights();

  R_ShutdownMedia();

  R_ShutdownOcclusionQueries();

  R_ShutdownContext();

  Mem_FreeTag(MEM_TAG_RENDERER);
}
