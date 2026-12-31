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
 * model in each cell of the ground near the camera, which the renderer culls by its bounds and fades out at `CG_HEDGE_DISTANCE`.
 * A cell is placed as the camera comes near it, and let go as it leaves, so that the map's 470,000 bushes are not placed at its
 * start.
 */

/**
 * @brief How far, in metres, the hedges and walls are drawn, which is as near as a cell is placed, and how far beyond that a
 * cell is kept before it is let go. Beyond the first the painted ground carries on.
 */
#define CG_HEDGE_DISTANCE 400.f
#define CG_HEDGE_KEEP 480.f

/**
 * @brief How far beyond `HEDGE_NEAR_DISTANCE` a cell keeps its near pieces, so that one at the edge does not flicker.
 */
#define CG_HEDGE_NEAR_KEEP (HEDGE_NEAR_DISTANCE + 32.f)

/**
 * @brief The cells placed in a frame at most, which spreads a flight over a new cell's worth of hedges over a few.
 */
#define CG_HEDGE_PER_FRAME 6

/**
 * @brief The most pieces a cell holds, and the cells held.
 */
#define CG_HEDGE_MAX_PIECES 4096
#define CG_HEDGE_MAX_CELLS 384

/**
 * @brief One model's pieces in one cell, as the instances of one entity.
 */
typedef struct {
  RenderInstanceBuffer *buffer;
  RenderEntity entity;
} CGameHedgeGroup;

/**
 * @brief A cell that is placed, with the groups drawn in it.
 */
typedef struct {
  bool used;
  int32_t cx, cy;
  CGameHedgeGroup groups[HEDGE_NUM_MODELS];
  CGameHedgeGroup near[HEDGE_NUM_MODELS]; // the models in `hedgeNearModels`, while the cell is within `HEDGE_NEAR_DISTANCE`
  HedgePiece *pieces; // kept for the near groups, which are made as the camera comes near
  int32_t numPieces;
} CGameHedgeCell;

static struct {
  Hedges *hedges;
  HedgesImports imports;
  const RenderModel *models[HEDGE_NUM_MODELS];
  const RenderModel *nearModels[HEDGE_NUM_MODELS];
  CGameHedgeCell cells[CG_HEDGE_MAX_CELLS];
  HedgePiece *pieces;
  RenderInstance *instances;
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
 * @brief Lets go of a group's instances.
 */
static void Cg_hedges_releaseGroup(CGameHedgeGroup *group) {

  if (group->buffer) {
    cgi.FreeInstanceBuffer(group->buffer);
  }

  memset(group, 0, sizeof(*group));
}

/**
 * @brief Lets go of a cell's instances.
 */
static void Cg_hedges_release(CGameHedgeCell *cell) {

  for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
    Cg_hedges_releaseGroup(&cell->groups[m]);
    Cg_hedges_releaseGroup(&cell->near[m]);
  }

  cgi.Free(cell->pieces);
  memset(cell, 0, sizeof(*cell));
}

/**
 * @brief Frees the instances of the level's hedges, which are gone with it.
 */
void Cg_ClearHedges(void) {

  for (int32_t i = 0; i < CG_HEDGE_MAX_CELLS; i++) {
    if (module.cells[i].used) {
      Cg_hedges_release(&module.cells[i]);
    }
  }

  memset(&module, 0, sizeof(module));
}

/**
 * @brief Makes the instances of one model's pieces among those of a cell, as an entity. The near model is not to cast shadows,
 * which the far model beneath it does.
 */
static void Cg_hedges_group(CGameHedgeGroup *group, const RenderModel *model, HedgeModel which, const HedgePiece *pieces,
                            int32_t count, int32_t effects) {

  int32_t n = 0;
  for (int32_t i = 0; i < count; i++) {
    const HedgePiece *piece = &pieces[i];
    if (piece->model == which) {
      module.instances[n++] = (RenderInstance) {
        .origin = piece->origin,
        .angles = MakeVec3(piece->pitch, piece->yaw, 0.f),
        .scale = piece->scale,
        .color = Vec4_One(),
      };
    }
  }

  if (!n || !model) {
    return;
  }

  group->buffer = cgi.CreateInstanceBuffer(module.instances, n);
  group->entity = (RenderEntity) {
    .id = group,
    .model = model,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .instances = group->buffer,
    .effects = effects,
  };
}

/**
 * @brief Places a cell's hedges and walls, and makes an entity of each model that stands in it.
 * @return False if there is no room for it among the cells held.
 */
static bool Cg_hedges_place(int32_t cx, int32_t cy) {

  CGameHedgeCell *cell = NULL;
  for (int32_t i = 0; i < CG_HEDGE_MAX_CELLS && !cell; i++) {
    cell = module.cells[i].used ? NULL : &module.cells[i];
  }

  if (!cell) {
    return false;
  }

  *cell = (CGameHedgeCell) { .used = true, .cx = cx, .cy = cy };

  const HedgeStyle style = (HedgeStyle) Mini(Maxi(cg_hedgeStyle->integer, HEDGE_STYLE_BUSHES), HEDGE_STYLE_PIECES);
  const int32_t count = Hedges_PlaceCell(module.hedges, &module.imports, cx, cy, style, module.pieces, CG_HEDGE_MAX_PIECES);

  if (count) {
    cell->pieces = cgi.Malloc(count * sizeof(HedgePiece), MEM_TAG_CGAME_LEVEL);
    memcpy(cell->pieces, module.pieces, count * sizeof(HedgePiece));
    cell->numPieces = count;
  }

  for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
    Cg_hedges_group(&cell->groups[m], module.models[m], (HedgeModel) m, cell->pieces, count, 0);
  }

  return true;
}

