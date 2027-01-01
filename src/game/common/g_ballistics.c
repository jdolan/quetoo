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

#include "g_local.h"

Cvar *g_balanceBfgDamage;
static Cvar *g_balanceBfgKnockback;
static Cvar *g_balanceBfgPrefire;
Cvar *g_balanceBfgRadius;
static Cvar *g_balanceBfgRefire;
static Cvar *g_balanceBfgSpeed;
static Cvar *g_balanceBlasterDamage;
static Cvar *g_balanceBlasterKnockback;
static Cvar *g_balanceBlasterRefire;
static Cvar *g_balanceBlasterSpeed;
static Cvar *g_balanceHandgrenadeRefire;
static Cvar *g_balanceHyperblasterClimbDamage;
static Cvar *g_balanceHyperblasterClimbKnockback;
static Cvar *g_balanceHyperblasterDamage;
static Cvar *g_balanceHyperblasterKnockback;
static Cvar *g_balanceHyperblasterRefire;
static Cvar *g_balanceHyperblasterSpeed;
static Cvar *g_balanceLightningDamage;
static Cvar *g_balanceLightningKnockback;
Cvar *g_balanceLightningLength;
static Cvar *g_balanceLightningRefire;
static Cvar *g_balanceMachinegunDamage;
static Cvar *g_balanceMachinegunKnockback;
static Cvar *g_balanceMachinegunRefire;
static Cvar *g_balanceMachinegunSpreadX;
static Cvar *g_balanceMachinegunSpreadY;
Cvar *g_balanceGrenadeLauncherDamage;
static Cvar *g_balanceGrenadeLauncherKnockback;
Cvar *g_balanceGrenadeLauncherRadius;
static Cvar *g_balanceGrenadeLauncherRefire;
static Cvar *g_balanceGrenadeLauncherSpeed;
static Cvar *g_balanceGrenadeLauncherTimer;
static Cvar *g_balanceQuakeShotgunDamage;
static Cvar *g_balanceQuakeShotgunKnockback;
static Cvar *g_balanceQuakeShotgunPellets;
static Cvar *g_balanceQuakeShotgunRefire;
static Cvar *g_balanceQuakeShotgunSpreadX;
static Cvar *g_balanceQuakeShotgunSpreadY;
static Cvar *g_balanceQuakeSuperShotgunDamage;
static Cvar *g_balanceQuakeSuperShotgunKnockback;
static Cvar *g_balanceQuakeSuperShotgunPellets;
static Cvar *g_balanceQuakeSuperShotgunRefire;
static Cvar *g_balanceQuakeSuperShotgunSpreadX;
static Cvar *g_balanceQuakeSuperShotgunSpreadY;
static Cvar *g_balanceQuakeNailgunDamage;
static Cvar *g_balanceQuakeNailgunKnockback;
static Cvar *g_balanceQuakeNailgunRefire;
static Cvar *g_balanceQuakeNailgunSpeed;
static Cvar *g_balanceQuakeSuperNailgunDamage;
static Cvar *g_balanceQuakeSuperNailgunKnockback;
static Cvar *g_balanceQuakeSuperNailgunRefire;
static Cvar *g_balanceQuakeSuperNailgunSpeed;
Cvar *g_balanceQuakeGrenadeLauncherDamage;
static Cvar *g_balanceQuakeGrenadeLauncherKnockback;
Cvar *g_balanceQuakeGrenadeLauncherRadius;
static Cvar *g_balanceQuakeGrenadeLauncherRefire;
static Cvar *g_balanceQuakeGrenadeLauncherSpeed;
static Cvar *g_balanceQuakeGrenadeLauncherTimer;
Cvar *g_balanceQuakeRocketLauncherDamage;
static Cvar *g_balanceQuakeRocketLauncherKnockback;
Cvar *g_balanceQuakeRocketLauncherRadius;
static Cvar *g_balanceQuakeRocketLauncherRefire;
static Cvar *g_balanceQuakeRocketLauncherSpeed;
static Cvar *g_balanceQuakeThunderboltDamage;
static Cvar *g_balanceQuakeThunderboltKnockback;
static Cvar *g_balanceQuakeThunderboltLength;
static Cvar *g_balanceQuakeThunderboltRefire;
static Cvar *g_balanceQuake2BlasterDamage;
static Cvar *g_balanceQuake2BlasterKnockback;
static Cvar *g_balanceQuake2BlasterRefire;
static Cvar *g_balanceQuake2BlasterSpeed;
static Cvar *g_balanceQuake2ShotgunDamage;
static Cvar *g_balanceQuake2ShotgunKnockback;
static Cvar *g_balanceQuake2ShotgunPellets;
static Cvar *g_balanceQuake2ShotgunRefire;
static Cvar *g_balanceQuake2ShotgunSpreadX;
static Cvar *g_balanceQuake2ShotgunSpreadY;
static Cvar *g_balanceQuake2SuperShotgunDamage;
static Cvar *g_balanceQuake2SuperShotgunKnockback;
static Cvar *g_balanceQuake2SuperShotgunPellets;
static Cvar *g_balanceQuake2SuperShotgunRefire;
static Cvar *g_balanceQuake2SuperShotgunSpreadX;
static Cvar *g_balanceQuake2SuperShotgunSpreadY;
static Cvar *g_balanceQuake2MachinegunDamage;
static Cvar *g_balanceQuake2MachinegunKnockback;
static Cvar *g_balanceQuake2MachinegunRefire;
static Cvar *g_balanceQuake2MachinegunSpreadX;
static Cvar *g_balanceQuake2MachinegunSpreadY;
static Cvar *g_balanceQuake2ChaingunDamage;
static Cvar *g_balanceQuake2ChaingunKnockback;
static Cvar *g_balanceQuake2ChaingunRefire;
static Cvar *g_balanceQuake2ChaingunSpreadX;
static Cvar *g_balanceQuake2ChaingunSpreadY;
static Cvar *g_balanceQuake2HandgrenadeDamage;
static Cvar *g_balanceQuake2HandgrenadeKnockback;
static Cvar *g_balanceQuake2HandgrenadeRadius;
static Cvar *g_balanceQuake2HandgrenadeRefire;
static Cvar *g_balanceQuake2GrenadeLauncherDamage;
static Cvar *g_balanceQuake2GrenadeLauncherKnockback;
static Cvar *g_balanceQuake2GrenadeLauncherRadius;
static Cvar *g_balanceQuake2GrenadeLauncherRefire;
static Cvar *g_balanceQuake2GrenadeLauncherSpeed;
static Cvar *g_balanceQuake2GrenadeLauncherTimer;
static Cvar *g_balanceQuake2RocketLauncherDamage;
static Cvar *g_balanceQuake2RocketLauncherKnockback;
static Cvar *g_balanceQuake2RocketLauncherRadius;
static Cvar *g_balanceQuake2RocketLauncherRefire;
static Cvar *g_balanceQuake2RocketLauncherSpeed;
static Cvar *g_balanceQuake2HyperblasterDamage;
static Cvar *g_balanceQuake2HyperblasterKnockback;
static Cvar *g_balanceQuake2HyperblasterRefire;
static Cvar *g_balanceQuake2HyperblasterSpeed;
static Cvar *g_balanceQuake2RailgunDamage;
static Cvar *g_balanceQuake2RailgunKnockback;
static Cvar *g_balanceQuake2RailgunRefire;
static Cvar *g_balanceRailgunDamage;
static Cvar *g_balanceRailgunKnockback;
static Cvar *g_balanceRailgunRefire;
Cvar *g_balanceRocketLauncherDamage;
static Cvar *g_balanceRocketLauncherKnockback;
Cvar *g_balanceRocketLauncherRadius;
static Cvar *g_balanceRocketLauncherRefire;
static Cvar *g_balanceRocketLauncherSpeed;
static Cvar *g_balanceShotgunDamage;
static Cvar *g_balanceShotgunKnockback;
static Cvar *g_balanceShotgunPellets;
static Cvar *g_balanceShotgunRefire;
static Cvar *g_balanceShotgunSpreadX;
static Cvar *g_balanceShotgunSpreadY;
static Cvar *g_balanceSuperShotgunDamage;
static Cvar *g_balanceSuperShotgunKnockback;
static Cvar *g_balanceSuperShotgunPellets;
static Cvar *g_balanceSuperShotgunRefire;
static Cvar *g_balanceSuperShotgunSpreadX;
static Cvar *g_balanceSuperShotgunSpreadY;
static Cvar *g_playerProjectile;

/**
 * @return The client number for a projectile's `s.client`: its emitter's if the emitter is a
 * client, else `MAX_CLIENTS`, so that the client game can tell whose projectile it sees.
 */
static uint8_t G_ProjectileClient(const GameEntity *emitter) {
  return emitter->client ? emitter->s.client : MAX_CLIENTS;
}

/**
 * @brief Adds a fraction of the player's velocity to the given projectile.
 */
static void G_PlayerProjectile(GameEntity *ent, const float scale) {

  if (ent->owner) {
    const float s = scale * g_playerProjectile->value;
    ent->velocity = Vec3_Fmaf(ent->velocity, s, ent->owner->velocity);
  } else {
    G_Debug("No owner for %s\n", etos(ent));
  }
}

/**
 * @brief Returns true if the specified entity takes damage.
 */
static bool G_TakesDamage(GameEntity *ent) {
  return (ent && ent->takeDamage);
}

/**
 * @brief Resolves an explosive projectile that spawns flush against a wall or
 * an enemy. Against world geometry the projectile is pulled back to the
 * shooter's origin so it detonates against the surface on its first move.
 * Against a point-blank enemy it is detonated immediately, rather than
 * suspending inside the entity with no valid trajectory (#867).
 * @return True if the projectile detonated and was freed, in which case the
 * caller must not link or otherwise touch it.
 */
static bool G_ImmediateImpact(GameEntity *ent, GameEntity *projectile) {

  const CollisionTrace tr = G_ImmediateTrace(ent, projectile, CONTENTS_MASK_CLIP_PROJECTILE);

  if (tr.fraction == 1.0) {
    return false;
  }

  if (tr.ent != ent && tr.ent != projectile->owner && G_TakesDamage(tr.ent)) {
    gi.LinkEntity(projectile);
    projectile->Touch(projectile, tr.ent, &tr);
    return true;
  }

  projectile->s.origin = ent->s.origin;
  return false;
}

/**
 * @brief Used to add generic bubble trails to shots.
 */
static void G_BubbleTrail(const Vec3 start, CollisionTrace *tr, float freq) {
  Vec3 dir, pos;

  if (Vec3_Equal(tr->end, start)) {
    return;
  }

  dir = Vec3_Subtract(tr->end, start);
  dir = Vec3_Normalize(dir);
  pos = Vec3_Fmaf(tr->end, -2.f, dir);

  if (gi.PointContents(pos) & CONTENTS_MASK_LIQUID) {
    tr->end = pos;
  } else {
    const CollisionTrace trace = gi.Trace(pos, start, Box3_Zero(), tr->ent, CONTENTS_MASK_LIQUID);
    tr->end = trace.end;
  }

  pos = Vec3_Add(start, tr->end);
  pos = Vec3_Scale(pos, .5f);

  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  gi.WriteByte(TE_BUBBLES);
  gi.WritePosition(start);
  gi.WritePosition(tr->end);
  gi.WriteByte((uint8_t) freq);
  gi.Multicast(pos, MULTICAST_PHS);
}

/**
 * @brief Used to add tracer trails to bullet shots.
 */
static void G_Tracer(const Vec3 start, const Vec3 end) {
  Vec3 dir, mid;
  float len;

  dir = Vec3_Subtract(end, start);
  len = Vec3_Length(dir);

  if (len < 128.f) {
    return;
  }

  dir = Vec3_Normalize(dir);
  mid = Vec3_Fmaf(end, -len + (Randomf() * .05f * len), dir);

  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  gi.WriteByte(TE_TRACER);
  gi.WritePosition(mid);
  gi.WritePosition(end);
  gi.Multicast(start, MULTICAST_PHS);
}

/**
 * @brief Used to add impact marks on surfaces hit by bullets.
 */
static void G_BulletImpact(const CollisionTrace *trace) {

  if (trace->surface & SURF_ALPHA_TEST) {
    return;
  }

  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  gi.WriteByte(TE_BULLET);
  gi.WritePosition(trace->end);
  gi.WriteDir(trace->plane.normal);

  gi.Multicast(trace->end, MULTICAST_PHS);
}

/**
 * @brief Fades the ricochet ember while keeping its collision and damage active.
 */
static void G_Quake2HyperblasterEmber_Think(GameEntity *ent) {

  if (gameLevel.time >= ent->timestamp) {
    G_FreeEntity(ent);
    return;
  }

  // animation1 carries the remaining ember brightness, independent of client visibility.
  ent->s.animation1 = 255 * (ent->timestamp - gameLevel.time) / 1000;
  ent->nextThink = (uint32_t) Minui64(ent->timestamp, gameLevel.time + QUETOO_TICK_MILLIS);
}

/**
 * @brief Touch callback for the blaster projectile; deals energy damage and emits an impact effect.
 */
static void G_BlasterProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (!G_IsSky(trace)) {

    G_Damage(&(GameDamage) {
      .target = other,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = ent->velocity,
      .point = ent->s.origin,
      .normal = trace->plane.normal,
      .damage = ent->damage,
      .knockback = ent->knockback,
      .flags = DMG_ENERGY,
      .mod = ent->mod ?: MOD_BLASTER
    });

    if (G_IsStructural(trace)) {

      gi.WriteByte(SV_CMD_TEMP_ENTITY);
      gi.WriteByte(ent->mod == MOD_QUAKE2_BLASTER ? TE_QUAKE2_BLASTER :
                   ent->mod == MOD_QUAKE2_HYPERBLASTER ? TE_QUAKE2_HYPERBLASTER : TE_BLASTER);
      gi.WritePosition(ent->s.origin);
      gi.WriteDir(trace->plane.normal);
      gi.WriteByte(ent->owner->s.client);
      gi.Multicast(ent->s.origin, MULTICAST_PHS);
    }

    if (ent->mod == MOD_QUAKE2_HYPERBLASTER && !(ent->s.effects & EF_DESPAWN) &&
        !other->takeDamage && G_IsStructural(trace)) {
      const float impact = Vec3_Dot(ent->velocity, trace->plane.normal);
      const float incidence = Clampf01(-impact / Maxf(Vec3_Length(ent->velocity), 1.f));
      ent->velocity = Vec3_Scale(Vec3_Fmaf(ent->velocity, -2.f * impact, trace->plane.normal),
                                1.f - .75f * incidence);
      ent->s.angles = Vec3_Euler(ent->velocity);
      ent->moveType = MOVE_TYPE_BOUNCE;
      ent->s.effects |= EF_DESPAWN;
      ent->s.animation1 = 255;
      ent->timestamp = gameLevel.time + 1000;
      ent->Think = G_Quake2HyperblasterEmber_Think;
      ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
      return;
    }
  }

  G_FreeEntity(ent);
}

/**
 * @brief Fires a blaster projectile from the specified entity in the given direction.
 * @param emitter The entity the projectile leaves, providing its origin and effect color.
 * @param attacker The entity credited with any damage the projectile inflicts.
 */
void G_BlasterProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, uint32_t mod) {

  const Box3 bounds = Box3f(2.f, 2.f, 2.f);

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;
  projectile->mod = mod;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->s.angles = Vec3_Euler(dir);
  projectile->velocity = Vec3_Scale(dir, speed);

  if (G_ImmediateWall(emitter, projectile)) {
    projectile->s.origin = emitter->s.origin;
  }

  projectile->solid = SOLID_PROJECTILE;
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = damage;
  projectile->knockback = knockback;
  projectile->moveType = MOVE_TYPE_FLY;
  projectile->nextThink = gameLevel.time + 8000;
  projectile->Think = G_FreeEntity;
  projectile->Touch = G_BlasterProjectile_Touch;
  projectile->s.client = mod == MOD_QUAKE2_BLASTER || mod == MOD_QUAKE2_HYPERBLASTER
    ? MAX_CLIENTS : G_ProjectileClient(emitter);
  projectile->s.trail = mod == MOD_QUAKE2_HYPERBLASTER ? TRAIL_QUAKE2_HYPERBLASTER : TRAIL_BLASTER;

  gi.LinkEntity(projectile);
}

/**
 * @brief Touch callback for nail projectiles.
 */
static void G_NailProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (!G_IsSky(trace)) {

    G_Damage(&(GameDamage) {
      .target = other,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = ent->velocity,
      .point = ent->s.origin,
      .normal = trace->plane.normal,
      .damage = ent->damage,
      .knockback = ent->knockback,
      .mod = ent->mod ?: MOD_QUAKE_NAILGUN
    });

    if (G_IsStructural(trace)) {
      gi.WriteByte(SV_CMD_TEMP_ENTITY);
      gi.WriteByte(TE_NAIL);
      gi.WritePosition(ent->s.origin);
      gi.WriteDir(trace->plane.normal);
      gi.Multicast(ent->s.origin, MULTICAST_PHS);
    }
  }

  G_FreeEntity(ent);
}

/**
 * @brief Fires a nail projectile from the specified entity in the given direction.
 * @param emitter The entity the projectile leaves, providing its origin and effect color.
 * @param attacker The entity credited with any damage the projectile inflicts.
 */
