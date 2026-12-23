"""terrainfu grade: grades a heightmap along its terrain map's rivers, so that their water lies just below their banks.

A river painted over rolling ground climbs and falls with it, but its water cannot rise downstream: `terrainfu
brushes` holds each reach below the lowest bank anywhere upstream of it, and a river across hills sinks into a
gorge, its water tens of units below the land beside it. Grading cuts the river a valley through the rises and fills
the dips under it, as a river would have worn its land, before anything else reads the heightmap:

  1. Each body of water, a connected region of blue, is worked on a coarse grid, `--cell` across, and ordered from
     its mouth, by distance along it. A body that leaves the map flows out where its bank is lowest at the map's
     edge, and any other from its lowest bank.
  2. Its bank is the land beside it, out to BANK_RING cells, smoothed along its course over `--smoothing`.
  3. Its level runs between two that never rise downstream: the lowest bank anywhere upstream, which only cuts the
     land, and the highest anywhere downstream, which only fills it, a share `--fill` of the way from the first to
     the second, so that it never rises downstream either. Water LAKE_WIDTH times wider than its river mostly is
     is a lake, and flat, at its lowest.
  4. The ground is the level under the water and for `--bank` beside it, which reaches past the ground that
     `terrainfu brushes` takes for the bank, so that none of that lies below the level and holds the water down. Beyond, the land may rise from the level or
     fall from it no steeper than `--slope`: what stands higher is cut down to that, and what lies lower is filled
     up to it, and the rest is left as it was. The river has a valley, or a causeway, as wide as the land asks.

The water then lies a freeboard below the banks, as `terrainfu brushes` lays it, the whole of its course. The
graded heightmap is the size of the one given, and every later step reads it instead: `brushes`, `ground`, `chart`
and `mask`, and so the buildings' ground too.
"""

import math
import sys

import numpy as np

from toolcommon import load_gray, open_image

from .terrainmap import TerrainMapError, resample

# how far beside a body of water, in coarse cells, the land counts as its bank
BANK_RING = 3

# the land's detail, finer than this many units, is laid back over the graded land, which is graded without it
DETAIL = 30.0

# water this many times wider than its river is, along its middle, is a lake, whose water is flat
LAKE_WIDTH = 3.0


class GradeError(TerrainMapError):
  """A grading option or image that cannot be used."""


def cone(seeds, rise, sx, sy):
  """The lowest a surface may stand that rises from `seeds`, heights where they are given and +inf elsewhere, by
  `rise` a unit: at each pixel, the least over the seeds of the seed's height and `rise` times the way to it, by
  steps to the eight neighbours and the knight's moves beyond them, which keep it within 3% of round."""
  out = seeds.astype(np.float64, copy=True)
  h, w = out.shape
  steps = [(dr, dc, rise * math.hypot(dr * sy, dc * sx)) for dr in range(-2, 3) for dc in range(-2, 3)
           if (dr or dc) and (abs(dr) < 2 and abs(dc) < 2 or abs(dr) + abs(dc) == 3)]
  while True:
    before = out.copy()
    for dr, dc, cost in steps:
      dst = out[max(0, dr):h + min(0, dr), max(0, dc):w + min(0, dc)]
      src = out[max(0, -dr):h + min(0, -dr), max(0, -dc):w + min(0, -dc)]
      np.minimum(dst, src + cost, out=dst)
    if np.array_equal(before, out):
      return out


