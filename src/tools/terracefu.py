#!/usr/bin/env python3
"""Builds a painted city up in terraces: houses joined wall to wall down both sides of its streets, with yards behind.

  sceneryfu.py ... | terracefu.py --terrain IMAGE --city MASK --buildings MANIFEST | standinfu.py ... -o map.map
  terracefu.py --paint textures/aces/terraces.jpg

A terrace is one solid brush with a pitched roof, which aircraft strike and the BSP draws at any distance, its walls,
roof and gables mapped into the bands of one texture that `--paint` draws. The terraces of each square of the town are a
func_wall, whose model is its own: the ground is not cut along every building that meets it. It takes the place of every building that
sceneryfu stood in the city, whose models and hulls of clip it removes, so it runs before standinfu.py, which stands
the rest. A landmark, a church or a town hall, stays, and the terraces keep clear of it; `--landmark` stands one more
where it is asked for, on any building it lands on.

The streets are the terrain map's roads (red) inside the city mask (white). Each straight stretch gets terraces on
either side, as near the street as they fit, and none stands on a road, water, woods, another terrace or a building
that stays.
"""

import argparse
import math
import os
import random
import re
import sys

from mapfile import HULL, PLACES, Entity, add_pipe_arguments, brush_planes, brush_vertices, caulked, fmt, \
  read_piped_map, textured_face, write_map
import sceneryfu
from toolcommon import Extent, add_city_arguments, load_city_images, normal_map, save_picture, tiling_noise, \
  write_texture

TEXTURE = "aces/terraces"
PIXELS = 4096  # the texture's width and height
SPAN = 56.0  # the metres that its width, and height, cover
# the texture's bands from the top, each a height in metres: fronts of three storeys and of two, the backs, two roofs
# and the gable ends
BANDS = (("front3", 10.0), ("front2", 7.2), ("rear", 10.0), ("tile", 6.5), ("slate", 6.5), ("gable", 15.8))
PLINTH = 1.0  # the stone below a wall's ground floor, which the slope of the ground shows more of or less
SKIRT = 14.0  # how far below a design's ground floor its walls go, of which the PLINTH is the stone of the texture and the rest is stretched
STOREYS = {3: 9.0, 2: 6.2}  # a house's wall, up to its eaves, by its storeys
PITCH = math.radians(38)
DEPTH = (8.0, 10.0)  # no deeper than its roof's band covers
LENGTH = (14.0, 34.0)
SHORTEST = 8.0
SETBACKS = tuple(range(3, 13))  # from a street's middle to a terrace's front, the nearest first
CELL = 1.0  # the grid on which the free ground is kept
FIELD_MARGIN = 100.0  # how far about an aerodrome's field nothing stands
SQUARE = 500.0  # the width of the town's squares, each with a func_wall of terraces and a model of cobbles and walls
COBBLE_PIXELS = 1024
COBBLE_SPAN = 4.0  # the metres that its width, and height, cover in a street
WALL_SPAN = 8.0  # and in a wall, whose stones are larger
CARRIAGE = 7.0  # a street's cobbled width
KERB = 0.2  # how far above the ground the cobbles lie, so that the ground does not show through them from afar
WALL = (1.8, 0.4)  # a yard wall's height and thickness
YARDS = (12.0, 9.0, 6.0)  # how deep a back yard is, the deepest that is free
PARTS = 16.0  # about how far apart the walls stand that part one yard from the next
CLUMPS = 22.0  # the spacing of the places where a clump of trees may stand
CLUMP = 3.0  # a clump's radius, in the trees' mask
TREE_PIXELS = 4096  # the trees' mask's width and height, over the ground's extent
SQUARE_MODEL = re.compile(r"m?\d+_m?\d+\.obj")  # a square's model, named by its column and row
# the terraces' colours' saturation, and their contrast about the texture's mean, over how the fronts and roofs are
# drawn (Jay's choice)
RICHNESS = (1.3, 1.15)
# what the atlas's specular maps hold: the reflectance of stone, clay, slate, plaster and paint alike, 0.04 linear as 8 bits, and a
# gloss to each surface, which the material's SPECULARITY turns into the sharpness of its highlight
REFLECTANCE = 56
SPECULARITY = 2.0
GLOSS = {"wall": 0.12, "tile": 0.15, "slate": 0.3, "frame": 0.35, "glass": 0.9, "cobbles": 0.1}


class TerraceError(ValueError):
  pass


def band(name: str):
  """A band's top and height in the texture, in texels."""
  top = 0.0
  for key, height in BANDS:
    if key == name:
      return top * PIXELS / SPAN, height * PIXELS / SPAN
    top += height
  raise KeyError(name)


