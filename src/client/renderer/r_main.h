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

#pragma once

#include "r_types.h"

extern Cvar *r_ambient;
extern Cvar *r_ambientOcclusion;
extern Cvar *r_anisotropy;
extern Cvar *r_antialias;
extern Cvar *r_bloom;
extern Cvar *r_bloomIterations;
extern Cvar *r_bloomThreshold;
extern Cvar *r_exposure;
extern Cvar *r_caustics;
extern Cvar *r_cloudShadows;
extern Cvar *r_fog;
extern Cvar *r_fogNear;
extern Cvar *r_fogFar;
extern Cvar *r_horizonDistance;
extern Cvar *r_framebufferScale;
extern Cvar *r_fullscreen;
extern Cvar *r_gpuDriver;
extern Cvar *r_hardness;
extern Cvar *r_lightingDistance;
extern Cvar *r_modulate;
extern Cvar *r_modulateMesh;
extern Cvar *r_saturation;
extern Cvar *r_parallax;
extern Cvar *r_parallaxQuality;
extern Cvar *r_parallaxShadow;
extern Cvar *r_parallaxShadowQuality;
extern Cvar *r_subviewQuality;
extern Cvar *r_roughness;
extern Cvar *r_screenshotFormat;
extern Cvar *r_shadows;
extern Cvar *r_shadowQuality;
extern Cvar *r_shadowTileSize;
extern Cvar *r_shadowDirectionalCascades;
extern Cvar *r_shadowDirectionalDistance;
extern Cvar *r_shadowDirectionalKeep;
extern Cvar *r_shadowDirectionalSize;
extern Cvar *r_specularity;
extern Cvar *r_swapInterval;
extern Cvar *r_textureCompression;
extern Cvar *r_tonemap;
extern Cvar *r_windowHeight;
extern Cvar *r_windowWidth;

extern SDL_GPUSampleCount renderSceneSamples;
SDL_GPUSampleCount R_SampleCount(void);
SDL_GPUFillMode R_FillMode(void);
int32_t R_QualityLevel(const Cvar *quality);
float R_QualityScale(const Cvar *quality);

void R_Init(void);
void R_Shutdown(void);
void R_BeginFrame(void);
void R_InitView(RenderView *view);
void R_DrawViewDepth(RenderView *view);
void R_DrawMainView(RenderView *view);
void R_DrawPlayerModelView(RenderView *view);
void R_ClearPresent(void);
void R_PresentComposited(void);
void R_EndFrame(void);
Vec2 R_ViewHorizon(const RenderView *view);
void R_UpdateUniforms(const RenderView *view);
Mat4 R_ViewMatrix(const RenderView *view);
Mat4 R_ModelViewMatrix(const RenderView *view, const Mat4 model);

/**
 * @brief Renderer driver information.
 */
typedef struct {
  /**
   * @brief Renderer name.
   */
  const char *renderer;

  /**
   * @brief GPU device name, e.g. `Apple M3 Max`.
   */
  const char *device;

  /**
   * @brief Vendor name.
   */
  const char *vendor;

  /**
   * @brief Driver version string.
   */
  const char *version;

  /**
   * @brief Maximum texture unit count.
   */
  int32_t maxTexunits;

  /**
   * @brief Maximum 2D texture size.
   */
  int32_t maxTextureSize;

  /**
   * @brief Maximum 3D texture size.
   */
  int32_t max3dTextureSize;

  /**
   * @brief Maximum uniform block size.
   */
  int32_t maxUniformBlockSize;
} RenderConfig;

extern RenderConfig renderConfig;

#if defined(__R_LOCAL_H__)

extern RenderDiagnostics *renderDiagnostics;

/**
 * @brief Vec4-aligned voxel uniforms.
 */
typedef struct {
  /**
   * @brief Voxel grid minimum corner.
   */
  Vec4 mins;

  /**
   * @brief Voxel grid maximum corner.
   */
  Vec4 maxs;

  /**
   * @brief View origin in voxel-space coordinates.
   */
  Vec4 viewCoordinate;

  /**
   * @brief Voxel grid dimensions.
   */
  Vec4 size;
} RenderVoxels;

/**
 * @brief Mirrors the GLSL DirectionalLight in uniforms.glsl.
 */
