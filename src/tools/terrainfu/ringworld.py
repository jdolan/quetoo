"""Make the inputs that `terrainfu ground` paints a map's ring from: a heightmap and a terrain map of the whole world square.

The ring's ground is the same painter's, over the world, `--ring-size` across, so it wants the world's inputs. The heightmap is the
map's own inside its extent and the ring's (`terrainfu ring-heights`) outside it, at the ring's `--pixels`. The terrain map is the map's
terrain map laid in the middle of an empty world: the painter fills what is empty with the preset's fields. A ring has woods too,
which an invented map has nowhere to fetch them from, so they are drawn here as value noise, lumps from some hundreds of units to
a few thousand across that make up `--woods` of the land, easing in from nothing over `--ease` units from the map's edge. A river or a road that leaves
the map goes on over the ring (`ringlines`): the rivers' beds are cut into its heights and painted blue, to die into the land some 5 km
out, and the roads painted red, for 6 km, fading.

The painter is run on them, a season at a time, as `terrainfu ground WORLD-HEIGHTMAP OUT.jpg --size RING-SIZE RING-SIZE --z-range
RING-MIN RING-MAX --terrain WORLD-TERRAIN --preset P --season S --pixels PIXELS`, without the front's mask, whose craters it would paint at
a metre a pixel over the whole world. Needs numpy, scipy and Pillow.
"""

import sys

from .brushes import TerrainError
from .ringheights import SEED, coarse_land
from .ringlines import DEPTH, LEVEL, RIVER_LENGTH, add_river_arguments, describe, exits, lay_courses, profile_of_heightmap, river_rules, river_shape, world_courses  # noqa: F401

WAVELENGTHS = (4000.0, 1600.0, 700.0, 300.0)
WOODS = 0.12
EASE = 800.0


def woods_mask(half: float, pixels: int, size: float, share: float, ease: float, seed: int = SEED):
  """How much wood there is at each pixel of the world, from 0 to 1, rows from the north: noise, `share` of it wood, none inside the
  map's extent and none at its edge, and all of it that the noise gives from `ease` units beyond."""
  import numpy as np
  field = coarse_land(half, pixels, seed, WAVELENGTHS, 0.6)
  cut = np.quantile(field, 1.0 - share)
  mask = np.clip((field - cut) / 0.35 + 0.5, 0.0, 1.0)
  axis = -half + (np.arange(pixels) + 0.5) * (2.0 * half / pixels)
  gx, gy = np.meshgrid(axis, axis[::-1])
  beyond = np.hypot(np.maximum(np.abs(gx) - size / 2, 0.0), np.maximum(np.abs(gy) - size / 2, 0.0))
  return mask * np.clip(beyond / ease, 0.0, 1.0)


def mapped_woods(path, heights, thin, size: float, half: float, ease: float):
  """How much wood there is at each pixel of the world, from 0 to 1, rows from the north, from a mask over the whole world square (`terrainfu landcover`'s,
  its corner pixels' centres on the square's corners), thinned by height as the map's own are: `thin`, if given, is (low, high) in units, over which the
  woods go from all there is to none, by the `heights` (the world's, in units); none inside the map's extent, and eased in over `ease` units from its edge
  (not at all if 0)."""
  import numpy as np
  from PIL import Image
  from scipy import ndimage
  from toolcommon import smoothstep
  Image.MAX_IMAGE_PIXELS = None
  pixels = heights.shape[0]
  with Image.open(path) as image:
    mask = np.asarray(image.convert("L"), dtype=np.float32) / 255.0
  if mask.shape != (pixels, pixels):
    at = np.linspace(0.0, mask.shape[0] - 1.0, pixels)
    mask = ndimage.map_coordinates(mask, np.meshgrid(at, at, indexing="ij"), order=1).astype(np.float32)
  if thin:
    mask *= 1.0 - smoothstep(thin[0], thin[1], heights)
  if ease > 0.0:
    axis = -half + (np.arange(pixels) + 0.5) * (2.0 * half / pixels)
    gx, gy = np.meshgrid(axis, axis[::-1])
    beyond = np.hypot(np.maximum(np.abs(gx) - size / 2, 0.0), np.maximum(np.abs(gy) - size / 2, 0.0))
    mask *= np.clip(beyond / ease, 0.0, 1.0)
  return mask


SWAY = 250.0
SWAY_WAVELENGTH = 2500.0
FRONT_RIVER = 2500.0  # a front that leaves this close to a river's course, goes on along it
FRONT_HUG = 1500.0    # the front's offset from that river's axis dies away over this many units out


