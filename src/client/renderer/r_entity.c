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
 * @brief The tangent of the vertical half of the field of view at which a model's distances to its distant versions are
 * measured: a horizontal field of 110 degrees, the default, at 16:9.
 */
#define R_LOD_FOV_TAN .8033f

/**
 * @return The share of its distance at which an entity counts as seen, for choosing its model's distant version: a
 * narrower field of view, zoomed in, makes it as large on the screen as it is nearer. A wider field of view than the
 * reference counts for nothing, so that a distance is as the model's author gave it for the widest.
 */
float R_LodScale(const RenderView *view) {
  return Clampf(tanf(Radians(view->fov.y)) / R_LOD_FOV_TAN, .05f, 1.f);
}

/**
 * @brief Finds which of a model and its distant versions an entity at a distance is drawn as.
 * @param distance The distance from the view, scaled by `R_LodScale`.
 * @param level Set to the level drawn: 0 for the model, and 1 for its nearest distant version.
 * @return How far across the fade from the level to the next the entity is, from 0, where it is the level alone,
 * to 1, which it never is: the next is then the level.
 */
static float R_MeshLodLevel(const RenderMeshModel *mesh, float distance, int32_t *level) {

  *level = 0;

  for (int32_t i = 0; i < mesh->numLods; i++) {

    const float start = mesh->lods[i].distance, band = start * R_ENTITY_DISSOLVE;

    if (distance >= start) {
      *level = i + 1;
      continue;
    }

    if (distance > start - band) {
      return (distance - (start - band)) / band;
    }

    break;
  }

  return 0.f;
}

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

  // an entity linked by a tag is drawn where its parent is, which has been culled or not, but one that only belongs to
  // another, as an aircraft's parts do, is placed in the world and culled for itself
  if (e->parent && e->tag) {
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
  // and not by distance, which is the `fadeDistance` they do not set.
  if (e->effects & EF_CLIENT) {
    return R_CullBox(view, e->absModelBounds) ? VISIBILITY_CULLED : VISIBILITY_VISIBLE;
  }

  return R_CulludeBox(view, e->absModelBounds);
}

/**
 * @return Whether the entity lies wholly beyond the view's horizon, as the draw would cull it, so that it is not added,
 * and takes no room in the view, nor casts its shadow, which would fall where the horizon hides the land too. What the
 * draw never culls, as a child, the world or the view's own, is never beyond it.
 */
static bool R_EntityBeyondHorizon(const RenderView *view, const RenderEntity *e) {

  if (view->type == VIEW_PLAYER_MODEL || (e->parent && e->tag) || (e->effects & (EF_WORLD | EF_SELF | EF_WEAPON))) {
    return false;
  }

  return !Box3_IsNull(e->absModelBounds) && R_CullHorizon(view, e->absModelBounds);
}

/**
 * @return Whether an entity with no parent goes by its model's distant versions where it is far, which an entity of
 * the world, the view's own, or a view model does not.
 */
static bool R_EntityHasLod(const RenderView *view, const RenderEntity *ent) {
  return r_drawMeshLod->integer && IS_MESH_MODEL(ent->model) && ent->model->mesh->numLods && view->type != VIEW_PLAYER_MODEL &&
         !(ent->effects & (EF_WORLD | EF_SELF | EF_WEAPON));
}

/**
 * @brief Draws the entry as a level of its model: 0 is the model itself, and the rest are its distant
 * versions, which have one frame, the first. An entity that wears skins wears them on the version's faces.
 * @param ent The entity as it was added, whose skins are in the order of its own model's faces. The entry's may
 * be in the order of another version's already.
 */
static void R_ApplyMeshLod(RenderEntity *e, const RenderEntity *ent, int32_t level) {

  if (level == 0) {
    return;
  }

  const RenderMeshLod *lod = &ent->model->mesh->lods[level - 1];

  if (ent->hasSkins) {
    const RenderMeshFace *face = lod->model->mesh->faces;
    for (int32_t i = 0; i < Mini(lod->model->mesh->numFaces, MAX_MESH_FACES); i++, face++) {
      e->skins[i] = lod->faces[i] == -1 ? face->material : ent->skins[lod->faces[i]];
    }
  }

  e->model = lod->model;
  e->frame = e->oldFrame = 0;
  e->lerp = 0.f;
  e->backLerp = 1.f;
}

/**
 * @brief Adds an entity with a buffer of instances to the view as an entry that draws one model, and
 * returns it. The entity's own origin, angles and scale are ignored, and its model is placed by the
 * instances alone; it is culled as a whole, by the bounds of them all.
 * @param model The model that the entry draws, the entity's or its distant version.
 * @param fadeDistance The distance beyond which the entry's instances are not drawn.
 * @param lodDistance The distance within which they are not yet drawn, for the distant version.
 * @param effects The entry's effects.
 * @return The entry, or `NULL` if the entry is not added.
 */
