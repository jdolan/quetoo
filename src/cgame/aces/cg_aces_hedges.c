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
#include "bg_hedges.h"

/**
 * @file
 * @brief The hedges and dry stone walls along the fields' borders, which the client game alone draws, from the map's
 * `charts/<map>/borders.dat`: the bushes and pieces of wall that `Hedges_Load` places, drawn instanced, an entity for each
 * model in each cell of the ground, which the renderer culls by its bounds and fades out at `CG_HEDGE_DISTANCE`.
 */

/**
 * @brief How far, in metres, the hedges and walls are drawn, and the edge of the cells that they are drawn in. Beyond that
 * the painted ground carries on.
 */
#define CG_HEDGE_DISTANCE 400.f
#define CG_HEDGE_CELL 128.f

/**
 * @brief One model's pieces in one cell, as the instances of one entity.
 */
typedef struct {
  RenderInstanceBuffer *buffer;
  RenderEntity entity;
} CGameHedgeGroup;

static struct {
  Hedges *hedges;
  const RenderModel *models[HEDGE_NUM_MODELS];
  CGameHedgeGroup *groups;
  int32_t numGroups;
  int64_t numPieces;
} module;

/**
 * @brief The allocator that the hedges use: the level's.
 */
static void *Cg_hedges_alloc(size_t size) {
  return cgi.Malloc(size, MEM_TAG_CGAME_LEVEL);
}

/**
 * @brief The trace that places a hedge on the ground.
 */
static CollisionTrace Cg_hedges_trace(const Vec3 start, const Vec3 end, const Box3 bounds, int32_t headNode, int32_t contents) {
  return cgi.BoxTrace(start, end, bounds, headNode, contents);
}

/**
 * @brief A piece, with the group that it stands in, for sorting.
 */
typedef struct {
  int64_t key;
  int32_t index;
} CGameHedgeKey;

/**
 * @brief Orders pieces by the cell and the model that they stand in, which a group is made of.
 */
static int Cg_hedges_compare(const void *a, const void *b) {
  const CGameHedgeKey *ka = a, *kb = b;
  return ka->key < kb->key ? -1 : ka->key > kb->key ? 1 : 0;
}

/**
 * @brief Frees the instances of the level's hedges, which are gone with it.
 */
void Cg_ClearHedges(void) {

  for (int32_t i = 0; i < module.numGroups; i++) {
    if (module.groups[i].buffer) {
      cgi.FreeInstanceBuffer(module.groups[i].buffer);
    }
  }

  memset(&module, 0, sizeof(module));
}

/**
 * @brief Places the level's hedges and builds their instances, as the level loads, once its models are.
 */
static void Cg_misc_hedges_PostInit(void) {

  Cg_ClearHedges();

  char path[MAX_QPATH];
  Cg_LevelFile(path, sizeof(path), "charts", "borders.dat");
  if (!*path) {
    return;
  }

  void *data = NULL;
  const int64_t size = cgi.LoadFile(path, &data);
  if (size <= 0 || !data) {
    return;
  }

  cgi.LoadingProgress(-1, "hedges");

  const uint64_t start = SDL_GetTicksNS();

  const HedgesImports imports = {
    .trace = Cg_hedges_trace,
    .allocate = Cg_hedges_alloc,
    .deallocate = cgi.Free,
  };

  module.hedges = Hedges_Load(data, (size_t) size, &imports);
  cgi.FreeFile(data);

  if (!module.hedges) {
    Cg_Warn("%s is not a borders file of this version\n", path);
    return;
  }

  for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
    module.models[m] = cgi.LoadModel(hedgeModels[m]);
    if (!module.models[m]) {
      Cg_Warn("Failed to load %s\n", hedgeModels[m]);
    }
  }

  const int32_t count = module.hedges->numPieces;
  module.numPieces = count;

  CGameHedgeKey *keys = cgi.Malloc(Maxi(count, 1) * sizeof(CGameHedgeKey), MEM_TAG_CGAME_LEVEL);
  for (int32_t i = 0; i < count; i++) {
    const HedgePiece *piece = &module.hedges->pieces[i];
    const int64_t cell = Cg_EntityInstancedKey(piece->origin, CG_HEDGE_CELL);
    keys[i] = (CGameHedgeKey) { .key = cell * HEDGE_NUM_MODELS + piece->model, .index = i };
  }
  qsort(keys, count, sizeof(CGameHedgeKey), Cg_hedges_compare);

  int32_t groups = 0;
  for (int32_t i = 0; i < count; i++) {
    groups += !i || keys[i].key != keys[i - 1].key;
  }

  module.groups = cgi.Malloc(Maxi(groups, 1) * sizeof(CGameHedgeGroup), MEM_TAG_CGAME_LEVEL);

  RenderInstance *instances = cgi.Malloc(Maxi(count, 1) * sizeof(RenderInstance), MEM_TAG_CGAME_LEVEL);

  for (int32_t i = 0; i < count; ) {

    int32_t n = 0;
    const int64_t key = keys[i].key;
    HedgeModel model = HEDGE_NUM_MODELS;

    for (; i < count && keys[i].key == key; i++) {
      const HedgePiece *piece = &module.hedges->pieces[keys[i].index];
      model = piece->model;
      instances[n++] = (RenderInstance) {
        .origin = piece->origin,
        .angles = MakeVec3(0.f, piece->yaw, 0.f),
        .scale = piece->scale,
        .color = Vec4_One(),
      };
    }

    if (!module.models[model]) {
      continue;
    }

    CGameHedgeGroup *group = &module.groups[module.numGroups++];
    group->buffer = cgi.CreateInstanceBuffer(instances, n);
    group->entity = (RenderEntity) {
      .id = group,
      .model = module.models[model],
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
      .instances = group->buffer,
    };
  }

  cgi.Free(instances);
  cgi.Free(keys);

  Cg_Debug("hedges: %d segments, %.0f m, %d pieces in %d groups, in %.1f ms\n", module.hedges->numSegments,
           module.hedges->metres, count, module.numGroups, (SDL_GetTicksNS() - start) / 1e6);
}

/**
 * @see cg_aces.h
 */
void Cg_AddHedges(void) {

  const float distance = CG_HEDGE_DISTANCE * cgameUnitsPerMetre;

  for (int32_t i = 0; i < module.numGroups; i++) {
    module.groups[i].entity.fadeDistance = distance;
    cgi.AddEntity(cgi.view, &module.groups[i].entity);
  }
}

/**
 * @brief The client-side entity class descriptor for the hedges, which stand where the map's borders file says, and
 * need no entity of their own.
 */
const CGameEntityClass cgameMiscHedges = {
  .classname = "misc_hedges",
  .PostInit = Cg_misc_hedges_PostInit,
};