void G_NailProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, uint32_t mod) {

  const Box3 bounds = Box3f(1.f, 1.f, 1.f);

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;
  projectile->mod = mod;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->s.angles = Vec3_Euler(dir);
  projectile->velocity = Vec3_Scale(dir, speed);

  if (G_ImmediateWall(emitter, projectile)) {
    projectile->s.origin = emitter->s.origin;
  }

  projectile->solid = SOLID_PROJECTILE;
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = damage;
  projectile->knockback = knockback;
  projectile->moveType = MOVE_TYPE_FLY;
  projectile->nextThink = gameLevel.time + 8000;
  projectile->Think = G_FreeEntity;
  projectile->Touch = G_NailProjectile_Touch;
  projectile->s.client = G_ProjectileClient(emitter);
  projectile->s.model1 = gameMedia.models.quakeNail;
  projectile->s.trail = TRAIL_QUAKE_NAIL;

  gi.LinkEntity(projectile);
}

/**
 * @brief The distance, in units, at which a bullet strays by its weapon's spread. Every weapon's spread is given for it,
 * so it must not follow the size of the world.
 */
#define BULLET_SPREAD_DIST 11586.f

/**
 * @brief Fires a single bullet projectile with randomized spread, dealing damage and emitting impact effects.
 */
void G_BulletProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, int32_t hspread, int32_t vspread, int32_t mod) {

  CollisionTrace tr = gi.Trace(emitter->s.origin, start, Box3f(1.f, 1.f, 1.f), emitter, CONTENTS_MASK_CLIP_PROJECTILE);
  if (tr.fraction == 1.0) {
    Vec3 angles, forward, right, up, end;

    angles = Vec3_Euler(dir);
    Vec3_Vectors(angles, &forward, &right, &up);

    Vec3 path = Vec3_Scale(forward, BULLET_SPREAD_DIST);
    path = Vec3_Fmaf(path, RandomRangef(-hspread, hspread), right);
    path = Vec3_Fmaf(path, RandomRangef(-vspread, vspread), up);

    end = Vec3_Fmaf(start, MAX_WORLD_DIST / BULLET_SPREAD_DIST, path);

    tr = gi.Trace(start, end, Box3_Zero(), emitter, CONTENTS_MASK_CLIP_PROJECTILE);

    G_Tracer(start, tr.end);
  }

  if (tr.fraction < 1.0) {

    G_Damage(&(GameDamage) {
      .target = tr.ent,
      .inflictor = emitter,
      .attacker = attacker,
      .dir = dir,
      .point = tr.end,
      .normal = tr.plane.normal,
      .damage = damage,
      .knockback = knockback,
      .flags = DMG_BULLET,
      .mod = mod
    });

    if (G_IsStructural(&tr)) {
      G_BulletImpact(&tr);
    }

    if (gi.PointContents(start) & CONTENTS_MASK_LIQUID) {
      G_Ripple(NULL, tr.end, start, 8.f, false);
      G_BubbleTrail(start, &tr, 12.f);
    } else if (gi.PointContents(tr.end) & CONTENTS_MASK_LIQUID) {
      G_Ripple(NULL, start, tr.end, 8.f, true);
      G_BubbleTrail(start, &tr, 12.f);
    }
  }
}

/**
 * @brief Fires multiple bullet projectiles to simulate shotgun pellet spread.
 */
void G_ShotgunProjectiles(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, int32_t hspread, int32_t vspread, int32_t count, int32_t mod) {

  for (int32_t i = 0; i < count; i++) {
    G_BulletProjectile(emitter, attacker, start, dir, damage, knockback, hspread, vspread, mod);
  }
}

#define HAND_GRENADE_HELD 1

/**
 * @brief Detonates a grenade projectile, dealing direct and splash radius damage.
 */
static void G_GrenadeProjectile_Explode(GameEntity *ent) {

  if (ent->enemy) { // direct hit

    G_Damage(&(GameDamage) {
      .target = ent->enemy,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = ent->velocity,
      .point = ent->s.origin,
      .normal = Vec3_Negate(ent->velocity),
      .damage = ent->damage,
      .knockback = ent->knockback,
      .flags = 0,
      .mod = ent->mod
    });
  }

  uint32_t mod = ent->mod;

  switch (mod) {
    case MOD_GRENADE:
      mod = MOD_GRENADE_SPLASH;
      break;
    case MOD_QUAKE_GRENADE:
      mod = MOD_QUAKE_GRENADE_SPLASH;
      break;
    case MOD_HANDGRENADE:
      mod = (ent->spawnFlags & HAND_GRENADE_HELD) ? MOD_HANDGRENADE_KAMIKAZE : MOD_HANDGRENADE_SPLASH;
      break;
    default:
      break;
  }

  // hurt anything else nearby
  G_RadiusDamage(ent, ent->owner, ent->enemy, ent->damage, ent->knockback, ent->damageRadius, mod);

  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  gi.WriteByte(mod == MOD_QUAKE2_GRENADE || mod == MOD_QUAKE2_HANDGRENADE ? TE_QUAKE2_GRENADE_EXPLOSION : TE_EXPLOSION);
  gi.WritePosition(ent->s.origin);
  gi.WriteDir(Vec3_Up());
  gi.Multicast(ent->s.origin, MULTICAST_PHS);

  G_FreeEntity(ent);
}

/**
 * @brief Touch callback for the grenade projectile; bounces off structures or explodes on contact with damageable entities.
 */
void G_GrenadeProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (!G_TakesDamage(other)) { // bounce off of structural solids

    if (G_IsStructural(trace)) {
      if (gameLevel.time - ent->touchTime > 200) {
        if (Vec3_Length(ent->velocity) > 40.0) {
          G_MulticastSound(&(const GamePlaySound) {
            .index = ent->hitSound,
            .entity = ent,
            .pitch = (int8_t) (Randomf() * 5.0)
          }, MULTICAST_PHS);
          ent->touchTime = gameLevel.time;
        }
      }
    } else if (G_IsSky(trace)) {
      G_FreeEntity(ent);
    }

    return;
  }
  ent->enemy = other;
  G_GrenadeProjectile_Explode(ent);
}

static void G_QuakeGrenadeProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (!G_TakesDamage(other)) { // bounce off of structural solids

    if (G_IsStructural(trace)) {
      if (gameLevel.time - ent->touchTime > 200) {
        if (Vec3_Length(ent->velocity) > 40.0) {
          G_MulticastSound(&(const GamePlaySound) {
            .index = ent->hitSound,
            .entity = ent,
          }, MULTICAST_PHS);
          ent->touchTime = gameLevel.time;
        }
      }
    } else if (G_IsSky(trace)) {
      G_FreeEntity(ent);
    }

    return;
  }
  ent->enemy = other;
  G_GrenadeProjectile_Explode(ent);
}

/**
 * @brief Fires a grenade projectile with bounce physics and a timed fuse.
 * @param emitter The entity the projectile leaves, providing its origin and effect color.
 * @param attacker The entity credited with any damage the projectile inflicts.
 */
void G_GrenadeProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t timer, uint32_t mod) {

  const Box3 bounds = Box3f(6.f, 6.f, 6.f);

  Vec3 forward, right, up;

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;
  projectile->mod = mod;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->s.angles = Vec3_Euler(dir);

  Vec3_Vectors(projectile->s.angles, &forward, &right, &up);
  projectile->velocity = Vec3_Scale(dir, speed);

  projectile->velocity = Vec3_Fmaf(projectile->velocity,
    mod == MOD_QUAKE2_GRENADE ? RandomRangef(190.f, 210.f) : RandomRangef(90.f, 110.f), up);
  projectile->velocity = Vec3_Fmaf(projectile->velocity, RandomRangef(-10.f, 10.f), right);

  if (mod != MOD_QUAKE2_GRENADE) {
    G_PlayerProjectile(projectile, 0.33);
  }

  projectile->solid = SOLID_PROJECTILE;
  projectile->mass = 75.f;
  projectile->avelocity.x = RandomRangef(-310.f, -290.f);
  projectile->avelocity.y = RandomRangef(-50.f, 50.f);
  projectile->avelocity.z = RandomRangef(-25.f, 25.f);
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = damage;
  projectile->damageRadius = damageRadius;
  projectile->knockback = knockback;
  projectile->moveType = MOVE_TYPE_BOUNCE;
  projectile->nextThink = gameLevel.time + timer;
  projectile->takeDamage = true;
  projectile->Think = G_GrenadeProjectile_Explode;
  projectile->Touch = G_GrenadeProjectile_Touch;
  projectile->touchTime = gameLevel.time;
  projectile->hitSound = gameMedia.sounds.grenadeHit;
  projectile->s.client = G_ProjectileClient(emitter);
  projectile->s.trail = mod == MOD_QUAKE2_GRENADE ? TRAIL_QUAKE_GRENADE : TRAIL_GRENADE;
  projectile->s.model1 = mod == MOD_QUAKE2_GRENADE ? gameMedia.models.quake2Grenade : gameMedia.models.grenade;

  if (G_ImmediateImpact(emitter, projectile)) {
    return;
  }

  gi.LinkEntity(projectile);
}

/**
 * @brief Fires a Quake grenade projectile with bounce physics and a timed fuse.
 */
void G_QuakeGrenadeProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t timer, uint32_t mod) {

  const Box3 bounds = Box3f(6.f, 6.f, 3.f);

  Vec3 forward, right, up;

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;
  projectile->mod = mod;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->s.angles = Vec3_Euler(dir);

  Vec3_Vectors(projectile->s.angles, &forward, &right, &up);
  projectile->velocity = Vec3_Scale(dir, speed);

  projectile->velocity = Vec3_Fmaf(projectile->velocity, RandomRangef(90.f, 110.f), up);
  projectile->velocity = Vec3_Fmaf(projectile->velocity, RandomRangef(-10.f, 10.f), right);

  G_PlayerProjectile(projectile, 0.33);

  if (G_ImmediateWall(emitter, projectile)) {
    projectile->s.origin = emitter->s.origin;
  }

  projectile->solid = SOLID_PROJECTILE;
  projectile->mass = 75.f;
  projectile->avelocity.x = RandomRangef(-310.f, -290.f);
  projectile->avelocity.y = RandomRangef(-50.f, 50.f);
  projectile->avelocity.z = RandomRangef(-25.f, 25.f);
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = damage;
  projectile->damageRadius = damageRadius;
  projectile->knockback = knockback;
  projectile->moveType = MOVE_TYPE_BOUNCE;
  projectile->nextThink = gameLevel.time + timer;
  projectile->takeDamage = true;
  projectile->Think = G_GrenadeProjectile_Explode;
  projectile->Touch = G_QuakeGrenadeProjectile_Touch;
  projectile->touchTime = gameLevel.time;
  projectile->hitSound = gameMedia.sounds.quakeGrenadeHit;
  projectile->s.client = G_ProjectileClient(emitter);
  projectile->s.trail = TRAIL_QUAKE_GRENADE;
  projectile->s.model1 = gameMedia.models.quakeGrenade;

  if (G_ImmediateImpact(emitter, projectile)) {
    return;
  }

  gi.LinkEntity(projectile);
}

// tossing a hand grenade
void G_HandGrenadeProjectile(GameEntity *ent, GameEntity *projectile, Vec3 const start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t timer) {

  const Box3 bounds = Box3f(4.f, 4.f, 4.f);

  Vec3 forward, right, up;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->s.angles = Vec3_Euler(dir);

  Vec3_Vectors(projectile->s.angles, &forward, &right, &up);
  projectile->velocity = Vec3_Scale(dir, speed);

  projectile->velocity = Vec3_Fmaf(projectile->velocity, RandomRangef(190.f, 210.f), up);
  projectile->velocity = Vec3_Fmaf(projectile->velocity, RandomRangef(-10.f, 10.f), right);

  // add some of the player's velocity to the projectile
  if (projectile->mod != MOD_QUAKE2_HANDGRENADE) {
    G_PlayerProjectile(projectile, 0.33);
  }

  // if client is holding it, let the nade know it's being held
  if (ent->client->grenadeHoldTime) {
    projectile->spawnFlags |= HAND_GRENADE_HELD;
  }

  projectile->mass = 75.f;
  projectile->avelocity.x = RandomRangef(-310.f, -290.f);
  projectile->avelocity.y = RandomRangef(-50.f, 50.f);
  projectile->avelocity.z = RandomRangef(-25.f, 25.f);
  projectile->damage = damage;
  projectile->damageRadius = damageRadius;
  projectile->knockback = knockback;
  projectile->nextThink = gameLevel.time + timer;
  projectile->solid = SOLID_PROJECTILE;
  projectile->serverFlags &= ~SVF_NO_CLIENT;
  projectile->moveType = MOVE_TYPE_BOUNCE;
  projectile->Think = G_GrenadeProjectile_Explode;
  projectile->Touch = G_GrenadeProjectile_Touch;
  projectile->hitSound = gameMedia.sounds.grenadeHit;
  projectile->s.client = G_ProjectileClient(ent);
  projectile->s.sound = 0;

  if (G_ImmediateImpact(ent, projectile)) {
    return;
  }

  gi.LinkEntity(projectile);
}

/**
 * @return True if the means of death is that of a Quake rocket, fired by a player, ballistics or turret.
 */
static bool G_IsQuakeRocket(uint32_t mod) {
  return mod == MOD_QUAKE_ROCKET || mod == MOD_BALLISTICS_QUAKE_ROCKET || mod == MOD_TURRET_QUAKE_ROCKET;
}

/**
 * @return The means of death for the splash damage of a rocket fired with the given means of death.
 */
static uint32_t G_RocketProjectile_SplashMod(uint32_t mod) {
  switch (mod) {
    case MOD_ROCKET:
      return MOD_ROCKET_SPLASH;
    case MOD_QUAKE_ROCKET:
      return MOD_QUAKE_ROCKET_SPLASH;
    default:
      return mod;
  }
}

/**
 * @brief Touch callback for the rocket projectile; deals direct and radius explosion damage on impact.
 */
static void G_RocketProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {
  const uint32_t directMod = ent->mod;
  const uint32_t splashMod = G_RocketProjectile_SplashMod(ent->mod);

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (!G_IsSky(trace)) {

    if (G_IsStructural(trace) || G_IsMeat(other)) {

      G_Damage(&(GameDamage) {
        .target = other,
        .inflictor = ent,
        .attacker = ent->owner,
        .dir = ent->velocity,
        .point = ent->s.origin,
        .normal = trace->plane.normal,
        .damage = ent->damage,
        .knockback = ent->knockback,
        .flags = 0,
        .mod = directMod
      });

      const bool quake2 = ent->mod == MOD_QUAKE2_ROCKET;
      G_RadiusDamage(ent, ent->owner, other, quake2 ? 120 : ent->damage,
                     ent->knockback, ent->damageRadius, splashMod);

      gi.WriteByte(SV_CMD_TEMP_ENTITY);
      gi.WriteByte(quake2 ? TE_QUAKE2_ROCKET_EXPLOSION : TE_EXPLOSION);
      gi.WritePosition(ent->s.origin);
      gi.WriteDir(trace->plane.normal);
      gi.Multicast(ent->s.origin, MULTICAST_PHS);
    }
  }

  G_FreeEntity(ent);
}

/**
 * @brief Fires a rocket projectile that explodes with radius damage on impact.
 * @param emitter The entity the projectile leaves, providing its origin and effect color.
 * @param attacker The entity credited with any damage the projectile inflicts.
 */
void G_RocketProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t mod) {

  const Box3 bounds = Box3f(8.f, 8.f, 8.f);
  const bool quake = G_IsQuakeRocket(mod);

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;
  projectile->mod = mod;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->s.angles = Vec3_Euler(dir);
  projectile->velocity = Vec3_Scale(dir, speed);
  projectile->avelocity = MakeVec3(0.0, 0.0, 600.0);

  projectile->solid = SOLID_PROJECTILE;
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = damage;
  projectile->damageRadius = damageRadius;
  projectile->knockback = knockback;
  projectile->rippleSize = 32.0;
  projectile->moveType = MOVE_TYPE_FLY;
  projectile->nextThink = gameLevel.time + 8000;
  projectile->Think = G_FreeEntity;
  projectile->Touch = G_RocketProjectile_Touch;
  projectile->s.model1 = quake ? gameMedia.models.quakeRocket : gameMedia.models.rocket;
  projectile->s.sound = gameMedia.sounds.rocketFly;
  projectile->s.client = G_ProjectileClient(emitter);
  projectile->s.trail = TRAIL_ROCKET;

  if (G_ImmediateImpact(emitter, projectile)) {
    return;
  }

  gi.LinkEntity(projectile);
}

/**
 * @brief Touch callback for the hyperblaster projectile; deals energy damage and handles hyperblaster climb mechanics.
 */