def block(values, f, reduce):
  """`values` reduced over blocks of f by f pixels, its edges padded with their own values."""
  h, w = values.shape
  ph, pw = -h % f, -w % f
  padded = np.pad(values, ((0, ph), (0, pw)), mode="edge")
  return reduce(padded.reshape((h + ph) // f, f, (w + pw) // f, f), axis=(1, 3))


def neighbours(nodes, shape):
  """The 8-neighbour pairs among `nodes`, a boolean grid, as two arrays of node numbers, each pair once."""
  index = np.full(shape, -1, dtype=np.int64)
  index[nodes] = np.arange(int(nodes.sum()))
  a, b = [], []
  h, w = shape
  for dr, dc in ((0, 1), (1, -1), (1, 0), (1, 1)):
    src = index[0:h - dr, max(0, -dc):w - max(0, dc)]
    dst = index[dr:h, max(0, dc):w - max(0, -dc)]
    keep = (src >= 0) & (dst >= 0)
    a.append(src[keep])
    b.append(dst[keep])
  return np.concatenate(a), np.concatenate(b), index


def level_of(bank, along, a, b, fill):
  """The level along a body: between the lowest bank upstream and the highest downstream, `fill` of the way from
  the first to the second. `a` and `b` are its neighbour pairs; upstream is farther `along` from the mouth."""
  n = len(bank)
  up = [[] for _ in range(n)]
  down = [[] for _ in range(n)]
  for p, q in zip(a.tolist(), b.tolist()):
    if along[p] < along[q]:
      up[p].append(q)
      down[q].append(p)
    elif along[q] < along[p]:
      up[q].append(p)
      down[p].append(q)
  order = np.argsort(along, kind="stable")
  low, high = bank.copy(), bank.copy()
  for p in order[::-1].tolist():
    for q in up[p]:
      if low[q] < low[p]:
        low[p] = low[q]
  for p in order.tolist():
    for q in down[p]:
      if high[q] > high[p]:
        high[p] = high[q]
  return low + fill * (high - low), up


def settle(level, along, up):
  """The level, lowered where it would rise downstream of any water upstream of it."""
  level = level.copy()
  for p in np.argsort(along, kind="stable")[::-1].tolist():
    for q in up[p]:
      if level[q] < level[p]:
        level[p] = level[q]
  return level


def grade(z, blue, extent, cell=12.0, fill=0.5, bank=60.0, slope=20.0, fall=35.0, smoothing=150.0, threshold=0.5):
  """Grades heights `z`, in units, along the water of `blue`, from 0 to 1, both the same size, over `extent` (width,
  height) in units, the corner pixels' centers on its corners. Returns the graded heights and, for each body of
  water, a dict of what was made of it."""
  from scipy import ndimage
  from scipy.sparse import coo_matrix, diags, identity
  from skimage.graph import MCP_Geometric
  from skimage.morphology import skeletonize

  if z.shape != blue.shape:
    raise GradeError("the heights and the water must be the same size")
  if not 0 <= fill <= 1:
    raise GradeError("--fill must be from 0 to 1")
  if cell <= 0 or bank < 0 or not 0 < slope < 90 or not 0 < fall < 90 or smoothing < 0:
    raise GradeError("--cell, --slope and --fall must be positive, --bank and --smoothing not negative, and --slope "
                     "and --fall under 90")
  h, w = z.shape
  sx, sy = extent[0] / (w - 1), extent[1] / (h - 1)
  px = min(sx, sy)
  water = blue > threshold
  if not water.any():
    raise GradeError("the terrain map has no water")

  f = max(1, round(cell / px))
  cpx = f * px
  coarse = block(water, f, np.max)
  ground = block(z, f, np.mean)
  ch, cw = coarse.shape

  # the bank: the land beside the water, each cell of it given to the water nearest it
  dist, (nr, nc) = ndimage.distance_transform_edt(~coarse, return_indices=True)
  ring = ~coarse & (dist <= BANK_RING)
  total = np.zeros(coarse.shape)
  count = np.zeros(coarse.shape)
  np.add.at(total, (nr[ring], nc[ring]), ground[ring])
  np.add.at(count, (nr[ring], nc[ring]), 1)

  labels, bodies = ndimage.label(coarse, structure=np.ones((3, 3)))
  level = np.full(coarse.shape, np.nan)
  report = []
  for number, box in enumerate(ndimage.find_objects(labels), 1):
    r0, r1 = max(box[0].start - 1, 0), min(box[0].stop + 1, ch)
    c0, c1 = max(box[1].start - 1, 0), min(box[1].stop + 1, cw)
    body = labels[r0:r1, c0:c1] == number
    a, b, index = neighbours(body, body.shape)
    n = int(body.sum())
    known = count[r0:r1, c0:c1][body]
    banks = np.where(known > 0, total[r0:r1, c0:c1][body] / np.maximum(known, 1), 0.0)
    if not (known > 0).any():
      raise GradeError("a body of water has no land beside it")

    # the bank smoothed along the course: each step, a cell takes the mean of itself and its neighbours, the
    # cells with no land beside them counting for nothing
    adjacency = coo_matrix((np.ones(2 * len(a)), (np.concatenate([a, b]), np.concatenate([b, a]))), shape=(n, n))
    step = (identity(n) + adjacency).tocsr()
    step = diags(1.0 / np.asarray(step.sum(axis=1)).ravel()) @ step
    value, weight = banks * (known > 0), (known > 0).astype(float)
    for _ in range(math.ceil(1.5 * (smoothing / cpx) ** 2)):
      value, weight = step @ value, step @ weight
    banks = np.where(weight > 1e-9, value / np.maximum(weight, 1e-9), np.nan)
    if np.isnan(banks).any():
      banks[np.isnan(banks)] = np.nanmean(banks)

    # the mouth: where the body leaves the map, if it does, at its lowest bank there; else its lowest bank
    rows, cols = np.nonzero(body)
    edge = (rows + r0 == 0) | (rows + r0 == ch - 1) | (cols + c0 == 0) | (cols + c0 == cw - 1)
    candidates = np.flatnonzero(edge) if edge.any() else np.arange(n)
    mouth = int(candidates[np.argmin(banks[candidates])])
    costs, _ = MCP_Geometric(np.where(body, 1.0, np.inf), fully_connected=True).find_costs([(rows[mouth], cols[mouth])])
    along = costs[body] * cpx
    graded, up = level_of(banks, along, a, b, fill)

    # a lake's water is flat, at its lowest: then the water below it is lowered as far, so that none rises
    inside = ndimage.distance_transform_edt(body) * cpx
    typical = float(np.median(inside[skeletonize(body)]))
    lakes, count_lakes = ndimage.label(inside > LAKE_WIDTH * typical, structure=np.ones((3, 3)))
    if count_lakes:
      reached = np.zeros(body.shape, dtype=np.int64)
      for k in range(1, count_lakes + 1):
        radius = math.ceil(float(inside[lakes == k].max()) / cpx) + 1
        grown = ndimage.binary_dilation(lakes == k, iterations=radius) & body
        reached[grown & (reached == 0)] = k
      grid = np.full(body.shape, np.nan)
      grid[body] = graded
      # a lake that one before it has taken in, as two lobes of one lake are, holds none of its own
      for k in range(1, count_lakes + 1):
        if (reached == k).any():
          grid[reached == k] = np.nanmin(grid[reached == k])
      graded = settle(grid[body], along, up)

    window = (slice(r0, r1), slice(c0, c1))
    level[window][body] = graded
    departure = graded - banks
    x0, y1 = -extent[0] / 2, extent[1] / 2
    report.append({"length": float(along.max()), "mouth": (x0 + ((cols[mouth] + c0) * f + f / 2) * sx,
                                                          y1 - ((rows[mouth] + r0) * f + f / 2) * sy),
                   "low": float(graded.min()), "high": float(graded.max()),
                   "cut": float(max(0.0, -departure.min())), "filled": float(max(0.0, departure.max()))})

  # the water and its banks take the level of the water nearest them, eased between one cell and the next; the
  # land beyond stands between two cones from them, of the slope and the fall. The land's shape is graded without
  # its detail, which is laid back over it beyond the banks, so that a valley's walls are as rough as the land
  dist, (nr, nc) = ndimage.distance_transform_edt(~water, return_indices=True, sampling=(sy, sx))
  cr, cc = np.minimum(nr // f, ch - 1), np.minimum(nc // f, cw - 1)
  target = ndimage.gaussian_filter(level[cr, cc], 1.5 * f)
  near = dist <= bank
  upper = cone(np.where(near, target, np.inf), math.tan(math.radians(slope)), sx, sy)
  lower = -cone(np.where(near, -target, np.inf), math.tan(math.radians(fall)), sx, sy)
  shape = ndimage.gaussian_filter(z, (DETAIL / 2 / sy, DETAIL / 2 / sx))
  graded = np.minimum(np.maximum(shape, lower), upper)
  t = np.clip((dist - bank) / (2 * DETAIL), 0.0, 1.0)
  detail = (z - shape) * t * t * (3.0 - 2.0 * t)
  # land the cones leave alone is left as it was
  untouched = (shape >= lower) & (shape <= upper) & ~near
  return np.where(untouched & (t >= 1), z, graded + detail), report


def add_arguments(p):
  p.add_argument("heightmap", help="the heightmap, 16 or 8 bit, as `terrainfu xcf` makes it")
  p.add_argument("terrain", help="the terrain map, whose blue is the water")
  p.add_argument("output", help="the graded heightmap to write, 16 bit, the size of the heightmap")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("LOW", "HIGH"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--cell", type=float, default=12.0, help="the coarse grid the rivers are worked on (default 12)")
  p.add_argument("--fill", type=float, default=0.5,
                 help="how far the level lies from cutting the land only, 0, to filling it only, 1 (default 0.5)")
  p.add_argument("--bank", type=float, default=60.0,
                 help="how far beside the water the land is at its level (default 60): farther than `terrainfu brushes` "
                      "takes the ground beside the water for its bank, which is 53 for its default --finest of 23")
  p.add_argument("--slope", type=float, default=20.0,
                 help="the steepest, in degrees, that the land beyond the bank rises from the level, a valley's walls "
                      "(default 20)")
  p.add_argument("--fall", type=float, default=35.0,
                 help="the steepest, in degrees, that the land beyond the bank falls from the level, a causeway's "
                      "sides (default 35)")
  p.add_argument("--smoothing", type=float, default=150.0, help="the distance the bank is smoothed over along "
                                                                "the river's course (default 150)")
  p.add_argument("--threshold", type=float, default=0.5, help="the blue that is water (default 0.5)")


def run(args) -> int:
  from PIL import Image
  try:
    heights = load_gray(args.heightmap, GradeError, "heightmap")
    terrain = open_image(args.terrain, GradeError, "terrain map").convert("RGB")
    blue = np.asarray(terrain.getchannel("B"), dtype=np.float64) / 255.0
    low, high = args.z_range
    if high <= low:
      raise GradeError("--z-range's high must be above its low")
    if blue.shape[0] != blue.shape[1] or heights.shape[0] != heights.shape[1]:
      raise GradeError("the heightmap and the terrain map must be square")
    # the water, at the heightmap's size: a terrain map a whole number of times larger keeps its narrowest streams,
    # each block of it water where any of it is
    ratio = blue.shape[0] / heights.shape[0]
    if ratio == round(ratio) and ratio > 1:
      blue = block(blue, round(ratio), np.max)
    elif ratio != 1:
      blue = resample(blue, heights.shape[0])
    z = low + (high - low) * heights
    graded, report = grade(z, blue, args.size, args.cell, args.fill, args.bank, args.slope, args.fall,
                           args.smoothing, args.threshold)
  except (OSError, TerrainMapError) as e:
    print(f"terrainfu grade: {e}", file=sys.stderr)
    return 1
  out = np.clip((graded - low) / (high - low), 0.0, 1.0)
  from scipy import ndimage
  sx, sy = args.size[0] / (z.shape[1] - 1), args.size[1] / (z.shape[0] - 1)
  beyond = ndimage.distance_transform_edt(blue <= args.threshold, sampling=(sy, sx)) > args.bank
  change = (graded - z)[beyond]
  quantized = np.round(out * 65535).astype(np.uint16)
  if sys.byteorder == "big":
    quantized = quantized.byteswap()
  Image.frombytes("I;16", (quantized.shape[1], quantized.shape[0]), quantized.tobytes()).save(args.output, optimize=True)
  for k, r in enumerate(report, 1):
    print(f"terrainfu grade: water {k}: {r['length']:.0f} along its course from its mouth at {r['mouth'][0]:.0f} "
          f"{r['mouth'][1]:.0f}, its banks from {r['low']:.1f} to {r['high']:.1f}, cut up to {r['cut']:.1f} and "
          f"filled up to {r['filled']:.1f}", file=sys.stderr)
  print(f"terrainfu grade: beyond the banks, {100 * (np.abs(change) >= 0.5).mean():.1f}% of the land graded, cut up "
        f"to {max(0.0, float(-change.min())):.1f} and filled up to {max(0.0, float(change.max())):.1f}; wrote "
        f"{args.output}, {out.shape[1]} x {out.shape[0]}", file=sys.stderr)
  return 0
