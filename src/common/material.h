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

#include "asset.h"

/**
 * @brief Blend factors for material stage blending. Renderer-agnostic; the
 * renderer maps these to its backend equivalents (e.g. @c SDL_GPUBlendFactor).
 * @remarks @c BLEND_INVALID is deliberately @c 0, matching the zero-initialized
 * (never parsed a `blend` keyword) state of a fresh @c MaterialStage. This lets
 * "ensure appropriate blend function defaults" (@c Material_ParseStage) distinguish
 * "never set" from an explicit, meaningful `BLEND_ZERO` factor -- e.g. a
 * stage that explicitly sets `blend one zero` for opaque overwrite rendering.
 */
typedef enum {
  BLEND_INVALID,
  BLEND_ZERO,
  BLEND_ONE,
  BLEND_SRC_COLOR,
  BLEND_ONE_MINUS_SRC_COLOR,
  BLEND_SRC_ALPHA,
  BLEND_ONE_MINUS_SRC_ALPHA,
  BLEND_DST_COLOR,
} MaterialBlend;

/**
 * @brief Blend function source and destination factors.
 */
typedef struct {
  /**
   * @brief The blend factors (`MaterialBlend`).
   */
  MaterialBlend src, dest;
} MaterialStageBlend;

/**
 * @brief Pulse animation parameters.
 */
typedef struct {
  /**
   * @brief Pulse frequency in Hz.
   */
  float hz;
} MaterialStagePulse;

/**
 * @brief Stretch animation parameters.
 */
typedef struct {
  /**
   * @brief Stretch frequency in Hz.
   */
  float hz;

  /**
   * @brief Stretch amplitude.
   */
  float amplitude;
} MaterialStageStretch;

/**
 * @brief Rotation animation parameters.
 */
typedef struct {
  /**
   * @brief Rotation frequency in Hz.
   */
  float hz;
} MaterialStageRotate;

/**
 * @brief Texture scrolling parameters.
 */
typedef struct {
  /**
   * @brief Scroll speed along S and T axes.
   */
  float s, t;
} MaterialStageScroll;

/**
 * @brief Texture scale parameters.
 */
typedef struct {
  /**
   * @brief Scale factors along S and T axes.
   */
  float s, t;
} MaterialStageScale;

/**
 * @brief Terrain blending parameters.
 */
typedef struct {
  /**
   * @brief World-space Z range for blending.
   */
  float floor, ceil;
} MaterialStageTerrain;

/**
 * @brief Dirtmap effect parameters.
 */
typedef struct {
  /**
   * @brief Dirtmap blend intensity.
   */
  float intensity;
} MaterialStageDirtmap;

/**
 * @brief Warp (liquid) animation parameters.
 */
typedef struct {
  /**
   * @brief Warp frequency in Hz.
   */
  float hz;

  /**
   * @brief Warp amplitude.
   */
  float amplitude;
} MaterialStageWarp;

/**
 * @brief The default amount by which the normalmap moves an envmapped subview, as a fraction of
 * the screen for a normal tilted fully away from the face.
 */
#define STAGE_ENVMAP_AMOUNT .05f

/**
 * @brief Environment map parameters.
 */
typedef struct {
  /**
   * @brief The amount by which the normalmap moves an envmapped subview. A texture ignores it.
   */
  float amount;
} MaterialStageEnvmap;

/**
 * @brief Stage lighting parameters.
 */
typedef struct {
  /**
   * @brief Lighting intensity scalar.
   */
  float intensity;

  /**
   * @brief Lighting mode.
   */
  enum {
    STAGE_LIGHTING_MODE_MATERIAL,
    STAGE_LIGHTING_MODE_FLAT
  } mode;
} MaterialStageLighting;

/**
 * @brief Shell effect parameters.
 */
typedef struct {
  /**
   * @brief Shell expansion radius.
   */
  float radius;
} MaterialStageShell;

/**
 * @brief The default radius of a stage light.
 */
#define STAGE_LIGHT_RADIUS 300.f

/**
 * @brief The default intensity of a stage light.
 */
#define STAGE_LIGHT_INTENSITY 1.f

/**
 * @brief Stage light parameters. A stage with these emits light from the faces that use it.
 */
typedef struct {
  /**
   * @brief The light radius, compiled into the BSP. This is the maximum radius of the light.
   */
  float radius;

  /**
   * @brief The light color, compiled into the BSP. If zero, the color is resolved from the
   * brightest pixels of the stage texture.
   */
  Vec3 color;

  /**
   * @brief The light intensity, read at runtime and modulated by the stage pulse, if any.
   */
  float intensity;
} MaterialStageLight;

