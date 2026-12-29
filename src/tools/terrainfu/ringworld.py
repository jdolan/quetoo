"""Make the inputs that `terrainfu ground` paints a map's ring from: a heightmap and a terrain map of the whole world square.

The ring's ground is the same painter's, over the world, `--ring-size` across, so it wants the world's inputs. The heightmap is the
map's own inside its extent and the ring's (`terrainfu ring-heights`) outside it, at the ring's `--pixels`. The terrain map is the map's
terrain map laid in the middle of an empty world: the painter fills what is empty with the preset's fields. A ring has woods too,
which an invented map has nowhere to fetch them from, so they are drawn here as value noise, lumps from some hundreds of units to
a few thousand across that make up `--woods` of the land, easing in from nothing over `--ease` units from the map's edge. The roads
and rivers of the map stop at its edge: nothing is drawn beyond it.

The painter is run on them, a season at a time, as `terrainfu ground WORLD-HEIGHTMAP OUT.jpg --size RING-SIZE RING-SIZE --z-range
RING-MIN RING-MAX --terrain WORLD-TERRAIN --preset P --season S --pixels PIXELS`, without the front's mask, whose craters it would paint at
a metre a pixel over the whole world. Needs numpy, scipy and Pillow.
"""

import sys

from .ringheights import SEED, coarse_land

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


SWAY = 250.0
SWAY_WAVELENGTH = 2500.0
DEPTH = 1500.0
LEVEL = 0.3


def exits(front, texel: float, depth: float = DEPTH, level: float = LEVEL) -> list:
  """Where the front leaves the map's square, as the mask shows it: for each run along a border where the mask is over `level`, a dict
  of the `point` it leaves by, in units from the square's middle (x east, y north), the unit `heading` that it leaves along, the
  `cos` of the angle between that and the way straight out, and its `profile` across the border, as (offsets along the border from
  the point, the mask there)."""
  import numpy as np
  n = front.shape[0]
  half = n * texel / 2.0
  centre = (np.arange(n) + 0.5) * texel - half
  rows = max(2, int(depth / texel))
  # each border: the mask along it, the mask in lines inward from it, the way out, the unit along it, the coordinate along it
  # (x for the north and south, y for the east and west, which run down the image), and the point where a coordinate leaves
  sides = (
    (front[0], front[:rows], (0.0, 1.0), (1.0, 0.0), centre, lambda s: (s, half)),
    (front[-1], front[::-1][:rows], (0.0, -1.0), (1.0, 0.0), centre, lambda s: (s, -half)),
    (front[:, -1], front[:, ::-1][:, :rows].T, (1.0, 0.0), (0.0, 1.0), -centre, lambda s: (half, s)),
    (front[:, 0], front[:, :rows].T, (-1.0, 0.0), (0.0, 1.0), -centre, lambda s: (-half, s)),
  )
  found = []
  for line, strip, out, along, coords, leaves in sides:
    on = line > level
    if not on.any():
      continue
    changes = np.flatnonzero(np.diff(np.concatenate(([False], on, [False])).astype(np.int8)))
    for a, b in zip(changes[0::2], changes[1::2]):
      w = line[a:b].astype(np.float64)
      s0 = float((coords[a:b] * w).sum() / w.sum())
      # the heading: the line that the front's middle takes in the strip behind the border, as it drifts along it
      margin = max(int(300 / texel), 4)
      lo, hi = max(0, a - margin), min(n, b + margin)
      weights = strip[:, lo:hi].astype(np.float64) * (strip[:, lo:hi] > 0.5)
      mass = weights.sum(axis=1)
      keep = mass > 0
      slope = 0.0
      if keep.sum() >= 3:
        mid = (weights * coords[lo:hi]).sum(axis=1)[keep] / mass[keep]
        outward = -(np.arange(strip.shape[0])[keep] + 0.5) * texel
        slope = float(np.polyfit(outward, mid, 1)[0])
      norm = (1.0 + slope * slope) ** 0.5
      heading = ((out[0] + along[0] * slope) / norm, (out[1] + along[1] * slope) / norm)
      pad = max(int(600 / texel), 4)
      plo, phi = max(0, a - pad), min(n, b + pad)
      found.append({"point": leaves(s0), "heading": heading, "cos": 1.0 / norm, "slope": slope, "out": out, "along": along,
                    "profile": (coords[plo:phi] - s0, line[plo:phi].astype(np.float64))})
  return found


def carry_front(front, size: float, half: float, pixels: int, seed: int = SEED, sway: float = SWAY):
  """The front's mask over the whole world, `pixels` square: the map's own in the middle, and where the front leaves its square, the
  same band carried straight on outward along the heading that it leaves by, to the world's end, with a slow sway so that it is not
  ruled, and the shape across it that it has at the border."""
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
  p.add_argument("--ease", type=float, default=EASE, help=f"the distance over which the woods ease in from the map's edge (default {EASE:g})")
  p.add_argument("--seed", type=int, default=SEED, help=f"the random seed (default {SEED})")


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
  Image.fromarray(np.round(np.clip(heights, 0.0, 1.0) * 65535.0).astype(np.uint16)).save(args.heightmap_out)

  world = np.zeros((pixels, pixels, 3), np.uint8)
  world[..., 1] = np.round(woods_mask(half, pixels, args.size, args.woods, args.ease, args.seed) * 255).astype(np.uint8)
  world[at:at + inner, at:at + inner] = np.asarray(terrain.resize((inner, inner), Image.BILINEAR))
  Image.fromarray(world).save(args.terrain_out)
  if args.front and args.front_out:
    from toolcommon import load_gray
    front = load_gray(args.front, ValueError)
    Image.fromarray(np.round(np.clip(carry_front(front, args.size, half, pixels, args.seed), 0.0, 1.0) * 255).astype(np.uint8)).save(args.front_out)
  print(f"terrainfu ring-world: wrote {args.heightmap_out} and {args.terrain_out}: {pixels} square, {texel:.2f} units a texel, the map {inner} "
        f"square at {at}; woods {100 * float((world[..., 1] > 127).mean()):.1f}% of the world", file=sys.stderr)
  return 0
