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

#include "shared/shared.h"
#include "collision/entity.h"

/**
 * @file
 * @brief How the grass and the trees are scattered over the ground, the parts of `misc_grass` and
 * `misc_vegetation` that need no renderer, level or client: the seeded sequence, the density mask, the
 * colour map, and the grass's tiles, their hashing and their clumps. They are apart from the entities,
 * in cg_aces_vegetation.c, so that a test may run them.
 */

/**
 * @brief The grass's tiles, which are squares of this many metres, anchored at the world origin.
 */
#define GRASS_TILE_METRES 64.f

/**
 * @brief How many times as tall the grass stands off an aerodrome's field, where nobody mows it.
 */
#define GRASS_UNMOWN_SCALE 2.f

/**
 * @return The finished value of the splitmix64 generator for `z`, which is a good hash of it.
 */
uint64_t Cg_Mix64(uint64_t z);

/**
 * @return The next number of the sequence `state`, from 0 to 1, by splitmix64.
 */
float Cg_SplitMix(uint64_t *state);

/**
 * @return The mask's value, from 0 to 1, at `fx` east and `fy` north across its extent, between its
 * pixels. Its top row lies to the north, and its corner pixels' centers on the extent's corners.
 */
float Cg_MaskSample(const byte *mask, int32_t w, int32_t h, float fx, float fy);

/**
 * @brief The value above which a mask grows anything, from 0 to 1, unless an entity sets its own. A mask is a mask,
 * and no probability: a pixel is forest, or grass, or it is not, and a faint value, as the haze that a painting
 * leaves, grows nothing. Half is well above the haze, and below the edge of anything painted.
 */
#define CG_MASK_THRESHOLD .5f

/**
 * @return The share of the mask's pixels, from 0 to 1, whose value is at least `threshold`: the part of the ground
 * that a mask grows on, which a density per area is over.
 */
float Cg_MaskCovered(const byte *mask, int32_t w, int32_t h, float threshold);

/**
 * @brief The longest side, in pixels, that a `misc_grass`'s colour map is kept at. Its colours are
 * averaged over the ground a clump stands on, so a 4096 pixel map of a 16 km ground loses nothing the
 * grass shows, in a sixteenth of the memory.
 */
#define GRASS_COLORMAP_SIZE 1024

/**
 * @brief The size, in pixels, that an image of `w` by `h` is kept at as a colour map: its own if its
 * longer side is no more than `longest`, and otherwise scaled down to it, with the same proportions.
 */
void Cg_ColorMapSize(int32_t w, int32_t h, int32_t longest, int32_t *outWidth, int32_t *outHeight);

/**
 * @brief Averages an image of `w` by `h` pixels down to `dw` by `dh` RGB pixels, with a box filter: each
 * of the result's pixels is the mean of the source pixels it covers, the partly covered ones by their
 * share. The result is no larger than the source along either axis.
 * @param src The source's rows, `pitch` bytes apart, of pixels `stride` bytes apart, whose first three
 * bytes are red, green and blue, so that a decoded image need not be copied to be shrunk.
 * @param dst `dw * dh * 3` bytes, which this fills.
 */
void Cg_ColorMapShrink(const byte *src, int32_t pitch, int32_t stride, int32_t w, int32_t h,
                                     byte *dst, int32_t dw, int32_t dh);

/**
 * @return The colour map's RGB, each from 0 to 1, at `fx` east and `fy` north across its extent,
 * between its pixels, laid out as the mask is: its top row lies to the north, and its corner pixels'
 * centers on the extent's corners.
 */
Vec3 Cg_ColorMapSample(const byte *rgb, int32_t w, int32_t h, float fx, float fy);

/**
 * @return The seed of the tile at `tx`, `ty`: the same for a tile each time it comes back into range,
 * and unlike its neighbours'.
 */
uint64_t Cg_GrassHash(uint64_t seed, int32_t tx, int32_t ty);

/**
 * @brief The most squares a tile is split into along each axis.
 */
#define GRASS_MAX_CELLS 128

