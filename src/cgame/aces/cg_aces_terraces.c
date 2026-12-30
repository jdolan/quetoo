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
#include "cg_aces_placement.h"
#include "bg_vegetation.h"

/**
 * @file
 * @brief A town of too many houses to be the map's brushes, `misc_terraces`: the terraces of the list that
 * londonfu writes, drawn instanced, their walls and roofs to the entity's `distance`, and what stands about
 * them, their chimneys and yards, to `cg_buildingDistance`. Nothing strikes them: the map holds an undrawn
 * solid where they stand.
 */

/**
 * @brief How far, in metres, walls and roofs are drawn without a `distance` of the entity's own, and how far
 * what stands about them is drawn for a player whose buildings are drawn at any distance.
 */
#define CG_TERRACES_DISTANCE 6000.f
#define CG_TERRACES_NEAR 1024.f

/**
 * @brief The cells, in metres, that the terraces of one model are drawn together in: the walls and roofs, seen
 * far off, and what stands about them, whose cells are finer to be culled sooner. Each cell is a draw for each
 * model, in each pass, so that it is their number that costs: London's ran at half the rate in cells of 512 m.
 */
#define CG_TERRACES_CELL 1024.f
#define CG_TERRACES_NEAR_CELL 256.f

/**
 * @brief How far, in metres, a model may reach beyond where it stands.
 */
#define CG_TERRACES_REACH 32.f

/**
 * @brief The terraces of one model that stand in one cell.
 */
typedef struct {
  RenderEntity entity;
  Box3 bounds; // of where they stand
  bool isNear;
} CGameTerraceGroup;

/**
 * @brief The `misc_terraces` type.
 */
typedef struct {
  float distance; // metres, of the walls and roofs
  CGameTerraceGroup *groups;
  int32_t numGroups;
} CGameMiscTerraces;

/**
 * @return The placement of a terrace of the list, its bricks and slates a shade of their own.
 */
static RenderInstance Cg_misc_terraces_instance(const CGameTerrace *t, int32_t index) {

  const uint64_t hash = Vegetation_Mix64((uint64_t) index);
  const float shade = Mixf(.86f, 1.06f, (hash & 0xff) / 255.f);
  const float warmth = ((hash >> 8 & 0xff) / 255.f - .5f) * .06f;

  return (RenderInstance) {
    .origin = MakeVec3(LittleFloat(t->x), LittleFloat(t->y), LittleFloat(t->z)),
    .angles = MakeVec3(0.f, (uint16_t) LittleShort((int16_t) t->turn) * (360.f / 65536.f), 0.f),
    .scale = 1.f,
    .color = MakeVec4(shade * (1.f + warmth), shade, shade * (1.f - warmth), 1.f),
  };
}

/**
 * @return True if the references are of one model and cell, and so drawn together.
 */
static bool Cg_misc_terraces_together(const CGameTerraceRef *a, const CGameTerraceRef *b) {
  return a->model == b->model && a->cx == b->cx && a->cy == b->cy;
}

/**
 * @brief Groups the list's terraces by model and cell, at any distance and near by, and instances each group.
 */
