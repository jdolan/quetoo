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
 * @brief The seconds counted down before the match starts.
 */
#define WARMUP_COUNTDOWN 3

/**
 * @brief The seconds that bots warm up for before they are ready, where no one else plays.
 */
#define WARMUP_AI_READY 5

#if defined(__G_LOCAL_H__) && G_GAMEPLAY
bool G_IsWarmup(void);
void G_Warmup_Begin(void);
void G_Warmup_Init(void);
#endif
