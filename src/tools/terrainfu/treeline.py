"""Make the belt of trees that straddles a map's edge, and the mask of the trees that grow over the map and about it.

Beyond a map's edge lies its ring (`terrainfu ring`), painted at 8 units a texel against the map's 2, so that the two grounds, whatever is
done at the edge, meet at a seam that shows from the air, and a ground of one texture ends there. A belt of trees that stands across the seam
hides it from low down, where the trees are drawn, and tells a pilot who sees it ahead that he is leaving the map.

The belt is forest all the way round the edge, on both sides of it, wherever the texel carries nothing else: no road, river, railway or front.
Its width varies, so that it reads as a woodland edge and not as a line ruled round the map: inside the edge it runs 40 to 120 units, outside it
60 to 180, so that it is never less than 100 across and about 200 on the average, each changing slowly along the edge, with a shorter change on it, and its two borders stray from the straight by a few units each, on a
grain of tens. It is the forest of the ground's painter as much as of the trees: `terrainfu ground --treeline` lays the forest floor under it on
the map's ground and on the ring's, and the mask here is what the map's `misc_vegetation` plants its trees on, so that trees and floor agree.

The mask is an RGB PNG, `--size` + 2 `--margin` units across and `--pixels` wide, centred on the origin with its first row to the north as the
terrain map is: its green is the forest, 255 where it grows or 0. It is the map's own woods (the chart's terrain map, with the front's woods already
cleared) and the ring's woods that lie in the margin, and the belt. A `misc_vegetation` names it as its `mask`, over a `size` of the same width.

Usage: terrainfu treeline WORLD_TERRAIN.png OUT.png --world-size 64000 --size 16224 --terrain CHART_TERRAIN.png [--margin 800
       --front WORLD_FRONT.png --rails _rails.ent]
"""

import sys

SEED = 1916
MARGIN = 800.0
# the belt's width inside the map's edge and outside it, from its narrowest to its widest, in units
INNER = (40.0, 120.0)
OUTER = (60.0, 180.0)
# the wavelengths along the edge of the changes of its width, and the share of the change that the longer makes
WAVES = (3200.0, 700.0)
LONGER = 0.7
# each of its borders strays from the straight this many units either way, on a grain of this many
RAGGED = 22.0
GRAIN = 55.0
KEEP = 8.0  # units kept clear about a road, a river or a railway
FRONT = 0.2  # the front's mask, above which no tree grows
RAIL_LEAVES = 80.0  # a railway's end this close to the edge is a railway that leaves the map, and is carried straight on past it
RAIL_BEYOND = 500.0  # for this far


def periodic_noise(length: float, wave: float, positions, rng):
  """Smooth noise in 0 to 1 along a closed loop of `length` units, of wavelength `wave`: at `positions` along it."""
  import numpy as np
  n = max(4, int(round(length / wave)))
  knots = rng.uniform(0.0, 1.0, n)
  at = (np.asarray(positions) % length) / length * n
  i = np.floor(at).astype(np.int64)
  t = at - i
  t = t * t * (3.0 - 2.0 * t)
  return knots[i % n] * (1.0 - t) + knots[(i + 1) % n] * t


def widths(length: float, step: float, rng, span, waves=WAVES, longer: float = LONGER):
  """The belt's width at each of the points `step` apart along a loop of `length` units, from `span`'s least to its greatest: the changes of
  two wavelengths, the longer of the larger share."""
  import numpy as np
  at = np.arange(int(round(length / step))) * step
  slow, quick = (periodic_noise(length, wave, at, rng) for wave in waves)
  mix = longer * slow + (1.0 - longer) * quick
  # the sum of two smooth noises keeps to the middle of 0 to 1: spread it back out, so that the widths use the range that they are given
  mix = np.clip((mix - 0.5) * 2.4 + 0.5, 0.0, 1.0)
  return span[0] + (span[1] - span[0]) * mix


def extend(lines, half: float, leaves: float = RAIL_LEAVES, beyond: float = RAIL_BEYOND):
  """The railway's lines, each of which comes to the map's edge (the square of `half` either way) carried straight on beyond it: the ring paints
  its railway out of the edge, and no tree grows on it."""
  import numpy as np
  out = []
  for line in lines:
    pts = np.asarray(line, dtype=np.float64)
    for end, before in ((0, 1), (-1, -2)):
      a, b = pts[end], pts[before]
      if half - max(abs(a[0]), abs(a[1])) <= leaves:
        d = (a - b) / max(float(np.hypot(*(a - b))), 1e-9)
        far = a + d * beyond
        pts = np.vstack(([far], pts)) if end == 0 else np.vstack((pts, [far]))
    out.append(pts)
  return out


