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

#include "cg_aces.h"
#include "cg_aces_scatter.h"

/**
 * @file
 * @brief Aces's vegetation, its trees and its grass, which the client game alone makes, from a map's
 * entities and the images beside it: `misc_vegetation`, a species of tree scattered over the ground as
 * the level loads, and `misc_grass`, clumps of grass grown in tiles about the camera as it moves. Both
 * are placed by the terrain's masks, tinted by its ground, and keep clear of its `misc_model`s; how they
 * are scattered, which needs no renderer, is in cg_aces_scatter.c.
 */

/**
 * @return The channel of a mask image, as `r`, `g` or `b` names it, or green for any other name.
 */
static int32_t Cg_MaskChannel(const Entity *channel) {

  const char *channels = "rgb";
  const char *c = (channel->parsed & ENTITY_STRING) ? strchr(channels, tolower(*channel->string)) : NULL;

  return c && *c ? (int32_t) (c - channels) : 1;
}

/**
 * @brief Reads one channel of an image as a density mask, in rows from the north, and keeps it with
 * the owner, which frees it. The entity that asks for it warns, and drops its models, if it is not
 * found.
 * @return The mask, or `NULL` if the image could not be loaded.
 */
static byte *Cg_LoadMask(const char *name, int32_t channel, void *owner, int32_t *width, int32_t *height) {

  SDL_Surface *surface = cgi.LoadSurface(name);
  if (!surface) {
    return NULL;
  }

  byte *mask = cgi.LinkMalloc(surface->w * surface->h, owner);

  const byte *pixels = surface->pixels;
  for (int32_t y = 0; y < surface->h; y++) {
    for (int32_t x = 0; x < surface->w; x++) {
      mask[y * surface->w + x] = pixels[y * surface->pitch + x * 4 + channel];
    }
  }

  *width = surface->w;
  *height = surface->h;

  SDL_DestroySurface(surface);

  return mask;
}

/**
 * @brief Reads an image as a colour map, in rows from the north, scaled down by a box filter to no more
 * than `GRASS_COLORMAP_SIZE` along its longer side, and keeps it with the owner, which frees it. The
 * full image is never copied: a ground of 4096 by 4096 pixels would be 48 MB as RGB, and the map kept
 * is a sixteenth of it. The image is a texture, and loads in the level's variant, `<name>-<variant>`,
 * where `Cg_MaterialVariant` names one and it exists, as the renderer's textures do.
 * @return The map's RGB pixels, or `NULL` if the image could not be loaded.
 */
static byte *Cg_LoadColorMap(const char *name, void *owner, int32_t *width, int32_t *height) {

  // a colour map is a texture, the ground's, say, and so loads in the level's variant, where it has
  // one, as the ground does: grass in a season is tinted by that season's ground
  SDL_Surface *surface = NULL;

  const char *variant = Cg_MaterialVariant();
  if (variant && *variant) {
    char stripped[MAX_QPATH];
    StripExtension(name, stripped, sizeof(stripped));

    surface = cgi.LoadSurface(va("%s-%s", stripped, variant));
  }

  if (!surface) {
    surface = cgi.LoadSurface(name);
  }

  if (!surface) {
    return NULL;
  }

  Cg_ColorMapSize(surface->w, surface->h, GRASS_COLORMAP_SIZE, width, height);

  byte *colormap = cgi.LinkMalloc((size_t) *width * *height * 3, owner);

  Cg_ColorMapShrink(surface->pixels, surface->pitch, 4, surface->w, surface->h, colormap, *width, *height);

  SDL_DestroySurface(surface);

  return colormap;
}

/**
 * @brief The models of a `misc_vegetation` that stand in one BSP block, drawn as the instances of
 * one buffer.
 */
typedef struct {
  /**
   * @brief The block's index, or a negative key for a grid cell (see `Cg_EntityInstancedKey`).
   */
  int64_t key;

  /**
   * @brief The instances, which are freed when the models are drawn as entities of their own, and
   * the entity that draws them.
   */
  RenderInstanceBuffer *buffer;
  RenderEntity entity;
} CGameVegetationInstanced;

/**
 * @brief The `misc_vegetation` type: a species of tree, or another plant, scattered over the ground
 * as sceneryfu scatters misc_models, but as the level loads, so that a map holds one entity rather
 * than thousands, and each player may thin or thicken them with `cg_vegetationDensity`. The models
 * are placed by a seeded sequence of tries, the same for every player, so that a lower density
 * places the first of the same models. It keeps them itself, rather than as a misc_model each, so
 * that they keep clear of the map's misc_models without testing each other, and a change of
 * density may place them again in the middle of the entities' frame. They are drawn instanced, an
 * entity for each BSP block they stand in, which is one draw for the many.
 */
typedef struct {
  /**
   * @brief The model, and its height, from which its scale is taken.
   */
  const RenderModel *model;
  float modelHeight;

  /**
   * @brief How many to place at a density of 1, and how tall they stand.
   */
  int32_t count;
  Vec2 heights;

  /**
   * @brief The ground's extent, about the entity's origin, which the mask covers.
   */
  Vec2 size;

  /**
   * @brief The density mask, its channel's values in rows from the north, and its size, or NULL to
   * place them anywhere; and the image and channel it was read from, so that every vegetation of
   * the same mask shares one copy of it.
   */
  byte *mask;
  int32_t maskWidth, maskHeight;
  char maskName[MAX_QPATH];
  int32_t maskChannel;

  /**
   * @brief The cosine of the steepest slope a model stands on.
   */
  float steepest;

  /**
   * @brief The seed of the tries.
   */
  uint64_t seed;

  /**
   * @brief The edge of the grid cells the models are instanced together in, if the entity asks for
   * them instead of the BSP blocks (`cell`).
   */
  float cell;

  /**
   * @brief Every model placed, in the order of the tries, and the instanced entity of each; and the state of
   * the sequence, and the count of tries, where the last left off. A lower density takes the first
   * of them, and a higher one places more from there, so that neither places any twice.
   */
  RenderInstance *placed;
  int32_t *instancedOf;
  int32_t numPlaced, capacity;
  uint64_t state;
  int32_t tries;

  /**
   * @brief The instanced entities, by the blocks the models stand in.
   */
  CGameVegetationInstanced *instanced;
  int32_t numInstanced, numInstancedCapacity;

  /**
   * @brief The count of the placed models at the density, which are those drawn, and the density
   * at which that was found, or a negative one before any.
   */
  int32_t active;
  float density;

  /**
   * @brief The count of models the instanced entities hold, or a negative one before they are filled.
   */
  int32_t instancedModels;
} CGameMiscVegetation;

/**
 * @return The next number of the sequence `state`, from 0 to 1.
 */
