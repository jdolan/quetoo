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
bool G_PickupWeapon(GameClient *cl, GameEntity *other);
void G_AutoSwitchWeapon(GameClient *cl, const GameItem *weapon, bool hadWeapon);
void G_UseBestWeapon(GameClient *cl);
void G_UseWeapon(GameClient *cl, const GameItem *item);
bool G_FireWeapon(GameClient *cl);
void G_WeaponFired(GameClient *cl, uint32_t interval, uint32_t ammoNeeded);
GameEntity *G_DropWeapon(GameClient *cl, const GameItem *item);
GameEntity *G_TossWeapon(GameClient *cl);
GameEntity *G_DropBackpack(GameClient *cl, bool allWeapons);
int32_t G_DropBackpackMode(void);
void G_ClientWeaponThink(GameClient *cl);
#endif
