"""terrainfu streets: redraws a terrain map's painted roads at one width, and cuts lanes through a city's large blocks.

A road painted by hand is as wide as the brush that painted it: Verdun's were 58 units, three times cappy's. Each
road's middle is found, and the road drawn again about it at `--width`, so that the painter chooses where the roads
run and the map chooses how wide they are.

A road painted much wider than the rest, a square or a roundabout, is kept as it was painted.

A city's blocks, the ground inside its mask that no road, water or wood takes, are then cut by lanes of
`--lane-width` until none is longer than `--block`. A block's lane runs square to the way its edges mostly face,
a quarter turn alike, or along it, whichever cuts its longer side, through its middle, give or take, and each part is cut again, as
a town grows lanes between the streets that bound it; a lane runs out to the block's edges, to the streets, the
water, the woods or the city's edge.

The terrain map's woods (G) and water (B) are kept as they are, and only its roads (R) change.
"""

import math

import numpy as np

from toolcommon import open_image

from .terrainmap import TerrainMapError

# a lane cuts a block no closer than this fraction of its length to its middle, and turns from straight across by
# no more than this, in degrees
LANE_JITTER = 0.15
LANE_TURN = 3.0

# a road painted this much wider than the roads' usual width is a square, which is kept as it was painted
SQUARE = 2.0

# a block smaller than this many pixels is too small to cut
LEAST_BLOCK = 16


class StreetsError(TerrainMapError):
  """A street option or image that cannot be used."""


def redraw(road: np.ndarray, width: float) -> np.ndarray:
  """The roads of the mask `road`, drawn again `width` pixels wide about their middles; but where a road was painted
  SQUARE times wider than the roads mostly are, as a square or a roundabout, it is kept as it was painted."""
  from scipy import ndimage
  from skimage.morphology import skeletonize

  if not road.any():
    return road.copy()
  skeleton = skeletonize(road)
  # less the specks of two pixels or fewer, labelled here: scikit-image 0.26 renamed remove_small_objects's size, and
  # the 0.25 that CI's Python 3.10 installs lacks the new name
  labels, _ = ndimage.label(skeleton, structure=np.ones((3, 3), bool))
  middles = skeleton & (np.bincount(labels.ravel())[labels] > 2)
  redrawn = ndimage.distance_transform_edt(~middles) <= width / 2
  # the squares: what is left of the roads when they are opened by a disc wider than a road mostly is
  inside = ndimage.distance_transform_edt(road)
  radius = SQUARE * float(np.median(inside[skeleton]))
  squares = ndimage.distance_transform_edt(~(inside > radius)) <= radius
  return redrawn | (squares & road)


def cut(blocks: np.ndarray, longest: float, lane: float, rng) -> np.ndarray:
  """The lanes that cut the mask `blocks` until no part of it is longer than `longest` pixels, each `lane` pixels
  wide. A part is cut across its longest side, as its points spread, through its middle, give or take LANE_JITTER of
  its length, turned by up to LANE_TURN degrees."""
  from scipy import ndimage

  lanes = np.zeros_like(blocks, dtype=bool)
  labels, count = ndimage.label(blocks)
  # each part, as the slice of the image that holds it and its pixels there
  queue = [(box, labels[box] == n) for box, n in zip(ndimage.find_objects(labels), range(1, count + 1))]

  while queue:
    box, part = queue.pop()
    rows, cols = np.nonzero(part)
    if len(rows) < LEAST_BLOCK:
      continue
    points = np.column_stack([cols, rows]).astype(np.float64)
    centre = points.mean(axis=0)
    spread = points - centre
    # the way the block's edges mostly face, a quarter turn alike, as a block's streets meet square, and the way
    # across it, of which the block is cut across the longer
    smooth = ndimage.gaussian_filter(np.pad(part, 2).astype(np.float64), 1.5)
    gy, gx = ndimage.sobel(smooth, axis=0), ndimage.sobel(smooth, axis=1)
    turn = np.angle(np.sum(np.hypot(gx, gy) * np.exp(4j * np.arctan2(gy, gx)))) / 4
    facing = np.array([math.cos(turn), math.sin(turn)])
    best = None
    for axis in (facing, np.array([-facing[1], facing[0]])):
      along = spread @ axis
      if best is None or along.max() - along.min() > best[0]:
        best = (along.max() - along.min(), axis, along)
    length, axis, along = best
    if length <= longest:
      continue
    turn = math.radians(rng.uniform(-LANE_TURN, LANE_TURN))
    axis = np.array([axis[0] * math.cos(turn) - axis[1] * math.sin(turn),
                     axis[0] * math.sin(turn) + axis[1] * math.cos(turn)])
    at = (along.max() + along.min()) / 2 + rng.uniform(-LANE_JITTER, LANE_JITTER) * length
    on = np.abs(spread @ axis - at) <= lane / 2
    if not on.any() or on.all():
      continue
    lane_px = np.zeros_like(part)
    lane_px[rows[on], cols[on]] = True
    lanes[box] |= lane_px
    rest = part & ~lane_px
    sub, pieces = ndimage.label(rest)
    for inner, n in zip(ndimage.find_objects(sub), range(1, pieces + 1)):
      outer = tuple(slice(o.start + i.start, o.start + i.stop) for o, i in zip(box, inner))
      queue.append((outer, sub[inner] == n))
  return lanes


