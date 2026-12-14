"""Plan a terrain's rivers and ponds from the blue channel of a terrain map, for `terrainfu brushes`.

A body of water is a connected region of blue. Each is carved relative to the ground it lies on, never
to an absolute low, so that a river on a hillside is a channel in the hill and not a canyon to sea level:

  1. The body is ordered from its mouth, the lowest ground in it, by geodesic distance within the body.
  2. A bank height is taken along that course from the ground just outside the body, smoothed, and made
     never to rise downstream.
  3. The water's height is a little below the banks, and falls along the course as they do, never rising
     downstream. A pond's is one height, so that it is flat.
  4. The bed lies below the water, deeper where the blue is denser.

The result is two rasters over the terrain map's pixels: the bed's height, and the water's. A pixel off the
water takes the water's height of the nearest pixel on it. `terrainfu brushes` lays the water over the
vertices of its finest cells by them, and by the blue, which shows where the river's edges are painted.
"""

from dataclasses import dataclass
from math import ceil, floor, sqrt

import numpy as np
from scipy import ndimage
from scipy.spatial import cKDTree
from skimage.graph import MCP_Geometric

from mapfile import MapError
from terrainfu.brushes import TerrainError, WATER_FREEBOARD, WATER_POND_DEPTH, WATER_RIVER_DEPTH


# a body whose length squared is under this many times its area is a pond: a disc is 1.3, and a river
# that is 20 m wide and a kilometre long is 50
POND_ELONGATION = 8

# how far from a body, in pixels, the ground counts as its bank
BANK_WIDTH = 2.5

# how far upstream, in pixels, the water looks for a bank lower than itself
BANK_REACH = 6

# the half-width, in pixels, of the smoothing of the banks
BANK_SMOOTHING = 2

# the water's heights are whole quarters of a unit. The slopes of two water triangles in cells under 49 units
# across, as cappy's are, then differ by more than quemap's NORMAL_EPSILON, 1e-4, wherever they differ at
# all, so that it never takes two planes that meet at an edge for one; and a quarter is exact in a float, and
# short in a map
RESOLUTION = 0.25


@dataclass
class Body:
  """What was made of one body of water, in metres: `low` and `high` are its water's lowest and highest."""
  pixels: int
  area: float
  length: float
  river: bool
  depth: float
  mouth: tuple
  low: float
  high: float


@dataclass
class WaterPlan:
  """The carve and the water's height, as rasters over a terrain map's pixels.

  `bed` is the lowest bed within reach of each pixel, +inf where there is none. A pixel's reach is as far as
  a vertex of the finest cells would reach, so that no channel falls between vertices. `level` is the
  water's height: a body's own on its pixels, and elsewhere that of the nearest pixel of any body. `blue`
  is the terrain map's, whose `threshold` is the painted edge of the water.
  """
  x0: float
  y1: float
  sx: float
  sy: float
  bed: np.ndarray
  level: np.ndarray
  bodies: list
  blue: np.ndarray
  threshold: float

  def pixel(self, x, y):
    h, w = self.bed.shape
    return (min(max(int(floor((self.y1 - y) / self.sy + 0.5)), 0), h - 1),
            min(max(int(floor((x - self.x0) / self.sx + 0.5)), 0), w - 1))

  def bed_at(self, x, y) -> float:
    return float(self.bed[self.pixel(x, y)])

  def level_at(self, x, y) -> float:
    return float(self.level[self.pixel(x, y)])

  def blue_along(self, points) -> np.ndarray:
    """The blue at each of `points`, an array of (x, y), bilinearly, as `terrainfu ground` paints it."""
    rows, cols = (self.y1 - points[:, 1]) / self.sy, (points[:, 0] - self.x0) / self.sx
    return ndimage.map_coordinates(self.blue, [rows, cols], order=1, mode="nearest")


@dataclass
class WaterSpec:
  """The water to carve: a terrain map's blue channel, from 0 to 1, and how deep to make it.

  Water is where the blue exceeds `threshold`. Away from its shores, a river's bed lies `river_depth` below
  its water at the densest blue, a pond's `pond_depth`. The water lies `freeboard` below the banks.
  """
  blue: np.ndarray
  threshold: float = 0.5
  river_depth: float = WATER_RIVER_DEPTH
  pond_depth: float = WATER_POND_DEPTH
  freeboard: float = WATER_FREEBOARD


def read_blue(path: str) -> np.ndarray:
  """The blue channel of an image, from 0 to 1, a row to each pixel row, the top row first."""
  try:
    from PIL import Image
  except ImportError:
    raise MapError(f"reading {path} needs Pillow, which is not installed: pip install pillow") from None
  try:
    image = Image.open(path)
    image.load()
  except (OSError, Image.DecompressionBombError) as e:
    raise MapError(f"cannot read image {path}: {e}") from e
  return np.asarray(image.convert("RGB").getchannel("B"), dtype=np.float64) / 255


