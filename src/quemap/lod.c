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

#include "bsp.h"
#include "lod.h"

/**
 * @brief The least cosine between a triangle's normal before and after a collapse. One that would turn farther has
 * folded over, or stands on edge.
 */
#define LOD_MIN_COSINE .25f

/**
 * @brief The least dot product of the normals, and the most distance between the texture coordinates, of vertexes at
 * one position that are taken for the same vertex.
 */
#define LOD_SAME_NORMAL .99f
#define LOD_SAME_ST (1.f / 65536.f)

/**
 * @brief The sum of the squared distances to a set of planes, each weighted by the area of its triangle.
 */
typedef struct {
  double a[10];
  double weight;
} Quadric;

/**
 * @brief A position of the mesh, which every vertex there shares.
 */
typedef struct {
  /**
   * @brief The vertex, as an index into the vertexes lump.
   */
  int32_t vertex;

  /**
   * @brief The first of the corners at this position, as an index into the mesh's corners, or -1.
   */
  int32_t corner;

  /**
   * @brief The planes of the triangles that this position has stood for.
   */
  Quadric quadric;

  /**
   * @brief True if the position must stay: it lies on the mesh's edge, where the next block's must meet it.
   */
  bool locked;

  /**
   * @brief True if the vertexes here differ by more than their position, so that none may be merged into it.
   */
  bool seam;

  /**
   * @brief The last pass that changed a triangle at this position.
   */
  int32_t pass;

  /**
   * @brief The last search that visited this position.
   */
  int32_t mark;
} LodPoint;

/**
 * @brief The merging of a point into one beside it.
 */
typedef struct {
  int32_t from, to;
  double cost;
} LodCollapse;

/**
 * @brief The mesh being simplified. A triangle is three corners in a row, each the index of a point, and is gone where
 * its first is -1. The corners at a point are linked by `next`.
 */
static struct {
  LodPoint *points;
  int32_t numPoints;
  int32_t *corners;
  int32_t *next;
  int32_t numCorners;
  int32_t mark;
  Vec3 origin;
} mesh;

/**
 * @return The position of a point.
 */
static inline Vec3 PointPosition(int32_t point) {
  return vertexes[mesh.points[point].vertex].position;
}

/**
 * @brief Adds a triangle's plane to a quadric. The positions are taken from an origin near the mesh, for precision.
 */
static void AddPlane(Quadric *q, const Vec3 normal, double dist, double weight) {

  const double p[4] = { normal.x, normal.y, normal.z, -dist };

  int32_t k = 0;
  for (int32_t i = 0; i < 4; i++) {
    for (int32_t j = i; j < 4; j++) {
      q->a[k++] += weight * p[i] * p[j] * (i == j ? 1. : 2.);
    }
  }

  q->weight += weight;
}

/**
 * @return The mean squared distance from the position to the quadric's planes.
 */
static double QuadricError(const Quadric *q, const Vec3 v) {

  const double p[4] = { v.x, v.y, v.z, 1. };

  double error = 0.;

  int32_t k = 0;
  for (int32_t i = 0; i < 4; i++) {
    for (int32_t j = i; j < 4; j++) {
      error += q->a[k++] * p[i] * p[j];
    }
  }

  return q->weight > 0. ? fmax(error, 0.) / q->weight : 0.;
}

/**
 * @brief Orders elements by the position of their vertexes, and then by index.
 */
static int VertexCmp(const void *a, const void *b) {

  const int32_t i = *(const int32_t *) a, j = *(const int32_t *) b;

  const int order = memcmp(&vertexes[i].position, &vertexes[j].position, sizeof(Vec3));
  return order ?: (i > j) - (i < j);
}

/**
 * @brief Orders collapses by cost, and then by point, so that a map always bakes the same.
 */
static int CollapseCmp(const void *a, const void *b) {

  const LodCollapse *c = a, *d = b;

  if (c->cost != d->cost) {
    return c->cost < d->cost ? -1 : 1;
  }

  return (c->from > d->from) - (c->from < d->from);
}

/**
 * @return True if the vertexes, at one position, are the same in every other way that shows.
 */
static bool SameVertex(const MapVertex *a, const MapVertex *b) {

  const Vec2 st = Vec2_Subtract(a->diffusemap, b->diffusemap);

  return fabsf(st.x) <= LOD_SAME_ST && fabsf(st.y) <= LOD_SAME_ST &&
    Vec3_Dot(a->normal, b->normal) >= LOD_SAME_NORMAL;
}

/**
 * @return The number of triangles that hold both points.
 */
static int32_t SharedTriangles(int32_t a, int32_t b) {

  int32_t count = 0;

  for (int32_t c = mesh.points[a].corner; c != -1; c = mesh.next[c]) {
    const int32_t *t = mesh.corners + c / 3 * 3;
    count += t[0] == b || t[1] == b || t[2] == b;
  }

  return count;
}

