"""terrainfu level: levels a heightmap's flats, the fields a scenario may lay an aerodrome out on.

A map holds no aerodrome of its own: each scenario lays its fields out where it likes, as points with a box about
them. The map gives it somewhere to lay them, its flats: level ground behind each side's lines, clear of woods,
roads, rivers and villages, where sceneryfu --flats stands hangars and keeps the other buildings off. A flats file
lists them, one to a line, as `X Y LENGTH WIDTH HEADING` (toolcommon.load_flats).

Each flat is levelled to the mean height of the land under it, out to `--margin` beyond it, so that the terrain's
cells about it are level to their corners: `terrainfu brushes` samples the heightmap only at its cells' corners, and
a cell is flat only where all four are. A flat whose sides lie on the cells' lines is level to its edges. Beyond
the margin the land eases back to its own height over `--falloff`, smoothly, as `terrainfu heights --flatten`
levels a field. A flat that is level already, to its margin, is left as it is, and the land about it too, so the
command may run again over its own output, or over a heightmap whose flats were levelled before, to level a new one.

The pixels' centres lie on a grid whose corner pixels' centres are the extent's corners, as `terrainfu brushes`
samples the heightmap, and its first row lies to the north.
"""

import math
import sys

import numpy as np

from terrainfu.terrainmap import TerrainMapError, load_heights
from toolcommon import load_flats, smoothstep


class LevelError(ValueError):
  pass


def level(heights, size, flat, margin: float, falloff: float) -> tuple:
  """Levels `flat` in `heights`, an array from 0 to 1 over the extent `size`, (x, y), centred on 0, in place, unless
  it is level already. Returns its level, and the most it raised and lowered the land under it, as shares of the
  heightmap's range: both 0 for a flat that was level already."""
  rows, cols = heights.shape
  sx, sy = size[0] / (cols - 1), size[1] / (rows - 1)
  c, s = math.cos(math.radians(flat.heading)), math.sin(math.radians(flat.heading))
  half_u, half_v = flat.length / 2 + margin, flat.width / 2 + margin
  reach = math.hypot(half_u, half_v) + falloff

  # the window of pixels the flat and its falloff may reach
  c0 = max(int(math.floor((flat.x - reach + size[0] / 2) / sx)), 0)
  c1 = min(int(math.ceil((flat.x + reach + size[0] / 2) / sx)), cols - 1)
  r0 = max(int(math.floor((size[1] / 2 - flat.y - reach) / sy)), 0)
  r1 = min(int(math.ceil((size[1] / 2 - flat.y + reach) / sy)), rows - 1)
  if c0 > c1 or r0 > r1:
    raise LevelError(f"the flat at {flat.x:g} {flat.y:g} lies off the land")
  xs = -size[0] / 2 + np.arange(c0, c1 + 1) * sx - flat.x
  ys = size[1] / 2 - np.arange(r0, r1 + 1) * sy - flat.y
  dx, dy = np.meshgrid(xs, ys)
  u, v = dx * c + dy * s, -dx * s + dy * c
  distance = np.hypot(np.maximum(np.abs(u) - half_u, 0.0), np.maximum(np.abs(v) - half_v, 0.0))

  window = heights[r0:r1 + 1, c0:c1 + 1]
  inside = distance == 0.0
  if not inside.any():
    raise LevelError(f"the flat at {flat.x:g} {flat.y:g} covers no pixel of the land")
  if np.ptp(window[inside]) == 0:
    return float(window[inside][0]), 0.0, 0.0
  height = float(window[inside].mean())
  under = window[inside] - height
  weight = 1.0 - smoothstep(0.0, falloff, distance) if falloff > 0 else inside.astype(np.float64)
  window += (height - window) * weight
  # exactly, as a sum of the land and its difference from the level need not be
  window[inside] = height
  return height, float(-under.min()), float(under.max())


def write_heights(path: str, heights) -> None:
  """Writes heights from 0 to 1 as a 16 bit grayscale PNG."""
  from PIL import Image
  quantized = np.round(np.clip(heights, 0.0, 1.0) * 65535).astype(np.uint16)
  if sys.byteorder == "big":
    quantized = quantized.byteswap()
  Image.frombytes("I;16", (quantized.shape[1], quantized.shape[0]), quantized.tobytes()).save(path, optimize=True)


def add_arguments(p):
  p.add_argument("heightmap", help="the heightmap, 16 or 8 bit")
  p.add_argument("output", help="the heightmap to write, 16 bit; it may be the one read")
  p.add_argument("--flats", required=True, metavar="FILE", help="the flats, one to a line, as X Y LENGTH WIDTH HEADING")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent")
  p.add_argument("--z-range", type=float, nargs=2, metavar=("LOW", "HIGH"),
                 help="the z of the heightmap's black and white, to report each flat's level in units")
  p.add_argument("--margin", type=float, default=20.0,
                 help="how far beyond each flat the land is level too (default 20)")
  p.add_argument("--falloff", type=float, default=150.0,
                 help="the distance beyond the margin over which the land eases back to its own height (default 150)")


def run(args) -> int:
  try:
    flats = load_flats(args.flats, LevelError)
    if not flats:
      raise LevelError(f"{args.flats} holds no flat")
    if args.margin < 0 or args.falloff < 0:
      raise LevelError("the margin and the falloff may not be negative")
    heights = load_heights(args.heightmap)
    low, high = args.z_range if args.z_range else (0.0, 1.0)
    reports = [level(heights, args.size, flat, args.margin, args.falloff) for flat in flats]
    write_heights(args.output, heights)
  except (OSError, TerrainMapError, LevelError) as e:
    print(f"terrainfu level: {e}", file=sys.stderr)
    return 1
  for flat, (height, raised, lowered) in zip(flats, reports):
    units = "" if args.z_range else " of the range"
    done = "level already" if raised == lowered == 0 else \
      f"the land under it raised up to {(high - low) * raised:.2f} and lowered up to {(high - low) * lowered:.2f}"
    print(f"terrainfu level: the flat at {flat.x:g} {flat.y:g}, {flat.length:g} by {flat.width:g} toward "
          f"{flat.heading:g}, at {low + (high - low) * height:.2f}{units}, {done}", file=sys.stderr)
  print(f"terrainfu level: wrote {args.output}, {len(flats)} flats", file=sys.stderr)
  return 0
