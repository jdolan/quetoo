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

#include <stdalign.h>

#include <SDL3/SDL_video.h>

#include <ObjectivelyGPU.h>

#include "common/atlas.h"
#include "common/file_formats.h"
#include "collision/cm_bsp.h"

/**
 * @brief A view's depth is reversed: 1 at its near plane and 0 at its far plane, to which its
 * depth attachment, and the copy of it that soft particles sample, are cleared; of two fragments,
 * the nearer is the greater. A float's precision is finest near 0, so this spends it across the
 * distance, where standard depth pressed everything beyond the near plane against 1: from a
 * cockpit, its near plane a few centimetres from the eye, a kilometre away resolved to a metre.
 */
#define DEPTH_FAR 0.f
#define DEPTH_TEST SDL_GPU_COMPAREOP_GREATER_OR_EQUAL

/**
 * @brief The format of a view's color, which every pipeline that draws a view declares, through
 * `R_ViewColorTarget`: half floats, for its light is HDR until the tone map. A sprite that darkens or
 * lights the view is blended into it by the dozen, as smoke and exhaust are, and moves it only by what
 * the format can hold. In R11G11B10_UFLOAT, with 6 bits of mantissa and 5 in blue, each such sprite
 * moved it by a step at least, however faint: a healthy engine's exhaust drew as dark as a damaged
 * one's smoke, and olive.
 * @remarks Its alpha is never written, and stays at the 1 that a view is cleared to, as it was when
 * the format had none. The menus draw a model's preview, a view, by its alpha: an opaque pass writes
 * its texture's alpha, and an additive one adds to it, so the menu would show through the model, or
 * the model glare over it.
 */
#define R_VIEW_COLOR_FORMAT SDL_GPU_TEXTUREFORMAT_R16G16B16A16_FLOAT

/**
 * @brief The angular radius, in degrees, of the sun's disc in the sky: twice the real sun's, which
 * a screen's pixels would draw too small to find.
 */
#define R_SUN_RADIUS .55f

/**
 * @brief The angular radius, in degrees, of the moon's disc in the sky: some five times the real moon's,
 * as a game draws it, so that its phase and its seas are seen at a wide field of view, where the
 * real moon's would be a dot of a dozen pixels.
 */
#define R_MOON_RADIUS 1.2f

/**
 * @brief The layers of a sky family: its sky at three times of day, `sky/<family>_day`,
 * `sky/<family>_golden` and `sky/<family>_night`, between which the view blends its sky as the sun
 * rises and sets. The golden hour's serves both dawn and dusk.
 */
typedef enum {
  SKY_LAYER_DAY,
  SKY_LAYER_GOLDEN,
  SKY_LAYER_NIGHT,
  SKY_LAYERS
} RenderSkyLayer;

/**
 * @brief How a view blends a sky family's layers: the weight of each, which are made to sum to 1, and
 * the yaw, in degrees, by which each is turned about the zenith, so that the side of a sky that its
 * sun lit, which faces +x as it is painted, faces the sun. Where every weight is zero, the day's is
 * seen alone, unturned.
 */
typedef struct {
  float weights[SKY_LAYERS];
  float yaws[SKY_LAYERS];
} RenderSkyBlend;

/**
 * @brief The shadows of a layer of cloud, which a client game draws into a map over the plane of the
 * clouds' bases, along the light of the view's directional light that casts shadows from that
 * direction, the sun's or the moon's: each texel the share of that light that passes the clouds along the line through it toward
 * the light. The world finds its texel by carrying itself along the same line to the plane, and is
 * lit by as much of the light as passes, all of it above the clouds' tops. The clouds drift, and the
 * map with them: the client game draws it anew from time to time, and between, says how far they
 * have drifted since. Where there are no texels, as unless a client game draws them, there are no
 * clouds, and their shadows cost the world nothing.
 */
typedef struct {
  /**
   * @brief The map: `size` × `size` texels, from 0, no light, to 255, all of it, row by row from the
   * south, `mins.y`, each from the west, `mins.x`; or `NULL` for none. The client game holds them,
   * and leaves them be through the frame that it gives them to the view in.
   */
  const uint8_t *texels;
  int32_t size;

  /**
   * @brief A number that the client game changes each time that it draws the texels anew, so that
   * the renderer takes them only then.
   */
  uint32_t revision;

  /**
   * @brief The extents of the map on the plane, in world units, as it was drawn.
   */
  Vec2 mins, maxs;

  /**
   * @brief The heights of the plane of the clouds' bases, which the map lies in, and of their tops,
   * between which a point within them is shadowed as much less as it is the higher.
   */
  float base, top;

  /**
   * @brief The direction toward the light that the map was drawn along, a unit vector above the
   * horizon.
   */
  Vec3 direction;

  /**
   * @brief How far the clouds have drifted since the map was drawn, across the plane.
   */
  Vec2 offset;

  /**
   * @brief How much of their shadows the clouds cast, from 0, none, to 1, all.
   */
  float strength;
} RenderCloudShadows;

/**
 * @brief Media types.
 */
typedef enum {
  R_MEDIA_GENERIC,
  R_MEDIA_IMAGE,
  R_MEDIA_ATLAS,
  R_MEDIA_ATLAS_IMAGE,
  R_MEDIA_ANIMATION,
  R_MEDIA_MODEL,
  R_MEDIA_MATERIAL,
  R_MEDIA_INSTANCES,
  R_MEDIA_TOTAL
} RenderMediaType;

/**
 * @brief Images, atlases, models, materials, etc. are all managed as media.
 */
typedef struct RenderMedia {

  /**
   * @brief The media name.
   */
  char name[MAX_QPATH];

  /**
   * @brief The media type.
   */
  RenderMediaType type;

  /**
   * @brief The media on which this media depends.
   */
  List *dependencies;

  /**
   * @brief The media registration callback.
   */
  void (*Register)(struct RenderMedia *self);

  /**
   * @brief The media retain callback, to avoid being freed.
   */
  bool (*Retain)(struct RenderMedia *self);

  /**
   * @brief The free callback, to release any system resources.
   */
  void (*Free)(struct RenderMedia *self);

  /**
   * @brief The media seed, to determine if this media is current.
   */
  int32_t seed;
} RenderMedia;

/**
 * @brief Model types.
 */
typedef enum {
  MODEL_INVALID,
  MODEL_BSP,
  MODEL_BSP_INLINE,
  MODEL_MESH
} RenderModelType;

/**
 * @brief Image types.
 */
typedef enum {
  IMG_PROGRAM = 1,
  IMG_PIC,
  IMG_SPRITE,
  IMG_ATLAS,
  IMG_MATERIAL,
  IMG_CUBEMAP,
  IMG_VOXELS,

  /**
   * @brief Data that is read as it is written: no mipmaps, and no colors in it. A detail map.
   */
  IMG_DATA,

  /**
   * @brief A layer of a sky family: a cubemap, as `IMG_CUBEMAP`, which only the blend of its family
   * samples, texel for texel, and so has no mipmaps.
   */
  IMG_SKY_LAYER,
} RenderImageType;

/**
 * @brief Images are referenced by materials, models, entities, particles, etc.
 */
typedef struct {
  /**
   * @brief The media.
   */
  RenderMedia media;

  /**
   * @brief The image type.
   */
  RenderImageType type;

  /**
   * @brief The image width, height and depth (or layers, faces, etc..).
   */
  int32_t width, height, depth;

  /**
   * @brief The GPU texture (ObjectivelyGPU). Owns the sampled texture.
   */
  Texture *texture;
} RenderImage;

/**
 * @brief An image atlas.
 */
typedef struct {
  /**
   * @brief The media.
   */
  RenderMedia media;

  /**
   * @brief The atlas.
   */
  Atlas *atlas;

  /**
   * @brief The compiled image atlas containing all nodes.
   */
  RenderImage *image;

  /**
   * @brief True if this at atlas should be recompiled.
   */
  bool dirty;
} RenderAtlas;

/**
 * @brief An atlas image, castable to `RenderImage` and `RenderMedia`.
 */
typedef struct {
  /**
   * @brief The image.
   */
  RenderImage image;

  /**
   * @brief The atlas node that created this atlas image.
   */
  AtlasNode *node;

  /**
   * @brief The texture coordinates of this atlas image within the atlas.
   */
  Vec4 texcoords;
} RenderAtlasImage;

/**
 * @brief An animation, castable to `RenderMedia`.
 */
typedef struct {
  /**
   * @brief The media.
   */
  RenderMedia media;

  /**
   * @brief The number of frames in this animation.
   */
  int32_t numFrames;

  /**
   * @brief The frames in this animation.
   */
  const RenderImage **frames;
} RenderAnimation;

/**
 * @brief Material stages.
 */
typedef struct RenderStage {

  /**
   * @brief The material stage definition.
   */
  const MaterialStage *def;

  /**
   * @brief The stage flags, which are the stage definition's plus what the renderer resolves.
   * @details A `portal` or `reflect` stage on a surface that shows no such subview loses that
   *   flag here, so that it draws nothing rather than sampling a layer that is not its own.
   */
  int32_t flags;

  /**
   * @brief Stages with a render pass will reference an image, atlas image, material, animation, etc.
   */
  RenderMedia *media;

  /**
   * @brief A detail stage's detail map, an `IMG_DATA` image.
   */
  RenderMedia *detail;

  /**
   * @brief The next stage in the material.
   */
  struct RenderStage *next;
} RenderStage;

