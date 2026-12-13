#!/usr/bin/env python3
"""Build terrain from a heightmap as integer-exact Valve 220 brushwork, optionally boxed in sky.

A grid centered on the origin is laid over a grayscale heightmap. Each grid point takes the image's
height there, sampled bilinearly and rounded to an integer, and each cell is two triangular prisms: a
sloped top on the surface, vertical sides, and a flat bottom at a common base. Neighbouring cells share
their edges exactly. Every face but the top is caulk.

`--sky-box CEILING` encloses the terrain in sky: walls around it from the base to the ceiling, and a
ceiling above. The map's `block_size` is chosen so that quemap splits it into few enough blocks.
`Terrain.z` gives the surface's height at any point, on the same triangles as the brushes.
"""

import argparse
import sys
from bisect import bisect_right
from dataclasses import dataclass
from math import floor

from mapfile import SCALE, SKY, Brush, Entity, Face, MapError, block_size, box_brush, cross3, dot3, face_line, \
  load_image, sub3, write_map

# how far the terrain's base lies below the bottom of its height range, unless it is given
DEPTH = 64

# the thickness of the sky box's walls and ceiling
WALL = 64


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

  def triangles(self):
    """Every surface triangle, as its corners counterclockwise seen from above."""
    for j in range(len(self.ys) - 1):
      for i in range(len(self.xs) - 1):
        sw, se, nw, ne = self.corner(i, j), self.corner(i + 1, j), self.corner(i, j + 1), self.corner(i + 1, j + 1)
        if self.flip[j][i]:
          yield sw, se, nw
          yield se, ne, nw
        else:
          yield sw, se, ne
          yield sw, ne, nw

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
                keys=(), span=None) -> list:
  """The map: a worldspawn with `keys`, the terrain's brushes, the sky box if there is a ceiling, and a
  `block_size` for its bounds, unless `keys` gives one."""
  brushes = [brush.lines for brush in terrain_brushes(terrain, texture, scale, span)]
  x0, x1, y0, y1 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1]
  mins = (x0, y0, terrain.base)
  maxs = (x1, y1, max(z for row in terrain.zs for z in row))
  if ceiling is not None:
    brushes += sky_box(terrain, ceiling, wall)
    mins, maxs = (x0 - wall, y0 - wall, terrain.base), (x1 + wall, y1 + wall, ceiling + wall)

  worldspawn = Entity({"classname": "worldspawn"}, brushes)
  for key, value in keys:
    if key == "classname":
      raise TerrainError("the worldspawn's classname is not a key to set")
    worldspawn.keys[key] = value
  worldspawn.keys.setdefault("block_size", str(block_size(mins, maxs)))
  return [worldspawn]


def parse_args(argv=None):
  p = argparse.ArgumentParser(
    description="Build terrain from a grayscale heightmap as integer-exact Valve 220 brushwork, centered on the "
                "origin, and optionally enclose it in a box of sky.",
    epilog="The heightmap covers --size, with its top row to +Y. Each grid cell is two triangular prisms; every "
           "face but the top is caulk. Reading the heightmap needs Pillow.")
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
  p.add_argument("--key", nargs=2, action="append", default=[], metavar=("KEY", "VALUE"),
                 help="a worldspawn key, such as message, sky or fog_far; repeatable")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")
  return p.parse_args(argv)


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    if args.texture_scale is not None and args.texture_span:
      raise TerrainError("a texture either tiles at a --texture-scale or spans the terrain, not both")
    terrain = build_terrain(load_image(args.heightmap), args.size, args.cell, args.z_range, args.base)
    scale = SCALE if args.texture_scale is None else args.texture_scale
    entities = terrain_map(terrain, args.texture, scale, args.sky_box, args.wall, args.key, args.texture_span)
    write_map(entities, args.output)
  except (TerrainError, MapError, OSError) as e:
    print(f"terrainfu: {e}", file=sys.stderr)
    return 1

  heights = [z for row in terrain.zs for z in row]
  print(f"terrainfu: {len(terrain.xs) - 1} x {len(terrain.ys) - 1} cells of about "
        f"{args.size[0] / (len(terrain.xs) - 1):g} x {args.size[1] / (len(terrain.ys) - 1):g} units, "
        f"{len(entities[0].brushes)} brushes, z {min(heights)} to {max(heights)} over a base at {terrain.base}, "
        f"block_size {entities[0].keys['block_size']}", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
