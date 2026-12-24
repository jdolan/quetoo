"""The town out of a painted city, for a map whose city mask takes in the cores of its villages too: the parts of the
mask about each --at point, to give to `terracefu --city`, `terrainfu mask --city` and `terrainfu ground --gardens`,
so that a town is built up in terraces and its villages are left as they are.

A town's blocks stand apart across its streets, so the mask's parts that are within --reach of one another are one.

It needs numpy, scipy and Pillow, as the other image subcommands do.
"""

import sys

import numpy as np

from toolcommon import load_gray


class TownError(ValueError):
  pass


def town(city, size, points, reach=40.0):
  """The pixels of `city`, a mask of booleans over a terrain's extent of `size` (x, y) centred on the origin, in the
  parts that lie within `reach` of one holding one of `points`, (x, y) in map units."""
  from scipy import ndimage
  rows, cols = city.shape
  across, down = size[0] / cols, size[1] / rows
  # a part is grown by half the reach all round, so that two that near touch
  grow = max(int(round(reach / 2 / min(across, down))), 1)
  yy, xx = np.mgrid[-grow:grow + 1, -grow:grow + 1]
  labels, _ = ndimage.label(ndimage.binary_dilation(city, xx * xx + yy * yy <= grow * grow))
  held = set()
  for x, y in points:
    col, row = int((x + size[0] / 2) / across), int((size[1] / 2 - y) / down)
    if not (0 <= row < rows and 0 <= col < cols and labels[row, col]):
      raise TownError(f"the city mask has no town at {x:g} {y:g}")
    held.add(int(labels[row, col]))
  return city & np.isin(labels, sorted(held))


def add_arguments(p):
  p.add_argument("city", help="the city's mask, white inside it, as `terrainfu xcf` reads it")
  p.add_argument("output", help="the mask to write, white inside the towns")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent")
  p.add_argument("--at", type=float, nargs=2, required=True, action="append", metavar=("X", "Y"),
                 help="a point in a town to keep; repeatable")
  p.add_argument("--reach", type=float, default=40.0,
                 help="parts of the mask this near one another are one town: the width of its streets and squares "
                      "(default 40)")


def run(args) -> int:
  from PIL import Image
  try:
    city = load_gray(args.city, TownError) > 0.5
    kept = town(city, args.size, args.at, args.reach)
    Image.fromarray((kept * 255).astype(np.uint8)).save(args.output)
  except (TownError, OSError) as e:
    print(f"terrainfu town: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu town: wrote {args.output}, {kept.sum() / max(city.sum(), 1):.0%} of the city", file=sys.stderr)
  return 0
