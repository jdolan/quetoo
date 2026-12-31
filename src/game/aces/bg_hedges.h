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
  HEDGE_NUM_MODELS
} HedgeModel;

/**
 * @brief The models' names, by `HedgeModel`.
 */
extern const char *const hedgeModels[HEDGE_NUM_MODELS];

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
  float yaw, scale;
  HedgeModel model;
} HedgePiece;

/**
 * @brief The level's hedges.
 */
typedef struct {
  HedgePiece *pieces;
  int32_t numPieces;
  int32_t numSegments;
  float metres; // the length of hedge and wall, for the report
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
 * @brief Reads a borders file's segments, and places along them every bush and piece of wall, standing on the ground
 * beneath them. A segment with no ground beneath it, or on a slope too steep to hold a hedge, places none there.
 * @return The hedges, or `NULL` if the data is not a borders file of this version, or empty. Freed by `Hedges_Free`.
 */
Hedges *Hedges_Load(const void *data, size_t size, const HedgesImports *imports);

/**
 * @brief Frees what `Hedges_Load` made.
 */
void Hedges_Free(Hedges *hedges, const HedgesImports *imports);

/**
 * @return A hash of the placed pieces, which a client and a server compare.
 */
uint64_t Hedges_Hash(const Hedges *hedges);