/**
 * @brief Materials define texture, animation and lighting properties for BSP and mesh models.
 */
typedef struct {
  /**
   * @brief Materials are media.
   */
  RenderMedia media;

  /**
   * @brief The material definition.
   */
  Material *def;

  /**
   * @brief The layered texture containing the diffusemap, normalmap and specularmap.
   */
  RenderImage *texture;

  /**
   * @brief Animated stage definitions.
   */
  RenderStage *stages;

  /**
   * @brief The time when this material was last animated.
   */
  uint32_t ticks;

  /**
   * @brief The diffusemap color.
   */
  Color color;

  /**
   * @brief The variant its textures were resolved in, or empty for none. A material kept for a
   * load pass in another resolves them again in that one.
   */
  char variant[MAX_QPATH];
} RenderMaterial;

/**
 * @brief Decals are projected textures that conform to BSP geometry.
 */
typedef struct {
  /**
   * @brief The decal origin.
   */
  Vec3 origin;

  /**
   * @brief The decal radius.
   */
  float radius;

  /**
   * @brief The decal color.
   */
  Color color;

  /**
   * @brief The decal atlas image.
   */
  RenderAtlasImage *image;

  /**
   * @brief The decal creation time in ticks.
   */
  uint32_t time;

  /**
   * @brief The decal lifetime in ticks.
   */
  uint32_t lifetime;

  /**
   * @brief The decal rotation angle in radians.
   */
  float rotation;
} RenderDecal;

#define MAX_DECALS 0x800

/**
 * @brief Whether a box, entity or query can be seen from a view, and if not, why.
 * @details `VISIBILITY_VISIBLE` is zero, so that a visibility read as a boolean is true when the
 *   item is hidden, as the culling functions that return one were before it existed.
 */
typedef enum {
  /**
   * @brief Inside the view's frustum, and not occluded.
   */
  VISIBILITY_VISIBLE,

  /**
   * @brief Outside the view's frustum.
   */
  VISIBILITY_CULLED,

  /**
   * @brief Inside the view's frustum, but occluded by other geometry.
   */
  VISIBILITY_OCCLUDED,

  VISIBILITY_TOTAL
} RenderVisibility;

/**
 * @brief Hardware occlusion queries.
 */
typedef struct {
  /**
   * @brief The query bounds used for CPU-side culling.
   */
  Box3 bounds;

  /**
   * @brief The first instance index in the shared per-instance box buffer.
   */
  int32_t firstBox;

  /**
   * @brief The count of instanced boxes drawn for this query.
   */
  int32_t numBoxes;

  /**
   * @brief True if the query produced visible fragments.
   */
  bool result;

  /**
   * @brief True if the query's bounds were outside the view's frustum this frame, which also
   * clears `result`.
   */
  bool culled;

  /**
   * @brief True if the query's boxes were not drawn when it was last drawn: its bounds were outside
   *   the view's frustum, or it has no boxes.
   * @details Its downloaded result says nothing about occlusion, and is read as visible.
   */
  bool drawnCulled;
} RenderOcclusionQuery;

/**
 * @brief BSP plane structure.
 */
typedef struct {
  /**
   * @brief The collision plane.
   * @remarks A copy, not a pointer into the collision model: that model is freed and reloaded
   * each time a level loads, while the world is retained when the same map is loaded again.
   */
  CollisionPlane collision;
} RenderBspPlane;

/**
 * @brief BSP brush side structure.
 */
typedef struct {
  /**
   * @brief The plane.
   */
  const RenderBspPlane *plane;

  /**
   * @brief The material.
   */
  const RenderMaterial *material;

  /**
   * @brief The texture axis for S and T, in xyz + offset notation.
   */
  Vec4 axis[2];

  /**
   * @brief The brush contents.
   */
  int32_t contents;

  /**
   * @brief The surface flags.
   */
  int32_t surface;

  /**
   * @brief The surface value, for lights or Phong grouping.
   */
  int32_t value;
} RenderBspBrushSide;

/**
 * @brief BSP patch structure, resolved from `BspPatch`.
 */
typedef struct {
  /**
   * @brief The material.
   */
  const RenderMaterial *material;

  /**
   * @brief The brush contents.
   */
  int32_t contents;

  /**
   * @brief The surface flags.
   */
  int32_t surface;
} RenderBspPatch;

/**
 * @brief A BSP vertex, as the file has it.
 */
typedef BspVertex RenderBspVertex;

/**
 * @brief BSP faces, which may reside on the front or back of their node.
 */
typedef struct {
  /**
   * @brief The brush side which generated this face, or `NULL` for patch faces.
   */
  RenderBspBrushSide *brushSide;

  /**
   * @brief The plane on which this face resides (to disambiguate `node`).
   */
  RenderBspPlane *plane;

  /**
   * @brief The patch which generated this face, or `NULL` for brush faces.
   */
  RenderBspPatch *patch;

  /**
   * @brief The node containing this face.
   */
  struct RenderBspNode *node;

  /**
   * @brief The block containing this face.
   */
  struct RenderBspBlock *block;

  /**
   * @brief The AABB of this face.
   */
  Box3 bounds;

  /**
   * @brief The vertexes.
   */
  RenderBspVertex *vertexes;

  /**
   * @brief The count of vertexes.
   */
  int32_t numVertexes;

  /**
   * @brief The elements.
   */
  void *elements;

  /**
   * @brief The count of elements.
   */
  int32_t numElements;
} RenderBspFace;

/**
 * @brief BSP draw elements for one material within an inline model.
 */
typedef struct {
  /**
   * @brief The material.
   */
  RenderMaterial *material;

  /**
   * @brief The surface flags.
   */
  int32_t surface;

  /**
   * @brief The AABB of the elements.
   */
  Box3 bounds;

  /**
   * @brief An offset pointer (in bytes) into the BSP elements array.
   */
  void *elements;

  /**
   * @brief The count of elements.
   */
  int32_t numElements;

  /**
   * @brief Texture coordinate origin for stage transforms (scale, stretch, rotate).
   */
  Vec2 stOrigin;

  /**
   * @brief True if the material's textures are sampled clamped, not repeated: every texture
   * coordinate of the elements lies within the texture, as on a ground that one texture spans,
   * whose edges would otherwise take on the colour of the opposite edges.
   */
  bool clamp;

  /**
   * @brief The subview these elements show, or `NULL` if they show none.
   */
  struct RenderSubview *subview;
} RenderBspDrawElements;

/**
 * @brief BSP nodes comprise the tree representation of the world.
 */
typedef struct RenderBspNode {

  /**
   * @brief The contents mask; one of `CONTENTS_NODE` or `CONTENTS_BLOCK` for nodes.
   */
  int32_t contents;

  /**
   * @brief The AABB.
   */
  Box3 bounds;

  /**
   * @brief The parent node.
   */
  struct RenderBspNode *parent;

  /**
   * @brief The inline model. Each inline model contains its own sub-tree.
   */
  struct RenderBspInlineModel *model;

  /**
   * @brief The plane that created this node.
   */
  RenderBspPlane *plane;

  /**
   * @brief The child nodes, which may be leaves.
   */
  struct RenderBspNode *children[2];

  /**
   * @brief The AABB of visible faces within this node.
   */
  Box3 visibleBounds;

  /**
   * @brief The faces within this node.
   */
  RenderBspFace *faces;

  /**
   * @brief The count of faces.
   */
  int32_t numFaces;
} RenderBspNode;

/**
 * @brief BSP leafs terminate BSP tree branches.
 * @remarks Leafs can be cast to `RenderBspNode`.
 */
typedef struct {
  /**
   * @brief The contents mask. Valid for leafs, always `CONTENTS_NODE` for nodes.
   */
  int32_t contents;

  /**
   * @brief The AABB.
   */
  Box3 bounds;

  /**
   * @brief The parent node.
   */
  struct RenderBspNode *parent;

  /**
   * @brief The inline model. Each inline model contains its own sub-tree.
   */
  struct RenderBspInlineModel *model;
} RenderBspLeaf;

/**
 * @brief The maximum number of decals that can be attached to a single BSP block.
 */
#define MAX_BSP_BLOCK_DECALS 0x1000

/**
 * @brief The maximum number of dynamic lights per scene.
 * @remarks MUST be a multiple of 128, which the shaders' `uvec4` bitmask assumes, and
 * MUST leave `MAX_LIGHTS` within the shadow atlas, which holds
 * `SHADOW_ATLAS_LIGHTS_PER_ROW` squared tiles.
 */
#define MAX_DYNAMIC_LIGHTS 512
typedef struct {
  uint32_t mask[MAX_DYNAMIC_LIGHTS / 32];
} RenderActiveDynamicLights;

/**
 * @brief The width of the lighting LOD blend zone beyond r_lightingDistance.
 * @remarks Must match LIGHTING_LOD_BLEND_DIST in shaders/light.glsl.
 */
#define LIGHTING_LOD_BLEND_DIST 128.f

/**
 * @brief Decals are aggregated at the BSP block level.
 */
typedef struct {
  /**
   * @brief The decal atlas, cast to `RenderImage` for texture binding.
   */
  RenderImage *image;

  /**
   * @brief The triangles of the decals attached to the containing block.
   */
  Vector *triangles;

  /**
   * @brief The decal vertex buffer, and its capacity in vertices.
   */
  Buffer *vertexBuffer;
  int32_t vertexBufferCapacity;

  /**
   * @brief True if the containing block's decals require uploading.
   */
  bool dirty;

} RenderBspBlockDecals;

