"""Make the mask of a map's woods over its edge: whole parcels of land that the edge cuts across, grown over with trees.

Beyond a map's edge lies its ring (`terrainfu ring`), painted at 8 units a texel against the map's 2, so that the two grounds, whatever is
done at the edge, meet at a seam that shows from the air, and a ground of one texture ends there. Woods that stand across it hide the seam
from low down, where their trees are drawn, and tell a pilot who sees one ahead that he is leaving the map. They are the fields' own
parcels (`terrainfu ground`'s `Parcels`, cut from the same seed, spacing and size, so that a map's ground and its ring's cut them alike),
taken whole, up to their hedges, and so a few hundred units across, and none follows the edge, as a belt along it would, and no strip
joins them: where there is no wood, the fields go on.

A parcel is a wood if the edge cuts it across, with a fair share of it each side and a fair length of the edge through it; if it stands
well clear of rivers and of the front, where the edge is hard to see anyway, and is not already mostly wood; and if the noise along the
edge's perimeter opens its stretch of the edge to woods, which makes them run in unevenly spaced stretches, and a throw of its own
favours it, for the `--hectares` that the woods may cover in all, and no other wood is beside it: they cost what the map's own woods do, a tree for a tree. They keep off the roads and
rivers of the map and of the ring (the red and the blue of the world's terrain map) and off the woods that the map already has, where
the terrain map's own green plants trees.

The mask is an RGB PNG, `--size` + 2 `--margin` units across and `--pixels` wide, centred on the origin with its first row to the north
as the terrain map is: its green is the woods, and is 255 where they are or 0, for a `misc_vegetation` that names it as its `mask`, over
`size` of the same width. A parcel that reaches the mask's own edge is left bare, so that no wood is cut across by the mask. `terrainfu
ground --treeline` paints the forest floor under it.

Usage: terrainfu treeline WORLD_TERRAIN.png OUT.png --world-size 64000 --size 16224 --preset picardy [--margin 800 --hectares 600
       --front WORLD_FRONT.png]
"""

import sys

SEED = 1916
MARGIN = 800.0
HECTARES = 520.0  # the most that the woods may cover, in hectares, whole parcels at a time
KEEP = 8.0  # units kept clear about a road or a river
INSET = 6.0  # units kept clear inside a parcel's edge, for its hedge
RAGGED = 1.5  # the wood's border strays this many units either way from its inset, with a grain of 20
SHARE = 0.2  # of a parcel, at least this share must lie inside the map, and this share outside it
THROUGH = 0.45  # the edge must run through a parcel for at least this many times the root of its area
RIVER_KEEP = 200.0  # units that a wood keeps from a river, where the edge is hard to see, and a flood sheet lies
FRONT_KEEP = 300.0  # and from the front
ALREADY = 0.35  # a parcel with more than this share of it already wood is left as it is
ZONE_WAVE = 5000.0  # the wavelength along the edge of the noise that opens stretches of it to woods
ZONE_MIN = 0.5  # and the noise is over this where it does: the rest of the edge is bare, for stretches of a thousand units and more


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


def parcels_over(size: float, extent: float, pixels: int, spacing: float, seed: int, band: int = 256):
  """The fields' parcels at each pixel of a grid `pixels` square over `extent` units about the origin, rows from the north: their
  numbers, as int32, each pixel's distance to its parcel's edge, in units, and how many numbers there are. Parcels of `spacing`, from
  `seed`, over a map `size` across, as `terrainfu ground` cuts them."""
  import numpy as np
  from .ground import Parcels

  farm = Parcels(np.random.default_rng(seed), (size, size), spacing)
  texel = extent / pixels
  axis = (-extent / 2.0 + (np.arange(pixels) + 0.5) * texel).astype(np.float32)
  numbers = np.empty((pixels, pixels), np.int32)
  edges = np.empty((pixels, pixels), np.float32)
  for r in range(0, pixels, band):
    gx, gy = np.meshgrid(axis, axis[::-1][r:r + band], indexing="xy")
    (cx, cy, _, _), _, edge = farm.nearest(gx, gy)
    numbers[r:r + band] = cy.astype(np.int64) * farm.span[0] + cx
    edges[r:r + band] = edge
  return numbers, edges, farm.span[0] * farm.span[1]


