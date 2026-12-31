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

#include "bg_hedges.h"
#include "bg_vegetation.h"

const char *const hedgeModels[HEDGE_NUM_MODELS] = {
  "models/mapobjects/bushes/bush1/bush1",
  "models/mapobjects/bushes/bush2/bush2",
  "models/mapobjects/bushes/bush3/bush3",
  "models/mapobjects/bushes/bush4/bush4",
  "models/mapobjects/stonewall/wall1",
  "models/mapobjects/stonewall/wall2",
  "models/mapobjects/stonewall/wall3",
  "models/mapobjects/stonewall/wall4",
  "models/mapobjects/stonewall/wall-end",
};

/**
 * @brief How high above the ground the world's highest point may be, from which a piece's foot is traced down, and how
 * far below.
 */
#define HEDGE_TRACE_TOP 4096.f
#define HEDGE_TRACE_BOTTOM -4096.f

/**
 * @brief The cosine of the steepest ground that a hedge stands on.
 */
#define HEDGE_STEEPEST .6f

/**
 * @return The little-endian 32-bit value at `p`.
 */
static uint32_t Hedges_ReadU32(const byte *p) {
  return p[0] | (p[1] << 8) | (p[2] << 16) | ((uint32_t) p[3] << 24);
}

/**
 * @return The little-endian float at `p`.
 */
static float Hedges_ReadFloat(const byte *p) {
  const uint32_t bits = Hedges_ReadU32(p);
  float f;
  memcpy(&f, &bits, sizeof(f));
  return f;
}

/**
 * @brief The state of a hash from a segment's ends and an index along it, so that a piece is placed the same wherever
 * its segment is found in the file.
 */
static uint64_t Hedges_Seed(const HedgeSegment *s, int32_t i) {
  uint32_t bits[4];
  memcpy(&bits[0], &s->a.x, 4), memcpy(&bits[1], &s->a.y, 4), memcpy(&bits[2], &s->b.x, 4), memcpy(&bits[3], &s->b.y, 4);
  uint64_t h = Vegetation_Mix64(0x4845444745ull);
  for (int32_t k = 0; k < 4; k++) {
    h = Vegetation_Mix64(h ^ bits[k]) + 0x9e3779b97f4a7c15ull;
  }
  return Vegetation_Mix64(h ^ (uint64_t) i);
}

/**
 * @brief Stands a piece on the ground at the point, if the ground there is one that it may stand on.
 */
static bool Hedges_Stand(const HedgesImports *imports, Vec2 point, float yaw, float scale, HedgeModel model, HedgePiece *out) {

  const Vec3 top = MakeVec3(point.x, point.y, HEDGE_TRACE_TOP);
  const Vec3 bottom = MakeVec3(point.x, point.y, HEDGE_TRACE_BOTTOM);

  const CollisionTrace tr = imports->trace(top, bottom, Box3_Zero(), 0, CONTENTS_MASK_SOLID);
  if (tr.fraction >= 1.f || tr.startSolid || tr.plane.normal.z < HEDGE_STEEPEST) {
    return false;
  }

  *out = (HedgePiece) { .origin = tr.end, .yaw = yaw, .scale = scale, .model = model };
  return true;
}

/**
 * @brief Places a hedge along a segment: bushes a metre or so apart, each a little off the line, turned and sized at
 * random, of one of four kinds.
 */
static void Hedges_PlaceBushes(const HedgesImports *imports, const HedgeSegment *s, HedgePiece *pieces, int32_t *count,
                               int32_t capacity) {

  const Vec2 d = Vec2_Subtract(s->b, s->a);
  const float length = Vec2_Length(d);
  if (length < .1f) {
    return;
  }

  const Vec2 dir = Vec2_Scale(d, 1.f / length), side = MakeVec2(-dir.y, dir.x);

  uint64_t state = Hedges_Seed(s, 0);

  for (float at = .5f * HEDGE_SPACING_MIN; at < length; ) {

    const float spacing = HEDGE_SPACING_MIN + (HEDGE_SPACING_MAX - HEDGE_SPACING_MIN) * Vegetation_SplitMix(&state);
    const float offset = HEDGE_OFFSET * (2.f * Vegetation_SplitMix(&state) - 1.f);
    const float yaw = 360.f * Vegetation_SplitMix(&state);
    const float scale = HEDGE_SIZE_MIN + (HEDGE_SIZE_MAX - HEDGE_SIZE_MIN) * Vegetation_SplitMix(&state);
    const HedgeModel model = (HedgeModel) Mini((int32_t) (4.f * Vegetation_SplitMix(&state)), 3);

    const Vec2 point = Vec2_Add(Vec2_Add(s->a, Vec2_Scale(dir, at)), Vec2_Scale(side, offset));

    if (*count < capacity && Hedges_Stand(imports, point, yaw, scale, model, &pieces[*count])) {
      (*count)++;
    }

    at += spacing;
  }
}

/**
 * @brief Places a wall along a segment: pieces of wall end to end, each of one of three kinds, and an end at each end.
 */
