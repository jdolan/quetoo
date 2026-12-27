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

#pragma once

#include "g_types.h"

/**
 * @brief Quake II BFG9000 deathmatch constants, from Quake II's `p_weapon.c` and `g_weapon.c`.
 */
#define QUAKE2_BFG_SPEED 400
#define QUAKE2_BFG_DAMAGE 200
#define QUAKE2_BFG_RADIUS 1000.f
#define QUAKE2_BFG_BLAST_RADIUS 100.f
#define QUAKE2_BFG_LASER_DAMAGE 5
#define QUAKE2_BFG_LASER_RADIUS 256.f

#if defined(__G_LOCAL_H__)
#if G_WEAPONS
extern Cvar *g_balanceBfgDamage;
extern Cvar *g_balanceBfgRadius;
extern Cvar *g_balanceLightningLength;
extern Cvar *g_balanceGrenadeLauncherDamage;
extern Cvar *g_balanceGrenadeLauncherRadius;
extern Cvar *g_balanceQuakeGrenadeLauncherDamage;
extern Cvar *g_balanceQuakeGrenadeLauncherRadius;
extern Cvar *g_balanceQuakeRocketLauncherDamage;
extern Cvar *g_balanceQuakeRocketLauncherRadius;
extern Cvar *g_balanceRocketLauncherDamage;
extern Cvar *g_balanceRocketLauncherRadius;
void G_Ballistics_Init(void);
#endif
void G_BlasterProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, uint32_t mod);
void G_BulletProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, int32_t hspread, int32_t vspread, int32_t mod);
void G_NailProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, uint32_t mod);
void G_ShotgunProjectiles(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, int32_t hspread, int32_t vspread, int32_t count, int32_t mod);
void G_HyperblasterProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback);
void G_GrenadeProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t timer, uint32_t mod);
void G_QuakeGrenadeProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t timer, uint32_t mod);
void G_RocketProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t mod);
void G_LightningProjectile(GameEntity *ent, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, int32_t mod, int32_t dischargeMod);
void G_BeamProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, uint32_t mod, uint8_t trail, uint16_t sound);
GameEntity *G_FindBeamProjectile(const GameEntity *emitter);
void G_FreeBeamProjectile(GameEntity *emitter);
void G_RailgunProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t damage, int32_t knockback, uint32_t mod);
void G_BfgProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius);
void G_Quake2BfgProjectile(GameEntity *emitter, GameEntity *attacker, const Vec3 start, const Vec3 dir);
void G_HandGrenadeProjectile(GameEntity *ent, GameEntity *projectile, const Vec3 start, const Vec3 dir, int32_t speed, int32_t damage, int32_t knockback, float damageRadius, uint32_t timer);
void G_GrenadeProjectile_Touch(GameEntity *ent, GameEntity *other, const CollisionTrace *trace);
void G_FireBlaster(GameClient *cl);
void G_FireShotgun(GameClient *cl);
void G_FireSuperShotgun(GameClient *cl);
void G_FireMachinegun(GameClient *cl);
void G_FireHyperblaster(GameClient *cl);
void G_FireRocketLauncher(GameClient *cl);
void G_FireHandGrenade(GameClient *cl);
void G_FireGrenadeLauncher(GameClient *cl);
void G_FireLightning(GameClient *cl);
void G_FireRailgun(GameClient *cl);
void G_FireBfg(GameClient *cl);
void G_FireQuakeShotgun(GameClient *cl);
void G_FireQuakeSuperShotgun(GameClient *cl);
void G_FireQuakeNailgun(GameClient *cl);
void G_FireQuakeSuperNailgun(GameClient *cl);
void G_FireQuakeGrenadeLauncher(GameClient *cl);
void G_FireQuakeRocketLauncher(GameClient *cl);
void G_FireQuakeThunderbolt(GameClient *cl);
void G_FireQuake2Blaster(GameClient *cl);
void G_FireQuake2Shotgun(GameClient *cl);
void G_FireQuake2SuperShotgun(GameClient *cl);
void G_FireQuake2Machinegun(GameClient *cl);
void G_FireQuake2Chaingun(GameClient *cl);
void G_FireQuake2HandGrenade(GameClient *cl);
void G_FireQuake2GrenadeLauncher(GameClient *cl);
void G_FireQuake2RocketLauncher(GameClient *cl);
void G_FireQuake2Hyperblaster(GameClient *cl);
void G_FireQuake2Railgun(GameClient *cl);
void G_FireQuake2BFG(GameClient *cl);
void G_WorldMuzzleFlash(const Vec3 org, const Vec3 dir, GameMuzzleFlash flash, uint8_t client);
bool G_ballistics(GameEntity *ent);

/**
 * @return The projectile speed of the named ballistics type, or 0 if it fires no projectile.
 * @param name The name of the type, which is the weapon classname without its `weapon_` prefix.
 */
int32_t G_Ballistics_Speed(const char *name);
#endif