/**
 * @brief BSP blocks are large, axial-aligned, gridded nodes used to aggregate rendering operations.
 */
typedef struct RenderBspBlock {

  /**
   * @brief The `CONTENTS_BLOCK` node defining this block.
   */
  RenderBspNode *node;

  /**
   * @brief The draw elements within this block.
   */
  RenderBspDrawElements *drawElements;

  /**
   * @brief The count of draw elements.
   */
  int32_t numDrawElements;

  /**
   * @brief The visible bounds of this block, used for occlusion query and culling.
   */
  Box3 visibleBounds;

  /**
   * @brief The occlusion query for this block.
   */
  RenderOcclusionQuery *query;

  /**
   * @brief The bitwise OR of all draw element surface flags for this block.
   */
  int32_t surface;

  /**
   * @brief The decals for this block.
   */
  RenderBspBlockDecals decals;

  /**
   * @brief The cached dynamic light bitmask for this block.
   */
  RenderActiveDynamicLights activeDynamicLights;

} RenderBspBlock;

/**
 * @brief A BSP inline model.
 */
typedef struct RenderBspInlineModel {

  /**
   * @brief The backing entity definition for this inline model.
   */
  Entity *entity;

  /**
   * @brief The head node of this inline model.
   */
  RenderBspNode *headNode;

  /**
   * @brief For frustum culling.
   */
  Box3 visibleBounds;

  /**
   * @brief The faces of this inline model.
   */
  RenderBspFace *faces;

  /**
   * @brief The count of faces.
   */
  int32_t numFaces;

  /**
   * @brief The depth pass draw elements of this inline model.
   * @details Entry 0 lumps all opaque faces into a single draw elements, with a sentinel
   * material of NULL. Each subsequent entry is a unique alpha-tested material.
   */
  RenderBspDrawElements *depthPassElements;

  /**
   * @brief The count of depth pass draw elements.
   */
  int32_t numDepthPassElements;

  /**
   * @brief The draw elements of this inline model.
   */
  RenderBspDrawElements *drawElements;

  /**
   * @brief The count of draw elements.
   */
  int32_t numDrawElements;

  /**
   * @brief The blocks of this inline model.
   */
  RenderBspBlock *blocks;

  /**
   * @brief The count of blocks.
   */
  int32_t numBlocks;

} RenderBspInlineModel;

/**
 * @brief Subview types.
 */
typedef enum {
  SUBVIEW_PORTAL,
  SUBVIEW_REFLECTION,
} RenderSubviewType;

/**
 * @brief A face that shows a second view of the world, drawn into a layer of one array texture
 * and sampled in screen space by the face itself.
 * @details A `SURF_PORTAL` face carries a portal, resolved by the compiler into
 *   `BSP_LUMP_PORTALS`; see `BspPortal`. The members from `entry` through `matrix` are the
 *   portal's alone. Everything else describes the face and the view it was given, and is the
 *   same whatever placed that view's camera.
 */
typedef struct RenderSubview {

  /**
   * @brief What placed this subview's camera.
   */
  RenderSubviewType type;

  /**
   * @brief The inline model whose faces show this subview.
   */
  struct RenderModel *model;

  /**
   * @brief The center of the face, in the model's space.
   */
  Vec3 origin;

  /**
   * @brief The bounds of the face, in the model's space.
   */
  Box3 bounds;

  /**
   * @brief The face's outward normal, in the model's space.
   * @details Every draw element of a subview is a fragment of one brush side, so they are all
   *   coplanar and this one normal describes the whole face. For a portal it is the negation of
   *   the baked `entry` forward, which points the way travel through the portal runs rather than
   *   the way the face is seen from.
   */
  Vec3 normal;

  /**
   * @brief The portal face's frame, in the model's space.
   * @details The compiler offsets a brush entity's geometry by its origin brush, so a face's
   *   frame is baked in the space of the model that draws it, not in the world. A mover carries
   *   its portal faces with it, so the frame reaches the world only through the model matrix of
   *   the entity drawing it that frame.
   */
  Mat4 entry;

  /**
   * @brief The frame of the entity this portal views the world from, in world space.
   * @details The exit is a point entity, which the compiler resolves once and which nothing
   *   moves, so unlike `entry` this is already where it belongs.
   */
  Mat4 exit;

  /**
   * @brief The center of the face this frame, in world space.
   */
  Vec3 absOrigin;

  /**
   * @brief The bounds of the face this frame, in world space, for culling.
   */
  Box3 absBounds;

  /**
   * @brief The face's plane this frame, in world space, for culling.
   */
  CollisionPlane absPlane;

  /**
   * @brief Carries a point or direction from the portal face's frame into the frame of the
   * entity it views the world from.
   * @details Composed each frame from `entry`, `exit` and the model matrix of the entity drawing
   *   the face, so a portal on a mover tracks it. Transforming the camera by this places the view
   *   that the face shows, which is what gives a portal parallax rather than the flatness of a
   *   fixed camera.
   */
  Mat4 matrix;

  /**
   * @brief The occlusion query fitted to this subview's face, or `NULL` for a subview on a moving
   * inline model, whose face the static query boxes cannot follow.
   */
  RenderOcclusionQuery *query;

  /**
   * @brief The view this subview is drawn with, from the renderer's pool, or `NULL` if this
   * subview was not added to a view this frame.
   */
  struct RenderView *view;

  /**
   * @brief The layer of the subview texture this subview was drawn into this frame, or `-1`.
   * @details Cleared for every subview each frame, so one that was not added, or was added
   *   but culled, leaves its face on its own material rather than sampling a stale layer.
   */
  int32_t layer;

} RenderSubview;

/**
 * @brief A BSP light source, including shadow, style, and entity data.
 */
typedef struct {
  /**
   * @brief The entity that defines this light.
   */
  Entity *entity;

  /**
   * @brief The light origin.
   */
  Vec3 origin;

  /**
   * @brief The light color.
   */
  Vec3 color;

  /**
   * @brief The light radius.
   */
  float radius;

  /**
   * @brief The light intensity.
   */
  float intensity;

  /**
   * @brief The light bounds (sphere).
   */
  Box3 bounds;

  /**
   * @brief The occlusion query for this light.
   */
  RenderOcclusionQuery *query;

  /**
   * @brief The draw elements of this light's shadow geometry, into `bsp->drawElements`.
   * @details One draw elements is emitted for all opaque faces lumped together, plus one per
   * unique alpha-test material visible to the light, so alpha-tested faces (foliage, fences,
   * grates) cast pixel-correct shadows.
   */
  RenderBspDrawElements *drawElements;

  /**
   * @brief The count of draw elements.
   */
  int32_t numDrawElements;

  /**
   * @brief The style string, a-z (26 levels), animated at 10Hz.
   */
  char style[MAX_BSP_ENTITY_VALUE];

  /**
   * @brief Phase offset (0-1 fraction of style cycle) to desynchronize instances with the same style.
   */
  float drift;

  /**
   * @brief The target entity for dynamic lights attached to inline model entities, or `NULL`.
   */
  Entity *targetEntity;

  /**
   * @brief The material that emits this light, or `NULL` for a light entity.
   * @details The intensity of a material light is read from the `STAGE_LIGHT` stage of this
   * material on each frame, so that edits to the material take effect without a recompile.
   */
  RenderMaterial *material;
} RenderBspLight;

/**
 * @brief The BSP voxel grid, including light index data for clustered forward lighting.
 */
typedef struct {
  /**
   * @brief The grid dimensions in voxels.
   */
  Vec3i size;

  /**
   * @brief The total number of voxels.
   */
  int32_t numVoxels;

  /**
   * @brief The voxel bounds in world space.
   */
  Box3 bounds;

  /**
   * @brief The voxel caustics 3D texture (`RGB8`): caustics direction+strength.
   */
  RenderImage *caustics;

  /**
   * @brief The voxel occlusion 3D texture (`RG8`): spatial occlusion (r) and sky exposure (g).
   */
  RenderImage *occlusion;

  /**
   * @brief Media placeholder for the per-voxel light data (see `lightDataBuffer`).
   */
  RenderImage *lightData;

  /**
   * @brief The storage buffer of per-voxel light ranges.
   */
  Buffer *lightDataBuffer;

  /**
   * @brief Voxel light index texture to sample the index buffer (`R32I`).
   */
  RenderImage *lightIndices;

  /**
   * @brief The storage buffer backing the light index vector (`R32I`).
   */
  Buffer *lightIndicesBuffer;

  /**
   * @brief The length of `lightIndicesBuffer`.
   */
  int32_t numLightIndices;

} RenderBspVoxels;

/**
 * @brief The renderer representation of the BSP model.
 */
