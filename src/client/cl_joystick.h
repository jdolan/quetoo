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

#include "cl_types.h"

#if defined(__CL_LOCAL_H__)

void Cl_InitJoysticks(void);
void Cl_ShutdownJoysticks(void);
void Cl_JoystickEvent(const SDL_Event *event);
void Cl_UpdateJoysticks(void);
void Cl_WriteAxisBindings(File *f);
int32_t Cl_NumJoysticks(void);
bool Cl_JoystickInfo(int32_t index, ClientJoystickInfo *info);
float Cl_JoystickAxis(const char *device, const char *axis);
bool Cl_GetAxisBinding(const char *device, const char *axis, ClientAxisBinding *binding);
void Cl_BindAxis(const ClientAxisBinding *binding);
void Cl_ResolveAxisBindings(void);
void Cl_UnbindAxis(const char *device, const char *axis);

#endif
