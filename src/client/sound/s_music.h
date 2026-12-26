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

extern Cvar *s_musicVolume;

SoundMusic *S_LoadMusic(const char *name);
SoundMusic *S_CurrentMusic(void);
bool S_PlaylistContains(const SoundMusic *music);
void S_StopMusic(void);
void S_ClearPlaylist(void);
void S_CloseMusic(void);
void S_SetMenuMusic(const char *name);
void S_FilterMusic(const char *prefix, bool now);
void S_NextTrack_f(void);
void S_PrevTrack_f(void);
void S_PauseMusic_f(void);

#if defined(__S_LOCAL_H__)
void S_RenderMusic(const SoundStage *stage);
void S_InitMusic(void);
void S_ShutdownMusic(void);

#endif
