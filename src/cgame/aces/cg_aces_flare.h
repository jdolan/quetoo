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

#include "shared/shared.h"

/**
 * @file
 * @brief The signal flare's sputter and its trail of smoke, as the client game draws them. It uses
 * nothing of the client game's, so that `check_aces` links it.
 */

/**
 * @brief The metres a flare burns between the puffs of its smoke, the most it lays in a frame, and the
 * interval at which it leaves one where it hangs, falling too slowly to lay them by distance.
 */
#define CG_FLARE_TRAIL_SPACING .4f
#define CG_FLARE_TRAIL_PUFFS 24
#define CG_FLARE_TRAIL_INTERVAL 30

/**
 * @brief The interval, in milliseconds, at which a flare's sputter changes, toward which it eases.
 */
#define CG_FLARE_SPUTTER_INTERVAL 40

/**
 * @return A flare's brightness at the time, in milliseconds: about 1, between .4 and 1.6, as it sputters,
 * on three waves at unrelated rates and a sputter that changes every CG_FLARE_SPUTTER_INTERVAL and eases
 * between, each flare its own by its number. It is a function of the time, not of the frame, so that it
 * sputters alike at any framerate.
 */
float Cg_FlareBrightness(uint32_t time, int32_t number);

/**
 * @brief Lays a flare's smoke along the path it burned since its last puff, from `trail` to `origin`: a
 * puff in each CG_FLARE_TRAIL_SPACING of it, anywhere within its own, so that the thread neither bunches
 * nor repeats, and CG_FLARE_TRAIL_PUFFS at the most. `trail` moves on past the puffs it laid, so that the
 * rest of the path is laid with the next; or, past the most, to `origin`, so that a flare that leapt, as
 * one first seen, lays no line of smoke from where it was.
 * @param puffs Where the puffs are laid, CG_FLARE_TRAIL_PUFFS at the most.
 * @return The number of puffs laid: none along a path shorter than the spacing, and `trail` stays.
 */
int32_t Cg_FlareTrail(Vec3 *trail, const Vec3 origin, Vec3 *puffs);
