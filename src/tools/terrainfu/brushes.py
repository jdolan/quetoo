"""Build terrain from a heightmap as integer-exact Valve 220 brushwork, optionally boxed in sky.

A grid centered on the origin is laid over a grayscale heightmap. Each grid point takes the image's
height there, sampled bilinearly and rounded to an integer, and each cell is two triangular prisms: a
sloped top on the surface, vertical sides, and a flat bottom at a common base. Neighbouring cells share
their edges exactly. Every face but the top is caulk.

`--sky-box CEILING` encloses the terrain in sky: walls around it from the base to the ceiling, and a
ceiling above. The map's `block_size` is chosen so that quemap splits it into few enough blocks.
`Terrain.z` gives the surface's height at any point, on the same triangles as the brushes.

`--water IMAGE` makes rivers and ponds where an image's blue channel is high, as a terrain map's is. Each
body of water is carved into the ground in memory, relative to the ground (see water.py). The cells it
touches, and one more all round, are split into finer cells sampled from the carved ground, stitched to
their coarse neighbours so that no crack opens. Each of their vertices takes the water's height there, and
the water is one surface through those heights: over each triangle, a convex brush between the plane of the
water's heights at its corners and the triangle's own plane. The texture's material makes the brushes water;
they are plain brushes here.
"""

import argparse
import sys
from bisect import bisect_right
from dataclasses import dataclass, field
from fractions import Fraction
from math import floor

from mapfile import SCALE, SKY, Brush, Entity, Face, MapError, axial_axes, block_size, box_brush, brush_planes, \
  cross3, dot3, face_line, fmt, load_image, sub3, write_map

# how far the terrain's base lies below the bottom of its height range, unless it is given
DEPTH = 64

# the thickness of the sky box's walls and ceiling
WALL = 64


# a unit is a metre here and about an inch in Quetoo, so a water texture of 256 pixels spans 6.5 m, as it
# does in Quetoo, and its material's stage scales keep their meaning
WATER_SCALE = 1 / 39.37

# quemap warns of any brush under a volume of 0.125; a piece of water under twice that is a sliver at a
# shoreline, and is dropped
WATER_MIN_VOLUME = 0.25

# a refined cell is this many finer cells across, and the water refines this many cells about its carve
WATER_REFINE = 4
WATER_MARGIN = 1

# quemap's limits on a map's brushes and their sides, which src/collision/cm_bsp.h sets
MAX_BSP_BRUSHES, MAX_BSP_BRUSH_SIDES = 0x10000, 0x80000

# the defaults of a WaterSpec, which are here because water.py needs numpy and this module need not
WATER_RIVER_DEPTH, WATER_POND_DEPTH, WATER_FREEBOARD = 3.0, 10.0, 1.0


class TerrainError(ValueError):
  pass