def choose(area, ok, where, hectares: float, rng, perimeter: float, beside=None):
  """Which parcels are woods, of those that `ok` allows and that lie in the stretches that the noise along the perimeter opens (each
  parcel `where` along it): those that a throw of their own favours, taken while they fit in `hectares` (`area` in hectares), and none
  beside one that is taken (`beside[a, b]` says that two parcels touch), so that each wood stands alone, in fields. A boolean array,
  one entry a parcel."""
  import numpy as np
  zone = periodic_noise(perimeter, ZONE_WAVE, where, rng)
  throw = rng.uniform(0.0, 1.0, len(area))
  score = np.where(ok & (zone >= ZONE_MIN), throw, -np.inf)
  taken = np.zeros(len(area), bool)
  used = 0.0
  for n in np.argsort(-score, kind="stable"):
    if not np.isfinite(score[n]):
      break
    if used + area[n] > hectares or (beside is not None and (beside[n] & taken).any()):
      continue
    taken[n] = True
    used += area[n]
  return taken


def woods(world_terrain, world_size: float, size: float, spacing: float, ground_seed: int, margin: float = MARGIN, pixels: int = 4096,
          front=None, seed: int = SEED, hectares: float = HECTARES):
  """The woods as a boolean array `pixels` square over `size` + 2 `margin` units, rows from the north.

  `world_terrain` is the world's terrain map as floats, roads, woods and rivers, over `world_size`, and `front` its front mask or None.
  The parcels are those that `terrainfu ground` cuts of `spacing` from `ground_seed` over a map `size` across. `woods.report` says
  what the last call chose."""
  import numpy as np
  from scipy import ndimage
  from .ringheights import edge_frame

  extent = size + 2.0 * margin
  h = size / 2.0
  texel = extent / pixels
  hectare = texel * texel / 1e4
  axis = -extent / 2.0 + (np.arange(pixels) + 0.5) * texel
  numbers, edges, count = parcels_over(size, extent, pixels, spacing, ground_seed)

  gx, gy = np.meshgrid(axis, axis[::-1], indexing="xy")
  distance, u, inside = edge_frame(gx, gy, h)
  signed = np.where(inside, -distance, distance).astype(np.float32)
  del distance

  def over(image):
    """The world's image at each of these pixels, bilinear, by the texel-centred convention of the other tools."""
    side = image.shape[0]
    scale = side / world_size
    return ndimage.map_coordinates(image, [(world_size / 2.0 - gy) * scale - 0.5, (gx + world_size / 2.0) * scale - 0.5], order=1,
                                   mode="nearest").astype(np.float32)

  roads, green, rivers = (over(world_terrain[..., c]) for c in range(3))
  front_at = over(front) if front is not None else np.zeros_like(roads)
  del gx, gy

  ids = numbers.ravel()

  def total(weights=None):
    return np.bincount(ids, weights=None if weights is None else weights.ravel().astype(np.float64), minlength=count)

  area = total()
  inside_area = total(inside)
  on_edge = np.abs(signed) < texel / 2.0
  length = total(on_edge) * texel
  angle = u / (8.0 * h) * 2.0 * np.pi
  cs, sn = total(np.where(on_edge, np.cos(angle), 0.0)), total(np.where(on_edge, np.sin(angle), 0.0))
  where = np.mod(np.arctan2(sn, cs), 2.0 * np.pi) / (2.0 * np.pi) * 8.0 * h
  wood = total(green > 0.5)

  # a parcel that the mask's own border cuts is left alone
  rim = np.zeros(count, bool)
  for strip in (numbers[0], numbers[-1], numbers[:, 0], numbers[:, -1]):
    rim[np.unique(strip)] = True

  def near(mask, reach):
    """The parcels with any of `mask` within `reach` units."""
    if not mask.any():
      return np.zeros(count, bool)
    d = ndimage.distance_transform_edt(~mask, sampling=texel)
    return total(d < reach) > 0

  wet = near(rivers > 0.15, RIVER_KEEP)
  war = near(front_at > 0.2, FRONT_KEEP)
  with np.errstate(invalid="ignore", divide="ignore"):
    share = inside_area / area
    ok = (area > 0) & ~rim & ~wet & ~war & (share >= SHARE) & (share <= 1.0 - SHARE) \
        & (length >= THROUGH * np.sqrt(area * texel * texel)) & (wood <= ALREADY * area)
  # the parcels that touch: a pixel and the one to its right or below it, of two parcels
  beside = np.zeros((count, count), bool)
  for a, b in ((numbers[:, :-1], numbers[:, 1:]), (numbers[:-1], numbers[1:])):
    differ = a != b
    beside[a[differ], b[differ]] = True
  beside |= beside.T
  rng = np.random.default_rng(seed)
  taken = choose(area * hectare, ok, where, hectares, rng, 8.0 * h, beside)

  grain = ndimage.gaussian_filter(rng.standard_normal((pixels, pixels)).astype(np.float32), 20.0 / texel)
  grain *= RAGGED / max(float(grain.std()), 1e-9)
  keep = max(1, int(round(KEEP / texel)))
  clear = ndimage.binary_dilation((roads > 0.15) | (rivers > 0.15), structure=np.ones((3, 3), bool), iterations=keep)
  clear |= front_at > 0.2
  mask = taken[numbers] & (edges > INSET + grain) & ~clear & (green <= 0.5)
  woods.report = {"parcels": int(taken.sum()), "hectares": float(mask.sum()) * hectare, "edge": float(length[taken].sum()),
                  "perimeter": 8.0 * h, "eligible": int(ok.sum()), "where": where[taken], "length": length[taken]}
  return mask