static RenderEntity *R_AddInstancedEntry(RenderView *view, const RenderEntity *ent, const RenderModel *model,
                                         float fadeDistance, float lodDistance, int32_t effects) {

  if (view->numEntities == MAX_VIEW_ENTITIES) {
    Com_Debug(DEBUG_RENDERER, "MAX_VIEW_ENTITIES\n");
    return NULL;
  }

  const RenderInstanceBuffer *instances = ent->instances;

  RenderEntity *e = &view->entities[view->numEntities];
  *e = *ent;

  e->model = model;
  e->effects = effects;
  e->fadeDistance = fadeDistance;
  e->lodDistance = lodDistance;

  e->matrix = Mat4_Identity();
  R_ApplyMeshConfig(e);
  e->inverseMatrix = Mat4_Inverse(e->matrix);

  // the instances' bounds are of their origins alone
  e->absModelBounds = Box3_Expand(instances->bounds, instances->maxScale * R_InstanceModelRadius(e));
  e->absBounds = e->absModelBounds;
  e->origin = Box3_Center(instances->bounds);

  // an instance fades by its own distance on the GPU, so that the entity as a whole is culled only
  // beyond the fade of its nearest
  if (fadeDistance > 0.f && Vec3_Distance(view->origin, Box3_ClampPoint(e->absModelBounds, view->origin)) >= fadeDistance) {
    return NULL;
  }

  e->dissolve = 0.f;

  if (R_EntityBeyondHorizon(view, e)) {
    return NULL;
  }

  view->numEntities++;

  return e;
}

/**
 * @return The distance from the view to the farthest corner of the bounds.
 */
static float R_FarthestDistance(const RenderView *view, const Box3 bounds) {
  const Vec3 mins = Vec3_Subtract(bounds.mins, view->origin), maxs = Vec3_Subtract(bounds.maxs, view->origin);
  return Vec3_Length(MakeVec3(Maxf(fabsf(mins.x), fabsf(maxs.x)), Maxf(fabsf(mins.y), fabsf(maxs.y)), Maxf(fabsf(mins.z), fabsf(maxs.z))));
}

/**
 * @brief Adds an entity with a buffer of instances to the view, to draw every instance in one
 * call, and returns the copied entry. The entity's own origin, angles and scale are ignored, and
 * its model is placed by the instances alone; it is culled as a whole, by the bounds of them all.
 * @details A model with distant versions is drawn as an entry for each from the one buffer, which each
 * instance fades out of at the next's distance, and into at its own. An instance chooses by its own
 * distance on the GPU, so that it draws only its level, and the one beside it across the fade. An entry
 * is left out where all its instances' bounds lie in the range where it draws nothing. The shadows are of
 * the last version alone, from every distance, so that the others cast none.
 * @return The entry, or `NULL` if the entity is not added.
 */
static RenderEntity *R_AddInstancedEntity(RenderView *view, const RenderEntity *ent) {

  const RenderInstanceBuffer *instances = ent->instances;

  if (!IS_MESH_MODEL(ent->model) || ent->parent || (ent->effects & EF_WEAPON)) {
    Com_Warn("Instanced entity has no mesh model, or is linked: %s\n", ent->model ? ent->model->media.name : "NULL");
    return NULL;
  }

  if (instances->count == 0) {
    return NULL;
  }

  // an instance wears no skins of its own, and one that does is drawn as its model alone: its versions' faces are not its model's
  if (!R_EntityHasLod(view, ent) || ent->hasSkins) {
    return R_AddInstancedEntry(view, ent, ent->model, ent->fadeDistance, 0.f, ent->effects);
  }

  const RenderMeshModel *mesh = ent->model->mesh;
  const float scale = R_LodScale(view);

  // the levels that begin within the entity's fade distance
  int32_t levels = 1;
  while (levels <= mesh->numLods && (ent->fadeDistance <= 0.f || mesh->lods[levels - 1].distance / scale < ent->fadeDistance)) {
    levels++;
  }

  const Box3 bounds = Box3_Expand(instances->bounds, instances->maxScale * ent->model->radius);
  const float nearest = Vec3_Distance(view->origin, Box3_ClampPoint(bounds, view->origin));
  const float farthest = R_FarthestDistance(view, bounds);

  RenderEntity *first = NULL;

  for (int32_t level = 0; level < levels; level++) {

    const bool last = level == levels - 1;

    // from where it fades in, to where it fades out
    const float in = level ? mesh->lods[level - 1].distance / scale : 0.f;
    const float out = last ? ent->fadeDistance : mesh->lods[level].distance / scale;

    // an entry draws nothing that is nearer than its fade in begins, nor farther than its fade out ends, but the last
    // casts the shadow, which is of the whole range
    const bool drawn = nearest < (out > 0.f ? out : INFINITY) && farthest >= in * (1.f - R_ENTITY_DISSOLVE);
    if (!drawn && !last) {
      continue;
    }

    const RenderModel *model = level ? mesh->lods[level - 1].model : ent->model;
    int32_t effects = ent->effects | (last ? 0 : EF_NO_SHADOW) | (drawn ? 0 : EF_NO_DRAW);

    RenderEntity *e = R_AddInstancedEntry(view, ent, model, out, in, effects);
    first = first ?: e;
  }

  return first;
}