def plan_water(spec: WaterSpec, height, x_range, y_range, fine: float) -> WaterPlan:
  """Carves every body of water in `spec` into the terrain, and finds its water's height.

  `height(x, y)` is the ground, `x_range` and `y_range` the terrain's extent, which the corner pixels' centers
  lie on, and `fine` the spacing of the finest cells that will hold the carve.
  """
  blue, threshold, river_depth, pond_depth = spec.blue, spec.threshold, spec.river_depth, spec.pond_depth
  freeboard = spec.freeboard
  h, w = blue.shape
  if h < 2 or w < 2:
    raise TerrainError("the water image must be at least 2 pixels each way")
  if not 0 <= threshold < 1:
    raise TerrainError("the water's threshold must be from 0 up to 1")
  if min(river_depth, pond_depth) <= 0 or freeboard <= 0:
    raise TerrainError("the water's depths and freeboard must be positive")
  (x0, x1), (y0, y1) = x_range, y_range
  sx, sy = (x1 - x0) / (w - 1), (y1 - y0) / (h - 1)
  px = min(sx, sy)
  pool = max(1, ceil(fine / 2 / px))
  # how far from the body a dry vertex can lie and still share a triangle with a wet one, which lies no further
  # out than half a finest cell's diagonal: a diagonal and a half, and half a pixel each way about the vertices
  rim = sqrt(2) * (pool + 1 + fine / px)
  margin = ceil(rim) + 1

  labels, count = ndimage.label(blue > threshold, structure=np.ones((3, 3)))
  bed = np.full((h, w), np.inf, dtype=np.float32)
  level = np.full((h, w), np.nan)
  plan = WaterPlan(x0, y1, sx, sy, bed, level, [], blue, threshold)
  for number, box in enumerate(ndimage.find_objects(labels), 1):
    r0, r1 = max(box[0].start - margin - 1, 0), min(box[0].stop + margin + 1, h)
    c0, c1 = max(box[1].start - margin - 1, 0), min(box[1].stop + margin + 1, w)
    body = labels[r0:r1, c0:c1] == number
    density = blue[r0:r1, c0:c1]
    _carve_body(plan, body, density, (r0, c0), height, threshold, river_depth, pond_depth, freeboard, pool,
                rim, margin)
  if count:
    _, (nr, nc) = ndimage.distance_transform_edt(labels == 0, sampling=(sy, sx), return_indices=True)
    plan.level = level[nr, nc]
  return plan