def add_arguments(p):
  p.add_argument("world_terrain", help="the world's terrain map, which `terrainfu ring-world` writes: roads, woods and rivers over --world-size")
  p.add_argument("output", help="the PNG to write: the woods, in its green, over --size + 2 --margin")
  p.add_argument("--world-size", type=float, required=True, help="the world's extent, in units, the terrain map's")
  p.add_argument("--size", type=float, required=True, help="the map's extent, in units, which the woods straddle the edge of")
  p.add_argument("--preset", default="picardy", help="the ground's preset, which says how far apart the parcels lie (default picardy)")
  p.add_argument("--ground-seed", type=int, help="the ground's seed, which cuts the parcels (default the preset's)")
  p.add_argument("--margin", type=float, default=MARGIN,
                 help=f"the units that the mask reaches beyond the map's edge: more than a parcel reaches (default {MARGIN:g})")
  p.add_argument("--pixels", type=int, default=4096, help="the mask's width in pixels (default 4096)")
  p.add_argument("--hectares", type=float, default=HECTARES, help=f"the most that the woods may cover, whole parcels at a time (default {HECTARES:g})")
  p.add_argument("--front", help="the world's front mask, a grayscale PNG: the woods keep off it")
  p.add_argument("--seed", type=int, default=SEED, help=f"the random seed of the choice (default {SEED})")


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
    from .ground import PRESETS
  except ImportError as e:
    print(f"terrainfu treeline: needs numpy, scipy and Pillow: {e}", file=sys.stderr)
    return 1
  Image.MAX_IMAGE_PIXELS = None
  if args.size <= 0 or args.world_size < args.size + 2.0 * args.margin or args.hectares < 0 or args.pixels < 64 or args.margin < 0:
    print("terrainfu treeline: the world must hold the map and its margin, and the hectares and the pixels must be positive", file=sys.stderr)
    return 1
  if args.preset not in PRESETS:
    print(f"terrainfu treeline: no preset {args.preset!r}: {', '.join(sorted(PRESETS))}", file=sys.stderr)
    return 1
  preset = PRESETS[args.preset]
  try:
    with Image.open(args.world_terrain) as image:
      terrain = np.asarray(image.convert("RGB"), dtype=np.float32) / 255.0
    front = None
    if args.front:
      with Image.open(args.front) as image:
        front = np.asarray(image.convert("L"), dtype=np.float32) / 255.0
  except OSError as e:
    print(f"terrainfu treeline: {e}", file=sys.stderr)
    return 1
  ground_seed = preset["seed"] if args.ground_seed is None else args.ground_seed
  mask = woods(terrain, args.world_size, args.size, preset["parcel"], ground_seed, args.margin, args.pixels, front, args.seed, args.hectares)
  rgb = np.zeros(mask.shape + (3,), np.uint8)
  rgb[..., 1] = np.where(mask, 255, 0)
  Image.fromarray(rgb).save(args.output, optimize=True)
  r = woods.report
  print(f"terrainfu treeline: wrote {args.output}: {args.pixels} square over {args.size + 2.0 * args.margin:g} units, {r['parcels']} woods of "
        f"{r['eligible']} parcels that would do, {r['hectares']:.0f} hectares, over {100 * r['edge'] / r['perimeter']:.0f}% of the edge", file=sys.stderr)
  return 0