def belt(world_terrain, world_size: float, size: float, margin: float = MARGIN, pixels: int = 4096, front=None, rails=None,
         seed: int = SEED, inner=INNER, outer=OUTER):
  """The belt as a boolean array `pixels` square over `size` + 2 `margin` units, rows from the north.

  `world_terrain` is the world's terrain map as floats, roads, woods and rivers, over `world_size`, `front` its front mask or None, and `rails`
  the railway's lines, each a list of (x, y), or None. `belt.report` says what the last call made."""
  import numpy as np
  from scipy import ndimage
  from .ringheights import edge_frame

  extent = size + 2.0 * margin
  if margin <= max(outer) + 4.0 * RAGGED:
    raise ValueError(f"the margin of {margin:g} units does not hold a belt that is {max(outer):g} wide and strays {RAGGED:g}")
  h = size / 2.0
  texel = extent / pixels
  axis = -extent / 2.0 + (np.arange(pixels) + 0.5) * texel
  gx, gy = np.meshgrid(axis, axis[::-1], indexing="xy")
  distance, u, inside = edge_frame(gx, gy, h)
  signed = np.where(inside, -distance, distance).astype(np.float32)
  del distance, inside

  def over(image):
    """The world's image at each of these pixels, bilinear, by the texel-centred convention of the other tools."""
    scale = image.shape[0] / world_size
    return ndimage.map_coordinates(image, [(world_size / 2.0 - gy) * scale - 0.5, (gx + world_size / 2.0) * scale - 0.5], order=1,
                                   mode="nearest").astype(np.float32)

  roads, rivers = over(world_terrain[..., 0]), over(world_terrain[..., 2])
  front_at = over(front) if front is not None else None
  del gx, gy

  rng = np.random.default_rng(seed)
  perimeter, step = 8.0 * h, texel
  wi = widths(perimeter, step, rng, inner)
  wo = widths(perimeter, step, rng, outer)
  place = np.minimum((u / step).astype(np.int64), len(wi) - 1)
  del u

  def stray():
    grain = ndimage.gaussian_filter(rng.standard_normal((pixels, pixels)).astype(np.float32), GRAIN / texel)
    return grain * np.float32(RAGGED / max(float(grain.std()), 1e-9))

  # each border strays by a grain of its own
  mask = (signed + stray() < wo[place]) & (signed + stray() > -wi[place])
  del place, signed

  keep = max(1, int(round(KEEP / texel)))
  clear = ndimage.binary_dilation((roads > 0.15) | (rivers > 0.15), structure=np.ones((3, 3), bool), iterations=keep)
  if front_at is not None:
    clear |= front_at > FRONT
  if rails:
    from .rails import raster
    clear |= raster(extend(rails, h), extent, pixels, (2.0 * KEEP + 4.0) / texel) > 0.0
  mask &= ~clear
  belt.report = {"hectares": float(mask.sum()) * texel * texel / 1e4, "inner": inner, "outer": outer,
                 "widths": (float(wi.min()), float(wi.max()), float(wo.min()), float(wo.max())), "perimeter": perimeter}
  return mask


def trees(belt_mask, world_terrain, world_size: float, size: float, margin: float, chart=None, front=None):
  """The forest that a map's trees grow on, as a uint8 array like `belt_mask`, 255 where it is and 0 where it is not, soft at the edges of woods: the belt; the map's own
  woods, from `chart`, the green of the chart's terrain map over `size` units, which has the front's woods cleared; and the ring's woods, the
  world terrain's green, in the margin beyond the edge, where the front is not (`front`, the world's front mask or None). Without a `chart` the
  map's woods are the world terrain's, as the ring's are."""
  import numpy as np
  from scipy import ndimage

  pixels = belt_mask.shape[0]
  extent = size + 2.0 * margin
  texel = extent / pixels
  axis = -extent / 2.0 + (np.arange(pixels) + 0.5) * texel
  gx, gy = np.meshgrid(axis, axis[::-1], indexing="xy")

  def over(image, side):
    scale = image.shape[0] / side
    return ndimage.map_coordinates(image, [(side / 2.0 - gy) * scale - 0.5, (gx + side / 2.0) * scale - 0.5], order=1,
                                   mode="nearest").astype(np.float32)

  h = size / 2.0
  inside = (np.abs(gx) < h) & (np.abs(gy) < h)
  wood = over(world_terrain[..., 1], world_size)
  if front is not None:
    wood = np.where(over(front, world_size) > FRONT, 0.0, wood)
  if chart is not None:
    wood = np.where(inside, over(chart, size), wood)
  # the woods keep their soft edges: a client that plants on the mask where it reads half, as it does on the terrain map, and a ground painter that
  # takes the larger of this and the terrain map's green, find the map's woods just where they were
  return np.rint(np.where(belt_mask, 1.0, np.clip(wood, 0.0, 1.0)) * 255.0).astype(np.uint8)