def carry_front(front, size: float, half: float, pixels: int, seed: int = SEED, sway: float = SWAY, rivers=()):
  """The front's mask over the whole world, `pixels` square: the map's own in the middle, and where the front leaves its square, the
  same band carried straight on outward along the heading that it leaves by, to the world's end, with a slow sway so that it is not
  ruled, and the shape across it that it has at the border.

  A front that leaves within FRONT_RIVER units of one of the `rivers` that runs along a valley (a `PathCourse`) goes on along it, as the Piave
  was the front from the Montello to the sea: its own offset from the river's axis where it leaves dies away over FRONT_HUG, and it follows the river."""
  import numpy as np
  from PIL import Image
  texel = 2.0 * half / pixels
  inner = int(round(size / texel))
  at = (pixels - inner) // 2
  small = np.asarray(Image.fromarray(np.asarray(front, dtype=np.float32)).resize((inner, inner), Image.BILINEAR), dtype=np.float32)
  world = np.zeros((pixels, pixels), dtype=np.float32)
  axis = -half + (np.arange(pixels) + 0.5) * texel
  gx, gy = np.meshgrid(axis, axis[::-1])
  outside = (np.abs(gx) > size / 2) | (np.abs(gy) > size / 2)
  rng = np.random.default_rng(seed + 1)
  from scipy import ndimage
  for found in exits(small, texel):
    ex, ey = found["point"]
    ox, oy = found["out"]
    ax, ay = found["along"]
    river = next((r for r in rivers if hasattr(r, "path") and abs(r.out[0] * ox + r.out[1] * oy - 1.0) < 1e-6
                  and float(np.hypot(r.point[0] - ex, r.point[1] - ey)) < FRONT_RIVER), None)
    if river is not None:
      _, side = river.coords(ex, ey)
      offsets, values = found["profile"]
      order = np.argsort(offsets)
      for r0, r1, c0, c1 in river.windows(half, pixels, river.length, margin=3.0 * float(np.ptp(offsets)) + 400.0):
        out, across = river.coords(gx[r0:r1, c0:c1], gy[r0:r1, c0:c1])
        across = across - float(side) * np.exp(-np.clip(out, 0.0, None) / FRONT_HUG)
        band = np.interp(across, offsets[order], values[order], left=0.0, right=0.0).astype(np.float32)
        world[r0:r1, c0:c1] = np.maximum(world[r0:r1, c0:c1], np.where((out > 0) & outside[r0:r1, c0:c1], band, 0.0).astype(np.float32))
      continue
    # how far out from the border, and how far along it from where the front leaves; the band keeps the shape that it has at the
    # border and leans along it at the slope of its heading, with a slow sway, none where it leaves
    out = (gx - ex) * ox + (gy - ey) * oy
    along = (gx - ex) * ax + (gy - ey) * ay
    lattice = rng.uniform(-1.0, 1.0, int(2.0 * half / SWAY_WAVELENGTH) + 6)
    drift = ndimage.map_coordinates(lattice, [np.clip(out, 0.0, None) / SWAY_WAVELENGTH + 1.0], order=3, mode="nearest")
    ease = np.clip(out / DEPTH, 0.0, 1.0)
    across = along - found["slope"] * out - sway * drift * ease * ease * (3.0 - 2.0 * ease)
    offsets, values = found["profile"]
    order = np.argsort(offsets)
    band = np.interp(across, offsets[order], values[order], left=0.0, right=0.0).astype(np.float32)
    world = np.maximum(world, np.where((out > 0) & outside, band, 0.0).astype(np.float32))
  world[at:at + inner, at:at + inner] = small
  return world