static float Cg_misc_vegetation_random(uint64_t *state) {
  return Cg_SplitMix(state);
}

/**
 * @return The mask's value, from 0 to 1, at `fx` east and `fy` north across its extent.
 */
static float Cg_misc_vegetation_mask(const CGameMiscVegetation *vegetation, float fx, float fy) {
  return Cg_MaskSample(vegetation->mask, vegetation->maskWidth, vegetation->maskHeight, fx, fy);
}

/**
 * @brief The least edge of the cells that `CGameVegetationOccupants` sorts the map's models into, and the
 * most cells it makes each way, beyond which the cells grow.
 */
#define VEGETATION_OCCUPANT_CELL 32.f
#define VEGETATION_OCCUPANT_CELLS 1024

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
} CGameVegetationOccupants;

/**
 * @return The cell's column or row of the coordinate, clamped to the grid.
 */
static int32_t Cg_misc_vegetation_occupant_cell(float coordinate, float mins, float cell, int32_t count) {
  return Mini(Maxi((int32_t) floorf((coordinate - mins) / cell), 0), count - 1);
}

/**
 * @brief The most boxes that the scenario's own entities, fields, guns and windsocks, hold clear.
 */
#define VEGETATION_SCENARIO_BOXES 256

/**
 * @brief Collects the boxes that the level's entities stand in, which the vegetation keeps clear of: a field, by
 * the box it bounds, a gun, a nest, a windsock and a balloon's winch, by a box about each, each with the room it
 * wants. The entities are the map's with the scenario overlaid, which the server announces and every client loads,
 * so a scenario that moves a field moves its clearing with it. A place aloft stands in no box.
 * @return The number of boxes written to `boxes`.
 */
static int32_t Cg_misc_vegetation_scenario_boxes(Box3 *boxes, int32_t max) {

  const CollisionBsp *bsp = cgi.Bsp();
  if (!bsp) {
    return 0;
  }

  static const struct {
    const char *prefix;
    float radius;
  } things[] = {
    { "func_artillery", 12.f }, { "func_flak", 8.f }, { "func_machine_gun_nest", 8.f },
    { "misc_windsock", 6.f }, { "misc_balloon", 12.f }, { "misc_hangar", 20.f }, { "info_player_start", 80.f },
  };

  // a field is kept clear of trees well beyond its edge, where they would be struck on the roll
  const float fieldRoom = 30.f;

  int32_t count = 0;
  for (int32_t i = 0; i < bsp->numEntities && count < max; i++) {

    const Entity *def = bsp->entities[i];
    const char *classname = cgi.EntityValue(def, "classname")->string;

    if (!strncmp(classname, "func_aerodrome", 14)) {

      Box3 field = Box3_Null();

      const char *model = cgi.EntityValue(def, "model")->string;
      const Entity *mins = cgi.EntityValue(def, "mins"), *maxs = cgi.EntityValue(def, "maxs");
      if (*model == '*') {
        const int32_t index = (int32_t) strtol(model + 1, NULL, 10);
        if (index > 0 && index < bsp->numModels) {
          field = bsp->models[index].bounds;
        }
      } else if ((mins->parsed & ENTITY_VEC3) && (maxs->parsed & ENTITY_VEC3)) {
        const Vec3 origin = cgi.EntityValue(def, "origin")->vec3;
        field = Box3_Translate(MakeBox3(mins->vec3, maxs->vec3), origin);
      }

      if (!Box3_IsNull(field)) {
        boxes[count++] = Box3_Expand(field, fieldRoom);
      }
      continue;
    }

    for (size_t t = 0; t < lengthof(things); t++) {
      if (!strncmp(classname, things[t].prefix, strlen(things[t].prefix))) {
        const Vec3 origin = cgi.EntityValue(def, "origin")->vec3;
        boxes[count++] = Box3_Expand(MakeBox3(origin, origin), things[t].radius);
        break;
      }
    }
  }

  return count;
}

/**
 * @brief Sorts the map's models, and what the scenario stands in the level, into the grid, as they stand now.
 */