typedef struct {
  /**
   * @brief The direction toward the light.
   */
  Vec4 direction;

  /**
   * @brief The light color (xyz) and intensity (w).
   */
  Vec4 color;

  /**
   * @brief The world size of a shadow map texel in each of its cascades, nearest first, four to a
   * vector.
   */
  Vec4 texels[MAX_DIRECTIONAL_SHADOW_CASCADES / 4];

  /**
   * @brief The count of its shadow cascades, or 0 if it casts no shadows, and the layer of the
   * directional shadow maps that its first is drawn to.
   */
  int32_t cascades;
  int32_t layer;

  /**
   * @brief How much of their shadows the clouds cast in its light, from 0, none, to 1, all, and the
   * share of its last cascade, in from each edge, across which its shadows fade out where that spans
   * only a part of the world, or 0, in the padding that aligns its shadows' transforms.
   */
  float clouds;
  float fade;

  /**
   * @brief The transforms from world space to each cascade's shadow map.
   */
  Mat4 shadows[MAX_DIRECTIONAL_SHADOW_CASCADES];
} RenderDirectionalLightUniform;

_Static_assert(MAX_DIRECTIONAL_SHADOW_CASCADES % 4 == 0, "texels holds four cascades a vector");
_Static_assert(offsetof(RenderDirectionalLightUniform, clouds) == 72 && offsetof(RenderDirectionalLightUniform, fade) == 76 &&
               offsetof(RenderDirectionalLightUniform, shadows) == 80,
               "RenderDirectionalLightUniform must match DirectionalLight in uniforms.glsl");

/**
 * @brief The uniforms block type.
 */
