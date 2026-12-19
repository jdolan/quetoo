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
 * seeded sequence, the density mask, the grass tiles' hashing and placement. They are here, apart from the entities, so that a test may run them.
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
 * @brief The longest side, in pixels, that a `misc_grass`'s colour map is kept at. Its colours are
 * averaged over the ground a clump stands on, so a 4096 pixel map of a 16 km ground loses nothing the
 * grass shows, in a sixteenth of the memory.
 */
#define GRASS_COLORMAP_SIZE 1024

/**
 * @brief The size, in pixels, that an image of `w` by `h` is kept at as a colour map: its own if its
 * longer side is no more than `longest`, and otherwise scaled down to it, with the same proportions.
 */
static inline void Cg_ColorMapSize(int32_t w, int32_t h, int32_t longest, int32_t *outWidth, int32_t *outHeight) {

  if (Maxi(w, h) <= longest) {
    *outWidth = w;
    *outHeight = h;
    return;
  }

  const double scale = (double) longest / Maxi(w, h);

  *outWidth = Maxi(1, (int32_t) lround(w * scale));
  *outHeight = Maxi(1, (int32_t) lround(h * scale));
}

/**
 * @brief Averages an image of `w` by `h` pixels down to `dw` by `dh` RGB pixels, with a box filter: each
 * of the result's pixels is the mean of the source pixels it covers, the partly covered ones by their
 * share. The result is no larger than the source along either axis.
 * @param src The source's rows, `pitch` bytes apart, of pixels `stride` bytes apart, whose first three
 * bytes are red, green and blue, so that a decoded image need not be copied to be shrunk.
 * @param dst `dw * dh * 3` bytes, which this fills.
 */
static inline void Cg_ColorMapShrink(const byte *src, int32_t pitch, int32_t stride, int32_t w, int32_t h,
                                     byte *dst, int32_t dw, int32_t dh) {

  for (int32_t dy = 0; dy < dh; dy++) {

    const double y0 = (double) dy * h / dh, y1 = (double) (dy + 1) * h / dh;

    for (int32_t dx = 0; dx < dw; dx++) {

      const double x0 = (double) dx * w / dw, x1 = (double) (dx + 1) * w / dw;

      double sum[3] = { 0.0, 0.0, 0.0 }, weight = 0.0;

      for (int32_t y = (int32_t) y0; y < h && y < y1; y++) {

        const double wy = fmin(y + 1, y1) - fmax(y, y0);

        for (int32_t x = (int32_t) x0; x < w && x < x1; x++) {

          const double wx = fmin(x + 1, x1) - fmax(x, x0);
          const byte *pixel = src + (size_t) y * pitch + (size_t) x * stride;

          sum[0] += pixel[0] * wx * wy;
          sum[1] += pixel[1] * wx * wy;
          sum[2] += pixel[2] * wx * wy;
          weight += wx * wy;
        }
      }

      byte *out = dst + ((size_t) dy * dw + dx) * 3;
      for (int32_t c = 0; c < 3; c++) {
        out[c] = (byte) lround(sum[c] / weight);
      }
    }
  }
}

/**
 * @return The colour map's RGB, each from 0 to 1, at `fx` east and `fy` north across its extent,
 * between its pixels, laid out as the mask is: its top row lies to the north, and its corner pixels'
 * centers on the extent's corners.
 */
static inline Vec3 Cg_ColorMapSample(const byte *rgb, int32_t w, int32_t h, float fx, float fy) {

  const float px = Clampf(fx, 0.f, 1.f) * (w - 1);
  const float py = Clampf(1.f - fy, 0.f, 1.f) * (h - 1);

  const int32_t x0 = (int32_t) px, y0 = (int32_t) py;
  const int32_t x1 = Mini(x0 + 1, w - 1), y1 = Mini(y0 + 1, h - 1);

  #define PIXEL(x, y) MakeVec3(rgb[((y) * w + (x)) * 3] / 255.f, rgb[((y) * w + (x)) * 3 + 1] / 255.f, \
                               rgb[((y) * w + (x)) * 3 + 2] / 255.f)

  const Vec3 top = Vec3_Mix(PIXEL(x0, y0), PIXEL(x1, y0), px - x0);
  const Vec3 bottom = Vec3_Mix(PIXEL(x0, y1), PIXEL(x1, y1), px - x0);

  #undef PIXEL

  return Vec3_Mix(top, bottom, py - y0);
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
 * @brief The most squares a tile is split into along each axis.
 */
#define GRASS_MAX_CELLS 128

/**
 * @return The squares, along each axis, that a tile of `tileMetres` is split into, one try each, for
 * clumps `spacing` metres apart at the density. Above 1, the density packs the tries closer, by its
 * square root along each axis; at 1 or below, it thins them by chance instead, so that a lower density
 * keeps some of the same clumps as a higher one.
 */
static inline int32_t Cg_GrassCells(float tileMetres, float spacing, float density) {
  const float tries = tileMetres / spacing * sqrtf(density > 1.f ? density : 1.f);
  const int32_t cells = (int32_t) lroundf(tries);
  return cells < 1 ? 1 : (cells > GRASS_MAX_CELLS ? GRASS_MAX_CELLS : cells);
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
   * @brief The clump's yaw in degrees, its height as a fraction of the range, and its brightness as one.
   */
  float yaw, height, tint;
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
  };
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