static void Cg_misc_vegetation_occupants(CGameVegetationOccupants *occupants) {

  memset(occupants, 0, sizeof(*occupants));

  Box3 scenario[VEGETATION_SCENARIO_BOXES];
  const int32_t numScenario = Cg_misc_vegetation_scenario_boxes(scenario, VEGETATION_SCENARIO_BOXES);

  Box3 extent = Box3_Null();
  occupants->numBoxes = numScenario;
  for (int32_t i = 0; i < numScenario; i++) {
    extent = Box3_Union(extent, scenario[i]);
  }

  for (uint32_t i = 0; i < cgameEntities->count; i++) {
    const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
    if (ent->clazz == &cgameMiscModel) {
      const RenderEntity *e = &((const CGameMiscModel *) ent->data)->entity;
      if (e->model) {
        extent = Box3_Union(extent, e->absBounds);
        occupants->numBoxes++;
      }
    }
  }

  if (!occupants->numBoxes) {
    return;
  }

  occupants->boxes = cgi.Malloc(occupants->numBoxes * sizeof(Box3), MEM_TAG_CGAME_LEVEL);

  int32_t b = 0;
  for (int32_t i = 0; i < numScenario; i++) {
    occupants->boxes[b++] = scenario[i];
  }

  for (uint32_t i = 0; i < cgameEntities->count; i++) {
    const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
    if (ent->clazz == &cgameMiscModel) {
      const RenderEntity *e = &((const CGameMiscModel *) ent->data)->entity;
      if (e->model) {
        occupants->boxes[b++] = e->absBounds;
      }
    }
  }

  const Vec3 size = Box3_Size(extent);
  occupants->mins = Vec3_XY(extent.mins);
  occupants->cell = Maxf(VEGETATION_OCCUPANT_CELL, Maxf(size.x, size.y) / VEGETATION_OCCUPANT_CELLS);
  occupants->width = (int32_t) (size.x / occupants->cell) + 1;
  occupants->height = (int32_t) (size.y / occupants->cell) + 1;

  const int32_t cells = occupants->width * occupants->height;
  occupants->start = cgi.Malloc((cells + 1) * sizeof(int32_t), MEM_TAG_CGAME_LEVEL);

  // each box's count in the cells it reaches, then their offsets, then the boxes in them
  for (int32_t pass = 0; pass < 2; pass++) {
    int32_t *next = NULL;
    if (pass == 1) {
      for (int32_t c = 0; c < cells; c++) {
        occupants->start[c + 1] += occupants->start[c];
      }
      occupants->indices = cgi.Malloc(Maxi(occupants->start[cells], 1) * sizeof(int32_t), MEM_TAG_CGAME_LEVEL);
      next = cgi.Malloc(cells * sizeof(int32_t), MEM_TAG_CGAME_LEVEL);
      memcpy(next, occupants->start, cells * sizeof(int32_t));
    }

    for (int32_t b = 0; b < occupants->numBoxes; b++) {
      const Box3 box = occupants->boxes[b];
      const int32_t x0 = Cg_misc_vegetation_occupant_cell(box.mins.x, occupants->mins.x, occupants->cell, occupants->width);
      const int32_t x1 = Cg_misc_vegetation_occupant_cell(box.maxs.x, occupants->mins.x, occupants->cell, occupants->width);
      const int32_t y0 = Cg_misc_vegetation_occupant_cell(box.mins.y, occupants->mins.y, occupants->cell, occupants->height);
      const int32_t y1 = Cg_misc_vegetation_occupant_cell(box.maxs.y, occupants->mins.y, occupants->cell, occupants->height);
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

    if (next) {
      cgi.Free(next);
    }
  }
}

/**
 * @brief Frees the grid of the map's models.
 */
static void Cg_misc_vegetation_occupants_free(CGameVegetationOccupants *occupants) {

  if (occupants->boxes) {
    cgi.Free(occupants->boxes);
  }
  if (occupants->start) {
    cgi.Free(occupants->start);
  }
  if (occupants->indices) {
    cgi.Free(occupants->indices);
  }

  memset(occupants, 0, sizeof(*occupants));
}

/**
 * @return True if a `misc_model` stands within `clearance` of the point, as a building does.
 */
static bool Cg_misc_vegetation_occupied(const CGameVegetationOccupants *occupants, const Vec3 point, float clearance) {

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

  const int32_t cx0 = Cg_misc_vegetation_occupant_cell(x0, mins.x, cell, occupants->width);
  const int32_t cx1 = Cg_misc_vegetation_occupant_cell(x1, mins.x, cell, occupants->width);
  const int32_t cy0 = Cg_misc_vegetation_occupant_cell(y0, mins.y, cell, occupants->height);
  const int32_t cy1 = Cg_misc_vegetation_occupant_cell(y1, mins.y, cell, occupants->height);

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
 * @brief Grows an array owned by the entity, keeping what it held.
 */
static void *Cg_misc_vegetation_grow(CGameEntity *self, void *array, size_t size, size_t newSize) {

  void *grown = cgi.LinkMalloc(newSize, self->data);

  if (array) {
    memcpy(grown, array, size);
    cgi.Free(array);
  }

  return grown;
}

/**
 * @return The instanced entity of the models that stand in the block, or cell, of the key, made if
 * the vegetation has none yet.
 */
static int32_t Cg_misc_vegetation_instanced(CGameEntity *self, int64_t key) {

  CGameMiscVegetation *vegetation = self->data;

  for (int32_t i = 0; i < vegetation->numInstanced; i++) {
    if (vegetation->instanced[i].key == key) {
      return i;
    }
  }

  if (vegetation->numInstanced == vegetation->numInstancedCapacity) {
    const int32_t capacity = Maxi(vegetation->numInstancedCapacity * 2, 16);

    vegetation->instanced = Cg_misc_vegetation_grow(self, vegetation->instanced,
                                                  vegetation->numInstanced * sizeof(CGameVegetationInstanced),
                                                  capacity * sizeof(CGameVegetationInstanced));
    vegetation->numInstancedCapacity = capacity;
  }

  CGameVegetationInstanced *group = &vegetation->instanced[vegetation->numInstanced];

  *group = (CGameVegetationInstanced) {
    .key = key,
    .entity = {
      .model = vegetation->model,
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
    },
  };

  return vegetation->numInstanced++;
}

/**
 * @brief Places models until `count` of them are placed, or its tries, which are a hundred for each
 * and a thousand more, are spent: from where the last left off, so that the first are the same for
 * every count. The models stand on the ground beneath the entity's origin, by the mask, on slopes
 * no steeper than it allows, outside its keep-outs, and clear of the map's models.
 */
static void Cg_misc_vegetation_place(CGameEntity *self, int32_t count) {

  CGameMiscVegetation *vegetation = self->data;

  if (count > vegetation->capacity) {
    const int32_t capacity = Maxi(count, vegetation->capacity + vegetation->capacity / 2);

    vegetation->placed = Cg_misc_vegetation_grow(self, vegetation->placed,
                                                 vegetation->numPlaced * sizeof(RenderInstance),
                                                 capacity * sizeof(RenderInstance));
    vegetation->instancedOf = Cg_misc_vegetation_grow(self, vegetation->instancedOf,
                                                  vegetation->numPlaced * sizeof(int32_t),
                                                  capacity * sizeof(int32_t));
    vegetation->capacity = capacity;
  }

  const Vec2 mins = Vec2_Subtract(Vec3_XY(self->origin), Vec2_Scale(vegetation->size, .5f));

  const int32_t tries = 100 * count + 1000;

  // the map's models as they stand now, sorted into a grid for the tries, which are many
  CGameVegetationOccupants occupants;
  Cg_misc_vegetation_occupants(&occupants);

  while (vegetation->numPlaced < count && vegetation->tries < tries) {

    vegetation->tries++;

    uint64_t *state = &vegetation->state;

    const float fx = Cg_misc_vegetation_random(state), fy = Cg_misc_vegetation_random(state);
    const float chance = Cg_misc_vegetation_random(state), yaw = Cg_misc_vegetation_random(state) * 360.f;
    const float height = Mixf(vegetation->heights.x, vegetation->heights.y, Cg_misc_vegetation_random(state));

    if (vegetation->mask && chance >= Cg_misc_vegetation_mask(vegetation, fx, fy)) {
      continue;
    }

    const Vec3 point = MakeVec3(mins.x + fx * vegetation->size.x, mins.y + fy * vegetation->size.y, self->origin.z);

    // the world alone: this runs as the level loads, when the frame has no entities to trace
    const Vec3 below = MakeVec3(point.x, point.y, -MAX_WORLD_COORD);
    const CollisionTrace tr = cgi.BoxTrace(point, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);
    // nor on what is not drawn, as the hull that a building stands in is not
    if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < vegetation->steepest || (tr.surface & SURF_NO_DRAW)) {
      continue;
    }

    if (Cg_misc_vegetation_occupied(&occupants, tr.end, 2.f)) {
      continue;
    }

    vegetation->instancedOf[vegetation->numPlaced] = Cg_misc_vegetation_instanced(self, Cg_EntityInstancedKey(tr.end, vegetation->cell));

    vegetation->placed[vegetation->numPlaced++] = (RenderInstance) {
      .origin = tr.end,
      .angles = MakeVec3(0.f, yaw, 0.f),
      .scale = vegetation->modelHeight > 0.f ? height / vegetation->modelHeight : 1.f,
      .color = Vec4_One(),
    };
  }

  Cg_misc_vegetation_occupants_free(&occupants);

  if (vegetation->numPlaced < count) {
    Cg_Warn("%s @ %s: placed only %d of %d in %d tries\n", self->clazz->classname, vtos(self->origin), vegetation->numPlaced, count, vegetation->tries);
  }
}

/**
 * @brief Gives each instanced entity the first `vegetation->active` models placed that stand in its
 * block, as its instances. Each is made as its first model is, and grows or shrinks with the density,
 * through the renderer's buffer, whose in-flight frames keep what they were given.
 */
static void Cg_misc_vegetation_instanced_fill(CGameEntity *self) {

  CGameMiscVegetation *vegetation = self->data;

  int32_t *counts = cgi.Malloc(Maxi(vegetation->numInstanced, 1) * sizeof(int32_t), MEM_TAG_CGAME_LEVEL);
  RenderInstance **instances = cgi.Malloc(Maxi(vegetation->numInstanced, 1) * sizeof(RenderInstance *), MEM_TAG_CGAME_LEVEL);

  for (int32_t i = 0; i < vegetation->active; i++) {
    counts[vegetation->instancedOf[i]]++;
  }

  for (int32_t b = 0; b < vegetation->numInstanced; b++) {
    instances[b] = counts[b] ? cgi.Malloc(counts[b] * sizeof(RenderInstance), MEM_TAG_CGAME_LEVEL) : NULL;
    counts[b] = 0;
  }

  for (int32_t i = 0; i < vegetation->active; i++) {
    const int32_t b = vegetation->instancedOf[i];
    instances[b][counts[b]++] = vegetation->placed[i];
  }

  for (int32_t b = 0; b < vegetation->numInstanced; b++) {

    CGameVegetationInstanced *group = &vegetation->instanced[b];

    if (!group->buffer && counts[b]) {
      group->buffer = cgi.CreateInstanceBuffer(instances[b], counts[b]);
    } else if (group->buffer) {
      cgi.UpdateInstanceBuffer(group->buffer, instances[b], counts[b]);
    }

    group->entity.id = group;
    group->entity.instances = group->buffer;

    if (instances[b]) {
      cgi.Free(instances[b]);
    }
  }

  cgi.Free(counts);
  cgi.Free(instances);

  vegetation->instancedModels = vegetation->active;
}

/**
 * @brief Finds the models at the density, which places those it has not, and drops the instances made
 * for another.
 */
static void Cg_misc_vegetation_density(CGameEntity *self, float density) {

  CGameMiscVegetation *vegetation = self->data;

  const uint64_t start = SDL_GetTicksNS();

  vegetation->density = density;

  const int32_t count = (int32_t) lroundf(vegetation->count * Maxf(density, 0.f));

  if (count > 0 && vegetation->model) {
    Cg_misc_vegetation_place(self, count);
  }

  vegetation->active = vegetation->model ? Mini(count, vegetation->numPlaced) : 0;

  Cg_Debug("%s @ %s: %d of %d placed at density %g in %.1f ms\n", self->clazz->classname, vtos(self->origin),
           vegetation->active, vegetation->numPlaced, density, (SDL_GetTicksNS() - start) / 1e6);
}

/**
 * @brief Initializes a `misc_vegetation` from its definition. Its models are placed as it first
 * thinks, once the map's models are loaded, so that they keep clear of them.
 */
static void Cg_misc_vegetation_Init(CGameEntity *self) {

  CGameMiscVegetation *vegetation = self->data;

  vegetation->density = -1.f;
  vegetation->instancedModels = -1;
  vegetation->count = (int32_t) cgi.EntityValue(self->def, "count")->value;

  const Entity *size = cgi.EntityValue(self->def, "size");
  if (!(size->parsed & ENTITY_VEC2) || size->vec2.x <= 0.f || size->vec2.y <= 0.f) {
    Cg_Warn("%s @ %s has no size, the ground's extent it scatters over\n", self->clazz->classname, vtos(self->origin));
    return;
  }
  vegetation->size = size->vec2;

  const Entity *model = cgi.EntityValue(self->def, "model");
  if (!(model->parsed & ENTITY_STRING)) {
    Cg_Warn("%s @ %s has no model specified\n", self->clazz->classname, vtos(self->origin));
    return;
  }

  vegetation->model = cgi.LoadModel(model->string);
  if (!vegetation->model) {
    Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), model->string);
    return;
  }

  vegetation->modelHeight = vegetation->model->bounds.maxs.z;

  const Entity *heights = cgi.EntityValue(self->def, "height");
  if (heights->parsed & ENTITY_VEC2) {
    vegetation->heights = heights->vec2;
  } else {
    vegetation->heights = MakeVec2(vegetation->modelHeight, vegetation->modelHeight);
  }

  // the mask's one channel is kept with the level, to place the models again as the density changes,
  // and shared by every vegetation that reads the same one, as each species of a wood does
  const Entity *mask = cgi.EntityValue(self->def, "mask");
  if (mask->parsed & ENTITY_STRING) {
    const int32_t offset = Cg_MaskChannel(cgi.EntityValue(self->def, "channel"));

    Str_Copy(vegetation->maskName, mask->string, sizeof(vegetation->maskName));
    vegetation->maskChannel = offset;

    for (uint32_t i = 0; i < cgameEntities->count && !vegetation->mask; i++) {
      const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
      if (ent->clazz == &cgameMiscVegetation) {
        const CGameMiscVegetation *other = ent->data;
        if (other->mask && other->maskChannel == offset && !Str_Compare(other->maskName, vegetation->maskName)) {
          vegetation->mask = other->mask;
          vegetation->maskWidth = other->maskWidth;
          vegetation->maskHeight = other->maskHeight;
        }
      }
    }
  }

  if (vegetation->maskName[0] && !vegetation->mask) {
    vegetation->mask = Cg_LoadMask(vegetation->maskName, vegetation->maskChannel, self->data,
                                   &vegetation->maskWidth, &vegetation->maskHeight);
    if (!vegetation->mask) {
      Cg_Warn("%s @ %s: Failed to load mask %s\n", self->clazz->classname, vtos(self->origin), vegetation->maskName);
      vegetation->model = NULL;
      return;
    }
  }

  const float slope = cgi.EntityValue(self->def, "max_slope")->value ?: 90.f;
  vegetation->steepest = cosf(Radians(slope)) - 1e-6f;

  vegetation->seed = (uint64_t) cgi.EntityValue(self->def, "seed")->integer;
  vegetation->state = vegetation->seed;

  vegetation->cell = cgi.EntityValue(self->def, "cell")->value;
}