typedef struct {
  /**
   * @brief The backing collision BSP model.
   */
  const CollisionBsp *collision;

  /**
   * @brief The count of planes.
   */
  int32_t numPlanes;

  /**
   * @brief The planes array.
   */
  RenderBspPlane *planes;

  /**
   * @brief The count of materials.
   */
  int32_t numMaterials;

  /**
   * @brief The materials array.
   */
  RenderMaterial **materials;

  /**
   * @brief The count of brush sides.
   */
  int32_t numBrushSides;

  /**
   * @brief The brush sides array.
   */
  RenderBspBrushSide *brushSides;

  /**
   * @brief The count of patches.
   */
  int32_t numPatches;

  /**
   * @brief The patches array.
   */
  RenderBspPatch *patches;

  /**
   * @brief The count of vertexes.
   */
  int32_t numVertexes;

  /**
   * @brief The vertexes array.
   */
  RenderBspVertex *vertexes;

  /**
   * @brief The count of elements.
   */
  int32_t numElements;

  /**
   * @brief The elements array.
   */
  uint32_t *elements;

  /**
   * @brief The count of faces.
   */
  int32_t numFaces;

  /**
   * @brief The faces array.
   */
  RenderBspFace *faces;

  /**
   * @brief The count of draw elements.
   */
  int32_t numDrawElements;

  /**
   * @brief The draw elements array.
   */
  RenderBspDrawElements *drawElements;

  /**
   * @brief The count of nodes.
   */
  int32_t numNodes;

  /**
   * @brief The nodes array.
   */
  RenderBspNode *nodes;

  /**
   * @brief The count of leafs.
   */
  int32_t numLeafs;

  /**
   * @brief The leafs array.
   */
  RenderBspLeaf *leafs;

  /**
   * @brief The count of blocks.
   */
  int32_t numBlocks;

  /**
   * @brief The blocks array.
   */
  RenderBspBlock *blocks;

  /**
   * @brief The count of inline models.
   */
  int32_t numInlineModels;

  /**
   * @brief The inline models array.
   */
  RenderBspInlineModel *inlineModels;

  /**
   * @brief The count of lights.
   */
  int32_t numLights;

  /**
   * @brief The lights array.
   */
  RenderBspLight *lights;

  /**
   * @brief The count of portals.
   */
  int32_t numPortals;

  /**
   * @brief The portals array.
   */
  RenderSubview *portals;

  /**
   * @brief The count of reflections.
   */
  int32_t numReflections;

  /**
   * @brief The reflections array, one per reflective plane of each inline model.
   */
  RenderSubview *reflections;

  /**
   * @brief The voxel data.
   */
  RenderBspVoxels voxels;

  /**
   * @brief The vertex array (VAO) name.
   */
  uint32_t vertexArray;

  /**
   * @brief The vertex buffer.
   */
  Buffer *vertexBuffer;

  /**
   * @brief The elements (index) buffer.
   */
  Buffer *elementsBuffer;
  struct {

    /**
     * @brief The depth pass vertex array (VAO) name.
     */
    uint32_t vertexArray;

  /**
   * @brief The depth pass vertex array.
   */
  } depthPass;

  /**
   * @brief The first inline BSP model, aka worldspawn.
   */
  struct RenderModel *worldspawn;

  /**
   * @brief The sky cubemap texture (RGB8), which every shader that looks up the sky samples: the
   * map's `sky`, or, where that names a family, the blend of its layers that the view last asked for.
   */
  RenderImage *sky;

  /**
   * @brief The layers of the sky family that the map's `sky` names, each `NULL` that the family lacks;
   * or none, where it names one cubemap, which is the sky as it is.
   */
  RenderImage *skyLayers[SKY_LAYERS];

  /**
   * @brief The worldspawn's `sky`, from which `sky` and `skyLayers` were resolved, or empty for none.
   * A scenario may name another for the same map, whose model is kept from level to level.
   */
  char skyName[MAX_QPATH];

  /**
   * @brief The blend of the layers that `sky` holds, and whether it holds any yet.
   */
  RenderSkyBlend skyBlend;
  bool skyBlended;

  /**
   * @brief The worldspawn's `shadow_bounds`, the part of the world that the sun's farthest shadow
   * cascade spans, from the lowest to the highest of the world's land, or null where it spans the
   * whole world.
   */
  Box3 shadowBounds;

} RenderBspModel;

/**
 * @brief The mesh vertex type.
 */
typedef struct {
  /**
   * @brief The vertex position.
   */
  Vec3 position;

  /**
   * @brief The vertex normal.
   */
  Vec3 normal;

  /**
   * @brief The vertex tangent, for per-pixel lighting.
   */
  Vec3 tangent;

  /**
   * @brief The vertex bitangent, for per-pixel lighting.
   */
  Vec3 bitangent;

  /**
   * @brief The diffusemap texture coordinate.
   */
  Vec2 diffusemap;

  /**
   * @brief The share of the ambient light that the model itself keeps from the vertex, as it was baked:
   * 0 in the open, as every vertex of a model with no bake is, to 1 where none reaches.
   */
  float occlusion;
} RenderMeshVertex;

/**
 * @brief The mesh frame type.
 */
typedef struct {
  /**
   * @brief The frame bounds.
   */
  Box3 bounds;

  /**
   * @brief The frame translation offset.
   */
  Vec3 translate;
} RenderMeshFrame;

/**
 * @brief A mesh attachment tag.
 */
typedef struct {
  /**
   * @brief The tag name.
   */
  char name[MAX_QPATH];

  /**
   * @brief The tag matrix.
   */
  Mat4 matrix;
} RenderMeshTag;

/**
 * @brief A mesh face.
 */
typedef struct {
  /**
   * @brief The face name. This is used to resolve the material.
   */
  char name[MAX_QPATH];

  /**
   * @brief The material.
   */
  RenderMaterial *material;

  /**
   * @brief The vertexes.
   */
  RenderMeshVertex *vertexes;

  /**
   * @brief The count of vertexes.
   */
  int32_t numVertexes;

  /**
   * @brief The elements.
   */
  uint32_t *elements;

  /**
   * @brief The count of elements.
   */
  int32_t numElements;

  /**
   * @brief The base vertex in the shared mesh VAO.
   */
  int32_t baseVertex;

  /**
   * @brief The elements pointer in the shared mesh VAO.
   */
  void *indices;

  /**
   * @brief True if the face is seen only from inside the model, as a cockpit's instruments are,
   * by the `internal` block of its `model.cfg`: it is drawn only for an `EF_SELF` entity.
   */
  bool internal;
} RenderMeshFace;

/**
 * @brief Max mesh model faces (matches MD3_MAX_SURFACES, the larger of the
 * two format-specific per-model face/surface limits, so that fixed-size
 * per-face skins arrays are never overrun by a legitimately oversized MD3).
 */
#define MAX_MESH_FACES MD3_MAX_SURFACES

/**
 * @brief The mesh animation type.
 */
typedef struct {
  /**
   * @brief The index of the first frame.
   */
  int32_t firstFrame;

  /**
   * @brief The total number of frames.
   */
  int32_t numFrames;

  /**
   * @brief The number of frames that loop.
   */
  int32_t loopedFrames;

  /**
   * @brief The animation playback rate in frames per second.
   */
  int32_t hz;
} RenderMeshAnimation;

/**
 * @brief Provides load-time normalization of mesh models.
 */
typedef struct {
  /**
   * @brief The translation component.
   */
  Vec3 translate;

  /**
   * @brief The rotation component (Euler angles).
   */
  Vec3 rotate;

  /**
   * @brief The scale component.
   */
  float scale;

  /**
   * @brief The muzzle position in model space.
   */
  Vec3 muzzle;

  /**
   * @brief The normalization transform matrix.
   */
  Mat4 transform;

  /**
   * @brief True if the editor changed this config, and it should be saved.
   */
  bool dirty;
} RenderMeshConfig;

/**
 * @brief Mesh model flags, parsed from `animation.cfg`.
 */
typedef enum {
  /**
   * @brief The legs do not rotate independently of the movement direction; they always
   * follow the torso's yaw. Set by the `fixedlegs` directive.
   */
  MESH_MODEL_FIXED_LEGS = (1 << 0),

  /**
   * @brief The torso does not pitch independently of the view angle. Set by the
   * `fixedtorso` directive.
   */
  MESH_MODEL_FIXED_TORSO = (1 << 1)
} RenderMeshModelFlags;

/**
 * @brief The most distant versions that a model has.
 */
#define R_MAX_MESH_LODS 4

/**
 * @brief A distant version of a mesh model, and the distance, in world units, beyond which it is drawn in
 * place of the one before it, at the reference field of view: a narrower one counts as nearer. The two
 * cross-fade over the last eighth of it.
 */
typedef struct {
  struct RenderModel *model;
  float distance;

  /**
   * @brief For each face of the version, the index of the face of the model that has its material, whose skin an entity
   * that wears one gives it, or -1 for a material that the model lacks, which the face keeps. Linked to the model's mesh.
   */
  int32_t *faces;
} RenderMeshLod;

/**
 * @brief The mesh model type.
 */
