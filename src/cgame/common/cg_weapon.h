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

#include "cg_types.h"

#if defined(__CG_LOCAL_H__)
#if G_WEAPONS
extern Cvar *cg_selectWeaponAlpha;
extern Cvar *cg_selectWeaponDelay;
extern Cvar *cg_selectWeaponFade;
extern Cvar *cg_selectWeaponInterval;
void Cg_InitWeapon(void);
bool Cg_AttemptSelectWeapon(const PlayerState *ps);
void Cg_TrackWeapon(const PlayerState *ps);
#endif
void Cg_AddWeapon(ClientEntity *ent, RenderEntity *self);
bool Cg_UpdateSelectWeapon(const PlayerState *ps, float *alpha);
#endif
