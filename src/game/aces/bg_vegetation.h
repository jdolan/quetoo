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
#include "collision/collision.h"
#include "collision/entity.h"

/**
 * @file
 * @brief How the trees stand: where a `misc_vegetation` scatters them over the ground, by a seeded sequence of
 * tries through the terrain's mask, clear of the map's models. The client game draws them, and the game keeps
 * them for aircraft to strike, and both place them here, by one code, from the same entities, mask and model
 * bounds, so that each has the same trees to the last one. This holds nothing of the renderer, the level or the
 * client: what it reads from the engine it is given (`VegetationImports`), so that a test may run it.
 */

/**
 * @brief The trees stand at this multiple of each `misc_vegetation`'s `density`. The map's own is the trees
 * to the hectare that a light map holds, and what a pilot sees is twice that.
 */
#define VEGETATION_DENSITY 2.f

/**
 * @brief How far a tree stands from what the map's models fill, in metres: from the box that a model's entity gives
 * (`mins` and `maxs`), and from the origin of one that gives none, by `VEGETATION_MODEL_CLEARANCE`.
 */
#define VEGETATION_CLEARANCE 2.f
#define VEGETATION_MODEL_CLEARANCE 25.f

/**
 * @brief How far beyond each end of an aerodrome's runway, in metres, the trees keep clear: an aircraft taking off or
 * landing is no higher there than the trees are.
 */
#define VEGETATION_FIELD_RUNOUT 250.f

/**
 * @brief The orchards' trees, which each row of a `borders.dat` is planted with: the model, and the heights, in metres, that
 * they stand, of a small round fruit tree, from the first to the last.
 */
#define VEGETATION_ORCHARD_MODEL "models/mapobjects/trees/apple1/apple1.obj"
#define VEGETATION_ORCHARD_HEIGHT_MIN 4.f
#define VEGETATION_ORCHARD_HEIGHT_MAX 5.f

/**
 * @brief How far, in metres, a planted tree strays from its place in the row, each way, and the cell, in metres, that the
 * client game draws the orchard in.
 */
#define VEGETATION_ORCHARD_STRAY .3f
#define VEGETATION_ORCHARD_CELL 256.f

/**
 * @return The finished value of the splitmix64 generator for `z`, which is a good hash of it.
 */
uint64_t Vegetation_Mix64(uint64_t z);

/**
 * @return The hash `h` mixed with `bits`: the step of every hash here, of a tree, a row or a hedge.
 */
uint64_t Vegetation_Mix(uint64_t h, uint64_t bits);

/**
 * @return The hash of a segment from `a` to `b`, from the hash `h` that tells the kind of thing placed along it, by the bits of its
 * ends, so that what is placed stands the same wherever the segment is found in the borders file.
 */
uint64_t Vegetation_SegmentSeed(uint64_t h, Vec2 a, Vec2 b);

/**
 * @return The next number of the sequence `state`, from 0 to 1, by splitmix64.
 */
float Vegetation_SplitMix(uint64_t *state);

/**
 * @return The mask's value, from 0 to 1, at `fx` east and `fy` north across its extent, between its
 * pixels. Its top row lies to the north, and its corner pixels' centers on the extent's corners.
 */
float Vegetation_MaskSample(const byte *mask, int32_t w, int32_t h, float fx, float fy);

/**
 * @brief The value above which a mask grows anything, from 0 to 1, unless an entity sets its own. A mask is a mask,
 * and no probability: a pixel is forest, or grass, or it is not, and a faint value, as the haze that a painting
 * leaves, grows nothing. Half is well above the haze, and below the edge of anything painted.
 */
#define VEGETATION_MASK_THRESHOLD .5f

/**
 * @return The channel of a mask image that an entity's `channel` names, `r`, `g` or `b`, or green for any other.
 */
int32_t Vegetation_MaskChannel(const Entity *channel);

/**
 * @brief Reads one channel of an image of 32-bit pixels as a density mask, in rows from the north.
 * @param mask `w * h` bytes, which this fills.
 */
void Vegetation_ReadMask(const SDL_Surface *surface, int32_t channel, byte *mask);

/**
 * @return The share of the mask's pixels, from 0 to 1, whose value is at least `threshold`: the part of the ground
 * that a mask grows on, which a density per area is over.
 */
float Vegetation_MaskCovered(const byte *mask, int32_t w, int32_t h, float threshold);

/**
 * @brief The least edge of the cells that `VegetationOccupants` sorts the map's models into, and the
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
} VegetationOccupants;

/**
 * @brief Collects the bounds of the level's aerodrome fields, by its entities as the scenario overlays them, as
 * `Vegetation_ScenarioBoxes` finds them, with nothing to spare. A place aloft has no field.
 * @param value Reads an entity's key, as `Entity_Value` does.
 * @return The number of boxes written to `boxes`.
 */
int32_t Vegetation_AerodromeFields(Entity *const *entities, int32_t numEntities, const Box3 *models, int32_t numModels,
                           const Entity *(*value)(const Entity *, const char *), Box3 *boxes, int32_t max);

