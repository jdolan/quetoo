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

/**
 * @see cg_aces_placement.h
 */
uint64_t Cg_Mix64(uint64_t z) {

  z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ull;
  z = (z ^ (z >> 27)) * 0x94d049bb133111ebull;

  return z ^ (z >> 31);
}

/**
 * @see cg_aces_placement.h
 */
float Cg_SplitMix(uint64_t *state) {
  return (float) (Cg_Mix64(*state += 0x9e3779b97f4a7c15ull) >> 40) / (float) (1ull << 24);
}

/**
 * @see cg_aces_placement.h
 */
float Cg_MaskSample(const byte *mask, int32_t w, int32_t h, float fx, float fy) {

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
 * @see cg_aces_placement.h
 */
float Cg_MaskCovered(const byte *mask, int32_t w, int32_t h, float threshold) {

  const int32_t floor = (int32_t) ceilf(Clampf(threshold, 0.f, 1.f) * 255.f - 1e-3f);

  int64_t covered = 0;
  for (int64_t i = 0; i < (int64_t) w * h; i++) {
    covered += mask[i] >= floor;
  }

  return w > 0 && h > 0 ? (float) ((double) covered / ((double) w * h)) : 0.f;
}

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

  return Cg_Mix64(Cg_Mix64(seed + 0x9e3779b97f4a7c15ull) ^ key);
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
 * @return The cell's column or row of the coordinate, clamped to the grid.
 */
static int32_t Cg_VegetationOccupantCell(float coordinate, float mins, float cell, int32_t count) {
  return Mini(Maxi((int32_t) floorf((coordinate - mins) / cell), 0), count - 1);
}

/**
 * @see cg_aces_placement.h
 */
bool Cg_VegetationKeepsClearOf(const char *model) {
  return strncmp(model, "models/mapobjects/streets/", strlen("models/mapobjects/streets/")) != 0;
}

/**
 * @return The bounds of an aerodrome's field, by its brush's inline model, or by its `mins` and `maxs` about its
 * origin; or a null box for one aloft, which has neither.
 */
static Box3 Cg_AerodromeField(const Entity *def, const Box3 *models, int32_t numModels,
                              const Entity *(*value)(const Entity *, const char *)) {

  const char *model = value(def, "model")->string;
  const Entity *mins = value(def, "mins"), *maxs = value(def, "maxs");

  if (*model == '*') {
    const int32_t index = (int32_t) strtol(model + 1, NULL, 10);
    if (index > 0 && index < numModels) {
      return models[index];
    }
  } else if ((mins->parsed & ENTITY_VEC3) && (maxs->parsed & ENTITY_VEC3)) {
    return Box3_Translate(MakeBox3(mins->vec3, maxs->vec3), value(def, "origin")->vec3);
  }

  return Box3_Null();
}

/**
 * @see cg_aces_placement.h
 */
int32_t Cg_AerodromeFields(Entity *const *entities, int32_t numEntities, const Box3 *models, int32_t numModels,
                           const Entity *(*value)(const Entity *, const char *), Box3 *boxes, int32_t max) {

  int32_t count = 0;
  for (int32_t i = 0; i < numEntities && count < max; i++) {

    if (!strncmp(value(entities[i], "classname")->string, "func_aerodrome", 14)) {

      const Box3 field = Cg_AerodromeField(entities[i], models, numModels, value);
      if (!Box3_IsNull(field)) {
        boxes[count++] = field;
      }
    }
  }

  return count;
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
int32_t Cg_VegetationScenarioBoxes(Entity *const *entities, int32_t numEntities, const Box3 *models,
                                   int32_t numModels, const Entity *(*value)(const Entity *, const char *),
                                   Box3 *boxes, int32_t max) {

  static const struct {
    const char *prefix;
    float radius;
  } things[] = {
    { "func_artillery", 12.f }, { "func_flak", 8.f }, { "func_machine_gun_nest", 8.f },
    { "func_windsock", 6.f }, { "func_balloon", 12.f }, { "func_hangar", 20.f }, { "info_player_start", 80.f },
  };

  // a field is kept clear of trees well beyond its edge, where they would be struck on the roll
  const float fieldRoom = 30.f;

  int32_t count = 0;
  for (int32_t i = 0; i < numEntities && count < max; i++) {

    const Entity *def = entities[i];
    const char *classname = value(def, "classname")->string;

    if (!strncmp(classname, "func_aerodrome", 14)) {

      const Box3 field = Cg_AerodromeField(def, models, numModels, value);
      if (!Box3_IsNull(field)) {
        boxes[count++] = Box3_Expand(field, fieldRoom);
      }
      continue;
    }

    for (size_t t = 0; t < sizeof(things) / sizeof(things[0]); t++) {
      if (!strncmp(classname, things[t].prefix, strlen(things[t].prefix))) {
        const Vec3 origin = value(def, "origin")->vec3;
        boxes[count++] = Box3_Expand(MakeBox3(origin, origin), things[t].radius);
        break;
      }
    }
  }

  return count;
}

/**
 * @see cg_aces_placement.h
 */
void Cg_VegetationOccupantsFree(CGameVegetationOccupants *occupants, void (*deallocate)(void *)) {

  if (occupants->boxes) {
    deallocate(occupants->boxes);
  }
  if (occupants->start) {
    deallocate(occupants->start);
  }
  if (occupants->indices) {
    deallocate(occupants->indices);
  }

  memset(occupants, 0, sizeof(*occupants));
}

/**
 * @see cg_aces_placement.h
 */
bool Cg_VegetationOccupied(const CGameVegetationOccupants *occupants, const Vec3 point, float clearance) {

  if (!occupants->numBoxes) {
    return false;
  }

  const Vec2 mins = occupants->mins;
  const float cell = occupants->cell;

  // the cells that the point's clearance reaches, of which none may be in the grid
  const float x0 = point.x - clearance, x1 = point.x + clearance;
  const float y0 = point.y - clearance, y1 = point.y + clearance;
  if (x1 < mins.x || y1 < mins.y ||
      x0 > mins.x + occupants->width * cell || y0 > mins.y + occupants->height * cell) {
    return false;
  }

  const int32_t cx0 = Cg_VegetationOccupantCell(x0, mins.x, cell, occupants->width);
  const int32_t cx1 = Cg_VegetationOccupantCell(x1, mins.x, cell, occupants->width);
  const int32_t cy0 = Cg_VegetationOccupantCell(y0, mins.y, cell, occupants->height);
  const int32_t cy1 = Cg_VegetationOccupantCell(y1, mins.y, cell, occupants->height);

  for (int32_t y = cy0; y <= cy1; y++) {
    for (int32_t x = cx0; x <= cx1; x++) {
      const int32_t c = y * occupants->width + x;
      for (int32_t i = occupants->start[c]; i < occupants->start[c + 1]; i++) {
        const Box3 *box = &occupants->boxes[occupants->indices[i]];
        if (point.x > box->mins.x - clearance && point.x < box->maxs.x + clearance &&
            point.y > box->mins.y - clearance && point.y < box->maxs.y + clearance) {
          return true;
        }
      }
    }
  }

  return false;
}

/**
 * @see cg_aces_placement.h
 */
void Cg_VegetationOccupantsBuild(CGameVegetationOccupants *occupants, const Box3 *boxes, int32_t count,
                                 void *(*allocate)(size_t size), void (*deallocate)(void *)) {

  memset(occupants, 0, sizeof(*occupants));

  if (count <= 0) {
    return;
  }

  occupants->numBoxes = count;
  occupants->boxes = allocate(count * sizeof(Box3));
  memcpy(occupants->boxes, boxes, count * sizeof(Box3));

  Box3 extent = Box3_Null();
  for (int32_t i = 0; i < count; i++) {
    extent = Box3_Union(extent, boxes[i]);
  }

  const Vec3 size = Box3_Size(extent);
  occupants->mins = Vec3_XY(extent.mins);
  occupants->cell = Maxf(VEGETATION_OCCUPANT_CELL, Maxf(size.x, size.y) / VEGETATION_OCCUPANT_CELLS);
  occupants->width = (int32_t) (size.x / occupants->cell) + 1;
  occupants->height = (int32_t) (size.y / occupants->cell) + 1;

  const int32_t cells = occupants->width * occupants->height;
  occupants->start = allocate((cells + 1) * sizeof(int32_t));
  memset(occupants->start, 0, (cells + 1) * sizeof(int32_t));

  // each box's count in the cells it reaches, then their offsets, then the boxes in them
  int32_t *next = NULL;
  for (int32_t pass = 0; pass < 2; pass++) {

    if (pass == 1) {
      for (int32_t c = 0; c < cells; c++) {
        occupants->start[c + 1] += occupants->start[c];
      }
      occupants->indices = allocate((occupants->start[cells] > 0 ? occupants->start[cells] : 1) * sizeof(int32_t));
      next = allocate(cells * sizeof(int32_t));
      memcpy(next, occupants->start, cells * sizeof(int32_t));
    }

    for (int32_t b = 0; b < count; b++) {
      const Box3 box = boxes[b];
      const int32_t x0 = Cg_VegetationOccupantCell(box.mins.x, occupants->mins.x, occupants->cell, occupants->width);
      const int32_t x1 = Cg_VegetationOccupantCell(box.maxs.x, occupants->mins.x, occupants->cell, occupants->width);
      const int32_t y0 = Cg_VegetationOccupantCell(box.mins.y, occupants->mins.y, occupants->cell, occupants->height);
      const int32_t y1 = Cg_VegetationOccupantCell(box.maxs.y, occupants->mins.y, occupants->cell, occupants->height);
      for (int32_t y = y0; y <= y1; y++) {
        for (int32_t x = x0; x <= x1; x++) {
          const int32_t c = y * occupants->width + x;
          if (pass == 0) {
            occupants->start[c + 1]++;
          } else {
            occupants->indices[next[c]++] = b;
          }
        }
      }
    }
  }

  if (next) {
    deallocate(next);
  }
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
