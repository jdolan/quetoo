"""Plan a terrain's rivers and ponds from the blue channel of a terrain map, for `terrainfu brushes`.

A body of water is a connected region of blue. Each is carved relative to the ground it lies on, never
to an absolute low, so that a river on a hillside is a channel in the hill and not a canyon to sea level:

  1. The body is ordered from its mouth, the lowest ground in it, by geodesic distance within the body.
  2. A bank height is taken along that course from the ground just outside the body, smoothed, and made
     never to rise downstream.
  3. The water's level is a little below the banks, in whole units, and steps down along the course in
     reaches that are each level. A pond is one reach.
  4. The bed lies below the level, deeper where the blue is denser, so that the edges shelve up into banks.

The result is a raster of bed heights and of reach numbers over the terrain map's pixels. The terrain takes
its carved height, min(ground, bed), where it has a vertex, and fills each reach's level over it.
"""

from dataclasses import dataclass, field
from math import ceil, floor

import numpy as np
from scipy import ndimage
from scipy.spatial import cKDTree
from skimage.graph import MCP_Geometric

from mapfile import MapError
from terrainfu.brushes import TerrainError, WATER_FREEBOARD, WATER_POND_DEPTH, WATER_RIVER_DEPTH, WATER_STEP


# a body whose length squared is under this many times its area is a pond: a disc is 1.3, and a river
# that is 20 m wide and a kilometre long is 50
POND_ELONGATION = 8

# how far from a body, in pixels, the ground counts as its bank
BANK_WIDTH = 2.5

# how far upstream, in pixels, a level looks for a bank lower than itself
BANK_REACH = 6

# the half-width, in pixels, of the smoothing of the banks
BANK_SMOOTHING = 2


@dataclass
class Body:
  """What was made of one body of water, in metres and in whole units of level."""
  pixels: int
  area: float
  length: float
  river: bool
  depth: float
  mouth: tuple
  reaches: list = field(default_factory=list)

  @property
  def levels(self):
    return [level for level, _ in self.reaches]


@dataclass
class WaterPlan:
  """The carve and the reaches, as rasters over a terrain map's pixels.

  `bed` is the lowest bed within reach of each pixel, +inf where there is none, and `reach` the number of
  the reach that owns that pixel's neighbourhood, -1 where there is none; `levels[reach]` is its level. A
  pixel's neighbourhood reaches as far as a vertex of the finest cells would, so that no channel falls
  between vertices.
  """
  x0: float
  y1: float
  sx: float
  sy: float
  bed: np.ndarray
  reach: np.ndarray
  levels: list
  bodies: list

  def pixel(self, x, y):
    h, w = self.bed.shape
    return (min(max(int(floor((self.y1 - y) / self.sy + 0.5)), 0), h - 1),
            min(max(int(floor((x - self.x0) / self.sx + 0.5)), 0), w - 1))

  def bed_at(self, x, y) -> float:
    return float(self.bed[self.pixel(x, y)])

  def reach_at(self, x, y) -> int:
    return int(self.reach[self.pixel(x, y)])