typedef struct {
  /**
   * @brief Vec4-aligned global uniform block.
   */
  struct RenderUniformBlock {

    /**
     * @brief The viewport (x, y, w, h) in device pixels.
     */
    Vec4i viewport;

    /**
     * @brief The 3D projection matrix.
     */
    Mat4 projection3D;

    /**
     * @brief The view matrix.
     */
    Mat4 view;

    /**
     * @brief The projection matrix for environment cubemaps.
     */
    Mat4 skyProjection;

    /**
     * @brief The projection matrix for point light shadow passes.
     */
    Mat4 lightProjection;

    /**
     * @brief The voxel uniforms.
     */
    RenderVoxels voxels;

    /**
     * @brief The fog's color, its alpha 1 when there is fog and 0 when there is none.
     */
    Vec4 fogColor;

    /**
     * @brief The distances at which the fog begins and hides everything, the sine of the
     * elevation to which it hazes the sky, and the distance over which the world's edges fade.
     */
    Vec4 fogParams;

    /**
     * @brief The world's horizontal bounds (mins.xy, maxs.xy), which the edge fog fades toward.
     */
    Vec4 fogBounds;

    /**
     * @brief The depth range (near, far) in world units.
     */
    Vec2 depthRange;

    /**
     * @brief The view type, e.g. `VIEW_MAIN`.
     */
    int32_t viewType;

    /**
     * @brief The renderer time in milliseconds.
     */
    int32_t ticks;

    /**
     * @brief The ambient modulation, per channel.
     */
    Vec3 ambient;

    /**
     * @brief The light modulation scalar.
     */
    float modulate;

    /**
     * @brief The saturation scalar.
     */
    float saturation;

    /**
     * @brief The caustics intensity scalar.
     */
    float caustics;

    /**
     * @brief Ambient occlusion scalar.
     */
    float ambientOcclusion;

    /**
     * @brief Vertex-lighting distance threshold.
     */
    float lightingDistance;

    /**
     * @brief Maximum adaptive PCF tap count.
     */
    int32_t shadowSamples;

    /**
     * @brief Non-zero when parallax self-shadows are enabled.
     */
    int32_t parallaxShadow;

    /**
     * @brief Parallax raymarch sampling density and maximum scalars.
     */
    float parallaxSamples;
    float parallaxShadowSamples;

    /**
     * @brief Parallax binary-refinement step count.
     */
    int32_t parallaxRefineSteps;

    /**
     * @brief Non-zero when the in-game editor is active.
     */
    int32_t editor;

    /**
     * @brief Non-zero when developer mode is enabled.
     */
    int32_t developer;

    /**
     * @brief Non-zero when world geometry is drawn as wireframe, in white, with no sampling.
     */
    int32_t wireframe;

    /**
     * @brief The voxel light heatmap mode: 0 is off, 1 flat shades, and 2 tints the diffuse color.
     */
    int32_t drawVoxels;

    /**
     * @brief The count of directional lights.
     */
    int32_t numDirectionalLights;

    /**
     * @brief The distances from the eye at which the world begins to fade into the sky toward the
     * horizon, and at which it is lost in it, or 0 for no horizon. It sits with the fog in spirit,
     * but here in the padding that std140 leaves to align the directional lights to 16 bytes, so
     * that no other uniform moves.
     */
    Vec2 fogHorizon;

    /**
     * @brief The directional lights.
     */
    RenderDirectionalLightUniform directionalLights[MAX_DIRECTIONAL_LIGHTS];

    /**
     * @brief The tint by which the sky's color is multiplied (xyz), and the share of the sky that
     * the fog veils (w).
     */
    Vec4 skyTint;

    /**
     * @brief The direction toward the sun (xyz), and the cosine of the angular radius of its disc
     * (w).
     */
    Vec4 sunDirection;

    /**
     * @brief The color of the sun's disc (xyz), zero for none.
     */
    Vec4 sunColor;

    /**
     * @brief The color of the glow about the sun (xyz), zero for none.
     */
    Vec4 sunGlow;

    /**
     * @brief The share of what lies at and beyond the fog's far distance that the distance fog
     * hides, from 0 to 1; the height beneath which the fog lies whole, the share of it that lies at
     * every height, and the height over which it thins by e above its ceiling.
     */
    float fogOpacity;
    float fogCeiling;
    float fogAbove;
    float fogFalloff;

    /**
     * @brief The direction toward the moon (xyz), and the cosine of the angular radius of its disc
     * (w).
     */
    Vec4 moonDirection;

    /**
     * @brief The color of the moon's lit disc (xyz), zero for none, and the brightness of its halo (w).
     */
    Vec4 moonColor;

    /**
     * @brief The map of the clouds' shadows: where its texels begin on the plane of the clouds'
     * bases, as they have drifted since it was drawn (xy), and the reciprocal of its extents (zw).
     */
    Vec4 cloudShadowMap;

    /**
     * @brief How far across the plane of the clouds' bases a point is carried toward the light for
     * each unit that it rises to it (xy), the height of the plane (z), and the reciprocal of the
     * clouds' depth, from their bases to their tops (w).
     */
    Vec4 cloudShadowProjection;

    /**
     * @brief The previous frame's view and projection, in one: where a point of the world was on
     * the screen that the ambient occlusion map was made from.
     */
    Mat4 prevViewProjection;

    /**
     * @brief The ambient occlusion: its strength, or 0 where the shaders are to leave it out (the
     * cvar is off, the view is not the main one, or no previous frame has a map to give) (x), and the
     * distance beyond which it has faded out (y).
     */
    Vec4 ssao;
  } block;

} RenderUniforms;

/**
 * @brief Per-frame global uniforms.
 */
extern RenderUniforms renderUniforms;
extern Cvar *r_alphaTest;
extern Cvar *r_ssao;
extern Cvar *r_ssaoRadius;
extern Cvar *r_ssaoStrength;
extern Cvar *r_cull;
extern Cvar *r_debugGroups;
extern Cvar *r_depthPass;
extern Cvar *r_drawBspBlocks;
extern Cvar *r_drawOcclusionQueries;
extern Cvar *r_drawBspNormals;
extern Cvar *r_drawBspVoxels;
extern Cvar *r_drawEntityBounds;
extern Cvar *r_drawLightBounds;
extern Cvar *r_drawMaterialStages;
extern Cvar *r_foldStages;
extern Cvar *r_frameStats;
extern Cvar *r_drawWireframe;
extern Cvar *r_drawBspLod;
extern Cvar *r_bspLodDistance;
extern Cvar *r_drawMeshLod;
extern Cvar *r_occlude;
extern Cvar *r_portals;
extern Cvar *r_reflections;

void R_PushDebugGroup(const CommandBuffer *commands, const char *name);
void R_PopDebugGroup(const CommandBuffer *commands);

#endif
