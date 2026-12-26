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
#include "map.h"

/**
 * @brief Split fragments smaller than this volume are discarded. A fragment is real geometry, so
 * only a numerically degenerate one is dropped; a larger bound would open pinholes along brush surfaces.
 */
#define SPLIT_MIN_VOLUME 0.001

static SDL_AtomicInt cActiveBrushes;

/**
 * @brief Allocates a new CSG brush with the given number of sides.
 */
CsgBrush *AllocBrush(int32_t numBrushSides) {

  CsgBrush *brush = Mem_TagMalloc(sizeof(CsgBrush), (MemTag) MEM_TAG_BRUSH);

  brush->brushSides = Mem_LinkMalloc(sizeof(MapBrushSide) * numBrushSides, brush);

  SDL_AddAtomicInt(&cActiveBrushes, 1);

  return brush;
}

/**
 * @brief Frees all side windings and the brush itself.
 */
void FreeBrush(CsgBrush *brush) {

  assert(brush);

  SDL_AddAtomicInt(&cActiveBrushes, -1);
  
  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    if (brush->brushSides[i].winding) {
      Winding_Free(brush->brushSides[i].winding);
    }
  }

  Mem_Free(brush);
}

/**
 * @brief Frees the entire linked list of brushes.
 */
void FreeBrushes(CsgBrush *brushes) {
  CsgBrush *next;

  for (; brushes; brushes = next) {
    next = brushes->next;
    FreeBrush(brushes);
  }
}

/**
 * @brief Returns the number of brushes in the linked list.
 */
size_t CountBrushes(const CsgBrush *brushes) {

  size_t i = 0;
  for (; brushes; brushes = brushes->next) {
    i++;
  }
  return i;
}

/**
 * @brief Duplicates the brush, the sides, and the windings.
 */
CsgBrush *CopyBrush(const CsgBrush *brush) {

  CsgBrush *copy = AllocBrush(brush->numBrushSides);

  copy->bounds = brush->bounds;
  copy->original = brush->original;
  copy->numBrushSides = brush->numBrushSides;

  memcpy(copy->brushSides, brush->brushSides, sizeof(MapBrushSide) * brush->numBrushSides);

  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    if (brush->brushSides[i].winding) {
      copy->brushSides[i].winding = Winding_Copy(brush->brushSides[i].winding);
    }
  }

  return copy;
}

/**
 * @brief Duplicates the brush list, in order.
 */
CsgBrush *CopyBrushes(const CsgBrush *brushes) {

  CsgBrush *head = NULL, *tail = NULL;

  for (const CsgBrush *brush = brushes; brush; brush = brush->next) {

    CsgBrush *copy = CopyBrush(brush);

    if (tail) {
      tail->next = copy;
    } else {
      head = copy;
    }

    tail = copy;
  }

  return head;
}

/**
 * @brief Sets the mins/maxs based on the windings
 */
static void SetBrushBounds(CsgBrush *brush) {

  brush->bounds = Box3_Null();

  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    const Winding *w = brush->brushSides[i].winding;
    if (w) {
      brush->bounds = Box3_Union(brush->bounds, Winding_Bounds(w));
    }
  }
}

/**
 * @brief Builds face windings for each side of the brush and computes the bounding box.
 */
static void MakeCsgBrushWindings(CsgBrush *brush) {

  MapBrushSide *side = brush->brushSides;
  for (int32_t i = 0; i < brush->numBrushSides; i++, side++) {

    WindingClipPlane clips[brush->numBrushSides];
    int32_t numClips = 0;

    const MapBrushSide *s = brush->brushSides;
    for (int32_t j = 0; j < brush->numBrushSides; j++, s++) {
      if (side == s) {
        continue;
      }
      const MapPlane *p = &planes[s->plane ^ 1];
      clips[numClips++] = (WindingClipPlane) { .normal = p->normal, .dist = p->dist };
    }

    const MapPlane *plane = &planes[side->plane];
    side->winding = Winding_ForPlaneClipped(plane->normal, plane->dist, clips, numClips, SIDE_EPSILON);

    assert(side->winding);
  }

  SetBrushBounds(brush);
}

/**
 * @brief Creates a new axial brush
 */
CsgBrush *BrushFromBounds(const Box3 bounds) {

  CsgBrush *b = AllocBrush(6);
  b->numBrushSides = 6;

  for (int32_t i = 0; i < 3; i++) {
    Vec3 normal = Vec3_Zero();

    normal.xyz[i] = 1.f;
    b->brushSides[i].plane = FindPlane(normal, bounds.maxs.xyz[i]);
    b->brushSides[i].surface = SURF_NODE;

    normal.xyz[i] = -1.f;
    b->brushSides[3 + i].plane = FindPlane(normal, -bounds.mins.xyz[i]);
    b->brushSides[3 + i].surface = SURF_NODE;
  }

  MakeCsgBrushWindings(b);
  return b;
}