/**
 * @brief Collects the boxes that the level's entities stand in, which the vegetation keeps clear of: a field, by
 * the box it bounds, whether a brush's inline model (from `models`, by its index) or its `mins` and `maxs` about its
 * origin, with 30 m to spare; a gun, a nest, a windsock, a balloon, a hangar and the player's start, by a box about
 * each, each with the room it wants. The entities are the map's with the scenario overlaid, so a scenario that
 * moves a field moves its clearing with it. A place aloft stands in no box.
 * @param value Reads an entity's key, as `Entity_Value` does.
 * @return The number of boxes written to `boxes`.
 */
int32_t Vegetation_ScenarioBoxes(Entity *const *entities, int32_t numEntities, const Box3 *models,
                                   int32_t numModels, const Entity *(*value)(const Entity *, const char *),
                                   Box3 *boxes, int32_t max);

/**
 * @return True if the vegetation and the grass keep clear of the map's model of this name. Not of a city's streets, under
 * `models/mapobjects/streets/`, whose cobbles and yard walls are one model to a square, nor of a railway's, under
 * `models/mapobjects/rails/`, which lies along the ground for hundreds of metres: its bounds are the square.
 */
bool Vegetation_KeepsClearOf(const char *model);

/**
 * @brief Sorts `count` boxes into a grid, whose arrays come from `allocate`; `deallocate` frees its scratch.
 */
void Vegetation_OccupantsBuild(VegetationOccupants *occupants, const Box3 *boxes, int32_t count,
                                 void *(*allocate)(size_t size), void (*deallocate)(void *));

/**
 * @brief Frees a grid that `Vegetation_OccupantsBuild` made, with the `deallocate` that matches its `allocate`.
 */
void Vegetation_OccupantsFree(VegetationOccupants *occupants, void (*deallocate)(void *));

/**
 * @return True if a box of the grid stands within `clearance` of the point, in plan.
 */
bool Vegetation_Occupied(const VegetationOccupants *occupants, const Vec3 point, float clearance);


/**
 * @brief One tree, as it was placed: where its foot stands, the turn of its yaw in degrees, and its height in metres,
 * which the client game turns into a scale for its model.
 */
typedef struct {
  Vec3 origin;
  float yaw, height;
} VegetationTree;

/**
 * @brief The trees of one `misc_vegetation`: a species, scattered over the ground that its mask grows on.
 */
typedef struct {
  /**
   * @brief The entity that defines it, and where it stands, which is the middle of the ground it scatters over and
   * the height that it traces down from.
   */
  const Entity *def;
  Vec3 origin;

  /**
   * @brief The model that the client game draws, by its name. A species with no model, or no size, places none.
   */
  char model[MAX_QPATH];

  /**
   * @brief How many to place to each hectare of the ground that its mask grows on, before `VEGETATION_DENSITY`,
   * and how tall they stand.
   */
  float perHectare;
  Vec2 heights;

  /**
   * @brief The ground's extent, about its origin, which the mask covers.
   */
  Vec2 size;

  /**
   * @brief The density mask, which the level's `Vegetation` owns, in rows from the north, or `NULL` to place them
   * anywhere.
   */
  const byte *mask;
  int32_t maskWidth, maskHeight;

  /**
   * @brief The value of the mask from which it grows trees, and the share of the extent that passes it, which is the
   * forest, or 1 with no mask.
   */
  float threshold, forest;

  /**
   * @brief The cosine of the steepest slope a tree stands on.
   */
  float steepest;

  /**
   * @brief The seed of the tries, and the edge of the grid cells that the client game draws the trees together in.
   */
  uint64_t seed;
  float cell;

  /**
   * @brief Every tree placed, in the order of the tries.
   */
  VegetationTree *trees;
  int32_t numTrees;

  /**
   * @brief For the orchards' trees alone, which no entity defines: the rows that they are planted along, as `x1 y1 x2 y2`
   * in the plan, and the count of trees that they hold. Such a species is placed whole, by `Vegetation_Place`, and takes no mask.
   */
  Vec4 *rows;
  int32_t numRows, numPlanted;
  float spacing;
} VegetationSpecies;

/**
 * @brief What the placement reads from the engine, which the game and the client game each give it.
 */
typedef struct {

  /**
   * @brief The level's entities, as the scenario overlays them, and a reader of their keys.
   */
  const CollisionBsp *bsp;
  const Entity *(*value)(const Entity *entity, const char *key);

  /**
   * @brief Traces the world alone, as `Cm_BoxTrace` does.
   */
  CollisionTrace (*trace)(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents);

  /**
   * @brief Loads an image, as `Img_LoadSurface` does, of which a mask is a channel, and frees it.
   * @return The image as 32-bit pixels, or `NULL` if it could not be loaded.
   */
  SDL_Surface *(*loadSurface)(const char *name);
  void (*freeSurface)(SDL_Surface *surface);

  /**
   * @brief The mask that a `misc_vegetation` reads that names none: the level's terrain map.
   */
  const char *terrainMask;

  /**
   * @brief The level's `borders.dat`, whose orchard rows are planted with trees, as `LoadFile` reads it, and the `FreeFile`
   * that frees it. A level with none, or imports with none of these, has no orchards.
   */
  const char *borders;
  int64_t (*loadFile)(const char *name, void **buffer);
  void (*freeFile)(void *buffer);

  void *(*allocate)(size_t size);
  void (*deallocate)(void *p);

  /**
   * @brief Warns of a fault in an entity.
   */
  void (*warn)(const char *message);
} VegetationImports;

