"""Add villages and roads to a terrain map, keeping what it holds: its rivers, its woods and its roads.

`terrainfu map` lays a map's roads once, joining the villages it finds by a spanning tree. A map whose roads are
then painted over, or whose rivers are drawn again alone, can not be made again by it without losing those; and
its villages and roads may fall more thickly on one side of the map than the other. This lays more of them on an
existing terrain map, where they are asked for, as `terrainfu map` lays its own:

- A road runs through the points it is given, in order, by the path of least effort between each and the next,
  which climbs little, crosses rivers rarely and skirts the woods. An existing road is easier going than the
  fields, so that a new road meets an old one and runs on along it, and crosses a river by its bridge, rather
  than running beside it. A point beyond the map's edge takes the road off the map there.
- A village is a disc of road, a square, where `sceneryfu` stands its houses, as `terrainfu map` paints its own.
  `sceneryfu` also finds a village wherever roads meet, so a road that joins another away from a village makes a
  hamlet there.

The woods and the trees standing alone in the fields are cleared from under the new roads and villages; the
rivers are left as they are. It needs numpy, scipy, scikit-image and Pillow, as `terrainfu map` does.
"""

import math
import sys

import numpy as np

from toolcommon import open_image

from .terrainmap import PRESETS, WORK, TerrainMapError, chaikin, load_heights, resample, slopes

# what the ground costs a road, besides its slope, as `terrainfu map` reckons it: a river and a wood; and the going
# along an existing road, a little easier than level fields, so that a new road runs on along an old one where it
# meets it, but does not go out of its way to
RIVER_COST = 40.0
WOOD_COST = 8.0
ROAD_COST = 0.8


class RoadsError(TerrainMapError):
  pass


def to_work(points, size):
  """The work cells, (col, row), of points in the world, those beyond the map's edge on it."""
  sx, sy = size
  out = []
  for x, y in points:
    col = (x + sx / 2) / sx * (WORK - 1)
    row = (sy / 2 - y) / sy * (WORK - 1)
    out.append((int(round(min(max(col, 0), WORK - 1))), int(round(min(max(row, 0), WORK - 1)))))
  return out


def on_work(mask):
  """A mask of the terrain map's pixels, as the work cells: each pixel marks the cell it falls in, and each cell
  takes the pixel nearest its middle, so that a map finer or coarser than the work grid leaves no gap in a river."""
  n = mask.shape[0]
  out = np.zeros((WORK, WORK), dtype=bool)
  rows, cols = np.nonzero(mask)
  scale = (WORK - 1) / (n - 1)
  out[np.round(rows * scale).astype(int), np.round(cols * scale).astype(int)] = True
  nearest = np.round(np.arange(WORK) / scale).astype(int)
  return out | mask[np.ix_(nearest, nearest)]


def cost(heights, terrain, size, z_range):
  """What each work cell costs a road to cross."""
  lo, hi = z_range
  z = lo + (hi - lo) * resample(heights, WORK)
  cell = (size[0] / (WORK - 1), size[1] / (WORK - 1))
  out = 1.0 + 4.0 * (slopes(z, cell) / 10.0) ** 2
  out += RIVER_COST * on_work(terrain[..., 2] > 0.25) + WOOD_COST * on_work(terrain[..., 1] > 0.5)
  out[on_work(terrain[..., 0] > 0.5)] = ROAD_COST
  return out


def route(grid, cells):
  """The path of least cost through the cells in order, as a list of work cells (col, row)."""
  from skimage.graph import MCP_Geometric
  path = [cells[0]]
  for a, b in zip(cells, cells[1:]):
    if a == b:
      continue
    mcp = MCP_Geometric(grid)
    mcp.find_costs([a[::-1]], [b[::-1]])
    path += [(c, r) for r, c in mcp.traceback(b[::-1])][1:]
  return path


def stretches(path, old):
  """The stretches of a path of work cells that leave the old roads, each with a cell of old road at either end
  that it leaves from and comes back to, so that it meets them."""
  out, run = [], []
  for k, (c, r) in enumerate(path):
    if old[r, c]:
      if run:
        out.append(run + [(c, r)])
        run = []
    else:
      if not run and k > 0:
        run.append(path[k - 1])
      run.append((c, r))
  if run:
    out.append(run)
  return [s for s in out if len(s) > 1]