typedef struct {
  /**
   * @brief The mesh model flags (see `RenderMeshModelFlags`).
   */
  uint32_t flags;

  /**
   * @brief The model's `sounds` directive from `animation.cfg`.
   */
  char sounds[MAX_QPATH];

  /**
   * @brief The vertex array.
   */
  RenderMeshVertex *vertexes;

  /**
   * @brief The count of vertexes.
   */
  int32_t numVertexes;

  /**
   * @brief The elements array.
   */
  uint32_t *elements;

  /**
   * @brief The count of elements.
   */
  int32_t numElements;

  /**
   * @brief The animation frames.
   */
  RenderMeshFrame *frames;

  /**
   * @brief The count of frames.
   */
  int32_t numFrames;

  /**
   * @brief The model tags.
   */
  RenderMeshTag *tags;

  /**
   * @brief The count of tags.
   */
  int32_t numTags;

  /**
   * @brief The model faces.
   */
  RenderMeshFace *faces;

  /**
   * @brief The count of faces.
   */
  int32_t numFaces;

  /**
   * @brief The animations.
   */
  RenderMeshAnimation *animations;

  /**
   * @brief The count of animations.
   */
  int32_t numAnimations;

  /**
   * @brief The base vertex in the shared mesh VAO.
   */
  int32_t baseVertex;

  /**
   * @brief The indices pointer in the shared mesh VAO.
   */
  void *indices;

  /**
   * @brief The transform and normalization configurations.
   */
  struct {
    /**
     * @brief The world-space normalization configuration.
     */
    RenderMeshConfig world;

    /**
     * @brief The view-space normalization configuration.
     */
    RenderMeshConfig view;

    /**
     * @brief The link-space normalization configuration.
     */
    RenderMeshConfig link;

  /**
   * @brief The mesh normalization configurations.
   */
  } config;

  /**
   * @brief The point of view of whoever drives the model, such as an aircraft's pilot, in the
   * model's own space, from the `eye` block of its `model.cfg`; or zero if it has none.
   */
  Vec3 eye;

  /**
   * @brief The model's distant versions, nearest first, which `R_AddEntity` draws in its place beyond
   * each one's distance, and the count of them. Each is a mesh of one frame, as the model has no tags,
   * and the model's own media registration keeps them. Set by the `lod` blocks of the model's
   * `model.cfg`.
   */
  RenderMeshLod lods[R_MAX_MESH_LODS];
  int32_t numLods;

  /**
   * @brief The GPU vertex buffer holding all frames of all faces.
   */
  Buffer *vertexBuffer;

  /**
   * @brief The GPU elements (index) buffer.
   */
  Buffer *elementsBuffer;
} RenderMeshModel;

/**
 * @brief Models represent a subset of the BSP or a mesh.
 */
typedef struct RenderModel {

  /**
   * @brief The media.
   */
  RenderMedia media;

  /**
   * @brief The model type.
   */
  RenderModelType type;
  union {

    /**
     * @brief The BSP model data.
     */
    RenderBspModel *bsp;

    /**
     * @brief The inline BSP model data.
     */
    RenderBspInlineModel *bspInline;

    /**
     * @brief The mesh model data.
     */
    RenderMeshModel *mesh;
  };

  /**
   * @brief The model bounds.
   */
  Box3 bounds;

  /**
   * @brief The model bounding radius.
   */
  float radius;
} RenderModel;

#define IS_BSP_MODEL(m) (m && m->type == MODEL_BSP)
#define IS_BSP_INLINE_MODEL(m) (m && m->type == MODEL_BSP_INLINE)
#define IS_MESH_MODEL(m) (m && m->type == MODEL_MESH)
#define IS_WORLDSPAWN(m) (IS_BSP_MODEL(renderModels.world) && IS_BSP_INLINE_MODEL(m) && renderModels.world->bsp->worldspawn == m)

/**
 * @brief The model format type.
 */
typedef struct {
  /**
   * @brief The file extension.
   */
  const char *extension;

  /**
   * @brief The model type.
   */
  RenderModelType type;

  /**
   * @brief The load function.
   * @return True if the model loaded, false if it is unusable, in which case it is discarded.
   */
  bool (*Load)(RenderModel *mod, void *buffer);

  /**
   * @brief The media registration callback.
   */
  void (*Register)(RenderMedia *self);

  /**
   * @brief The media free callback.
   */
  void (*Free)(RenderMedia *self);
} RenderModelFormat;

/**
 * @brief The models type.
 */
typedef struct {
  /**
   * @brief The currently loaded BSP model, if any.
   */
  RenderModel *world;

} RenderModels;

/**
 * @brief The models instance.
 */
extern RenderModels renderModels;

/**
 * @brief The distance, in units, within which a `SPRITE_BLEND` sprite writes the depth where it is
 * all but opaque. What one beyond it would hide is too small to see, and its depth costs as much.
 */
#define R_SPRITE_BLEND_DEPTH_DISTANCE 4096.f

/**
 * @brief Sprite rendering flags.
 */
enum {
  SPRITE_BEAM_REPEAT = 1 << 0,
  SPRITE_AXIAL       = 1 << 1,

  /**
   * @brief The sprite multiplies the scene by its color where its texture covers it, rather than
   * adding its color to it, so that it can be dark, as smoke is.
   * @details White leaves the scene as it is, and black blackens it. A color above 1 is clamped,
   * so the sprite can only darken. Fade one out toward white, not toward black. Multiplication,
   * like addition, needs no sorting. Darkening sprites are drawn before the others, so that smoke
   * does not smother the fire or the glow it rises from.
   */
  SPRITE_DARKEN      = 1 << 2,

  /**
   * @brief The sprite covers the scene by its texture's alpha and its `opacity`, as a cloud does,
   * rather than adding its color to it.
   * @details Covering sprites are drawn first of all, sorted from the farthest to the nearest, and
   * where one is all but opaque it writes the depth, so that the sprites drawn after it, and behind
   * it, are hidden, as smoke and fire within a cloud are. Each is a billboard of its texture, and
   * its color is the texture's times its own, unlit unless its `lighting` says otherwise. Its
   * texture's color is taken as premultiplied by its alpha, as an atlas holds its images: load one
   * into an atlas, whose one texture also draws sprites of many images together, sorted as they are.
   */
  SPRITE_BLEND       = 1 << 3,

  /**
   * @brief The sprite lies on a surface, as a ring that rain splashes on the ground does, and is not
   * softened against the depth behind it, which would fade it into the surface that it lies on.
   */
  SPRITE_SURFACE     = 1 << 4,

  SPRITE_CGAME       = 1 << 16
};

typedef uint32_t RenderSpriteFlags;

/**
 * @brief Sprite billboard axis constraints.
 */
typedef enum {
  SPRITE_AXIS_ALL = 0,
  SPRITE_AXIS_X   = 1,
  SPRITE_AXIS_Y   = 2,
  SPRITE_AXIS_Z   = 4
} RenderSpriteBillboardAxis;

/**
 * @brief Sprites are billboarded alpha blended quads, optionally animated.
 */
typedef struct {
  /**
   * @brief The sprite origin.
   */
  Vec3 origin;

  /**
   * @brief The sprite size; if set, this is used for both width & height, otherwise width/height are used.
   */
  float size;

  /**
   * @brief The sprite width.
   */
  float width;

  /**
   * @brief The sprite width.
   */
  float height;

  /**
   * @brief The sprite media (an `RenderAnimation`, `RenderImage`, etc).
   */
  RenderMedia *media;

  /**
   * @brief The sprite's rotation, for non-beam sprites.
   */
  float rotation;

  /**
   * @brief The sprite color. Components above 1 are permitted, and reach the
   * HDR scene target unscaled.
   */
  Vec3 color;

  /**
   * @brief The sprite's life from 0 to 1.
   */
  float life;

  /**
   * @brief Direction of the sprite. { 0, 0, 0 } is billboard.
   */
  Vec3 dir;

  /**
   * @brief Axis modifier for billboard sprites.
   */
  RenderSpriteBillboardAxis axis;

  /**
   * @brief Sprite flags
   */
  RenderSpriteFlags flags;

  /**
   * @brief Sprite lighting mix factor. 0 is fullbright, 1 is fully affected by light.
   */
  float lighting;

  /**
   * @brief The opacity of a `SPRITE_BLEND` sprite, from 0 to 1, by which its texture's alpha is
   * multiplied.
   */
  float opacity;
} RenderSprite;

#define MAX_SPRITES    0x8000

/**
 * @brief Beams are segmented sprites.
 */
typedef struct {
  /**
   * @brief The beam start.
   */
  Vec3 start;

  /**
   * @brief The beam end.
   */
  Vec3 end;

  /**
   * @brief The beam size.
   */
  float size;

  /**
   * @brief The beam texture.
   */
  RenderImage *image;

  /**
   * @brief The beam color. Components above 1 are permitted, and reach the
   * HDR scene target unscaled.
   */
  Vec3 color;

  /**
   * @brief The beam texture translation.
   */
  float translate;

  /**
   * @brief The beam texture stretch.
   */
  float stretch;

  /**
   * @brief The beam flags.
   */
  RenderSpriteFlags flags;

  /**
   * @brief Beam lighting mix factor. 0 is fullbright, 1 is fully affected by light.
   */
  float lighting;
} RenderBeam;

#define MAX_BEAMS 0x2000

/**
 * @brief The maximum number of subviews drawn for a single view.
 * @details Each subview is a whole scene, rendered into its own layer of one texture, so this
 *   bounds both the per-frame cost and the memory a map can demand. It is deliberately far
 *   below `MAX_BSP_PORTALS`, which bounds only how many a map may contain: the client game
 *   offers the nearest of them, and the renderer draws those it can see.
 */
#define MAX_SUBVIEWS 8

/**
 * @brief Vec4-aligned instance of a sprite or beam quad, as consumed by sprite_vs.
 * @remarks Sprites and beams reduce to the same quad, a center and two half
 * axes, so both are drawn from this one type. The four corners are
 * `center + (±a) + (±b)`, which sprite_vs derives from `gl_VertexIndex`. Must
 * match `SpriteInstance` in sprite_vs.glsl.
 */
