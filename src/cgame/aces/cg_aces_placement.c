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

#include "cg_aces_placement.h"
#include "bg_vegetation.h"

/**
 * @see cg_aces_placement.h
 */
void Cg_ColorMapSize(int32_t w, int32_t h, int32_t longest, int32_t *outWidth, int32_t *outHeight) {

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
 * @see cg_aces_placement.h
 */
void Cg_ColorMapShrink(const byte *src, int32_t pitch, int32_t stride, int32_t w, int32_t h,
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
 * @see cg_aces_placement.h
 */
Vec3 Cg_ColorMapSample(const byte *rgb, int32_t w, int32_t h, float fx, float fy) {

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
 * @see cg_aces_placement.h
 */
uint64_t Cg_GrassHash(uint64_t seed, int32_t tx, int32_t ty) {

  const uint64_t key = ((uint64_t) (uint32_t) tx << 32) | (uint32_t) ty;

  return Vegetation_Mix64(Vegetation_Mix64(seed + 0x9e3779b97f4a7c15ull) ^ key);
}

/**
 * @see cg_aces_placement.h
 */
int32_t Cg_GrassCells(float tileMetres, float spacing, float density) {
  const float tries = tileMetres / spacing * sqrtf(density > 1.f ? density : 1.f);
  const int32_t cells = (int32_t) lroundf(tries);
  return cells < 1 ? 1 : (cells > GRASS_MAX_CELLS ? GRASS_MAX_CELLS : cells);
}

/**
 * @see cg_aces_placement.h
 */
int32_t Cg_GrassTile(float coordinate, float tileSize) {
  return (int32_t) floorf(coordinate / tileSize);
}

/**
 * @see cg_aces_placement.h
 */
float Cg_GrassTileDistance(int32_t tx, int32_t ty, float tileSize, const Vec2 point) {

  const float dx = Maxf(Maxf(tx * tileSize - point.x, point.x - (tx + 1) * tileSize), 0.f);
  const float dy = Maxf(Maxf(ty * tileSize - point.y, point.y - (ty + 1) * tileSize), 0.f);

  return hypotf(dx, dy);
}

/**
 * @see cg_aces_placement.h
 */
CGameGrassSample Cg_GrassSample(uint64_t seed, int32_t tx, int32_t ty, int32_t index, int32_t cells,
                                              float tileSize) {

  uint64_t state = Vegetation_Mix64(Cg_GrassHash(seed, tx, ty) + (uint64_t) index * 0x9e3779b97f4a7c15ull);

  const float cell = tileSize / cells;
  const float fx = Vegetation_SplitMix(&state), fy = Vegetation_SplitMix(&state);

  return (CGameGrassSample) {
    .point = MakeVec2(tx * tileSize + (index % cells + fx) * cell, ty * tileSize + (index / cells + fy) * cell),
    .chance = Vegetation_SplitMix(&state),
    .yaw = Vegetation_SplitMix(&state) * 360.f,
    .height = Vegetation_SplitMix(&state),
    .tint = Vegetation_SplitMix(&state),
  };
}

/**
 * @see cg_aces_placement.h
 */
Vec2 Cg_GrassAhead(const Vec2 origin, const Vec2 previous, float seconds, float lead, float maxLead) {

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

/**
 * @see cg_aces_placement.h
 */
float Cg_GrassHeightScale(const Box3 *fields, int32_t numFields, const Vec2 point) {

  for (int32_t i = 0; i < numFields; i++) {
    if (point.x >= fields[i].mins.x && point.x <= fields[i].maxs.x &&
        point.y >= fields[i].mins.y && point.y <= fields[i].maxs.y) {
      return 1.f;
    }
  }

  return GRASS_UNMOWN_SCALE;
}

/**
 * @see cg_aces_placement.h
 */
bool Cg_ParseTerraces(const void *data, int64_t size, CGameTerraces *out) {

  if (size < (int64_t) sizeof(CGameTerracesHeader)) {
    return false;
  }

  CGameTerracesHeader header;
  memcpy(&header, data, sizeof(header));

  const int32_t numModels = LittleLong(header.numModels);
  const int32_t numTerraces = LittleLong(header.numTerraces);

  if (memcmp(header.magic, CG_TERRACES_MAGIC, sizeof(header.magic)) || LittleLong(header.version) != CG_TERRACES_VERSION ||
      numModels < 1 || numModels >= CG_TERRACES_NONE || numTerraces < 0 ||
      size != (int64_t) sizeof(header) + numModels * CG_TERRACES_NAME + (int64_t) numTerraces * (int64_t) sizeof(CGameTerrace)) {
    return false;
  }

  out->numModels = numModels;
  out->numTerraces = numTerraces;
  out->models = (const char *) data + sizeof(header);
  out->terraces = (const CGameTerrace *) (out->models + numModels * CG_TERRACES_NAME);

  for (int32_t i = 0; i < numModels; i++) {
    if (!memchr(out->models + i * CG_TERRACES_NAME, '\0', CG_TERRACES_NAME)) {
      return false;
    }
  }

  for (int32_t i = 0; i < numTerraces; i++) {
    const CGameTerrace *t = &out->terraces[i];
    if ((t->farModel != CG_TERRACES_NONE && t->farModel >= numModels) ||
        (t->nearModel != CG_TERRACES_NONE && t->nearModel >= numModels)) {
      return false;
    }

    // a list may be a server's: a NaN, or a number too large for its cell, would be undefined to make an int of
    const float at[] = { LittleFloat(t->x), LittleFloat(t->y), LittleFloat(t->z) };
    for (size_t j = 0; j < lengthof(at); j++) {
      if (!(fabsf(at[j]) <= MAX_WORLD_COORD)) {
        return false;
      }
    }
  }

  return true;
}

/**
 * @brief Orders references by model, then by cell, then by terrace.
 */
static int Cg_SortTerraces_compare(const void *a, const void *b) {

  const CGameTerraceRef *r = a, *s = b;

  if (r->model != s->model) {
    return r->model - s->model;
  }
  if (r->cx != s->cx) {
    return r->cx - s->cx;
  }
  if (r->cy != s->cy) {
    return r->cy - s->cy;
  }
  return r->terrace - s->terrace;
}

/**
 * @see cg_aces_placement.h
 */
int32_t Cg_SortTerraces(const CGameTerraces *terraces, bool isNear, float cell, CGameTerraceRef *refs) {

  int32_t count = 0;

  for (int32_t i = 0; i < terraces->numTerraces; i++) {
    const CGameTerrace *t = &terraces->terraces[i];
    const byte model = isNear ? t->nearModel : t->farModel;

    if (model != CG_TERRACES_NONE) {
      refs[count++] = (CGameTerraceRef) {
        .model = model,
        .cx = (int32_t) floorf(LittleFloat(t->x) / cell),
        .cy = (int32_t) floorf(LittleFloat(t->y) / cell),
        .terrace = i,
      };
    }
  }

  qsort(refs, count, sizeof(*refs), Cg_SortTerraces_compare);
  return count;
}