/**
 * @brief Adds an entity to the view and returns the copied entry.
 * @details An entity whose model has a distant version is drawn as that beyond the `distance` of the model's
 * `RenderMeshLod` from the view's origin, and the two cross-fade over the last eighth of it, as the entity fades out of
 * sight, so that no state is kept to keep it from flickering. Across the fade both are added, and the
 * model's shadow is the distant version's.
 * @return The entry, or `NULL` if the entity is not added: beyond its fade distance or the view's horizon, or with
 * the view full. The entry is the entity's model, or the distant version only where it alone is drawn.
 */
RenderEntity *R_AddEntity(RenderView *view, const RenderEntity *ent) {

  assert(view);
  assert(ent);

  if (ent->instances) {
    return R_AddInstancedEntity(view, ent);
  }

  // an entity beyond its fade distance is not drawn, nor its shadow, and dissolves over the last of
  // it, solid but for a share of its pixels, so that a large outdoor map's thousands of models do not
  // snap in and out of sight. One that sets none is drawn at any distance.
  float dissolve = 0.f;
  const float distance = Vec3_Distance(view->origin, ent->origin);
  if (ent->fadeDistance > 0.f) {
    if (distance >= ent->fadeDistance) {
      return NULL;
    }

    const float band = ent->fadeDistance * R_ENTITY_DISSOLVE;
    dissolve = Clampf((distance - (ent->fadeDistance - band)) / band, 0.f, 1.f);
  }

  // which level the entity is, and how far across the fade to the next: its own by its distance, or, for one that
  // belongs to another entity, whether by a tag or as an aircraft's parts do, the other's, so that all that
  // belong to it change together: a part that has distant versions of its own is swapped for them, and one that
  // has none is not drawn from the first
  int32_t level = 0;
  float lod = 0.f;
  if (ent->parent) {
    level = ent->parent->lodLevel;
    lod = ent->parent->lodShare;
  } else if (R_EntityHasLod(view, ent)) {
    lod = R_MeshLodLevel(ent->model->mesh, distance * R_LodScale(view), &level);
  }

  const int32_t numLods = IS_MESH_MODEL(ent->model) ? ent->model->mesh->numLods : 0;

  if (!numLods && level > 0) {
    return NULL;
  }

  // the level of its own versions that it is, which may be as far as it goes, and the next across the fade
  const int32_t drawn = Mini(level, numLods), next = Mini(level + 1, numLods);
  const bool swaps = lod > 0.f && drawn != next;

  if (view->numEntities == MAX_VIEW_ENTITIES) {
    Com_Debug(DEBUG_RENDERER, "MAX_VIEW_ENTITIES\n");
    return NULL;
  }

  RenderEntity *e = &view->entities[view->numEntities];
  *e = *ent;

  e->dissolve = dissolve;
  e->lodLevel = level;
  e->lodShare = lod;

  // an entity that belongs to another fades with it out of sight
  if (ent->parent && lod == 0.f) {
    e->dissolve = Maxf(e->dissolve, ent->parent->dissolve);
  }

  R_ApplyMeshLod(e, ent, drawn);

  if (lod > 0.f && (swaps || !numLods)) {
    // the level fades out as the next fades in, by the pixels that it leaves, and casts no shadow
    e->dissolve = Maxf(dissolve, lod);
    e->effects |= EF_NO_SHADOW;
  }

  e->matrix = Mat4_FromRotationTranslationScale(e->angles, e->origin, e->scale);

  if (IS_MESH_MODEL(e->model)) {

    if (e->parent && e->tag) {
      R_ApplyMeshTag(e);
    }

    R_ApplyMeshConfig(e);
  }

  e->inverseMatrix = Mat4_Inverse(e->matrix);

  R_SetEntityBounds(e);

  if (R_EntityBeyondHorizon(view, e)) {
    return NULL;
  }

  view->numEntities++;

  if (swaps && view->numEntities < MAX_VIEW_ENTITIES) {

    // across the fade, the next level is drawn with the pixels that this leaves, by a negative dissolve,
    // which `mesh_fs` reads so, and is the one that casts the shadow
    RenderEntity *d = &view->entities[view->numEntities];
    *d = *e;

    R_ApplyMeshLod(d, ent, next);
    d->effects = ent->effects;
    d->dissolve = lod - 1.f;
    R_SetEntityBounds(d);

    view->numEntities++;
  }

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

    if (e->instances) {
      R_UploadInstanceBuffer((RenderInstanceBuffer *) e->instances, pass);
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
