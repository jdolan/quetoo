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

#include "r_local.h"

/**
 * @brief Updates the entity's world-space bounds.
 */
static void R_SetEntityBounds(RenderEntity *e) {
  if (e->model && !Box3_IsNull(e->model->bounds)) {
    e->absModelBounds = Mat4_TransformBounds(e->matrix, e->model->bounds);
  } else {
    e->absModelBounds = e->absBounds;
  }
}

/**
 * @return Whether the entity is visible, culled or occluded.
 */
RenderVisibility R_CullEntity(const RenderView *view, const RenderEntity *e) {

  if (view->type == VIEW_PLAYER_MODEL) {
    return VISIBILITY_VISIBLE;
  }

  if (e->parent) {
    return VISIBILITY_VISIBLE;
  }

  if (e->effects & (EF_WORLD | EF_SELF | EF_WEAPON)) {
    return VISIBILITY_VISIBLE;
  }

  if (Box3_IsNull(e->absModelBounds)) {
    return VISIBILITY_CULLED;
  }

  // a client, and a corpse, which is one too, are never occluded: the block queries are the world's
  // alone, so they hide a box that lies in no visible block, as one beyond the world or in the sky
  // above it does, and they lag a fast mover by a frame or two. They are culled by the frustum only,
  // and not by distance, which is `EF_SCENERY`'s alone.
  if (e->effects & EF_CLIENT) {
    return R_CullBox(view, e->absModelBounds) ? VISIBILITY_CULLED : VISIBILITY_VISIBLE;
  }

  return R_CulludeBox(view, e->absModelBounds);
}

/**
 * @brief The share of `r_entityDistance`, at its end, over which a map's model dissolves.
 */
#define R_ENTITY_DISSOLVE .125f

/**
 * @brief Adds an entity to the view and returns the copied entry.
 */
RenderEntity *R_AddEntity(RenderView *view, const RenderEntity *ent) {

  assert(view);
  assert(ent);

  // a map's model beyond the entity distance is not drawn, and dissolves over the last of it, so
  // that a large outdoor map's thousands do not snap in and out of sight
  float dissolve = 0.f;
  if ((ent->effects & EF_SCENERY) && r_entityDistance->value > 0.f) {
    const float distance = Vec3_Distance(view->origin, ent->origin);
    if (distance >= r_entityDistance->value) {
      return NULL;
    }

    const float band = r_entityDistance->value * R_ENTITY_DISSOLVE;
    dissolve = Clampf((distance - (r_entityDistance->value - band)) / band, 0.f, 1.f);
  }

  if (view->numEntities == MAX_VIEW_ENTITIES) {
    Com_Warn("MAX_VIEW_ENTITIES\n");
    return NULL;
  }

  RenderEntity *e = &view->entities[view->numEntities];
  *e = *ent;

  e->dissolve = dissolve;

  e->matrix = Mat4_FromRotationTranslationScale(e->angles, e->origin, e->scale);

  if (IS_MESH_MODEL(e->model)) {

    if (e->parent && e->tag) {
      R_ApplyMeshTag(e);
    }

    R_ApplyMeshConfig(e);
  }

  e->inverseMatrix = Mat4_Inverse(e->matrix);

  R_SetEntityBounds(e);

  view->numEntities++;

  return e;
}

/**
 * @brief Updates entity state for the frame.
 */
void R_UpdateEntities(RenderView *view, CopyPass *pass) {

  RenderEntity *e = view->entities;
  for (int32_t i = 0; i < view->numEntities; i++, e++) {

    if (e->model == NULL) {
      continue;
    }

    R_ActiveDynamicLights(view, e->absModelBounds, &e->activeDynamicLights);
  }
}

/**
 * @brief Draws the view's entities.
 */
void R_DrawEntities(const RenderView *view, RenderPass *pass) {

  const CommandBuffer *commands = renderContext.device->commands;

  R_PushDebugGroup(commands, "Opaque BSP");
  R_DrawOpaqueBspEntities(view, pass);
  R_PopDebugGroup(commands);

  R_PushDebugGroup(commands, "Meshes");
  R_DrawMeshEntities(view, pass);
  R_PopDebugGroup(commands);

  R_PushDebugGroup(commands, "Decals");
  R_DrawDecals(view, pass);
  R_PopDebugGroup(commands);

  R_PushDebugGroup(commands, "Blend BSP");
  R_DrawBlendBspEntities(view, pass);
  R_PopDebugGroup(commands);
}