@dataclass
class Terrain:
  """A surface on a grid of integer vertices, two triangles a cell.

  `xs` and `ys` are the grid lines, west to east and south to north, and `zs[j][i]` is the height at
  (xs[i], ys[j]). A cell's diagonal runs from its south-west corner to its north-east corner, or, where
  `flip[j][i]` is set, from its south-east corner to its north-west corner. Brushes reach down to `base`.

  A cell that water touches is refined: `children[(i, j)]` is a terrain of its own, of finer cells, that
  stands in its place. Where it borders a coarse cell, its vertices lie on that cell's edge, so its heights
  there are exact fractions; `seams` holds those vertices, and `plan` is the water that carved and will
  fill it.
  """
  xs: list
  ys: list
  zs: list
  flip: list
  base: int
  children: dict = field(default_factory=dict)
  seams: set = field(default_factory=set)
  plan: object = None

  def corner(self, i: int, j: int) -> tuple:
    return (self.xs[i], self.ys[j], self.zs[j][i])

  def cell_triangles(self, i: int, j: int):
    """A cell's two surface triangles, as their corners counterclockwise seen from above."""
    sw, se, nw, ne = self.corner(i, j), self.corner(i + 1, j), self.corner(i, j + 1), self.corner(i + 1, j + 1)
    if self.flip[j][i]:
      return (sw, se, nw), (se, ne, nw)
    return (sw, se, ne), (sw, ne, nw)

  def triangles(self):
    """Every surface triangle, as its corners counterclockwise seen from above."""
    for j in range(len(self.ys) - 1):
      for i in range(len(self.xs) - 1):
        child = self.children.get((i, j))
        yield from child.triangles() if child else self.cell_triangles(i, j)

  def bounds(self) -> tuple:
    """The lowest and the highest vertex."""
    heights = [z for row in self.zs for z in row]
    for child in self.children.values():
      heights += [z for row in child.zs for z in row]
    return min(heights), max(heights)

  def z(self, x: float, y: float) -> float:
    """The surface's height at (x, y), on the triangles that the brushes' tops lie on."""
    xs, ys = self.xs, self.ys
    if not (xs[0] <= x <= xs[-1] and ys[0] <= y <= ys[-1]):
      raise TerrainError(f"({x}, {y}) is outside the terrain")
    i = min(bisect_right(xs, x) - 1, len(xs) - 2)
    j = min(bisect_right(ys, y) - 1, len(ys) - 2)
    if (i, j) in self.children:
      return self.children[(i, j)].z(x, y)
    u = (x - xs[i]) / (xs[i + 1] - xs[i])
    v = (y - ys[j]) / (ys[j + 1] - ys[j])
    sw, se = self.zs[j][i], self.zs[j][i + 1]
    nw, ne = self.zs[j + 1][i], self.zs[j + 1][i + 1]
    if self.flip[j][i]:
      if u + v <= 1:
        return sw + u * (se - sw) + v * (nw - sw)
      return ne + (1 - u) * (nw - ne) + (1 - v) * (se - ne)
    if u >= v:
      return sw + u * (se - sw) + v * (ne - se)
    return sw + v * (nw - sw) + u * (ne - nw)


