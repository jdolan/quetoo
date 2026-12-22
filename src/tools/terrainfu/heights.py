"""Generate a heightmap from fractal noise, as a 16 bit grayscale PNG for `terrainfu brushes`.

The land is fractal value noise: random heights on ever finer lattices, each interpolated bicubically
and weighted less than the one before. Valleys follow the zero contours of a broader noise, stretched
along X and warped by another, so that a few of them meander across the map as rivers do, and they are
cut into the land with steep sides and gentle shoulders. Black is the lowest ground and white the
highest; `terrainfu brushes`'s --z-range sets the heights they stand for.

Wavelengths are in units across --size, the terrain's extent, so a larger image is the same land in
finer detail. A preset holds the land's shape and its seed.

--flatten levels a rectangle of the land, centred on X and Y across the extent, which is centred on 0,
to its mean height, as an airfield is levelled, easing back to the land around it over --falloff.

Writing the PNG needs Pillow.
"""

import math
import random
import sys
from array import array

from toolcommon import smoothstep

PRESETS = {
  # rolling farmland cut by a few river valleys, as in cappy
  "farmland": {
    "seed": 1915,
    "land": (8000, 4000, 2000, 1000, 500, 250),
    "persistence": 0.5,
    "valleys": ((10000, 6000), (5000, 3000)),
    "warp": 3000,
    "reach": 900,
    "valley_depth": 0.4,
    "valley_width": 0.08,
    "shoulder_depth": 0.2,
    "shoulder_width": 0.15,
  },
  # the Meuse heights of Verdun: firm ridges and a wide river valley that winds through the town
  "meuse": {
    "seed": 1916,
    "land": (9000, 4500, 2250, 1100, 550, 275),
    "persistence": 0.55,
    "valleys": ((12000, 7000), (6000, 3500)),
    "warp": 3500,
    "reach": 1200,
    "valley_depth": 0.45,
    "valley_width": 0.06,
    "shoulder_depth": 0.3,
    "shoulder_width": 0.12,
  },
  # the Alps of the Isonzo and the Trentino: rough, steep ground with deep valleys between high ridges
  "alps": {
    "seed": 1917,
    "land": (9000, 4500, 2250, 1100, 550, 275, 140),
    "persistence": 0.62,
    "valleys": ((9000, 5000), (4000, 2000), (3000, 1500)),
    "warp": 2500,
    "reach": 900,
    "valley_depth": 0.55,
    "valley_width": 0.07,
    "shoulder_depth": 0.35,
    "shoulder_width": 0.18,
  },
}


def weights(f):
  """Catmull-Rom weights of the four lattice points around a point a fraction `f` past the second."""
  f2, f3 = f * f, f * f * f
  return ((-f3 + 2 * f2 - f) / 2, (3 * f3 - 5 * f2 + 2) / 2, (-3 * f3 + 4 * f2 + f) / 2, (f3 - f2) / 2)


def taps(pixels, wavelength):
  """The first lattice point and the weights of the four around each pixel, a lattice `wavelength` apart."""
  out = []
  for p in range(pixels):
    t = p / wavelength
    k = int(t)
    out.append((k, weights(t - k)))
  return out


def octave(rng, pixels, size, wavelength_x, wavelength_y):
  """Value noise from -1 to 1 on a lattice of the given spacing in units, interpolated bicubically.

  The lattice is the same at any resolution, so that a larger image is the same land in finer detail.
  """
  unit = (pixels - 1) / size
  tx, ty = taps(pixels, wavelength_x * unit), taps(pixels, wavelength_y * unit)
  columns = int(size / wavelength_x) + 4
  rows = int(size / wavelength_y) + 4
  lattice = [[rng.uniform(-1, 1) for _ in range(columns)] for _ in range(rows)]
  across = [[r[k] * w[0] + r[k + 1] * w[1] + r[k + 2] * w[2] + r[k + 3] * w[3] for k, w in tx] for r in lattice]
  out = []
  for k, w in ty:
    a, b, c, d = across[k:k + 4]
    out.append([p * w[0] + q * w[1] + r * w[2] + s * w[3] for p, q, r, s in zip(a, b, c, d)])
  return out


def accumulate(total, layer, amplitude):
  for row, add in zip(total, layer):
    row[:] = [t + amplitude * a for t, a in zip(row, add)]


def warp(image, dx, dy):
  """Samples `image` bilinearly at each pixel moved by (dx, dy) pixels, clamped to its edges."""
  last = len(image) - 1
  out = []
  for y, (row_dx, row_dy) in enumerate(zip(dx, dy)):
    row = []
    for x, (ox, oy) in enumerate(zip(row_dx, row_dy)):
      px, py = min(max(x + ox, 0.0), last), min(max(y + oy, 0.0), last)
      x0, y0 = min(int(px), last - 1), min(int(py), last - 1)
      tx, ty = px - x0, py - y0
      a, b = image[y0], image[y0 + 1]
      row.append((a[x0] * (1 - tx) + a[x0 + 1] * tx) * (1 - ty) + (b[x0] * (1 - tx) + b[x0 + 1] * tx) * ty)
    out.append(row)
  return out


