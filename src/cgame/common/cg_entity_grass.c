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
      .effects = EF_SCENERY | EF_NO_SHADOW | EF_NO_SUBVIEW,
      .fadeDistance = grass->radius,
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
 * @brief The tail of `Cg_GrassDensity`: every `misc_grass` as dense as it says.
 */
static float Cg_GrassDensity_Common(const CGameEntity *grass) {
  return 1.f;
}

CGameGrassDensityHook Cg_GrassDensity = Cg_GrassDensity_Common;

/**
 * @brief Draws the tiles in range, and builds those that are missing, nearest first. The cache holds a tile as long as it is in range of where the camera is, or will be
 * in a second, and then lets it go as a new tile needs its slot.
 */
static void Cg_misc_grass_Think(CGameEntity *self) {

  CGameMiscGrass *grass = self->data;

  const float density = grass->density * cg_grassDensity->value * Cg_GrassDensity(self);
  if (!grass->model || density <= 0.f) {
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
  grass->radius = (cgi.EntityValue(self->def, "radius")->value ?: 150.f) * grass->unitsPerMetre;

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

  // enough slots for the tiles in range of the camera and of where it is going, and a few over
  const int32_t across = 2 * (int32_t) ceilf((grass->radius + grass->tileSize) / grass->tileSize) + 1;
  grass->numTiles = across * across + 2 * across;
  grass->tiles = cgi.LinkMalloc(grass->numTiles * sizeof(CGameGrassTile), self->data);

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