/**
 * @brief Builds the mesh of the triangles, with a point for each position.
 */
static void CreateMesh(const int32_t *elements, int32_t numElements) {

  int32_t *sorted = Mem_Malloc(numElements * sizeof(int32_t));
  memcpy(sorted, elements, numElements * sizeof(int32_t));
  qsort(sorted, numElements, sizeof(int32_t), VertexCmp);

  mesh.points = Mem_Malloc(numElements * sizeof(LodPoint));
  mesh.corners = Mem_Malloc(numElements * sizeof(int32_t));
  mesh.next = Mem_Malloc(numElements * sizeof(int32_t));
  mesh.numPoints = mesh.numCorners = mesh.mark = 0;

  // the point of each of the sorted vertexes, by which the corners find theirs
  int32_t *points = Mem_Malloc(numElements * sizeof(int32_t));

  for (int32_t i = 0; i < numElements; i++) {

    LodPoint *point = i ? mesh.points + mesh.numPoints - 1 : NULL;
    const MapVertex *v = vertexes + sorted[i];

    if (point == NULL || memcmp(&v->position, &vertexes[point->vertex].position, sizeof(Vec3))) {
      point = mesh.points + mesh.numPoints++;
      point->vertex = sorted[i];
      point->corner = -1;
    } else if (!SameVertex(v, vertexes + point->vertex)) {
      point->seam = point->locked = true;
    }

    points[i] = mesh.numPoints - 1;
  }

  mesh.origin = vertexes[elements[0]].position;

  for (int32_t i = 0; i < numElements; i += 3) {

    int32_t t[3];
    for (int32_t j = 0; j < 3; j++) {
      const int32_t *s = bsearch(elements + i + j, sorted, numElements, sizeof(int32_t), VertexCmp);
      assert(s);
      t[j] = points[s - sorted];
    }

    if (t[0] == t[1] || t[1] == t[2] || t[2] == t[0]) {
      continue;
    }

    const Vec3 a = Vec3_Subtract(PointPosition(t[0]), mesh.origin);
    const Vec3 b = Vec3_Subtract(PointPosition(t[1]), mesh.origin);
    const Vec3 c = Vec3_Subtract(PointPosition(t[2]), mesh.origin);

    const Vec3 cross = Vec3_Cross(Vec3_Subtract(b, a), Vec3_Subtract(c, a));
    const float area = Vec3_Length(cross);

    for (int32_t j = 0; j < 3; j++) {

      LodPoint *point = mesh.points + t[j];

      if (area > 0.f) {
        const Vec3 normal = Vec3_Scale(cross, 1.f / area);
        AddPlane(&point->quadric, normal, Vec3_Dot(normal, a), area);
      }

      mesh.corners[mesh.numCorners] = t[j];
      mesh.next[mesh.numCorners] = point->corner;
      point->corner = mesh.numCorners++;
    }
  }

  // an edge of one triangle alone is the mesh's own, or a hole's, and one of three or more is no surface's
  for (int32_t i = 0; i < mesh.numCorners; i++) {
    const int32_t a = mesh.corners[i], b = mesh.corners[i / 3 * 3 + (i + 1) % 3];
    if (SharedTriangles(a, b) != 2) {
      mesh.points[a].locked = mesh.points[b].locked = true;
    }
  }

  Mem_Free(points);
  Mem_Free(sorted);
}

/**
 * @return True if a point may merge into one beside it, with no triangle folded and the surface kept whole.
 */
static bool CanCollapse(int32_t from, int32_t to) {

  // the points beside both must be the two across the edge between them, or the surface would pinch
  const int32_t mark = ++mesh.mark;
  for (int32_t c = mesh.points[to].corner; c != -1; c = mesh.next[c]) {
    for (int32_t i = 0; i < 3; i++) {
      mesh.points[mesh.corners[c / 3 * 3 + i]].mark = mark;
    }
  }

  const int32_t counted = ++mesh.mark;
  int32_t shared = 0;

  for (int32_t c = mesh.points[from].corner; c != -1; c = mesh.next[c]) {

    const int32_t *t = mesh.corners + c / 3 * 3;
    const int32_t b = t[(c + 1) % 3], d = t[(c + 2) % 3];

    for (int32_t i = 0; i < 2; i++) {
      LodPoint *p = mesh.points + (i ? d : b);
      if (p->mark == mark && p != mesh.points + to && p != mesh.points + from) {
        p->mark = counted;
        shared++;
      }
    }

    if (b == to || d == to) {
      continue;
    }

    const Vec3 vb = PointPosition(b), vd = PointPosition(d);

    const Vec3 before = Vec3_Cross(Vec3_Subtract(vb, PointPosition(from)), Vec3_Subtract(vd, PointPosition(from)));
    const Vec3 after = Vec3_Cross(Vec3_Subtract(vb, PointPosition(to)), Vec3_Subtract(vd, PointPosition(to)));

    if (Vec3_Dot(before, after) <= LOD_MIN_COSINE * Vec3_Length(before) * Vec3_Length(after)) {
      return false;
    }
  }

  return shared == 2;
}

