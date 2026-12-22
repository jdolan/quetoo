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

#include "brush.h"
#include "bsp.h"
#include "polylib.h"

/**
 * @brief True if the winding would be crunched out of existence by vertex snapping: if it has
 * fewer than three edges of `ON_EPSILON`, or if it is thinner than `SPLIT_EPSILON`, measured as
 * its area over its longest edge. Points that lie on a line have no area, however far apart they
 * are, and a portal of them joins two leafs that meet only at an edge.
 */
bool WindingIsSmall(const Winding *w) {

  int32_t validEdges = 0;
  float longestEdge = 0.f;

  for (int32_t i = 0; i < w->numPoints; i++) {
    const float dist = Vec3_Distance(w->points[i], w->points[(i + 1) % w->numPoints]);
    if (dist >= ON_EPSILON) {
      validEdges++;
    }
    longestEdge = Maxf(longestEdge, dist);
  }

  if (validEdges < 3) {
    return true;
  }

  return Winding_Area(w) < longestEdge * SPLIT_EPSILON;
}

/**
 * @brief Returns true if the winding still has one of the points from basewinding for plane
 */
bool WindingIsLarge(const Winding *w) {

  for (int32_t i = 0; i < w->numPoints; i++) {
    for (int32_t j = 0; j < 3; j++)
      if (w->points[i].xyz[j] < -MAX_WORLD_COORD || w->points[i].xyz[j] > MAX_WORLD_COORD) {
        return true;
      }
  }
  return false;
}

/**
 * @brief Frees all windings allocated from the polylib memory pool.
 */
void FreeWindings(void) {
  Mem_FreeTag(MEM_TAG_POLYLIB);
}
