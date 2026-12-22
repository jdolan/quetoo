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

#include "cmd.h"
#include "filesystem.h"
#include <Objectively/List.h>

extern bool cvarUserInfoModified;

typedef void (*CvarEnumerator)(Cvar *var, void *data);

Cvar *Cvar_Add(const char *name, const char *value, uint32_t flags, const char *description);
Cvar *Cvar_Get(const char *name);
int32_t Cvar_GetInteger(const char *name);
const char *Cvar_GetString(const char *name);
float Cvar_GetValue(const char *name);
Cvar *Cvar_SetInteger(const char *name, int32_t value);
Cvar *Cvar_SetString(const char *name, const char *value);
Cvar *Cvar_SetValue(const char *name, float value);
Cvar *Cvar_SetFlags(const char *name, uint32_t flags);
Cvar *Cvar_ForceSetInteger(const char *name, int32_t value);
Cvar *Cvar_ForceSetString(const char *name, const char *value);
Cvar *Cvar_ForceSetValue(const char *name, float value);
Cvar *Cvar_SetDefault(const char *name, const char *value);
Cvar *Cvar_RestoreDefault(const char *name, const char *value);
Cvar *Cvar_Toggle(const char *name);
void Cvar_Enumerate(CvarEnumerator func, void *data);
void Cvar_CompleteVar(const char *pattern, List *matches);
bool Cvar_PendingLatched(void);
void Cvar_UpdateLatched(void);
bool Cvar_Pending(uint32_t flags);
void Cvar_ClearAll(uint32_t flags);
bool Cvar_Command(void);
char *Cvar_UserInfo(void);
char *Cvar_ServerInfo(void);
void Cvar_WriteAll(File *f);
void Cvar_Init(void);
void Cvar_Shutdown(void);