/**
 * @brief Places the `misc_vegetation`s' models, and instances them, as the level loads, once the map's
 * models are all loaded, so that they keep clear of them, and the loading screen hides the traces.
 */
static void Cg_misc_vegetation_PostInit(void) {

  cgi.LoadingProgress(-1, "vegetation");

  for (uint32_t i = 0; i < cgameEntities->count; i++) {

    CGameEntity *self = VectorElement(cgameEntities, CGameEntity, i);
    if (self->clazz != &cgameMiscVegetation) {
      continue;
    }

    Cg_misc_vegetation_density(self, cg_vegetationDensity->value);
    Cg_misc_vegetation_instanced_fill(self);
  }
}

/**
 * @brief Finds the `misc_vegetation`'s models again when `cg_vegetationDensity` changes, and adds
 * them to the view, an instanced entity for each block they stand in, each model drawn to
 * `cg_vegetationDistance`.
 */
static void Cg_misc_vegetation_Think(CGameEntity *self) {

  CGameMiscVegetation *vegetation = self->data;

  if (vegetation->density != cg_vegetationDensity->value) {
    Cg_misc_vegetation_density(self, cg_vegetationDensity->value);
  }

  if (vegetation->instancedModels != vegetation->active) {
    Cg_misc_vegetation_instanced_fill(self);
  }

  const float distance = Maxf(cg_vegetationDistance->value, 0.f) * cgameUnitsPerMetre;

  for (int32_t i = 0; i < vegetation->numInstanced; i++) {
    if (vegetation->instanced[i].buffer) {
      vegetation->instanced[i].entity.fadeDistance = distance;
      cgi.AddEntity(cgi.view, &vegetation->instanced[i].entity);
    }
  }
}