typedef struct {
  /**
   * @brief The quad center, and the animation interpolation factor in `w`.
   */
  alignas(16) Vec4 center;

  /**
   * @brief The first half axis, and the lighting intensity in `w`.
   */
  Vec4 a;

  /**
   * @brief The second half axis.
   */
  Vec4 b;

  /**
   * @brief The diffusemap rect: `xy` min, `zw` max.
   */
  Vec4 texcoords;

  /**
   * @brief The next diffusemap rect, for animation.
   */
  Vec4 nextTexcoords;

  /**
   * @brief The quad color.
   */
  Vec4 color;
} RenderSpriteInstance;

static_assert(sizeof(RenderSpriteInstance) == 96, "RenderSpriteInstance must match SpriteInstance in sprite_vs.glsl");

/**
 * @brief The batching state for a sprite instance, parallel to it by index.
 */
typedef struct {
  /**
   * @brief The diffusemap texture.
   */
  const RenderImage *diffusemap;

  /**
   * @brief The next diffusemap texture, for animation interpolation.
   */
  const RenderImage *nextDiffusemap;

  /**
   * @brief The sprite bounds.
   */
  Box3 bounds;
} RenderSpriteBatch;

#define MAX_SPRITE_INSTANCES (MAX_SPRITES + MAX_BEAMS * 2)

/**
 * @brief Mirrors the game modules' `EF_MODULATE` (`g_types.h`), which is identical
 * across all three modules. The renderer has no visibility into a per-module
 * header, so this bit is redeclared here rather than shared by inclusion.
 */
#define EF_MODULATE (EF_GAME << 17)

/**
 * @brief Renderer-local entity effect bits.
 */
#define EF_SELF      (1 << 23)
#define EF_WEAPON    (1 << 24)
#define EF_SHELL     (1 << 25)
#define EF_BLEND     (1 << 26)
#define EF_NO_SHADOW (1 << 27)
#define EF_NO_DRAW   (1 << 28)

/**
 * @brief An entity that no subview draws: not a mirror's or water's reflection, nor a portal's view.
 * Grass, a great many small clumps, would cost a reflection a second drawing of them all, for little
 * that shows in one.
 */
#define EF_NO_SUBVIEW (1 << 30)

/**
 * @brief One placement of a mesh model that a `RenderInstanceBuffer` draws, in a single draw call
 * with the others: a tree in a wood, a clump of grass.
 */
typedef struct {
  /**
   * @brief The origin and angles of the placement, in world space.
   */
  Vec3 origin, angles;

  /**
   * @brief The scale of the placement.
   */
  float scale;

  /**
   * @brief The color the placement multiplies into its entity's.
   */
  Vec4 color;
} RenderInstance;

/**
 * @brief Placements of one mesh model, kept in a vertex buffer, for an entity to draw all at once.
 * @details The entity keeps the model, and the buffer the placements. The placements are also kept
 * here, in memory, so that an update need not read them back. A buffer is media, which a level's load
 * pass reaps once nothing registers it, so that the client game creates its own as the level loads.
 */
typedef struct RenderInstanceBuffer {

  /**
   * @brief The media.
   */
  RenderMedia media;

  /**
   * @brief The count of placements, and the count the buffer has room for.
   */
  int32_t count, capacity;

  /**
   * @brief The bounds of the placements' origins, and the greatest scale among them.
   */
  Box3 bounds;
  float maxScale;

  /**
   * @brief Incremented as the placements change, for caches that hold what was drawn from them.
   */
  uint32_t generation;

  /**
   * @brief The placements, `capacity` of them.
   */
  RenderInstance *instances;

  /**
   * @brief The GPU buffer of the placements, and whether it lags behind them.
   */
  Buffer *buffer;
  bool dirty;
} RenderInstanceBuffer;

/**
 * @brief A renderable entity instance.
 */
typedef struct RenderEntity {

  /**
   * @brief The entity identifier.
   */
  const void *id;

  /**
   * @brief The parent entity, if any: the entry that `R_AddEntity` returned for it. With a `tag`, the entity is a mesh model
   * linked to the parent's, and takes its place from it. Without, it only belongs to the parent, as an aircraft's parts
   * and its crew do: it is placed as it is given, in the world, but is drawn as its parent is, by the parent's distance
   * and the field of view, from the parent's model or, if it has distant versions of its own, from the same level of
   * those; one that has none is not drawn where the parent is swapped for a distant version. The parent MUST be added.
   */
  const struct RenderEntity *parent;

  /**
   * @brief The tag name, if any, for linked mesh models.
   */
  const char *tag;

  /**
   * @brief The entity origin.
   */
  Vec3 origin;

  /**
   * @brief The entity termination for beams.
   */
  Vec3 termination;

  /**
   * @brief The entity angles.
   */
  Vec3 angles;

  /**
   * @brief The entity scale, for mesh models.
   */
  float scale;

  /**
   * @brief The relative entity bounds, as known by the client.
   */
  Box3 bounds;

  /**
   * @brief The absolute entity bounds, as known by the client.
   */
  Box3 absBounds;

  /**
   * @brief The visual model bounds, in world space, for frustum culling.
   */
  Box3 absModelBounds;

  /**
   * @brief The cached dynamic light bitmask for this entity.
   */
  RenderActiveDynamicLights activeDynamicLights;

  /**
   * @brief The model matrix.
   */
  Mat4 matrix;

  /**
   * @brief The inverse model matrix.
   */
  Mat4 inverseMatrix;

  /**
   * @brief The model, if any.
   */
  const RenderModel *model;

  /**
   * @brief Frame animations.
   */
  int32_t frame, oldFrame;

  /**
   * @brief Frame interpolation.
   */
  float lerp, backLerp;

  /**
   * @brief Mesh model skins, up to one per face.
   *
   * Only meaningful when `hasSkins` is `true` (see below). In that case, a
   * `NULL` entry means the face has no skin and should not be drawn at all,
   * rather than falling back to the mesh's baked-in default material.
   */
  RenderMaterial *skins[MAX_MESH_FACES];

  /**
   * @brief Whether `skins` is populated and authoritative for this entity.
   *
   * `false` means this entity does not use per-face skins; every face falls
   * back to its mesh's baked-in default material (`face->material`). `true`
   * means `skins` is authoritative for each face: a `NULL` entry explicitly
   * means "do not draw this face" (see `Cg_LoadClientSkins`).
   */
  bool hasSkins;

  /**
   * @brief The entity effects (`EF_NO_DRAW`, `EF_WEAPON`, ..).
   */
  int32_t effects;

  /**
   * @brief The share of the entity's pixels, from 0 to 1, discarded as it dissolves toward its
   * `fadeDistance`. Set as the entity is added.
   */
  float dissolve;

  /**
   * @brief Set as the entity is added, on an entry that draws a model's distant version across the
   * band in which it fades in, for an entity of instances: the distance within which an instance is
   * not yet drawn, and across the last eighth of which it fades in. An entity of one placement has a
   * negative `dissolve` for this, which discards the pixels that the near version keeps. 0 otherwise.
   */
  float lodDistance;

  /**
   * @brief Set as the entity is added: which of its model and its distant versions it is, from 0 for the model, and, from 0
   * to 1 across the fade to the next, how far across it is. An entity that has this one as its `parent` goes by them, and
   * not by its own distance.
   */
  int32_t lodLevel;
  float lodShare;

  /**
   * @brief The entity shade color.
   */
  Vec4 color;

  /**
   * @brief The entity shell color for flag carriers, etc.
   */
  Vec4 shell;

  /**
   * @brief Tint maps allow users to customize their player skins.
   */
  Vec4 tints[TINT_TOTAL];

  /**
   * @brief The placements of the entity's mesh model, or `NULL` for the one at its own origin. The
   * entity then draws every placement in one call, and its origin, angles and scale are ignored.
   * Its model must be a mesh with one frame, and its faces opaque or alpha-tested.
   */
  const RenderInstanceBuffer *instances;

  /**
   * @brief The distance from the view beyond which the entity is not drawn, nor its shadow, dissolving
   * over the last eighth of it, or 0 to draw it at any distance. An instanced entity's placements each
   * fade by their own distance. The client game sets it, as a map's models follow its own cvars.
   */
  float fadeDistance;

  /**
   * @brief How an instanced entity's placements lean in the view's wind: the share of its height that
   * one's top leans downwind for each unit per second of it, and how fast it shivers, in radians per
   * second. A lean of 0, as an entity that does not set it has, stands still.
   */
  Vec2 sway;

} RenderEntity;

/**
 * @brief Light sources per scene.
 */
#define MAX_LIGHTS (MAX_BSP_LIGHTS + MAX_DYNAMIC_LIGHTS)

/**
 * @brief Entities per view: the game's, and the client game's own. An aircraft in aces draws as
 * fifteen to twenty, its body, crew, control surfaces and propeller blades, so 64 of them in a
 * furball over a map's grass, trees and buildings far outnumber the game's 1024.
 */
#define MAX_VIEW_ENTITIES 4096

/**
 * @brief Shadow-casting entities per light. Each of a view's lights holds its own list, so this
 * stays small.
 */
#define MAX_LIGHT_ENTITIES 1024

/**
 * @brief The maximum number of shadow-caster entity references per frame.
 */
#define MAX_SHADOW_CASTERS (MAX_ENTITIES * 4)

/**
 * @brief Hardware light source flags.
 */
#define R_LIGHT_NO_SHADOW (1 << 0)

/**
 * @brief A directional light, such as the sun: it lights everything from `direction`, with no
 * origin, radius or falloff, and casts its shadows into a map of its own.
 */
