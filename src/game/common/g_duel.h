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
 * @brief The minutes a duel is played for, when neither `g_timeLimit` nor the level gives its own.
 */
#define DUEL_TIME_LIMIT 10

/**
 * @brief The minutes added each time that a duel is tied as its time runs out.
 */
#define DUEL_OVERTIME 2

/**
 * @brief The seconds counted down before a duel starts.
 */
#define DUEL_COUNTDOWN 3

/**
 * @brief The seconds that two bots warm up for before they are ready.
 */
#define DUEL_AI_WARMUP 5

#if defined(__G_LOCAL_H__) && G_GAMEPLAY
void G_Duel_Init(void);
#endif
