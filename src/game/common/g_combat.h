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

#if defined(__G_LOCAL_H__)
bool G_OnSameTeam(const GameClient *a, const GameClient *b);
bool G_CanDamage(const GameEntity *targ, const GameEntity *inflictor);
Vec3 G_GetOrigin(const GameEntity *ent);

void G_Damage(const GameDamage *damage);
void G_SpawnDamage(GameTempEntity type, const Vec3 pos, const Vec3 normal, int32_t damage);
int32_t G_HitBox(const GameEntity *ent, const Vec3 point, const Vec3 dir, const Box3 *boxes, int32_t count);

void G_RadiusDamage(GameEntity *inflictor, GameEntity *attacker, GameEntity *ignore, int32_t damage,
                    int32_t knockback, float radius, GameMeansOfDeath mod);
#endif
