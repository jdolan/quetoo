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

#include "bg_vegetation.h"
#include "bg_borders.h"

/**
 * @see bg_vegetation.h
 */
uint64_t Vegetation_Mix64(uint64_t z) {

  z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ull;
  z = (z ^ (z >> 27)) * 0x94d049bb133111ebull;

  return z ^ (z >> 31);
}

/**
 * @see bg_vegetation.h
 */
float Vegetation_SplitMix(uint64_t *state) {
  return (float) (Vegetation_Mix64(*state += 0x9e3779b97f4a7c15ull) >> 40) / (float) (1ull << 24);
}

/**
 * @see bg_vegetation.h
 */
float Vegetation_MaskSample(const byte *mask, int32_t w, int32_t h, float fx, float fy) {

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
 * @see bg_vegetation.h
 */
float Vegetation_MaskCovered(const byte *mask, int32_t w, int32_t h, float threshold) {

  const int32_t floor = (int32_t) ceilf(Clampf(threshold, 0.f, 1.f) * 255.f - 1e-3f);

  int64_t covered = 0;
  for (int64_t i = 0; i < (int64_t) w * h; i++) {
    covered += mask[i] >= floor;
  }

  return w > 0 && h > 0 ? (float) ((double) covered / ((double) w * h)) : 0.f;
}

/**
 * @return The cell's column or row of the coordinate, clamped to the grid.
 */
static int32_t Vegetation_OccupantCell(float coordinate, float mins, float cell, int32_t count) {
  return Mini(Maxi((int32_t) floorf((coordinate - mins) / cell), 0), count - 1);
}

/**
 * @see bg_vegetation.h
 */
bool Vegetation_KeepsClearOf(const char *model) {
  return strncmp(model, "models/mapobjects/streets/", strlen("models/mapobjects/streets/")) != 0 &&
         strncmp(model, "models/mapobjects/rails/", strlen("models/mapobjects/rails/")) != 0;
}

/**
 * @return The bounds of an aerodrome's field, by its brush's inline model, or by its `mins` and `maxs` about its
 * origin; or a null box for one aloft, which has neither.
 */
static Box3 Vegetation_AerodromeField(const Entity *def, const Box3 *models, int32_t numModels,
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
 * @see bg_vegetation.h
 */
int32_t Vegetation_AerodromeFields(Entity *const *entities, int32_t numEntities, const Box3 *models, int32_t numModels,
                           const Entity *(*value)(const Entity *, const char *), Box3 *boxes, int32_t max) {

  int32_t count = 0;
  for (int32_t i = 0; i < numEntities && count < max; i++) {

    if (!strncmp(value(entities[i], "classname")->string, "func_aerodrome", 14)) {

      const Box3 field = Vegetation_AerodromeField(entities[i], models, numModels, value);
      if (!Box3_IsNull(field)) {
        boxes[count++] = field;
      }
    }
  }

  return count;
}

/**
 * @see bg_vegetation.h
 */
int32_t Vegetation_ScenarioBoxes(Entity *const *entities, int32_t numEntities, const Box3 *models,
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

      const Box3 field = Vegetation_AerodromeField(def, models, numModels, value);
      if (!Box3_IsNull(field)) {
        Box3 room = Box3_Expand(field, fieldRoom);

        // and beyond each end of its runway, where an aircraft taking off or landing is still low: the trees' own height
        // at the climb or the glide
        const float runout = VEGETATION_FIELD_RUNOUT;
        if (room.maxs.x - room.mins.x >= room.maxs.y - room.mins.y) {
          room.mins.x -= runout;
          room.maxs.x += runout;
        } else {
          room.mins.y -= runout;
          room.maxs.y += runout;
        }

        boxes[count++] = room;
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
 * @see bg_vegetation.h
 */
void Vegetation_OccupantsFree(VegetationOccupants *occupants, void (*deallocate)(void *)) {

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
 * @see bg_vegetation.h
 */
bool Vegetation_Occupied(const VegetationOccupants *occupants, const Vec3 point, float clearance) {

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

  const int32_t cx0 = Vegetation_OccupantCell(x0, mins.x, cell, occupants->width);
  const int32_t cx1 = Vegetation_OccupantCell(x1, mins.x, cell, occupants->width);
  const int32_t cy0 = Vegetation_OccupantCell(y0, mins.y, cell, occupants->height);
  const int32_t cy1 = Vegetation_OccupantCell(y1, mins.y, cell, occupants->height);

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
 * @see bg_vegetation.h
 */
void Vegetation_OccupantsBuild(VegetationOccupants *occupants, const Box3 *boxes, int32_t count,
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
      const int32_t x0 = Vegetation_OccupantCell(box.mins.x, occupants->mins.x, occupants->cell, occupants->width);
      const int32_t x1 = Vegetation_OccupantCell(box.maxs.x, occupants->mins.x, occupants->cell, occupants->width);
      const int32_t y0 = Vegetation_OccupantCell(box.mins.y, occupants->mins.y, occupants->cell, occupants->height);
      const int32_t y1 = Vegetation_OccupantCell(box.maxs.y, occupants->mins.y, occupants->cell, occupants->height);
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
 * @brief A mask that the species read, kept once, with the share of it that passes the last threshold asked.
 */
typedef struct VegetationMask {
  char name[MAX_QPATH];
  int32_t channel;
  byte *data;
  int32_t width, height;
  float threshold, forest;
  bool counted;
} VegetationMask;

/**
 * @brief Warns through the imports, if they have a voice.
 */
static void Vegetation_Warn(const Vegetation *vegetation, const char *fmt, ...) __attribute__((format(printf, 2, 3)));
static void Vegetation_Warn(const Vegetation *vegetation, const char *fmt, ...) {

  if (!vegetation->imports.warn) {
    return;
  }

  char message[MAX_STRING_CHARS];

  va_list args;
  va_start(args, fmt);
  vsnprintf(message, sizeof(message), fmt, args);
  va_end(args);

  vegetation->imports.warn(message);
}

/**
 * @see bg_vegetation.h
 */
void Vegetation_ReadMask(const SDL_Surface *surface, int32_t channel, byte *mask) {

  const byte *pixels = surface->pixels;
  for (int32_t y = 0; y < surface->h; y++) {
    for (int32_t x = 0; x < surface->w; x++) {
      mask[y * surface->w + x] = pixels[y * surface->pitch + x * 4 + channel];
    }
  }
}

/**
 * @see bg_vegetation.h
 */
int32_t Vegetation_MaskChannel(const Entity *channel) {

  const char *channels = "rgb";
  const char *c = (channel->parsed & ENTITY_STRING) ? strchr(channels, tolower(*channel->string)) : NULL;

  return c && *c ? (int32_t) (c - channels) : 1;
}

/**
 * @return Memory of the imports', cleared.
 */
static void *Vegetation_Alloc(const Vegetation *vegetation, size_t size) {

  void *p = vegetation->imports.allocate(size);
  memset(p, 0, size);

  return p;
}

/**
 * @return The mask of the name and channel, read once for every species that names it.
 */
static VegetationMask *Vegetation_FindMask(Vegetation *vegetation, const char *name, int32_t channel) {

  for (int32_t i = 0; i < vegetation->numMasks; i++) {
    VegetationMask *mask = &vegetation->masks[i];
    if (mask->channel == channel && !strcmp(mask->name, name)) {
      return mask;
    }
  }

  SDL_Surface *surface = vegetation->imports.loadSurface(name);
  if (!surface) {
    return NULL;
  }

  const int32_t width = surface->w, height = surface->h;

  byte *data = vegetation->imports.allocate((size_t) width * height);
  Vegetation_ReadMask(surface, channel, data);

  vegetation->imports.freeSurface(surface);

  VegetationMask *grown = Vegetation_Alloc(vegetation, (vegetation->numMasks + 1) * sizeof(VegetationMask));
  if (vegetation->masks) {
    memcpy(grown, vegetation->masks, vegetation->numMasks * sizeof(VegetationMask));
    vegetation->imports.deallocate(vegetation->masks);
  }
  vegetation->masks = grown;

  VegetationMask *mask = &vegetation->masks[vegetation->numMasks++];
  Str_Copy(mask->name, name, sizeof(mask->name));
  mask->channel = channel;
  mask->data = data;
  mask->width = width;
  mask->height = height;

  return mask;
}

/**
 * @brief Reads a `misc_vegetation`, which places none of its trees.
 */
static void Vegetation_Parse(Vegetation *vegetation, VegetationSpecies *species, const Entity *def) {

  const VegetationImports *imports = &vegetation->imports;

  const Vec3 origin = imports->value(def, "origin")->vec3;

  *species = (VegetationSpecies) {
    .def = def,
    .origin = origin,
    .perHectare = imports->value(def, "density")->value,
    .forest = 1.f,
  };

  const char *at = vtos(origin);

  if (imports->value(def, "count")->parsed & ENTITY_INTEGER) {
    Vegetation_Warn(vegetation, "misc_vegetation @ %s has a count, which a density to the hectare replaced: it is ignored\n", at);
  }

  const Entity *threshold = imports->value(def, "threshold");
  species->threshold = (threshold->parsed & ENTITY_FLOAT) ? Clampf(threshold->value, 0.f, 1.f) : VEGETATION_MASK_THRESHOLD;

  const Entity *size = imports->value(def, "size");
  if (!(size->parsed & ENTITY_VEC2) || size->vec2.x <= 0.f || size->vec2.y <= 0.f) {
    Vegetation_Warn(vegetation, "misc_vegetation @ %s has no size, the ground's extent it scatters over\n", at);
    return;
  }
  species->size = size->vec2;

  const Entity *model = imports->value(def, "model");
  if (!(model->parsed & ENTITY_STRING)) {
    Vegetation_Warn(vegetation, "misc_vegetation @ %s has no model specified\n", at);
    return;
  }

  Str_Copy(species->model, model->string, sizeof(species->model));

  // a tree is as tall as the entity says, or as its model is, which the client game draws it at
  const Entity *heights = imports->value(def, "height");
  if (heights->parsed & ENTITY_VEC2) {
    species->heights = heights->vec2;
  }

  // the trees grow in the woods of the level's terrain map, unless the entity names another mask, and anywhere
  // if it names none, ""
  char maskName[MAX_QPATH];
  const Entity *mask = imports->value(def, "mask");
  if (mask->parsed & ENTITY_STRING) {
    Str_Copy(maskName, mask->string, sizeof(maskName));
  } else {
    Str_Copy(maskName, imports->terrainMask, sizeof(maskName));
  }

  if (maskName[0]) {
    VegetationMask *read = Vegetation_FindMask(vegetation, maskName, Vegetation_MaskChannel(imports->value(def, "channel")));
    if (!read) {
      Vegetation_Warn(vegetation, "misc_vegetation @ %s: Failed to load mask %s\n", at, maskName);
      species->model[0] = '\0';
      return;
    }

    species->mask = read->data;
    species->maskWidth = read->width;
    species->maskHeight = read->height;

    if (!read->counted || read->threshold != species->threshold) {
      read->forest = Vegetation_MaskCovered(read->data, read->width, read->height, species->threshold);
      read->threshold = species->threshold;
      read->counted = true;
    }
    species->forest = read->forest;
  }

  const float slope = imports->value(def, "max_slope")->value ?: 90.f;
  species->steepest = cosf(Radians(slope)) - 1e-6f;

  species->seed = (uint64_t) imports->value(def, "seed")->integer;
  species->state = species->seed;

  species->cell = imports->value(def, "cell")->value;
}

/**
 * @brief Sorts the scenario's boxes, and the map's models', into the grid that the tries are tested against.
 */
static void Vegetation_LoadOccupants(Vegetation *vegetation) {

  const VegetationImports *imports = &vegetation->imports;
  const CollisionBsp *bsp = imports->bsp;

  Box3 *models = Vegetation_Alloc(vegetation, (bsp->numModels + 1) * sizeof(Box3));
  for (int32_t i = 0; i < bsp->numModels; i++) {
    models[i] = bsp->models[i].bounds;
  }

  // room for the entities' boxes, and one for each model that stands in the map
  int32_t capacity = VEGETATION_SCENARIO_BOXES;
  for (int32_t i = 0; i < bsp->numEntities; i++) {
    capacity += !strcmp(imports->value(bsp->entities[i], "classname")->string, "misc_model");
  }

  Box3 *boxes = Vegetation_Alloc(vegetation, capacity * sizeof(Box3));

  int32_t count = Vegetation_ScenarioBoxes(bsp->entities, bsp->numEntities, models, bsp->numModels, imports->value,
                                           boxes, VEGETATION_SCENARIO_BOXES);

  // the map's models, after the scenario's boxes
  for (int32_t i = 0; i < bsp->numEntities; i++) {

    const Entity *def = bsp->entities[i];
    if (strcmp(imports->value(def, "classname")->string, "misc_model")) {
      continue;
    }

    const Entity *name = imports->value(def, "model");
    if (!(name->parsed & ENTITY_STRING) || !Vegetation_KeepsClearOf(name->string)) {
      continue;
    }

    const Vec3 origin = imports->value(def, "origin")->vec3;

    // a model's entity gives its box, in the map's axes, before its scale and its angles; one that does not keeps
    // the trees from its origin
    const Entity *mins = imports->value(def, "mins"), *maxs = imports->value(def, "maxs");
    if ((mins->parsed & ENTITY_VEC3) && (maxs->parsed & ENTITY_VEC3)) {

      const float scale = imports->value(def, "scale")->value ?: 1.f;
      const Mat4 matrix = Mat4_FromRotationTranslationScale(imports->value(def, "angles")->vec3, origin, 1.f);

      boxes[count++] = Mat4_TransformBounds(matrix, Box3_Scale(MakeBox3(mins->vec3, maxs->vec3), scale));
    } else {
      boxes[count++] = Box3_Expand(MakeBox3(origin, origin), VEGETATION_MODEL_CLEARANCE - VEGETATION_CLEARANCE);
    }
  }

  Vegetation_OccupantsBuild(&vegetation->occupants, boxes, count, imports->allocate, imports->deallocate);

  imports->deallocate(boxes);
  imports->deallocate(models);
}

/**
 * @brief The most that a map's sky is thick, in metres, which a trace to the ground looks for the underside of.
 */
#define VEGETATION_SKY_THICKEST 1024.f

/**
 * @see bg_vegetation.h
 */
CollisionTrace Vegetation_TraceGround(CollisionTrace (*trace)(const Vec3, const Vec3, const Box3, int32_t, int32_t), Vec2 point, float *top) {

  const Vec3 bottom = MakeVec3(point.x, point.y, -VEGETATION_TRACE_TOP);

  CollisionTrace tr = trace(MakeVec3(point.x, point.y, *top), bottom, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

  if (tr.fraction < 1.f && (tr.surface & SURF_SKY)) {

    const float roof = tr.end.z;

    for (float depth = 4.f; depth <= VEGETATION_SKY_THICKEST; depth *= 2.f) {
      const CollisionTrace under = trace(MakeVec3(point.x, point.y, roof - depth), bottom, Box3_Zero(), 0, CONTENTS_MASK_SOLID);
      if (!under.startSolid) {
        *top = roof - depth;
        return under;
      }
    }
  }

  return tr;
}

/**
 * @brief Reads the orchard rows of the level's borders file into a species of their own, which no entity defines, and counts
 * the trees that the rows hold: a row from the middle of its first tree to the last's, `spacing` apart, evenly.
 */
static void Vegetation_LoadOrchards(Vegetation *vegetation, VegetationSpecies *species) {

  const VegetationImports *imports = &vegetation->imports;

  void *data = NULL;
  const int64_t size = imports->loadFile(imports->borders, &data);
  if (size <= 0 || !data) {
    return;
  }

  BordersFile file;
  if (Borders_Open(data, (size_t) size, &file) && file.orchardSpacing > 0.f) {

    int32_t rows = 0;
    for (int32_t i = 0; i < file.count; i++) {
      Vec2 a, b;
      int32_t kind;
      Borders_Segment(&file, i, &a, &b, &kind);
      rows += kind == BORDER_ORCHARD;
    }

    if (rows) {
      *species = (VegetationSpecies) {
        .perHectare = 0.f,
        .forest = 1.f,
        .heights = MakeVec2(VEGETATION_ORCHARD_HEIGHT_MIN, VEGETATION_ORCHARD_HEIGHT_MAX),
        .steepest = .8f,
        .cell = VEGETATION_ORCHARD_CELL,
        .seed = 0x6f726368ull,
        .rows = Vegetation_Alloc(vegetation, rows * sizeof(Vec4)),
        .spacing = file.orchardSpacing,
        .origin = MakeVec3(0.f, 0.f, VEGETATION_TRACE_TOP), // the height that the ground is traced from, lowered under a sky
      };

      Str_Copy(species->model, VEGETATION_ORCHARD_MODEL, sizeof(species->model));

      for (int32_t i = 0; i < file.count; i++) {
        Vec2 a, b;
        int32_t kind;
        Borders_Segment(&file, i, &a, &b, &kind);
        if (kind == BORDER_ORCHARD) {
          species->rows[species->numRows++] = MakeVec4(a.x, a.y, b.x, b.y);
          species->numPlanted += (int32_t) lroundf(Vec2_Distance(a, b) / file.orchardSpacing) + 1;
        }
      }

    }
  }

  imports->freeFile(data);
}

/**
 * @see bg_vegetation.h
 */
Vegetation *Vegetation_Load(const VegetationImports *imports) {

  Vegetation *vegetation = imports->allocate(sizeof(Vegetation));
  memset(vegetation, 0, sizeof(*vegetation));

  vegetation->imports = *imports;

  const CollisionBsp *bsp = imports->bsp;
  if (!bsp) {
    return vegetation;
  }

  int32_t count = 0;
  for (int32_t i = 0; i < bsp->numEntities; i++) {
    count += !strcmp(imports->value(bsp->entities[i], "classname")->string, "misc_vegetation");
  }

  // one species more, if the level's orchards are to be planted
  const bool orchards = imports->borders && imports->loadFile && imports->freeFile;

  if (count || orchards) {
    vegetation->species = Vegetation_Alloc(vegetation, (count + orchards) * sizeof(VegetationSpecies));

    for (int32_t i = 0; i < bsp->numEntities; i++) {
      if (!strcmp(imports->value(bsp->entities[i], "classname")->string, "misc_vegetation")) {
        Vegetation_Parse(vegetation, &vegetation->species[vegetation->numSpecies++], bsp->entities[i]);
      }
    }

    if (orchards) {
      VegetationSpecies *species = &vegetation->species[vegetation->numSpecies];
      Vegetation_LoadOrchards(vegetation, species);
      vegetation->numSpecies += species->rows != NULL;
    }

    Vegetation_LoadOccupants(vegetation);
  }

  return vegetation;
}

/**
 * @brief The trees' grid: square cells of `VEGETATION_GRID_CELL` metres over the plan of the placed trees, each
 * holding its trees as a species' number in the top eight bits and the tree's in the rest, in `trees`, from
 * `starts[cell]` to `starts[cell + 1]`.
 */
#define VEGETATION_GRID_CELL 32.f

struct VegetationGrid {
  Vec2 origin;
  int32_t width, height;
  float reach, top;
  uint32_t *starts;
  uint32_t *trees;
};

/**
 * @see bg_vegetation.h
 */
void Vegetation_Unindex(Vegetation *vegetation) {

  if (vegetation->grid) {
    vegetation->imports.deallocate(vegetation->grid->starts);
    vegetation->imports.deallocate(vegetation->grid->trees);
    vegetation->imports.deallocate(vegetation->grid);
    vegetation->grid = NULL;
  }
}

/**
 * @see bg_vegetation.h
 */
void Vegetation_Free(Vegetation *vegetation) {

  if (!vegetation) {
    return;
  }

  const VegetationImports *imports = &vegetation->imports;

  for (int32_t i = 0; i < vegetation->numSpecies; i++) {
    if (vegetation->species[i].trees) {
      imports->deallocate(vegetation->species[i].trees);
    }
  }

  for (int32_t i = 0; i < vegetation->numMasks; i++) {
    imports->deallocate(vegetation->masks[i].data);
  }

  if (vegetation->masks) {
    imports->deallocate(vegetation->masks);
  }

  if (vegetation->species) {
    imports->deallocate(vegetation->species);
  }

  Vegetation_OccupantsFree(&vegetation->occupants, imports->deallocate);

  Vegetation_Unindex(vegetation);

  imports->deallocate(vegetation);
}

/**
 * @see bg_vegetation.h
 */
int32_t Vegetation_Count(const VegetationSpecies *species, float density) {

  if (!species->model[0]) {
    return 0;
  }

  if (species->rows) {
    return species->numPlanted;
  }

  // the trees that the forest holds at this density: so many to the hectare of it, whatever the map's size
  const float hectares = species->size.x * species->size.y * species->forest / 10000.f;

  return (int32_t) lroundf(species->perHectare * hectares * Maxf(density, 0.f));
}

/**
 * @brief Plants the orchard's rows, all of them, once: the trees of a row evenly from its first to its last, each strayed a
 * little from its place by a hash of its row and number, so that a tree stands where it did for every player. A tree is left
 * out where the ground is no place for one.
 */
static void Vegetation_PlaceRows(Vegetation *vegetation, VegetationSpecies *species) {

  const VegetationImports *imports = &vegetation->imports;

  if (species->numTrees) {
    return;
  }

  species->trees = Vegetation_Alloc(vegetation, Maxi(species->numPlanted, 1) * sizeof(VegetationTree));
  species->capacity = species->numPlanted;

  float top = species->origin.z;

  for (int32_t r = 0; r < species->numRows; r++) {

    const Vec2 a = MakeVec2(species->rows[r].x, species->rows[r].y), b = MakeVec2(species->rows[r].z, species->rows[r].w);
    const int32_t n = (int32_t) lroundf(Vec2_Distance(a, b) / species->spacing) + 1;

    uint32_t bits[4];
    memcpy(&bits[0], &a.x, 4), memcpy(&bits[1], &a.y, 4), memcpy(&bits[2], &b.x, 4), memcpy(&bits[3], &b.y, 4);
    uint64_t seed = Vegetation_Mix64(species->seed);
    for (int32_t k = 0; k < 4; k++) {
      seed = Vegetation_Mix64(seed ^ bits[k]) + 0x9e3779b97f4a7c15ull;
    }

    for (int32_t k = 0; k < n; k++) {

      uint64_t state = Vegetation_Mix64(seed ^ (uint64_t) k);
      const float dx = (2.f * Vegetation_SplitMix(&state) - 1.f) * VEGETATION_ORCHARD_STRAY;
      const float dy = (2.f * Vegetation_SplitMix(&state) - 1.f) * VEGETATION_ORCHARD_STRAY;
      const float yaw = Vegetation_SplitMix(&state) * 360.f;
      const float height = Mixf(species->heights.x, species->heights.y, Vegetation_SplitMix(&state));

      const Vec2 point = n > 1 ? Vec2_Add(Vec2_Mix(a, b, k / (float) (n - 1)), MakeVec2(dx, dy)) : Vec2_Add(a, MakeVec2(dx, dy));

      const CollisionTrace tr = Vegetation_TraceGround(imports->trace, point, &top);

      if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < species->steepest || (tr.surface & (SURF_NO_DRAW | SURF_SKY))) {
        continue;
      }

      if (Vegetation_Occupied(&vegetation->occupants, tr.end, VEGETATION_CLEARANCE)) {
        continue;
      }

      species->trees[species->numTrees++] = (VegetationTree) { .origin = tr.end, .yaw = yaw, .height = height };
    }
  }
}

/**
 * @see bg_vegetation.h
 */
void Vegetation_Place(Vegetation *vegetation, VegetationSpecies *species, int32_t count) {

  const VegetationImports *imports = &vegetation->imports;

  if (!species->model[0]) {
    return;
  }

  if (species->rows) {
    Vegetation_PlaceRows(vegetation, species);
    return;
  }

  if (count > species->capacity) {
    const int32_t capacity = Maxi(count, species->capacity + species->capacity / 2);

    VegetationTree *grown = Vegetation_Alloc(vegetation, capacity * sizeof(VegetationTree));
    if (species->trees) {
      memcpy(grown, species->trees, species->numTrees * sizeof(VegetationTree));
      imports->deallocate(species->trees);
    }

    species->trees = grown;
    species->capacity = capacity;
  }

  const Vec2 mins = Vec2_Subtract(Vec3_XY(species->origin), Vec2_Scale(species->size, .5f));

  // a try finds forest by its share of the extent, and a hundred of those that do are spent on each tree, however little of the
  // ground is forest: no map falls short of its density by having too little
  const int64_t tries = (int64_t) ((100.0 * count + 1000.0) / Maxf(species->forest, 1e-4f));

  while (species->numTrees < count && species->tries < tries) {

    species->tries++;

    uint64_t *state = &species->state;

    // the draws are the same as when a mask gave a chance, so that a map's trees stand where they did
    const float fx = Vegetation_SplitMix(state), fy = Vegetation_SplitMix(state);
    Vegetation_SplitMix(state);
    const float yaw = Vegetation_SplitMix(state) * 360.f;
    const float height = Mixf(species->heights.x, species->heights.y, Vegetation_SplitMix(state));

    // a tree stands in the forest, and nowhere else
    if (species->mask && Vegetation_MaskSample(species->mask, species->maskWidth, species->maskHeight, fx, fy) < species->threshold) {
      continue;
    }

    const Vec3 point = MakeVec3(mins.x + fx * species->size.x, mins.y + fy * species->size.y, species->origin.z);

    // the world alone: this runs as the level loads, when the frame has no entities to trace
    const Vec3 below = MakeVec3(point.x, point.y, -MAX_WORLD_COORD);
    const CollisionTrace tr = imports->trace(point, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

    // nor on what is not drawn, as the hull that a building stands in is not
    if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < species->steepest || (tr.surface & SURF_NO_DRAW)) {
      continue;
    }

    if (Vegetation_Occupied(&vegetation->occupants, tr.end, VEGETATION_CLEARANCE)) {
      continue;
    }

    species->trees[species->numTrees++] = (VegetationTree) {
      .origin = tr.end,
      .yaw = yaw,
      .height = height,
    };
  }

  if (species->numTrees < count) {
    Vegetation_Warn(vegetation, "misc_vegetation @ %s: placed only %d of %d in %" PRId64 " tries\n", vtos(species->origin),
                    species->numTrees, count, species->tries);
  }
}

/**
 * @see bg_vegetation.h
 */
int64_t Vegetation_NumTrees(const Vegetation *vegetation) {

  int64_t count = 0;
  for (int32_t i = 0; i < vegetation->numSpecies; i++) {
    count += vegetation->species[i].numTrees;
  }

  return count;
}

/**
 * @return The hash `h` mixed with the bits of a number.
 */
static uint64_t Vegetation_HashFloat(uint64_t h, float f) {

  uint32_t bits;
  memcpy(&bits, &f, sizeof(bits));

  return Vegetation_Mix64(h ^ bits) + 0x9e3779b97f4a7c15ull;
}

/**
 * @see bg_vegetation.h
 */
uint64_t Vegetation_Hash(const Vegetation *vegetation) {

  uint64_t h = 0;

  for (int32_t i = 0; i < vegetation->numSpecies; i++) {

    const VegetationSpecies *species = &vegetation->species[i];

    for (const char *c = species->model; *c; c++) {
      h = Vegetation_Mix64(h ^ (uint8_t) *c) + 0x9e3779b97f4a7c15ull;
    }

    h = Vegetation_Mix64(h ^ (uint64_t) species->numTrees);

    for (int32_t t = 0; t < species->numTrees; t++) {
      const VegetationTree *tree = &species->trees[t];
      h = Vegetation_HashFloat(h, tree->origin.x);
      h = Vegetation_HashFloat(h, tree->origin.y);
      h = Vegetation_HashFloat(h, tree->origin.z);
      h = Vegetation_HashFloat(h, tree->yaw);
      h = Vegetation_HashFloat(h, tree->height);
    }
  }

  return h;
}

/**
 * @brief The cell of the grid that a point is in, along an axis, clamped to the grid.
 */
static int32_t Vegetation_GridCell(float point, float origin, int32_t count) {
  return Mini(Maxi((int32_t) floorf((point - origin) / VEGETATION_GRID_CELL), 0), count - 1);
}

/**
 * @see bg_vegetation.h
 */
void Vegetation_Index(Vegetation *vegetation) {

  const VegetationImports *imports = &vegetation->imports;

  if (vegetation->grid) {
    return;
  }

  Vec2 mins = MakeVec2(INFINITY, INFINITY), maxs = MakeVec2(-INFINITY, -INFINITY);
  float reach = 0.f, top = -INFINITY;
  int64_t total = 0;

  for (int32_t i = 0; i < vegetation->numSpecies; i++) {
    const VegetationSpecies *species = &vegetation->species[i];
    for (int32_t j = 0; j < species->numTrees && j < (1 << 24); j++) {
      const VegetationTree *tree = &species->trees[j];
      mins = MakeVec2(Minf(mins.x, tree->origin.x), Minf(mins.y, tree->origin.y));
      maxs = MakeVec2(Maxf(maxs.x, tree->origin.x), Maxf(maxs.y, tree->origin.y));
      reach = Maxf(reach, tree->height * VEGETATION_CROWN_RADIUS);
      top = Maxf(top, tree->origin.z + tree->height);
      total++;
    }
  }

  if (!total || vegetation->numSpecies > 255) {
    return;
  }

  struct VegetationGrid *grid = imports->allocate(sizeof(*grid));
  memset(grid, 0, sizeof(*grid));

  grid->origin = mins;
  grid->width = (int32_t) ((maxs.x - mins.x) / VEGETATION_GRID_CELL) + 1;
  grid->height = (int32_t) ((maxs.y - mins.y) / VEGETATION_GRID_CELL) + 1;
  grid->reach = reach;
  grid->top = top;

  const int64_t cells = (int64_t) grid->width * grid->height;

  grid->starts = imports->allocate((size_t) (cells + 1) * sizeof(uint32_t));
  memset(grid->starts, 0, (size_t) (cells + 1) * sizeof(uint32_t));
  grid->trees = imports->allocate((size_t) total * sizeof(uint32_t));

  // count, then lay out, then fill, by the cell of each
  for (int32_t pass = 0; pass < 2; pass++) {
    for (int32_t i = 0; i < vegetation->numSpecies; i++) {
      const VegetationSpecies *species = &vegetation->species[i];
      for (int32_t j = 0; j < species->numTrees && j < (1 << 24); j++) {
        const Vec3 p = species->trees[j].origin;
        const int32_t cell = Vegetation_GridCell(p.y, mins.y, grid->height) * grid->width +
                             Vegetation_GridCell(p.x, mins.x, grid->width);
        if (pass == 0) {
          grid->starts[cell + 1]++;
        } else {
          grid->trees[grid->starts[cell]++] = ((uint32_t) i << 24) | (uint32_t) j;
        }
      }
    }

    if (pass == 0) {
      for (int64_t c = 0; c < cells; c++) {
        grid->starts[c + 1] += grid->starts[c];
      }
      // fill by the start of each cell, which leaves each at the next's: shift back after
    }
  }

  for (int64_t c = cells; c > 0; c--) {
    grid->starts[c] = grid->starts[c - 1];
  }
  grid->starts[0] = 0;

  vegetation->grid = grid;
}

/**
 * @see bg_vegetation.h
 */
float Vegetation_Top(const Vegetation *vegetation) {
  return vegetation && vegetation->grid ? vegetation->grid->top : -INFINITY;
}

/**
 * @see bg_vegetation.h
 */
void Vegetation_Near(const Vegetation *vegetation, const Vec3 point, float radius, VegetationNearFunc func, void *data) {

  const struct VegetationGrid *grid = vegetation ? vegetation->grid : NULL;
  if (!grid) {
    return;
  }

  // an aircraft above the highest treetop in the level meets none, and neither do those that ask for it
  if (point.z - radius > grid->top) {
    return;
  }

  const float reach = radius + grid->reach;

  const float x0 = (point.x - reach - grid->origin.x) / VEGETATION_GRID_CELL;
  const float x1 = (point.x + reach - grid->origin.x) / VEGETATION_GRID_CELL;
  const float y0 = (point.y - reach - grid->origin.y) / VEGETATION_GRID_CELL;
  const float y1 = (point.y + reach - grid->origin.y) / VEGETATION_GRID_CELL;

  if (x1 < 0.f || y1 < 0.f || x0 >= grid->width || y0 >= grid->height) {
    return;
  }

  const int32_t cx0 = Maxi((int32_t) floorf(x0), 0), cx1 = Mini((int32_t) floorf(x1), grid->width - 1);
  const int32_t cy0 = Maxi((int32_t) floorf(y0), 0), cy1 = Mini((int32_t) floorf(y1), grid->height - 1);

  for (int32_t cy = cy0; cy <= cy1; cy++) {
    for (int32_t cx = cx0; cx <= cx1; cx++) {
      const int32_t cell = cy * grid->width + cx;
      for (uint32_t k = grid->starts[cell]; k < grid->starts[cell + 1]; k++) {
        const uint32_t item = grid->trees[k];
        func(&vegetation->species[item >> 24].trees[item & 0xffffff], data);
      }
    }
  }
}