def _carve_body(plan, body, density, origin, height, threshold, river_depth, pond_depth, freeboard, pool,
                rim, margin):
  r0, c0 = origin
  dist, (nr, nc) = ndimage.distance_transform_edt(~body, return_indices=True)
  zone = dist <= margin
  ground = np.full(body.shape, np.nan)
  for r, c in zip(*np.nonzero(zone)):
    ground[r, c] = height(plan.x0 + (c0 + c) * plan.sx, plan.y1 - (r0 + r) * plan.sy)

  lowest = np.where(body, ground, np.inf)
  mouth = np.unravel_index(int(np.argmin(lowest)), body.shape)
  along, _ = MCP_Geometric(np.where(body, 1.0, np.inf), fully_connected=True).find_costs([mouth])
  length = float(along[body].max())
  area = float(body.sum()) * plan.sx * plan.sy
  length_m = length * min(plan.sx, plan.sy)
  river = length_m ** 2 / area >= POND_ELONGATION
  depth = river_depth if river else pond_depth

  # the bank at each pixel of the body is the lowest ground just outside it, so that the water never
  # overtops a bank, and a little smoothed so that one low sample does not set the water
  beside = np.where(body, np.inf, np.where(dist <= BANK_WIDTH, ground, np.inf))
  radius = int(BANK_WIDTH)
  disc = np.add.outer(np.arange(-radius, radius + 1) ** 2, np.arange(-radius, radius + 1) ** 2) <= BANK_WIDTH ** 2
  bank = ndimage.minimum_filter(beside, footprint=disc, mode="constant", cval=np.inf)
  known = np.isfinite(bank) & body
  size = 2 * BANK_SMOOTHING + 1
  weight = ndimage.uniform_filter(known.astype(float), size, mode="constant")
  mean = ndimage.uniform_filter(np.where(known, bank, 0.0), size, mode="constant")
  smooth = np.where(weight > 0, mean / np.where(weight > 0, weight, 1), np.inf)
  limit = np.where(known, np.minimum(smooth - freeboard, bank - freeboard / 2), np.inf)

  # a dry vertex within `rim` of the body takes the water's height of the pixel nearest it, and the cells are
  # too coarse to hold a bank between it and the wet vertices beside it, so its ground is a bank too, of that
  # pixel alone: then the water never spills over it, and a ground that falls away downstream holds down only
  # the water nearest it
  outside = ~body & (dist <= rim)
  low = np.full(body.shape, np.inf)
  np.minimum.at(low, (nr[outside], nc[outside]), ground[outside])
  limit = np.where(body, np.minimum(limit, low - freeboard), np.inf)

  # the water never rises downstream, toward the mouth, and never exceeds the bank beside it, so the highest
  # it can be at a pixel is the lowest limit upstream of it. The course is not a line but a body of pixels,
  # so "upstream" is every pixel within BANK_REACH of it that is no nearer the mouth, until nothing changes:
  # then no water is above any that lies upstream within reach of it, and a branch that runs low holds
  # down only the water below it
  columns = body.shape[1]
  flat = np.flatnonzero(body.ravel())
  where = np.column_stack(divmod(flat, columns))
  distance = along.ravel()[flat]
  ceiling = limit.ravel()[flat]
  if not np.isfinite(ceiling).any():
    raise TerrainError("a body of water has no ground beside it")
  if river:
    pairs = cKDTree(where).query_pairs(BANK_REACH, output_type="ndarray")
    down = np.concatenate([pairs[:, 0], pairs[:, 1]])
    up = np.concatenate([pairs[:, 1], pairs[:, 0]])
    keep = distance[up] >= distance[down]
    down, up = down[keep], up[keep]

    def settle(ceiling):
      while True:
        lowered = ceiling.copy()
        np.minimum.at(lowered, down, ceiling[up])
        if np.array_equal(lowered, ceiling):
          return ceiling
        ceiling = lowered

    ceiling = settle(ceiling)
  else:
    ceiling[:] = ceiling.min()
  # wide water has pixels with no bank in reach of them, which take the height of the nearest that has one
  known = np.isfinite(ceiling)
  if not known.all():
    ceiling[~known] = ceiling[known][cKDTree(where[known]).query(where[~known])[1]]
  if river:
    # each pixel takes the mean of the water within reach downstream of it, none of which is higher, so that
    # where a low bank holds the water down, it falls over the reach above the bank instead of all at once
    total, count = ceiling.copy(), np.ones(len(ceiling))
    np.add.at(total, up, ceiling[down])
    np.add.at(count, up, 1)
    ceiling = settle(np.minimum(ceiling, total / count))

  # the water is as high as that allows, which leaves a pond, or any water whose banks are level, flat
  at = np.full(body.size, np.nan)
  at[flat] = np.floor(ceiling / RESOLUTION) * RESOLUTION
  at = at.reshape(body.shape)

  taper = np.clip((density - threshold) / (1 - threshold), 0, 1)
  carve = np.where(body, at - depth * taper, np.inf)
  pooled = ndimage.minimum_filter(carve, size=2 * pool + 1, mode="constant", cval=np.inf)

  window = (slice(r0, r0 + body.shape[0]), slice(c0, c0 + body.shape[1]))
  plan.bed[window] = np.minimum(pooled, plan.bed[window])
  plan.level[window] = np.where(body, at, plan.level[window])
  plan.bodies.append(Body(int(body.sum()), area, length_m, bool(river), depth,
                          (plan.x0 + (c0 + mouth[1]) * plan.sx, plan.y1 - (r0 + mouth[0]) * plan.sy),
                          float(np.nanmin(at)), float(np.nanmax(at))))


def refined_cells(plan: WaterPlan, xs, ys, margin: int) -> set:
  """The (i, j) of the cells of the grid `xs` by `ys` that hold a vertex's carve, and `margin` cells about them."""
  rows, cols = np.nonzero(np.isfinite(plan.bed))
  if not len(rows):
    return set()
  px, py = plan.x0 + cols * plan.sx, plan.y1 - rows * plan.sy
  nx, ny = len(xs) - 1, len(ys) - 1
  core = np.zeros((ny, nx), dtype=bool)
  core[np.clip(np.searchsorted(ys, py, side="right") - 1, 0, ny - 1),
       np.clip(np.searchsorted(xs, px, side="right") - 1, 0, nx - 1)] = True
  region = ndimage.binary_dilation(core, structure=np.ones((3, 3)), iterations=margin) if margin else core
  return {(int(i), int(j)) for j, i in zip(*np.nonzero(region))}