/**
 * @brief The client-side entity class descriptor for `misc_vegetation`, a species scattered over the
 * ground as the level loads.
 */
const CGameEntityClass cgameMiscVegetation = {
  .classname = "misc_vegetation",
  .Init = Cg_misc_vegetation_Init,
  .Think = Cg_misc_vegetation_Think,
  .PostInit = Cg_misc_vegetation_PostInit,
  .dataSize = sizeof(CGameMiscVegetation)
};

/**
 * @brief The most tiles a `misc_grass` may find missing in a frame, and the seconds ahead of the camera,
 * at its speed, that tiles are built for.
 */
#define MAX_GRASS_MISSING 128
#define GRASS_LEAD_SECONDS 1.f

/**
 * @brief What the ground's colour is multiplied by to tint a clump. The tufts are a grey of about 0.865,
 * and each clump's own brightness averages 0.9, so the ground's colour alone left a clump at 0.78 of
 * the ground beneath it, darker than it and hard to see against it; this lifts it to about 1.05, a
 * little brighter, so that the grass stands out from the ground it grows on.
 */
#define GRASS_COLORMAP_GAIN 1.35f

/**
 * @brief A tile of grass: the clumps that stand in a square of the ground, drawn as the
 * instances of one buffer.
 */
typedef struct {

  /**
   * @brief The tile's coordinates, in tiles from the world's origin.
   */
  int32_t tx, ty;

  /**
   * @brief Whether the slot holds a tile, which is ready once its buffer holds its clumps.
   */
  bool used, ready;

  /**
   * @brief The last frame the tile was in range, by which the least recently used is found.
   */
  int64_t frame;

  /**
   * @brief The buffer, which the slot keeps for the tiles it holds in turn, and the entity that draws
   * it.
   */
  RenderInstanceBuffer *buffer;
  RenderEntity entity;
} CGameGrassTile;

/**
 * @brief The `misc_grass` type: clumps of grass standing on the ground around the camera, thick enough
 * for a pilot to judge the last metres of a landing by. The ground is too wide to scatter as
 * `misc_vegetation` scatters trees, as the level loads, so the grass is built as the camera moves, in
 * tiles of the ground anchored at the world's origin. Each is placed by a sequence seeded from its
 * own coordinates, so that it comes back as it was, standing on the ground that a short trace finds
 * for each clump. A trace costs a fraction of a microsecond, so a tile is built whole, in the frame that
 * wants it. The tiles that lie ahead of the camera are built before it reaches them, into a cache that gives up the least recently used.
 * One entity grows one model, as `misc_vegetation` grows one species: a map that wants a meadow of
 * several places an entity for each, with seeds that differ.
 *
 * The tufts are grey, and each clump is tinted by the colour of the ground it stands on: the `colormap`
 * image, laid over the extent as the mask is, is sampled at the clump, so that grass is green over a
 * green field and straw over a dry one. Without one, the `color` key tints them all.
 */
typedef struct {

  /**
   * @brief The model every clump is, and its height, or `NULL` for none, in which case there is no grass.
   */
  const RenderModel *model;
  float modelHeight;

  /**
   * @brief The world units in a metre, the tiles' edge, and the distance the grass is drawn to, in
   * world units; and how tall the clumps stand, in metres.
   */
  float unitsPerMetre, tileSize, radius;
  Vec2 heights;

  /**
   * @brief The clumps' spacing, in metres; and the squares, `cells` by `cells`, that a tile is split
   * into at the density built, one try each, for which `placed` has room for `placedCapacity`.
   */
  float spacing;
  int32_t cells, placedCapacity;

  /**
   * @brief The density, which the cvar multiplies, and the seed.
   */
  float density;
  uint64_t seed;

  /**
   * @brief The density mask over the extent `size` about `origin`, or `NULL` for grass anywhere.
   */
  byte *mask;
  int32_t maskWidth, maskHeight;
  Vec2 origin, size;

  /**
   * @brief The colour map over the same extent, or `NULL` for none, shared by every `misc_grass` that
   * names the same image, and the name it was loaded by; and the colour that tints every clump when
   * there is none.
   */
  byte *colormap;
  int32_t colormapWidth, colormapHeight;
  char colormapName[MAX_QPATH];
  Vec3 color;

  /**
   * @brief The height from which the ground beneath a tile is sought: the entity's own, which stands
   * above the ground it covers and beneath the sky, as a `misc_vegetation`'s does.
   */
  float top;

  /**
   * @brief The cosine of the steepest slope a clump stands on.
   */
  float steepest;

  /**
   * @brief The tiles' slots, which are made once, as many as may be in range, and the density they
   * were built at.
   */
  CGameGrassTile *tiles;
  int32_t numTiles;
  float builtDensity;

  /**
   * @brief The tile being built, the try it has reached, the height of the ground at its center, the
   * clumps found so far, and the bounds of the map's models that stand in it, which the clumps keep
   * clear of. They hold a tile only while it is built.
   */
  CGameGrassTile *building;
  int32_t cursor;
  float groundZ;
  RenderInstance *placed;
  int32_t count;
  Box3 *occluders;
  int32_t numOccluders, occludersCapacity;

  /**
   * @brief Where the camera was the frame before, for the way it is going.
   */
  Vec2 previous;
  bool hasPrevious;

  /**
   * @brief The frame count.
   */
  int64_t frame;
} CGameMiscGrass;