static void G_HyperblasterProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (!G_IsSky(trace)) {

    if (G_IsStructural(trace) || G_IsMeat(other)) {

      G_Damage(&(GameDamage) {
        .target = other,
        .inflictor = ent,
        .attacker = ent->owner,
        .dir = ent->velocity,
        .point = ent->s.origin,
        .normal = trace->plane.normal,
        .damage = ent->damage,
        .knockback = ent->knockback,
        .flags = DMG_ENERGY,
        .mod = MOD_HYPERBLASTER
      });

      if (G_IsStructural(trace)) {

        Vec3 v;
        v = Vec3_Subtract(ent->s.origin, ent->owner->s.origin);

        if (Vec3_Length(v) < 32.0) { // hyperblaster climbing
          G_Damage(&(GameDamage) {
            .target = ent->owner,
            .inflictor = ent,
            .attacker = ent->owner,
            .dir = Vec3_Zero(),
            .point = ent->s.origin,
            .normal = trace->plane.normal,
            .damage = g_balanceHyperblasterClimbDamage->integer,
            .knockback = 0,
            .flags = DMG_ENERGY,
            .mod = MOD_HYPERBLASTER_CLIMB
          });

          ent->owner->velocity.z += g_balanceHyperblasterClimbKnockback->value;
        }
      }

      gi.WriteByte(SV_CMD_TEMP_ENTITY);
      gi.WriteByte(TE_HYPERBLASTER);
      gi.WritePosition(ent->s.origin);
      gi.WriteDir(trace->plane.normal);
      gi.Multicast(ent->s.origin, MULTICAST_PHS);
    }
  }

  G_FreeEntity(ent);
}

/**
 * @brief Fires a hyperblaster energy projectile in the given direction.
 */
void G_HyperblasterProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback) {

  const Box3 bounds = Box3f(6.f, 6.f, 6.f);

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->s.angles = Vec3_Euler(dir);
  projectile->velocity = Vec3_Scale(dir, speed);

  if (G_ImmediateWall(emitter, projectile)) {
    projectile->s.origin = emitter->s.origin;
  }

  projectile->solid = SOLID_PROJECTILE;
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = damage;
  projectile->knockback = knockback;
  projectile->rippleSize = 22.0;
  projectile->moveType = MOVE_TYPE_FLY;
  projectile->nextThink = gameLevel.time + 6000;
  projectile->Think = G_FreeEntity;
  projectile->Touch = G_HyperblasterProjectile_Touch;
  projectile->s.client = G_ProjectileClient(emitter);
  projectile->s.trail = TRAIL_HYPERBLASTER;

  gi.LinkEntity(projectile);
}

/**
 * @brief Discharges the lightning gun into water, killing the owner and dealing scaled damage to all nearby entities.
 */
static void G_LightningProjectile_Discharge(GameEntity *ent) {
  const GameMeansOfDeath mod = ent->count ? ent->count : MOD_LIGHTNING_DISCHARGE;

  // kill ourselves
  G_Damage(&(GameDamage) {
    .target = ent->owner,
    .inflictor = ent,
    .attacker = ent->owner,
    .dir = Vec3_Zero(),
    .point = ent->s.origin,
    .normal = Vec3_Zero(),
    .damage = 9999,
    .knockback = 100,
    .flags = DMG_NO_ARMOR,
    .mod = mod
  });

  // and ruin the pool party for everyone else too
  G_ForEachEntity(other, {
    if (other == ent->owner) {
      continue;
    }

    if (!G_IsMeat(other)) {
      continue;
    }

    const float dist = Vec3_Distance(ent->s.origin, other->s.origin);
    const float atten = Clampf01(1.f - (dist / 1024.f));

    if (other->waterLevel > WATER_NONE) {
      const int32_t dmg = 50 * other->waterLevel * atten;

      G_Damage(&(GameDamage) {
        .target = other,
        .inflictor = ent,
        .attacker = ent->owner,
        .dir = Vec3_Zero(),
        .point = other->s.origin,
        .normal = Vec3_Zero(),
          .damage = dmg,
          .knockback = 100 * atten,
          .flags = DMG_NO_ARMOR,
          .mod = mod
        });
    }
  });

  // send discharge event
  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  gi.WriteByte(TE_LIGHTNING_DISCHARGE);
  gi.WritePosition(ent->s.origin);
}

/**
 * @brief Returns true if the lightning projectile should expire due to timeout or owner death.
 */
static bool G_LightningProjectile_Expire(GameEntity *ent) {

  if (ent->timestamp < gameLevel.time - (SECONDS_TO_MILLIS(g_balanceLightningRefire->value) + 1)) {
    return true;
  }

  if (ent->owner->dead) {
    return true;
  }

  return false;
}

/**
 * @brief Think callback for the lightning projectile; updates beam endpoints, handles water entry, and deals damage each tick.
 */
static void G_LightningProjectile_Think(GameEntity *ent) {
  Vec3 forward, right, up;
  Vec3 start, end;
  Vec3 waterStart;
  CollisionTrace tr;

  if (G_LightningProjectile_Expire(ent)) {
    G_FreeEntity(ent);
    return;
  }

  // re-calculate end points based on owner's movement
  G_ClientProjectile(ent->owner->client, &forward, &right, &up, &start, 1.0);
  ent->s.origin = start;

  if (G_ImmediateWall(ent->owner, ent)) { // resolve start
    start = ent->owner->s.origin;
  }

  if (gi.PointContents(start) & CONTENTS_MASK_LIQUID) { // discharge and return
    G_LightningProjectile_Discharge(ent);
    G_FreeEntity(ent);
    return;
  }

  end = Vec3_Fmaf(start, g_balanceLightningLength->value, forward); // resolve end
  end = Vec3_Fmaf(end, 2.f * sinf(gameLevel.time / 4.f), up);
  end = Vec3_Fmaf(end, RandomRangef(-2.f, 2.f), right);

  tr = gi.Trace(start, end, Box3_Zero(), ent, CONTENTS_MASK_CLIP_PROJECTILE | CONTENTS_MASK_LIQUID);

  if (tr.contents & CONTENTS_MASK_LIQUID) { // entered water, play sound, leave trail
    waterStart = tr.end;

    if (!ent->waterLevel) {
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.waterIn,
        .origin = &waterStart,
      }, MULTICAST_PHS);
      ent->waterLevel = WATER_FEET;
    }

    tr = gi.Trace(waterStart, end, Box3_Zero(), ent, CONTENTS_MASK_CLIP_PROJECTILE);
    G_BubbleTrail(waterStart, &tr, 4.f);

    G_Ripple(NULL, start, end, 16.f, true);
  } else {
    if (ent->waterLevel) { // exited water, play sound, no trail
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.waterOut,
        .origin = &start,
      }, MULTICAST_PHS);
      ent->waterLevel = WATER_NONE;
    }
  }

  // clear the angles for impact effects
  ent->s.angles = Vec3_Zero();
  ent->s.animation1 = LIGHTNING_NO_HIT;

  if (ent->damage) { // shoot, removing our damage until it is renewed
    if (G_TakesDamage(tr.ent)) { // try to damage what we hit
      G_Damage(&(GameDamage) {
        .target = tr.ent,
        .inflictor = ent,
        .attacker = ent->owner,
        .dir = forward,
        .point = tr.end,
        .normal = tr.plane.normal,
        .damage = ent->damage,
        .knockback = ent->knockback,
        .flags = DMG_ENERGY,
        .mod = ent->mod ?: MOD_LIGHTNING
      });
      ent->damage = 0;
    } else { // or leave a mark
      if (tr.contents & CONTENTS_MASK_SOLID) {
        if (G_IsStructural(&tr)) {
          ent->s.angles = Vec3_Euler(tr.plane.normal);
          ent->s.animation1 = LIGHTNING_SOLID_HIT;
        }
      }
    }
  }

  ent->s.origin = start; // update end points
  ent->s.termination = tr.end;

  gi.LinkEntity(ent);

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @brief Creates or updates the lightning beam projectile entity for the given owner.
 */
void G_LightningProjectile(GameEntity *ent, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, int32_t mod, int32_t dischargeMod) {

  GameEntity *projectile = NULL;

  while ((projectile = G_Find(projectile, EOFS(classname), __func__))) {
    if (projectile->owner == ent) {
      break;
    }
  }

  if (!projectile) { // ensure a valid lightning entity exists
    projectile = G_AllocEntity(__func__);

    projectile->s.origin = start;

    if (G_ImmediateWall(ent, projectile)) {
      projectile->s.origin = ent->s.origin;
    }

    projectile->s.termination = Vec3_Fmaf(start, g_balanceLightningLength->value, dir);

    projectile->owner = ent;
    projectile->solid = SOLID_NOT;
    projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
    projectile->moveType = MOVE_TYPE_THINK;
    projectile->Think = G_LightningProjectile_Think;
    projectile->knockback = knockback;
    projectile->s.client = ent->s.client;
    projectile->s.effects = EF_BEAM;
    projectile->s.sound = gameMedia.sounds.lightningFly;
    projectile->s.trail = TRAIL_LIGHTNING;

    gi.LinkEntity(projectile);
  }

  // set the damage and think time
  projectile->damage = damage;
  projectile->nextThink = gameLevel.time + 1;
  projectile->timestamp = gameLevel.time;
  projectile->waterLevel = WATER_NONE;
  projectile->mod = mod;
  projectile->count = dischargeMod;
}

/**
 * @brief Locates the sustained beam belonging to the given emitter, if it has one.
 * @remarks Callers use this to tell striking a beam up from sustaining one, the two sounding
 * differently: it is struck up once and hums thereafter.
 */
GameEntity *G_FindBeamProjectile(const GameEntity *emitter) {

  GameEntity *projectile = NULL;

  while ((projectile = G_Find(projectile, EOFS(classname), "G_BeamProjectile"))) {
    if (projectile->owner == emitter) {
      return projectile;
    }
  }

  return NULL;
}

/**
 * @brief Re-traces the beam from its emitter and burns whatever it lands on.
 * @remarks This runs every tick, rather than only when the emitter refreshes the beam. An
 * operator holding a turret aims continuously, and a trigger_multiple only re-uses the turret as
 * often as its own wait allows, so a beam that took its direction from the refresh would lag the
 * operator's view badly. `touchTime` holds the deadline the emitter keeps pushing forward; the
 * beam frees itself once the emitter stops asking.
 */
static void G_BeamProjectile_Think(GameEntity *ent) {

  const GameEntity *emitter = ent->owner;

  if (gameLevel.time >= ent->touchTime || !emitter->inUse) {
    G_FreeEntity(ent);
    return;
  }

  Vec3 dir = ent->moveDir;

  if (ent->activator && ent->activator->client) {
    dir = ent->activator->client->forward;
  }

  const Vec3 start = Vec3_Fmaf(emitter->s.origin, 8.f, dir);
  const Vec3 end = Vec3_Fmaf(start, MAX_WORLD_DIST, dir);

  const CollisionTrace tr = gi.Trace(start, end, Box3_Zero(), ent, CONTENTS_MASK_CLIP_PROJECTILE);

  if (gameLevel.time >= ent->timestamp && G_TakesDamage(tr.ent)) {

    ent->timestamp = gameLevel.time + (uint32_t) Maxf(SECONDS_TO_MILLIS(emitter->wait), QUETOO_TICK_MILLIS);

    G_Damage(&(GameDamage) {
      .target = tr.ent,
      .inflictor = ent,
      .attacker = ent->activator ?: ent->owner,
      .dir = dir,
      .point = tr.end,
      .normal = tr.plane.normal,
      .damage = ent->damage,
      .knockback = ent->knockback,
      .flags = DMG_ENERGY,
      .mod = ent->mod
    });
  }

  ent->s.origin = start;
  ent->s.termination = tr.end;

  gi.LinkEntity(ent);

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @brief Creates or refreshes the sustained beam belonging to the given emitter.
 * @param emitter The entity the beam emanates from, providing its color and damage interval.
 * @param attacker The entity credited with any damage the beam inflicts, and whose view aims it
 * when it is a player operating a turret.
 * @param trail The trail the client renders the beam with, which is what distinguishes a laser
 * from lightning; the two differ in appearance and in nothing else here.
 * @param sound The looping sound the beam carries while it exists, or zero for a silent one.
 * @remarks The beam is a persistent entity rather than an effect repeated per shot, so it costs a
 * delta only on the ticks its endpoint actually moves. Its own think does the work; this only
 * hands over the parameters and pushes the deadline out.
 * @remarks `G_LightningProjectile` cannot serve here: its think resolves the muzzle through
 * `ent->owner->client`, which a trap does not have.
 */
void G_BeamProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir,
             int32_t damage, int32_t knockback, uint32_t mod, uint8_t trail, uint16_t sound) {

  GameEntity *projectile = G_FindBeamProjectile(emitter);

  if (!projectile) {
    projectile = G_AllocEntity(__func__);

    projectile->owner = emitter;
    projectile->solid = SOLID_NOT;
    projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
    projectile->moveType = MOVE_TYPE_THINK;
    projectile->Think = G_BeamProjectile_Think;
    projectile->s.effects = EF_BEAM;
    projectile->s.trail = trail;
    projectile->s.sound = sound;
    projectile->s.color = emitter->s.color;

    // the beam leaves its emitter, never a player, so it must not be attributed to one;
    // Cg_EntityTrail anchors an owned beam to that client's muzzle
    projectile->s.client = MAX_CLIENTS;

    projectile->timestamp = 0;
  }

  projectile->activator = attacker && attacker->client ? attacker : NULL;
  projectile->moveDir = dir;
  projectile->damage = damage;
  projectile->knockback = knockback;
  projectile->mod = mod;

  // the deadline the emitter keeps pushing out; it must comfortably exceed the interval its
  // refresher runs at, a trap being every tick but a turret only as often as its trigger fires
  projectile->touchTime = gameLevel.time + 500;

  G_BeamProjectile_Think(projectile);
}

/**
 * @brief Frees the sustained beam belonging to the given emitter, if it has one.
 */
void G_FreeBeamProjectile(GameEntity *emitter) {

  GameEntity *projectile = G_FindBeamProjectile(emitter);

  if (projectile) {
    G_FreeEntity(projectile);
  }
}

/**
 * @brief Fires a railgun slug that traces through multiple targets, dealing damage to each.
 * @param emitter The entity the slug leaves, providing its origin and effect color.
 * @param attacker The entity credited with any damage the slug inflicts.
 */
void G_RailgunProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t damage,
             int32_t knockback, uint32_t mod) {
  Vec3 pos, end;

  pos = start;

  CollisionTrace tr = gi.Trace(emitter->s.origin, pos, Box3_Zero(), emitter, CONTENTS_MASK_CLIP_PROJECTILE);
  if (tr.fraction < 1.0) {
    pos = emitter->s.origin;
  }

  int32_t contentMask = CONTENTS_MASK_CLIP_PROJECTILE | CONTENTS_MASK_LIQUID;
  bool liquid = false;

  // are we starting in water?
  if (gi.PointContents(pos) & CONTENTS_MASK_LIQUID) {
    contentMask &= ~CONTENTS_MASK_LIQUID;
    liquid = true;
  }

  end = Vec3_Fmaf(pos, MAX_WORLD_DIST, dir);

  G_Ripple(NULL, pos, end, 24.f, true);

  GameEntity *ignore = emitter;
  while (ignore) {
    tr = gi.Trace(pos, end, Box3_Zero(), ignore, contentMask);
    if (!tr.ent) {
      break;
    }

    if ((tr.contents & CONTENTS_MASK_LIQUID) && !liquid) {

      contentMask &= ~CONTENTS_MASK_LIQUID;
      liquid = true;

      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.waterIn,
        .origin = &tr.end,
      }, MULTICAST_PHS);

      ignore = emitter;
      continue;
    }

    GameEntity *other = tr.ent;
    if (other->client || other->solid == SOLID_BOX) {
      ignore = other;
    } else {
      ignore = NULL;
    }

    // we've hit something, so damage it
    if ((tr.ent != emitter) && (tr.ent != attacker) && G_TakesDamage(tr.ent)) {
      G_Damage(&(GameDamage) {
        .target = tr.ent,
        .inflictor = emitter,
        .attacker = attacker,
        .dir = dir,
        .point = tr.end,
        .normal = tr.plane.normal,
        .damage = damage,
        .knockback = knockback,
        .flags = 0,
        .mod = mod ?: MOD_RAILGUN
      });
    }

    pos = tr.end;
  }

  // send rail trail
  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  if (mod == MOD_QUAKE2_RAILGUN) {
    gi.WriteByte(TE_QUAKE2_RAIL);
    gi.WritePosition(start);
    gi.WritePosition(tr.end);
  } else {
    gi.WriteByte(TE_RAIL);
    gi.WritePosition(start);
    gi.WritePosition(tr.end);
    gi.WriteDir(tr.plane.normal);
    gi.WriteLong(tr.surface);
  }
  gi.WriteByte(emitter->s.client);

  gi.Multicast(start, MULTICAST_PHS);
}

/**
 * @brief Touch callback for the BFG projectile; deals energy and radius blast damage on impact.
 */
static void G_BfgProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (!G_IsSky(trace)) {

    if (G_IsStructural(trace) || G_IsMeat(other)) {

      G_Damage(&(GameDamage) {
        .target = other,
        .inflictor = ent,
        .attacker = ent->owner,
        .dir = ent->velocity,
        .point = ent->s.origin,
        .normal = trace->plane.normal,
        .damage = ent->damage,
        .knockback = ent->knockback,
        .flags = DMG_ENERGY,
        .mod = MOD_BFG_BLAST
      });

      G_RadiusDamage(ent, ent->owner, other, ent->damage, ent->knockback, ent->damageRadius, MOD_BFG_BLAST);

      gi.WriteByte(SV_CMD_TEMP_ENTITY);
      gi.WriteByte(TE_BFG);
      gi.WritePosition(ent->s.origin);
      gi.Multicast(ent->s.origin, MULTICAST_PHS);
    }
  }

  G_FreeEntity(ent);
}