#define R_LIGHT_DIRECTIONAL (1 << 1)

/**
 * @brief Directional light sources per scene: the sun, and perhaps the moon.
 */
#define MAX_DIRECTIONAL_LIGHTS 2

/**
 * @brief The most shadow maps of a directional light, its cascades, which `r_shadowDirectionalCascades`
 * sets from 2: each but the last a square across the light about the view, a quarter the size of the
 * next, held to whole texels from the view's `shadowAnchor`; and the last the whole world. See
 * `R_FitDirectionalCascades`.
 */
#define MAX_DIRECTIONAL_SHADOW_CASCADES 8

/**
 * @brief Hardware light sources.
 */
typedef struct {
  /**
   * @brief The light flags.
   */
  int32_t flags;

  /**
   * @brief The light origin.
   */
  Vec3 origin;

  /**
   * @brief The direction a directional light travels, for `R_LIGHT_DIRECTIONAL`.
   */
  Vec3 direction;

  /**
   * @brief The light color.
   */
  Vec3 color;

  /**
   * @brief The light radius.
   */
  float radius;

  /**
   * @brief The light intensity.
   */
  float intensity;

  /**
   * @brief The light bounds, or the volume visible to the light.
   */
  Box3 bounds;

  /**
   * @brief The backing BSP light, for static light sources.
   */
  const RenderBspLight *bspLight;

  /**
   * @brief The optional light source entity identifier.
   */
  const void *source;

  /**
   * @brief True if the light is occluded for the current frame.
   */
  bool occluded;

  /**
   * @brief The shadow-casting entities intersecting this light.
   */
  const RenderEntity *entities[MAX_LIGHT_ENTITIES];

  /**
   * @brief The count of intersecting entities.
   */
  int32_t numEntities;

  /**
   * @brief The shadow atlas tile origin in pixels.
   */
  Vec2 tile;

  /**
   * @brief The hash of this light's shadow map inputs, or `0` if it casts none this frame.
   */
  uint64_t hash;
} RenderLight;

/**
 * @brief View types.
 */
typedef enum {
  VIEW_UNKNOWN,
  VIEW_MAIN,
  VIEW_PLAYER_MODEL,
  VIEW_SUBVIEW,
} RenderViewType;

/**
 * @brief View flags.
 */
typedef enum {
  VIEW_FLAG_NONE = 0x0,
  VIEW_FLAG_NO_DELTA = 0x1,

  /**
   * @brief A player model view is lit as a model in the open air is: a clear sky, the same in every
   * direction, lights it and is reflected in it, tinted by the view's `skyTint`, and nothing near hides
   * any of it. It is the view's own, and no world's.
   */
  VIEW_FLAG_OPEN_SKY = 0x2,
} RenderViewFlags;

/**
 * @brief Draw statistics, accumulated by the renderer for each view it draws.
 */
typedef struct {
  /**
   * @brief The counts of lights by visibility.
   */
  int32_t lights[VISIBILITY_TOTAL];

  /**
   * @brief The count of lights with cached shadowmaps.
   */
  int32_t lightsCached;

  /**
   * @brief The counts of entities by visibility.
   */
  int32_t entities[VISIBILITY_TOTAL];

  /**
   * @brief The counts of BSP blocks by visibility.
   */
  int32_t blocks[VISIBILITY_TOTAL];

  /**
   * @brief The count of currently allocated occlusion queries.
   */
  int32_t queriesAllocated;

  /**
   * @brief The counts of occlusion queries by visibility this frame.
   */
  int32_t queries[VISIBILITY_TOTAL];

  /**
   * @brief The counts of subviews offered, and of those actually drawn.
   */
  int32_t subviewsOffered, subviewsDrawn;

  /**
   * @brief The counts of offered subviews by visibility.
   */
  int32_t subviews[VISIBILITY_TOTAL];

  /**
   * @brief The counts portals offered and drawn.
   */
  int32_t portalsOffered, portalsDrawn;

  /**
   * @brief The counts of reflections offered and drawn.
   */
  int32_t reflectionsOffered, reflectionsDrawn;

  /**
   * @brief The count of triangles drawn into subviews this frame.
   */
  int32_t subviewsTriangles;

  /**
   * @brief The count of rendered inline BSP models.
   */
  int32_t bspInlineModels;

  /**
   * @brief The count of rendered BSP draw element batches.
   */
  int32_t bspDrawElements;

  /**
   * @brief The count of rendered BSP triangles.
   */
  int32_t bspTriangles;

  /**
   * @brief The count of rendered mesh models.
   */
  int32_t meshModels;

  /**
   * @brief The count of rendered mesh draw element batches.
   */
  int32_t meshDrawElements;

  /**
   * @brief The count of rendered mesh triangles.
   */
  int32_t meshTriangles;

  /**
   * @brief The count of mesh instances drawn, and of the instanced draws that drew them.
   */
  int32_t meshInstances, meshInstancedDraws;

  /**
   * @brief The count of draws into shadow maps, the point lights' and the directional lights'.
   */
  int32_t shadowDraws;

  /**
   * @brief The count of rendered sprite draw element batches.
   */
  int32_t spriteDrawElements;

  /**
   * @brief The count of rendered decal draw element batches.
   */
  int32_t decalDrawElements;
} RenderDiagnostics;

/**
 * @brief The most wakes of a view.
 */
#define MAX_WAKES 16

/**
 * @brief A stretch of air that a propeller has thrown, which leans the instanced entities that `sway` where it
 * passes over them.
 */
typedef struct {

  /**
   * @brief Its ends, and how wide it is about each.
   */
  Vec3 start, end;
  float startRadius, endRadius;

  /**
   * @brief The direction it blows in, of unit length, and how fast at each end, in units per second; and how
   * fast it turns about that direction, in radians per second.
   */
  Vec3 direction;
  float startSpeed, endSpeed, swirl;
} RenderWake;

/**
 * @brief The wind of a view, across the ground, and its gusts, a pattern in the air that it carries along.
 */
typedef struct {

  /**
   * @brief The direction it blows in, of unit length, its mean speed, in units per second, and the peak by
   * which its gusts rise above that and fall below it.
   */
  Vec2 direction;
  float speed, gust;

  /**
   * @brief The gusts' wave number, in radians per unit, how far the wind has carried them, in units, and
   * their age, in radians, by which they change as they go.
   */
  float waves, carried, age;

  /**
   * @brief The wakes in the air, the nearest to the view first.
   */
  RenderWake wakes[MAX_WAKES];
  int32_t numWakes;
} RenderWind;

/**
 * @brief Each client frame populates a view, and submits it to the renderer.
 */