def heightmap(preset: dict, size: float, pixels: int, seed: int) -> list:
  """The heights of a square of `pixels` across `size` units, from 0 to 1, as rows from the north."""
  rng = random.Random(seed)

  land = [[0.0] * pixels for _ in range(pixels)]
  amplitude = 1.0
  for wavelength in preset["land"]:
    accumulate(land, octave(rng, pixels, size, wavelength, wavelength), amplitude)
    amplitude *= preset["persistence"]
  relief = max(map(max, land)) - min(map(min, land))

  river = [[0.0] * pixels for _ in range(pixels)]
  amplitude = 1.0
  for wx, wy in preset["valleys"]:
    accumulate(river, octave(rng, pixels, size, wx, wy), amplitude)
    amplitude *= 0.5
  reach = preset["reach"] * (pixels - 1) / size
  dx, dy = (octave(rng, pixels, size, preset["warp"], preset["warp"]) for _ in range(2))
  river = warp(river, [[reach * d for d in row] for row in dx], [[reach * d for d in row] for row in dy])
  spread = max(map(max, river)) - min(map(min, river))

  width, shoulder = preset["valley_width"] * spread, preset["shoulder_width"] * spread
  depth, shoulders = preset["valley_depth"] * relief, preset["shoulder_depth"] * relief
  for row, along in zip(land, river):
    row[:] = [h - depth * math.exp(-(v / width) ** 2) - shoulders * math.exp(-(v / shoulder) ** 2)
              for h, v in zip(row, along)]

  low, high = min(map(min, land)), max(map(max, land))
  return [[(h - low) / (high - low) for h in row] for row in land]


def flatten(heights: list, size: float, field: tuple, falloff: float) -> None:
  """Levels the rectangle `field`, (x, y, width, height) in units, of heights over the extent `size`,
  centred on 0, to its mean, easing back to the land over `falloff` units outside it. The first row
  lies to the north, and the corner pixels' centres on the extent's corners."""
  pixels = len(heights)
  unit = (pixels - 1) / size
  x, y, width, height = field
  x0, x1 = x - width / 2, x + width / 2
  y0, y1 = y - height / 2, y + height / 2

  def at(c, r):
    return -size / 2 + c / unit, size / 2 - r / unit

  inside = [heights[r][c] for r in range(pixels) for c in range(pixels)
            if x0 <= at(c, r)[0] <= x1 and y0 <= at(c, r)[1] <= y1]
  if not inside:
    raise ValueError(f"the field at {x:g} {y:g} covers no pixel of the land")
  level = sum(inside) / len(inside)

  for r in range(pixels):
    for c in range(pixels):
      px, py = at(c, r)
      dx, dy = max(x0 - px, 0.0, px - x1), max(y0 - py, 0.0, py - y1)
      weight = 1.0 - smoothstep(0.0, falloff, math.hypot(dx, dy)) if falloff > 0 else float(dx == dy == 0)
      heights[r][c] += (level - heights[r][c]) * weight


def write_png(path: str, heights: list) -> None:
  """Writes heights from 0 to 1 as a 16 bit grayscale PNG."""
  try:
    from PIL import Image
  except ImportError:
    raise SystemExit("terrainfu heights: writing the PNG needs Pillow, which is not installed: pip install pillow") from None
  pixels = len(heights)
  values = array("H", (round(h * 65535) for row in heights for h in row))
  if sys.byteorder == "big":
    values.byteswap()
  Image.frombytes("I;16", (pixels, pixels), values.tobytes()).save(path, optimize=True)


def add_arguments(p):
  p.add_argument("output", help="the PNG to write")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland", help="the land's shape (default farmland)")
  p.add_argument("--size", type=float, required=True,
                 help="the terrain's extent in units, which the preset's wavelengths are measured across")
  p.add_argument("--pixels", type=int, default=1024, help="the image's width and height (default 1024)")
  p.add_argument("--seed", type=int, help="the random seed (default: the preset's)")
  p.add_argument("--flatten", type=float, nargs=4, action="append", default=[], metavar=("X", "Y", "W", "H"),
                 help="level a field W by H units, centred on X and Y, to its mean height; may be given again")
  p.add_argument("--falloff", type=float, default=150.0,
                 help="the distance in units over which a flattened field eases back to the land (default 150)")


def run(args) -> int:
  if args.pixels < 2 or args.size <= 0:
    print("terrainfu heights: the image needs at least 2 pixels, and the size must be positive", file=sys.stderr)
    return 1
  preset = PRESETS[args.preset]
  seed = preset["seed"] if args.seed is None else args.seed
  heights = heightmap(preset, args.size, args.pixels, seed)
  try:
    for field in args.flatten:
      flatten(heights, args.size, tuple(field), args.falloff)
  except ValueError as e:
    print(f"terrainfu heights: {e}", file=sys.stderr)
    return 1
  try:
    write_png(args.output, heights)
  except OSError as e:
    print(f"terrainfu heights: cannot write {args.output}: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu heights: wrote {args.output}, {args.pixels} x {args.pixels}, {args.preset}, seed {seed}", file=sys.stderr)
  return 0