/**
 * @return The slot for a tile to be built in: one that holds none, or that of the least recently used
 * tile that was not in range this frame. It is `NULL` if every tile is in range.
 */
static CGameGrassTile *Cg_misc_grass_acquire(CGameMiscGrass *grass) {

  CGameGrassTile *oldest = NULL;

  for (int32_t i = 0; i < grass->numTiles; i++) {
    CGameGrassTile *tile = &grass->tiles[i];

    if (!tile->used) {
      return tile;
    }

    if (tile->frame < grass->frame && (!oldest || tile->frame < oldest->frame)) {
      oldest = tile;
    }
  }

  return oldest;
}

/**
 * @brief Gathers the bounds of the map's models that stand in or near the tile, which are buildings,
 * so that no grass grows through them.
 */
static void Cg_misc_grass_occluders(CGameMiscGrass *grass, const CGameGrassTile *tile) {

  const float clearance = 1.5f * grass->unitsPerMetre;

  const Box3 area = Box3_Expand(MakeBox3(
    MakeVec3(tile->tx * grass->tileSize, tile->ty * grass->tileSize, -MAX_WORLD_COORD),
    MakeVec3((tile->tx + 1) * grass->tileSize, (tile->ty + 1) * grass->tileSize, MAX_WORLD_COORD)), clearance);

  grass->numOccluders = 0;

  for (uint32_t i = 0; i < cgameEntities->count; i++) {
    const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
    if (ent->clazz != &cgameMiscModel) {
      continue;
    }

    const RenderEntity *e = &((const CGameMiscModel *) ent->data)->entity;
    if (!e->model || !Box3_Intersects(area, e->absBounds)) {
      continue;
    }

    if (grass->numOccluders == grass->occludersCapacity) {
      const int32_t capacity = Maxi(grass->occludersCapacity * 2, 16);

      Box3 *grown = cgi.Malloc(capacity * sizeof(Box3), MEM_TAG_CGAME_LEVEL);
      if (grass->occluders) {
        memcpy(grown, grass->occluders, grass->numOccluders * sizeof(Box3));
        cgi.Free(grass->occluders);
      }

      grass->occluders = grown;
      grass->occludersCapacity = capacity;
    }

    grass->occluders[grass->numOccluders++] = Box3_Expand(e->absBounds, clearance);
  }
}

/**
 * @brief Sets the slot to build the tile at `tx`, `ty`, whose clumps the steps that follow find. Each
 * is stood on the ground within reach of the height of the tile's center, which is found here by a
 * trace through the whole world, so that the many traces that follow are short.
 */