def add_arguments(p):
  p.add_argument("heightmap_out", help="the world's heightmap to write, a 16 bit PNG over the ring's z range")
  p.add_argument("terrain_out", help="the world's terrain map to write")
  p.add_argument("--heightmap", required=True, help="the map's heightmap")
  p.add_argument("--terrain", required=True, help="the map's terrain map")
  p.add_argument("--ring", required=True, help="the ring's heights, from `terrainfu ring-heights`")
  p.add_argument("--size", type=float, required=True, help="the map's extent, in units")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"), help="the heights of the map's heightmap")
  p.add_argument("--ring-size", type=float, default=64000.0, help="the world's extent (default 64000)")
  p.add_argument("--ring-z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"), help="the heights of the ring's PNG")
  p.add_argument("--front", help="the map's front mask, as `terrainfu front` draws it")
  p.add_argument("--front-out", help="where to write the world's front mask: the map's, carried out along its heading where it leaves the map")
  p.add_argument("--woods", type=float, default=WOODS, help=f"the share of the ring that is woods (default {WOODS})")
  p.add_argument("--woods-map", help="the woods over the whole world square, a mask cut as `terrainfu landcover` cuts one, in place of the noise (--woods)")
  p.add_argument("--woods-thin", type=float, nargs=2, metavar=("LOW", "HIGH"),
                 help="with --woods-map, the woods thin out from LOW units of height and are gone by HIGH, as the map's own do")
  p.add_argument("--ease", type=float, default=EASE, help=f"the distance over which the woods ease in from the map's edge (default {EASE:g})")
  p.add_argument("--seed", type=int, default=SEED, help=f"the random seed (default {SEED})")
  add_river_arguments(p)


def run(args) -> int:
  try:
    import numpy as np
    from PIL import Image
  except ImportError as e:
    print(f"terrainfu ring-world: needs numpy, scipy and Pillow: {e}", file=sys.stderr)
    return 1
  Image.MAX_IMAGE_PIXELS = None
  try:
    with Image.open(args.ring) as image:
      ring = np.asarray(image, dtype=np.float64) / 65535.0
    with Image.open(args.heightmap) as image:
      own = np.asarray(image, dtype=np.float32) / (65535.0 if image.mode.startswith("I;16") or image.mode == "I" else 255.0)
    with Image.open(args.terrain) as image:
      terrain = image.convert("RGB")
      terrain.load()
  except OSError as e:
    print(f"terrainfu ring-world: {e}", file=sys.stderr)
    return 1
  pixels = ring.shape[0]
  if ring.shape != (pixels, pixels) or args.ring_size <= args.size:
    print("terrainfu ring-world: the ring's PNG is square, and the world is larger than the map", file=sys.stderr)
    return 1
  half = args.ring_size / 2.0
  texel = args.ring_size / pixels
  inner = int(round(args.size / texel))
  at = (pixels - inner) // 2
  lo, hi = args.z_range
  rlo, rhi = args.ring_z_range
  heights = ring.copy()
  z = lo + (hi - lo) * np.asarray(Image.fromarray(own).resize((inner, inner), Image.BILINEAR), dtype=np.float64)
  heights[at:at + inner, at:at + inner] = (z - rlo) / (rhi - rlo)

  world = np.zeros((pixels, pixels, 3), np.uint8)
  if args.woods_map:
    woods = mapped_woods(args.woods_map, rlo + (rhi - rlo) * ring, args.woods_thin, args.size, half, args.ease)
  else:
    woods = woods_mask(half, pixels, args.size, args.woods, args.ease, args.seed)
  world[..., 1] = np.round(woods * 255).astype(np.uint8)
  del woods
  # a river or a road that leaves the map goes on over the ring: the rivers' beds are cut into its heights, and both are painted
  edge = profile_of_heightmap(own, args.size, args.z_range)
  try:
    rivers, roads = world_courses(np.asarray(terrain), args.size, bed=lambda river: river_shape(river, edge), **river_rules(args, args.ring_size, args.size))
  except TerrainError as e:
    print(f"terrainfu ring-world: {e}", file=sys.stderr)
    return 1
  for river in rivers:
    print(f"terrainfu ring-world: {describe(river)}", file=sys.stderr)
  lay_courses(world, heights, rivers, roads, half, rhi - rlo)
  world[at:at + inner, at:at + inner] = np.asarray(terrain.resize((inner, inner), Image.BILINEAR))
  Image.fromarray(np.round(np.clip(heights, 0.0, 1.0) * 65535.0).astype(np.uint16)).save(args.heightmap_out)
  Image.fromarray(world).save(args.terrain_out)
  if args.front and args.front_out:
    from toolcommon import load_gray
    front = load_gray(args.front, ValueError)
    Image.fromarray(np.round(np.clip(carry_front(front, args.size, half, pixels, args.seed, rivers=rivers), 0.0, 1.0) * 255).astype(np.uint8)).save(args.front_out)
  print(f"terrainfu ring-world: wrote {args.heightmap_out} and {args.terrain_out}: {pixels} square, {texel:.2f} units a texel, the map {inner} "
        f"square at {at}; woods {100 * float((world[..., 1] > 127).mean()):.1f}% of the world", file=sys.stderr)
  return 0