/**
 * @brief Frame animation parameters.
 */
typedef struct {
  /**
   * @brief Total number of animation frames.
   */
  int32_t numFrames;

  /**
   * @brief Resolved per-frame asset array.
   */
  Asset *frames;

  /**
   * @brief Playback rate in frames per second.
   */
  float fps;

  /**
   * @brief Optional random time offset in seconds.
   */
  float drift;
} MaterialStageAnimation;

typedef enum {
  TINT_R,
  TINT_G,
  TINT_B,

  TINT_TOTAL
} MaterialStageTintSrc;

/**
 * @brief Stage flags indicate what assets and effects a material or stage may include.
 */
typedef enum {
  STAGE_NONE          = (0),
  STAGE_TEXTURE       = (1 << 0),
  STAGE_BLEND         = (1 << 1),
  STAGE_COLOR         = (1 << 2),

  STAGE_SCROLL_S      = (1 << 3),
  STAGE_SCROLL_T      = (1 << 4),
  STAGE_SCALE_S       = (1 << 5),
  STAGE_SCALE_T       = (1 << 6),
  STAGE_ROTATE        = (1 << 7),
  STAGE_STRETCH       = (1 << 8),
  STAGE_PULSE         = (1 << 9),

  STAGE_ANIMATION     = (1 << 10),
  STAGE_ANIM_LERP     = (1 << 11),

  STAGE_TERRAIN       = (1 << 12),
  STAGE_DIRTMAP       = (1 << 13),
  STAGE_ENVMAP        = (1 << 14),
  STAGE_WARP          = (1 << 15),

  STAGE_LIGHTING      = (1 << 16),
  STAGE_LIGHTING_FLAT = (1 << 17),
  STAGE_EMISSIVE      = (1 << 18),

  STAGE_FLARE         = (1 << 19),
  STAGE_SHELL         = (1 << 20),

  /**
   * @brief A stage that draws the portal its face shows, in place of a texture.
   */
  STAGE_PORTAL        = (1 << 21),

  /**
   * @brief A stage that draws the reflection its face shows, in place of a texture.
   */
  STAGE_REFLECT       = (1 << 22),

  /**
   * @brief A stage that emits light from the faces that use it.
   */
  STAGE_LIGHT         = (1 << 23),

  /**
   * @brief A stage that fades out with distance from the eye.
   */
  STAGE_FADE          = (1 << 24),

  /**
   * @brief An envmapped stage that draws the level's sky, as glass reflects it, in place of a texture.
   */
  STAGE_ENVMAP_SKY    = (1 << 25),

  /**
   * @brief A stage that draws the ground sharper than its picture, close to the eye, from a detail map the painter writes beside it.
   */
  STAGE_DETAIL        = (1 << 26),

  STAGE_DRAW          = (1 << 30),
} MaterialStageFlags;

/**
 * @brief Distance fade parameters.
 */
typedef struct {
  /**
   * @brief The distance, in world units, within which the stage is at full strength.
   */
  float start;

  /**
   * @brief The distance, in world units, beyond which the stage is gone.
   */
  float end;
} MaterialStageFade;

/**
 * @brief A detail stage's detail map and the extent that it covers.
 */
typedef struct {
  /**
   * @brief The detail map: an RGBA8 image of data, over a square of `size` world units centered on the origin.
   */
  Asset map;

  /**
   * @brief The width of the square that the map covers, in world units.
   */
  float size;
} MaterialStageDetail;

/**
 * @brief The stage keywords that draw a subview, rather than an asset of their own.
 */
#define STAGE_MASK_SUBVIEW (STAGE_PORTAL | STAGE_REFLECT)

/**
 * @brief Stages are ordered layers of visual effects rendered on top of their material.
 */
