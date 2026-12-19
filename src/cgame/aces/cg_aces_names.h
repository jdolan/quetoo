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
 * @brief The pilots' names in the text that the HUD shows, which aces draws in the colors of friend and
 * foe, and never in a pilot's own. `Cg_FormatNames` finds them by these, which use nothing of the client
 * game's, so that `check_aces` links them.
 */

/**
 * @brief A name to find in text, and the color to draw it in.
 */
typedef struct {

  /**
   * @brief The name, as its pilot spells it, in their own colors, which it is found without.
   */
  const char *name;

  /**
   * @brief The color escape to draw it in, `ESC_COLOR_BLUE` and the rest, or `-1` to draw it in the
   * color of the text about it.
   */
  int32_t color;
} CGameNameTint;

/**
 * @brief Writes the text to `out`, with each of the names found in it in its color, and without the
 * colors of its own.
 * @details A name is found as it reads, whatever colors the text spells it in, as a pilot's name is
 * spelled in the colors that the server gave it then, which may since have changed; and only where it
 * stands apart from the letters and the digits about it, so that a name is not found within another
 * word. Where more than one name reads, the longest is found. The text after a name takes again the
 * color it had before the name, which the name's own colors would otherwise have carried on into. The
 * color escapes that open the name, as its pilot spells it, are its own, and any before them the
 * text's. An icon, such as `:explosive:`, is kept whole.
 * @param text The text, in its color escapes.
 * @param names The names to find, in no order. An empty name is never found.
 * @param count The count of names.
 * @param out The text, its names tinted, which is never `text`.
 * @param size The size of `out`, to which the text is cut.
 */
void Cg_TintNames(const char *text, const CGameNameTint *names, size_t count, char *out, size_t size);
