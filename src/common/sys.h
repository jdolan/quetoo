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

#include <signal.h>

#include "quetoo.h"

const char *Sys_ExecutablePath(void);

/**
 * @brief Starts a fresh copy of this executable with the arguments this one
 * received, and does not return on success.
 * @details Called at the very end of shutdown, after a staged update has been
 * moved into place, so that the new process is the updated one.
 */
void Sys_Relaunch(void);

/**
 * @return The canonical, absolute form of the OS path `path`, with symbolic links resolved, or
 * NULL if it cannot be resolved. The caller MUST `free` it.
 * @remarks On Windows, symbolic links are not resolved.
 */
char *Sys_RealPath(const char *path);

/**
 * @return True if `path` is absolute: it starts with a slash, or on Windows with a drive letter.
 */
bool Sys_IsAbsolutePath(const char *path);

const char *Sys_Username(void);
const char *Sys_UserDir(void);

bool Sys_HasLibrary(const char *game, const char *name);
const char *Sys_LibraryDir(const char *game, const char *name);
void *Sys_OpenLibrary(const char *game, const char *name);
void *Sys_LibrarySymbol(void *handle, const char *name);
void *Sys_LoadLibrary(void *handle, const char *entryPoint, void *params);
void *Sys_CloseLibrary(void *handle);

#if defined(__linux__)
void Sys_InstallDesktopEntry(void);
void Sys_InstallLocalBin(void);
#endif

char *Sys_Backtrace(uint32_t start, uint32_t maxCount);
void Sys_Raise(const char *msg);
void Sys_Signal(int32_t s);
void Sys_InitCrashSignals(void);
extern volatile sig_atomic_t sysSignalReceived;
