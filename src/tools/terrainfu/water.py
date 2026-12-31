"""Plan a terrain's rivers and ponds from the blue channel of a terrain map, for `terrainfu brushes`.

A body of water is a connected region of blue. Each is carved relative to the ground it lies on, never
to an absolute low, so that a river on a hillside is a channel in the hill and not a canyon to sea level:

  1. The body is ordered from its mouth, the lowest ground in it, by geodesic distance within the body. A body
     with more than one low end, which ridges higher than PROMINENCE part, has a mouth at each, and is ordered from
     each within the basin that is its own, so that the water rises to the ridge between two from both sides, and
     is not cut through it.
  2. A bank height is taken along that course from the ground just outside the body, smoothed, and made
     never to rise downstream.
  3. The water's height is a little below the banks, and falls along the course as they do, never rising
     downstream. A pond's is one height, so that it is flat.
  4. The bed lies below the water, deeper where the blue is denser. It may lie only so far under the lowest ground
     beside it, WATER_MAX_BELOW: a canyon is an error.

The result is two rasters over the terrain map's pixels: the bed's height, and the water's. A pixel off the
water takes the water's height of the nearest pixel on it. `terrainfu brushes` lays the water over the
vertices of its finest cells by them, and by the blue, which shows where the river's edges are painted.
"""

import sys
from dataclasses import dataclass
from math import ceil, floor, sqrt

import numpy as np
from scipy import ndimage
from scipy.spatial import cKDTree
from skimage.graph import MCP_Geometric
from skimage.segmentation import watershed

from mapfile import MapError
from toolcommon import blue_depth, open_image
from terrainfu.brushes import TerrainError, WATER_FREEBOARD, WATER_MAX_BELOW, WATER_POND_DEPTH, WATER_RIVER_DEPTH


# a body whose length squared is under this many times its area is a pond: a disc is 1.3, and a river
# that is 20 m wide and a kilometre long is 50
POND_ELONGATION = 8

# how far from a body, in pixels, the ground counts as its bank
BANK_WIDTH = 2.5

# how far upstream, in pixels, the water looks for a bank lower than itself
BANK_REACH = 6

# the half-width, in pixels, of the smoothing of the banks
BANK_SMOOTHING = 2

# a stream is narrow and steep where its water is no wider than STREAM_WIDTH metres and the ground under it falls at least
# STREAM_SLOPE (metres to the metre) along it. A river's banks are taken from the ground a few pixels about it and its water
# is averaged over BANK_REACH pixels downstream, so that on a fall of 0.4 it lies a dozen metres under the ground, in a trench
# whose sheer walls the finest cells cannot grade; a hillside brook's water keeps to a few metres of the ground, so that the
# bank of a stream is the ground that touches it alone, and its water is not averaged downstream
STREAM_WIDTH = 40.0
STREAM_SLOPE = 0.12
STREAM_BANK_WIDTH = 1.5

# the water's heights are whole quarters of a unit. The slopes of two water triangles in cells under 49 units
# across, as cappy's are, then differ by more than quemap's NORMAL_EPSILON, 1e-4, wherever they differ at
# all, so that it never takes two planes that meet at an edge for one; and a quarter is exact in a float, and
# short in a map
RESOLUTION = 0.25

# a body of water has a low end, a mouth, wherever its ground bottoms out between ridges that rise this much above it. A
# river that crosses a ridge less than this high is carved through it, as it always was; a higher one is two rivers
# that rise to the ridge between them, as a stream does
PROMINENCE = 18.0