def streets(terrain: np.ndarray, city: np.ndarray, size: float, width: float, lane: float, block: float,
            seed: int) -> tuple:
  """The terrain map, an RGB array, with its roads redrawn `width` units wide, and lanes `lane` units wide cut through
  the blocks of `city`, a mask of its size, until none is longer than `block` units; and the count of lanes' pixels.
  `size` is the terrain's extent, which the map covers, its corner pixels' centres on its corners."""
  if terrain.ndim != 3 or terrain.shape[2] < 3:
    raise StreetsError("the terrain map must be RGB")
  if city is not None and city.shape != terrain.shape[:2]:
    raise StreetsError(f"the city mask is {city.shape[1]} by {city.shape[0]}, and must be the terrain map's "
                       f"{terrain.shape[1]} by {terrain.shape[0]}")
  if min(width, lane, block) <= 0:
    raise StreetsError("the widths and the block's length must be positive")
  unit = (terrain.shape[1] - 1) / size
  out = terrain.copy()
  road = terrain[..., 0] >= 128
  road = redraw(road, width * unit)
  lanes = np.zeros_like(road)
  if city is not None:
    blocks = city & ~road & (terrain[..., 1] < 128) & (terrain[..., 2] < 128)
    lanes = cut(blocks, block * unit, lane * unit, np.random.default_rng(seed))
  out[..., 0] = np.where(road | lanes, 255, 0)
  return out, int(lanes.sum())


def add_arguments(p):
  p.add_argument("terrain", help="the terrain map, as `terrainfu xcf` makes it")
  p.add_argument("output", help="the terrain map to write, with its roads redrawn and its city's lanes")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square")
  p.add_argument("--city", metavar="MASK", help="the city's mask, whose blocks are cut by lanes")
  p.add_argument("--width", type=float, default=12.0, help="every road's width, in units (default 12)")
  p.add_argument("--lane-width", type=float, default=6.0, help="a lane's width, in units (default 6)")
  p.add_argument("--block", type=float, default=150.0,
                 help="the longest a city's block may be before a lane cuts it, in units (default 150)")
  p.add_argument("--seed", type=int, default=1916, help="the random seed of the lanes (default 1916)")


def run(args) -> int:
  import sys
  from PIL import Image
  try:
    terrain = np.asarray(open_image(args.terrain, StreetsError, "terrain map").convert("RGB"))
    city = None
    if args.city:
      city = np.asarray(open_image(args.city, StreetsError, "city mask").convert("L")) >= 128
    before = int((terrain[..., 0] >= 128).sum())
    out, lanes = streets(terrain, city, args.size, args.width, args.lane_width, args.block, args.seed)
  except (OSError, StreetsError) as e:
    print(f"terrainfu streets: {e}", file=sys.stderr)
    return 1
  Image.fromarray(out, "RGB").save(args.output, optimize=True)
  after = int((out[..., 0] == 255).sum())
  print(f"terrainfu streets: roads redrawn {args.width:g} wide, from {before} pixels to {after}, {lanes} of them "
        f"lanes, written to {args.output}", file=sys.stderr)
  return 0
