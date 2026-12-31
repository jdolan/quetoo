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
  "models/mapobjects/hedge/hedge-far",
};

const char *const hedgeNearModels[HEDGE_NUM_MODELS] = {
  [HEDGE_MODEL_HEDGE] = "models/mapobjects/hedge/hedge-near",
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

  *out = (HedgePiece) { .origin = tr.end, .yaw = yaw, .pitch = 0.f, .scale = scale, .model = model };
  return true;
}

/**
 * @return The wall's pieces along a segment of this length: those between its two ends, and the length of each.
 */
static int32_t Hedges_WallPieces(float length, float *piece) {

  const int32_t n = Maxi(1, (int32_t) roundf((length - 2.f * HEDGE_WALL_END_LENGTH) / HEDGE_WALL_LENGTH));
  *piece = (length - 2.f * HEDGE_WALL_END_LENGTH) / n;
  return n;
}

/**
 * @return The number of runs that a segment is placed in: of bushes, so many metres of hedge each, and of wall, a piece each
 * and an end at either end.
 */
static int32_t Hedges_NumRuns(const HedgeSegment *s) {

  const float length = Vec2_Distance(s->a, s->b);

  if (s->kind == HEDGE_BUSHES) {
    return length < .1f ? 0 : (int32_t) ceilf(length / HEDGE_RUN);
  }

  if (s->kind == HEDGE_WALL && length >= HEDGE_WALL_LENGTH * .5f) {
    float piece;
    return Hedges_WallPieces(length, &piece) + 2;
  }

  return 0;
}

/**
 * @return The point `at` metres along the segment, and the unit vector along it.
 */
static Vec2 Hedges_Along(const HedgeSegment *s, float at, Vec2 *dir) {

  const Vec2 d = Vec2_Subtract(s->b, s->a);
  const float length = Vec2_Length(d);
  *dir = Vec2_Scale(d, 1.f / length);
  return Vec2_Add(s->a, Vec2_Scale(*dir, at));
}

/**
 * @return The middle of a run, in the world, for the cell it stands in.
 */
static Vec2 Hedges_RunMiddle(const HedgeSegment *s, int32_t run) {

  const float length = Vec2_Distance(s->a, s->b);
  Vec2 dir;

  if (s->kind == HEDGE_BUSHES) {
    return Hedges_Along(s, Minf(length, (run + .5f) * HEDGE_RUN), &dir);
  }

  float piece;
  const int32_t n = Hedges_WallPieces(length, &piece);
  const float at = run == 0 ? .5f * HEDGE_WALL_END_LENGTH
                 : run == n + 1 ? length - .5f * HEDGE_WALL_END_LENGTH
                 : HEDGE_WALL_END_LENGTH + (run - .5f) * piece;
  return Hedges_Along(s, at, &dir);
}

/**
 * @brief Places a run of pieces of hedge, 1.6 to 1.8 m apart along the line, each turned to it with either end forward and
 * tilted to the ground along it: the ground is traced at each end of the piece, and the piece stands between them.
 */
static void Hedges_PlacePieces(const HedgesImports *imports, const HedgeSegment *s, int32_t run, HedgePiece *pieces, int32_t *count,
                               int32_t capacity) {

  const float length = Vec2_Distance(s->a, s->b);
  Vec2 dir;
  Hedges_Along(s, 0.f, &dir);

  uint64_t state = Hedges_Seed(s, run);
  const float end = Minf(length, (run + 1) * HEDGE_RUN);

  for (float at = run * HEDGE_RUN + HEDGE_PIECE_SPACING_MAX * Vegetation_SplitMix(&state); at < end; ) {

    const float spacing = HEDGE_PIECE_SPACING_MIN + (HEDGE_PIECE_SPACING_MAX - HEDGE_PIECE_SPACING_MIN) * Vegetation_SplitMix(&state);
    const bool flip = Vegetation_SplitMix(&state) < .5f;

    const Vec2 middle = Vec2_Add(s->a, Vec2_Scale(dir, at));
    const Vec2 tail = Vec2_Subtract(middle, Vec2_Scale(dir, HEDGE_PIECE_HALF));
    const Vec2 head = Vec2_Add(middle, Vec2_Scale(dir, HEDGE_PIECE_HALF));

    HedgePiece a, b;
    if (*count < capacity
        && Hedges_Stand(imports, tail, 0.f, 1.f, HEDGE_MODEL_HEDGE, &a)
        && Hedges_Stand(imports, head, 0.f, 1.f, HEDGE_MODEL_HEDGE, &b)) {

      const float rise = b.origin.z - a.origin.z;
      const float yaw = Degrees(atan2f(dir.y, dir.x));

      pieces[(*count)++] = (HedgePiece) {
        .origin = Vec3_Scale(Vec3_Add(a.origin, b.origin), .5f),
        .yaw = flip ? yaw + 180.f : yaw,
        .pitch = Degrees(atan2f(flip ? rise : -rise, 2.f * HEDGE_PIECE_HALF)),
        .scale = 1.f,
        .model = HEDGE_MODEL_HEDGE,
      };
    }

    at += spacing;
  }
}

