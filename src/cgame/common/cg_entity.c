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
#include "game/common/bg_pmove.h"

Vector *cgameEntities = NULL;

/**
 * @brief The `CGameEntityPredicate` type for `Cg_FindEntity`.
 */
typedef bool (*CGameEntityPredicate)(const Entity *e, void *data);

/**
 * @return The first entity after `from` for which `predicate` returns `true`, or `NULL`.
 */
static const Entity *Cg_FindEntity(const Entity *from, const CGameEntityPredicate predicate, void *data) {

  const CollisionBsp *bsp = cgi.WorldModel()->bsp->collision;

  int32_t start = 0;
  if (from) {
    while (start < bsp->numEntities) {
      if (bsp->entities[start] == from) {
        break;
      }
      start++;
    }
    assert(start < bsp->numEntities);
    start++;
  }

  for (int32_t i = start; i < bsp->numEntities; i++) {
    const Entity *e = bsp->entities[i];
    if (predicate(e, data)) {
      return e;
    }
  }

  return NULL;
}

/**
 * @brief Predicate function testing whether an entity's targetname matches the given string.
 */
static bool Cg_EntityTarget_Predicate(const Entity *e, void *data) {
  return !Str_Compare(cgi.EntityValue(e, "targetname")->nullableString, data);
}

/**
 * @brief Predicate function testing whether an entity's team key matches the given string.
 */
static bool Cg_EntityTeam_Predicate(const Entity *e, void *data) {
  return !Str_Compare(cgi.EntityValue(e, "team")->nullableString, data);
}

/**
 * @return The `CGameEntity *` for the specified `Entity *`, if any.
 */
CGameEntity *Cg_EntityForDefinition(const Entity *e) {

  if (e) {
    for (uint32_t i = 0; i < cgameEntities->count; i++) {
      CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
      if (ent->def == e) {
        return ent;
      }
    }
  }

  return NULL;
}

/**
 * @brief Quetoo's classes of the entities that the client game makes from the level's.
 */
static const CGameEntityClass *const entityClasses[] = {
  &cgameLightSun,
  &cgameMiscDust,
  &cgameMiscFlame,
  &cgameMiscModel,
  &cgameMiscSound,
  &cgameMiscSparks,
  &cgameMiscSprite,
  &cgameMiscSteam,
};

/**
 * @brief The tail of `Cg_EntityClasses`: Quetoo's.
 */
static const CGameEntityClass *const *Cg_EntityClasses_Common(size_t *count) {

  *count = lengthof(entityClasses);

  return entityClasses;
}

CGameEntityClassesHook Cg_EntityClasses = Cg_EntityClasses_Common;

/**
 * @brief Loads entities from the current level.
 * @remarks This should be called once per map load, after the precache routine.
 */
void Cg_LoadEntities(void) {

  Cg_FreeEntities();

  cgameEntities = $(alloc(Vector), initWithSize, sizeof(CGameEntity));

  size_t numClasses;
  const CGameEntityClass *const *classes = Cg_EntityClasses(&numClasses);

  const CollisionBsp *bsp = cgi.WorldModel()->bsp->collision;
  for (int32_t i = 0; i < bsp->numEntities; i++) {

    const Entity *def = bsp->entities[i];
    const char *classname = cgi.EntityValue(def, "classname")->string;

    const CGameEntityClass *const *clazz = classes;
    for (size_t j = 0; j < numClasses; j++, clazz++) {

      if (!Str_Compare(classname, (*clazz)->classname)) {

        CGameEntity e = {
          .id = MAX_ENTITIES + (int32_t) cgameEntities->count,
          .clazz = *clazz,
          .def = def
        };

        e.origin = cgi.EntityValue(def, "origin")->vec3;
        e.bounds = Box3_FromCenter(e.origin);

        if (cgi.EntityValue(def, "target")->parsed & ENTITY_STRING) {
          const char *targetName = cgi.EntityValue(def, "target")->string;
          e.target = Cg_FindEntity(NULL, Cg_EntityTarget_Predicate, (void *) targetName);
          if (!e.target) {
            Cg_Warn("Target not found for %s @ %s\n", classname, vtos(e.origin));
          }
        }

        if (cgi.EntityValue(def, "team")->parsed & ENTITY_STRING) {
          const char *teamName = cgi.EntityValue(def, "team")->string;
          e.team = Cg_FindEntity(def, Cg_EntityTeam_Predicate, (void *) teamName);
        }

        e.data = cgi.Malloc(e.clazz->dataSize, MEM_TAG_CGAME_LEVEL);

        if (e.clazz->Init) {
          e.clazz->Init(&e);
        }

        // Reset periodic thinker scheduling so media reloads don't "catch up" from t=0
        // and spam emissions for several frames (e.g. misc_sound during r_restart).
        e.nextThink = cgi.client->unclampedTime;
        if (e.hz > 0.f) {
          const float interval = 1000.f / e.hz;
          e.nextThink += interval * Randomf();
        }

        $(cgameEntities, add, &e);
      }
    }
  }

  for (size_t i = 0; i < numClasses; i++) {
    if (classes[i]->PostInit) {
      classes[i]->PostInit();
    }
  }
}