static void Cg_misc_grass_start(CGameMiscGrass *grass, CGameGrassTile *tile, int32_t tx, int32_t ty) {

  tile->tx = tx;
  tile->ty = ty;
  tile->used = true;
  tile->ready = false;
  tile->frame = grass->frame;

  const int32_t capacity = grass->cells * grass->cells;

  if (!tile->buffer) {
    tile->buffer = cgi.CreateInstanceBuffer(NULL, capacity);

    tile->entity = (RenderEntity) {
      .id = &tile->entity,
      .model = grass->model,
      .instances = tile->buffer,
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
      .effects = EF_NO_SHADOW | EF_NO_SUBVIEW,
    };
  }

  grass->count = 0;

  // sought from the entity's height, not the top of the world: a map enclosed in sky would give
  // every tile the roof of its sky box for its ground, and grow its grass above the sky
  const Vec3 center = MakeVec3((tx + .5f) * grass->tileSize, (ty + .5f) * grass->tileSize, grass->top);
  const Vec3 below = MakeVec3(center.x, center.y, -MAX_WORLD_COORD);

  // the world alone: the frame's entities are not what grass stands on
  const CollisionTrace tr = cgi.BoxTrace(center, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

  // a tile over no ground has no grass, and is done at once
  grass->cursor = (tr.startSolid || tr.fraction == 1.f) ? capacity : 0;
  grass->groundZ = tr.end.z;
  grass->building = tile;

  Cg_misc_grass_occluders(grass, tile);
}

/**
 * @brief Gives the tile its clumps, to its buffer, once all its tries are made.
 */
static void Cg_misc_grass_finish(CGameMiscGrass *grass) {

  CGameGrassTile *tile = grass->building;

  cgi.UpdateInstanceBuffer(tile->buffer, grass->placed, grass->count);

  tile->ready = true;
  grass->building = NULL;
}

/**
 * @brief Makes all the building tile's tries, and gives it its clumps. A try finds its clump by the
 * mask and the density, outside the buildings, and then stands it on the ground beneath it, by a trace
 * from above to below the height of the tile's center.
 */
static void Cg_misc_grass_step(CGameMiscGrass *grass, float density) {

  const CGameGrassTile *tile = grass->building;

  const int32_t total = grass->cells * grass->cells;

  const float reach = 0.75f * grass->tileSize;
  const Vec2 mins = Vec2_Subtract(grass->origin, Vec2_Scale(grass->size, .5f));

  for (; grass->cursor < total; grass->cursor++) {

    const CGameGrassSample s = Cg_GrassSample(grass->seed, tile->tx, tile->ty, grass->cursor, grass->cells, grass->tileSize);

    // above 1, the density has packed the tries closer, and each stands as at 1
    float chance = Minf(density, 1.f);

    if (grass->mask) {
      const float fx = (s.point.x - mins.x) / grass->size.x, fy = (s.point.y - mins.y) / grass->size.y;
      if (fx < 0.f || fx > 1.f || fy < 0.f || fy > 1.f) {
        continue;
      }

      chance *= Cg_MaskSample(grass->mask, grass->maskWidth, grass->maskHeight, fx, fy);
    }

    if (s.chance >= chance) {
      continue;
    }

    bool occupied = false;
    for (int32_t i = 0; i < grass->numOccluders && !occupied; i++) {
      const Box3 box = grass->occluders[i];
      occupied = s.point.x > box.mins.x && s.point.x < box.maxs.x && s.point.y > box.mins.y && s.point.y < box.maxs.y;
    }
    if (occupied) {
      continue;
    }

    const Vec3 above = MakeVec3(s.point.x, s.point.y, grass->groundZ + reach);
    const Vec3 below = MakeVec3(s.point.x, s.point.y, grass->groundZ - reach);

    const CollisionTrace tr = cgi.BoxTrace(above, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

    // nor on what is not drawn, as the hull that a building stands in is not
    if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < grass->steepest || (tr.surface & SURF_NO_DRAW)) {
      continue;
    }

    const float height = Mixf(grass->heights.x, grass->heights.y, s.height) * grass->unitsPerMetre;

    // the ground's colour beneath the clump, if there is a map of it, by the clump's own brightness
    Vec3 tint = grass->color;
    if (grass->colormap) {
      tint = Cg_ColorMapSample(grass->colormap, grass->colormapWidth, grass->colormapHeight,
                               (s.point.x - mins.x) / grass->size.x, (s.point.y - mins.y) / grass->size.y);
      tint = Vec3_Scale(tint, GRASS_COLORMAP_GAIN);
    }

    const Vec4 color = Vec3_ToVec4(Vec3_Scale(tint, Mixf(.8f, 1.f, s.tint)), 1.f);

    // sunk a little, so that the foot of a clump does not show on a slope
    grass->placed[grass->count++] = (RenderInstance) {
      .origin = Vec3_Fmaf(tr.end, -.04f * height, Vec3_Up()),
      .angles = MakeVec3(0.f, s.yaw, 0.f),
      .scale = grass->modelHeight > 0.f ? height / grass->modelHeight : 1.f,
      .color = color,
    };
  }

  Cg_misc_grass_finish(grass);
}

/**
 * @return The tile at `tx`, `ty` in the cache, or `NULL`.
 */
static CGameGrassTile *Cg_misc_grass_find(CGameMiscGrass *grass, int32_t tx, int32_t ty) {

  for (int32_t i = 0; i < grass->numTiles; i++) {
    CGameGrassTile *tile = &grass->tiles[i];
    if (tile->used && tile->tx == tx && tile->ty == ty) {
      return tile;
    }
  }

  return NULL;
}

/**
 * @brief A tile that is not in the cache, and how far it is from where the camera is, or will be.
 */
typedef struct {
  int32_t tx, ty;
  float distance;
} CGameGrassMissing;

/**
 * @return True if nothing solid lies within `reach` below the point, so that the grass beneath it is
 * out of range.
 */
static bool Cg_misc_grass_above(const Vec3 point, float reach) {

  const Vec3 below = Vec3_Fmaf(point, -reach, Vec3_Up());
  const CollisionTrace tr = cgi.BoxTrace(point, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

  return tr.fraction == 1.f && !tr.startSolid;
}

/**
 * @return The share of its own density that a `misc_grass` grows in the season: none through winter's
 * snow. The grass is the season's that the level loaded in, as the ground is, whose colour tints it, so
 * that it does not stand white on the snow if the season turns before the next level.
 */
static float Cg_misc_grass_season(void) {
  return Str_Compare(Cg_Season(), "winter") ? 1.f : 0.f;
}

/**
 * @brief Follows `cg_grassDistance`, to which the grass is drawn, and makes the tiles' slots enough for
 * the tiles in range of the camera and of where it is going, and a few over. The slots only grow, and
 * keep the tiles they hold, so that a change of distance builds again only the tiles it brings in range.
 */
static void Cg_misc_grass_distance(CGameEntity *self) {

  CGameMiscGrass *grass = self->data;

  grass->radius = Maxf(cg_grassDistance->value, 0.f) * grass->unitsPerMetre;

  const int32_t across = 2 * (int32_t) ceilf((grass->radius + grass->tileSize) / grass->tileSize) + 1;
  const int32_t numTiles = across * across + 2 * across;

  if (numTiles <= grass->numTiles) {
    return;
  }

  CGameGrassTile *tiles = cgi.LinkMalloc(numTiles * sizeof(CGameGrassTile), self->data);

  if (grass->tiles) {
    memcpy(tiles, grass->tiles, grass->numTiles * sizeof(CGameGrassTile));

    // each tile's entity is known to the renderer by its address, and the one being built by ours
    for (int32_t i = 0; i < grass->numTiles; i++) {
      if (tiles[i].buffer) {
        tiles[i].entity.id = &tiles[i].entity;
      }
    }

    if (grass->building) {
      grass->building = tiles + (grass->building - grass->tiles);
    }

    cgi.Free(grass->tiles);
  }

  grass->tiles = tiles;
  grass->numTiles = numTiles;
}

/**
 * @brief Draws the tiles in range, and builds those that are missing, nearest first. The cache holds a tile as long as it is in range of where the camera is, or will be
 * in a second, and then lets it go as a new tile needs its slot.
 */
static void Cg_misc_grass_Think(CGameEntity *self) {

  CGameMiscGrass *grass = self->data;

  const float density = grass->density * cg_grassDensity->value * Cg_misc_grass_season();
  if (!grass->model || density <= 0.f) {
    return;
  }

  Cg_misc_grass_distance(self);
  if (grass->radius <= 0.f) {
    return;
  }

  // a density above 1 packs the tries closer, so the tiles are built again at their new spacing
  if (density != grass->builtDensity) {
    for (int32_t i = 0; i < grass->numTiles; i++) {
      grass->tiles[i].used = grass->tiles[i].ready = false;
    }
    grass->builtDensity = density;

    grass->cells = Cg_GrassCells(GRASS_TILE_METRES, grass->spacing, density);

    const int32_t capacity = grass->cells * grass->cells;
    if (capacity > grass->placedCapacity) {
      if (grass->placed) {
        cgi.Free(grass->placed);
      }
      grass->placed = cgi.LinkMalloc(capacity * sizeof(RenderInstance), self->data);
      grass->placedCapacity = capacity;
    }
  }

  grass->frame++;

  const Vec3 camera = cgi.view->origin;
  const Vec2 here = Vec3_XY(camera);
  const float seconds = cgi.client->worldMsec / 1000.f;

  const Vec2 ahead = Cg_GrassAhead(here, grass->hasPrevious ? grass->previous : here, seconds,
                                   GRASS_LEAD_SECONDS, 2.f * grass->tileSize);

  grass->previous = here;
  grass->hasPrevious = true;

  // grass is out of range from higher than its radius, anywhere around the camera, so that an
  // aircraft aloft builds none of it
  const float reach = grass->radius + grass->tileSize;
  if (Cg_misc_grass_above(camera, reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(grass->radius, 0.f, 0.f)), reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(-grass->radius, 0.f, 0.f)), reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(0.f, grass->radius, 0.f)), reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(0.f, -grass->radius, 0.f)), reach)) {
    return;
  }

  CGameGrassMissing missing[MAX_GRASS_MISSING];
  int32_t numMissing = 0;

  // the tiles within a tile of the radius are kept, and built, for the camera to come to them
  const float keep = grass->radius + grass->tileSize;

  const int32_t tx0 = Cg_GrassTile(Minf(here.x, ahead.x) - keep, grass->tileSize);
  const int32_t tx1 = Cg_GrassTile(Maxf(here.x, ahead.x) + keep, grass->tileSize);
  const int32_t ty0 = Cg_GrassTile(Minf(here.y, ahead.y) - keep, grass->tileSize);
  const int32_t ty1 = Cg_GrassTile(Maxf(here.y, ahead.y) + keep, grass->tileSize);

  for (int32_t ty = ty0; ty <= ty1; ty++) {
    for (int32_t tx = tx0; tx <= tx1; tx++) {

      const float distance = Cg_GrassTileDistance(tx, ty, grass->tileSize, here);
      const float soonest = Minf(distance, Cg_GrassTileDistance(tx, ty, grass->tileSize, ahead));
      if (soonest > keep) {
        continue;
      }

      CGameGrassTile *tile = Cg_misc_grass_find(grass, tx, ty);
      if (tile) {
        tile->frame = grass->frame;

        if (tile->ready && distance <= grass->radius) {
          if (tile->buffer->count) {
            tile->entity.fadeDistance = grass->radius;
            cgi.AddEntity(cgi.view, &tile->entity);
          }
        }
      } else if (numMissing < MAX_GRASS_MISSING) {
        missing[numMissing++] = (CGameGrassMissing) { .tx = tx, .ty = ty, .distance = soonest };
      }
    }
  }

  // nearest first, each in the frame that wants it
  for (;;) {

    int32_t next = -1;
    for (int32_t i = 0; i < numMissing; i++) {
      if (missing[i].distance >= 0.f && (next < 0 || missing[i].distance < missing[next].distance)) {
        next = i;
      }
    }

    if (next < 0) {
      break;
    }

    CGameGrassTile *tile = Cg_misc_grass_acquire(grass);
    if (!tile) {
      break;
    }

    Cg_misc_grass_start(grass, tile, missing[next].tx, missing[next].ty);
    missing[next].distance = -1.f;

    Cg_misc_grass_step(grass, density);
  }
}