def lay(heights, terrain, size, z_range, roads=(), villages=(), preset=None):
  """The terrain map with the roads and villages laid on it, and the length of each road, in units.

  `roads` is a list of roads, each a list of (x, y) points it runs through; `villages` a list of (x, y)."""
  from PIL import Image, ImageDraw
  preset = preset or PRESETS["farmland"]
  terrain = np.asarray(terrain, dtype=np.float64)
  if terrain.ndim != 3 or terrain.shape[0] != terrain.shape[1] or terrain.shape[0] < 2:
    raise RoadsError("the terrain map must be square, and RGB")
  for road in roads:
    if len(road) < 2:
      raise RoadsError("a road needs two points or more")
  pixels = terrain.shape[0]
  sx, sy = size
  to_pixels = (pixels - 1) / (WORK - 1)
  unit = (pixels - 1) / sx

  grid = cost(heights, terrain, size, z_range)
  old = on_work(terrain[..., 0] > 0.5)
  canvas = Image.new("F", (2 * pixels, 2 * pixels), 0.0)
  draw = ImageDraw.Draw(canvas)
  lengths = []
  for road in roads:
    path = route(grid, to_work(road, size))
    # where it runs along an old road, the old road is the way: only what leaves it is drawn, or the two would run
    # side by side, and meet and part, which sceneryfu would take for villages
    length = 0.0
    for stretch in stretches(path, old):
      points = chaikin([(2 * x * to_pixels, 2 * y * to_pixels) for x, y in stretch], 3)
      draw.line(points, fill=1.0, width=max(1, round(2 * preset["road_width"] * unit)), joint="curve")
      length += sum(math.dist(a, b) for a, b in zip(points, points[1:])) / (2 * unit)
    lengths.append(length)
    # the next road finds this one as easy going as the old ones
    for c, r in path:
      grid[r, c] = ROAD_COST
      old[r, c] = True
  radius = 2 * preset["village_radius"] * unit
  for x, y in villages:
    px, py = 2 * (x + sx / 2) * unit, 2 * (sy / 2 - y) * unit
    draw.ellipse((px - radius, py - radius, px + radius, py + radius), fill=1.0)
  laid = np.asarray(canvas.reduce(2), dtype=np.float64)

  out = terrain.copy()
  out[..., 0] = np.maximum(out[..., 0], laid)
  out[..., 1] *= 1.0 - np.clip(laid * 2.0, 0.0, 1.0)
  return out.clip(0.0, 1.0), lengths


EPILOG = ("Points are X Y, as the heightmap centered on the origin has them, north (+y) up. The terrain map covers the "
          "heightmap's extent, as `terrainfu map` writes it, and is written again the same size.")


def add_arguments(p):
  p.add_argument("heightmap", help="the grayscale heightmap the terrain map was made for, 16 or 8 bit")
  p.add_argument("terrain", help="the terrain map to add to: roads (R), woods (G), rivers (B)")
  p.add_argument("output", help="the PNG to write, which may be the terrain map")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent, square")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--road", type=float, nargs="+", action="append", default=[], metavar="V",
                 help="X Y X Y ..., a road through these points in order, by the path of least effort between each and "
                      "the next; a point beyond the edge takes it off the map (repeat)")
  p.add_argument("--village", type=float, nargs=2, action="append", default=[], metavar=("X", "Y"),
                 help="a village here, a square of road that sceneryfu stands houses about (repeat)")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland",
                 help="the roads' and villages' sizes, as `terrainfu map`'s (default farmland)")


def run(args) -> int:
  from PIL import Image
  try:
    if args.size[0] != args.size[1] or args.size[0] <= 0:
      raise RoadsError("the terrain's extent must be square, as the terrain map's is")
    roads = []
    for v in args.road:
      if len(v) < 4 or len(v) % 2:
        raise RoadsError("each --road is two points or more, X Y X Y ...")
      roads.append(list(zip(v[0::2], v[1::2])))
    if not roads and not args.village:
      raise RoadsError("nothing to lay: give a --road or a --village")
    heights = load_heights(args.heightmap)
    terrain = np.asarray(open_image(args.terrain, RoadsError, "terrain map").convert("RGB"), dtype=np.float64) / 255.0
    out, lengths = lay(heights, terrain, args.size, args.z_range, roads, args.village, PRESETS[args.preset])
    Image.fromarray(np.round(out * 255).astype(np.uint8), "RGB").save(args.output, optimize=True)
  except (TerrainMapError, OSError) as e:
    print(f"terrainfu roads: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu roads: wrote {args.output}, {len(roads)} roads of {sum(lengths) / 1000:.1f} km "
        f"({', '.join(f'{v / 1000:.1f}' for v in lengths)}), {len(args.village)} villages", file=sys.stderr)
  return 0