static void Hedges_PlaceWall(const HedgesImports *imports, const HedgeSegment *s, HedgePiece *pieces, int32_t *count,
                             int32_t capacity) {

  const Vec2 d = Vec2_Subtract(s->b, s->a);
  const float length = Vec2_Length(d);
  if (length < HEDGE_WALL_LENGTH * .5f) {
    return;
  }

  const Vec2 dir = Vec2_Scale(d, 1.f / length);
  const float yaw = Degrees(atan2f(dir.y, dir.x));

  uint64_t state = Hedges_Seed(s, 0);

  // pieces stretched a little, to fill the length
  const int32_t n = Maxi(1, (int32_t) roundf((length - 2.f * HEDGE_WALL_END_LENGTH) / HEDGE_WALL_LENGTH));
  const float piece = (length - 2.f * HEDGE_WALL_END_LENGTH) / n;
  const float scale = piece / HEDGE_WALL_LENGTH;

  for (int32_t i = -1; i <= n; i++) {

    const bool end = i < 0 || i == n;
    const float at = end ? (i < 0 ? .5f * HEDGE_WALL_END_LENGTH : length - .5f * HEDGE_WALL_END_LENGTH)
                         : HEDGE_WALL_END_LENGTH + (i + .5f) * piece;

    // the tumbled piece, wall4, one in ten, and wall1 to wall3 for the rest
    const float pick = Vegetation_SplitMix(&state);
    const HedgeModel model = end ? HEDGE_MODEL_WALL_END
                                 : pick < .1f ? HEDGE_MODEL_WALL4
                                              : (HedgeModel) (HEDGE_MODEL_WALL1 + Mini((int32_t) (3.f * (pick - .1f) / .9f), 2));

    const float turn = (i == n) ? 180.f : 0.f;

    if (*count < capacity && Hedges_Stand(imports, Vec2_Add(s->a, Vec2_Scale(dir, at)), yaw + turn, end ? 1.f : scale, model, &pieces[*count])) {
      (*count)++;
    }
  }
}

/**
 * @see bg_hedges.h
 */
Hedges *Hedges_Load(const void *data, size_t size, const HedgesImports *imports) {

  const byte *p = data;
  if (size < 8 || Hedges_ReadU32(p) != HEDGES_VERSION) {
    return NULL;
  }

  const int32_t count = (int32_t) Hedges_ReadU32(p + 4);
  if (count <= 0 || size < 8 + (size_t) count * 17) {
    return NULL;
  }

  // the most that a segment may hold, by its length
  HedgeSegment *segments = imports->allocate(count * sizeof(HedgeSegment));
  int64_t capacity = 0;
  float metres = 0.f;

  for (int32_t i = 0; i < count; i++) {
    const byte *q = p + 8 + (size_t) i * 17;
    segments[i] = (HedgeSegment) {
      .a = MakeVec2(Hedges_ReadFloat(q), Hedges_ReadFloat(q + 4)),
      .b = MakeVec2(Hedges_ReadFloat(q + 8), Hedges_ReadFloat(q + 12)),
      .kind = (HedgeKind) q[16],
    };
    const float length = Vec2_Distance(segments[i].a, segments[i].b);
    if (segments[i].kind == HEDGE_BUSHES) {
      capacity += (int64_t) (length / (.5f * (HEDGE_SPACING_MIN + HEDGE_SPACING_MAX))) + 2;
      metres += length;
    } else if (segments[i].kind == HEDGE_WALL) {
      capacity += (int64_t) (length / HEDGE_WALL_LENGTH) + 4;
      metres += length;
    }
  }

  Hedges *hedges = imports->allocate(sizeof(Hedges));
  *hedges = (Hedges) { .numSegments = count, .metres = metres };

  if (capacity > 0) {
    hedges->pieces = imports->allocate(capacity * sizeof(HedgePiece));

    for (int32_t i = 0; i < count; i++) {
      const HedgeSegment *s = &segments[i];
      if (s->kind == HEDGE_BUSHES) {
        Hedges_PlaceBushes(imports, s, hedges->pieces, &hedges->numPieces, (int32_t) capacity);
      } else if (s->kind == HEDGE_WALL) {
        Hedges_PlaceWall(imports, s, hedges->pieces, &hedges->numPieces, (int32_t) capacity);
      }
    }
  }

  imports->deallocate(segments);
  return hedges;
}

/**
 * @see bg_hedges.h
 */
void Hedges_Free(Hedges *hedges, const HedgesImports *imports) {

  if (hedges) {
    if (hedges->pieces) {
      imports->deallocate(hedges->pieces);
    }
    imports->deallocate(hedges);
  }
}

/**
 * @see bg_hedges.h
 */
uint64_t Hedges_Hash(const Hedges *hedges) {

  uint64_t h = 0;
  for (int32_t i = 0; i < hedges->numPieces; i++) {
    const HedgePiece *piece = &hedges->pieces[i];
    uint32_t bits[3];
    memcpy(&bits[0], &piece->origin.x, 4), memcpy(&bits[1], &piece->origin.y, 4), memcpy(&bits[2], &piece->origin.z, 4);
    h = Vegetation_Mix64(h ^ bits[0] ^ ((uint64_t) bits[1] << 21) ^ ((uint64_t) bits[2] << 42) ^ (uint64_t) piece->model) + 0x9e3779b97f4a7c15ull;
  }
  return h;
}