def terrace(origin, along, out, length, depth, base, eave, faces, offset, texture=TEXTURE, drawn=True):
  """A terrace's brush. `origin` is the middle of one end, `along` the unit vector down its length, `out` the one that
  its front faces; `base` and `eave` are heights, `faces` names the bands of its front, back and roof, and `offset` is
  where its pattern starts along the texture, in texels. A brush that is not `drawn` is caulk all over: a solid for aircraft
  to strike, under a model that is drawn instead."""
  import numpy as np
  o = np.array([origin[0], origin[1], 0.0])
  a = np.array([along[0], along[1], 0.0])
  f = np.array([out[0], out[1], 0.0])
  z = np.array([0.0, 0.0, 1.0])
  front, back, roof, storeys = faces
  sin, cos = math.sin(PITCH), math.cos(PITCH)
  ridge = eave + depth / 2 * math.tan(PITCH)
  texel = SPAN / PIXELS
  centre = o + a * length / 2 + z * (base + eave) / 2
  lines = []

  def face(normal, through, u=None, v=None, su=0.0, sv=0.0):
    at = centre - (normal @ centre - normal @ through) * normal  # the point of the face's plane abreast of the middle
    lines.append(caulked(normal, at) if u is None or not drawn else textured_face(normal, at, texture, u, v, su, sv, texel))

  # a wall's eaves lie at the top of its band, but that a back of two storeys takes the lower part of a band of three
  def wall(normal, name, height, start):
    top, rows = band(name)
    spare = rows * texel - PLINTH - height
    face(normal, o + normal * depth / 2, a, -z, start, top + (spare + eave) / texel)

  wall(f, front, STOREYS[storeys], offset)
  wall(-f, back, STOREYS[storeys], offset + PIXELS // 2)
  top, _ = band("gable")
  face(a, o + a * length, f, -z, offset, top + ridge / texel)
  face(-a, o, f, -z, offset + PIXELS // 3, top + ridge / texel)
  top, _ = band(roof)
  for side in (f, -f):
    down = side * cos - z * sin
    face(side * sin + z * cos, o + side * depth / 2 + z * eave, a, down, offset, top - ((o + z * ridge) @ down) / texel)
  face(-z, o + z * base)
  return lines


def clip(polygon, outline, least=0.5):
  """What of the convex `polygon` lies within the convex, counterclockwise `outline`, its corners too near one another
  or on one line dropped; nothing where less than `least` square metres are left, half a one by default."""
  for (ax, ay), (bx, by) in zip(outline, outline[1:] + outline[:1]):
    side = lambda p: (bx - ax) * (p[1] - ay) - (by - ay) * (p[0] - ax)
    out = []
    for p, q in zip(polygon, polygon[1:] + polygon[:1]):
      sp, sq = side(p), side(q)
      if sp >= 0:
        out.append(p)
      if (sp >= 0) != (sq >= 0):
        t = sp / (sp - sq)
        out.append((p[0] + t * (q[0] - p[0]), p[1] + t * (q[1] - p[1])))
    polygon = out
    if len(polygon) < 3:
      return []
  kept = []
  for p in polygon:
    if not kept or math.dist(p, kept[-1]) > 0.1:
      kept.append(p)
  if len(kept) > 1 and math.dist(kept[0], kept[-1]) <= 0.1:
    kept.pop()
  i = 0
  while len(kept) > 2 and i < len(kept):
    a, b, c = kept[i - 1], kept[i], kept[(i + 1) % len(kept)]
    if abs((b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])) < 0.05 * math.dist(a, c):
      del kept[i]
      i = 0
    else:
      i += 1
  area = sum(p[0] * q[1] - q[0] * p[1] for p, q in zip(kept, kept[1:] + kept[:1])) / 2
  return kept if len(kept) > 2 and area > least else []


def ground_tops(world):
  """The tops of the ground's brushes, those textured <map>/ground: each as its outline, counterclockwise, and its
  plane."""
  for lines in world.brushes:
    if not any("/ground " in line for line in lines):
      continue
    planes = brush_planes(lines)
    corners = brush_vertices(planes)
    for p in planes:
      nx, ny, nz = p.normal
      if nz > 0.5 and p.texture.endswith("/ground"):
        on = {(round(x, 3), round(y, 3)) for x, y, z in corners if abs(nx * x + ny * y + nz * z - p.dist) < 1e-2}
        cx, cy = sum(c[0] for c in on) / len(on), sum(c[1] for c in on) / len(on)
        yield sorted(on, key=lambda c: math.atan2(c[1] - cy, c[0] - cx)), (p.normal, p.dist)


class Facets:
  """The ground's tops, `ground_tops`' outlines and planes, indexed by the 64 units' cells they cover, so that the facets near a
  strip are found without a look at the rest."""

  CELL = 64

  def __init__(self, tops):
    self.near = {}
    for outline, plane in tops:
      xs, ys = [p[0] for p in outline], [p[1] for p in outline]
      for i in range(int(min(xs) // self.CELL), int(max(xs) // self.CELL) + 1):
        for j in range(int(min(ys) // self.CELL), int(max(ys) // self.CELL) + 1):
          self.near.setdefault((i, j), []).append((outline, plane))

  def under(self, polygon):
    """The facets whose cells the polygon's corners span, each once: (outline, plane)."""
    xs, ys = [c[0] for c in polygon], [c[1] for c in polygon]
    found = {}
    for i in range(int(min(xs) // self.CELL), int(max(xs) // self.CELL) + 1):
      for j in range(int(min(ys) // self.CELL), int(max(ys) // self.CELL) + 1):
        for outline, plane in self.near.get((i, j), ()):
          found[id(outline)] = outline, plane
    return list(found.values())


def lift(p, plane, height):
  """The point of the plane (its normal and distance) over the point `p`, `height` above it."""
  (nx, ny, nz), dist = plane
  return p[0], p[1], (dist - nx * p[0] - ny * p[1]) / nz + height


def pave(segments, tops):
  """Lays each street's cobbles on the ground: a strip CARRIAGE wide, cut along the ground's own facets, so that it lies
  flat on each. Where streets cross, the pieces lie in one plane with one pattern, which shows no seam. Returns each
  piece's corners, KERB above the ground."""
  facets = Facets(tops)
  pieces = []
  half = CARRIAGE / 2
  for p, q in segments:
    length = math.dist(p, q)
    ux, uy = (q[0] - p[0]) / length, (q[1] - p[1]) / length
    a, b = (p[0] - ux * half / 2, p[1] - uy * half / 2), (q[0] + ux * half / 2, q[1] + uy * half / 2)
    strip = [(a[0] + uy * half, a[1] - ux * half), (b[0] + uy * half, b[1] - ux * half),
             (b[0] - uy * half, b[1] + ux * half), (a[0] - uy * half, a[1] + ux * half)]
    for outline, plane in facets.under(strip):
      piece = clip(strip, outline)
      if piece:
        pieces.append([lift(c, plane, KERB) for c in piece])
  return pieces


def wall(a, b, ground):
  """A wall from `a` to `b` that stands on the ground at its ends, as its faces, each with the way it faces; none where
  there is no ground. Its ends, which are hardly ever seen, have none."""
  length = math.dist(a, b)
  under = [ground.at(*a), ground.at(*b)]
  if length < 1 or not all(under):
    return []
  height, width = WALL
  nx, ny = (b[1] - a[1]) / length, -(b[0] - a[0]) / length
  low = min(under[0][0], under[1][0]) - 0.3  # sunk, so that no ground that dips between its ends shows beneath it
  za, zb = under[0][0] + height, under[1][0] + height
  faces = []
  for side in (1, -1):
    ox, oy = nx * side * width / 2, ny * side * width / 2
    faces.append(([(a[0] + ox, a[1] + oy, low), (b[0] + ox, b[1] + oy, low), (b[0] + ox, b[1] + oy, zb), (a[0] + ox, a[1] + oy, za)],
                  (nx * side, ny * side, 0.0)))
  ox, oy = nx * width / 2, ny * width / 2
  faces.append(([(a[0] + ox, a[1] + oy, za), (b[0] + ox, b[1] + oy, zb), (b[0] - ox, b[1] - oy, zb), (a[0] - ox, a[1] - oy, za)],
                (0.0, 0.0, 1.0)))
  return faces


def stands_on(segments, a, b, near=1.0):
  """True if one of the `segments` runs by both `a` and `b`, so that a wall between them is there already."""
  def off(p, s, e):
    dx, dy = e[0] - s[0], e[1] - s[1]
    t = max(0.0, min(1.0, ((p[0] - s[0]) * dx + (p[1] - s[1]) * dy) / (dx * dx + dy * dy or 1.0)))
    return math.hypot(p[0] - s[0] - t * dx, p[1] - s[1] - t * dy)

  return any(off(a, s, e) < near and off(b, s, e) < near for s, e in segments)


def wall_in(grid, terraces, ground):
  """Walls a back yard in behind each terrace that has room for one, on every side but the house's: a wall along its far
  end, one at each side and others that part a long yard in two or more; returns their faces. Where two yards meet, the
  wall between them stands once."""
  segments = []
  for start, along, away, length, depth in terraces:
    back = (start[0] + away[0] * depth, start[1] + away[1] * depth)
    for yard in YARDS:
      clear_of_house = (back[0] + away[0], back[1] + away[1])
      if not grid.clear(clear_of_house, along, away, length, yard - 1):
        continue
      grid.take(clear_of_house, along, away, length, yard - 1)

      def at(u, w):
        return back[0] + along[0] * u + away[0] * w, back[1] + along[1] * u + away[1] * w

      parts = max(1, round(length / PARTS))
      walls = [(at(0, yard), at(length, yard))] + \
          [(at(length * k / parts, 0), at(length * k / parts, yard)) for k in range(parts + 1)]
      for a, b in walls:
        if not stands_on(segments, a, b):
          segments.append((a, b))
      break
  return [face for a, b in segments for face in wall(a, b, ground)]


def write_models(directory: str, pieces, walls, seed: int = 1916):
  """Writes the streets' cobbles and the yards' walls as models under `directory`, a game data's models/... directory,
  one to each SQUARE of the town that has any, with the cobbles' material and textures beside them. A square's model
  that an earlier run wrote there, and that this one does not, is removed, and nothing else is. Returns their entities,
  each standing at its square's middle."""
  at = os.path.abspath(directory).replace(os.sep, "/")
  if "/models/" not in at:
    raise TerraceError(f"{directory} is not under a game data's models/")
  name = at[at.index("/models/") + 1:]
  os.makedirs(directory, exist_ok=True)
  first = f"usemtl {name[len('models/'):]}/cobbles"  # how each of them begins, by which it is known as this one's
  for old in os.listdir(directory):
    if SQUARE_MODEL.fullmatch(old):
      with open(os.path.join(directory, old), errors="replace") as f:
        ours = f.readline().rstrip("\n") == first
      if ours:
        os.remove(os.path.join(directory, old))

  squares = {}

  def add(corners, normal, span):
    key = (int(math.floor(corners[0][0] / SQUARE)), int(math.floor(corners[0][1] / SQUARE)))
    squares.setdefault(key, []).append((corners, normal, span))

  for piece in pieces:
    add(piece, (0.0, 0.0, 1.0), COBBLE_SPAN)
  for corners, normal in walls:
    add(corners, normal, WALL_SPAN)

  entities = []
  for (i, j), faces in sorted(squares.items()):
    cx, cy = (i + 0.5) * SQUARE, (j + 0.5) * SQUARE
    lines = [first]
    index = 0
    for corners, normal, span in faces:
      nx, ny, nz = normal
      if nz > 0.5:  # a top, or the ground: its pattern lies as the world does, so that pieces that overlap agree
        uv = [(x / span, y / span) for x, y, z in corners]
        a, b, c = corners[0], corners[1], corners[2]
        u, v = [b[k] - a[k] for k in range(3)], [c[k] - a[k] for k in range(3)]
        n = (u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0])
        length = math.hypot(*n)
        nx, ny, nz = (k / length * (1 if n[2] > 0 else -1) for k in n)
      else:
        uv = [((y * nx - x * ny) / span, z / span) for x, y, z in corners]
      # aces's models wind clockwise, seen from the way they face
      a, b, c = corners[0], corners[1], corners[2]
      u, v = [b[k] - a[k] for k in range(3)], [c[k] - a[k] for k in range(3)]
      turn = (u[1] * v[2] - u[2] * v[1]) * nx + (u[2] * v[0] - u[0] * v[2]) * ny + (u[0] * v[1] - u[1] * v[0]) * nz
      order = range(len(corners)) if turn < 0 else range(len(corners) - 1, -1, -1)
      low = min(z for x, y, z in corners)
      for k in order:
        x, y, z = corners[k]
        # a wall's foot is shaded, as the light there is: the colour of a vertex is how open it is. The loader takes y
        # for up, and centimetres are fine enough
        shade = " 0.55 0.55 0.55" if abs(normal[2]) < 0.5 and z <= low + 0.01 else ""
        lines.append(f"v {x - cx:.2f} {z:.2f} {y - cy:.2f}{shade}")
        lines.append(f"vt {uv[k][0]:.3f} {uv[k][1]:.3f}")
      lines.append(f"vn {fmt(nx, PLACES)} {fmt(nz, PLACES)} {fmt(ny, PLACES)}")
      normals = sum(1 for line in lines if line.startswith("vn "))
      for k in range(1, len(corners) - 1):
        lines.append("f " + " ".join(f"{index + m + 1}/{index + m + 1}/{normals}" for m in (0, k, k + 1)))
      index += len(corners)
    model = f"{i}_{j}".replace("-", "m")
    with open(os.path.join(directory, f"{model}.obj"), "w") as f:
      f.write("\n".join(lines) + "\n")
    origin = f"{fmt(cx, PLACES)} {fmt(cy, PLACES)} 0"
    entities.append(Entity({"classname": "misc_model", "model": f"{name}/{model}.obj", "origin": origin,
                            "angles": "0 0 0"}))

  paint_cobbles(os.path.join(directory, "cobbles.jpg"), seed)
  with open(os.path.join(directory, "cobbles.mat"), "w") as f:
    f.write(f"{{\n\tdiffusemap {name[len('models/'):]}/cobbles\n\troughness 1.5\n\tspecularity {SPECULARITY:g}\n}}\n")
  return entities


def clumps(grid, bounds, rng):
  """A mask over the ground's extent of the clumps of trees that stand in the city's open ground, clear of its streets
  and houses, white where they grow."""
  import numpy as np
  from scipy import ndimage
  free = ndimage.binary_erosion(~grid.blocked, iterations=int(CLUMP / CELL))
  mask = np.zeros((TREE_PIXELS, TREE_PIXELS), np.uint8)
  extent = Extent(bounds, mask.shape)
  reach = int(CLUMP / min(extent.dx, extent.dy)) + 1
  step = int(CLUMPS / CELL)
  count = 0
  for i in range(0, free.shape[0], step):
    for j in range(0, free.shape[1], step):
      a, b = i + rng.randrange(step), j + rng.randrange(step)
      if a >= free.shape[0] or b >= free.shape[1] or not free[a, b]:
        continue
      x, y = grid.x0 + (b + 0.5) * CELL, grid.y1 - (a + 0.5) * CELL
      col, row = (round(v) for v in extent.pixel(x, y))
      for r in range(max(row - reach, 0), min(row + reach + 1, TREE_PIXELS)):
        for c in range(max(col - reach, 0), min(col + reach + 1, TREE_PIXELS)):
          at_x, at_y = extent.world(c, r)
          if math.hypot(at_x - x, at_y - y) <= CLUMP:
            mask[r, c] = 255
      count += 1
  return mask, count


class Grid:
  """The free ground of the city, on a grid of CELL over its bounds."""

  def __init__(self, terrain, city, bounds):
    import numpy as np
    from scipy import ndimage
    extent = Extent(bounds, city.shape)
    rows, cols = np.nonzero(city)
    if not len(rows):
      raise TerraceError("the city mask is empty")
    wx, wy = extent.world(cols, rows)
    self.x0, self.y1 = wx.min() - 40, wy.max() + 40
    w, h = int((wx.max() + 40 - self.x0) / CELL) + 1, int((self.y1 - (wy.min() - 40)) / CELL) + 1
    gx = self.x0 + (np.arange(w) + 0.5) * CELL
    gy = self.y1 - (np.arange(h) + 0.5) * CELL
    col, row = extent.pixel(gx, gy)
    at = np.meshgrid(row, col, indexing="ij")
    sample = lambda image: ndimage.map_coordinates(image, at, order=1, mode="nearest")
    self._sample = sample
    outside = sample(city.astype(np.float32)) < 0.5
    hard = np.zeros_like(outside)
    for channel, level in ((0, 0.5), (1, 0.5), (2, 0.35)):
      hard |= sample(terrain[..., channel].astype(np.float32) / 255) > level
    self.blocked = outside | hard
    self.soft = outside & ~hard  # what only the city's edge blocks: the docks may stand there

  def points(self, origin, along, away, length, depth, margin, step):
    """The grid's cells under the rectangle that runs `length` from `origin` and `depth` away from it, or None where it
    leaves the grid."""
    import numpy as np
    u = np.linspace(margin, length - margin, max(2, int(length / step) + 1))
    w = np.linspace(margin, depth - margin, max(2, int(depth / step) + 1))
    u, w = np.meshgrid(u, w)
    x = origin[0] + along[0] * u + away[0] * w
    y = origin[1] + along[1] * u + away[1] * w
    i = ((self.y1 - y) / CELL).astype(int).ravel()
    j = ((x - self.x0) / CELL).astype(int).ravel()
    if i.min() < 0 or j.min() < 0 or i.max() >= self.blocked.shape[0] or j.max() >= self.blocked.shape[1]:
      return None
    return i, j

  def field(self, image):
    """An image over the city's extent, sampled on the grid's cells, bilinearly."""
    import numpy as np
    return self._sample(np.asarray(image, dtype=np.float32))

  def bar(self, x0, y0, x1, y1):
    """Takes what of the grid lies in the box, which may reach beyond it."""
    i0, i1 = max(int((self.y1 - y1) / CELL), 0), max(int((self.y1 - y0) / CELL) + 1, 0)
    j0, j1 = max(int((x0 - self.x0) / CELL), 0), max(int((x1 - self.x0) / CELL) + 1, 0)
    self.blocked[i0:i1, j0:j1] = True
    self.soft[i0:i1, j0:j1] = False

  def bar_strip(self, a, b, half):
    """Takes the cells that any part of lies within `half` of the straight from `a` to `b`, as far as the grid goes."""
    import numpy as np
    x0, x1 = min(a[0], b[0]) - half, max(a[0], b[0]) + half
    y0, y1 = min(a[1], b[1]) - half, max(a[1], b[1]) + half
    i0, i1 = max(int((self.y1 - y1) / CELL), 0), min(int((self.y1 - y0) / CELL) + 1, self.blocked.shape[0])
    j0, j1 = max(int((x0 - self.x0) / CELL), 0), min(int((x1 - self.x0) / CELL) + 1, self.blocked.shape[1])
    if i0 >= i1 or j0 >= j1:
      return
    i, j = np.mgrid[i0:i1, j0:j1]
    x, y = self.x0 + (j + 0.5) * CELL, self.y1 - (i + 0.5) * CELL
    dx, dy = b[0] - a[0], b[1] - a[1]
    t = np.clip(((x - a[0]) * dx + (y - a[1]) * dy) / max(dx * dx + dy * dy, 1e-9), 0.0, 1.0)
    near = np.hypot(x - (a[0] + t * dx), y - (a[1] + t * dy)) <= half + CELL * math.sqrt(0.5)
    self.blocked[i0:i1, j0:j1] |= near
    self.soft[i0:i1, j0:j1] &= ~near

  def clear(self, *rectangle):
    cells = self.points(*rectangle, 0.3, 0.8)
    return cells is not None and not self.blocked[cells].any()

  def take(self, *rectangle):
    cells = self.points(*rectangle, 0.0, 0.5)
    if cells is not None:
      self.blocked[cells] = True
      self.soft[cells] = False


def streets(roads, bounds):
  """The straight stretches of the roads, as pairs of points: the middles of the painted roads, simplified."""
  import numpy as np
  from skimage.measure import approximate_polygon
  from skimage.morphology import skeletonize
  extent = Extent(bounds, roads.shape)
  skeleton = skeletonize(roads)
  pixels = {(int(r), int(c)) for r, c in zip(*np.nonzero(skeleton))}

  def beside(p):
    r, c = p
    near = [(r + dr, c + dc) for dr, dc in ((-1, 0), (1, 0), (0, -1), (0, 1))]
    near += [(r + dr, c + dc) for dr in (-1, 1) for dc in (-1, 1)
             if (r + dr, c) not in pixels and (r, c + dc) not in pixels]  # a corner, where no side leads to it
    return [q for q in near if q in pixels]

  joins = {p: beside(p) for p in pixels}
  walked, chains = set(), []

  def walk(start, step):
    chain = [start, step]
    walked.add(frozenset((start, step)))
    while len(joins[chain[-1]]) == 2:
      a, b = joins[chain[-1]]
      after = a if b == chain[-2] else b
      if frozenset((chain[-1], after)) in walked:
        break
      walked.add(frozenset((chain[-1], after)))
      chain.append(after)
    chains.append(chain)

  for ends in (True, False):  # from the crossings and ends first, then what closes on itself
    for p in sorted(pixels):
      if ends == (len(joins[p]) != 2):
        for q in joins[p]:
          if frozenset((p, q)) not in walked:
            walk(p, q)
  out = []
  for chain in chains:
    line = approximate_polygon(np.array(chain, dtype=float), 1.2)
    points = [extent.world(c, r) for r, c in line]
    out += [(p, q) for p, q in zip(points, points[1:]) if math.dist(p, q) > 1]
  return out


def street_sites(grid, segments, rng, *, setbacks, shortest, miss, draw, sizes, gap):
  """Walks the segments, the longest first, down each of their sides, and yields where a terrace fits along them, as
  (start, along, away, side, long, depth, choice): where its front's run begins, the unit vectors along that run and away
  from the street, which side of the street it is on, and the terrace's length and depth. The caller stands it, and takes
  its ground from `grid`.

  Each try, `draw()` makes a wish, with `rng`'s numbers, and `sizes(wish)` lists the (long, depth, choice) to try for it,
  the best first, at each of the `setbacks` from the street in turn. A try that fits none moves `miss` metres on. After a
  terrace, `gap()` is the way through to the yards that is left at times; no terrace is shorter than `shortest`."""
  for p, q in sorted(segments, key=lambda s: -math.dist(*s)):
    length = math.dist(p, q)
    along = ((q[0] - p[0]) / length, (q[1] - p[1]) / length)
    for side in (1, -1):
      away = (-along[1] * side, along[0] * side)
      t = rng.uniform(0, 3)
      while t < length - shortest / 2:
        wish = draw()
        found = None
        for setback in setbacks:
          start = (p[0] + along[0] * t + away[0] * setback, p[1] + along[1] * t + away[1] * setback)
          for long, depth, choice in sizes(wish):
            if t + long <= length + 4 and grid.clear(start, along, away, long, depth):
              found = start, long, depth, choice
              break
          if found:
            break
        if not found:
          t += miss
          continue
        start, long, depth, choice = found
        yield start, along, away, side, long, depth, choice
        t += long + gap()


def lay(grid, segments, ground, rng, stood=None, designs=None):
  """Stands terraces along the segments, the longest first; returns their brushes. Each one's place is added to
  `stood`: the middle and the run of its front, the way to its back, its length and its depth.

  With `designs`, a list, each terrace is one of the designs of `terraced` (its houses, storeys and roof), built to fit
  them, and its brush is a solid that is not drawn: the design's model, which the client game draws where the list that
  is made from `designs` says, is its look. Each one's record, (x, y, z, along, away, design), is added to `designs`."""
  brushes = []

  def draw():
    return rng.uniform(*DEPTH), rng.uniform(*LENGTH)

  def sizes(wish):
    depth, long = wish
    if designs is not None:
      import terraced
      # every whole number of houses from the wish's down to one, the best first: a length that fits none is no gap
      most = min(max(round(long / terraced.HOUSE), terraced.HOUSES[0]), terraced.HOUSES[1])
      return [(h * terraced.HOUSE, terraced.DEPTH, None) for h in range(most, terraced.HOUSES[0] - 1, -1)]
    return [(max(SHORTEST, v), depth, None) for v in (long, long * 0.6, SHORTEST)]

  def gap():  # mostly wall to wall, at times a way through to the yards
    return 3 if rng.random() < 0.2 else 0

  sites = street_sites(grid, segments, rng, setbacks=SETBACKS, shortest=SHORTEST, miss=4, draw=draw, sizes=sizes, gap=gap)
  for start, along, away, side, long, depth, _ in sites:
    ends = [start, (start[0] + along[0] * long, start[1] + along[1] * long)]
    corners = ends + [(e[0] + away[0] * depth, e[1] + away[1] * depth) for e in reversed(ends)]
    if side < 0:
      corners.reverse()
    low = ground.lowest([(round(x, 3), round(y, 3)) for x, y in corners])
    under = [ground.at(*c) for c in corners]
    under = [hit[0] for hit in under if hit]
    if low is not None and under:
      storeys = 3 if rng.random() < 0.4 else 2
      middle = (start[0] + away[0] * depth / 2, start[1] + away[1] * depth / 2)
      roof = "tile" if rng.random() < 0.65 else "slate"
      faces = (f"front{storeys}", "rear", roof, storeys)
      offset = rng.randrange(PIXELS)
      brushes.append(terrace(middle, along, (-away[0], -away[1]), long, depth, math.floor(low - 1),
                             max(under) + STOREYS[storeys], faces, offset, drawn=designs is None))
      if designs is not None:
        import terraced
        designs.append((middle[0] + along[0] * long / 2, middle[1] + along[1] * long / 2, max(under), along, away, terraced.design(round(long / terraced.HOUSE), storeys, roof, rng.randrange(terraced.VARIANTS))))
      grid.take(start, along, away, long, depth)
      if stood is not None:
        stood.append((start, along, away, long, depth))
  return brushes


def build(entities, terrain, city, manifest, seed=1916, landmarks=(), fields=(), margin=FIELD_MARGIN,
          keep_out=(), cobbles=False, walls=False, trees=None, models=None, terrace_list=None):
  """Takes the city's buildings out of the map and stands its terraces, cobbles its streets if `cobbles`, walls its
  back yards if `walls`, both as models that it writes under `models`, and writes to `trees` the mask of its clumps of
  trees. With `terrace_list`, a path under the game data's charts/, the terraces are designs that the client game draws from that
  list, their models written under `models`, and the map's brushes for them are solids that are not drawn. Returns
  (buildings removed, terraces, the street's length)."""
  world = entities[0]
  if world.classname != "worldspawn":
    raise TerraceError("the map does not begin with its worldspawn, which holds the terraces")
  ground = sceneryfu.Ground(entities)
  bounds = ground.bounds
  extent = Extent(bounds, city.shape)

  def in_city(x, y):
    at = extent.nearest(x, y)
    return bool(at and city[at])

  by_model = {b.model: b for b in manifest}
  by_name = {b.name: b for b in manifest}
  reach = lambda building: max(building.depth, building.width) / 2 + 2
  placed = []
  for name, x, y, yaw in landmarks:
    building = by_name.get(name) or by_model.get(name)
    if not building:
      raise TerraceError(f"the manifest holds no landmark {name}")
    placed.append((building, float(x), float(y), float(yaw)))

  kept, removed, staying = [], 0, []
  for e in entities:
    building = by_model.get(e.keys.get("model")) if e.classname == "misc_model" else None
    if building:
      x, y = (float(v) for v in e.keys["origin"].split()[:2])
      landmark = building.category in sceneryfu.LANDMARKS
      if (in_city(x, y) and not landmark) or any(math.hypot(x - a, y - b_) < reach(b) + reach(building) - 4
                                                  for b, a, b_, _ in placed):
        removed += 1
        continue
      staying.append((x, y, reach(building)))
    kept.append(e)
  for building, x, y, yaw in placed:
    hit = ground.at(x, y)
    if not hit:
      raise TerraceError(f"no ground under the landmark {building.name} at {x:g} {y:g}")
    origin = f"{fmt(x, PLACES)} {fmt(y, PLACES)} {fmt(round(hit[0], 2), PLACES)}"
    kept.append(Entity({"classname": "misc_model", "model": building.model, "origin": origin,
                        "angles": f"0 {fmt(yaw, PLACES)} 0"}))
    staying.append((x, y, reach(building)))
  entities[:] = kept

  def centre(lines):
    corners = brush_vertices(brush_planes(lines))
    return sum(c[0] for c in corners) / len(corners), sum(c[1] for c in corners) / len(corners)

  world.brushes = [b for b in world.brushes if not (any(f" {HULL} " in line for line in b) and in_city(*centre(b)))]

  grid = Grid(terrain, city, bounds)
  for x, y, r in staying:
    grid.bar(x - r, y - r, x + r, y + r)
  for x0, y0, x1, y1 in fields:
    grid.bar(x0 - margin, y0 - margin, x1 + margin, y1 + margin)
  for x, y, r in keep_out:
    grid.bar(x - r, y - r, x + r, y + r)
  import numpy as np
  across = np.asarray(terrain[..., 0]) > 127
  mask = city
  if across.shape != mask.shape:
    raise TerraceError("the city mask and the terrain map differ in size")
  segments = streets(across & mask, bounds)
  stood = []
  designs = [] if terrace_list else None
  brushes = lay(grid, segments, ground, random.Random(seed), stood, designs)
  if (cobbles or walls or terrace_list) and not models:
    raise TerraceError("cobbles, walls and designs are models, which need a directory to be written to")
  # the walls and the cobbles go by the ground's own tops, which the terraces are not among
  paved = pave(segments, list(ground_tops(world))) if cobbles else []
  # the clumps before the walls take the yards, where trees grow too
  if trees:
    from PIL import Image
    mask, _ = clumps(grid, bounds, random.Random(seed + 1))
    Image.fromarray(mask).save(trees)
  yards = wall_in(grid, stood, ground) if walls else []
  squares = {}
  for brush, (start, along, away, long, depth) in zip(brushes, stood):
    x, y = (start[k] + along[k] * long / 2 + away[k] * depth / 2 for k in (0, 1))
    squares.setdefault((math.floor(x / SQUARE), math.floor(y / SQUARE)), []).append(brush)
  for _, held in sorted(squares.items()):
    wall = Entity({"classname": "func_wall"})
    wall.brushes = held
    entities.append(wall)
  if models:
    entities += write_models(models, paved, yards, seed)
  if terrace_list:
    import terraced
    full = os.path.abspath(terrace_list).replace(os.sep, "/")
    if "/charts/" not in full:
      raise TerraceError(f"{terrace_list} is not under a game data's charts/")
    names = terraced.write_designs(models, seed)
    terraced.write_list(terrace_list, names, terraced.records(designs))
    entities.append(Entity({"classname": "misc_terraces", "list": full[full.index("/charts/") + 1:], "origin": "0 0 1000"}))
  return removed, len(brushes), sum(math.dist(*s) for s in segments)


# what the texture is painted in: a house front's plaster, stone and brick, and its shutters
WALLS = ((214, 198, 165), (196, 160, 108), (190, 172, 156), (168, 160, 146), (150, 92, 70), (205, 188, 170), (178, 140, 112),
         (222, 212, 188), (160, 148, 128))
# a roof's tones, from house to house, before RICHNESS turns them up: (colour, weight). Tiles are fired clay, paler and rosier in
# the west of Lorraine and redder in the east; slates are blue grey, or darker, or weathered
TILES = (((150, 108, 92), 0.12), ((158, 104, 66), 0.30), ((138, 82, 62), 0.10), ((116, 84, 64), 0.30), ((108, 98, 86), 0.18))
SLATES = (((82, 88, 100), 0.45), ((60, 66, 78), 0.30), ((110, 114, 120), 0.25))
SHUTTERS = ((92, 112, 92), (120, 124, 128), (110, 80, 60), (86, 100, 126), (150, 150, 138))


def richer(colour, saturation: float, contrast: float):
  """A picture, from 0 to 255, with its colours' saturation turned by `saturation`, and their contrast about the
  picture's mean by `contrast`."""
  import numpy as np
  colour = np.clip(colour, 0.0, 255.0)
  mean = colour.reshape(-1, 3).mean(axis=0)
  light = (colour * np.array((0.299, 0.587, 0.114), np.float32)).sum(axis=2, keepdims=True)
  return (mean + (light + (colour - light) * saturation - mean) * contrast).astype(np.float32)


def write_specular(path, gloss, white=None):
  """Writes the specular maps beside the texture at `path`, as `_spec.png` and `-winter_spec.png`: the reflectance in their red, green
  and blue, alike everywhere, and the gloss in their alpha, which snow takes from winter's."""
  import numpy as np
  from PIL import Image
  stem = os.path.splitext(path)[0]
  colour = np.full(gloss.shape, REFLECTANCE, np.uint8)
  for name, share in ((f"{stem}_spec.png", 1.0), (f"{stem}-winter_spec.png", 1.0 if white is None else 1.0 - white)):
    alpha = np.round(np.clip(gloss * share, 0, 1) * 255).astype(np.uint8)
    Image.merge("RGBA", tuple(Image.fromarray(x) for x in (colour, colour, colour, alpha))).save(name, optimize=True)


def paint(path: str, seed: int = 1916):
  """Draws the terraces' texture at `path`, its normal map beside it as <name>_norm, and both again for winter, as
  <name>-winter."""
  import numpy as np
  from scipy import ndimage
  rng = random.Random(seed)
  noise_rng = np.random.default_rng(seed)
  k = PIXELS / SPAN  # texels to a metre
  colour = np.zeros((PIXELS, PIXELS, 3), np.float32)
  height = np.zeros((PIXELS, PIXELS), np.float32)  # metres, out of the wall or roof
  snow = np.zeros((PIXELS, PIXELS), np.float32)

  fine, broad, patchy = (tiling_noise(noise_rng, PIXELS, scale) for scale in (3, 90, 24))

  gloss = np.full((PIXELS, PIXELS), GLOSS["wall"], np.float32)

  def rect(left, top, width, tall, value=None, lift=None, shine=None):
    """A rectangle in metres from the texture's top left, wrapping round in its width."""
    r0, r1 = max(int(round(top * k)), 0), min(int(round((top + tall) * k)), PIXELS)
    c0, c1 = int(round(left * k)), int(round((left + width) * k))
    if r1 <= r0 or c1 <= c0:
      return
    for a, b in ((c0 % PIXELS, min(c0 % PIXELS + (c1 - c0), PIXELS)), (0, max(c0 % PIXELS + (c1 - c0) - PIXELS, 0))):
      if b > a:
        if value is not None:
          colour[r0:r1, a:b] = value
        if lift is not None:
          height[r0:r1, a:b] = lift
        if shine is not None:
          gloss[r0:r1, a:b] = shine

  def shade(left, top, width, tall, factor):
    r0, r1 = max(int(round(top * k)), 0), min(int(round((top + tall) * k)), PIXELS)
    c0, c1 = int(round(left * k)) % PIXELS, int(round(left * k)) % PIXELS + int(round(width * k))
    colour[r0:r1, c0:min(c1, PIXELS)] *= factor

  def window(x, y, w, h, shutters, closed):
    stone = (206, 198, 180)
    rect(x - 0.12, y - 0.14, w + 0.24, h + 0.22, stone, 0.04)
    for row in range(8):
      tone = 34 + 26 * row / 7 + rng.uniform(-4, 4)
      rect(x, y + row * h / 8, w, h / 8 + 0.01, (tone * 0.85, tone * 0.98, tone * 1.18), -0.13, GLOSS["glass"])
    for part in ((x + w / 2 - 0.035, y, 0.07, h), (x, y + h * 0.3, w, 0.06), (x, y, w, 0.06), (x, y + h - 0.06, w, 0.06),
                 (x, y, 0.06, h), (x + w - 0.06, y, 0.06, h)):
      rect(*part, (212, 208, 198), -0.08, GLOSS["frame"])
    rect(x - 0.2, y - 0.34, w + 0.4, 0.2, (190, 180, 160), 0.09)
    rect(x + w / 2 - 0.09, y - 0.36, 0.18, 0.24, (204, 196, 178), 0.12)
    shade(x - 0.14, y - 0.14, w + 0.28, 0.09, 0.78)
    rect(x - 0.16, y + h + 0.06, w + 0.32, 0.1, stone, 0.11)
    rect(x - 0.16, y + h + 0.16, w + 0.32, 0.07, None, 0.0)
    shade(x - 0.16, y + h + 0.16, w + 0.32, 0.1, 0.75)
    for _ in range(rng.randrange(2, 6)):
      streak, long = x + rng.uniform(-0.1, w), rng.uniform(0.25, 1.1)
      for k_, share in enumerate((1.0, 0.66, 0.33)):
        shade(streak, y + h + 0.24 + k_ * long / 3, rng.uniform(0.04, 0.12), long / 3, 1 - 0.13 * share)
    snow[int((y + h + 0.02) * k):int((y + h + 0.11) * k), int((x - 0.16) % SPAN * k):int((x - 0.16) % SPAN * k + (w + 0.32) * k)] = 0.95
    if shutters is not None:
      for left in ((x, x + w / 2) if closed else (x - w / 2 - 0.13, x + w + 0.13)):
        rect(left, y, w / 2, h, shutters, 0.06)
        for slat in np.arange(0.08, h - 0.05, 0.11):
          rect(left + 0.05, y + slat, w / 2 - 0.1, 0.045, tuple(c * 0.68 for c in shutters), 0.03)

  def front(name, storeys, back):
    top, rows = (v / k for v in band(name))
    wall = STOREYS[storeys]
    ground = top + rows - PLINTH
    x = 0.0
    while x < SPAN - 0.01:
      width = rng.uniform(5.2, 8.0)
      if SPAN - (x + width) < 5.2:
        width = SPAN - x
      base = np.array(rng.choice(WALLS), np.float32) * rng.uniform(0.9, 1.05)
      if back:
        base = base * 0.86
      rect(x, top, width, rows, base, 0.0)
      brick = base[0] > base[2] * 1.5
      if brick:
        for i, y in enumerate(np.arange(top, ground, 0.15)):
          for j in np.arange((i % 2) * 0.12 - 0.24, width, 0.24):
            left, right = max(j, 0), min(j + 0.24, width)
            if right - left > 0.04:
              rect(x + left, y, right - left, 0.15, base * rng.uniform(0.82, 1.14), rng.uniform(-0.006, 0.01))
              rect(x + left, y, 0.022, 0.15, (178, 166, 150), -0.018)
          rect(x, y, width, 0.025, (178, 166, 150), -0.018)
      quoins = not back and not brick and rng.random() < 0.35
      each = wall / storeys
      columns = max(2, int(width // (2.6 if back else 2.15)))
      shutters = None if back or rng.random() < 0.25 else rng.choice(SHUTTERS)
      door = rng.randrange(columns)
      shop = not back and rng.random() < 0.18
      for floor in range(storeys):
        foot = ground - floor * each
        for c in range(columns):
          middle = x + (c + 0.5) * width / columns
          if back and rng.random() < 0.18:
            continue
          if floor == 0 and c == door:
            rect(middle - 0.75, foot - 2.55, 1.5, 2.55, (200, 192, 174), 0.05)
            wood = rng.choice(((82, 56, 40), (60, 72, 58), (66, 66, 74)))
            rect(middle - 0.58, foot - 2.4, 1.16, 2.4, wood, -0.1)
            for panel in (middle - 0.48, middle + 0.06):
              rect(panel, foot - 2.25, 0.42, 1.0, tuple(v * 0.75 for v in wood), -0.14)
              rect(panel, foot - 1.1, 0.42, 0.9, tuple(v * 0.75 for v in wood), -0.14)
          elif floor == 0 and shop:
            continue
          else:
            tall = 1.2 if back else (1.7 if floor == 0 else 1.55 if floor == 1 else 1.35)
            window(middle - 0.5, foot - 0.85 - tall, 1.0, tall, shutters, shutters is not None and rng.random() < 0.12)
        if floor:
          rect(x, foot - 0.06, width, 0.12, np.minimum(base * 1.18, 235), 0.05)
      if shop:
        sign = rng.choice(((92, 48, 40), (44, 68, 92), (58, 80, 56), (120, 104, 76)))
        free = [c for c in range(columns) if c != door]
        left, right = x + min(free) * width / columns + 0.25, x + (max(free) + 1) * width / columns - 0.25
        if max(free) < door or min(free) > door:
          rect(left, ground - 2.45, right - left, 2.05, (48, 56, 66), -0.12)
          for bar in np.arange(left, right, 0.9):
            rect(bar, ground - 2.45, 0.06, 2.05, (190, 184, 170), -0.07)
          rect(left - 0.1, ground - 2.9, right - left + 0.2, 0.45, sign, 0.07)
          rect(left - 0.1, ground - 0.4, right - left + 0.2, 0.4, sign, 0.04)
      if quoins:
        for i, y in enumerate(np.arange(ground - wall + 0.3, ground - 0.3, 0.34)):
          for left in (x + 0.14, x + width - (0.62 if i % 2 else 0.44)):
            rect(left, y, 0.48 if i % 2 else 0.3, 0.31, np.minimum(base * 1.14 + 8, 228), 0.05)
      for _ in range(int(width * 1.6)):  # patches where the plaster was mended, or has fallen
        patch_w, patch_h = rng.uniform(0.2, 0.9), rng.uniform(0.12, 0.5)
        shade(x + rng.uniform(0, width - patch_w), rng.uniform(ground - wall + 0.5, ground - patch_h), patch_w, patch_h,
              rng.uniform(0.92, 1.05))
      rect(x, ground - wall, width, 0.28, np.minimum(base * 1.22, 236), 0.14)
      rect(x, ground - wall - 0.02, width, 0.07, (66, 62, 58), 0.2)  # the gutter
      shade(x, ground - wall + 0.28, width, 0.14, 0.72)
      rect(x, ground, width, PLINTH, (134, 128, 116), 0.05)
      for j in np.arange(0, width, 0.9):
        rect(x + j, ground, 0.03, PLINTH, (108, 102, 92), 0.02)
      rect(x, ground + 0.5, width, 0.03, (108, 102, 92), 0.02)
      shade(x, ground - 0.5, width, 0.5, 0.92)
      rect(x + 0.02, ground - wall, 0.11, wall, (84, 80, 74), 0.1)
      x += width

  def roof(name, tones, spread):
    top, rows = (v / k for v in band(name))
    # a tone to each house of the texture's ten, so that it changes at a party wall and not within a house
    houses = [np.array(rng.choices([t for t, _ in tones], [w for _, w in tones])[0], np.float32) for _ in range(10)]
    base_at = lambda j: houses[int((j % SPAN) // (SPAN / 10))]
    course, tile = 0.3, 0.24
    for i in range(int(rows / course) + 1):
      y = top + i * course
      if y >= top + rows:
        break
      tall = min(course, top + rows - y)
      j = -(i % 2) * tile / 2
      while j < SPAN - tile / 4:
        tone = base_at(j + tile / 2) * (1 + rng.uniform(-spread, spread))
        rect(j, y, tile + 0.01, tall, tone, 0.0)
        j += tile
      r0, r1 = int(round(y * k)), int(round((y + tall) * k))
      height[r0:r1] += np.linspace(0, 0.08, r1 - r0, dtype=np.float32)[:, None]
      shade(0, y, SPAN, 0.06, 0.66)
      for j in np.arange(-(i % 2) * tile / 2, SPAN - 0.02, tile):
        rect(j, y, 0.02, tall, None, -0.02)
    for _ in range(260):
      j, i = rng.uniform(0, SPAN), rng.randrange(int(rows / course))
      rect(j, top + i * course + 0.05, tile * rng.uniform(0.8, 2.2), course - 0.05,
           base_at(j) * rng.uniform(1.18, 1.4), 0.06)
    for j in np.arange(0, SPAN - 0.01, 0.42):
      rect(j, top, 0.4, 0.24, base_at(j) * rng.uniform(0.95, 1.3), 0.14)
      shade(j + 0.38, top, 0.04, 0.24, 0.55)
    shade(0, top + 0.24, SPAN, 0.08, 0.6)
    r0, r1 = int(top * k), int((top + rows) * k)
    gloss[r0:r1] = GLOSS[name]
    snow[r0:r1] = 0.86
    # the large-scale mottle of a roof is a third of what it was: it ran over the party walls as camouflage from the air
    colour[r0:r1] *= (1 + 0.047 * broad[r0:r1] + 0.023 * patchy[r0:r1])[..., None]
    moss = np.clip((0.33 * patchy[r0:r1] + 0.6 * fine[r0:r1] - 0.6) * 0.9, 0, 0.7)[..., None]
    colour[r0:r1] += (np.array((104, 108, 66), np.float32) - colour[r0:r1]) * moss

  front("front3", 3, False)
  front("front2", 2, False)
  front("rear", 3, True)
  roof("tile", TILES, 0.12)
  roof("slate", SLATES, 0.10)
  top, rows = (v / k for v in band("gable"))
  x = 0.0
  while x < SPAN - 0.01:
    width = min(rng.uniform(7, 11), SPAN - x)
    base = np.array(rng.choice(WALLS), np.float32) * 0.9
    rect(x, top, width, rows, base, 0.0)
    if width > 5 and rng.random() < 0.6:
      window(x + width / 2 - 0.35, top + 2.4, 0.7, 0.8, None, False)
    for _ in range(3):
      rect(x + rng.uniform(0, width - 1.2), top + rng.uniform(3, rows - 3), rng.uniform(0.5, 1.2), rng.uniform(0.3, 1.0),
           base * rng.uniform(0.86, 0.94), -0.008)
    x += width

  colour *= (1 + 0.04 * fine + 0.05 * broad + 0.04 * patchy)[..., None]
  colour = richer(colour, *RICHNESS)
  height = ndimage.gaussian_filter(height, (1.3, 1.3), mode="wrap") * 1.8
  height += 0.0025 * ndimage.gaussian_filter(fine, 0.8) + 0.006 * ndimage.gaussian_filter(patchy, 2.0)

  snow = snow * (1 + 0.1 * broad)
  write_texture(path, colour, height, snow, k)
  write_specular(path, gloss, np.clip(snow, 0, 0.96))


def paint_cobbles(path: str, seed: int = 1916):
  """Draws the cobbles' texture at `path`, which tiles, with its normal map and both again for winter."""
  import numpy as np
  rng = random.Random(seed)
  noise_rng = np.random.default_rng(seed)
  k = COBBLE_PIXELS / COBBLE_SPAN
  colour = np.zeros((COBBLE_PIXELS, COBBLE_PIXELS, 3), np.float32)
  colour[:] = (84, 76, 66)  # the earth between the stones
  height = np.zeros((COBBLE_PIXELS, COBBLE_PIXELS), np.float32)

  rows = 26
  course = COBBLE_PIXELS / rows
  for row in range(rows):
    top, bottom = int(round(row * course)), int(round((row + 1) * course))
    lengths = []
    while sum(lengths) < COBBLE_SPAN:
      lengths.append(rng.uniform(0.15, 0.27))
    lengths = [v * COBBLE_SPAN / sum(lengths) for v in lengths]
    left = rng.uniform(0, COBBLE_SPAN)
    for length in lengths:
      c0, c1 = int(round(left * k)), int(round((left + length) * k))
      left += length
      h, w = bottom - top, c1 - c0
      gap = 3.0
      y, x = np.mgrid[0:h, 0:w].astype(np.float32) + 0.5
      # how far a texel lies within the stone, whose corners are rounded
      corner = min(h, w) * 0.34
      dx = np.maximum(np.abs(x - w / 2) - (w / 2 - gap - corner), 0)
      dy = np.maximum(np.abs(y - h / 2) - (h / 2 - gap - corner), 0)
      inside = corner - np.hypot(dx, dy)
      stone = np.clip(inside + 0.5, 0, 1)[..., None]
      dome = np.clip(inside / corner, 0, 1)
      tone = rng.uniform(104, 152)
      warm = rng.uniform(-6, 12)
      shade = np.array((tone + warm, tone + warm * 0.4, tone - warm * 0.3), np.float32)
      columns = np.arange(c0, c1) % COBBLE_PIXELS
      patch = np.ix_(np.arange(top, bottom), columns)
      colour[patch] = colour[patch] * (1 - stone) + shade * (0.86 + 0.14 * np.sqrt(dome))[..., None] * stone
      height[patch] = np.maximum(height[patch], 0.035 * np.sqrt(np.clip(1 - (1 - dome) ** 2, 0, 1)) * stone[..., 0])

  fine, broad = (tiling_noise(noise_rng, COBBLE_PIXELS, scale) for scale in (4, 128))
  colour *= (1 + 0.07 * fine + 0.05 * broad)[..., None]
  height += 0.0015 * fine

  stem, extension = os.path.splitext(path)
  save_picture(colour, path)
  save_picture(normal_map(height, k) * 255, f"{stem}_norm{extension}")
  # snow lies in the joints and patchily on the stones
  patches = tiling_noise(noise_rng, COBBLE_PIXELS, 24)
  lying = np.clip(1 - height / 0.03, 0, 1) * 0.75 + 0.3 + 0.18 * broad + 0.08 * patches
  white = np.clip(lying, 0, 0.94)[..., None]
  save_picture(colour * (1 - white) + np.array((214, 220, 230), np.float32) * white, f"{stem}-winter{extension}")
  save_picture(normal_map(height * (1 - 0.6 * white[..., 0]), k) * 255, f"{stem}-winter_norm{extension}")
  write_specular(path, np.full(height.shape, GLOSS["cobbles"], np.float32), white[..., 0])


def parse_args(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  add_pipe_arguments(p)
  add_city_arguments(p)
  p.add_argument("--buildings", metavar="MANIFEST", help="sceneryfu's manifest, whose buildings in the city are removed")
  p.add_argument("--fields", metavar="ENT", action="append", default=[],
                 help="a scenario of the map, on whose aerodromes' fields no terrace stands, nor close about them; repeatable")
  p.add_argument("--field-margin", type=float, default=FIELD_MARGIN,
                 help=f"how far about each of the --fields no terrace stands (default {FIELD_MARGIN:g})")
  p.add_argument("--keep-out", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="keep terraces this far from a point, such as a balloon's winch; repeatable")
  p.add_argument("--cobbles", action="store_true", help="cobble the streets")
  p.add_argument("--walls", action="store_true", help="wall in a back yard behind each terrace that has room for one")
  p.add_argument("--models", metavar="DIR", help="where to write the models of the cobbles and the walls, a directory "
                                                 "under the game data's models/")
  p.add_argument("--list", metavar="FILE", help="draw the terraces as designs of a few models, from this list, which is written under the game "
                                                "data's charts/, and stand solids that are not drawn for them: the models are written under --models")
  p.add_argument("--trees", metavar="IMAGE", help="write the mask of the clumps of trees in the city's open ground here, "
                                                  "over the ground's extent")
  p.add_argument("--seed", type=int, default=1916)
  p.add_argument("--landmark", nargs=4, action="append", default=[], metavar=("NAME", "X", "Y", "YAW"),
                 help="stand the manifest's building of this name here, facing this way; repeatable")
  p.add_argument("--paint", metavar="IMAGE", help="paint the terraces' texture here, with its normal map and winter's, "
                                                  "and do nothing else")
  args = p.parse_args(argv)
  if not args.paint and not (args.terrain and args.city and args.buildings):
    p.error("--terrain, --city and --buildings are needed, or --paint")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    if args.paint:
      paint(args.paint, args.seed)
      print(f"terracefu: painted {args.paint}, {PIXELS} x {PIXELS}", file=sys.stderr)
      return 0
    terrain, city = load_city_images(args.terrain, args.city, TerraceError)
    manifest = sceneryfu.load_manifest(args.buildings)
    entities = read_piped_map(args.input, TerraceError)
    removed, stood, length = build(entities, terrain, city, manifest, args.seed, args.landmark,
                                   sceneryfu.aerodrome_fields(args.fields), args.field_margin, args.keep_out,
                                   args.cobbles, args.walls, args.trees, args.models, args.list)
    write_map(entities, args.output)
  except (TerraceError, sceneryfu.SceneryError, OSError) as e:
    print(f"terracefu: {e}", file=sys.stderr)
    return 1
  print(f"terracefu: took {removed} buildings out of the city; stood {stood} terraces along {length / 1000:.1f} km of "
        f"street", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
