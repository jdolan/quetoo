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
 * model in each cell of the ground near the camera, which the renderer culls by its bounds and fades out at `cg_hedgeDistance`.
 * A cell is placed as the camera comes near it, and let go as it leaves, so that the map's 470,000 bushes are not placed at its
 * start.
 */

/**
 * @brief How far, in metres, the hedges and walls are drawn, which is as near as a cell is placed, and how far beyond that a
 * cell is kept before it is let go. Beyond the first the painted ground carries on.
 */
#define CG_HEDGE_DISTANCE_MIN 100.f
#define CG_HEDGE_DISTANCE_MAX 1500.f
#define CG_HEDGE_KEEP_MORE 80.f

/**
 * @brief The cells placed in a frame at most, which spreads a flight over a new cell's worth of hedges over a few.
 */
#define CG_HEDGE_PER_FRAME 12

/**
 * @brief The most pieces a cell holds, and the cells held.
 */
#define CG_HEDGE_MAX_PIECES 4096

/**
 * @brief How far a hedge leans, as a tree and grass do, and how fast its leaves shiver. A hedge is a dense, clipped bush 2.3 m
 * high, stiffer than a tree is tall: in a breeze of 3 m/s its top moves by 3 cm or so, and in a strong wind of 10 m/s by a
 * dozen. The wind and the propellers' wakes are read for each vertex where it stands, so that neighbours lean alike and
 * leave no gap, and the distant version of a piece leans as the near one does.
 */
#define CG_HEDGE_LEAN .005f
#define CG_HEDGE_SHIVER 3.f

/**
 * @brief One model's pieces in one cell, as the instances of one entity.
 */
typedef struct {
  RenderInstanceBuffer *buffer;
  int32_t count; // the instances held now, none for a cell that is not placed
  RenderEntity entity;
} CGameHedgeGroup;

/**
 * @brief A cell that is placed, with the groups drawn in it. A cell keeps its buffers when it is let go, and fills them again
 * when it is placed anew, as the grass's tiles do, so that no buffer is made or freed as the aircraft flies.
 */
typedef struct {
  bool used;
  int32_t cx, cy;
  CGameHedgeGroup groups[HEDGE_NUM_MODELS];
} CGameHedgeCell;

struct HedgeCandidate {
  int32_t cx, cy;
  float distance;
};

static struct {
  Hedges *hedges;
  HedgesImports imports;
  const RenderModel *models[HEDGE_NUM_MODELS];
  CGameHedgeCell *cells;
  struct HedgeCandidate *candidates; // the cells within the distance that are not yet placed, with how far
  int32_t numCells; // the room for them, from the distance that they are drawn to
  int32_t *table; // the index of a cell in `cells`, by a hash of where it is, or -1; made afresh each frame
  int32_t tableSize;
  float distance; // `cg_hedgeDistance` when the room was made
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
 * @brief Lets go of a cell, which keeps its buffers.
 */
static void Cg_hedges_release(CGameHedgeCell *cell) {

  cell->used = false;

  for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
    cell->groups[m].count = 0;
  }
}

/**
 * @brief Frees the buffers of the cells and the cells, which the cells' number changes with the distance.
 */
static void Cg_hedges_freeCells(void) {

  for (int32_t i = 0; i < module.numCells; i++) {
    for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
      if (module.cells[i].groups[m].buffer) {
        cgi.FreeInstanceBuffer(module.cells[i].groups[m].buffer);
      }
    }
  }

  // the cells are the client game's, and not the level's, so that they are here to be let go of
  if (module.cells) {
    cgi.Free(module.cells);
    cgi.Free(module.candidates);
    cgi.Free(module.table);
  }

  module.cells = NULL;
  module.candidates = NULL;
  module.table = NULL;
  module.numCells = 0;
}

/**
 * @brief Frees the instances of the level's hedges, which are gone with it.
 */
void Cg_ClearHedges(void) {

  Cg_hedges_freeCells();

  memset(&module, 0, sizeof(module));
}

/**
 * @brief Makes the instances of one model's pieces among those of a cell, as an entity. 
 */
static void Cg_hedges_group(CGameHedgeGroup *group, const RenderModel *model, HedgeModel which, const HedgePiece *pieces,
                            int32_t count) {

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

  group->count = 0;

  if (!n || !model) {
    return;
  }

  // the buffer that the cell held for this model is filled again, which grows it if it is too small, and is made the first time
  if (group->buffer) {
    cgi.UpdateInstanceBuffer(group->buffer, module.instances, n);
  } else {
    group->buffer = cgi.CreateInstanceBuffer(module.instances, n);
  }

  group->count = n;
  group->entity = (RenderEntity) {
    .id = group,
    .model = model,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .instances = group->buffer,
    .sway = Hedges_IsPlant(which) ? Cg_VegetationSway(CG_HEDGE_LEAN, CG_HEDGE_SHIVER) : Vec2_Zero(),
  };
}

/**
 * @return The slot in the table that a cell's hash starts at.
 */
static int32_t Cg_hedges_slot(int32_t cx, int32_t cy) {
  return (int32_t) (((uint32_t) cx * 73856093u ^ (uint32_t) cy * 19349663u) & (uint32_t) (module.tableSize - 1));
}

/**
 * @return The cell at the place, or -1 if none is placed there.
 */
static int32_t Cg_hedges_find(int32_t cx, int32_t cy) {

  for (int32_t slot = Cg_hedges_slot(cx, cy); module.table[slot] >= 0; slot = (slot + 1) & (module.tableSize - 1)) {
    const CGameHedgeCell *cell = &module.cells[module.table[slot]];
    if (cell->cx == cx && cell->cy == cy) {
      return module.table[slot];
    }
  }

  return -1;
}