@dataclass
class WaterSpec:
  """The water to carve: a terrain map's blue channel, from 0 to 1, and how deep and how level to make it.

  Water is where the blue exceeds `threshold`. A river's bed lies `river_depth` below its level at the
  densest blue, a pond's `pond_depth`. The level lies `freeboard` below the banks, and a river's levels are
  multiples of `step`, so that it steps down in reaches that high.
  """
  blue: np.ndarray
  threshold: float = 0.5
  river_depth: float = WATER_RIVER_DEPTH
  pond_depth: float = WATER_POND_DEPTH
  freeboard: float = WATER_FREEBOARD
  step: float = WATER_STEP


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
  """Carves and levels every body of water in `spec`, over the terrain.

  `height(x, y)` is the ground, `x_range` and `y_range` the terrain's extent, which the corner pixels' centers
  lie on, and `fine` the spacing of the finest cells that will hold the carve.
  """
  blue, threshold, river_depth, pond_depth = spec.blue, spec.threshold, spec.river_depth, spec.pond_depth
  freeboard, step = spec.freeboard, spec.step
  h, w = blue.shape
  if h < 2 or w < 2:
    raise TerrainError("the water image must be at least 2 pixels each way")
  if not 0 <= threshold < 1:
    raise TerrainError("the water's threshold must be from 0 up to 1")
  if min(river_depth, pond_depth) <= 0 or freeboard <= 0 or step <= 0:
    raise TerrainError("the water's depths, freeboard and step must be positive")
  (x0, x1), (y0, y1) = x_range, y_range
  sx, sy = (x1 - x0) / (w - 1), (y1 - y0) / (h - 1)
  px = min(sx, sy)
  pool = max(1, ceil(fine / 2 / px))
  # far enough that the ground beside a reach is above its level wherever a cell with a carved vertex reaches
  margin = pool + ceil(fine / px) + 1

  labels, count = ndimage.label(blue > threshold, structure=np.ones((3, 3)))
  bed = np.full((h, w), np.inf, dtype=np.float32)
  reach = np.full((h, w), -1, dtype=np.int32)
  plan = WaterPlan(x0, y1, sx, sy, bed, reach, [], [])
  for number, box in enumerate(ndimage.find_objects(labels), 1):
    r0, r1 = max(box[0].start - margin - 1, 0), min(box[0].stop + margin + 1, h)
    c0, c1 = max(box[1].start - margin - 1, 0), min(box[1].stop + margin + 1, w)
    body = labels[r0:r1, c0:c1] == number
    density = blue[r0:r1, c0:c1]
    _carve_body(plan, body, density, (r0, c0), height, threshold, river_depth, pond_depth, freeboard, step,
                pool, margin)
  return plan


def _carve_body(plan, body, density, origin, height, threshold, river_depth, pond_depth, freeboard, step,
                pool, margin):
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
  # overtops a bank, and a little smoothed so that one low sample does not set a level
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

  # a level never rises downstream, toward the mouth, and never exceeds the bank beside it, so the highest it
  # can be at a pixel is the lowest limit upstream of it. The course is not a line but a body of pixels, so
  # "upstream" is every pixel within BANK_REACH of it that is no nearer the mouth, until nothing changes:
  # then no level is above one that lies upstream within reach of it, and a branch that runs low holds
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
    while True:
      lowered = ceiling.copy()
      np.minimum.at(lowered, down, ceiling[up])
      if np.array_equal(lowered, ceiling):
        break
      ceiling = lowered
  else:
    ceiling[:] = ceiling.min()
  # wide water has pixels with no bank in reach of them, which take the level of the nearest that has one
  known = np.isfinite(ceiling)
  if not known.all():
    ceiling[~known] = ceiling[known][cKDTree(where[known]).query(where[~known])[1]]

  # a river's reach is level, at the highest multiple of `step` that no bank beside it is below, so that
  # reaches meet in steps of that height, and rivers that fall through the same heights share levels. A
  # pond is one reach, at the highest whole unit.
  at = np.full(body.size, np.inf)
  at[flat] = ceiling
  at = at.reshape(body.shape)
  rounded = np.floor(np.floor(at / step) * step if river else at)
  levels = sorted({int(v) for v in rounded[body]})
  first = len(plan.levels)
  reach_of = np.searchsorted(levels, np.where(body, rounded, levels[0]))
  level_of = np.where(body, np.asarray(levels)[reach_of], 0.0)

  taper = np.clip((density - threshold) / (1 - threshold), 0, 1)
  carve = np.where(body, level_of - depth * taper, np.inf)
  pooled = ndimage.minimum_filter(carve, size=2 * pool + 1, mode="constant", cval=np.inf)
  owner = first + reach_of[nr, nc]

  window = (slice(r0, r0 + body.shape[0]), slice(c0, c0 + body.shape[1]))
  better = pooled < plan.bed[window]
  plan.bed[window] = np.where(better, pooled, plan.bed[window])
  plan.reach[window] = np.where(better, owner, plan.reach[window])

  plan.levels.extend(levels)
  plan.bodies.append(Body(int(body.sum()), area, length_m, bool(river), depth,
                          (plan.x0 + (c0 + mouth[1]) * plan.sx, plan.y1 - (r0 + mouth[0]) * plan.sy),
                          [(level, int((reach_of[body] == i).sum())) for i, level in enumerate(levels)]))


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