def grid_lines(size: int, cell: int) -> list:
  """Integer grid lines across `size`, centered on zero, as near `cell` apart as divide it evenly."""
  count = max(1, round(size / cell))
  return [-size // 2 + (2 * k * size + count) // (2 * count) for k in range(count + 1)]


def build_terrain(sample, size, cell: int, z_range, base: int = None, water=None, refine: int = WATER_REFINE,
                  margin: int = WATER_MARGIN) -> Terrain:
  """Lays a grid of `cell` over `size` (x, y), centered on the origin, onto the heights from `sample`.

  `sample(fx, fy)` gives a height from 0 to 1 at a fraction of the way across the terrain, as
  `load_image` does, and `z_range` maps it to z. Each grid point's height is rounded to an integer.
  Each cell is folded along the diagonal whose midpoint is nearer the sampled height at its center, so
  that the folds follow the ridges and valleys instead of notching across them; where both are as near,
  the diagonals alternate, so that flat ground has no grain.

  `water`, a `WaterSpec`, carves its bodies into the ground and refines the cells they touch into `refine`
  by `refine` finer ones, and `margin` cells more all round, so that the brushes carry the channels.
  """
  sx, sy = size
  lo, hi = z_range
  if sx <= 0 or sy <= 0 or sx % 2 or sy % 2:
    raise TerrainError("the terrain size must be positive and even")
  if cell <= 0:
    raise TerrainError("the cell size must be positive")
  if hi < lo:
    raise TerrainError("the top of the height range must not be below its bottom")
  base = lo - DEPTH if base is None else base
  if base >= lo:
    raise TerrainError("the base must be below the bottom of the height range")

  xs, ys = grid_lines(sx, cell), grid_lines(sy, cell)
  height = lambda x, y: lo + (hi - lo) * sample((x - xs[0]) / sx, (y - ys[0]) / sy)
  zs = [[floor(height(x, y) + 0.5) for x in xs] for y in ys]

  flip = []
  for j in range(len(ys) - 1):
    row = []
    for i in range(len(xs) - 1):
      center = height((xs[i] + xs[i + 1]) / 2, (ys[j] + ys[j + 1]) / 2)
      rising = abs((zs[j][i] + zs[j + 1][i + 1]) / 2 - center)
      falling = abs((zs[j][i + 1] + zs[j + 1][i]) / 2 - center)
      row.append(falling < rising or (falling == rising and (i + j) % 2 == 1))
    flip.append(row)
  terrain = Terrain(xs, ys, zs, flip, base)
  if water is not None:
    refine_terrain(terrain, height, water, refine, margin)
  return terrain


def refine_terrain(terrain: Terrain, height, water, refine: int, margin: int) -> None:
  """Carves `water` into the ground and splits the cells it touches, and `margin` more, into `refine` finer
  cells across, taking their heights from the carved ground.

  A vertex of a refined cell takes min(ground, bed), rounded to an integer. Where a refined cell borders a
  coarse one, the vertices on their shared edge cannot be sampled, since the coarse cell has only its two
  corners there: they take the heights along the line between the corners, exactly, so that the coarse
  triangle and the fine ones beside it meet with no crack. Their heights are fractions, which the
  brushes print as decimals. T-junctions on the faces are left to quemap.
  """
  from terrainfu.water import plan_water, refined_cells

  if refine < 1 or margin < 0:
    raise TerrainError("a cell refines into at least one, and the margin cannot be negative")
  xs, ys = terrain.xs, terrain.ys
  fine = min(min(b - a for a, b in zip(xs, xs[1:])), min(b - a for a, b in zip(ys, ys[1:]))) / refine
  plan = plan_water(water, height, (xs[0], xs[-1]), (ys[0], ys[-1]), fine)
  terrain.plan = plan
  cells = refined_cells(plan, xs, ys, margin)
  nx, ny = len(xs) - 1, len(ys) - 1

  def lines(a, b):
    if b - a < refine:
      raise TerrainError(f"a cell {b - a} units across cannot refine into {refine}")
    return [a + (2 * m * (b - a) + refine) // (2 * refine) for m in range(refine + 1)]

  def carved(x, y):
    return min(height(x, y), plan.bed_at(x, y))

  for i, j in sorted(cells):
    fx, fy = lines(xs[i], xs[i + 1]), lines(ys[j], ys[j + 1])
    # which sides border a coarse cell, which the refined cell must stitch to
    west = i > 0 and (i - 1, j) not in cells
    east = i < nx - 1 and (i + 1, j) not in cells
    south = j > 0 and (i, j - 1) not in cells
    north = j < ny - 1 and (i, j + 1) not in cells
    sw, se, nw, ne = terrain.zs[j][i], terrain.zs[j][i + 1], terrain.zs[j + 1][i], terrain.zs[j + 1][i + 1]

    def along(z0, z1, t):
      z = z0 + Fraction((z1 - z0) * t[0], t[1])
      return int(z) if z.denominator == 1 else z

    def vertex(m, n):
      x, y = fx[m], fy[n]
      u, v = (x - xs[i], xs[i + 1] - xs[i]), (y - ys[j], ys[j + 1] - ys[j])
      if (m == 0 and west) or (m == refine and east):
        terrain.seams.add((x, y))
        return along(sw if m == 0 else se, nw if m == 0 else ne, v)
      if (n == 0 and south) or (n == refine and north):
        terrain.seams.add((x, y))
        return along(sw if n == 0 else nw, se if n == 0 else ne, u)
      if plan.bed_at(x, y) == float("inf"):
        return floor(height(x, y) + 0.5)
      return floor(carved(x, y) + 0.5)

    zs = [[vertex(m, n) for m in range(refine + 1)] for n in range(refine + 1)]
    flip = []
    for n in range(refine):
      row = []
      for m in range(refine):
        center = carved((fx[m] + fx[m + 1]) / 2, (fy[n] + fy[n + 1]) / 2)
        rising = abs((zs[n][m] + zs[n + 1][m + 1]) / 2 - center)
        falling = abs((zs[n][m + 1] + zs[n + 1][m]) / 2 - center)
        row.append(bool(falling < rising or (falling == rising and (m + n) % 2 == 1)))
      flip.append(row)
    if min(min(row) for row in zs) <= terrain.base:
      raise TerrainError("the water carves the ground down to the base; the base must be lower")
    terrain.children[(i, j)] = Terrain(fx, fy, zs, flip, terrain.base)


def coord(v) -> str:
  """A coordinate as the map writes it: a whole number plain, a fraction as the nearest decimal."""
  if isinstance(v, Fraction) and v.denominator != 1:
    return repr(float(v))
  return str(int(v)) if isinstance(v, Fraction) else str(v)


def prism(top, base: int, texture: str, axes: str) -> Brush:
  """The brush under a surface triangle, counterclockwise from above: vertical sides down to a flat base.

  The top takes `texture`, projected straight down along `axes`, so that it runs on unbroken from cell to
  cell.
  """
  a, b, c = top
  under = [(p[0], p[1], base) for p in top]
  normal = cross3(sub3(b, a), sub3(c, a))
  faces = [Face(normal, dot3(normal, a), list(top), (a, c, b)),
           Face((0, 0, -1), -base, under, tuple(under))]
  for k in range(3):
    p, q = top[k], top[(k + 1) % 3]
    n = (q[1] - p[1], p[0] - q[0], 0)
    # a fractional corner is not written, since the vertical face stands on the integer line below it
    triple = (p, q, under[k]) if all(isinstance(z, int) for z in (p[2], q[2])) else \
      (under[k], under[(k + 1) % 3], (p[0], p[1], base - 1))
    faces.append(Face(n, dot3(n, p), [p, q, under[(k + 1) % 3], under[k]], triple))

  lines = [face_line(f) for f in faces]
  pts = " ".join("( " + " ".join(coord(v) for v in p) + " )" for p in faces[0].triple)
  lines[0] = f"{pts} {texture} {axes}"
  return Brush(lines, list(top) + under, faces)


def texture_axes(terrain: Terrain, scale: float = SCALE, span=None) -> str:
  """The Valve 220 axes, shifts and scales that project the top's texture straight down.

  With `span`, the texture's size in pixels, one copy of it is stretched over the whole terrain: its
  first texel's corner lies at the terrain's north-west corner, where a heightmap's first pixel lies, and
  its last at the south-east corner. Otherwise it tiles at `scale`, from the origin.
  """
  if span is None:
    if scale <= 0:
      raise TerrainError("texture scale must be positive")
    return f"[ 1 0 0 0 ] [ 0 -1 0 0 ] 0 {scale:g} {scale:g}"
  if span[0] <= 0 or span[1] <= 0:
    raise TerrainError("the texture's span must be a positive size in pixels")
  x0, x1, y0, y1 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1]
  sx, sy = (x1 - x0) / span[0], (y1 - y0) / span[1]
  g = lambda v: format(v, ".10g")
  return f"[ 1 0 0 {g(-x0 / sx)} ] [ 0 -1 0 {g(y1 / sy)} ] 0 {g(sx)} {g(sy)}"


def terrain_brushes(terrain: Terrain, texture: str, scale: float = SCALE, span=None) -> list:
  if not texture:
    raise TerrainError("the terrain needs a texture for its top")
  axes = texture_axes(terrain, scale, span)
  return [prism(t, terrain.base, texture, axes) for t in terrain.triangles()]


def water_brush(triangle, heights, texture: str, scale: float):
  """The brush of the water over a terrain triangle, or None if there is none to speak of.

  `heights` is the water's height over each of the triangle's corners. The water is what lies below the plane
  through those three heights and above the triangle's plane, within the triangle's vertical prism, and so
  is convex. Where the ground rises through the water, the two planes meet in the shoreline, which needs no
  face. The vertical faces stand on the triangle's own edges, and only where water stands on them, so that
  none is a sliver that quemap would clip away, and the top's corners stand over the triangle's: columns
  that share an edge share the water's edge over it exactly.
  """
  depth = [Fraction(w) - Fraction(p[2]) for w, p in zip(heights, triangle)]
  if max(depth) <= 0:
    return None

  # the wet part of the triangle, by Sutherland-Hodgman against a depth of zero, and its depth at each corner
  polygon = []
  for e in range(3):
    (sx, sy, _), (tx, ty, _) = triangle[e], triangle[(e + 1) % 3]
    ds, dt = depth[e], depth[(e + 1) % 3]
    if ds >= 0:
      polygon.append(((Fraction(sx), Fraction(sy)), ds))
    if (ds < 0 < dt) or (dt < 0 < ds):
      u = ds / (ds - dt)
      polygon.append(((sx + u * (tx - sx), sy + u * (ty - sy)), Fraction(0)))

  # the depth is linear over the triangle, so each triangle of a fan over the wet part holds its area times
  # the mean of its corners' depths
  (v0, d0), volume = polygon[0], 0
  for (v1, d1), (v2, d2) in zip(polygon[1:], polygon[2:]):
    volume += ((v1[0] - v0[0]) * (v2[1] - v0[1]) - (v2[0] - v0[0]) * (v1[1] - v0[1])) * (d0 + d1 + d2) / 6
  if volume < WATER_MIN_VOLUME:
    return None

  def face(points, axes):
    triple = " ".join("( " + " ".join(coord(v) for v in p) + " )" for p in points)
    return f"{triple} {texture} {axes} 0 {fmt(scale)} {fmt(scale)}"

  a, b, c = triangle
  top = [(p[0], p[1], w) for p, w in zip(triangle, heights)]
  flat = "[ 1 0 0 0 ] [ 0 -1 0 0 ]"
  lines = [face((top[0], top[2], top[1]), flat), face((a, b, c), flat)]
  for e in range(3):
    if max(depth[e], depth[(e + 1) % 3]) > 0:
      (px, py, _), (qx, qy, _) = triangle[e], triangle[(e + 1) % 3]
      u, v = axial_axes((qy - py, px - qx, 0))
      lines.append(face(((px, py, 0), (qx, qy, 0), (px, py, -1)), f"[ {u} 0 ] [ {v} 0 ]"))

  n = cross3(sub3(b, a), sub3(c, a))
  ground = lambda x, y: (dot3(n, a) - n[0] * x - n[1] * y) / n[2]
  points = []
  for (x, y), d in polygon:
    z = ground(x, y)
    points += [(x, y, z), (x, y, z + d)] if d else [(x, y, z)]
  return Brush(lines, points, [])


def water_brushes(terrain: Terrain, texture: str, scale: float = WATER_SCALE) -> list:
  """The brushes of the terrain's water: a column over each refined triangle where the water's height at a
  corner is above the ground.

  A corner takes the water's height at its vertex, the same for every triangle that shares it, so that their
  tops meet edge to edge in one surface. A vertex that the carve does not reach, or on a seam with a coarse
  cell, is kept dry, its water no higher than its ground: there the water's height only places the shoreline
  on the edges toward it. Ground beside a channel can lie below its water where the cells are too coarse to
  hold the bank between them, and water would otherwise flood it as far as the refined cells go.
  """
  if not texture:
    raise TerrainError("the water needs a texture")
  if scale <= 0:
    raise TerrainError("the water's texture scale must be positive")
  plan = terrain.plan
  if plan is None:
    raise TerrainError("the terrain has no water to fill")
  from terrainfu.water import RESOLUTION

  heights = {}

  def height(p):
    if p not in heights:
      w = Fraction(plan.level_at(p[0], p[1]))
      if plan.bed_at(p[0], p[1]) == float("inf") or (p[0], p[1]) in terrain.seams:
        w = min(w, floor(Fraction(p[2]) / Fraction(RESOLUTION)) * Fraction(RESOLUTION))
      heights[p] = w
    return heights[p]

  brushes = []
  for _, child in sorted(terrain.children.items()):
    for triangle in child.triangles():
      brush = water_brush(triangle, [height(p) for p in triangle], texture, scale)
      if brush:
        brushes.append(brush)
  return brushes


def bevels(lines) -> int:
  """How many axial planes quemap adds to a brush of these face lines, one for each axis direction that no
  face of it faces."""
  axial = set()
  for plane in brush_planes(lines):
    for k in range(3):
      if abs(plane.normal[k]) == 1:
        axial.add((k, plane.normal[k] > 0))
  return 6 - len(axial)


def brush_budget(brushes) -> None:
  """Fails if the brushes, each a list of face lines, are more than quemap can hold, or have too many sides."""
  sides = sum(len(lines) + bevels(lines) for lines in brushes)
  if len(brushes) > MAX_BSP_BRUSHES or sides > MAX_BSP_BRUSH_SIDES:
    raise TerrainError(f"{len(brushes)} brushes of {sides} sides are more than quemap holds, {MAX_BSP_BRUSHES} brushes "
                       f"of {MAX_BSP_BRUSH_SIDES} sides, and the map's other brushes count too: refine fewer cells "
                       "(--water-refine, --water-margin) or use bigger ones (--cell)")


def sky_box(terrain: Terrain, ceiling: int, wall: int = WALL) -> list:
  """The lines of the sky brushes around the terrain: four walls from its base, and a ceiling over them."""
  x0, x1, y0, y1, z0 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1], terrain.base
  if ceiling <= max(z for row in terrain.zs for z in row):
    raise TerrainError("the sky box's ceiling must be above the terrain")
  if wall <= 0:
    raise TerrainError("the sky box's walls must be thicker than nothing")
  sky = (SKY,) * 6
  return [
    box_brush((x0 - wall, y0 - wall, ceiling), (x1 + wall, y1 + wall, ceiling + wall), sky, 1),
    box_brush((x0 - wall, y0 - wall, z0), (x0, y1 + wall, ceiling), sky, 1),
    box_brush((x1, y0 - wall, z0), (x1 + wall, y1 + wall, ceiling), sky, 1),
    box_brush((x0 - wall, y0 - wall, z0), (x1 + wall, y0, ceiling), sky, 1),
    box_brush((x0 - wall, y1, z0), (x1 + wall, y1 + wall, ceiling), sky, 1),
  ]


