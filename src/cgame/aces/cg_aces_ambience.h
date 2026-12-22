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
 * @brief What aces adds to the level's ambient sounds, `misc_sound`: the seasons in which they are
 * heard, and the engine that drowns them out. It uses nothing of the client game's, so that
 * `check_aces` links it.
 */

/**
 * @param seasons A sound's `seasons` key: the seasons it is heard in, separated by spaces, each with
 * the share of the sound's gain it keeps there, after a colon, 1 if it has none: `"spring summer:.8
 * autumn:.3"`. A season it does not name is one it is not heard in. An empty key names them all.
 * @param season The season, `spring`, `summer`, `autumn` or `winter`.
 * @return The share of its gain, from 0 to 1, that the sound keeps in the season.
 */
float Cg_AmbientSeasonShare(const char *seasons, const char *season);

/**
 * @param power The engine's power, from 0, idle or stopped, to 1, full.
 * @param speed The speed over the ground, in metres per second.
 * @return The share of an ambient sound's gain, from 0 to 1, that is left once the engine and the rush
 * of the air past the aircraft drown it: much of it at rest, little at flying speed. It is heard in
 * full only on the ground with the engine stopped.
 */
float Cg_AmbientEngineShare(float power, float speed);