/**
 * @brief Think callback for the BFG projectile; deals continuous radius laser damage to nearby entities each tick.
 */
static void G_BfgProjectile_Think(GameEntity *ent) {

  // every other projectile frees itself on a timer; this one only ever re-armed, so a ball that
  // never touched anything, having been spawned inside the brushwork it left, hung about forever
  if (gameLevel.time >= ent->timestamp) {
    G_FreeEntity(ent);
    return;
  }

  const int32_t frameDamage = ent->damage * QUETOO_TICK_SECONDS;
  const int32_t frameKnockback = ent->knockback * QUETOO_TICK_SECONDS;

  G_ForEachEntity(other, {

    if (other == ent || other == ent->owner) {
      continue;
    }

    if (!other->takeDamage) {
      continue;
    }

    if (!G_CanDamage(other, ent)) {
      continue;
    }

    const Vec3 end = G_GetOrigin(other);
    const Vec3 dir = Vec3_Subtract(end, ent->s.origin);
    const float dist = Vec3_Length(dir) - Box3_Radius(ent->bounds);
    const Vec3 normal = Vec3_Normalize(Vec3_Negate(dir));

    const float f = 1.0 - dist / ent->damageRadius;

    if (f <= 0.f) {
      continue;
    }

    G_Damage(&(GameDamage) {
      .target = other,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = dir,
      .point = other->s.origin,
      .normal = normal,
      .damage = frameDamage * f,
      .knockback = frameKnockback * f,
      .flags = DMG_RADIUS,
      .mod = MOD_BFG_LASER
    });

    gi.WriteByte(SV_CMD_TEMP_ENTITY);
    gi.WriteByte(other->dead ? TE_BFG_LASER_DEAD : TE_BFG_LASER);
    gi.WriteShort(ent->s.number);
    gi.WriteShort(other->s.number);
    gi.Multicast(ent->s.origin, MULTICAST_PVS);
  });

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @brief Fires a BFG projectile with continuous area-effect damage and a large on-impact explosion.
 */
void G_BfgProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius) {

  const Box3 bounds = Box3f(24.f, 24.f, 24.f);

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;

  projectile->s.origin = start;
  projectile->bounds = bounds;
  projectile->velocity = Vec3_Scale(dir, speed);

  if (G_ImmediateWall(emitter, projectile)) {
    projectile->s.origin = emitter->s.origin;
  }

  projectile->solid = SOLID_PROJECTILE;
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = damage;
  projectile->damageRadius = damageRadius;
  projectile->knockback = knockback;
  projectile->moveType = MOVE_TYPE_FLY;
  projectile->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
  projectile->timestamp = gameLevel.time + 8000;
  projectile->Think = G_BfgProjectile_Think;
  projectile->Touch = G_BfgProjectile_Touch;
  projectile->s.client = G_ProjectileClient(emitter);
  projectile->s.trail = TRAIL_BFG;

  gi.LinkEntity(projectile);
}

/**
 * @brief The Quake II BFG's delayed blast: every damageable entity within its radius that can see
 * both the explosion and its owner takes damage falling off with the square root of its distance.
 */
static void G_Quake2BfgProjectile_Explode(GameEntity *ent) {

  G_ForEachEntity(other, {

    if (other == ent || other == ent->owner || !other->takeDamage) {
      continue;
    }

    if (!G_CanDamage(other, ent)) {
      continue;
    }

    if (ent->owner && ent->owner->inUse && !G_CanDamage(other, ent->owner)) {
      continue;
    }

    const Vec3 center = Box3_Center(other->absBounds);
    const Vec3 dir = Vec3_Subtract(center, ent->s.origin);
    const float dist = Vec3_Length(dir);

    if (dist > ent->damageRadius) {
      continue;
    }

    const int32_t damage = ent->damage * (1.f - sqrtf(dist / ent->damageRadius));

    gi.WriteByte(SV_CMD_TEMP_ENTITY);
    gi.WriteByte(TE_QUAKE2_BFG_EXPLOSION);
    gi.WritePosition(other->s.origin);
    gi.Multicast(other->s.origin, MULTICAST_PHS);

    G_Damage(&(GameDamage) {
      .target = other,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = dir,
      .point = other->s.origin,
      .normal = Vec3_Zero(),
      .damage = damage,
      .knockback = 0,
      .flags = DMG_ENERGY,
      .mod = MOD_QUAKE2_BFG_EFFECT
    });
  });

  G_FreeEntity(ent);
}

/**
 * @brief Touch callback for the Quake II BFG projectile. The ball deals its core damage and a small
 * radius blast, then lingers for one Quake II frame before the delayed line-of-sight blast.
 */
static void G_Quake2BfgProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace) {

  if (other == ent->owner) {
    return;
  }

  if (other->solid < SOLID_DEAD) {
    return;
  }

  if (trace == NULL) {
    return;
  }

  if (G_IsSky(trace)) {
    G_FreeEntity(ent);
    return;
  }

  G_Damage(&(GameDamage) {
    .target = other,
    .inflictor = ent,
    .attacker = ent->owner,
    .dir = ent->velocity,
    .point = ent->s.origin,
    .normal = trace->plane.normal,
    .damage = QUAKE2_BFG_DAMAGE,
    .knockback = 0,
    .flags = DMG_ENERGY,
    .mod = MOD_QUAKE2_BFG_BLAST
  });

  G_RadiusDamage(ent, ent->owner, other, QUAKE2_BFG_DAMAGE, QUAKE2_BFG_DAMAGE, QUAKE2_BFG_BLAST_RADIUS,
                 MOD_QUAKE2_BFG_BLAST);

  // back away from the surface by a Quake II frame of flight, as bfg_touch does
  const Vec3 back = Vec3_Fmaf(ent->s.origin, -0.1f, ent->velocity);
  const CollisionTrace tr = gi.Trace(ent->s.origin, back, Box3_Zero(), ent, CONTENTS_MASK_SOLID);
  ent->s.origin = tr.end;

  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  gi.WriteByte(TE_QUAKE2_BFG_BIGEXPLOSION);
  gi.WritePosition(ent->s.origin);
  gi.Multicast(ent->s.origin, MULTICAST_PHS);

  ent->solid = SOLID_NOT;
  ent->moveType = MOVE_TYPE_NONE;
  ent->velocity = Vec3_Zero();
  ent->Touch = NULL;
  ent->s.sound = 0;
  ent->s.trail = TRAIL_NONE;
  ent->serverFlags |= SVF_NO_CLIENT;
  ent->Think = G_Quake2BfgProjectile_Explode;
  ent->nextThink = gameLevel.time + 100;

  gi.LinkEntity(ent);
}

/**
 * @brief Think callback for the Quake II BFG projectile. Every Quake II frame, it fires a laser at
 * each player within range. The laser passes through players, damaging each, and ends at the first
 * thing that is not a player.
 */
static void G_Quake2BfgProjectile_Think(GameEntity *ent) {

  if (gameLevel.time >= ent->timestamp) {
    G_FreeEntity(ent);
    return;
  }

  G_ForEachEntity(other, {

    if (other == ent || other == ent->owner || !other->client || !other->takeDamage) {
      continue;
    }

    const Vec3 center = Box3_Center(other->absBounds);
    if (Vec3_Distance(center, ent->s.origin) > QUAKE2_BFG_LASER_RADIUS) {
      continue;
    }

    const Vec3 dir = Vec3_Normalize(Vec3_Subtract(center, ent->s.origin));
    const Vec3 end = Vec3_Fmaf(ent->s.origin, 2048.f, dir);

    Vec3 start = ent->s.origin;
    GameEntity *ignore = ent;
    CollisionTrace tr;

    for (int32_t pierced = 0; pierced <= MAX_CLIENTS; pierced++) {
      tr = gi.Trace(start, end, Box3_Zero(), ignore, CONTENTS_MASK_CLIP_PROJECTILE);
      GameEntity *hit = tr.ent;
      if (!hit) {
        break;
      }

      if (hit->takeDamage && hit != ent->owner) {
        G_Damage(&(GameDamage) {
          .target = hit,
          .inflictor = ent,
          .attacker = ent->owner,
          .dir = dir,
          .point = tr.end,
          .normal = Vec3_Zero(),
          .damage = QUAKE2_BFG_LASER_DAMAGE,
          .knockback = 1,
          .flags = DMG_ENERGY,
          .mod = MOD_QUAKE2_BFG_LASER
        });
      }

      if (!hit->client || tr.fraction == 1.f) {
        break;
      }

      ignore = hit;
      start = tr.end;
    }

    gi.WriteByte(SV_CMD_TEMP_ENTITY);
    gi.WriteByte(TE_QUAKE2_BFG_LASER);
    gi.WriteShort(ent->s.number);
    gi.WritePosition(tr.end);
    gi.Multicast(ent->s.origin, MULTICAST_PHS);
  });

  ent->nextThink = gameLevel.time + 100;
}

/**
 * @brief Fires a Quake II BFG9000 ball, which lasers nearby players in flight, and on impact deals
 * a direct and radius blast followed by a delayed line-of-sight blast.
 */
void G_Quake2BfgProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir) {

  GameEntity *projectile = G_AllocEntity(__func__);
  projectile->owner = attacker;
  projectile->mod = MOD_QUAKE2_BFG_BLAST;

  projectile->s.origin = start;
  projectile->bounds = Box3_Zero();
  projectile->velocity = Vec3_Scale(dir, QUAKE2_BFG_SPEED);

  projectile->solid = SOLID_PROJECTILE;
  projectile->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  projectile->damage = QUAKE2_BFG_DAMAGE;
  projectile->damageRadius = QUAKE2_BFG_RADIUS;
  projectile->moveType = MOVE_TYPE_FLY;
  projectile->nextThink = gameLevel.time + 100;
  projectile->timestamp = gameLevel.time + 8000 * 1000 / QUAKE2_BFG_SPEED;
  projectile->Think = G_Quake2BfgProjectile_Think;
  projectile->Touch = G_Quake2BfgProjectile_Touch;
  projectile->s.client = G_ProjectileClient(emitter);
  projectile->s.trail = TRAIL_BFG;

  if (G_ImmediateImpact(emitter, projectile)) {
    return;
  }

  gi.LinkEntity(projectile);
}

/**
 * @brief Broadcasts a muzzle flash event for the entity's current weapon.
 */
static void G_ClientMuzzleFlash(GameEntity *ent, GameMuzzleFlash flash) {

  gi.WriteByte(SV_CMD_MUZZLE_FLASH);
  gi.WriteShort(ent->s.number);
  gi.WriteByte(flash);

  gi.Multicast(ent->s.origin, MULTICAST_PHS);

  G_Ai_Hear(ent, AI_HEAR_WEAPON_DISTANCE);
}

/**
 * @brief Broadcasts a muzzle flash for a shooter the server does not transmit, such as a
 * `ballistics_*` entity. The origin and direction accompany the flash, as there is no entity for
 * the client to infer them from.
 * @param client The client whose colors the flash takes, being the operator of a `turret_*`
 * entity, or `MAX_CLIENTS` for anything firing on its own account.
 */
void G_WorldMuzzleFlash(const Vec3 org, const Vec3 dir, GameMuzzleFlash flash, uint8_t client) {

  gi.WriteByte(SV_CMD_MUZZLE_FLASH);
  gi.WriteShort(MUZZLE_FLASH_WORLD);
  gi.WriteByte(flash);
  gi.WritePosition(org);
  gi.WriteDir(dir);
  gi.WriteByte(client);

  gi.Multicast(org, MULTICAST_PHS);
}

/**
 * @brief Fires a blaster bolt from the client's weapon.
 */
void G_FireBlaster(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_BlasterProjectile(cl->entity, cl->entity, org, forward, g_balanceBlasterSpeed->integer,
      g_balanceBlasterDamage->integer, g_balanceBlasterKnockback->integer, MOD_BLASTER);

    G_ClientMuzzleFlash(cl->entity, MZ_BLASTER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceBlasterRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a spread of pellets from the shotgun.
 */
void G_FireShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceShotgunDamage->integer,
      g_balanceShotgunKnockback->integer, g_balanceShotgunSpreadX->integer,
      g_balanceShotgunSpreadY->integer, g_balanceShotgunPellets->integer, MOD_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a wider, denser spread of pellets from the super shotgun.
 */
void G_FireSuperShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceSuperShotgunDamage->integer,
      g_balanceSuperShotgunKnockback->integer, g_balanceSuperShotgunSpreadX->integer,
      g_balanceSuperShotgunSpreadY->integer, g_balanceSuperShotgunPellets->integer, MOD_SUPER_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_SUPER_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceSuperShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a single machinegun bullet with random spread.
 */
void G_FireMachinegun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_BulletProjectile(cl->entity, cl->entity, org, forward, g_balanceMachinegunDamage->integer,
      g_balanceMachinegunKnockback->integer, g_balanceMachinegunSpreadX->integer,
      g_balanceMachinegunSpreadY->integer, MOD_MACHINEGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_MACHINEGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceMachinegunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Defensive no-op think callback for held grenades.
 */
static void G_HeldGrenadeThink(GameEntity *ent) {
  (void) ent;
}

/**
 * @brief Spawns a grenade entity attached to the client that ticks until thrown or released.
 */
static void G_PullGrenadePin(GameClient *cl) {
  if (cl->heldGrenade) {
    G_FreeEntity(cl->heldGrenade);
    cl->heldGrenade = NULL;
  }

  GameEntity *nade = G_AllocEntity(__func__);
  cl->heldGrenade = nade;
  nade->owner = cl->entity;
  nade->mod = cl->weapon->def.tag == WEAPON_QUAKE2_HAND_GRENADE ? MOD_QUAKE2_HANDGRENADE : MOD_HANDGRENADE;
  nade->s.origin = cl->entity->s.origin;
  nade->solid = SOLID_NOT;
  nade->serverFlags |= SVF_NO_CLIENT;
  nade->moveType = MOVE_TYPE_NONE;
  nade->clipMask = CONTENTS_MASK_CLIP_PROJECTILE;
  nade->takeDamage = true;
  nade->nextThink = 0;
  nade->Think = G_HeldGrenadeThink;
  nade->Touch = G_GrenadeProjectile_Touch;
  nade->touchTime = gameLevel.time;
  nade->s.trail = nade->mod == MOD_QUAKE2_HANDGRENADE ? TRAIL_QUAKE_GRENADE : TRAIL_GRENADE;
  nade->s.model1 = nade->mod == MOD_QUAKE2_HANDGRENADE ? gameMedia.models.quake2Grenade : gameMedia.models.grenade;
  nade->s.sound = gameMedia.sounds.grenadeTick;
  gi.LinkEntity(nade);
}

/**
 * @brief Checks button status and hold time to determine if we're still holding
 * a primed grenade
 */
static bool G_CheckGrenadeHold(GameClient *cl, uint32_t buttons) {
  bool currentHold = buttons & BUTTON_ATTACK;

  // just pulled the pin
  if (!cl->grenadeHoldTime && currentHold) {
    G_PullGrenadePin(cl);
    cl->grenadeHoldTime = gameLevel.time;
    cl->grenadeHoldFrame = gameLevel.frameNum;
    return true;
  }
  // already pulled the pin and holding it
  else if (cl->grenadeHoldTime && currentHold) {
    return true;
  }

  return false;
}

/**
 * @brief Handles hand grenade pin-pulling, priming, and throwing logic.
 */
static void G_FireHandGrenade_(GameClient *cl, bool quake2) {

  uint32_t buttons = (cl->latchedButtons | cl->buttons);

  // didn't touch fire button or holding a grenade
  if (!(buttons & BUTTON_ATTACK) && !cl->grenadeHoldTime) {
    return;
  }

  const uint32_t nadeTime = 3 * 1000; // 3 seconds before boom
  float throwSpeed = 500.0; // minimum

  // use small epsilon for low server frame rates
  if (cl->weaponFireTime > gameLevel.time + 1) {
    return;
  }

  int16_t ammo;
  if (cl->ammoIndex) {
    ammo = cl->inventory[cl->ammoIndex];
  } else {
    ammo = 0;
  }

  // override quantity needed from GameItem since grenades are both ammo and weapon
  const uint16_t ammoNeeded = 1;

  // if the client does not have enough ammo, change weapons
  if (cl->ammoIndex && ammo < ammoNeeded) {

    if (gameLevel.time >= cl->painTime) { // play a click sound
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.weaponNoAmmo,
        .entity = cl->entity,
      }, MULTICAST_PHS);
      
      cl->painTime = gameLevel.time + 1000;
    }

    G_UseBestWeapon(cl);
    return;
  }

  // are we holding a primed grenade?
  bool holding = G_CheckGrenadeHold(cl, buttons);

  // how long have we been holding it?
  uint32_t holdTime = gameLevel.time - cl->grenadeHoldTime;

  // continue holding if time allows
  if (holding && (int32_t)(nadeTime - holdTime) > 0) {

    // play the timer sound if we're holding once every second
    if ((gameLevel.frameNum - cl->grenadeHoldFrame) % QUETOO_TICK_RATE == 0) {
      G_MulticastSound(&(const GamePlaySound) {
        .index = gameMedia.sounds.grenadeClang,
        .entity = cl->entity,
      }, MULTICAST_PHS);
    }
    return;
  }

  // to tell if it went off in player's hand or not
  if (!holding) {
    cl->grenadeHoldTime = 0;
  }

  // figure out how fast/far to throw
  if (quake2) {
    throwSpeed = 400.f + 400.f * holdTime / nadeTime;
    throwSpeed = Clampf(throwSpeed, 400, 800);
  } else {
    throwSpeed *= (float) holdTime / 1000;
    throwSpeed = Clampf(throwSpeed, 500, 1200);
  }
  const int32_t fuse = Clampf((int32_t) nadeTime - (int32_t) holdTime, 1, (int32_t) nadeTime);

  Vec3 forward, right, up, org;

  G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);
  G_HandGrenadeProjectile(
      cl->entity,             // player
      cl->heldGrenade,       // the grenade
      org,                    // starting point
      forward,                // direction
      (uint32_t) throwSpeed, // how fast does it fly
      quake2 ? g_balanceQuake2HandgrenadeDamage->integer : 120, // damage dealt
      quake2 ? g_balanceQuake2HandgrenadeKnockback->integer : 120, // knockback
      quake2 ? g_balanceQuake2HandgrenadeRadius->value : 240.f, // blast radius
      fuse                    // time before explode (next think)
  );

  // play the sound if we throw it
  G_MulticastSound(&(const GamePlaySound) {
    .index = gameMedia.sounds.grenadeThrow,
    .entity = cl->entity,
  }, MULTICAST_PHS);

  // push the next fire time out by the interval (2 secs)
  G_WeaponFired(cl, SECONDS_TO_MILLIS(quake2 ? g_balanceQuake2HandgrenadeRefire->value : g_balanceHandgrenadeRefire->value), ammoNeeded);

  cl->grenadeHoldTime = 0;
  cl->grenadeHoldFrame = 0;
  cl->heldGrenade = NULL;
}

