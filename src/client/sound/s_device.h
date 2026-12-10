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

#include "s_types.h"

extern Cvar *s_bufferFrames;
extern Cvar *s_captureDevice;
extern Cvar *s_playbackDevice;

void S_SetAudioFrameCallback(SoundAudioFrameCallback callback, void *data);

#if defined(__S_LOCAL_H__)
bool S_InitPlayback(void);
void S_ShutdownPlayback(void);

bool S_OpenCapture(int32_t rate);
void S_CloseCapture(void);
bool S_ResumeCapture(void);
void S_PauseCapture(void);
bool S_Capturing(void);
int32_t S_ReadCapture(void *data, int32_t len);

void S_InitDevices(void);

#endif