@dataclass
class Body:
  """What was made of one body of water, in metres: `low` and `high` are its water's lowest and highest, and
  `ends` is how many low ends it has, each of which is a mouth."""
  area: float
  length: float
  river: bool
  depth: float
  mouth: tuple
  low: float
  high: float
  ends: int = 1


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
  its water at the densest blue, a pond's `pond_depth`. The water lies `freeboard` below the banks, and a bed
  that lies more than `max_below` under the lowest ground beside it is an error, as a canyon is. With `streams`, a river
  narrower than STREAM_WIDTH on a fall of STREAM_SLOPE or more keeps to the ground that touches it (a map opts in: `terrainfu
  brushes --water-streams`, because the rule changes the water of the maps that have such streams, a little).
  """
  blue: np.ndarray
  threshold: float = 0.5
  river_depth: float = WATER_RIVER_DEPTH
  pond_depth: float = WATER_POND_DEPTH
  freeboard: float = WATER_FREEBOARD
  max_below: float = WATER_MAX_BELOW
  streams: bool = False
  # the water's surface is the heightmap's, where there is water, and its depth is `river_depth` times the opacity that the terrain map's blue holds above its
  # threshold: the painting's layers are the truth, and nothing is planned (`plan_layers`)
  layered: bool = False
  # in a layered map, the terrain map's blue is the water's coverage, soft at its banks, and the depth is a picture of its own, from 0 to 1 as blue_depth reads it
  depth_map: np.ndarray = None


def read_blue(path: str) -> np.ndarray:
  """The blue channel of an image, from 0 to 1, a row to each pixel row, the top row first."""
  image = open_image(path, MapError)
  return np.asarray(image.convert("RGB").getchannel("B"), dtype=np.float64) / 255


def low_ends(ground, body, prominence=PROMINENCE) -> list:
  """The low ends of a body, as (row, col) of the lowest ground of each, the lowest end first.

  An end is a bottom of the ground within the body that no path through the body leaves for a lower one without
  climbing more than `prominence`. The pixels are taken in order of height, and the floods that grow from the
  bottoms meet at the ridges: of two that meet, the one with the higher bottom is an end of its own if the ridge
  stands more than `prominence` above that bottom, and is otherwise a dip in the lower one's. `ground` is the
  ground at each pixel of `body`, and its other pixels do not count.
  """
  rows, cols = np.nonzero(body)
  z = ground[rows, cols]
  order = np.argsort(z, kind="stable")
  if z[order[-1]] - z[order[0]] <= prominence:
    return [(int(rows[order[0]]), int(cols[order[0]]))]

  # plain lists: this visits every pixel of a body, and a river is a million of them
  index = np.full(body.shape, -1, dtype=np.int64)
  index[rows, cols] = np.arange(len(z))
  index, ys, xs, zs = index.tolist(), rows.tolist(), cols.tolist(), z.tolist()
  parent = list(range(len(zs)))
  bottom = list(range(len(zs)))
  placed = [False] * len(zs)
  height, width = body.shape

  def find(i):
    while parent[i] != i:
      parent[i] = parent[parent[i]]
      i = parent[i]
    return i

  ends = []
  for i in order.tolist():
    placed[i] = True
    r, c = ys[i], xs[i]
    roots = set()
    for rr in range(max(r - 1, 0), min(r + 2, height)):
      line = index[rr]
      for cc in range(max(c - 1, 0), min(c + 2, width)):
        j = line[cc]
        if j >= 0 and placed[j] and j != i:
          roots.add(find(j))
    if not roots:
      continue
    roots = sorted(roots, key=lambda k: (zs[bottom[k]], bottom[k]))
    elder = roots[0]
    for other in roots[1:]:
      if zs[i] - zs[bottom[other]] > prominence:
        ends.append(bottom[other])
      parent[other] = elder
    parent[i] = elder
  ends.append(bottom[find(int(order[0]))])
  ends.sort(key=lambda k: (zs[k], k))
  return [(ys[k], xs[k]) for k in ends]


def plan_water(spec: WaterSpec, height, x_range, y_range, fine: float) -> WaterPlan:
  """Carves every body of water in `spec` into the terrain, and finds its water's height.

  `height(x, y)` is the ground, `x_range` and `y_range` the terrain's extent, which the corner pixels' centers
  lie on, and `fine` the spacing of the finest cells that will hold the carve.
  """
  if spec.layered:
    return plan_layers(spec, height, x_range, y_range, fine)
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
                rim, margin, spec.max_below, spec.streams)
  if count:
    _, (nr, nc) = ndimage.distance_transform_edt(labels == 0, sampling=(sy, sx), return_indices=True)
    plan.level = level[nr, nc]
  return plan


# a bank is looked for this many pixels from the water, for the water that stands above it
BANK_LOOK = 2


def plan_layers(spec: WaterSpec, height, x_range, y_range, fine: float) -> WaterPlan:
  """The water as the painting holds it: the heightmap under water is the water's surface, whole quarters of a unit (RESOLUTION), and the layer `water`'s opacity,
  which the terrain map's blue holds above its threshold, is the depth below it, as a fraction of `spec.river_depth`. Nothing is planned or moved: `bed` is the
  surface less that depth, pooled as `plan_water`'s is, `level` the surface on the water's pixels and that of the nearest water elsewhere. `height.grid(xs, ys)`
  gives the heightmap's heights over all the pixels at once. What is wrong is said on stderr, with the place: water that stands above a bank."""
  blue, threshold, depth = spec.blue, spec.threshold, spec.river_depth
  h, w = blue.shape
  if h < 2 or w < 2:
    raise TerrainError("the water image must be at least 2 pixels each way")
  if not 0 <= threshold < 1 or depth <= 0:
    raise TerrainError("the water's threshold must be from 0 up to 1 and its depth positive")
  (x0, x1), (y0, y1) = x_range, y_range
  sx, sy = (x1 - x0) / (w - 1), (y1 - y0) / (h - 1)
  px = min(sx, sy)
  pool = max(1, ceil(fine / 2 / px))
  xs, ys = x0 + np.arange(w) * sx, y1 - np.arange(h) * sy
  if hasattr(height, "grid"):
    ground = height.grid(xs, ys)
  else:
    ground = np.array([[height(x, y) for x in xs] for y in ys])
  wet = blue > threshold
  labels, count = ndimage.label(wet, structure=np.ones((3, 3)))
  surface = np.where(wet, np.floor(ground / RESOLUTION + 0.5) * RESOLUTION, np.nan)
  taper = blue_depth(blue if spec.depth_map is None else spec.depth_map, threshold)
  carve = np.where(wet, surface - depth * taper, np.inf)
  bed = ndimage.minimum_filter(carve, size=2 * pool + 1, mode="constant", cval=np.inf).astype(np.float32)
  level = np.full((h, w), np.nan)
  bodies = []
  if count:
    _, (nr, nc) = ndimage.distance_transform_edt(labels == 0, sampling=(sy, sx), return_indices=True)
    level = surface[nr, nc]
    for number, box in enumerate(ndimage.find_objects(labels), 1):
      body = labels[box] == number
      area = float(body.sum()) * sx * sy
      length = float(max(body.shape)) * px * 1.2
      bodies.append(Body(area, length, length ** 2 / area >= POND_ELONGATION, depth, (xs[box[1].start], ys[box[0].start]), float(np.nanmin(surface[box][body])),
                         float(np.nanmax(surface[box][body])), 1))
  plan = WaterPlan(x0, y1, sx, sy, bed, level, bodies, blue, threshold)
  if count:
    # water above a bank: a wet pixel whose surface stands over the ground of a dry pixel within BANK_LOOK of it
    dry = np.where(wet, np.inf, ground)
    lowest = ndimage.minimum_filter(dry, footprint=np.ones((2 * BANK_LOOK + 1, 2 * BANK_LOOK + 1), dtype=bool), mode="constant", cval=np.inf)
    over = np.where(wet & np.isfinite(lowest), ground - lowest, -np.inf)  # the painted heights: the quarters are only how the brushes hold them
    bad = over > 0.01
    if bad.any():
      r, c = np.unravel_index(int(np.argmax(over)), over.shape)
      print(f"terrainfu brushes: the water stands over its bank at {int(bad.sum())} pixels, the worst {over[r, c]:.2f} units at {xs[c]:.0f} {ys[r]:.0f}", file=sys.stderr)
  return plan