/**
 * @brief Prepares the level's hedges as it loads, once its models are: reads the borders file, which places nothing yet.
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

  module.imports = (HedgesImports) {
    .trace = Cg_hedges_trace,
    .allocate = Cg_hedges_alloc,
    .deallocate = cgi.Free,
  };

  module.hedges = Hedges_Load(data, (size_t) size, &module.imports);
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
    if (hedgeNearModels[m]) {
      module.nearModels[m] = cgi.LoadModel(hedgeNearModels[m]);
    }
  }

  module.pieces = cgi.Malloc(CG_HEDGE_MAX_PIECES * sizeof(HedgePiece), MEM_TAG_CGAME_LEVEL);
  module.instances = cgi.Malloc(CG_HEDGE_MAX_PIECES * sizeof(RenderInstance), MEM_TAG_CGAME_LEVEL);

  Cg_Debug("hedges: %d segments, %d runs, %.0f m\n", module.hedges->numSegments, module.hedges->numRuns, module.hedges->metres);
}

/**
 * @see cg_aces.h
 */
void Cg_AddHedges(void) {

  if (!module.hedges) {
    return;
  }

  const Vec3 eye = cgi.view->origin;
  const float units = cgameUnitsPerMetre;

  // a change of style places everything again
  if (cg_hedgeStyle->modified) {
    cg_hedgeStyle->modified = false;
    for (int32_t i = 0; i < CG_HEDGE_MAX_CELLS; i++) {
      if (module.cells[i].used) {
        Cg_hedges_release(&module.cells[i]);
      }
    }
  }

  // let go the cells that are far behind, as the aircraft leaves them
  for (int32_t i = 0; i < CG_HEDGE_MAX_CELLS; i++) {
    CGameHedgeCell *cell = &module.cells[i];
    if (!cell->used) {
      continue;
    }
    const float dx = Maxf(0.f, Maxf(cell->cx * HEDGE_CELL * units - eye.x, eye.x - (cell->cx + 1) * HEDGE_CELL * units));
    const float dy = Maxf(0.f, Maxf(cell->cy * HEDGE_CELL * units - eye.y, eye.y - (cell->cy + 1) * HEDGE_CELL * units));
    const float distance = hypotf(dx, dy);
    if (distance > CG_HEDGE_KEEP * units) {
      Cg_hedges_release(cell);
      continue;
    }

    // the near pieces, within their distance only
    for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
      if (!module.nearModels[m]) {
        continue;
      }
      if (distance > CG_HEDGE_NEAR_KEEP * units) {
        Cg_hedges_releaseGroup(&cell->near[m]);
      } else if (distance <= HEDGE_NEAR_DISTANCE * units && !cell->near[m].buffer) {
        Cg_hedges_group(&cell->near[m], module.nearModels[m], (HedgeModel) m, cell->pieces, cell->numPieces, EF_NO_SHADOW);
      }
    }
  }

  // place the cells that come within the distance, a few to a frame
  const float reach = CG_HEDGE_DISTANCE * units;
  const int32_t x0 = (int32_t) floorf((eye.x - reach) / (HEDGE_CELL * units)), x1 = (int32_t) floorf((eye.x + reach) / (HEDGE_CELL * units));
  const int32_t y0 = (int32_t) floorf((eye.y - reach) / (HEDGE_CELL * units)), y1 = (int32_t) floorf((eye.y + reach) / (HEDGE_CELL * units));

  int32_t placed = 0;
  for (int32_t y = y0; y <= y1 && placed < CG_HEDGE_PER_FRAME; y++) {
    for (int32_t x = x0; x <= x1 && placed < CG_HEDGE_PER_FRAME; x++) {

      const float dx = Maxf(0.f, Maxf(x * HEDGE_CELL * units - eye.x, eye.x - (x + 1) * HEDGE_CELL * units));
      const float dy = Maxf(0.f, Maxf(y * HEDGE_CELL * units - eye.y, eye.y - (y + 1) * HEDGE_CELL * units));
      if (hypotf(dx, dy) > reach) {
        continue;
      }

      bool held = false;
      for (int32_t i = 0; i < CG_HEDGE_MAX_CELLS && !held; i++) {
        held = module.cells[i].used && module.cells[i].cx == x && module.cells[i].cy == y;
      }

      if (!held && Cg_hedges_place(x, y)) {
        placed++;
      }
    }
  }

  for (int32_t i = 0; i < CG_HEDGE_MAX_CELLS; i++) {
    for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
      CGameHedgeGroup *group = &module.cells[i].groups[m];
      if (group->buffer) {
        group->entity.fadeDistance = reach;
        cgi.AddEntity(cgi.view, &group->entity);
      }
      group = &module.cells[i].near[m];
      if (group->buffer) {
        group->entity.fadeDistance = HEDGE_NEAR_DISTANCE * units;
        cgi.AddEntity(cgi.view, &group->entity);
      }
    }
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