/**
 * @return The squares, along each axis, that a tile of `tileMetres` is split into, one try each, for
 * clumps `spacing` metres apart at the density. Above 1, the density packs the tries closer, by its
 * square root along each axis; at 1 or below, it thins them by chance instead, so that a lower density
 * keeps some of the same clumps as a higher one.
 */
int32_t Cg_GrassCells(float tileMetres, float spacing, float density);

/**
 * @return The tile, along one axis, that the coordinate lies in.
 */
int32_t Cg_GrassTile(float coordinate, float tileSize);

/**
 * @return The distance from the point to the tile at `tx`, `ty`, in the plane, or 0 inside it.
 */
float Cg_GrassTileDistance(int32_t tx, int32_t ty, float tileSize, const Vec2 point);

/**
 * @brief One try at a clump of grass: where it stands in its tile, and the chances that decide it.
 */
typedef struct {

  /**
   * @brief The point in the plane.
   */
  Vec2 point;

  /**
   * @brief The number from 0 to 1 that the density must exceed for the clump to stand, so that a
   * lower density keeps some of the same clumps as a higher one.
   */
  float chance;

  /**
   * @brief The clump's yaw in degrees, its height as a fraction of the range, and its brightness as one.
   */
  float yaw, height, tint;
} CGameGrassSample;

/**
 * @return The `index`th try of the tile at `tx`, `ty`, which is split into `cells` by `cells` squares,
 * each holding one try at a random point. Each is drawn from a stream of its own, so that any may be
 * found without the others.
 */
CGameGrassSample Cg_GrassSample(uint64_t seed, int32_t tx, int32_t ty, int32_t index, int32_t cells,
                                              float tileSize);

/**
 * @return The point `lead` seconds ahead of the camera, at the speed it has gone since the last frame,
 * but no further than `maxLead`, so that a jump of the view, as a teleport is, does not reach far.
 */
Vec2 Cg_GrassAhead(const Vec2 origin, const Vec2 previous, float seconds, float lead, float maxLead);

/**
 * @brief The least edge of the cells that `CGameVegetationOccupants` sorts the map's models into, and the
 * most cells it makes each way, beyond which the cells grow.
 */
#define VEGETATION_OCCUPANT_CELL 32.f
#define VEGETATION_OCCUPANT_CELLS 1024

/**
 * @brief The most boxes that the scenario's own entities, fields, guns and windsocks, hold clear.
 */
#define VEGETATION_SCENARIO_BOXES 256

/**
 * @brief The map's models, which the vegetation keeps clear of, as their bounds in a grid of cells over
 * them, so that a try tests only the few that stand near it rather than every one: Verdun has 30,000.
 * A model is in every cell its bounds reach.
 */
typedef struct {
  Box3 *boxes;
  int32_t numBoxes;

  /**
   * @brief The south-west corner of the grid, the edge of its cells, and their count each way.
   */
  Vec2 mins;
  float cell;
  int32_t width, height;

  /**
   * @brief The boxes in each cell, `indices[start[c]]` to `indices[start[c + 1]]`.
   */
  int32_t *start;
  int32_t *indices;
} CGameVegetationOccupants;

/**
 * @brief Collects the bounds of the level's aerodrome fields, by its entities as the scenario overlays them, as
 * `Cg_VegetationScenarioBoxes` finds them, with nothing to spare. A place aloft has no field.
 * @param value Reads an entity's key, as `Entity_Value` does.
 * @return The number of boxes written to `boxes`.
 */
int32_t Cg_AerodromeFields(Entity *const *entities, int32_t numEntities, const Box3 *models, int32_t numModels,
                           const Entity *(*value)(const Entity *, const char *), Box3 *boxes, int32_t max);

/**
 * @return How many times its `misc_grass`'s height a clump at `point` stands: as tall as it says on one of the
 * fields, whose grass is mown, and `GRASS_UNMOWN_SCALE` times as tall anywhere else.
 */
float Cg_GrassHeightScale(const Box3 *fields, int32_t numFields, const Vec2 point);