/**
 * @brief Merges a point into one beside it.
 */
static void Collapse(int32_t from, int32_t to, int32_t pass) {

  LodPoint *a = mesh.points + from, *b = mesh.points + to;

  for (int32_t c = a->corner, next; c != -1; c = next) {
    next = mesh.next[c];

    int32_t *t = mesh.corners + c / 3 * 3;

    for (int32_t i = 0; i < 3; i++) {
      mesh.points[t[i]].pass = pass;
    }

    if (t[0] == to || t[1] == to || t[2] == to) {

      // the triangle is gone: its other corners leave their points' lists
      for (int32_t i = 0; i < 3; i++) {
        const int32_t corner = c / 3 * 3 + i;
        if (corner != c) {
          int32_t *link = &mesh.points[t[i]].corner;
          while (*link != corner) {
            link = &mesh.next[*link];
          }
          *link = mesh.next[corner];
        }
      }

      t[0] = t[1] = t[2] = -1;
    } else {
      mesh.corners[c] = to;
      mesh.next[c] = b->corner;
      b->corner = c;
    }
  }

  a->corner = -1;

  for (size_t i = 0; i < lengthof(b->quadric.a); i++) {
    b->quadric.a[i] += a->quadric.a[i];
  }
  b->quadric.weight += a->quadric.weight;
}

/**
 * @brief Merges points into those beside them, the cheapest first, while the surface moves by no more than the error.
 */
static void SimplifyMesh(float error, int32_t *pass) {

  LodCollapse *collapses = Mem_Malloc(mesh.numPoints * sizeof(LodCollapse));

  while (true) {

    ++*pass;

    int32_t numCollapses = 0;
    for (int32_t i = 0; i < mesh.numPoints; i++) {

      const LodPoint *point = mesh.points + i;
      if (point->locked || point->corner == -1) {
        continue;
      }

      LodCollapse best = { .from = i, .to = -1, .cost = (double) error * error };

      for (int32_t c = point->corner; c != -1; c = mesh.next[c]) {

        // of a triangle's two other points, the one after is another triangle's one before
        const int32_t to = mesh.corners[c / 3 * 3 + (c + 1) % 3];
        if (mesh.points[to].seam) {
          continue;
        }

        const double cost = QuadricError(&point->quadric, Vec3_Subtract(PointPosition(to), mesh.origin));
        if (cost < best.cost && CanCollapse(i, to)) {
          best.to = to;
          best.cost = cost;
        }
      }

      if (best.to != -1) {
        collapses[numCollapses++] = best;
      }
    }

    qsort(collapses, numCollapses, sizeof(LodCollapse), CollapseCmp);

    // each is as it was weighed only while nothing beside it has changed in this pass
    int32_t collapsed = 0;
    for (int32_t i = 0; i < numCollapses; i++) {
      const LodCollapse *c = collapses + i;
      if (mesh.points[c->from].pass != *pass && mesh.points[c->to].pass != *pass) {
        Collapse(c->from, c->to, *pass);
        collapsed++;
      }
    }

    if (collapsed == 0) {
      break;
    }
  }

  Mem_Free(collapses);
}

/**
 * @brief Simplifies the triangles to each of the errors in turn, and calls the function with those that are left. The
 * triangles keep to the vertexes that they had, and to every one on their edge.
 * @param errors The most, in units, that the surface may move for each level, ascending.
 */
void SimplifyElements(const int32_t *elements, int32_t numElements, const float *errors, int32_t numErrors,
                      LodFunc func, void *data) {

  if (numElements == 0) {
    return;
  }

  CreateMesh(elements, numElements);

  int32_t *out = Mem_Malloc(numElements * sizeof(int32_t));
  int32_t pass = 0;

  for (int32_t i = 0; i < numErrors; i++) {

    SimplifyMesh(errors[i], &pass);

    int32_t numOut = 0;
    for (int32_t j = 0; j < mesh.numCorners; j++) {
      if (mesh.corners[j] != -1) {
        out[numOut++] = mesh.points[mesh.corners[j]].vertex;
      }
    }

    func(i, out, numOut, data);
  }

  Mem_Free(out);

  Mem_Free(mesh.points);
  Mem_Free(mesh.corners);
  Mem_Free(mesh.next);
}