typedef struct MaterialStage {
  /**
   * @brief The stage flags.
   */
  MaterialStageFlags flags;

  /**
   * @brief The stage asset.
   */
  Asset asset;

  /**
   * @brief The stage alpha blend function.
   */
  MaterialStageBlend blend;

  /**
   * @brief The stage color.
   */
  Color color;

  /**
   * @brief The stage pulse parameters.
   */
  MaterialStagePulse pulse;

  /**
   * @brief The stage stretch parameters.
   */
  MaterialStageStretch stretch;

  /**
   * @brief The stage rotate parameters.
   */
  MaterialStageRotate rotate;

  /**
   * @brief The stage scroll parameters.
   */
  MaterialStageScroll scroll;

  /**
   * @brief The stage scale parameters.
   */
  MaterialStageScale scale;

  /**
   * @brief The stage animation parameters.
   */
  MaterialStageAnimation animation;

  /**
   * @brief The stage terrain parameters.
   */
  MaterialStageTerrain terrain;

  /**
   * @brief The stage dirtmap parameters.
   */
  MaterialStageDirtmap dirtmap;

  /**
   * @brief The stage warp parameters.
   */
  MaterialStageWarp warp;

  /**
   * @brief The stage environment map parameters.
   */
  MaterialStageEnvmap envmap;

  /**
   * @brief The stage lighting parameters.
   */
  MaterialStageLighting lighting;

  /**
   * @brief The stage shell parameters.
   */
  MaterialStageShell shell;

  /**
   * @brief The stage emissive intensity [0, 1]. Adds unlit stage color to output.
   */
  float emissive;

  /**
   * @brief The stage light parameters.
   */
  MaterialStageLight light;

  /**
   * @brief The stage distance fade parameters.
   */
  MaterialStageFade fade;

  /**
   * @brief The stage detail map, for a `STAGE_DETAIL` stage.
   */
  MaterialStageDetail detail;

  /**
   * @brief The next stage, or `NULL`.
   */
  struct MaterialStage *next;
} MaterialStage;

#define MAX_FOOTSTEP_SAMPLES 6

/**
 * @brief Materials may optionally reference footstep samples.
 */
typedef struct {
  /**
   * @brief The footstep name, e.g. "metal3".
   */
  char name[MAX_QPATH];

  /**
   * @brief The footstep sample assets.
   */
  Asset samples[MAX_FOOTSTEP_SAMPLES];

  /**
   * @brief The number of footstep sample assets.
   */
  int32_t numSamples;
} MaterialFootsteps;

#define MATERIAL_ROUGHNESS 1.f
#define MATERIAL_HARDNESS 1.f
#define MATERIAL_SPECULARITY 1.f
#define MATERIAL_PARALLAX 1.f
#define MATERIAL_PARALLAX_PLANE 1.f
#define MATERIAL_ALPHA_TEST 0.f

/**
 * @brief Materials define the rendering attributes of textures.
 */
typedef struct Material {
  /**
   * @brief The material file path defining this material, if any.
   */
  char path[MAX_QPATH];

  /**
   * @brief The material name, as it appears in the materials file.
   */
  char name[MAX_QPATH];

  /**
   * @brief The base name of this material without any diffusemap suffix.
   */
  char basename[MAX_QPATH];

  /**
   * @brief The variant, such as a season, `summer`, that the material's textures resolve as where
   * none is asked for, and where the variant asked for has none of its own: a material whose
   * textures are each named for a variant, and none for itself, as a map's ground in each season is,
   * `cappy-ground-summer`. Empty for a material whose textures are named for themselves.
   */
  char variant[MAX_QPATH];

  /**
   * @brief The asset context for this material (e.g. textures, models, players).
   */
  AssetContext context;

  /**
   * @brief The diffusemap asset.
   */
  Asset diffusemap;

  /**
   * @brief The normalmap asset.
   */
  Asset normalmap;

  /**
   * @brief The heightmap asset: a grayscale image whose brightness is the surface's height, which the
   * renderer writes into the normalmap's alpha, where parallax reads it, for a normalmap that has none
   * of its own, such as a JPEG.
   */
  Asset heightmap;

  /**
   * @brief The specularmap asset: the specular color in its rgb, which hardness scales, and the
   * gloss in its alpha, which scales specularity per texel. An opaque map (a JPEG) shines at the
   * material's specularity throughout.
   */
  Asset specularmap;

  /**
   * @brief The tintmap asset.
   */
  Asset tintmap;

  /**
   * @brief Flags for the material.
   */
  MaterialStageFlags stageFlags;

  /**
   * @brief The material stages, if any.
   */
  MaterialStage *stages;

  /**
   * @brief Contents flags applied to brush sides referencing this material.
   */
  int32_t contents;

  /**
   * @brief Surface flags applied to surfaces referencing this material.
   */
  int32_t surface;

  /**
   * @brief The alpha test threshold.
   */
  float alphaTest;

  /**
   * @brief The roughness factor to use for the normalmap.
   */
  float roughness;

  /**
   * @brief The hardness factor to use for the specularmap.
   */
  float hardness;

  /**
   * @brief The specular factor to use for the specularmap: the sharpness of the highlight, the
   * Blinn exponent being `(1 + specularity * gloss)^4`, where gloss is the specularmap's alpha.
   */
  float specularity;

  /**
   * @brief How much of the sky a surface mirrors (a mesh's, the world's and a brush model's, in their base passes), by its specular color and Fresnel's law, as sharp as its
   * gloss: 0, the default, none. A specularmap's alpha says where the surface is metal, and so shines.
   */
  float skyReflection;

  /**
   * @brief The parallax factor for the normalmap heightmap.
   */
  float parallax;

  /**
   * @brief The footsteps to play when the player walks on this material.
   */
  MaterialFootsteps footsteps;

  /**
   * @brief Default tint colors
   */
  Vec4 tintmapDefaults[TINT_TOTAL];

  /**
   * @brief True if this material has been modified and needs to be saved.
   */
  bool dirty;

  /**
   * @brief The height in the heightmap, from 0 to 1, at which the surface itself lies. What is
   * higher rises above the face, and what is lower sinks below it. At 1, every height sinks.
   * @remarks It follows the members that the client game reads, so that they keep their offsets.
   */
  float parallaxPlane;
} Material;

