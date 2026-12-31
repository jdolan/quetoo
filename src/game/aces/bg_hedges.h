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

/**
 * @file
 * @brief The hedges and stone walls along the fields' borders: where each bush and each piece of wall stands, from the
 * segments that `terrainfu` cuts (`charts/<map>/borders.dat`), by one code, so that the client game that draws them and a
 * game that may later let aircraft strike them have the same to the last. It holds nothing of the renderer: what it reads
 * of the engine it is given, so that a test may run it.
 */

/**
 * @brief The file's version and its layout, as `terrainfu`'s `borders.write_borders_dat` writes it: the version and then the
 * count of segments as 32-bit integers, then each segment's four 32-bit floats, `x1 y1 x2 y2`, in world units with y to
 * the north, and its kind as a byte, all little endian.
 */
#define HEDGES_VERSION 1

/**
 * @brief What a segment is: a border that has none, a hedge of bushes, or a dry stone wall.
 */
typedef enum {
  HEDGE_NONE,
  HEDGE_BUSHES,
  HEDGE_WALL
} HedgeKind;

typedef struct {
  Vec2 a, b;
  HedgeKind kind;
} HedgeSegment;

/**
 * @brief The models that stand along a border, which the client game draws each as its own instances: four bushes, four
 * pieces of wall and its end.
 */
typedef enum {
  HEDGE_MODEL_BUSH1,
  HEDGE_MODEL_BUSH2,
  HEDGE_MODEL_BUSH3,
  HEDGE_MODEL_BUSH4,
  HEDGE_MODEL_WALL1,
  HEDGE_MODEL_WALL2,
  HEDGE_MODEL_WALL3,
  HEDGE_MODEL_WALL4,
  HEDGE_MODEL_WALL_END,
  HEDGE_MODEL_HEDGE1, // the three variants of a piece of hedge: drawn far, and near by the model `hedgeNearModels` names
  HEDGE_MODEL_HEDGE2,
  HEDGE_MODEL_HEDGE3,
  HEDGE_NUM_MODELS
} HedgeModel;

/**
 * @brief The models' names, by `HedgeModel`.
 */
extern const char *const hedgeModels[HEDGE_NUM_MODELS];

/**
 * @brief The model that a model is drawn as within `HEDGE_NEAR_DISTANCE` of the camera, over its own, which holds the
 * same core, or `NULL` for a model with none.
 */
extern const char *const hedgeNearModels[HEDGE_NUM_MODELS];

/**
 * @brief How a hedge is made: of bushes, or of the pieces of hedge, each upright, 2.3 m high.
 */
typedef enum {
  HEDGE_STYLE_BUSHES,
  HEDGE_STYLE_PIECES,
} HedgeStyle;

/**
 * @brief The distance, in metres, within which a piece of hedge is drawn as its near model.
 */
#define HEDGE_NEAR_DISTANCE 60.f

/**
 * @brief The spacing of the pieces of a hedge, in metres, for a piece standing upright 1.65 m wide and 2.3 m high, and how much
 * taller or shorter than its model one may be, as a share.
 */
#define HEDGE_PIECE_SPACING_MIN 1.0f
#define HEDGE_PIECE_SPACING_MAX 1.2f
#define HEDGE_PIECE_SIZE .15f

/**
 * @brief The spacing of a row of bushes, in metres, from the least to the most, and the most that one is set to either side
 * of the line and may vary in size, as the share of its model's.
 */
#define HEDGE_SPACING_MIN 1.f
#define HEDGE_SPACING_MAX 1.4f
#define HEDGE_OFFSET .2f
#define HEDGE_SIZE_MIN .8f
#define HEDGE_SIZE_MAX 1.3f

/**
 * @brief The length of a piece of wall, in metres, and of its end.
 */
#define HEDGE_WALL_LENGTH 8.f
#define HEDGE_WALL_END_LENGTH 2.f

/**
 * @brief One bush or piece of wall as it was placed: where its foot stands, its yaw in degrees, which turns its model about
 * its up and its length along the line for a wall, and the scale of its model.
 */
typedef struct {
  Vec3 origin;
  float yaw, pitch, scale; // the pitch is 0 for a hedge, which stands upright
  HedgeModel model;
} HedgePiece;

/**
 * @brief The edge, in metres, of the cells that the hedges are placed and drawn in, as the player comes near them: a map of
 * Cappy's size holds some 470,000 bushes, whose placing, a trace to the ground for each, is not done all at once. The cell is
 * small, so that a hedge's near pieces are drawn in the few cells within `HEDGE_NEAR_DISTANCE`.
 */
#define HEDGE_CELL 64.f

/**
 * @brief The length, in metres, of a run of a hedge, which is placed whole by a hash of its own, so that a cell places
 * the same bushes whatever else is placed.
 */
#define HEDGE_RUN 16.f

/**
 * @brief A part of a segment that is placed as one: a run of bushes, or a piece of wall.
 */
typedef struct {
  int64_t key; // the cell that the run's middle stands in
  int32_t segment;
  int32_t run;
} HedgeRun;

/**
 * @brief The level's hedges: the segments, and their runs sorted by the cell they stand in.
 */
typedef struct {
  HedgeSegment *segments;
  int32_t numSegments;
  HedgeRun *runs;
  int32_t numRuns;
  float metres; // the length of hedge and wall, for the report
  float top; // the height that the ground is traced down from: the underside of the map's sky, once one is found
} Hedges;

/**
 * @brief What the placement reads of the engine.
 */
typedef struct {
  /**
   * @brief Traces the world alone, as `Cm_BoxTrace` does.
   */
  CollisionTrace (*trace)(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents);

  void *(*allocate)(size_t size);
  void (*deallocate)(void *p);
} HedgesImports;

/**
 * @brief Reads a borders file's segments, and sorts what is to be placed along them into the cells that it stands in.
 * Nothing is placed yet.
 * @return The hedges, or `NULL` if the data is not a borders file of this version, or empty. Freed by `Hedges_Free`.
 */
Hedges *Hedges_Load(const void *data, size_t size, const HedgesImports *imports);

/**
 * @brief Frees what `Hedges_Load` made.
 */
void Hedges_Free(Hedges *hedges, const HedgesImports *imports);

/**
 * @return The key of the cell that the point stands in.
 */
int64_t Hedges_CellKey(int32_t cx, int32_t cy);

/**
 * @brief Places the bushes and the pieces of wall that stand in a cell, on the ground beneath them. A place with no ground, or
 * on a slope too steep to hold a hedge, has none.
 * @param cx The cell's index east, a multiple of `HEDGE_CELL` from the origin, and `cy` its index north.
 * @param out Room for `max` pieces.
 * @return The number placed.
 */
int32_t Hedges_PlaceCell(Hedges *hedges, const HedgesImports *imports, int32_t cx, int32_t cy, HedgeStyle style, HedgePiece *out, int32_t max);

/**
 * @return A hash of the pieces placed in the cells from `lo` to `hi` inclusive, which a client and a server compare.
 */
uint64_t Hedges_Hash(Hedges *hedges, const HedgesImports *imports, int32_t loX, int32_t loY, int32_t hiX, int32_t hiY, HedgeStyle style);
