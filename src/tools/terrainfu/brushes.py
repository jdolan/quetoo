"""Build terrain from a heightmap as integer-exact Valve 220 brushwork, optionally boxed in sky.

A grid centered on the origin is laid over a grayscale heightmap. Each grid point takes the image's
height there, sampled bilinearly and rounded to an integer, and each cell is two triangular prisms: a
sloped top on the surface, vertical sides, and a flat bottom at a common base. Neighbouring cells share
their edges exactly. Every face but the top is caulk.

`--sky-box CEILING` encloses the terrain in sky: walls around it from the base to the ceiling, and a
ceiling above. The map's `block_size` is chosen so that quemap splits it into few enough blocks.
`Terrain.z` gives the surface's height at any point, on the same triangles as the brushes.

`--water IMAGE` lays sheets of water on the ground where an image's blue channel is high, as a terrain map's
is for rivers: thin convex brushes, each a piece of a rectangle of water on one terrain triangle, lying on
the triangle's plane a little above it. The terrain's cells cannot hold a river's channel, so the water lies
on the ground instead. The texture's material makes the brushes water; they are plain brushes here.
"""

import argparse
import sys
import re
from bisect import bisect_left, bisect_right
from dataclasses import dataclass
from fractions import Fraction
from math import floor

from mapfile import SCALE, SKY, Brush, Entity, Face, MapError, axial_axes, block_size, box_brush, cross3, dot3, \
  face_line, fmt, load_image, sub3, write_map

# how far the terrain's base lies below the bottom of its height range, unless it is given
DEPTH = 64

# the thickness of the sky box's walls and ceiling
WALL = 64


# a unit is a metre here and about an inch in Quetoo, so a water texture of 256 pixels spans 6.5 m, as it
# does in Quetoo, and its material's stage scales keep their meaning
WATER_SCALE = 1 / 39.37

# the water's top lies above the ground so that the two never z-fight, and its bottom lies well inside the
# ground so that no gap shows under a sheet's edge
WATER_OFFSET = 0.05
WATER_DEPTH = 1.0

# quemap subtracts the ground from the water, which leaves a slab as thick as the offset, and warns of
# any brush under a volume of 0.125; a piece whose slab would be under twice that is a sliver at a
# triangle's corner, and is dropped
WATER_MIN_VOLUME = 0.25


class TerrainError(ValueError):
  pass


@dataclass
class Terrain:
  """A surface on a grid of integer vertices, two triangles a cell.

  `xs` and `ys` are the grid lines, west to east and south to north, and `zs[j][i]` is the height at
  (xs[i], ys[j]). A cell's diagonal runs from its south-west corner to its north-east corner, or, where
  `flip[j][i]` is set, from its south-east corner to its north-west corner. Brushes reach down to `base`.
  """
  xs: list
  ys: list
  zs: list
  flip: list
  base: int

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
        yield from self.cell_triangles(i, j)

  def z(self, x: float, y: float) -> float:
    """The surface's height at (x, y), on the triangles that the brushes' tops lie on."""
    xs, ys = self.xs, self.ys
    if not (xs[0] <= x <= xs[-1] and ys[0] <= y <= ys[-1]):
      raise TerrainError(f"({x}, {y}) is outside the terrain")
    i = min(bisect_right(xs, x) - 1, len(xs) - 2)
    j = min(bisect_right(ys, y) - 1, len(ys) - 2)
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