/**
 * @brief Loads the material with the given name in the given asset context.
 * @return The loaded material, or `NULL` on failure.
 */
Material *Material_Load(const char *name, AssetContext context);

/**
 * @brief Frees the material and all its stages.
 */
void Material_Free(Material *material);

/**
 * @brief Resolves all asset paths referenced by the material.
 * @return true if the diffusemap was resolved successfully.
 */
bool Material_Resolve(Material *material);

/**
 * @brief Writes the name of a texture's variant: the variant, after a hyphen, inserted before the
 * suffix that the name ends with, or else appended. `cappy-ground` in `winter` is
 * `cappy-ground-winter`, and its normalmap, `cappy-ground_norm` with the suffix `_norm`, is
 * `cappy-ground-winter_norm`.
 * @param name The texture's name.
 * @param suffix The suffix of the map that the texture is, such as `_norm`, or `NULL` for none.
 * @param variant The variant, such as `winter`.
 */
void Material_VariantName(const char *name, const char *suffix, const char *variant, char *out, size_t len);

/**
 * @brief Resolves the paths of the material's textures in the variant, such as a season, `winter`:
 * each as its variant, `<name>-<variant>`, where that exists, and else as the material's own variant
 * (`variant`), where its textures are each named for one, and else as itself. The diffusemap
 * `<name>` is looked up as `<name>-<variant>`, its normalmap and specularmap as
 * `<name>-<variant>_norm` and `<name>-<variant>_spec`, and a stage's texture as the diffusemap is.
 * A texture has a variant only where it has itself, or its own variant has: a material with no
 * normalmap takes no variant's.
 * @details The names are kept, and only the paths change, so that the material saves as it was
 * written, and may be resolved again in another variant, or in none, which resolves each texture
 * as `Material_Resolve` does. An animation's frames and a flare's sprite are not varied.
 * @param variant The variant, or `NULL` or empty for none.
 * @return The number of the material's textures that resolved in the variant.
 */
int32_t Material_ResolveVariant(Material *material, const char *variant);

/**
 * @brief Applies the implied flags and defaults of a stage after its keywords are set.
 * @remarks The parser calls this at the end of each stage. The editor MUST call it after it
 * changes the flags of a stage.
 */
void Material_FinalizeStage(MaterialStage *stage);

/**
 * @brief Recomputes the aggregate stage flags of the material from its stages.
 */
void Material_ResolveStageFlags(Material *material);

/**
 * @brief Returns the first `STAGE_LIGHT` stage of the material, or `NULL`.
 */
MaterialStage *Material_LightStage(const Material *material);

/**
 * @brief Finalizes the stage after an edit, and resolves its assets and the material stage flags.
 * @remarks The editor MUST call this after it changes the flags or the asset of a stage. It marks
 * the material dirty.
 * @return True if the stage assets were resolved.
 */
bool Material_ResolveStage(Material *material, MaterialStage *stage);

/**
 * @brief Appends a new stage that draws the material diffusemap, and marks the material dirty.
 * @return The new stage.
 */
MaterialStage *Material_AddStage(Material *material);

/**
 * @brief Removes and frees the stage, and marks the material dirty.
 * @remarks Any pointer to the stage, such as a `RenderStage`, is invalid after this. The renderer
 * stages of the material MUST be reloaded.
 */
void Material_RemoveStage(Material *material, MaterialStage *stage);

/**
 * @brief Serializes the material to its file path on disk.
 * @return true on success.
 */
bool Material_Save(const Material *material);

/**
 * @brief Extracts the base name from a material path, stripping any diffusemap suffix.
 */
void Material_Basename(const char *in, char *out, size_t len);

/**
 * @brief Computes the expected .mat file path for the given material name and context.
 */
void Material_Path(const char *name, char *path, size_t len, AssetContext context);
