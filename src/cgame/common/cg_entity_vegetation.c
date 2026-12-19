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

#include "cg_local.h"
#include "cg_entity_instance.h"
#include "cg_grass.h"

/**
 * @brief The most keep-out circles a `misc_vegetation` takes.
 */
#define MAX_VEGETATION_KEEP_OUTS 16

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
   * @brief Circles, as x, y and radius, in which none stands.
   */
  Vec3 keepOuts[MAX_VEGETATION_KEEP_OUTS];
  int32_t numKeepOuts;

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
 * @return True if a `misc_model` stands within `clearance` of the point, as a building does.
 */
static bool Cg_misc_vegetation_occupied(const Vec3 point, float clearance) {

  for (uint32_t i = 0; i < cgameEntities->count; i++) {
    const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
    if (ent->clazz != &cgameMiscModel) {
      continue;
    }

    const RenderEntity *e = &((const CGameMiscModel *) ent->data)->entity;
    if (e->model &&
        point.x > e->absBounds.mins.x - clearance && point.x < e->absBounds.maxs.x + clearance &&
        point.y > e->absBounds.mins.y - clearance && point.y < e->absBounds.maxs.y + clearance) {
      return true;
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
      .effects = EF_SCENERY,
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

    bool kept = false;
    for (int32_t k = 0; k < vegetation->numKeepOuts && !kept; k++) {
      const Vec3 keep = vegetation->keepOuts[k];
      kept = Vec2_Distance(Vec3_XY(point), Vec3_XY(keep)) <= keep.z;
    }
    if (kept) {
      continue;
    }

    // the world alone: this runs as the level loads, when the frame has no entities to trace
    const Vec3 below = MakeVec3(point.x, point.y, -MAX_WORLD_COORD);
    const CollisionTrace tr = cgi.BoxTrace(point, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);
    // nor on what is not drawn, as the hull that a building stands in is not
    if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < vegetation->steepest || (tr.surface & SURF_NO_DRAW)) {
      continue;
    }

    if (Cg_misc_vegetation_occupied(tr.end, 2.f)) {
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

  const Entity *keepOut = cgi.EntityValue(self->def, "keep_out");
  if (keepOut->parsed & ENTITY_STRING) {
    Parser parser = Parse_Init(keepOut->string, PARSER_NO_COMMENTS);
    while (vegetation->numKeepOuts < MAX_VEGETATION_KEEP_OUTS &&
           Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, vegetation->keepOuts[vegetation->numKeepOuts].xyz, 3) == 3) {
      vegetation->numKeepOuts++;
    }
  }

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
 * them to the view, an instanced entity for each block they stand in. They are scenery, which the
 * renderer draws only within `r_entityDistance`.
 */
static void Cg_misc_vegetation_Think(CGameEntity *self) {

  CGameMiscVegetation *vegetation = self->data;

  if (vegetation->density != cg_vegetationDensity->value) {
    Cg_misc_vegetation_density(self, cg_vegetationDensity->value);
  }

  if (vegetation->instancedModels != vegetation->active) {
    Cg_misc_vegetation_instanced_fill(self);
  }

  for (int32_t i = 0; i < vegetation->numInstanced; i++) {
    if (vegetation->instanced[i].buffer) {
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