/**
 * @brief The trees of a level: every `misc_vegetation`'s species, the masks that they read, and the models'
 * boxes that they keep clear of.
 */
typedef struct {
  VegetationImports imports;
  VegetationSpecies *species;
  int32_t numSpecies;

  /**
   * @brief The masks that the species read, each once, however many read it.
   */
  struct VegetationMask *masks;
  int32_t numMasks;

  VegetationOccupants occupants;

  /**
   * @brief The grid that finds the trees near a point, once `Vegetation_Index` has made it.
   */
  struct VegetationGrid *grid;
} Vegetation;

/**
 * @brief Traces down to the ground at a point, from `*top`, which a map's sky is not in the way of: a trace from above the world
 * meets the sky box's ceiling first, whose top faces up, so the first to hit a sky surface steps down through it to its
 * underside, which is as high as the map's air goes, and `*top` keeps that height for the traces after.
 * @param top The height to trace from, which starts as one above the world and is lowered as a sky is found.
 */
CollisionTrace Vegetation_TraceGround(CollisionTrace (*trace)(const Vec3, const Vec3, const Box3, int32_t, int32_t), Vec2 point, float *top);

/**
 * @return True if a trace from `Vegetation_TraceGround` found a place for a plant to stand: ground that it does not start in, whose
 * slope is no steeper than `steepest`, a cosine, and whose surface has none of the `refuse` flags.
 */
bool Vegetation_Stands(const CollisionTrace *tr, float steepest, int32_t refuse);

/**
 * @brief The height that a trace to the ground starts from before a sky is found.
 */
#define VEGETATION_TRACE_TOP 4096.f

/**
 * @brief Reads the level's `misc_vegetation`s, and the models that they keep clear of. It places no tree.
 */
Vegetation *Vegetation_Load(const VegetationImports *imports);

/**
 * @brief Frees a level's trees, and all that they hold.
 */
void Vegetation_Free(Vegetation *vegetation);

/**
 * @return The count of trees that a species holds: `VEGETATION_DENSITY` times the map's `density`, or its rows' count.
 */
int32_t Vegetation_Count(const VegetationSpecies *species);

/**
 * @brief Places a species' trees, once: `Vegetation_Count` of them, or as many as its tries, which are a hundred for each
 * and a thousand more, find. The trees stand on the ground beneath the entity's origin, by the mask, on slopes no
 * steeper than it allows, and clear of the map's models. A species with trees is not placed again.
 */
void Vegetation_Place(Vegetation *vegetation, VegetationSpecies *species);

/**
 * @return The count of trees placed, in all.
 */
int64_t Vegetation_NumTrees(const Vegetation *vegetation);

/**
 * @return A hash of every tree's place, yaw and height, and its model, whose equal in the game and the client game proves that each
 * has the same trees.
 */
uint64_t Vegetation_Hash(const Vegetation *vegetation);

/**
 * @brief A tree's parts, as shares of its height, for what strikes it. Its trunk is a post, as wide
 * as a tall man's reach in a great oak, from the ground to half its height; its crown is a ball above that,
 * about its upper two thirds. None is the model's own shape, which the game does not read.
 */
#define VEGETATION_TRUNK_RADIUS .025f
#define VEGETATION_TRUNK_TOP .5f
#define VEGETATION_CROWN_MIDDLE .65f
#define VEGETATION_CROWN_RADIUS .35f

/**
 * @brief A tree that a query finds, and where it stands in the vegetation's lists.
 */
typedef void (*VegetationNearFunc)(const VegetationTree *tree, void *data);

/**
 * @brief Files every placed tree by the cell of the ground it stands in, so that `Vegetation_Near` finds those about
 * a point without reading the rest. Made once, after the trees are placed, and freed with them.
 */
void Vegetation_Index(Vegetation *vegetation);

/**
 * @return The height of the highest treetop of the indexed trees, or negative infinity where there are none: nothing
 * above it meets a tree, and `Vegetation_Near` finds none for a point and radius that are wholly above it.
 */
float Vegetation_Top(const Vegetation *vegetation);

/**
 * @brief Frees the grid that `Vegetation_Index` made, and no more.
 */
void Vegetation_Unindex(Vegetation *vegetation);

/**
 * @brief Calls the function for each tree whose plan stands within the radius of the point, and a little more: a
 * cell's worth, which the caller's own test then tightens. A tree whose crown is clear above the point's height is
 * none the less included, for the caller to say.
 */
void Vegetation_Near(const Vegetation *vegetation, const Vec3 point, float radius, VegetationNearFunc func, void *data);
