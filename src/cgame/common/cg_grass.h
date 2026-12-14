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

/**
 * @file
 * @brief The parts of `misc_grass` and `misc_vegetation` that need no renderer, level or client: the
 * seeded sequence, the density mask, the grass tiles' hashing and placement, and the budget of time
 * that building them is held to. They are here, apart from the entities, so that a test may run them.
 */

/**
 * @brief The grass's tiles, which are squares of this many metres, anchored at the world origin.
 */
#define GRASS_TILE_METRES 64.f

/**
 * @return The finished value of the splitmix64 generator for `z`, which is a good hash of it.
 */
static inline uint64_t Cg_Mix64(uint64_t z) {

  z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ull;
  z = (z ^ (z >> 27)) * 0x94d049bb133111ebull;

  return z ^ (z >> 31);
}

/**
 * @return The next number of the sequence `state`, from 0 to 1, by splitmix64.
 */
static inline float Cg_SplitMix(uint64_t *state) {
  return (float) (Cg_Mix64(*state += 0x9e3779b97f4a7c15ull) >> 40) / (float) (1ull << 24);
}

/**
 * @return The mask's value, from 0 to 1, at `fx` east and `fy` north across its extent, between its
 * pixels. Its top row lies to the north, and its corner pixels' centers on the extent's corners.
 */
static inline float Cg_MaskSample(const byte *mask, int32_t w, int32_t h, float fx, float fy) {

  const float px = Clampf(fx, 0.f, 1.f) * (w - 1);
  const float py = Clampf(1.f - fy, 0.f, 1.f) * (h - 1);

  const int32_t x0 = (int32_t) px, y0 = (int32_t) py;
  const int32_t x1 = Mini(x0 + 1, w - 1), y1 = Mini(y0 + 1, h - 1);

  #define MASK(x, y) (mask[(y) * w + (x)] / 255.f)

  const float top = Mixf(MASK(x0, y0), MASK(x1, y0), px - x0);
  const float bottom = Mixf(MASK(x0, y1), MASK(x1, y1), px - x0);

  #undef MASK

  return Mixf(top, bottom, py - y0);
}

/**
 * @return The seed of the tile at `tx`, `ty`: the same for a tile each time it comes back into range,
 * and unlike its neighbours'.
 */
static inline uint64_t Cg_GrassHash(uint64_t seed, int32_t tx, int32_t ty) {

  const uint64_t key = ((uint64_t) (uint32_t) tx << 32) | (uint32_t) ty;

  return Cg_Mix64(Cg_Mix64(seed + 0x9e3779b97f4a7c15ull) ^ key);
}

/**
 * @return The tile, along one axis, that the coordinate lies in.
 */
static inline int32_t Cg_GrassTile(float coordinate, float tileSize) {
  return (int32_t) floorf(coordinate / tileSize);
}

/**
 * @return The distance from the point to the tile at `tx`, `ty`, in the plane, or 0 inside it.
 */
static inline float Cg_GrassTileDistance(int32_t tx, int32_t ty, float tileSize, const Vec2 point) {

  const float dx = Maxf(Maxf(tx * tileSize - point.x, point.x - (tx + 1) * tileSize), 0.f);
  const float dy = Maxf(Maxf(ty * tileSize - point.y, point.y - (ty + 1) * tileSize), 0.f);

  return hypotf(dx, dy);
}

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
   * @brief The clump's yaw in degrees, its height as a fraction of the range, its brightness as one,
   * and the model that it takes as a fraction, from 0 to 1, of the models.
   */
  float yaw, height, tint, pick;
} CGameGrassSample;

/**
 * @return The `index`th try of the tile at `tx`, `ty`, which is split into `cells` by `cells` squares,
 * each holding one try at a random point. Each is drawn from a stream of its own, so that any may be
 * found without the others.
 */
static inline CGameGrassSample Cg_GrassSample(uint64_t seed, int32_t tx, int32_t ty, int32_t index, int32_t cells,
                                              float tileSize) {

  uint64_t state = Cg_Mix64(Cg_GrassHash(seed, tx, ty) + (uint64_t) index * 0x9e3779b97f4a7c15ull);

  const float cell = tileSize / cells;
  const float fx = Cg_SplitMix(&state), fy = Cg_SplitMix(&state);

  return (CGameGrassSample) {
    .point = MakeVec2(tx * tileSize + (index % cells + fx) * cell, ty * tileSize + (index / cells + fy) * cell),
    .chance = Cg_SplitMix(&state),
    .yaw = Cg_SplitMix(&state) * 360.f,
    .height = Cg_SplitMix(&state),
    .tint = Cg_SplitMix(&state),
    .pick = Cg_SplitMix(&state),
  };
}

/**
 * @brief The time that building grass may take in a frame, which the traces that find the ground are
 * the cost of. The builder charges it with what each step took, and stops once it is spent.
 */
typedef struct {

  /**
   * @brief The time the frame is allowed, and the time spent, in nanoseconds.
   */
  uint64_t limit, spent;

  /**
   * @brief The tries made this frame, and the steps that were charged.
   */
  int32_t tries, steps;
} CGameGrassBudget;

/**
 * @brief Starts a frame's budget.
 */
static inline void Cg_GrassBudgetBegin(CGameGrassBudget *budget, uint64_t limit) {
  *budget = (CGameGrassBudget) { .limit = limit };
}

/**
 * @brief Charges a step of `tries` traces that took `nanoseconds`.
 */
static inline void Cg_GrassBudgetCharge(CGameGrassBudget *budget, uint64_t nanoseconds, int32_t tries) {
  budget->spent += nanoseconds;
  budget->tries += tries;
  budget->steps++;
}

/**
 * @return True if there is time left for another step. The first step of a frame is always allowed,
 * even of a budget of none, so that grass is built, however slowly, and never stalls.
 */
static inline bool Cg_GrassBudgetAllows(const CGameGrassBudget *budget) {
  return budget->steps == 0 || budget->spent < budget->limit;
}

/**
 * @return The point `lead` seconds ahead of the camera, at the speed it has gone since the last frame,
 * but no further than `maxLead`, so that a jump of the view, as a teleport is, does not reach far.
 */
static inline Vec2 Cg_GrassAhead(const Vec2 origin, const Vec2 previous, float seconds, float lead, float maxLead) {

  if (seconds <= 0.f) {
    return origin;
  }

  Vec2 ahead = Vec2_Scale(Vec2_Subtract(origin, previous), lead / seconds);
  const float length = Vec2_Length(ahead);

  if (length > maxLead) {
    ahead = Vec2_Scale(ahead, maxLead / length);
  }

  return Vec2_Add(origin, ahead);
}