static void Cg_misc_terraces_build(CGameEntity *self, const CGameTerraces *town) {

  CGameMiscTerraces *terraces = self->data;

  const RenderModel *models[CG_TERRACES_NONE] = { NULL };
  for (int32_t i = 0; i < town->numModels; i++) {
    const char *name = town->models + i * CG_TERRACES_NAME;
    if (!(models[i] = cgi.LoadModel(name))) {
      Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), name);
    }
  }

  CGameTerraceRef *refs[2];
  int32_t counts[2], numGroups = 0;

  for (int32_t level = 0; level < 2; level++) {
    const float cell = (level ? CG_TERRACES_NEAR_CELL : CG_TERRACES_CELL) * cgameUnitsPerMetre;

    refs[level] = cgi.Malloc(Maxi(town->numTerraces, 1) * sizeof(CGameTerraceRef), MEM_TAG_CGAME_LEVEL);
    counts[level] = Cg_SortTerraces(town, level, cell, refs[level]);

    for (int32_t i = 0; i < counts[level]; i++) {
      if (!i || !Cg_misc_terraces_together(&refs[level][i - 1], &refs[level][i])) {
        numGroups++;
      }
    }
  }

  terraces->groups = cgi.LinkMalloc(Maxi(numGroups, 1) * sizeof(CGameTerraceGroup), self->data);

  RenderInstance *instances = cgi.Malloc(Maxi(town->numTerraces, 1) * sizeof(RenderInstance), MEM_TAG_CGAME_LEVEL);

  for (int32_t level = 0; level < 2; level++) {
    for (int32_t i = 0, next; i < counts[level]; i = next) {
      const CGameTerraceRef *first = &refs[level][i];

      Box3 bounds = Box3_Null();
      for (next = i; next < counts[level] && Cg_misc_terraces_together(first, &refs[level][next]); next++) {
        const int32_t index = refs[level][next].terrace;
        instances[next - i] = Cg_misc_terraces_instance(&town->terraces[index], index);
        bounds = Box3_Append(bounds, instances[next - i].origin);
      }

      if (!models[first->model]) {
        continue;
      }

      CGameTerraceGroup *group = &terraces->groups[terraces->numGroups++];
      *group = (CGameTerraceGroup) {
        .entity = {
          .id = group,
          .model = models[first->model],
          .scale = 1.f,
          .lerp = 1.f,
          .color = Vec4_One(),
          .instances = cgi.CreateInstanceBuffer(instances, next - i),
        },
        .bounds = bounds,
        .isNear = level,
      };
    }

    cgi.Free(refs[level]);
  }

  cgi.Free(instances);

  Cg_Debug("%s: %d terraces in %d groups\n", self->clazz->classname, town->numTerraces, terraces->numGroups);
}

/**
 * @brief Reads a `misc_terraces`'s list and instances its terraces, as the level loads.
 */
static void Cg_misc_terraces_Init(CGameEntity *self) {

  CGameMiscTerraces *terraces = self->data;

  terraces->distance = Maxf(cgi.EntityValue(self->def, "distance")->value, 0.f) ?: CG_TERRACES_DISTANCE;

  const Entity *list = cgi.EntityValue(self->def, "list");
  if (!(list->parsed & ENTITY_STRING)) {
    Cg_Warn("%s @ %s has no list of terraces\n", self->clazz->classname, vtos(self->origin));
    return;
  }

  cgi.LoadingProgress(-1, "terraces");

  void *data = NULL;
  const int64_t size = cgi.LoadFile(list->string, &data);
  if (size < 0) {
    Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), list->string);
    return;
  }

  CGameTerraces town;
  if (Cg_ParseTerraces(data, size, &town)) {
    Cg_misc_terraces_build(self, &town);
  } else {
    Cg_Warn("%s @ %s: %s is no list of terraces\n", self->clazz->classname, vtos(self->origin), list->string);
  }

  cgi.FreeFile(data);
}

/**
 * @brief Adds the groups that are near enough to be drawn to the view. The renderer culls them by what it
 * shows; this spares it the many that lie beyond their distance.
 */
static void Cg_misc_terraces_Think(CGameEntity *self) {

  CGameMiscTerraces *terraces = self->data;

  const float buildings = cg_buildingDistance->value > 0.f ? cg_buildingDistance->value : CG_TERRACES_NEAR;

  // the last of the sun's shadow maps spans the whole world, at some metres to a texel: every group beyond the
  // others would be drawn into it, which cost London half its frame rate, for shadows too fine to show there
  const float shadows = cgi.GetCvarValue("r_shadowDirectionalDistance");

  const float fades[2] = {
    terraces->distance * cgameUnitsPerMetre,
    Minf(buildings, terraces->distance) * cgameUnitsPerMetre,
  };

  CGameTerraceGroup *group = terraces->groups;
  for (int32_t i = 0; i < terraces->numGroups; i++, group++) {
    const float fade = fades[group->isNear];

    const float distance = Vec3_Distance(Box3_ClampPoint(group->bounds, cgi.view->origin), cgi.view->origin);
    if (distance > fade + CG_TERRACES_REACH * cgameUnitsPerMetre) {
      continue;
    }

    group->entity.fadeDistance = fade;
    group->entity.effects = distance > shadows ? EF_NO_SHADOW : 0;
    cgi.AddEntity(cgi.view, &group->entity);
  }
}

/**
 * @brief The client-side entity class descriptor for `misc_terraces`.
 */
const CGameEntityClass cgameMiscTerraces = {
  .classname = "misc_terraces",
  .Init = Cg_misc_terraces_Init,
  .Think = Cg_misc_terraces_Think,
  .dataSize = sizeof(CGameMiscTerraces)
};