/**
 * @brief Frees the client-side entity array and sets the pointer to `NULL`.
 */
void Cg_FreeEntities(void) {

  if (cgameEntities) {
    release(cgameEntities);
    cgameEntities = NULL;
  }
}

/**
 * @return The entity bound to the client's view.
 */
ClientEntity *Cg_Self(void) {

  int32_t index = cgi.client->frame.ps.entity;

  if (cgi.client->frame.ps.stats[STAT_CHASE]) {
    index = cgi.client->frame.ps.stats[STAT_CHASE];
  }

  return cgi.client->entities + index;
}

/**
 * @return The entity's velocity, in units per second, by how far it moved between its last two
 * server frames. An entity that has just appeared, or reappeared, has not moved.
 */
Vec3 Cg_EntityVelocity(const ClientEntity *ent) {
  return Vec3_Scale(Vec3_Subtract(ent->current.origin, ent->prev.origin), 1.f / QUETOO_TICK_SECONDS);
}

/**
 * @return True if the entity is ducking, false otherwise.
 */
bool Cg_IsDucking(const ClientEntity *ent) {

  const float height = Box3_Size(ent->current.bounds).z;

  const CGameClientInfo *ci = Cg_ClientInfo(ent);

  return (ci->standingCeiling - ci->standingFloor) - height > PM_STOP_EPSILON;
}

/**
 * @brief Adds the entity's current sound, if any, to the sound stage.
 */
static void Cg_EntitySound(ClientEntity *ent) {

  EntityState *s = &ent->current;

  if (s->sound) {
    Cg_AddSample(cgi.stage, (const SoundPlaySample *) &(SoundPlaySample) {
      .sample = cgi.client->sounds[s->sound],
      .origin = s->origin,
      .entity = ent,
      .flags = S_PLAY_LOOP | S_PLAY_FRAME
    });
  }

  s->sound = 0;
}

/**
 * @brief The time in milliseconds over which a new projectile moves from the line out of the view
 * weapon's muzzle to its origin.
 */
#define CG_PROJECTILE_ANCHOR_MILLIS 100

/**
 * @brief The distance from the muzzle within which a new projectile is taken to have left it, so
 * that a projectile first seen elsewhere is not pulled across the view.
 */
#define CG_PROJECTILE_ANCHOR_DISTANCE 256.f

/**
 * @return True if the trail is a weapon projectile's, which leaves a player's muzzle.
 */
static bool Cg_IsProjectileTrail(const uint8_t trail) {

  switch (trail) {
    case TRAIL_BLASTER:
    case TRAIL_QUAKE_NAIL:
    case TRAIL_GRENADE:
    case TRAIL_QUAKE_GRENADE:
    case TRAIL_ROCKET:
    case TRAIL_HYPERBLASTER:
    case TRAIL_QUAKE2_HYPERBLASTER:
    case TRAIL_BFG:
      return true;
    default:
      return false;
  }
}

/**
 * @brief Moves a new projectile of the viewed player, in first person, from the line out of the
 * view weapon's muzzle toward its origin over `CG_PROJECTILE_ANCHOR_MILLIS`, and starts its trail at
 * the muzzle. Only the offset across its flight moves it, so that it stays as far ahead as the
 * server put it, rather than in the viewer's face. The viewed player is `Cg_Self()`, because a
 * chasing spectator's `frame.ps.client` is its own, where `Cg_AddWeapon` stores the muzzle.
 */
static void Cg_AnchorProjectile(ClientEntity *ent) {

  const EntityState *s = &ent->current;
  CGameProjectileAnchor *anchor = &cgameState.projectileAnchors[s->number];

  if (!anchor->seen || anchor->spawnId != s->spawnId) {
    anchor->seen = true;
    anchor->spawnId = s->spawnId;
    anchor->time = 0;

    if (s->client == Cg_Self()->current.client && Cg_ViewIsSelf() &&
        !(s->effects & (EF_CLIENT | EF_CORPSE | EF_BEAM)) && Cg_IsProjectileTrail(s->trail)) {

      const Vec3 muzzle = cgameState.clients[cgi.client->frame.ps.client].weaponMuzzle;
      if (!Vec3_Equal(muzzle, Vec3_Zero()) &&
          Vec3_Distance(muzzle, ent->origin) < CG_PROJECTILE_ANCHOR_DISTANCE) {
        Vec3 forward;
        Vec3_Vectors(s->angles, &forward, NULL, NULL);

        const Vec3 offset = Vec3_Subtract(muzzle, ent->origin);

        anchor->time = cgi.client->unclampedTime;
        anchor->offset = Vec3_Fmaf(offset, -Vec3_Dot(offset, forward), forward);

        ent->previousOrigin = muzzle;
        for (size_t i = 0; i < lengthof(ent->trailOrigins); i++) {
          ent->trailOrigins[i] = muzzle;
        }
      }
    }
  }

  if (anchor->time == 0) {
    return;
  }

  const uint32_t elapsed = cgi.client->unclampedTime - anchor->time;
  if (elapsed >= CG_PROJECTILE_ANCHOR_MILLIS) {
    anchor->time = 0;
    return;
  }

  const float frac = 1.f - elapsed / (float) CG_PROJECTILE_ANCHOR_MILLIS;
  ent->origin = Vec3_Fmaf(ent->origin, frac, anchor->offset);
}