void G_FireHandGrenade(GameClient *cl) {
  G_FireHandGrenade_(cl, false);
}

void G_FireQuake2HandGrenade(GameClient *cl) {
  G_FireHandGrenade_(cl, true);
}

/**
 * @brief Fires a bouncing grenade from the grenade launcher.
 */
void G_FireGrenadeLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_GrenadeProjectile(cl->entity, cl->entity, org, forward, g_balanceGrenadeLauncherSpeed->integer,
      g_balanceGrenadeLauncherDamage->integer, g_balanceGrenadeLauncherKnockback->integer,
      g_balanceGrenadeLauncherRadius->value, SECONDS_TO_MILLIS(g_balanceGrenadeLauncherTimer->value), MOD_GRENADE);

    G_ClientMuzzleFlash(cl->entity, MZ_GRENADE_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceGrenadeLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a rocket from the rocket launcher.
 */
void G_FireRocketLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_RocketProjectile(cl->entity, cl->entity, org, forward, g_balanceRocketLauncherSpeed->integer,
      g_balanceRocketLauncherDamage->integer, g_balanceRocketLauncherKnockback->integer,
      g_balanceRocketLauncherRadius->value, MOD_ROCKET);

    G_ClientMuzzleFlash(cl->entity, MZ_ROCKET_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceRocketLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a hyperblaster bolt.
 */
void G_FireHyperblaster(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_HyperblasterProjectile(cl->entity, cl->entity, org, forward, g_balanceHyperblasterSpeed->integer,
      g_balanceHyperblasterDamage->integer, g_balanceHyperblasterKnockback->value);

    G_ClientMuzzleFlash(cl->entity, MZ_HYPERBLASTER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceHyperblasterRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a continuous lightning beam, dealing damage along its path.
 */
void G_FireLightning(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    GameEntity *projectile = NULL;

    while ((projectile = G_Find(projectile, EOFS(classname), "G_LightningProjectile"))) {
      if (projectile->owner == cl->entity) {
        break;
      }
    }

    if (projectile == NULL) {
      G_ClientMuzzleFlash(cl->entity, MZ_LIGHTNING);
    }

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    G_LightningProjectile(cl->entity, org, forward, g_balanceLightningDamage->integer,
      g_balanceLightningKnockback->integer, MOD_LIGHTNING, MOD_LIGHTNING_DISCHARGE);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceLightningRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a railgun slug that instantly hits the first target along its path.
 */
void G_FireRailgun(GameClient *cl) {
  cl->weaponSound = gameMedia.sounds.railgunHum;
  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

    const int16_t damage = ((gameLevel.gameplay & ~GAMEPLAY_TEAMS) == GAMEPLAY_INSTAGIB) ? 999 : g_balanceRailgunDamage->integer;

    G_RailgunProjectile(cl->entity, cl->entity, org, forward, damage, g_balanceRailgunKnockback->integer, MOD_RAILGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_RAILGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceRailgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a wider, Quake-style super shotgun spread.
 */
/**
 * @brief Fires a spread of pellets from the Quake Shotgun.
 */
void G_FireQuakeShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceQuakeShotgunDamage->integer,
      g_balanceQuakeShotgunKnockback->integer, g_balanceQuakeShotgunSpreadX->integer,
      g_balanceQuakeShotgunSpreadY->integer, g_balanceQuakeShotgunPellets->integer,
      MOD_QUAKE_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a wider spread of shells from the Quake Super Shotgun.
 */
void G_FireQuakeSuperShotgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceQuakeSuperShotgunDamage->integer,
      g_balanceQuakeSuperShotgunKnockback->integer, g_balanceQuakeSuperShotgunSpreadX->integer,
      g_balanceQuakeSuperShotgunSpreadY->integer, g_balanceQuakeSuperShotgunPellets->integer,
      MOD_QUAKE_SUPER_SHOTGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_SUPER_SHOTGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeSuperShotgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a single nail from the Quake nailgun.
 */
void G_FireQuakeNailgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    const float barrelOffset = (cl->quakeNailgunBarrel & 1) ? 2.0f : -2.0f;
    org = Vec3_Fmaf(org, barrelOffset, right);
    cl->quakeNailgunBarrel++;

    G_NailProjectile(cl->entity, cl->entity, org, forward, g_balanceQuakeNailgunSpeed->integer,
      g_balanceQuakeNailgunDamage->integer, g_balanceQuakeNailgunKnockback->integer, MOD_QUAKE_NAILGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_NAILGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeNailgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires two nails per shot from the Quake super nailgun, offset from parallel barrels.
 */
void G_FireQuakeSuperNailgun(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    // Cycle through 4 barrels: up, right, down, left.
    switch (cl->quakeNailgunBarrel % 4) {
      case 0: org = Vec3_Fmaf(org,  2.0f, up);    break;
      case 1: org = Vec3_Fmaf(org,  2.0f, right); break;
      case 2: org = Vec3_Fmaf(org, -2.0f, up);    break;
      case 3: org = Vec3_Fmaf(org, -2.0f, right); break;
    }
    cl->quakeNailgunBarrel++;

    G_NailProjectile(cl->entity, cl->entity, org, forward,
      g_balanceQuakeSuperNailgunSpeed->integer, g_balanceQuakeSuperNailgunDamage->integer,
      g_balanceQuakeSuperNailgunKnockback->integer, MOD_QUAKE_SUPER_NAILGUN);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_SUPER_NAILGUN);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeSuperNailgunRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a bouncing grenade from the Quake grenade launcher.
 */
void G_FireQuakeGrenadeLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_QuakeGrenadeProjectile(cl->entity, cl->entity, org, forward, g_balanceQuakeGrenadeLauncherSpeed->integer,
      g_balanceQuakeGrenadeLauncherDamage->integer, g_balanceQuakeGrenadeLauncherKnockback->integer,
      g_balanceQuakeGrenadeLauncherRadius->value, SECONDS_TO_MILLIS(g_balanceQuakeGrenadeLauncherTimer->value),
      MOD_QUAKE_GRENADE);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_GRENADE_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeGrenadeLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a rocket from the Quake rocket launcher.
 */
void G_FireQuakeRocketLauncher(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    G_RocketProjectile(cl->entity, cl->entity, org, forward,
                       g_balanceQuakeRocketLauncherSpeed->integer,
                       g_balanceQuakeRocketLauncherDamage->integer,
                       g_balanceQuakeRocketLauncherKnockback->integer,
                       g_balanceQuakeRocketLauncherRadius->value,
                       MOD_QUAKE_ROCKET);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE_ROCKET_LAUNCHER);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeRocketLauncherRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires a continuous lightning beam from the Quake thunderbolt.
 */
void G_FireQuakeThunderbolt(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    Vec3 forward, right, up, org;

    GameEntity *projectile = NULL;

    while ((projectile = G_Find(projectile, EOFS(classname), "G_LightningProjectile"))) {
      if (projectile->owner == cl->entity) {
        break;
      }
    }

    if (projectile == NULL) {
      G_ClientMuzzleFlash(cl->entity, MZ_LIGHTNING);
    }

    G_ClientProjectile(cl, &forward, &right, &up, &org, 0.0);

    const int32_t damage = (gameLevel.gameplay & ~GAMEPLAY_TEAMS) == GAMEPLAY_INSTAGIB
      ? 999 : g_balanceQuakeThunderboltDamage->integer;
    G_LightningProjectile(cl->entity, org, forward, damage,
      g_balanceQuakeThunderboltKnockback->integer, MOD_QUAKE_THUNDERBOLT, MOD_QUAKE_THUNDERBOLT_DISCHARGE);

    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuakeThunderboltRefire->value), cl->weapon->def.quantity);
  }
}

/**
 * @brief Fires the base Quake II blaster.
 */
void G_FireQuake2Blaster(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_BlasterProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2BlasterSpeed->integer,
      g_balanceQuake2BlasterDamage->integer, g_balanceQuake2BlasterKnockback->integer, MOD_QUAKE2_BLASTER);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_BLASTER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2BlasterRefire->value), 0);
  }
}

void G_FireQuake2Shotgun(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_ShotgunProjectiles(cl->entity, cl->entity, org, forward, g_balanceQuake2ShotgunDamage->integer,
      g_balanceQuake2ShotgunKnockback->integer, g_balanceQuake2ShotgunSpreadX->integer,
      g_balanceQuake2ShotgunSpreadY->integer, g_balanceQuake2ShotgunPellets->integer, MOD_QUAKE2_SHOTGUN);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_SHOTGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2ShotgunRefire->value), 1);
  }
}

void G_FireQuake2SuperShotgun(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    const Vec3 angles = Vec3_Euler(forward);
    for (int32_t side = -1; side <= 1; side += 2) {
      Vec3 aim;
      Vec3_Vectors(Vec3_Add(angles, MakeVec3(0, side * 5, 0)), &aim, NULL, NULL);
      G_ShotgunProjectiles(cl->entity, cl->entity, org, aim, g_balanceQuake2SuperShotgunDamage->integer,
        g_balanceQuake2SuperShotgunKnockback->integer, g_balanceQuake2SuperShotgunSpreadX->integer,
        g_balanceQuake2SuperShotgunSpreadY->integer, g_balanceQuake2SuperShotgunPellets->integer,
        MOD_QUAKE2_SUPER_SHOTGUN);
    }
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_SUPER_SHOTGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2SuperShotgunRefire->value), 2);
  }
}

void G_FireQuake2Machinegun(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_BulletProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2MachinegunDamage->integer,
      g_balanceQuake2MachinegunKnockback->integer, g_balanceQuake2MachinegunSpreadX->integer,
      g_balanceQuake2MachinegunSpreadY->integer, MOD_QUAKE2_MACHINEGUN);
    cl->kickAngles.x += RandomRangef(-0.7f, 0.7f);
    cl->kickAngles.z += RandomRangef(-0.7f, 0.7f);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_MACHINEGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2MachinegunRefire->value), 1);
  }
}

void G_FireQuake2Chaingun(GameClient *cl) {
  const bool attack = (cl->buttons | cl->latchedButtons) & BUTTON_ATTACK;
  if (!cl->quake2AttackFrame) {
    if (!G_FireWeapon(cl)) {
      return;
    }
    cl->quake2AttackFrame = 5;
    cl->quake2AttackTime = gameLevel.time;

    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.quake2ChaingunSpinUp,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
  if (cl->quake2AttackFrame < 22) {
    cl->weaponSound = gameMedia.sounds.quake2ChaingunHum;
  }
  if (gameLevel.time < cl->quake2AttackTime || gameLevel.time < cl->weaponFireTime) {
    return;
  }
  cl->quake2AttackTime = gameLevel.time + 100;
  cl->latchedButtons &= ~BUTTON_ATTACK;
  if (cl->quake2AttackFrame == 14 && !attack) {
    cl->quake2AttackFrame = 0;
    cl->weaponFireTime = gameLevel.time + 100;
    return;
  }
  if (cl->quake2AttackFrame >= 22) {
    if (++cl->quake2AttackFrame >= 32) {
      cl->quake2AttackFrame = 0;
    }
    return;
  }
  if (cl->quake2AttackFrame == 21 && attack && cl->inventory[cl->ammoIndex]) {
    cl->quake2AttackFrame = 15;
  } else if (++cl->quake2AttackFrame == 22) {
    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.quake2ChaingunSpinDown,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
  const int32_t requested = cl->quake2AttackFrame <= 9 ? 1
    : cl->quake2AttackFrame <= 14 ? (attack ? 2 : 1) : 3;
  const int32_t shots = Mini(requested, cl->inventory[cl->ammoIndex]);
  if (!shots) {
    cl->quake2AttackFrame = 22;
    G_UseBestWeapon(cl);
    return;
  }
  Vec3 forward, right, up, org;
  G_ClientProjectile(cl, &forward, &right, &up, &org, 1.f);
  for (int32_t i = 0; i < shots; i++) {
    const Vec3 muzzle = Vec3_Fmaf(Vec3_Fmaf(org, RandomRangef(-4, 4), right),
                                 RandomRangef(-4, 4), up);
    G_BulletProjectile(cl->entity, cl->entity, muzzle, forward, g_balanceQuake2ChaingunDamage->integer,
      g_balanceQuake2ChaingunKnockback->integer, g_balanceQuake2ChaingunSpreadX->integer,
      g_balanceQuake2ChaingunSpreadY->integer, MOD_QUAKE2_CHAINGUN);
  }
  cl->kickAngles.x += RandomRangef(-0.7f, 0.7f);
  cl->kickAngles.z += RandomRangef(-0.7f, 0.7f);
  G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_CHAINGUN1 + shots - 1);
  G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2ChaingunRefire->value), shots);
  cl->quake2AttackTime = cl->weaponFireTime;
}

void G_FireQuake2GrenadeLauncher(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_GrenadeProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2GrenadeLauncherSpeed->integer,
      g_balanceQuake2GrenadeLauncherDamage->integer, g_balanceQuake2GrenadeLauncherKnockback->integer,
      g_balanceQuake2GrenadeLauncherRadius->value, SECONDS_TO_MILLIS(g_balanceQuake2GrenadeLauncherTimer->value),
      MOD_QUAKE2_GRENADE);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_GRENADE_LAUNCHER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2GrenadeLauncherRefire->value), 1);
  }
}

void G_FireQuake2RocketLauncher(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_RocketProjectile(cl->entity, cl->entity, org, forward,
                       g_balanceQuake2RocketLauncherSpeed->integer,
                       g_balanceQuake2RocketLauncherDamage->integer,
                       g_balanceQuake2RocketLauncherKnockback->integer,
                       g_balanceQuake2RocketLauncherRadius->value,
                       MOD_QUAKE2_ROCKET);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_ROCKET_LAUNCHER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2RocketLauncherRefire->value), 1);
  }
}

void G_FireQuake2Hyperblaster(GameClient *cl) {
  const bool attack = (cl->buttons | cl->latchedButtons) & BUTTON_ATTACK;
  if (attack && cl->inventory[cl->ammoIndex]) {
    cl->quake2AttackFrame = 1;
    cl->weaponSound = gameMedia.sounds.quake2HyperblasterHum;
  } else if (cl->quake2AttackFrame) {
    cl->quake2AttackFrame = 0;
    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.quake2HyperblasterSpinDown,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_BlasterProjectile(cl->entity, cl->entity, org, forward, g_balanceQuake2HyperblasterSpeed->integer,
      g_balanceQuake2HyperblasterDamage->integer, g_balanceQuake2HyperblasterKnockback->integer,
      MOD_QUAKE2_HYPERBLASTER);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_HYPERBLASTER);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2HyperblasterRefire->value), 1);
  }
}

/**
 * @brief Fires the Quake II railgun, which hums while it is held, as G_SetClientSound does in Quake II.
 */
void G_FireQuake2Railgun(GameClient *cl) {
  cl->weaponSound = gameMedia.sounds.railgunHum;
  if (G_FireWeapon(cl)) {
    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    const int32_t damage = (gameLevel.gameplay & ~GAMEPLAY_TEAMS) == GAMEPLAY_INSTAGIB ? 999 : g_balanceQuake2RailgunDamage->integer;
    G_RailgunProjectile(cl->entity, cl->entity, org, forward, damage, g_balanceQuake2RailgunKnockback->integer, MOD_QUAKE2_RAILGUN);
    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_RAILGUN);
    G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceQuake2RailgunRefire->value), 1);
  }
}