def terrain_map(terrain: Terrain, texture: str, scale: float, ceiling: int = None, wall: int = WALL,
                keys=(), span=None, water=()) -> list:
  """The map: a worldspawn with `keys`, the terrain's brushes, the sky box if there is a ceiling, then
  the `water` brushes, and a `block_size` for its bounds, unless `keys` gives one.

  The water comes last so that it leaves the others as they are."""
  brushes = [brush.lines for brush in terrain_brushes(terrain, texture, scale, span)]
  x0, x1, y0, y1 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1]
  mins = (x0, y0, terrain.base)
  maxs = (x1, y1, terrain.bounds()[1])
  if ceiling is not None:
    brushes += sky_box(terrain, ceiling, wall)
    mins, maxs = (x0 - wall, y0 - wall, terrain.base), (x1 + wall, y1 + wall, ceiling + wall)
  brushes += [brush.lines for brush in water]

  worldspawn = Entity({"classname": "worldspawn"}, brushes)
  for key, value in keys:
    if key == "classname":
      raise TerrainError("the worldspawn's classname is not a key to set")
    worldspawn.keys[key] = value
  worldspawn.keys.setdefault("block_size", str(block_size(mins, maxs)))
  return [worldspawn]


EPILOG = ("The heightmap covers --size, with its top row to +Y. Each grid cell is two triangular prisms; every "
          "face but the top is caulk. --water carves rivers and ponds into the terrain and fills them with water. Reading the heightmap needs Pillow; --water needs numpy, scipy and scikit-image too.")