typedef struct RenderView {

  /**
   * @brief The view type.
   */
  RenderViewType type;

  /**
   * @brief The view flags.
   */
  RenderViewFlags flags;

  /**
   * @brief The target scene framebuffer.
   */
  Framebuffer *framebuffer;

  /**
   * @brief For a player model view, the framebuffer of a color attachment in `R_VIEW_COLOR_FORMAT`
   * that its scene is exposed and tone mapped into, as the world's view's is to the display; or
   * `NULL` to leave the scene as it is drawn. It has no depth attachment, so that it is made with
   * one sample, as the full-screen pass that draws it is, and the size of `framebuffer`.
   */
  Framebuffer *postFramebuffer;

  /**
   * @brief The viewport, in device pixels.
   */
  Vec4i viewport;

  /**
   * @brief The horizontal and vertical field of view.
   */
  Vec2 fov;

  /**
   * @brief The depth range; near and far clipping plane distances.
   */
  Vec2 depthRange;

  /**
   * @brief The view origin.
   */
  Vec3 origin;

  /**
   * @brief The view angles.
   */
  Vec3 angles;

  /**
   * @brief The forward vector, derived from angles.
   */
  Vec3 forward;

  /**
   * @brief The right vector, derived from angles.
   */
  Vec3 right;

  /**
   * @brief The up vector, derived from angles.
   */
  Vec3 up;

  /**
   * @brief The point that the directional lights' shadow cascades are held to, in whole texels, so
   * that their shadows' edges hold still on what holds still with it. The world's origin, as it
   * starts, holds them still on the world; a view that rides with a moving subject, as a cockpit
   * does, may hold them still on the subject instead, which would otherwise slip through them.
   */
  Vec3 shadowAnchor;

  /**
   * @brief The contents mask at the view origin.
   */
  int32_t contents;

  /**
   * @brief The unclamped simulation time, in millis.
   */
  uint32_t ticks;

  /**
   * @brief The ambient modulation, per channel.
   */
  Vec3 ambient;

  /**
   * @brief The wind that leans the instanced entities that `sway`.
   */
  RenderWind wind;

  /**
   * @brief The fog the view sees through: its color, and the distances, in units, at which it
   * begins and at which it hides everything. No fog is drawn unless the far distance is beyond the
   * near one.
   */
  Vec3 fogColor;
  float fogNear, fogFar;

  /**
   * @brief The share of what lies at and beyond the far distance that the fog hides, from 0 to 1,
   * or 0, as a view that does not set it has, for all of it. At the edge of a cloud, the vapor about
   * the eye veils all that is seen beyond it alike, the land as the sky, and only as much as it is
   * thick.
   */
  float fogOpacity;

  /**
   * @brief The height, in units, beneath which the fog lies whole, as rain does beneath its clouds,
   * or 0 for a fog at every height. Above it, the fog thins by a factor of e in each `fogFalloff`
   * units, so that it has no top to be seen. A line of sight is fogged by the mean of the fog's
   * density along it.
   */
  float fogCeiling;
  float fogFalloff;

  /**
   * @brief The share of the fog, from 0 to 1, that lies at every height: the vapor of a cloud about
   * the eye, which veils every line of sight alike.
   */
  float fogAbove;

  /**
   * @brief The elevation, in degrees, to which the fog hazes the sky above the horizon, so that the
   * fogged distance meets the sky in the fog's color.
   */
  float fogHaze;

  /**
   * @brief The distance, in units, over which the world fades into the sky behind it as it nears
   * its horizontal bounds, or 0 for none.
   */
  float fogEdge;

  /**
   * @brief The distances, in units, from the eye at which the world begins to fade into the sky
   * behind it toward the horizon, and at which it is lost in it, or 0 for none.
   */
  Vec2 fogHorizon;

  /**
   * @brief The tint by which the sky's color is multiplied, wherever it is seen, or zero for none,
   * and the share of the sky that the fog veils: from 0, only the haze toward the horizon, to 1, the
   * whole of it, as an overcast does, or the inside of a cloud.
   */
  Vec3 skyTint;
  float skyFog;

  /**
   * @brief The sun in the sky: the direction toward it, the color of its disc, which may exceed 1 to
   * bloom, and the color of the glow that it casts about itself, broadest along the horizon. Where
   * both colors are zero, as they are unless the client game sets them, there is no sun in the sky.
   */
  Vec3 sunDirection;
  Vec3 sunColor;
  Vec3 sunGlow;

  /**
   * @brief The moon in the sky: the direction toward it, and the color of its disc, the part of it
   * that the sun lights, which faces `sunDirection`. Where the color is zero, as it is unless the
   * client game sets it, there is no moon in the sky.
   */
  Vec3 moonDirection;
  Vec3 moonColor;

  /**
   * @brief The brightness of the halo about the moon, its light that the air scatters about its disc,
   * as a multiple of its disc's color: zero for none.
   */
  float moonHalo;

  /**
   * @brief How the view blends the layers of a sky family, where the map's sky is one; a sky of one
   * cubemap is seen as it is.
   */
  RenderSkyBlend skyBlend;

  /**
   * @brief The shadows of the clouds, which the client game gives the view each frame, or none.
   */
  RenderCloudShadows cloudShadows;

  /**
   * @brief The entities to render for the current frame.
   */
  RenderEntity entities[MAX_VIEW_ENTITIES];

  /**
   * @brief The count of entities.
   */
  int32_t numEntities;

  /**
   * @brief The sprites to render for the current frame.
   */
  RenderSprite sprites[MAX_SPRITES];

  /**
   * @brief The count of sprites.
   */
  int32_t numSprites;

  /**
   * @brief The beams to render for the current frame.
   */
  RenderBeam beams[MAX_BEAMS];

  /**
   * @brief The count of beams.
   */
  int32_t numBeams;

  /**
   * @brief The plane, as `(normal, dist)` in world space, whose front this view keeps, or zero.
   * @details A reflection's camera sits under the surface it draws for, so the first thing in
   *   front of it is that surface, drawn on its plain material by the recursion guard. Opaque,
   *   that is a picture of the underside of the water where the room above should be. The near
   *   plane is skewed onto the surface to cut it, and everything below it, away.
   */
  Vec4 clipPlane;

  /**
   * @brief Whether this view's camera is a mirror of the one it was placed from.
   * @details `Mat4_LookAt` derives its own x axis from `cross(up, forward)`, and for a reflected
   *   basis that comes back negated, so the image drawn is the mirror flipped left to right. It
   *   is left that way and read back flipped, rather than righted here by negating the
   *   projection's x column, which would reverse the winding of everything drawn and cost a
   *   front-culling variant of every pipeline the view can reach.
   *
   *   So a mirrored view's layer is stored mirrored. Whatever samples it MUST flip x, and the
   *   scissor that bounds it is mirrored to match.
   */
  bool mirrored;

  /**
   * @brief The subviews drawn for this view to sample.
   */
  RenderSubview *subviews[MAX_SUBVIEWS];

  /**
   * @brief The count of subviews.
   */
  int32_t numSubviews;

  /**
   * @brief The batching state for the current frame's sprite instances.
   */
  RenderSpriteBatch spriteBatches[MAX_SPRITE_INSTANCES];

  /**
   * @brief The count of sprite instances.
   */
  int32_t numSpriteInstances;

  /**
   * @brief The count of sprite instances with `SPRITE_BLEND`, which lead the others, sorted from
   * the farthest to the nearest, and the count of those that lead them, beyond
   * `R_SPRITE_BLEND_DEPTH_DISTANCE`, which write no depth.
   */
  int32_t numBlendSpriteInstances;
  int32_t numFarBlendSpriteInstances;

  /**
   * @brief The count of sprite instances with `SPRITE_DARKEN`, which follow those that blend, and
   * lead the rest.
   */
  int32_t numDarkenSpriteInstances;

  /**
   * @brief The lights to render for the current frame.
   */
  RenderLight lights[MAX_LIGHTS];

  /**
   * @brief The count of lights.
   */
  int32_t numLights;

  /**
   * @brief The directional lights to render for the current frame.
   */
  RenderLight directionalLights[MAX_DIRECTIONAL_LIGHTS];

  /**
   * @brief The count of directional lights.
   */
  int32_t numDirectionalLights;

  /**
   * @brief New decals added this frame, to be processed during `R_UpdateDecals`.
   */
  RenderDecal decals[MAX_DECALS];

  /**
   * @brief The count of decals.
   */
  int32_t numDecals;

  /**
   * @brief The view frustum, for box and sphere culling.
   */
  CollisionPlane frustum[4];

  /**
   * @brief The distance of the near clipping plane, or 0 for `NEAR_DIST`. A view from within
   * a model, such as a cockpit, draws nearer than a player's, at the cost of depth precision far
   * off. Reset each frame.
   */
  float nearDistance;

  /**
   * @brief Draw statistics for the most recent render of this view.
   */
  RenderDiagnostics diagnostics;
} RenderView;

/**
 * @brief Window and GPU device information.
 */
typedef struct {
  /**
   * @brief The display associated with the application window.
   */
  SDL_DisplayID display;

  /**
   * @brief The display mode.
   */
  const SDL_DisplayMode *displayMode;

  /**
   * @brief The display usable bounds, which may be smaller than the display mode resolution.
   */
  SDL_Rect displayUsableBounds;

  /**
   * @brief The application window.
   */
  SDL_Window *window;

  /**
   * @brief The window flags.
   */
  SDL_WindowFlags windowFlags;

  /**
   * @brief The window position and size in logical pixels.
   */
  SDL_Rect windowBounds;

  /**
   * @brief The GPU render device.
   */
  RenderDevice *device;

  /**
   * @brief A 1x1 opaque white @c Texture, useful for binding to unused @c Samplers.
   */
  Texture *nullTexture;
} RenderContext;

#if defined(__R_LOCAL_H__)

/**
 * @brief Cached material-stage pipeline state.
 */
typedef struct {
  /**
   * @brief The blend operators.
   */
  MaterialBlend src, dest;

  /**
   * @brief The depth write flag.
   */
  bool depthWrite;

  /**
   * @brief Whether the pipeline draws a face from behind as well.
   */
  bool twoSided;

  /**
   * @brief Whether the pipeline draws a detail stage, with its variant of the fragment shader.
   */
  bool detail;

  /**
   * @brief The cached pipeline.
   */
  GraphicsPipeline *pipeline;
} RenderStagePipeline;

#endif

/**
 * @brief The share of a map model's distance limit, at its end, over which it dissolves; and the same share of a
 * model's distant version's distance, over which it fades in.
 */
#define R_ENTITY_DISSOLVE .125f

/**
 * @brief The tangent of the vertical half of the field of view at which a model's distances to its distant versions are
 * measured: a horizontal field of 110 degrees, the default, at 16:9.
 */
#define R_LOD_FOV_TAN .8033f

/**
 * @return The share of its distance at which an entity counts as seen, for choosing its model's distant version: a
 * narrower field of view, zoomed in, makes it as large on the screen as it is nearer. A wider field of view than the
 * reference counts for nothing, so that a distance is as the model's author gave it for the widest.
 */
static inline float R_LodScale(const RenderView *view) {
  return Clampf(tanf(Radians(view->fov.y)) / R_LOD_FOV_TAN, .05f, 1.f);
}

/**
 * @brief Finds which of a model and its distant versions an entity at a distance is drawn as.
 * @param distance The distance from the view, scaled by `R_LodScale`.
 * @param level Set to the level drawn: 0 for the model, and 1 for its nearest distant version.
 * @return How far across the fade from the level to the next the entity is, from 0, where it is the level alone,
 * to 1, which it never is: the next is then the level.
 */
static inline float R_MeshLodLevel(const RenderMeshModel *mesh, float distance, int32_t *level) {

  *level = 0;

  for (int32_t i = 0; i < mesh->numLods; i++) {

    const float start = mesh->lods[i].distance, band = start * R_ENTITY_DISSOLVE;

    if (distance >= start) {
      *level = i + 1;
      continue;
    }

    if (distance > start - band) {
      return (distance - (start - band)) / band;
    }

    break;
  }

  return 0.f;
}