/**
 * @brief Places a run of bushes: from the run's start a metre or so apart, each a little off the line, turned and sized at
 * random, of one of four kinds. The run has a hash of its own.
 */
static void Hedges_PlaceBushes(const HedgesImports *imports, const HedgeSegment *s, int32_t run, HedgePiece *pieces, int32_t *count,
                               int32_t capacity) {

  const float length = Vec2_Distance(s->a, s->b);
  Vec2 dir;
  Hedges_Along(s, 0.f, &dir);
  const Vec2 side = MakeVec2(-dir.y, dir.x);

  uint64_t state = Hedges_Seed(s, run);

  const float end = Minf(length, (run + 1) * HEDGE_RUN);

  for (float at = run * HEDGE_RUN + HEDGE_SPACING_MAX * Vegetation_SplitMix(&state); at < end; ) {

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
 * @brief Places a piece of a wall, or an end of it. Its piece is picked by a hash of the run.
 */
static void Hedges_PlaceWall(const HedgesImports *imports, const HedgeSegment *s, int32_t run, HedgePiece *pieces, int32_t *count,
                             int32_t capacity) {

  const float length = Vec2_Distance(s->a, s->b);
  float piece;
  const int32_t n = Hedges_WallPieces(length, &piece);

  Vec2 dir;
  const Vec2 point = Hedges_Along(s, 0.f, &dir);
  (void) point;

  const bool end = run == 0 || run == n + 1;
  const float yaw = Degrees(atan2f(dir.y, dir.x)) + (run == n + 1 ? 180.f : 0.f);

  uint64_t state = Hedges_Seed(s, run);
  const float pick = Vegetation_SplitMix(&state);

  // the tumbled piece, wall4, one in ten, and wall1 to wall3 for the rest
  const HedgeModel model = end ? HEDGE_MODEL_WALL_END
                           : pick < .1f ? HEDGE_MODEL_WALL4
                                        : (HedgeModel) (HEDGE_MODEL_WALL1 + Mini((int32_t) (3.f * (pick - .1f) / .9f), 2));

  if (*count < capacity && Hedges_Stand(imports, Hedges_RunMiddle(s, run), yaw, end ? 1.f : piece / HEDGE_WALL_LENGTH, model, &pieces[*count])) {
    (*count)++;
  }
}

static int Hedges_Compare(const void *a, const void *b) {
  const HedgeRun *ra = a, *rb = b;
  return ra->key < rb->key ? -1 : ra->key > rb->key ? 1 : ra->segment != rb->segment ? ra->segment - rb->segment : ra->run - rb->run;
}

/**
 * @see bg_hedges.h
 */
int64_t Hedges_CellKey(int32_t cx, int32_t cy) {
  return ((int64_t) (cx + 32768) << 16) | (int64_t) (cy + 32768);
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

  Hedges *hedges = imports->allocate(sizeof(Hedges));
  *hedges = (Hedges) { .numSegments = count };
  hedges->segments = imports->allocate(count * sizeof(HedgeSegment));

  int64_t runs = 0;
  for (int32_t i = 0; i < count; i++) {
    const byte *q = p + 8 + (size_t) i * 17;
    hedges->segments[i] = (HedgeSegment) {
      .a = MakeVec2(Hedges_ReadFloat(q), Hedges_ReadFloat(q + 4)),
      .b = MakeVec2(Hedges_ReadFloat(q + 8), Hedges_ReadFloat(q + 12)),
      .kind = (HedgeKind) q[16],
    };
    const HedgeSegment *s = &hedges->segments[i];
    const int32_t n = Hedges_NumRuns(s);
    runs += n;
    hedges->metres += n ? Vec2_Distance(s->a, s->b) : 0.f;
  }

  hedges->runs = imports->allocate(Maxi((int32_t) runs, 1) * sizeof(HedgeRun));

  for (int32_t i = 0; i < count; i++) {
    const HedgeSegment *s = &hedges->segments[i];
    const int32_t n = Hedges_NumRuns(s);
    for (int32_t r = 0; r < n; r++) {
      const Vec2 m = Hedges_RunMiddle(s, r);
      hedges->runs[hedges->numRuns++] = (HedgeRun) {
        .key = Hedges_CellKey((int32_t) floorf(m.x / HEDGE_CELL), (int32_t) floorf(m.y / HEDGE_CELL)),
        .segment = i,
        .run = r,
      };
    }
  }

  qsort(hedges->runs, hedges->numRuns, sizeof(HedgeRun), Hedges_Compare);
  return hedges;
}

/**
 * @see bg_hedges.h
 */
void Hedges_Free(Hedges *hedges, const HedgesImports *imports) {

  if (hedges) {
    imports->deallocate(hedges->runs);
    imports->deallocate(hedges->segments);
    imports->deallocate(hedges);
  }
}

/**
 * @see bg_hedges.h
 */
int32_t Hedges_PlaceCell(const Hedges *hedges, const HedgesImports *imports, int32_t cx, int32_t cy, HedgeStyle style, HedgePiece *out, int32_t max) {

  const int64_t key = Hedges_CellKey(cx, cy);

  // the first run of the cell, by bisection
  int32_t lo = 0, hi = hedges->numRuns;
  while (lo < hi) {
    const int32_t mid = (lo + hi) / 2;
    if (hedges->runs[mid].key < key) {
      lo = mid + 1;
    } else {
      hi = mid;
    }
  }

  int32_t count = 0;
  for (int32_t i = lo; i < hedges->numRuns && hedges->runs[i].key == key; i++) {
    const HedgeSegment *s = &hedges->segments[hedges->runs[i].segment];
    if (s->kind == HEDGE_BUSHES) {
      (style == HEDGE_STYLE_PIECES ? Hedges_PlacePieces : Hedges_PlaceBushes)(imports, s, hedges->runs[i].run, out, &count, max);
    } else {
      Hedges_PlaceWall(imports, s, hedges->runs[i].run, out, &count, max);
    }
  }

  return count;
}

/**
 * @see bg_hedges.h
 */
uint64_t Hedges_Hash(const Hedges *hedges, const HedgesImports *imports, int32_t loX, int32_t loY, int32_t hiX, int32_t hiY, HedgeStyle style) {

  HedgePiece *pieces = imports->allocate(4096 * sizeof(HedgePiece));
  uint64_t h = 0;

  for (int32_t y = loY; y <= hiY; y++) {
    for (int32_t x = loX; x <= hiX; x++) {
      const int32_t n = Hedges_PlaceCell(hedges, imports, x, y, style, pieces, 4096);
      for (int32_t i = 0; i < n; i++) {
        uint32_t bits[3];
        memcpy(&bits[0], &pieces[i].origin.x, 4), memcpy(&bits[1], &pieces[i].origin.y, 4), memcpy(&bits[2], &pieces[i].origin.z, 4);
        h = Vegetation_Mix64(h ^ bits[0] ^ ((uint64_t) bits[1] << 21) ^ ((uint64_t) bits[2] << 42) ^ (uint64_t) pieces[i].model) + 0x9e3779b97f4a7c15ull;
      }
    }
  }

  imports->deallocate(pieces);
  return h;
}