/**
 * @brief Collects the boxes that the level's entities stand in, which the vegetation keeps clear of: a field, by
 * the box it bounds, whether a brush's inline model (from `models`, by its index) or its `mins` and `maxs` about its
 * origin, with 30 m to spare; a gun, a nest, a windsock, a balloon, a hangar and the player's start, by a box about
 * each, each with the room it wants. The entities are the map's with the scenario overlaid, so a scenario that
 * moves a field moves its clearing with it. A place aloft stands in no box.
 * @param value Reads an entity's key, as `Entity_Value` does.
 * @return The number of boxes written to `boxes`.
 */
int32_t Cg_VegetationScenarioBoxes(Entity *const *entities, int32_t numEntities, const Box3 *models,
                                   int32_t numModels, const Entity *(*value)(const Entity *, const char *),
                                   Box3 *boxes, int32_t max);

/**
 * @return True if the vegetation and the grass keep clear of the map's model of this name, by its bounds. Not of a
 * city's streets, under `models/mapobjects/streets/`, whose cobbles and yard walls are one model to a square: its
 * bounds are the square.
 */
bool Cg_VegetationKeepsClearOf(const char *model);

/**
 * @brief Sorts `count` boxes into a grid, whose arrays come from `allocate`; `deallocate` frees its scratch.
 */
void Cg_VegetationOccupantsBuild(CGameVegetationOccupants *occupants, const Box3 *boxes, int32_t count,
                                 void *(*allocate)(size_t size), void (*deallocate)(void *));

/**
 * @brief Frees a grid that `Cg_VegetationOccupantsBuild` made, with the `deallocate` that matches its `allocate`.
 */
void Cg_VegetationOccupantsFree(CGameVegetationOccupants *occupants, void (*deallocate)(void *));

/**
 * @return True if a box of the grid stands within `clearance` of the point, in plan.
 */
bool Cg_VegetationOccupied(const CGameVegetationOccupants *occupants, const Vec3 point, float clearance);

/**
 * @brief The list of a town's terraces that londonfu writes, for `misc_terraces`: a header, the paths of the models
 * that they wear, `CG_TERRACES_NAME` bytes each, and a record to each terrace, all little-endian.
 */
#define CG_TERRACES_MAGIC "TERR"
#define CG_TERRACES_VERSION 1
#define CG_TERRACES_NAME 64
#define CG_TERRACES_NONE 0xff

/**
 * @brief The list's header.
 */
typedef struct {
  char magic[4];
  int32_t version, numModels, numTerraces;
} CGameTerracesHeader;

/**
 * @brief A terrace of the list: where its middle stands, its turn in 65536ths of a circle, and the models that it
 * wears at any distance and near by, or `CG_TERRACES_NONE`.
 */
typedef struct {
  float x, y, z;
  uint16_t turn;
  byte farModel, nearModel;
} CGameTerrace;

_Static_assert(sizeof(CGameTerrace) == 16, "a terrace of the list is 16 bytes");

/**
 * @brief A list that `Cg_ParseTerraces` has found sound, its parts within the data it was read from.
 */
typedef struct {
  int32_t numModels, numTerraces;
  const char *models;
  const CGameTerrace *terraces;
} CGameTerraces;

/**
 * @brief A terrace, as one of those drawn together: the model it wears, the cell it stands in and its index.
 */
typedef struct {
  int32_t model, cx, cy, terrace;
} CGameTerraceRef;

/**
 * @brief Reads a list of terraces.
 * @return True if the data is a whole list of this version, whose every model is named, and every terrace's
 * models are among them and its place within the world.
 */
bool Cg_ParseTerraces(const void *data, int64_t size, CGameTerraces *out);

/**
 * @brief Orders the terraces that wear a model at the level, near by or at any distance, by their model and then by
 * the cell of `cell` units that they stand in, so that each run of one model and cell is drawn together.
 * @param refs Room for a reference to every terrace.
 * @return The count of references written.
 */
int32_t Cg_SortTerraces(const CGameTerraces *terraces, bool isNear, float cell, CGameTerraceRef *refs);