/**
 * @brief The tail of the `Cg_InterpolateEntity` chain: the entity is where the engine's interpolation put it.
 */
static void Cg_InterpolateEntity_Common(ClientEntity *ent) {
}

CGameInterpolateEntityHook Cg_InterpolateEntity = Cg_InterpolateEntity_Common;

/**
 * @brief Interpolate the current frame, processing any new events and advancing the simulation.
 */
void Cg_Interpolate(const ClientFrame *frame) {

  cgi.client->entity = Cg_Self();

  // a demo's summary reads the frame's events, which the loop below consumes
  Cg_UpdateDemoSummary();

  for (int32_t i = 0; i < frame->numEntities; i++) {

    const uint32_t snum = (frame->entityState + i) & ENTITY_STATE_MASK;
    EntityState *s = &cgi.client->entityStates[snum];

    ClientEntity *ent = &cgi.client->entities[s->number];

    Cg_InterpolateEntity(ent);

    Cg_EntitySound(ent);
    Cg_EntityEvent(ent);
    Cg_AnchorProjectile(ent);

    // the event is consumed whether or not it was shown, so that parsing the
    // same frame again does not fire it twice
    ent->current.event = s->event = 0;
  }

#if G_WEAPONS
  Cg_TrackWeapon(&frame->ps);
#endif
}

/**
 * @brief The tail of the `Cg_AddEntity` chain: the entity's trail, and the
 * render entities its model and effects call for.
 */
static void Cg_AddEntity_Common(ClientEntity *ent) {

  Cg_EntityTrail(ent);

  // set the origin and angles so that we know where to add effects
  RenderEntity e = {
    .id = ent,
    .origin = ent->origin,
    .termination = ent->termination,
    .angles = ent->angles,
    .scale = 1.f,
    .bounds = ent->bounds,
    .absBounds = ent->absBounds,
    .effects = ent->current.effects,
    .color = Color32_Vec4(ent->current.color),
  };

  // add effects, augmenting the renderer entity
  Cg_EntityEffects(ent, &e);

  // if we have no model, we're done
  if (ent->current.model1 == 0) {
    if (!(ent->current.effects & EF_WORLD)) {
      return;
    }
  }

  if (ent->current.effects & EF_CLIENT) {

    // add a client entity, with an animated player model
    Cg_AddClientEntity(ent, &e);

#if G_WEAPONS
    // add our view weapon, if it's our view entity and we're in first-person
    if (ent == Cg_Self() && Cg_ViewIsSelf()) {
      Cg_AddWeapon(ent, &e);
    }
#endif

    return;
  }

  // don't draw our own giblet, since the view is inside it
  if (ent == cgi.client->entity && Cg_ViewIsSelf()) {
    e.effects |= EF_NO_DRAW;
  }

  // assign the model
  e.model = cgi.client->models[ent->current.model1];

  // and any frame animations (button state, etc)
  e.frame = ent->current.animation1;

  // add to view list
  cgi.AddEntity(cgi.view, &e);
}

CGameAddEntityHook Cg_AddEntity = Cg_AddEntity_Common;

/**
 * @brief Iterate all entities in the current frame, adding models, sprites,
 * lights, and anything else associated with them.
 *
 * The correlation of client entities to renderer entities is not 1:1; some
 * client entities have no visible model, and others (e.g. players) require
 * several.
 */
void Cg_AddEntities(const ClientFrame *frame) {

  if (!cg_addEntities->value) {
    
    // add the world model
    cgi.AddEntity(cgi.view, &(const RenderEntity) {
      .model = cgi.WorldModel()->bsp->worldspawn,
      .scale = 1.f,
      .effects = EF_WORLD
    });
    
    return;
  }

  // add server side entities
  for (int32_t i = 0; i < frame->numEntities; i++) {

    const uint32_t snum = (frame->entityState + i) & ENTITY_STATE_MASK;
    const EntityState *s = &cgi.client->entityStates[snum];
    ClientEntity *ent = &cgi.client->entities[s->number];

    Cg_AddEntity(ent);
  }

  // and client side entities too
  CGameEntity *e = cgameEntities->elements;
  for (uint32_t i = 0; i < cgameEntities->count; i++, e++) {

    if (e->nextThink > cgi.client->unclampedTime) {
      continue;
    }

    e->clazz->Think(e);

    if (e->hz) {
      e->nextThink += 1000.f / e->hz + 1000.f * e->drift * Randomf();
    }
  }
}