def _streams(body, ground, sx, sy) -> np.ndarray:
  """The pixels of a river that are a stream's: where all the water within BANK_REACH pixels is narrower than STREAM_WIDTH
  metres, and the ground under it falls at least STREAM_SLOPE. Where a stream meets a wider river, or the fall eases, it
  stops being one by then, and its water is averaged down to the river's as any river's is."""
  radius = int(BANK_REACH)
  disc = np.add.outer(np.arange(-radius, radius + 1) ** 2, np.arange(-radius, radius + 1) ** 2) <= BANK_REACH ** 2
  half = ndimage.maximum_filter(ndimage.distance_transform_edt(body, sampling=(sy, sx)), footprint=disc, mode="constant", cval=0.0)
  narrow = body & (2 * half <= STREAM_WIDTH)
  if not narrow.any():
    return narrow
  filled = np.where(np.isfinite(ground), ground, 0.0)
  fall = np.hypot(*np.gradient(ndimage.uniform_filter(filled, 5, mode="nearest"), sy, sx))
  return narrow & (fall >= STREAM_SLOPE)


def _carve_body(plan, body, density, origin, height, threshold, river_depth, pond_depth, freeboard, pool,
                rim, margin, max_below, streams_wanted=False):
  r0, c0 = origin
  dist, (nr, nc) = ndimage.distance_transform_edt(~body, return_indices=True)
  zone = dist <= margin
  ground = np.full(body.shape, np.nan)
  for r, c in zip(*np.nonzero(zone)):
    ground[r, c] = height(plan.x0 + (c0 + c) * plan.sx, plan.y1 - (r0 + r) * plan.sy)

  ends = low_ends(ground, body, PROMINENCE)
  mouth = ends[0]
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

  # a stream on a steep fall is held by the ground that touches it, not by the lowest ground a few pixels about it, which on
  # a slope lies a dozen metres lower, down the hill
  streams = _streams(body, ground, plan.sx, plan.sy) if river and streams_wanted else np.zeros(body.shape, dtype=bool)
  if streams.any():
    touching = np.where(body, np.inf, np.where(dist <= STREAM_BANK_WIDTH, ground, np.inf))
    reach = int(STREAM_BANK_WIDTH)
    near = np.add.outer(np.arange(-reach, reach + 1) ** 2, np.arange(-reach, reach + 1) ** 2) <= STREAM_BANK_WIDTH ** 2
    touched = ndimage.minimum_filter(touching, footprint=near, mode="constant", cval=np.inf)
    held = np.where(streams, np.minimum(touched - freeboard, low - freeboard), np.inf)
    # the middle of a stream a few pixels wide touches no ground, and takes that of the water nearest it that does
    touches = np.isfinite(held)
    if touches.any():
      _, (fr, fc) = ndimage.distance_transform_edt(~touches, return_indices=True)
      held = held[fr, fc]
    limit = np.where(streams & np.isfinite(held), held, limit)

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
  stream = streams.ravel()[flat]
  if not np.isfinite(ceiling).any():
    raise TerrainError("a body of water has no ground beside it")
  if river:
    if len(ends) > 1:
      # a body of more than one low end is a basin to each, parted at the ridge between them, and the water in each
      # runs down to its own mouth, so that it rises to the ridge from both sides instead of cutting through it.
      # A pixel's course is its distance, within its basin, from the mouth of that basin
      markers = np.zeros(body.shape, dtype=np.int32)
      for number, end in enumerate(ends, 1):
        markers[end] = number
      basin = watershed(np.where(body, ground, 0.0), markers, mask=body, connectivity=2)
      along = np.full(body.shape, np.inf)
      for number, end in enumerate(ends, 1):
        costs, _ = MCP_Geometric(np.where(basin == number, 1.0, np.inf), fully_connected=True).find_costs([end])
        along = np.where(basin == number, costs, along)
      distance = along.ravel()[flat]
      parted = basin.ravel()[flat]
    pairs = cKDTree(where).query_pairs(BANK_REACH, output_type="ndarray")
    down = np.concatenate([pairs[:, 0], pairs[:, 1]])
    up = np.concatenate([pairs[:, 1], pairs[:, 0]])
    keep = distance[up] >= distance[down]
    if len(ends) > 1:
      keep &= parted[up] == parted[down]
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
    # (a stream's water is not: it keeps to the ground that falls under it)
    total, count = ceiling.copy(), np.ones(len(ceiling))
    loose = ~stream[up]
    np.add.at(total, up[loose], ceiling[down[loose]])
    np.add.at(count, up[loose], 1)
    ceiling = settle(np.minimum(ceiling, total / count))

  # the water is as high as that allows, which leaves a pond, or any water whose banks are level, flat
  at = np.full(body.size, np.nan)
  at[flat] = np.floor(ceiling / RESOLUTION) * RESOLUTION
  at = at.reshape(body.shape)

  taper = np.clip((density - threshold) / (1 - threshold), 0, 1)
  carve = np.where(body, at - depth * taper, np.inf)

  # the bed lies a river's depth and the freeboard under the banks, and a pond's: where it lies far under the ground
  # beside it, the water was held down by something that it should not be, as a ridge that it ran through was
  below = np.full(body.shape, -np.inf)
  measured = body & np.isfinite(bank)
  below[measured] = bank[measured] - carve[measured]
  worst = np.unravel_index(int(np.argmax(below)), below.shape)
  if below[worst] > max_below:
    raise TerrainError(f"the bed of the water at {plan.x0 + (c0 + worst[1]) * plan.sx:.0f} "
                       f"{plan.y1 - (r0 + worst[0]) * plan.sy:.0f} lies {below[worst]:.0f} under the ground beside it, "
                       f"which is more than the {max_below:g} that it may")
  pooled = ndimage.minimum_filter(carve, size=2 * pool + 1, mode="constant", cval=np.inf)

  window = (slice(r0, r0 + body.shape[0]), slice(c0, c0 + body.shape[1]))
  plan.bed[window] = np.minimum(pooled, plan.bed[window])
  plan.level[window] = np.where(body, at, plan.level[window])
  plan.bodies.append(Body(area, length_m, bool(river), depth,
                          (plan.x0 + (c0 + mouth[1]) * plan.sx, plan.y1 - (r0 + mouth[0]) * plan.sy),
                          float(np.nanmin(at)), float(np.nanmax(at)), len(ends)))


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