/**
 * @brief Files a cell in the table.
 */
static void Cg_hedges_file(int32_t index) {

  int32_t slot = Cg_hedges_slot(module.cells[index].cx, module.cells[index].cy);
  while (module.table[slot] >= 0) {
    slot = (slot + 1) & (module.tableSize - 1);
  }

  module.table[slot] = index;
}

/**
 * @brief Places a cell's hedges and walls, and makes an entity of each model that stands in it.
 * @return False if there is no room for it among the cells held.
 */
static bool Cg_hedges_place(int32_t cx, int32_t cy) {

  static int32_t next;

  int32_t index = -1;
  for (int32_t n = 0; n < module.numCells && index < 0; n++) {
    const int32_t i = (next + n) % module.numCells;
    index = module.cells[i].used ? -1 : i;
  }

  if (index < 0) {
    return false;
  }

  next = index + 1;

  CGameHedgeCell *cell = &module.cells[index];
  cell->used = true;
  cell->cx = cx;
  cell->cy = cy;

  const int32_t count = Hedges_PlaceCell(module.hedges, &module.imports, cx, cy, module.pieces, CG_HEDGE_MAX_PIECES);

  for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
    Cg_hedges_group(&cell->groups[m], module.models[m], (HedgeModel) m, module.pieces, count);
  }

  Cg_hedges_file(index);

  return true;
}

/**
 * @return How far, in units, the eye is from the nearest of a cell's ground, or 0 if it is over it.
 */
static float Cg_hedges_distance(int32_t cx, int32_t cy, const Vec3 eye, float units) {

  const float dx = Maxf(0.f, Maxf(cx * HEDGE_CELL * units - eye.x, eye.x - (cx + 1) * HEDGE_CELL * units));
  const float dy = Maxf(0.f, Maxf(cy * HEDGE_CELL * units - eye.y, eye.y - (cy + 1) * HEDGE_CELL * units));

  return hypotf(dx, dy);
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

  const float metres = Clampf(cg_hedgeDistance->value, CG_HEDGE_DISTANCE_MIN, CG_HEDGE_DISTANCE_MAX);

  // the room for the cells that a distance draws is made again when it changes, and the cells with it
  if (!module.cells || metres != module.distance) {

    Cg_hedges_freeCells();

    const int32_t across = (int32_t) ceilf(2.f * (metres + CG_HEDGE_KEEP_MORE) / HEDGE_CELL) + 2;

    module.distance = metres;
    module.numCells = across * across;
    module.cells = cgi.Malloc(module.numCells * sizeof(CGameHedgeCell), MEM_TAG_CGAME);
    memset(module.cells, 0, module.numCells * sizeof(CGameHedgeCell));
    module.candidates = cgi.Malloc(module.numCells * sizeof(struct HedgeCandidate), MEM_TAG_CGAME);

    for (module.tableSize = 1; module.tableSize < module.numCells * 2; module.tableSize *= 2) {}
    module.table = cgi.Malloc(module.tableSize * sizeof(int32_t), MEM_TAG_CGAME);
  }

  const Vec3 eye = cgi.view->origin;
  const float units = cgameUnitsPerMetre;
  const float reach = metres * units;

  // let go the cells that are far behind, as the aircraft leaves them
  for (int32_t i = 0; i < module.numCells; i++) {
    CGameHedgeCell *cell = &module.cells[i];
    if (cell->used && Cg_hedges_distance(cell->cx, cell->cy, eye, units) > reach + CG_HEDGE_KEEP_MORE * units) {
      Cg_hedges_release(cell);
    }
  }

  // the cells that are held, found by place
  memset(module.table, 0xff, module.tableSize * sizeof(int32_t));
  for (int32_t i = 0; i < module.numCells; i++) {
    if (module.cells[i].used) {
      Cg_hedges_file(i);
    }
  }

  // the cells that come within the distance and are not held, and the nearest of them placed, a few to a frame: those under
  // the aircraft and ahead of it are the first to come, after a level loads or the view jumps
  const int32_t x0 = (int32_t) floorf((eye.x - reach) / (HEDGE_CELL * units)), x1 = (int32_t) floorf((eye.x + reach) / (HEDGE_CELL * units));
  const int32_t y0 = (int32_t) floorf((eye.y - reach) / (HEDGE_CELL * units)), y1 = (int32_t) floorf((eye.y + reach) / (HEDGE_CELL * units));

  int32_t numCandidates = 0;
  for (int32_t y = y0; y <= y1; y++) {
    for (int32_t x = x0; x <= x1; x++) {

      const float distance = Cg_hedges_distance(x, y, eye, units);
      if (distance > reach || Cg_hedges_find(x, y) >= 0 || numCandidates == module.numCells) {
        continue;
      }

      module.candidates[numCandidates++] = (struct HedgeCandidate) { .cx = x, .cy = y, .distance = distance };
    }
  }

  for (int32_t placed = 0; placed < CG_HEDGE_PER_FRAME && placed < numCandidates; placed++) {

    int32_t nearest = placed;
    for (int32_t i = placed + 1; i < numCandidates; i++) {
      if (module.candidates[i].distance < module.candidates[nearest].distance) {
        nearest = i;
      }
    }

    const struct HedgeCandidate chosen = module.candidates[nearest];
    module.candidates[nearest] = module.candidates[placed];

    if (!Cg_hedges_place(chosen.cx, chosen.cy)) {
      break;
    }
  }

  for (int32_t i = 0; i < module.numCells; i++) {
    for (int32_t m = 0; m < HEDGE_NUM_MODELS; m++) {
      CGameHedgeGroup *group = &module.cells[i].groups[m];
      if (group->count) {
        group->entity.fadeDistance = reach;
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