/**
 * @brief Initializes a `misc_grass` from its definition. Its tiles are built as the camera moves.
 */
static void Cg_misc_grass_Init(CGameEntity *self) {

  CGameMiscGrass *grass = self->data;

  const Entity *model = cgi.EntityValue(self->def, "model");
  if (!(model->parsed & ENTITY_STRING)) {
    Cg_Warn("%s @ %s has no model specified\n", self->clazz->classname, vtos(self->origin));
    return;
  }

  grass->model = cgi.LoadModel(model->string);
  if (!grass->model) {
    Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), model->string);
    return;
  }

  grass->modelHeight = grass->model->bounds.maxs.z;
  grass->top = self->origin.z;

  grass->unitsPerMetre = cgi.EntityValue(self->def, "scale")->value ?: cgameUnitsPerMetre;
  grass->tileSize = GRASS_TILE_METRES * grass->unitsPerMetre;

  grass->spacing = cgi.EntityValue(self->def, "spacing")->value ?: 2.f;

  const Entity *heights = cgi.EntityValue(self->def, "height");
  grass->heights = (heights->parsed & ENTITY_VEC2) ? heights->vec2 : MakeVec2(.25f, .6f);

  const Entity *density = cgi.EntityValue(self->def, "density");
  grass->density = (density->parsed & ENTITY_FLOAT) ? density->value : 1.f;

  grass->seed = (uint64_t) cgi.EntityValue(self->def, "seed")->integer;

  const float slope = cgi.EntityValue(self->def, "max_slope")->value ?: 45.f;
  grass->steepest = cosf(Radians(slope)) - 1e-6f;

  // the green the tufts were painted before they were made grey, so that a map that names no colour
  // looks as it did
  const Entity *color = cgi.EntityValue(self->def, "color");
  grass->color = (color->parsed & ENTITY_VEC3) ? color->vec3 : MakeVec3(.44f, .58f, .33f);

  const Entity *mask = cgi.EntityValue(self->def, "mask");
  const Entity *colormap = cgi.EntityValue(self->def, "colormap");

  if ((mask->parsed | colormap->parsed) & ENTITY_STRING) {

    const Entity *size = cgi.EntityValue(self->def, "size");
    if (!(size->parsed & ENTITY_VEC2) || size->vec2.x <= 0.f || size->vec2.y <= 0.f) {
      Cg_Warn("%s @ %s has a mask or colormap but no size, the ground's extent it covers\n", self->clazz->classname, vtos(self->origin));
      grass->model = NULL;
      return;
    }

    grass->origin = Vec3_XY(self->origin);
    grass->size = size->vec2;
  }

  if (mask->parsed & ENTITY_STRING) {

    grass->mask = Cg_LoadMask(mask->string, Cg_MaskChannel(cgi.EntityValue(self->def, "channel")), self->data,
                              &grass->maskWidth, &grass->maskHeight);
    if (!grass->mask) {
      Cg_Warn("%s @ %s: Failed to load mask %s\n", self->clazz->classname, vtos(self->origin), mask->string);
      grass->model = NULL;
      return;
    }
  }

  // the colour map is shared by every grass that names it, as the three kinds of a meadow do
  if (colormap->parsed & ENTITY_STRING) {

    Str_Copy(grass->colormapName, colormap->string, sizeof(grass->colormapName));

    for (uint32_t i = 0; i < cgameEntities->count && !grass->colormap; i++) {
      const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
      if (ent != self && ent->clazz == &cgameMiscGrass) {
        const CGameMiscGrass *other = ent->data;
        if (other->colormap && !Str_Compare(other->colormapName, grass->colormapName)) {
          grass->colormap = other->colormap;
          grass->colormapWidth = other->colormapWidth;
          grass->colormapHeight = other->colormapHeight;
        }
      }
    }

    if (!grass->colormap) {
      grass->colormap = Cg_LoadColorMap(grass->colormapName, self->data, &grass->colormapWidth, &grass->colormapHeight);
      if (!grass->colormap) {
        Cg_Warn("%s @ %s: Failed to load colormap %s\n", self->clazz->classname, vtos(self->origin), grass->colormapName);
        grass->model = NULL;
        return;
      }
    }
  }

  Cg_misc_grass_distance(self);

  grass->builtDensity = -1.f;
}

/**
 * @brief The client-side entity class descriptor for `misc_grass`, clumps of grass around the camera.
 */
const CGameEntityClass cgameMiscGrass = {
  .classname = "misc_grass",
  .Init = Cg_misc_grass_Init,
  .Think = Cg_misc_grass_Think,
  .dataSize = sizeof(CGameMiscGrass)
};