def add_arguments(p):
  p.add_argument("heightmap", help="a grayscale image, 16 or 8 bit")
  p.add_argument("--size", type=int, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent, even")
  p.add_argument("--cell", type=int, default=128, help="the grid's spacing, adjusted to divide --size evenly (default 128)")
  p.add_argument("--z-range", type=int, nargs=2, default=(0, 128), metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white (default 0 128)")
  p.add_argument("--base", type=int, help=f"the z of the brushes' flat bottoms (default {DEPTH} below the --z-range MIN)")
  p.add_argument("--texture", required=True, help="the texture of the terrain's top, projected straight down")
  p.add_argument("--texture-scale", type=float, help=f"the texture's scale, tiling it (default {SCALE})")
  p.add_argument("--texture-span", type=int, nargs=2, metavar=("WIDTH", "HEIGHT"),
                 help="stretch one copy of the texture, of this size in pixels, over the whole terrain, its first "
                      "texel at the north-west corner, where the heightmap's first pixel lies")
  p.add_argument("--sky-box", type=int, metavar="CEILING",
                 help="enclose the terrain in sky walls from its base, under a sky ceiling at this z")
  p.add_argument("--wall", type=int, default=WALL, help=f"the sky box's thickness (default {WALL})")
  p.add_argument("--water", metavar="IMAGE",
                 help="carve rivers and ponds into the terrain wherever this image's blue channel exceeds "
                      "--water-threshold, as a terrain map's does for rivers, and fill them with water; it "
                      "covers --size as the heightmap does")
  p.add_argument("--water-texture", help="the texture of every face of the water, a material that makes it water")
  p.add_argument("--water-texture-scale", type=float, default=WATER_SCALE,
                 help=f"the water texture's scale (default {WATER_SCALE:.4f}, so that 256 pixels span 6.5 m)")
  p.add_argument("--water-threshold", type=float, default=0.5, help="the blue, from 0 to 1, above which there is water (default 0.5)")
  p.add_argument("--water-river-depth", type=float, default=WATER_RIVER_DEPTH,
                 help=f"how far a river's bed lies below its water where the blue is densest (default {WATER_RIVER_DEPTH:g})")
  p.add_argument("--water-pond-depth", type=float, default=WATER_POND_DEPTH,
                 help=f"the same for a pond, a body of water not much longer than it is wide (default {WATER_POND_DEPTH:g})")
  p.add_argument("--water-freeboard", type=float, default=WATER_FREEBOARD,
                 help=f"how far the water lies below the lowest bank beside it (default {WATER_FREEBOARD:g})")
  p.add_argument("--water-refine", type=int, default=WATER_REFINE,
                 help=f"how many finer cells across each cell the water touches is split into (default {WATER_REFINE})")
  p.add_argument("--water-margin", type=int, default=WATER_MARGIN,
                 help=f"how many cells more, all round the water's, are refined (default {WATER_MARGIN})")
  p.add_argument("--key", nargs=2, action="append", default=[], metavar=("KEY", "VALUE"),
                 help="a worldspawn key, such as message, sky or fog_far; repeatable")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")


def run(args) -> int:
  try:
    if args.texture_scale is not None and args.texture_span:
      raise TerrainError("a texture either tiles at a --texture-scale or spans the terrain, not both")
    if args.water_texture and not args.water:
      raise TerrainError("--water-texture needs --water, the image that says where the water lies")
    if args.water and not args.water_texture:
      raise TerrainError("--water needs a --water-texture")
    spec = None
    if args.water:
      try:
        from terrainfu.water import WaterSpec, read_blue
      except ImportError as e:
        raise MapError(f"--water needs numpy, scipy and scikit-image: {e}") from e
      spec = WaterSpec(read_blue(args.water), args.water_threshold, args.water_river_depth, args.water_pond_depth,
                       args.water_freeboard)
    terrain = build_terrain(load_image(args.heightmap), args.size, args.cell, args.z_range, args.base, spec,
                            args.water_refine, args.water_margin)
    scale = SCALE if args.texture_scale is None else args.texture_scale
    water = water_brushes(terrain, args.water_texture, args.water_texture_scale) if args.water else []
    entities = terrain_map(terrain, args.texture, scale, args.sky_box, args.wall, args.key, args.texture_span, water)
    if args.water:
      brush_budget(entities[0].brushes)
    write_map(entities, args.output)
  except (TerrainError, MapError, OSError) as e:
    print(f"terrainfu brushes: {e}", file=sys.stderr)
    return 1

  low, high = terrain.bounds()
  print(f"terrainfu brushes: {len(terrain.xs) - 1} x {len(terrain.ys) - 1} cells of about "
        f"{args.size[0] / (len(terrain.xs) - 1):g} x {args.size[1] / (len(terrain.ys) - 1):g} units, "
        f"{len(entities[0].brushes)} brushes{f' ({len(water)} of them water)' if water else ''}, z {low} to {high} over a base at {terrain.base}, "
        f"block_size {entities[0].keys['block_size']}", file=sys.stderr)
  if terrain.plan:
    print(f"terrainfu brushes: {len(terrain.children)} cells refined {args.water_refine} ways for "
          f"{len(terrain.plan.bodies)} bodies of water", file=sys.stderr)
    for n, body in enumerate(terrain.plan.bodies, 1):
      print(f"terrainfu brushes: water {n}: {'river' if body.river else 'pond'}, {body.area:.0f} square units, "
            f"{body.length:.0f} long, {body.depth:g} deep, its water from {body.low:g} to {body.high:g}",
            file=sys.stderr)
  return 0