/**
 * @brief Returns the approximate volume of the brush by summing tetrahedra to each face.
 */
float BrushVolume(CsgBrush *brush) {
  int32_t i;
  Vec3 corner;

  if (!brush) {
    return 0;
  }

  // grab the first valid point as the corner

  Winding *w = NULL;
  for (i = 0; i < brush->numBrushSides; i++) {
    w = brush->brushSides[i].winding;
    if (w) {
      break;
    }
  }
  if (!w) {
    return 0;
  }

  corner = w->points[0];

  // make tetrahedrons to all other faces

  float volume = 0.0;
  for (; i < brush->numBrushSides; i++) {
    w = brush->brushSides[i].winding;
    if (!w) {
      continue;
    }
    MapPlane *plane = &planes[brush->brushSides[i].plane];
    const float d = -(Vec3_Dot(corner, plane->normal) - plane->dist);
    const float area = Winding_Area(w);
    volume += d * area;
  }

  volume /= 3;
  return volume;
}

/**
 * @brief Whether a brush, or a node's volume, is a sliver, too thin for its windings to count as anything but
 * small: less than a unit of volume, or thinner than `ON_EPSILON`, its volume over its broadest side.
 * @details Planes that cross at a shallow angle, as the diagonals of a terrain's neighbouring cells do,
 * leave a sliver between them that spans a whole cell, and holds many units at a millimetre thick. A
 * node that is one loses all of its portals as small, and `SplitBrush` does not part one from a brush.
 */
bool BrushIsSliver(CsgBrush *brush) {

  const float v = BrushVolume(brush);
  if (v < 1.f) {
    return true;
  }

  float broadest = 0.f;
  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    const Winding *w = brush->brushSides[i].winding;
    if (w) {
      broadest = Maxf(broadest, Winding_Area(w));
    }
  }

  return v < broadest * ON_EPSILON;
}

/**
 * @brief Returns a side classification (`SIDE_FRONT`, `SIDE_BACK`, `SIDE_ON`, or `SIDE_BOTH`) for the brush relative to the given plane.
 */
int32_t BrushOnPlaneSide(const CsgBrush *brush, int32_t plane) {

  // if the brush actually uses the plane, we can tell the side for sure
  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    const int32_t p = brush->brushSides[i].plane;
    if (p == plane) {
      return SIDE_BACK | SIDE_ON;
    }
    if (p == (plane ^ 1)) {
      return SIDE_FRONT | SIDE_ON;
    }
  }

  const CollisionPlane tmp = Cm_Plane(planes[plane].normal, planes[plane].dist);

  return Cm_BoxOnPlaneSide(brush->bounds, &tmp);
}

/**
 * @brief Returns the plane-side classification of the brush and sets `numSplitSides` to the count of sides straddling the plane.
 */
int32_t BrushOnPlaneSideSplits(const CsgBrush *brush, int32_t plane, int32_t *numSplitSides) {

  *numSplitSides = 0;

  const int32_t s = BrushOnPlaneSide(brush, plane);
  if (s == SIDE_BOTH) {

    const MapPlane *p = planes + plane;
    const MapBrushSide *side = brush->brushSides;
    for (int32_t i = 0; i < brush->numBrushSides; i++, side++) {

      if (side->surface & SURF_BEVEL) {
        continue;
      }
      if (side->surface & SURF_NODE) {
        continue;
      }

      int32_t front = 0, back = 0;
      const Winding *w = side->winding;

      for (int32_t j = 0; j < w->numPoints; j++) {
        const double d = Vec3_Dot(w->points[j], p->normal) - p->dist;
        
        if (d > SIDE_EPSILON) {
          front++;
        }
        if (d < -SIDE_EPSILON) {
          back++;
        }
      }

      if (front && back) {
        (*numSplitSides)++;
      }
    }
  }

  return s;
}

/**
 * @brief Returns `SIDE_FRONT` or `SIDE_BACK` indicating which side of the plane contains most of the brush's vertices.
 */
static int32_t BrushMostlyOnSide(const CsgBrush *brush, const MapPlane *plane) {

  double max = 0.0;
  int32_t side = SIDE_FRONT;

  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    Winding *w = brush->brushSides[i].winding;
    if (!w) {
      continue;
    }
    for (int32_t j = 0; j < w->numPoints; j++) {
      const double d = Vec3_Dot(w->points[j], plane->normal) - plane->dist;
      if (d > max) {
        max = d;
        side = SIDE_FRONT;
      }
      if (-d > max) {
        max = -d;
        side = SIDE_BACK;
      }
    }
  }
  return side;
}

/**
 * @brief Generates two new brushes, leaving the original unchanged.
 */
