#!/usr/bin/env python3
"""Generate a heightmap from fractal noise, as a 16 bit grayscale PNG for terrainfu.

The land is fractal value noise: random heights on ever finer lattices, each interpolated bicubically
and weighted less than the one before. Valleys follow the zero contours of a broader noise, stretched
along X and warped by another, so that a few of them meander across the map as rivers do, and they are
cut into the land with steep sides and gentle shoulders. Black is the lowest ground and white the
highest; terrainfu's --z-range sets the heights they stand for.

Wavelengths are in units across --size, the terrain's extent, so a larger image is the same land in
finer detail. A preset holds the land's shape and its seed.

Writing the PNG needs Pillow.
"""

import argparse
import math
import random
import sys
from array import array

PRESETS = {
  # rolling farmland cut by a few river valleys, as in aces-box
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


def write_png(path: str, heights: list) -> None:
  """Writes heights from 0 to 1 as a 16 bit grayscale PNG."""
  try:
    from PIL import Image
  except ImportError:
    raise SystemExit("heightfu: writing the PNG needs Pillow, which is not installed: pip install pillow") from None
  pixels = len(heights)
  values = array("H", (round(h * 65535) for row in heights for h in row))
  if sys.byteorder == "big":
    values.byteswap()
  Image.frombytes("I;16", (pixels, pixels), values.tobytes()).save(path, optimize=True)


def parse_args(argv=None):
  p = argparse.ArgumentParser(description="Generate a 16 bit grayscale heightmap from fractal noise, for terrainfu.")
  p.add_argument("output", help="the PNG to write")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland", help="the land's shape (default farmland)")
  p.add_argument("--size", type=float, required=True,
                 help="the terrain's extent in units, which the preset's wavelengths are measured across")
  p.add_argument("--pixels", type=int, default=1024, help="the image's width and height (default 1024)")
  p.add_argument("--seed", type=int, help="the random seed (default: the preset's)")
  return p.parse_args(argv)


def main(argv=None) -> int:
  args = parse_args(argv)
  if args.pixels < 2 or args.size <= 0:
    print("heightfu: the image needs at least 2 pixels, and the size must be positive", file=sys.stderr)
    return 1
  preset = PRESETS[args.preset]
  seed = preset["seed"] if args.seed is None else args.seed
  try:
    write_png(args.output, heightmap(preset, args.size, args.pixels, seed))
  except OSError as e:
    print(f"heightfu: cannot write {args.output}: {e}", file=sys.stderr)
    return 1
  print(f"heightfu: wrote {args.output}, {args.pixels} x {args.pixels}, {args.preset}, seed {seed}", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