/**
 * @brief Think callback that detonates an in-flight BFG ball on expiry or target impact.
 */
static void G_FireBfg_(GameEntity *ent) {

  GameClient *cl = ent->owner->client;

  if (ent->owner->dead == false) {
    if (cl->weapon == &gameItems[WEAPON_BFG10K]) {
      Vec3 forward, right, up, org;

      G_ClientProjectile(cl, &forward, &right, &up, &org, 1.0);

      G_BfgProjectile(ent->owner, ent->owner, org, forward, g_balanceBfgSpeed->integer,
        g_balanceBfgDamage->integer, g_balanceBfgKnockback->integer,
        g_balanceBfgRadius->value);

      G_ClientMuzzleFlash(ent->owner, MZ_BFG10K);

      G_WeaponFired(cl, SECONDS_TO_MILLIS(g_balanceBfgRefire->value), cl->weapon->def.quantity);
    }
  }

  ent->Think = G_FreeEntity;
  ent->nextThink = gameLevel.time + 1;
}

/**
 * @brief Launches the Quake II BFG ball at the end of its windup. As in Quake II, firing is
 * abandoned if the weapon was put away, its owner died, or its cells dropped during the windup.
 */
static void G_FireQuake2BFG_(GameEntity *ent) {

  GameClient *cl = ent->owner->client;

  if (ent->owner->inUse && cl && !ent->owner->dead && cl->weapon == &gameItems[WEAPON_QUAKE2_BFG] &&
      !cl->nextWeapon && cl->weaponChangeTime <= gameLevel.time &&
      cl->inventory[AMMO_QUAKE2_CELLS] >= cl->weapon->def.quantity) {

    Vec3 forward, org;
    G_ClientProjectile(cl, &forward, NULL, NULL, &org, 1.f);
    G_Quake2BfgProjectile(cl->entity, cl->entity, org, forward);

    G_ClientMuzzleFlash(cl->entity, MZ_QUAKE2_BFG);

    G_WeaponFired(cl, 1600, cl->weapon->def.quantity);
  }

  G_FreeEntity(ent);
}

/**
 * @brief Fires the Quake II BFG9000. The BFG10K's prime sound begins a 0.8 second windup, after which
 * the ball launches with the muzzle flash. A shot takes 2.4 seconds in all.
 */
void G_FireQuake2BFG(GameClient *cl) {
  if (G_FireWeapon(cl)) {
    cl->weaponFireTime = gameLevel.time + 2400;

    GameEntity *timer = G_AllocEntity(__func__);
    timer->owner = cl->entity;
    timer->serverFlags = SVF_NO_CLIENT;
    timer->Think = G_FireQuake2BFG_;
    timer->nextThink = gameLevel.time + 800;

    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.bfgPrime,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
}

/**
 * @brief Fires a BFG energy ball that damages everything along its flight path.
 */
void G_FireBfg(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    cl->weaponFireTime = gameLevel.time + SECONDS_TO_MILLIS(g_balanceBfgRefire->value + g_balanceBfgPrefire->value);

    GameEntity *timer = G_AllocEntity(__func__);
    timer->owner = cl->entity;
    timer->serverFlags = SVF_NO_CLIENT;

    timer->Think = G_FireBfg_;
    timer->nextThink = gameLevel.time + SECONDS_TO_MILLIS(g_balanceBfgPrefire->value) - QUETOO_TICK_MILLIS;

    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.bfgPrime,
      .entity = cl->entity,
    }, MULTICAST_PHS);
  }
}

#define BALLISTICS_START_ON 0x1
#define BALLISTICS_TOGGLE   0x2

#define BALLISTICS_CLASSNAME "ballistics_"
#define TURRET_CLASSNAME     "turret_"

typedef struct GameBallisticsType GameBallisticsType;

/**
 * @brief One projectile a `ballistics_*` or `turret_*` entity may fire.
 */
struct GameBallisticsType {

  /**
   * @brief The classname suffix that selects this projectile.
   */
  const char *name;

  void (*Fire)(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod);

  GameMuzzleFlash flash;
  uint32_t ballisticsMod;
  uint32_t turretMod;

  /**
   * @brief The shortest interval in millis this projectile may be fired at, below which it would
   * exhaust the entity pool or drown itself in sound.
   */
  uint32_t minWait;

  /**
   * @brief The interval an entity fires at when it does not ask for one, taken from the weapon's
   * own refire so that a turret behaves exactly like the weapon it mounts. Mappers tune from
   * there, down to `minWait`.
   */
  Cvar **refire;

  /**
   * @brief The same, in millis, for the two projectiles that have no weapon to inherit from.
   */
  uint32_t defaultWait;

  /**
   * @brief The weapon's wind-up, if it has one, inserted between being used and firing so that
   * the entity primes exactly as the weapon does. Only the BFG has one.
   */
  Cvar **prefire;

  /**
   * @brief How far in units the projectile leaves the entity, which must clear its own bounds or
   * `G_ImmediateWall` plants it back on the entity, embedded in whatever it was fired past. Eight
   * when unset, which suits everything but the BFG's 48 unit ball.
   */
  uint32_t muzzle;

  /**
   * @brief Milliseconds between muzzle flashes, throttling types that fire faster than their
   * flash and its sample can be tolerated at. Zero flashes on every shot.
   */
  uint32_t flashInterval;

  /**
   * @brief True for a beam that persists between thinks rather than a discrete shot. Sustained
   * types hold their beam for as long as they are on, and "wait" is the damage interval.
   */
  bool sustained;

  Cvar **damage;
  Cvar **knockback;
  Cvar **speed;
  Cvar **radius;
  Cvar **spreadX;
  Cvar **spreadY;
  Cvar **pellets;

  int32_t defaultDamage;
  int32_t defaultSpeed;
};

/**
 * @brief Fires a blaster bolt.
 */
static void G_Ballistics_Blaster(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_BlasterProjectile(ent, attacker, start, dir, ent->speed, ent->damage, ent->knockback, mod);
}

/**
 * @brief Fires a burst of pellets.
 */
static void G_Ballistics_Shotgun(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_ShotgunProjectiles(ent, attacker, start, dir, ent->damage, ent->knockback,
    (*type->spreadX)->integer, (*type->spreadY)->integer, (*type->pellets)->integer, mod);
}

/**
 * @brief Fires a single bullet.
 */
static void G_Ballistics_Machinegun(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_BulletProjectile(ent, attacker, start, dir, ent->damage, ent->knockback,
    (*type->spreadX)->integer, (*type->spreadY)->integer, mod);
}

/**
 * @brief Fires a spike.
 */
static void G_Ballistics_Nail(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_NailProjectile(ent, attacker, start, dir, ent->speed, ent->damage, ent->knockback, mod);
}

/**
 * @brief Fires a rocket.
 */
static void G_Ballistics_Rocket(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_RocketProjectile(ent, attacker, start, dir, ent->speed, ent->damage, ent->knockback, ent->damageRadius, mod);
}

/**
 * @brief Fires a grenade.
 */
static void G_Ballistics_Grenade(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_GrenadeProjectile(ent, attacker, start, dir, ent->speed, ent->damage, ent->knockback,
    ent->damageRadius, SECONDS_TO_MILLIS(g_balanceGrenadeLauncherTimer->value), mod);
}

/**
 * @brief Fires a Quake grenade.
 */
static void G_Ballistics_QuakeGrenade(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_QuakeGrenadeProjectile(ent, attacker, start, dir, ent->speed, ent->damage, ent->knockback,
    ent->damageRadius, SECONDS_TO_MILLIS(g_balanceQuakeGrenadeLauncherTimer->value), mod);
}

/**
 * @brief Fires a hyperblaster bolt.
 */
static void G_Ballistics_Hyperblaster(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_HyperblasterProjectile(ent, attacker, start, dir, ent->speed, ent->damage, ent->knockback);
}

/**
 * @brief Fires a BFG orb.
 */
static void G_Ballistics_Bfg(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_BfgProjectile(ent, attacker, start, dir, ent->speed, ent->damage, ent->knockback, ent->damageRadius);
}

/**
 * @brief Fires a railgun slug.
 */
static void G_Ballistics_Rail(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_RailgunProjectile(ent, attacker, start, dir, ent->damage, ent->knockback, mod);
}

/**
 * @brief Creates or refreshes a laser beam.
 */
static void G_Ballistics_Laser(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_BeamProjectile(ent, attacker, start, dir, ent->damage, ent->knockback, mod, TRAIL_LASER,
    gameMedia.sounds.laserFly);
}

/**
 * @brief Creates or refreshes a lightning beam.
 */