def add_arguments(p):
  p.add_argument("world_terrain", help="the world's terrain map, which `terrainfu ring-world` writes: roads, woods and rivers over --world-size")
  p.add_argument("output", help="the PNG to write: the forest, in its green, over --size + 2 --margin")
  p.add_argument("--world-size", type=float, required=True, help="the world's extent, in units, the terrain map's")
  p.add_argument("--size", type=float, required=True, help="the map's extent, in units, which the belt straddles the edge of")
  p.add_argument("--terrain", help="the map's chart terrain map, `charts/<map>/terrain.png`, whose green, the woods with the front's cleared, "
                                   "is the map's own forest (default: the world terrain's)")
  p.add_argument("--margin", type=float, default=MARGIN,
                 help=f"the units that the mask reaches beyond the map's edge: more than the belt reaches (default {MARGIN:g})")
  p.add_argument("--pixels", type=int, default=4096, help="the mask's width in pixels (default 4096)")
  p.add_argument("--front", help="the world's front mask, a grayscale PNG: no tree grows on it")
  p.add_argument("--rails", metavar="ENT", help="the map's railway, `scenarios/<map>/_rails.ent`: no tree grows on it, nor on its carrying on past the edge")
  p.add_argument("--seed", type=int, default=SEED, help=f"the random seed of the widths and the borders (default {SEED})")


def load(path: str):
  """A mask as floats from 0 to 1, rows from the north: the green of its PNG."""
  import numpy as np
  from PIL import Image
  Image.MAX_IMAGE_PIXELS = None
  with Image.open(path) as image:
    return np.asarray(image.convert("RGB"), dtype=np.float32)[..., 1] / 255.0


def resample(mask, extent: float, size: float, pixels: int):
  """`mask`, over `extent` units about the origin, laid on a grid of `pixels` square over `size` units about it: bilinear, and 0 beyond the mask."""
  import numpy as np
  from scipy import ndimage
  side = mask.shape[0]
  centres = -size / 2.0 + (np.arange(pixels) + 0.5) * size / pixels
  at = (centres + extent / 2.0) / extent * side - 0.5
  within = np.nonzero((at >= -0.5) & (at <= side - 0.5))[0]
  out = np.zeros((pixels, pixels), np.float32)
  if len(within):
    rows, cols = np.meshgrid(at[within], at[within], indexing="ij")
    out[np.ix_(within, within)] = ndimage.map_coordinates(mask, [rows, cols], order=1, mode="nearest")
  return out


def run(args) -> int:
  try:
    import numpy as np
    from PIL import Image
    from scipy import ndimage  # noqa: F401
  except ImportError as e:
    print(f"terrainfu treeline: needs numpy, scipy and Pillow: {e}", file=sys.stderr)
    return 1
  Image.MAX_IMAGE_PIXELS = None
  if args.size <= 0 or args.world_size < args.size + 2.0 * args.margin or args.pixels < 64 or args.margin < 0:
    print("terrainfu treeline: the world must hold the map and its margin, and the pixels must be positive", file=sys.stderr)
    return 1
  try:
    with Image.open(args.world_terrain) as image:
      terrain = np.asarray(image.convert("RGB"), dtype=np.float32) / 255.0
    front = None
    if args.front:
      with Image.open(args.front) as image:
        front = np.asarray(image.convert("L"), dtype=np.float32) / 255.0
    chart = load(args.terrain) if args.terrain else None
    lines = None
    if args.rails:
      from .rails import read
      lines = read(args.rails, args.size, ValueError)
    mask = belt(terrain, args.world_size, args.size, args.margin, args.pixels, front, lines, args.seed)
    grown = trees(mask, terrain, args.world_size, args.size, args.margin, chart, front)
  except (OSError, ValueError) as e:
    print(f"terrainfu treeline: {e}", file=sys.stderr)
    return 1
  rgb = np.zeros(grown.shape + (3,), np.uint8)
  rgb[..., 1] = grown
  Image.fromarray(rgb).save(args.output, optimize=True)
  r = belt.report
  texel = (args.size + 2.0 * args.margin) / args.pixels
  print(f"terrainfu treeline: wrote {args.output}: {args.pixels} square over {args.size + 2.0 * args.margin:g} units, the belt {r['hectares']:.0f} "
        f"hectares, {r['widths'][0]:.0f} to {r['widths'][1]:.0f} wide inside the edge and {r['widths'][2]:.0f} to {r['widths'][3]:.0f} outside it, "
        f"and {float((grown > 0).sum()) * texel * texel / 1e4:.0f} hectares of forest in all", file=sys.stderr)
  return 0
