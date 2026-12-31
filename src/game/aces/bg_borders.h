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
 * @brief The reader of a map's `charts/<map>/borders.dat`, which the painter writes: the hedges and walls along its fields and
 * the rows of its orchards, as segments in the plan, in world units, y to the north. The header is the version, the count of
 * segments, and, from version 2, the spacing of the trees along an orchard's row, all little-endian; then each segment as four
 * float32, from x1, y1 to x2, y2, and a byte of its kind. The hedges (`bg_hedges.h`) and the orchards' trees
 * (`bg_vegetation.h`) read it alike, in the game and the client game.
 */

/**
 * @brief The kinds of segment.
 */
#define BORDER_NONE 0
#define BORDER_HEDGE 1
#define BORDER_WALL 2
#define BORDER_ORCHARD 3 // a row of fruit trees, from the middle of its first to the middle of its last

/**
 * @brief The size of a segment in the file, and of the headers of its two versions.
 */
#define BORDER_SEGMENT_SIZE 17
#define BORDER_HEADER_SIZE_1 8
#define BORDER_HEADER_SIZE_2 12

typedef struct {
  const byte *segments; // the first segment
  int32_t count;
  float orchardSpacing; // in units, 0 for none
} BordersFile;

/**
 * @return The little-endian 32-bit value at `p`.
 */
static inline uint32_t Borders_ReadU32(const byte *p) {
  return p[0] | (p[1] << 8) | (p[2] << 16) | ((uint32_t) p[3] << 24);
}

/**
 * @return The little-endian float at `p`.
 */
static inline float Borders_ReadFloat(const byte *p) {
  const uint32_t bits = Borders_ReadU32(p);
  float f;
  memcpy(&f, &bits, sizeof(f));
  return f;
}

/**
 * @brief Reads a file's header, which holds the count of segments that the data has room for.
 * @return False if the data is no borders file of version 1 or 2, or holds none.
 */
static inline bool Borders_Open(const void *data, size_t size, BordersFile *file) {

  const byte *p = data;
  if (size < BORDER_HEADER_SIZE_1) {
    return false;
  }

  const uint32_t version = Borders_ReadU32(p);
  const size_t header = version == 2 ? BORDER_HEADER_SIZE_2 : BORDER_HEADER_SIZE_1;
  if ((version != 1 && version != 2) || size < header) {
    return false;
  }

  const int32_t count = (int32_t) Borders_ReadU32(p + 4);
  if (count <= 0 || size < header + (size_t) count * BORDER_SEGMENT_SIZE) {
    return false;
  }

  *file = (BordersFile) {
    .segments = p + header,
    .count = count,
    .orchardSpacing = version == 2 ? Borders_ReadFloat(p + 8) : 0.f,
  };

  return true;
}

/**
 * @brief Reads one segment of a file that `Borders_Open` opened.
 */
static inline void Borders_Segment(const BordersFile *file, int32_t i, Vec2 *a, Vec2 *b, int32_t *kind) {

  const byte *q = file->segments + (size_t) i * BORDER_SEGMENT_SIZE;

  *a = MakeVec2(Borders_ReadFloat(q), Borders_ReadFloat(q + 4));
  *b = MakeVec2(Borders_ReadFloat(q + 8), Borders_ReadFloat(q + 12));
  *kind = q[16];
}