static void G_Ballistics_Lightning(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {
  G_BeamProjectile(ent, attacker, start, dir, ent->damage, ent->knockback, mod, TRAIL_LIGHTNING,
    gameMedia.sounds.lightningFly);
}

/**
 * @brief Scatters giblets.
 */
static void G_Ballistics_Giblets(const GameBallisticsType *type, GameEntity *ent, GameEntity *attacker, const Vec3 start, const Vec3 dir, uint32_t mod) {

  const CollisionTrace tr = gi.Trace(ent->s.origin, start, Box3_Zero(), ent, CONTENTS_MASK_SOLID);

  G_Giblets(&(const GameGiblets) {
    .origin = tr.fraction < 1.f ? ent->s.origin : start,
    .velocity = Vec3_Scale(dir, ent->speed),
    .count = RandomRangei(2, 5),
    .head = true,
    .damage = ent->damage,
    .knockback = ent->knockback,
    .attacker = attacker,
    .mod = mod,
    .lifetime = 3000
  });
}

static const GameBallisticsType ballisticsTypes[] = {
  {
    .name = "blaster",
    .refire = &g_balanceBlasterRefire,
    .minWait = 200,
    .Fire = G_Ballistics_Blaster,
    .flash = MZ_BLASTER,
    .ballisticsMod = MOD_BALLISTICS_BLASTER,
    .turretMod = MOD_TURRET_BLASTER,
    .damage = &g_balanceBlasterDamage,
    .knockback = &g_balanceBlasterKnockback,
    .speed = &g_balanceBlasterSpeed,
  }, {
    .name = "shotgun",
    .refire = &g_balanceShotgunRefire,
    .minWait = 200,
    .Fire = G_Ballistics_Shotgun,
    .flash = MZ_SHOTGUN,
    .ballisticsMod = MOD_BALLISTICS_SHOTGUN,
    .turretMod = MOD_TURRET_SHOTGUN,
    .damage = &g_balanceShotgunDamage,
    .knockback = &g_balanceShotgunKnockback,
    .spreadX = &g_balanceShotgunSpreadX,
    .spreadY = &g_balanceShotgunSpreadY,
    .pellets = &g_balanceShotgunPellets,
  }, {
    .name = "supershotgun",
    .refire = &g_balanceSuperShotgunRefire,
    .minWait = 200,
    .Fire = G_Ballistics_Shotgun,
    .flash = MZ_SUPER_SHOTGUN,
    .ballisticsMod = MOD_BALLISTICS_SUPER_SHOTGUN,
    .turretMod = MOD_TURRET_SUPER_SHOTGUN,
    .damage = &g_balanceSuperShotgunDamage,
    .knockback = &g_balanceSuperShotgunKnockback,
    .spreadX = &g_balanceSuperShotgunSpreadX,
    .spreadY = &g_balanceSuperShotgunSpreadY,
    .pellets = &g_balanceSuperShotgunPellets,
  }, {
    .name = "machinegun",
    .refire = &g_balanceMachinegunRefire,
    .minWait = 20,
    .Fire = G_Ballistics_Machinegun,
    .flash = MZ_MACHINEGUN,
    .ballisticsMod = MOD_BALLISTICS_MACHINEGUN,
    .turretMod = MOD_TURRET_MACHINEGUN,
    .damage = &g_balanceMachinegunDamage,
    .knockback = &g_balanceMachinegunKnockback,
    .spreadX = &g_balanceMachinegunSpreadX,
    .spreadY = &g_balanceMachinegunSpreadY,
  }, {
    .name = "grenadelauncher",
    .refire = &g_balanceGrenadeLauncherRefire,
    .minWait = 400,
    .Fire = G_Ballistics_Grenade,
    .flash = MZ_GRENADE_LAUNCHER,
    .ballisticsMod = MOD_BALLISTICS_GRENADE,
    .turretMod = MOD_TURRET_GRENADE,
    .damage = &g_balanceGrenadeLauncherDamage,
    .knockback = &g_balanceGrenadeLauncherKnockback,
    .speed = &g_balanceGrenadeLauncherSpeed,
    .radius = &g_balanceGrenadeLauncherRadius,
  }, {
    .name = "rocketlauncher",
    .refire = &g_balanceRocketLauncherRefire,
    .minWait = 400,
    .Fire = G_Ballistics_Rocket,
    .flash = MZ_ROCKET_LAUNCHER,
    .ballisticsMod = MOD_BALLISTICS_ROCKET,
    .turretMod = MOD_TURRET_ROCKET,
    .damage = &g_balanceRocketLauncherDamage,
    .knockback = &g_balanceRocketLauncherKnockback,
    .speed = &g_balanceRocketLauncherSpeed,
    .radius = &g_balanceRocketLauncherRadius,
  }, {
    .name = "hyperblaster",
    .refire = &g_balanceHyperblasterRefire,
    .minWait = 40,
    .Fire = G_Ballistics_Hyperblaster,
    .flash = MZ_HYPERBLASTER,
    .ballisticsMod = MOD_BALLISTICS_HYPERBLASTER,
    .turretMod = MOD_TURRET_HYPERBLASTER,
    .damage = &g_balanceHyperblasterDamage,
    .knockback = &g_balanceHyperblasterKnockback,
    .speed = &g_balanceHyperblasterSpeed,
  }, {
    .name = "lightning",
    .flash = MZ_LIGHTNING,
    .refire = &g_balanceLightningRefire,
    .Fire = G_Ballistics_Lightning,
    .ballisticsMod = MOD_BALLISTICS_LIGHTNING,
    .turretMod = MOD_TURRET_LIGHTNING,
    .sustained = true,
    .damage = &g_balanceLightningDamage,
    .knockback = &g_balanceLightningKnockback,
  }, {
    .name = "railgun",
    .refire = &g_balanceRailgunRefire,
    .minWait = 400,
    .Fire = G_Ballistics_Rail,
    .flash = MZ_RAILGUN,
    .ballisticsMod = MOD_BALLISTICS_RAILGUN,
    .turretMod = MOD_TURRET_RAILGUN,
    .damage = &g_balanceRailgunDamage,
    .knockback = &g_balanceRailgunKnockback,
  }, {
    .name = "bfg",
    .refire = &g_balanceBfgRefire,
    .prefire = &g_balanceBfgPrefire,
    .muzzle = 48,
    .minWait = 1000,
    .Fire = G_Ballistics_Bfg,
    .flash = MZ_BFG10K,
    .ballisticsMod = MOD_BALLISTICS_BFG,
    .turretMod = MOD_TURRET_BFG,
    .damage = &g_balanceBfgDamage,
    .knockback = &g_balanceBfgKnockback,
    .speed = &g_balanceBfgSpeed,
    .radius = &g_balanceBfgRadius,
  }, {
    .name = "quake_shotgun",
    .refire = &g_balanceQuakeShotgunRefire,
    .minWait = 200,
    .Fire = G_Ballistics_Shotgun,
    .flash = MZ_QUAKE_SHOTGUN,
    .ballisticsMod = MOD_BALLISTICS_QUAKE_SHOTGUN,
    .turretMod = MOD_TURRET_QUAKE_SHOTGUN,
    .damage = &g_balanceQuakeShotgunDamage,
    .knockback = &g_balanceQuakeShotgunKnockback,
    .spreadX = &g_balanceQuakeShotgunSpreadX,
    .spreadY = &g_balanceQuakeShotgunSpreadY,
    .pellets = &g_balanceQuakeShotgunPellets,
  }, {
    .name = "quake_supershotgun",
    .refire = &g_balanceQuakeSuperShotgunRefire,
    .minWait = 200,
    .Fire = G_Ballistics_Shotgun,
    .flash = MZ_QUAKE_SUPER_SHOTGUN,
    .ballisticsMod = MOD_BALLISTICS_QUAKE_SUPER_SHOTGUN,
    .turretMod = MOD_TURRET_QUAKE_SUPER_SHOTGUN,
    .damage = &g_balanceQuakeSuperShotgunDamage,
    .knockback = &g_balanceQuakeSuperShotgunKnockback,
    .spreadX = &g_balanceQuakeSuperShotgunSpreadX,
    .spreadY = &g_balanceQuakeSuperShotgunSpreadY,
    .pellets = &g_balanceQuakeSuperShotgunPellets,
  }, {
    .name = "quake_nailgun",
    .refire = &g_balanceQuakeNailgunRefire,
    .minWait = 40,
    .Fire = G_Ballistics_Nail,
    .flash = MZ_QUAKE_NAILGUN,
    .ballisticsMod = MOD_BALLISTICS_QUAKE_NAILGUN,
    .turretMod = MOD_TURRET_QUAKE_NAILGUN,
    .damage = &g_balanceQuakeNailgunDamage,
    .knockback = &g_balanceQuakeNailgunKnockback,
    .speed = &g_balanceQuakeNailgunSpeed,
  }, {
    .name = "quake_supernailgun",
    .refire = &g_balanceQuakeSuperNailgunRefire,
    .minWait = 60,
    .Fire = G_Ballistics_Nail,
    .flash = MZ_QUAKE_SUPER_NAILGUN,
    .ballisticsMod = MOD_BALLISTICS_QUAKE_SUPER_NAILGUN,
    .turretMod = MOD_TURRET_QUAKE_SUPER_NAILGUN,
    .damage = &g_balanceQuakeSuperNailgunDamage,
    .knockback = &g_balanceQuakeSuperNailgunKnockback,
    .speed = &g_balanceQuakeSuperNailgunSpeed,
  }, {
    .name = "quake_grenadelauncher",
    .refire = &g_balanceQuakeGrenadeLauncherRefire,
    .minWait = 400,
    .Fire = G_Ballistics_QuakeGrenade,
    .flash = MZ_QUAKE_GRENADE_LAUNCHER,
    .ballisticsMod = MOD_BALLISTICS_QUAKE_GRENADE,
    .turretMod = MOD_TURRET_QUAKE_GRENADE,
    .damage = &g_balanceQuakeGrenadeLauncherDamage,
    .knockback = &g_balanceQuakeGrenadeLauncherKnockback,
    .speed = &g_balanceQuakeGrenadeLauncherSpeed,
    .radius = &g_balanceQuakeGrenadeLauncherRadius,
  }, {
    .name = "quake_rocketlauncher",
    .refire = &g_balanceQuakeRocketLauncherRefire,
    .minWait = 400,
    .Fire = G_Ballistics_Rocket,
    .flash = MZ_QUAKE_ROCKET_LAUNCHER,
    .ballisticsMod = MOD_BALLISTICS_QUAKE_ROCKET,
    .turretMod = MOD_TURRET_QUAKE_ROCKET,
    .damage = &g_balanceQuakeRocketLauncherDamage,
    .knockback = &g_balanceQuakeRocketLauncherKnockback,
    .speed = &g_balanceQuakeRocketLauncherSpeed,
    .radius = &g_balanceQuakeRocketLauncherRadius,
  }, {
    .name = "quake_thunderbolt",
    .flash = MZ_LIGHTNING,
    .refire = &g_balanceQuakeThunderboltRefire,
    .Fire = G_Ballistics_Lightning,
    .ballisticsMod = MOD_BALLISTICS_QUAKE_THUNDERBOLT,
    .turretMod = MOD_TURRET_QUAKE_THUNDERBOLT,
    .sustained = true,
    .damage = &g_balanceQuakeThunderboltDamage,
    .knockback = &g_balanceQuakeThunderboltKnockback,
  }, {
    .name = "laser",
    .flash = MZ_LASER,
    .defaultWait = 100,
    .Fire = G_Ballistics_Laser,
    .ballisticsMod = MOD_BALLISTICS_LASER,
    .turretMod = MOD_TURRET_LASER,
    .sustained = true,
    .defaultDamage = 20,
  }, {
    .name = "giblets",
    .defaultWait = 1000,
    .Fire = G_Ballistics_Giblets,
    .flash = MZ_LOGOUT,
    .ballisticsMod = MOD_BALLISTICS_GIBLETS,
    .turretMod = MOD_TURRET_GIBLETS,
    .minWait = 500,
    .flashInterval = 500,
    .defaultDamage = 10,
    .defaultSpeed = 500,
  }
};

/**
 * @brief Resolves the projectile named by the suffix of a `ballistics_*` or `turret_*` classname.
 */
static const GameBallisticsType *G_Ballistics_Type(const char *name) {

  for (size_t i = 0; i < lengthof(ballisticsTypes); i++) {
    if (!Str_Compare(ballisticsTypes[i].name, name)) {
      return &ballisticsTypes[i];
    }
  }

  return NULL;
}

/**
 * @see G_Ballistics_Speed(const char *)
 */
int32_t G_Ballistics_Speed(const char *name) {

  const GameBallisticsType *type = G_Ballistics_Type(name);
  if (type == NULL) {
    return 0;
  }

  return type->speed ? (*type->speed)->integer : type->defaultSpeed;
}

/**
 * @brief Resolves the direction a trap fires in, tracking its target entity if it has one.
 */
static Vec3 G_Ballistics_Dir(GameEntity *ent) {

  if (ent->target) {
    const GameEntity *target = G_PickTarget(ent->target);

    if (target) {
      return Vec3_Normalize(Vec3_Subtract(Box3_Center(target->absBounds), ent->s.origin));
    }

    G_Warn("%s has invalid target %s\n", etos(ent), ent->target);
    ent->target = NULL;
  }

  return ent->moveDir;
}

/**
 * @brief Emits a single projectile along the given direction, with the muzzle pushed clear of the
 * brushwork the entity is typically embedded in.
 * @remarks The muzzle flash is throttled per projectile type, independently of the fire rate. A
 * hitscan type may legitimately fire on every tick, which no flash and its sample survive. A
 * sustained beam is not a shot at all, so it never flashes.
 */
static void G_Ballistics_Fire(GameEntity *ent, GameEntity *attacker, const Vec3 dir, uint32_t mod) {

  const GameBallisticsType *type = ent->ballistics;

  const Vec3 aim = Vec3_RandomizeDir(dir, ent->accel);
  const Vec3 start = Vec3_Fmaf(ent->s.origin, type->muzzle ? (float) type->muzzle : 8.f, aim);

  // a beam is struck up once and hums thereafter, as the lightning weapons do, so it sounds
  // only on the tick that creates it and not on the ticks that sustain it
  const bool sustaining = type->sustained && G_FindBeamProjectile(ent);

  type->Fire(type, ent, attacker, start, aim, mod);

  if (sustaining) {
    return;
  }

  if (gameLevel.time >= ent->flashTime) {
    ent->flashTime = gameLevel.time + type->flashInterval;

    G_WorldMuzzleFlash(start, aim, type->flash, ent->s.client);
  }
}

/**
 * @brief Resolves the wind-up before a shot leaves, and primes the weapon if it has one.
 * @return The millis to wait before firing, or zero to fire at once.
 */
static uint32_t G_Ballistics_Prefire(GameEntity *ent) {

  const GameBallisticsType *type = ent->ballistics;

  if (type->prefire == NULL) {
    return 0;
  }

  const uint32_t prefire = (uint32_t) SECONDS_TO_MILLIS((*type->prefire)->value);

  if (prefire) {
    G_MulticastSound(&(const GamePlaySound) {
      .index = gameMedia.sounds.bfgPrime,
      .origin = &ent->s.origin,
    }, MULTICAST_PHS);
  }

  return prefire;
}

/**
 * @brief Think callback for a free-running trap; fires and re-arms itself.
 */
static void G_Ballistics_Think(GameEntity *ent) {

  const GameBallisticsType *type = ent->ballistics;

  if (ent->activator && ent->activator->client) {
    G_Ballistics_Fire(ent, ent->activator, ent->activator->client->forward, type->turretMod);
    ent->activator = NULL;
  } else {
    G_Ballistics_Fire(ent, ent, G_Ballistics_Dir(ent), type->ballisticsMod);
  }

  if (ent->count) {
    // a sustained type holds its beam, so it refreshes every tick rather than at "wait"
    const float wait = type->sustained ? 0.f
      : SECONDS_TO_MILLIS(ent->wait) + SECONDS_TO_MILLIS(ent->random) * RandomRangef(-1.f, 1.f);

    ent->nextThink = gameLevel.time + (uint32_t) Maxf(wait, QUETOO_TICK_MILLIS);
  } else {
    ent->nextThink = 0;
  }
}

/**
 * @brief Handles use activation of a trap, toggling a free-running one or firing a single shot
 * after an optional delay.
 */
static void G_Ballistics_Use(GameEntity *ent, GameEntity *other, GameEntity *activator) {

  if (ent->spawnFlags & BALLISTICS_TOGGLE) {

    ent->count = !ent->count;

    if (ent->count) {
      ent->nextThink = gameLevel.time + (uint32_t) Maxf(SECONDS_TO_MILLIS(ent->delay), QUETOO_TICK_MILLIS);
    } else {
      ent->nextThink = 0;

      const GameBallisticsType *type = ent->ballistics;

      if (type->sustained) {
        G_FreeBeamProjectile(ent);
      }
    }

    return;
  }

  if (ent->timestamp > gameLevel.time) {
    return;
  }

  ent->timestamp = gameLevel.time + SECONDS_TO_MILLIS(ent->wait);

  const uint32_t delay = (uint32_t) SECONDS_TO_MILLIS(ent->delay) + G_Ballistics_Prefire(ent);

  if (delay) {
    ent->nextThink = gameLevel.time + (uint32_t) Maxi((int32_t) delay, QUETOO_TICK_MILLIS);
  } else {
    const GameBallisticsType *type = ent->ballistics;

    G_Ballistics_Fire(ent, ent, G_Ballistics_Dir(ent), type->ballisticsMod);
  }
}

/**
 * @brief Handles use activation of a turret, firing along the activator's view and crediting them
 * with any damage.
 */
static void G_turret_Use(GameEntity *ent, GameEntity *other, GameEntity *activator) {

  const GameBallisticsType *type = ent->ballistics;

  // "wait" gates shots; a sustained beam must be refreshed far more often than that or it
  // expires between uses, and its damage interval is enforced by the beam itself
  if (!type->sustained) {

    if (ent->timestamp > gameLevel.time) {
      return;
    }

    ent->timestamp = gameLevel.time + SECONDS_TO_MILLIS(ent->wait);
  }

  const uint32_t prefire = G_Ballistics_Prefire(ent);

  if (activator && activator->client) {
    ent->s.client = activator->s.client;

    if (prefire) {
      // hold the operator, and aim where they are looking when it goes off
      ent->activator = activator;
      ent->nextThink = gameLevel.time + prefire;
    } else {
      G_Ballistics_Fire(ent, activator, activator->client->forward, type->turretMod);
    }
  } else {
    ent->s.client = MAX_CLIENTS;

    if (prefire) {
      ent->activator = NULL;
      ent->nextThink = gameLevel.time + prefire;
    } else {
      G_Ballistics_Fire(ent, ent, ent->moveDir, type->ballisticsMod);
    }
  }
}

/**
 * @brief Common initialization for both roles, applying the balance defaults the mapper did not
 * override.
 */
static void G_Ballistics_InitEntity(GameEntity *ent, const GameBallisticsType *type) {

  ent->ballistics = type;

  if (ent->damage == 0 && type->damage) {
    ent->damage = (*type->damage)->integer;
  }

  if (ent->speed == 0.f) {
    ent->speed = type->speed ? (*type->speed)->integer : type->defaultSpeed;
  }

  if (ent->damage == 0 && type->damage == NULL) {
    ent->damage = type->defaultDamage;
  }

  if (type->radius) {
    ent->damageRadius = (*type->radius)->value;
  }

  ent->knockback = gi.EntityValue(ent->def, "knockback")->integer;
  if (ent->knockback == 0 && type->knockback) {
    ent->knockback = (*type->knockback)->integer;
  }

  ent->accel = Clampf(gi.EntityValue(ent->def, "spread")->value, 0.f, 1.f);

  // an entity that asks for no interval fires at the weapon's own rate, so that a turret behaves
  // exactly like the weapon it mounts; one that does is honoured, down to the type's floor
  if (!(gi.EntityValue(ent->def, "wait")->parsed & ENTITY_FLOAT)) {
    ent->wait = type->refire ? (*type->refire)->value : MILLIS_TO_SECONDS(type->defaultWait);
  }

  ent->wait = Maxf(ent->wait, MILLIS_TO_SECONDS(type->minWait));
  ent->random = Maxf(ent->random, 0.f);
  ent->delay = Maxf(ent->delay, 0.f);

  ent->count = 0;
  ent->s.client = MAX_CLIENTS;

  if (type->sustained) {
    Vec3 color = gi.EntityValue(ent->def, "color")->vec3;
    if (Vec3_Equal(color, Vec3_Zero())) {
      color = Vec3_One();
    }

    ent->s.color = Color_Color32(Color3fv(color));
  }

  G_SetMoveDir(ent);

  gi.LinkEntity(ent);
}

/*
 * These entities are documented as data rather than as QUAKED blocks here, the way the items are.
 * One block per classname would mean thirty-eight copies of the same nine keys; instead
 * Quetoo.fgd carries a @BaseClass for each role, exactly as it does for `Item` and `Weapon`, and
 * every classname costs one line. See quetoo-data/target/default/scripts.
 *
 * Keys, shared by every classname:
 *
 *   angles      the direction fired in; a turret uses this only when something other than a
 *               player triggers it. -1 is up, -2 is down
 *   color       the beam color of the sustained types, defaulting to white
 *   delay       seconds between being used and firing
 *   dmg         damage per projectile, defaulting to the weapon's own balance
 *   knockback   knockback per projectile, likewise
 *   random      seconds of variance added to "wait"
 *   speed       projectile speed, likewise
 *   spread      cone of fire, 0.0 for pinpoint through 1.0 for wild
 *   target      an entity to aim at, re-evaluated every shot, overriding "angles"
 *   targetname  the target name of this entity
 *   wait        seconds between shots, or between damage for the sustained types
 *
 * Spawn flags:
 *
 *   start_on    fires from level start, without being used. `ballistics_*` only
 *   toggle      using it toggles it on and off rather than firing one shot. `ballistics_*` only
 */

/**
 * @brief Spawns a `ballistics_*` or `turret_*` entity, resolving its projectile from the suffix
 * of its classname.
 * @return True if the classname named one of these entities, whether or not it could be spawned.
 * @remarks The weapon is a classname rather than a spawnflag because it is a choice of one from
 * nineteen, which flags model as nineteen independent checkboxes. Editors also group these by
 * their prefix, and the mapper picks a `turret_railgun` rather than a turret plus a checkbox.
 */
bool G_ballistics(GameEntity *ent) {

  const char *name;
  bool turret;

  if (!strncmp(ent->classname, BALLISTICS_CLASSNAME, strlen(BALLISTICS_CLASSNAME))) {
    name = ent->classname + strlen(BALLISTICS_CLASSNAME);
    turret = false;
  } else if (!strncmp(ent->classname, TURRET_CLASSNAME, strlen(TURRET_CLASSNAME))) {
    name = ent->classname + strlen(TURRET_CLASSNAME);
    turret = true;
  } else {
    return false;
  }

  const GameBallisticsType *type = G_Ballistics_Type(name);
  if (type == NULL) {
    G_Warn("%s has no such projectile \"%s\"\n", etos(ent), name);
    G_FreeEntity(ent);
    return true;
  }

  G_Ballistics_InitEntity(ent, type);

  if (turret) {
    ent->Use = G_turret_Use;
    ent->Think = G_Ballistics_Think;
  } else {
    ent->Use = G_Ballistics_Use;
    ent->Think = G_Ballistics_Think;

    if (ent->spawnFlags & BALLISTICS_START_ON) {
      ent->count = 1;
      ent->nextThink = gameLevel.time + RandomRangeu(1, 1000);
    }
  }

  return true;
}

/**
 * @brief Registers the console variables that balance the weapons.
 */
void G_Ballistics_Init(void) {
  g_balanceBfgDamage = gi.AddCvar("g_balanceBfgDamage", "220", 0, NULL);
  g_balanceBfgKnockback = gi.AddCvar("g_balanceBfgKnockback", "140", 0, NULL);
  g_balanceBfgPrefire = gi.AddCvar("g_balanceBfgPrefire", "1", 0, "The prefire warmup delay for the BFG10K in seconds.");
  g_balanceBfgRadius = gi.AddCvar("g_balanceBfgRadius", "512", 0, NULL);
  g_balanceBfgRefire = gi.AddCvar("g_balanceBfgRefire", "2", 0, NULL);
  g_balanceBfgSpeed = gi.AddCvar("g_balanceBfgSpeed", "720", 0, NULL);
  g_balanceBlasterDamage = gi.AddCvar("g_balanceBlasterDamage", "15", 0, NULL);
  g_balanceBlasterKnockback = gi.AddCvar("g_balanceBlasterKnockback", "2", 0, NULL);
  g_balanceBlasterRefire = gi.AddCvar("g_balanceBlasterRefire", "0.45", 0, NULL);
  g_balanceBlasterSpeed = gi.AddCvar("g_balanceBlasterSpeed", "2000", 0, NULL);
  g_balanceHandgrenadeRefire = gi.AddCvar("g_balanceHandgrenadeRefire", "2", 0, NULL);
  g_balanceHyperblasterClimbDamage = gi.AddCvar("g_balanceHyperblasterClimbDamage", "3", 0, NULL);
  g_balanceHyperblasterClimbKnockback = gi.AddCvar("g_balanceHyperblasterClimbKnockback", "68", 0, NULL);
  g_balanceHyperblasterDamage = gi.AddCvar("g_balanceHyperblasterDamage", "16", 0, NULL);
  g_balanceHyperblasterKnockback = gi.AddCvar("g_balanceHyperblasterKnockback", "4", 0, NULL);
  g_balanceHyperblasterRefire = gi.AddCvar("g_balanceHyperblasterRefire", "0.1", 0, NULL);
  g_balanceHyperblasterSpeed = gi.AddCvar("g_balanceHyperblasterSpeed", "1800", 0, NULL);
  g_balanceLightningDamage = gi.AddCvar("g_balanceLightningDamage", "12", 0, NULL);
  g_balanceLightningKnockback = gi.AddCvar("g_balanceLightningKnockback", "6", 0, NULL);
  g_balanceLightningLength = gi.AddCvar("g_balanceLightningLength", "600", 0, NULL);
  g_balanceLightningRefire = gi.AddCvar("g_balanceLightningRefire", "0.1", 0, NULL);
  g_balanceMachinegunDamage = gi.AddCvar("g_balanceMachinegunDamage", "8", 0, NULL);
  g_balanceMachinegunKnockback = gi.AddCvar("g_balanceMachinegunKnockback", "2", 0, NULL);
  g_balanceMachinegunRefire = gi.AddCvar("g_balanceMachinegunRefire", "0.1", 0, NULL);
  g_balanceMachinegunSpreadX = gi.AddCvar("g_balanceMachinegunSpreadX", "20", 0, NULL);
  g_balanceMachinegunSpreadY = gi.AddCvar("g_balanceMachinegunSpreadY", "200", 0, NULL);
  g_balanceGrenadeLauncherDamage = gi.AddCvar("g_balanceGrenadeLauncherDamage", "120", 0, NULL);
  g_balanceGrenadeLauncherKnockback = gi.AddCvar("g_balanceGrenadeLauncherKnockback", "120", 0, NULL);
  g_balanceGrenadeLauncherRadius = gi.AddCvar("g_balanceGrenadeLauncherRadius", "240", 0, NULL);
  g_balanceGrenadeLauncherRefire = gi.AddCvar("g_balanceGrenadeLauncherRefire", "1", 0, NULL);
  g_balanceGrenadeLauncherSpeed = gi.AddCvar("g_balanceGrenadeLauncherSpeed", "800", 0, NULL);
  g_balanceGrenadeLauncherTimer = gi.AddCvar("g_balanceGrenadeLauncherTimer", "2.5", 0, NULL);
  g_balanceQuakeShotgunDamage = gi.AddCvar("g_balanceQuakeShotgunDamage", "4", 0, NULL);
  g_balanceQuakeShotgunKnockback = gi.AddCvar("g_balanceQuakeShotgunKnockback", "2", 0, NULL);
  g_balanceQuakeShotgunPellets = gi.AddCvar("g_balanceQuakeShotgunPellets", "6", 0, NULL);
  g_balanceQuakeShotgunRefire = gi.AddCvar("g_balanceQuakeShotgunRefire", "0.5", 0, NULL);
  g_balanceQuakeShotgunSpreadX = gi.AddCvar("g_balanceQuakeShotgunSpreadX", "500", 0, NULL);
  g_balanceQuakeShotgunSpreadY = gi.AddCvar("g_balanceQuakeShotgunSpreadY", "400", 0, NULL);
  g_balanceQuakeSuperShotgunDamage = gi.AddCvar("g_balanceQuakeSuperShotgunDamage", "4", 0, NULL);
  g_balanceQuakeSuperShotgunKnockback = gi.AddCvar("g_balanceQuakeSuperShotgunKnockback", "2", 0, NULL);
  g_balanceQuakeSuperShotgunPellets = gi.AddCvar("g_balanceQuakeSuperShotgunPellets", "14", 0, NULL);
  g_balanceQuakeSuperShotgunRefire = gi.AddCvar("g_balanceQuakeSuperShotgunRefire", "0.7", 0, NULL);
  g_balanceQuakeSuperShotgunSpreadX = gi.AddCvar("g_balanceQuakeSuperShotgunSpreadX", "1000", 0, NULL);
  g_balanceQuakeSuperShotgunSpreadY = gi.AddCvar("g_balanceQuakeSuperShotgunSpreadY", "800", 0, NULL);
  g_balanceQuakeNailgunDamage = gi.AddCvar("g_balanceQuakeNailgunDamage", "9", 0, NULL);
  g_balanceQuakeNailgunKnockback = gi.AddCvar("g_balanceQuakeNailgunKnockback", "4", 0, NULL);
  g_balanceQuakeNailgunRefire = gi.AddCvar("g_balanceQuakeNailgunRefire", "0.1", 0, NULL);
  g_balanceQuakeNailgunSpeed = gi.AddCvar("g_balanceQuakeNailgunSpeed", "1400", 0, NULL);
  g_balanceQuakeSuperNailgunDamage = gi.AddCvar("g_balanceQuakeSuperNailgunDamage", "18", 0, NULL);
  g_balanceQuakeSuperNailgunKnockback = gi.AddCvar("g_balanceQuakeSuperNailgunKnockback", "8", 0, NULL);
  g_balanceQuakeSuperNailgunRefire = gi.AddCvar("g_balanceQuakeSuperNailgunRefire", "0.1", 0, NULL);
  g_balanceQuakeSuperNailgunSpeed = gi.AddCvar("g_balanceQuakeSuperNailgunSpeed", "2000", 0, NULL);
  g_balanceQuakeGrenadeLauncherDamage = gi.AddCvar("g_balanceQuakeGrenadeLauncherDamage", "120", 0, NULL);
  g_balanceQuakeGrenadeLauncherKnockback = gi.AddCvar("g_balanceQuakeGrenadeLauncherKnockback", "120", 0, NULL);
  g_balanceQuakeGrenadeLauncherRadius = gi.AddCvar("g_balanceQuakeGrenadeLauncherRadius", "240", 0, NULL);
  g_balanceQuakeGrenadeLauncherRefire = gi.AddCvar("g_balanceQuakeGrenadeLauncherRefire", "0.8", 0, NULL);
  g_balanceQuakeGrenadeLauncherSpeed = gi.AddCvar("g_balanceQuakeGrenadeLauncherSpeed", "700", 0, NULL);
  g_balanceQuakeGrenadeLauncherTimer = gi.AddCvar("g_balanceQuakeGrenadeLauncherTimer", "2.5", 0, NULL);
  g_balanceQuakeRocketLauncherDamage = gi.AddCvar("g_balanceQuakeRocketLauncherDamage", "100", 0, NULL);
  g_balanceQuakeRocketLauncherKnockback = gi.AddCvar("g_balanceQuakeRocketLauncherKnockback", "75", 0, NULL);
  g_balanceQuakeRocketLauncherRadius = gi.AddCvar("g_balanceQuakeRocketLauncherRadius", "200", 0, NULL);
  g_balanceQuakeRocketLauncherRefire = gi.AddCvar("g_balanceQuakeRocketLauncherRefire", "0.8", 0, NULL);
  g_balanceQuakeRocketLauncherSpeed = gi.AddCvar("g_balanceQuakeRocketLauncherSpeed", "1000", 0, NULL);
  g_balanceQuakeThunderboltDamage = gi.AddCvar("g_balanceQuakeThunderboltDamage", "14", 0, NULL);
  g_balanceQuakeThunderboltKnockback = gi.AddCvar("g_balanceQuakeThunderboltKnockback", "8", 0, NULL);
  g_balanceQuakeThunderboltLength = gi.AddCvar("g_balanceQuakeThunderboltLength", "768", 0, NULL);
  g_balanceQuakeThunderboltRefire = gi.AddCvar("g_balanceQuakeThunderboltRefire", "0.05", 0, NULL);
  g_balanceQuake2BlasterDamage = gi.AddCvar("g_balanceQuake2BlasterDamage", "15", 0, NULL);
  g_balanceQuake2BlasterKnockback = gi.AddCvar("g_balanceQuake2BlasterKnockback", "1", 0, NULL);
  g_balanceQuake2BlasterRefire = gi.AddCvar("g_balanceQuake2BlasterRefire", "0.5", 0, NULL);
  g_balanceQuake2BlasterSpeed = gi.AddCvar("g_balanceQuake2BlasterSpeed", "1000", 0, NULL);
  g_balanceQuake2ShotgunDamage = gi.AddCvar("g_balanceQuake2ShotgunDamage", "4", 0, NULL);
  g_balanceQuake2ShotgunKnockback = gi.AddCvar("g_balanceQuake2ShotgunKnockback", "3", 0, NULL);
  g_balanceQuake2ShotgunPellets = gi.AddCvar("g_balanceQuake2ShotgunPellets", "12", 0, NULL);
  g_balanceQuake2ShotgunRefire = gi.AddCvar("g_balanceQuake2ShotgunRefire", "1", 0, NULL);
  g_balanceQuake2ShotgunSpreadX = gi.AddCvar("g_balanceQuake2ShotgunSpreadX", "707", 0, NULL);
  g_balanceQuake2ShotgunSpreadY = gi.AddCvar("g_balanceQuake2ShotgunSpreadY", "707", 0, NULL);
  g_balanceQuake2SuperShotgunDamage = gi.AddCvar("g_balanceQuake2SuperShotgunDamage", "6", 0, NULL);
  g_balanceQuake2SuperShotgunKnockback = gi.AddCvar("g_balanceQuake2SuperShotgunKnockback", "4", 0, NULL);
  g_balanceQuake2SuperShotgunPellets = gi.AddCvar("g_balanceQuake2SuperShotgunPellets", "10", 0, "The pellets per barrel.");
  g_balanceQuake2SuperShotgunRefire = gi.AddCvar("g_balanceQuake2SuperShotgunRefire", "1.1", 0, NULL);
  g_balanceQuake2SuperShotgunSpreadX = gi.AddCvar("g_balanceQuake2SuperShotgunSpreadX", "1414", 0, NULL);
  g_balanceQuake2SuperShotgunSpreadY = gi.AddCvar("g_balanceQuake2SuperShotgunSpreadY", "707", 0, NULL);
  g_balanceQuake2MachinegunDamage = gi.AddCvar("g_balanceQuake2MachinegunDamage", "8", 0, NULL);
  g_balanceQuake2MachinegunKnockback = gi.AddCvar("g_balanceQuake2MachinegunKnockback", "1", 0, NULL);
  g_balanceQuake2MachinegunRefire = gi.AddCvar("g_balanceQuake2MachinegunRefire", "0.1", 0, NULL);
  g_balanceQuake2MachinegunSpreadX = gi.AddCvar("g_balanceQuake2MachinegunSpreadX", "424", 0, NULL);
  g_balanceQuake2MachinegunSpreadY = gi.AddCvar("g_balanceQuake2MachinegunSpreadY", "707", 0, NULL);
  g_balanceQuake2ChaingunDamage = gi.AddCvar("g_balanceQuake2ChaingunDamage", "6", 0, NULL);
  g_balanceQuake2ChaingunKnockback = gi.AddCvar("g_balanceQuake2ChaingunKnockback", "1", 0, NULL);
  g_balanceQuake2ChaingunRefire = gi.AddCvar("g_balanceQuake2ChaingunRefire", "0.1", 0, NULL);
  g_balanceQuake2ChaingunSpreadX = gi.AddCvar("g_balanceQuake2ChaingunSpreadX", "424", 0, NULL);
  g_balanceQuake2ChaingunSpreadY = gi.AddCvar("g_balanceQuake2ChaingunSpreadY", "707", 0, NULL);
  g_balanceQuake2HandgrenadeDamage = gi.AddCvar("g_balanceQuake2HandgrenadeDamage", "125", 0, NULL);
  g_balanceQuake2HandgrenadeKnockback = gi.AddCvar("g_balanceQuake2HandgrenadeKnockback", "44", 0, NULL);
  g_balanceQuake2HandgrenadeRadius = gi.AddCvar("g_balanceQuake2HandgrenadeRadius", "165", 0, NULL);
  g_balanceQuake2HandgrenadeRefire = gi.AddCvar("g_balanceQuake2HandgrenadeRefire", "1", 0, NULL);
  g_balanceQuake2GrenadeLauncherDamage = gi.AddCvar("g_balanceQuake2GrenadeLauncherDamage", "120", 0, NULL);
  g_balanceQuake2GrenadeLauncherKnockback = gi.AddCvar("g_balanceQuake2GrenadeLauncherKnockback", "42", 0, NULL);
  g_balanceQuake2GrenadeLauncherRadius = gi.AddCvar("g_balanceQuake2GrenadeLauncherRadius", "160", 0, NULL);
  g_balanceQuake2GrenadeLauncherRefire = gi.AddCvar("g_balanceQuake2GrenadeLauncherRefire", "0.8", 0, NULL);
  g_balanceQuake2GrenadeLauncherSpeed = gi.AddCvar("g_balanceQuake2GrenadeLauncherSpeed", "600", 0, NULL);
  g_balanceQuake2GrenadeLauncherTimer = gi.AddCvar("g_balanceQuake2GrenadeLauncherTimer", "2.5", 0, NULL);
  g_balanceQuake2RocketLauncherDamage = gi.AddCvar("g_balanceQuake2RocketLauncherDamage", "100", 0, NULL);
  g_balanceQuake2RocketLauncherKnockback = gi.AddCvar("g_balanceQuake2RocketLauncherKnockback", "42", 0, NULL);
  g_balanceQuake2RocketLauncherRadius = gi.AddCvar("g_balanceQuake2RocketLauncherRadius", "120", 0, NULL);
  g_balanceQuake2RocketLauncherRefire = gi.AddCvar("g_balanceQuake2RocketLauncherRefire", "0.8", 0, NULL);
  g_balanceQuake2RocketLauncherSpeed = gi.AddCvar("g_balanceQuake2RocketLauncherSpeed", "650", 0, NULL);
  g_balanceQuake2HyperblasterDamage = gi.AddCvar("g_balanceQuake2HyperblasterDamage", "15", 0, NULL);
  g_balanceQuake2HyperblasterKnockback = gi.AddCvar("g_balanceQuake2HyperblasterKnockback", "1", 0, NULL);
  g_balanceQuake2HyperblasterRefire = gi.AddCvar("g_balanceQuake2HyperblasterRefire", "0.1", 0, NULL);
  g_balanceQuake2HyperblasterSpeed = gi.AddCvar("g_balanceQuake2HyperblasterSpeed", "1800", 0, NULL);
  g_balanceQuake2RailgunDamage = gi.AddCvar("g_balanceQuake2RailgunDamage", "100", 0, NULL);
  g_balanceQuake2RailgunKnockback = gi.AddCvar("g_balanceQuake2RailgunKnockback", "71", 0, NULL);
  g_balanceQuake2RailgunRefire = gi.AddCvar("g_balanceQuake2RailgunRefire", "1.5", 0, NULL);
  g_balanceRailgunDamage = gi.AddCvar("g_balanceRailgunDamage", "100", 0, NULL);
  g_balanceRailgunKnockback = gi.AddCvar("g_balanceRailgunKnockback", "80", 0, NULL);
  g_balanceRailgunRefire = gi.AddCvar("g_balanceRailgunRefire", "1.4", 0, NULL);
  g_balanceRocketLauncherDamage = gi.AddCvar("g_balanceRocketLauncherDamage", "100", 0, NULL);
  g_balanceRocketLauncherKnockback = gi.AddCvar("g_balanceRocketLauncherKnockback", "75", 0, NULL);
  g_balanceRocketLauncherRadius = gi.AddCvar("g_balanceRocketLauncherRadius", "200", 0, NULL);
  g_balanceRocketLauncherRefire = gi.AddCvar("g_balanceRocketLauncherRefire", "1", 0, NULL);
  g_balanceRocketLauncherSpeed = gi.AddCvar("g_balanceRocketLauncherSpeed", "1000", 0, NULL);
  g_balanceShotgunDamage = gi.AddCvar("g_balanceShotgunDamage", "4", 0, NULL);
  g_balanceShotgunKnockback = gi.AddCvar("g_balanceShotgunKnockback", "2", 0, NULL);
  g_balanceShotgunPellets = gi.AddCvar("g_balanceShotgunPellets", "12", 0, NULL);
  g_balanceShotgunRefire = gi.AddCvar("g_balanceShotgunRefire", "0.6", 0, NULL);
  g_balanceShotgunSpreadX = gi.AddCvar("g_balanceShotgunSpreadX", "700", 0, NULL);
  g_balanceShotgunSpreadY = gi.AddCvar("g_balanceShotgunSpreadY", "300", 0, NULL);
  g_balanceSuperShotgunDamage = gi.AddCvar("g_balanceSuperShotgunDamage", "4", 0, NULL);
  g_balanceSuperShotgunKnockback = gi.AddCvar("g_balanceSuperShotgunKnockback", "2", 0, NULL);
  g_balanceSuperShotgunPellets = gi.AddCvar("g_balanceSuperShotgunPellets", "24", 0, NULL);
  g_balanceSuperShotgunRefire = gi.AddCvar("g_balanceSuperShotgunRefire", "0.8", 0, NULL);
  g_balanceSuperShotgunSpreadX = gi.AddCvar("g_balanceSuperShotgunSpreadX", "1600", 0, NULL);
  g_balanceSuperShotgunSpreadY = gi.AddCvar("g_balanceSuperShotgunSpreadY", "500", 0, NULL);
  g_playerProjectile = gi.AddCvar("g_playerProjectile", "1", CVAR_SERVER_INFO, "Scales player velocity to projectiles.");
}