void SplitBrush(const CsgBrush *brush, int32_t plane, CsgBrush **front, CsgBrush **back) {

  CsgBrush *cb[2];
  Winding *cw[2];

  *front = *back = NULL;
  const MapPlane *split = &planes[plane];

  // check all points
  double dFront = 0.0, dBack = 0.0;
  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    Winding *w = brush->brushSides[i].winding;
    if (!w) {
      continue;
    }
    for (int32_t j = 0; j < w->numPoints; j++) {
      const double d = Vec3_Dot(w->points[j], split->normal) - split->dist;
      if (d > dFront) {
        dFront = d;
      }
      if (d < dBack) {
        dBack = d;
      }
    }
  }
  if (dFront < SPLIT_EPSILON) {
    *back = CopyBrush(brush);
    return;
  }
  if (dBack > -SPLIT_EPSILON) {
    *front = CopyBrush(brush);
    return;
  }

  // create a new winding from the split plane

  WindingClipPlane clips[brush->numBrushSides];

  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    const MapPlane *p = &planes[brush->brushSides[i].plane ^ 1];
    clips[i] = (WindingClipPlane) { .normal = p->normal, .dist = p->dist };
  }

  Winding *w = Winding_ForPlaneClipped(split->normal, split->dist, clips, brush->numBrushSides, SIDE_EPSILON);

  if (!w || WindingIsSmall(w)) { // the brush isn't really split

    const int32_t side = BrushMostlyOnSide(brush, split);
    if (side == SIDE_FRONT) {
      *front = CopyBrush(brush);
    }
    if (side == SIDE_BACK) {
      *back = CopyBrush(brush);
    }
    return;
  }

  if (WindingIsLarge(w)) {
    if (brush->original) {
      Com_Warn("Splitting entity %d brush %d created a large winding\n", brush->original->entity, brush->original->brush);
    } else {
      Com_Warn("Splitting a node volume created a large winding\n");
    }
  }

  Winding *midWinding = w;

  // split it for real

  for (int32_t i = 0; i < 2; i++) {
    cb[i] = AllocBrush(brush->numBrushSides + 1);
    cb[i]->original = brush->original;
  }

  // split all the current windings

  for (int32_t i = 0; i < brush->numBrushSides; i++) {
    MapBrushSide *s = &brush->brushSides[i];
    Winding *w = s->winding;
    if (!w) {
      continue;
    }
    Winding_Split(w, split->normal, split->dist, SIDE_EPSILON, &cw[0], &cw[1]);
    for (int32_t j = 0; j < 2; j++) {
      if (!cw[j]) {
        continue;
      }

      MapBrushSide *cs = &cb[j]->brushSides[cb[j]->numBrushSides];
      cb[j]->numBrushSides++;
      *cs = *s;

      cs->winding = cw[j];
    }
  }

  // see if we have valid polygons on both sides
  for (int32_t i = 0; i < 2; i++) {
    SetBrushBounds(cb[i]);
    int32_t j;
    for (j = 0; j < 3; j++) {
      if (cb[i]->bounds.mins.xyz[j] < MIN_WORLD_COORD || cb[i]->bounds.maxs.xyz[j] > MAX_WORLD_COORD) {
        Com_Debug(DEBUG_ALL, "Invalid brush after clip\n");
        break;
      }
    }

    if (cb[i]->numBrushSides < 3 || j < 3) {
      FreeBrush(cb[i]);
      cb[i] = NULL;
    }
  }

  if (!(cb[0] && cb[1])) {
    if (!cb[0] && !cb[1]) {
      Com_Debug(DEBUG_ALL, "Split removed brush\n");
    } else {
      Com_Debug(DEBUG_ALL, "Split not on both sides\n");
    }
    if (cb[0]) {
      FreeBrush(cb[0]);
      *front = CopyBrush(brush);
    }
    if (cb[1]) {
      FreeBrush(cb[1]);
      *back = CopyBrush(brush);
    }
    return;
  }

  // add the mid winding to both sides
  for (int32_t i = 0; i < 2; i++) {
    MapBrushSide *cs = &cb[i]->brushSides[cb[i]->numBrushSides];
    cb[i]->numBrushSides++;

    cs->plane = plane ^ i ^ 1;
    cs->material = BSP_MATERIAL_NODE;
    cs->surface = SURF_NODE;

    if (i == 0) {
      cs->winding = Winding_Copy(midWinding);
    } else {
      cs->winding = midWinding;
    }
  }

  for (int32_t i = 0; i < 2; i++) {
    const float v1 = BrushVolume(cb[i]);
    if (v1 < SPLIT_MIN_VOLUME) {
      FreeBrush(cb[i]);
      cb[i] = NULL;
      Com_Debug(DEBUG_ALL, "Tiny volume after clip\n");
    }
  }

  *front = cb[0];
  *back = cb[1];
}