def build_terrain(sample, size, cell: int, z_range, base: int = None) -> Terrain:
  """Lays a grid of `cell` over `size` (x, y), centered on the origin, onto the heights from `sample`.

  `sample(fx, fy)` gives a height from 0 to 1 at a fraction of the way across the terrain, as
  `load_image` does, and `z_range` maps it to z. Each grid point's height is rounded to an integer.
  Each cell is folded along the diagonal whose midpoint is nearer the sampled height at its center, so
  that the folds follow the ridges and valleys instead of notching across them; where both are as near,
  the diagonals alternate, so that flat ground has no grain.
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
  return Terrain(xs, ys, zs, flip, base)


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
    faces.append(Face(n, dot3(n, p), [p, q, under[(k + 1) % 3], under[k]], (p, q, under[k])))

  lines = [face_line(f) for f in faces]
  pts = " ".join(f"( {p[0]} {p[1]} {p[2]} )" for p in faces[0].triple)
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


def water_runs(path: str, threshold: float):
  """The runs of water in an image's blue channel, and the image's width and height.

  Water is where the channel exceeds `threshold`, from 0 to 1. A run is (row, first column, last column),
  the top row first.
  """
  try:
    from PIL import Image
  except ImportError:
    raise MapError(f"reading {path} needs Pillow, which is not installed: pip install pillow") from None
  try:
    image = Image.open(path)
    image.load()
  except (OSError, Image.DecompressionBombError) as e:
    raise MapError(f"cannot read image {path}: {e}") from e
  w, h = image.size
  if w < 2 or h < 2:
    raise TerrainError(f"the water image {path} must be at least 2 pixels each way")
  blue = image.convert("RGB").getchannel("B").point(lambda v: 1 if v / 255 > threshold else 0).tobytes()
  runs = []
  for row in range(h):
    for m in re.finditer(b"\x01+", blue[row * w:(row + 1) * w]):
      runs.append((row, m.start(), m.end() - 1))
  return runs, w, h


def water_rectangles(terrain: Terrain, runs, w: int, h: int) -> list:
  """The rectangles of water, as integer (x0, y0, x1, y1), from the runs of an image whose corner pixels'
  centers lie on the terrain's corners.

  A run covers its pixels' whole cells, and its edges are rounded to whole units the same way for every
  row that shares them, so that rows meet exactly. Consecutive rows whose runs span the same x make one
  rectangle, which a river running straight along an axis needs.
  """
  x0, y1 = terrain.xs[0], terrain.ys[-1]
  sx, sy = (terrain.xs[-1] - x0) / (w - 1), (y1 - terrain.ys[0]) / (h - 1)
  east = lambda column: floor(x0 + (column - 0.5) * sx + 0.5)
  north = lambda row: floor(y1 - (row - 0.5) * sy + 0.5)

  rows = {}
  for row, first, last in runs:
    rows.setdefault(row, set()).add((east(first), east(last + 1)))

  # each open rectangle is [x0, y0, x1, y1, the last row it covers]
  rectangles, open_ = [], {}
  for row in sorted(rows):
    for span in [span for span, rect in open_.items() if rect[4] != row - 1 or span not in rows[row]]:
      rectangles.append(open_.pop(span)[:4])
    for span in sorted(rows[row]):
      if span in open_:
        open_[span][1], open_[span][4] = north(row + 1), row
      else:
        open_[span] = [span[0], north(row + 1), span[1], north(row), row]
  rectangles.extend(rect[:4] for rect in open_.values())
  return [tuple(r) for r in rectangles]


def clip_polygon(polygon, line):
  """Clips a convex polygon to the left of `line`, Sutherland-Hodgman, exactly.

  The polygon is a list of (point, edge), the edge running from its point to the next, identified by the
  integer line it lies on, (p, q). `line` is the same, and keeps the polygon on its left, as the terrain's
  triangles are counterclockwise. The clip's own edge takes `line` for its identity, so every edge of the
  result still says which line a vertical face stands on.
  """
  (px, py), (qx, qy) = line
  side = lambda v: (qx - px) * (v[1] - py) - (qy - py) * (v[0] - px)
  out = []
  for k, (v, edge) in enumerate(polygon):
    w = polygon[(k + 1) % len(polygon)][0]
    s, e = side(v), side(w)
    cut = None
    if (s > 0 > e) or (s < 0 < e):
      t = Fraction(s) / (s - e)
      cut = (v[0] + t * (w[0] - v[0]), v[1] + t * (w[1] - v[1]))
    if s >= 0:
      # a polygon that leaves the line's side runs along the line from there, even from a corner on it
      out.append((v, line if e < 0 and s == 0 else edge))
    if cut is not None:
      out.append((cut, line if s > 0 else edge))
  return out


def water_brush(triangle, polygon, texture: str, scale: float, offset: Fraction, depth: Fraction) -> Brush:
  """The brush of a convex `polygon` on a terrain triangle.

  Every face is a plane. The vertical ones pass through the integer lines the polygon's edges lie on, so
  that two brushes that meet at a triangle's edge, or at a rectangle's, share it exactly. The top is the
  triangle's plane raised by `offset`, and the bottom is `depth` below the top, parallel to it; the brush's
  points are wherever its planes meet.
  """
  a, b, c = triangle
  n = cross3(sub3(b, a), sub3(c, a))
  axes = "[ 1 0 0 0 ] [ 0 -1 0 0 ]"

  def face(points, axes):
    triple = " ".join("( " + " ".join(fmt(float(v)) for v in p) + " )" for p in points)
    return f"{triple} {texture} {axes} 0 {fmt(scale)} {fmt(scale)}"

  raised = lambda dz: [(p[0], p[1], p[2] + dz) for p in (a, b, c)]
  top, under = raised(offset), raised(offset - depth)
  lines = [face((top[0], top[2], top[1]), axes), face(under, axes)]
  for _, ((px, py), (qx, qy)) in polygon:
    u, v = axial_axes((qy - py, px - qx, 0))
    lines.append(face(((px, py, 0), (qx, qy, 0), (px, py, -1)), f"[ {u} 0 ] [ {v} 0 ]"))

  over = [(x, y, Fraction(dot3(n, a) - n[0] * x - n[1] * y, n[2]) + offset) for (x, y), _ in polygon]
  return Brush(lines, over + [(x, y, z - depth) for x, y, z in over], [])


def water_brushes(terrain: Terrain, rectangles, texture: str, scale: float = WATER_SCALE,
                  offset: float = WATER_OFFSET, depth: float = WATER_DEPTH) -> list:
  """The brushes of the water: each rectangle, split among the terrain triangles it covers and clipped to
  each, so that the pieces tile it, however its pixels fall among the triangles.

  A rectangle is (x0, y0, x1, y1) in whole units. A piece under WATER_MIN_VOLUME, as a slab `offset` thick, is dropped.
  """
  if not texture:
    raise TerrainError("the water needs a texture")
  if scale <= 0:
    raise TerrainError("the water's texture scale must be positive")
  if offset <= 0 or depth <= 0:
    raise TerrainError("the water's offset and depth must be positive")
  offset, depth = Fraction(offset).limit_denominator(10 ** 6), Fraction(depth).limit_denominator(10 ** 6)

  xs, ys = terrain.xs, terrain.ys
  brushes = []
  for x0, y0, x1, y1 in rectangles:
    sw, se, ne, nw = (x0, y0), (x1, y0), (x1, y1), (x0, y1)
    rectangle = [((Fraction(x), Fraction(y)), (p, q)) for (x, y), p, q in
                 ((sw, sw, se), (se, se, ne), (ne, ne, nw), (nw, nw, sw))]
    for j in range(max(0, bisect_right(ys, y0) - 1), min(len(ys) - 1, bisect_left(ys, y1))):
      for i in range(max(0, bisect_right(xs, x0) - 1), min(len(xs) - 1, bisect_left(xs, x1))):
        for triangle in terrain.cell_triangles(i, j):
          polygon = rectangle
          for k in range(3):
            p, q = triangle[k], triangle[(k + 1) % 3]
            polygon = clip_polygon(polygon, ((p[0], p[1]), (q[0], q[1])))
            if len(polygon) < 3:
              break
          if len(polygon) < 3:
            continue
          vs = [v for v, _ in polygon]
          area = sum(v[0] * w[1] - w[0] * v[1] for v, w in zip(vs, vs[1:] + vs[:1])) / 2
          if area * offset >= WATER_MIN_VOLUME:
            brushes.append(water_brush(triangle, polygon, texture, scale, offset, depth))
  return brushes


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
  maxs = (x1, y1, max(z for row in terrain.zs for z in row))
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
          "face but the top is caulk. --water adds sheets of water on the ground. Reading the heightmap needs Pillow.")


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
                 help="lay water on the ground wherever this image's blue channel exceeds --water-threshold, as a "
                      "terrain map's does for rivers; it covers --size as the heightmap does")
  p.add_argument("--water-texture", help="the texture of every face of the water, a material that makes it water")
  p.add_argument("--water-texture-scale", type=float, default=WATER_SCALE,
                 help=f"the water texture's scale (default {WATER_SCALE:.4f}, so that 256 pixels span 6.5 m)")
  p.add_argument("--water-threshold", type=float, default=0.5, help="the blue, from 0 to 1, above which there is water (default 0.5)")
  p.add_argument("--water-offset", type=float, default=WATER_OFFSET,
                 help=f"how far the water's top lies above the ground (default {WATER_OFFSET})")
  p.add_argument("--water-depth", type=float, default=WATER_DEPTH,
                 help=f"how far the water's bottom lies below its top (default {WATER_DEPTH})")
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
    terrain = build_terrain(load_image(args.heightmap), args.size, args.cell, args.z_range, args.base)
    scale = SCALE if args.texture_scale is None else args.texture_scale
    water = []
    if args.water:
      if not 0 <= args.water_threshold < 1:
        raise TerrainError("the water's threshold must be from 0 up to 1")
      runs, w, h = water_runs(args.water, args.water_threshold)
      water = water_brushes(terrain, water_rectangles(terrain, runs, w, h), args.water_texture,
                            args.water_texture_scale, args.water_offset, args.water_depth)
    entities = terrain_map(terrain, args.texture, scale, args.sky_box, args.wall, args.key, args.texture_span, water)
    write_map(entities, args.output)
  except (TerrainError, MapError, OSError) as e:
    print(f"terrainfu brushes: {e}", file=sys.stderr)
    return 1

  heights = [z for row in terrain.zs for z in row]
  print(f"terrainfu brushes: {len(terrain.xs) - 1} x {len(terrain.ys) - 1} cells of about "
        f"{args.size[0] / (len(terrain.xs) - 1):g} x {args.size[1] / (len(terrain.ys) - 1):g} units, "
        f"{len(entities[0].brushes)} brushes{f' ({len(water)} of them water)' if water else ''}, z {min(heights)} to {max(heights)} over a base at {terrain.base}, "
        f"block_size {entities[0].keys['block_size']}", file=sys.stderr)
  return 0

