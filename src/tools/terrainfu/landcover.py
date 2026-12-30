"""Cut the share of a land cover class over a map's world square from a land cover model, as an 8 bit grayscale PNG, for `terrainfu ring-world --woods-map`.

The model is a GeoTIFF of classes in geographic coordinates, in tiles, as ESA WorldCover's are (3 degrees a tile, a class a cell, 10 for tree cover).
The square is cut as `terrainfu dem` cuts a map's heights, from the same `--centre` (in the metres of a UTM zone, `--zone`), `--north` and `--size`, so that
the two images lie on the same pixels. A pixel is white where all the cells about it are one of `--classes`, black where none is, and as grey as the share
of them that are, between: the model's cells are 10 m, and a pixel of the world's 8 or 16 m is a bilinear mix of the indicator, not a class.

Needs numpy, scipy and Pillow.
"""

import math
import sys

from toolcommon import open_image

MODEL_PIXEL_SCALE = 33550
MODEL_TIEPOINT = 33922

# WGS 84
A = 6378137.0
F = 1.0 / 298.257223563
K0 = 0.9996


class LandCoverError(Exception):
  pass


def utm_to_geographic(easting, northing, zone: int, south: bool = False):
  """Longitude and latitude in degrees of points in the metres of a UTM zone (Krueger's series, good to a millimetre across the zone)."""
  import numpy as np
  n = F / (2.0 - F)
  big_a = A / (1.0 + n) * (1.0 + n ** 2 / 4.0 + n ** 4 / 64.0)
  beta = (n / 2.0 - 2.0 * n ** 2 / 3.0 + 37.0 * n ** 3 / 96.0, n ** 2 / 48.0 + n ** 3 / 15.0, 17.0 * n ** 3 / 480.0)
  delta = (2.0 * n - 2.0 * n ** 2 / 3.0 - 2.0 * n ** 3, 7.0 * n ** 2 / 3.0 - 8.0 * n ** 3 / 5.0, 56.0 * n ** 3 / 15.0)
  xi = (np.asarray(northing, dtype=np.float64) - (10000000.0 if south else 0.0)) / (K0 * big_a)
  eta = (np.asarray(easting, dtype=np.float64) - 500000.0) / (K0 * big_a)
  xi_, eta_ = xi.copy(), eta.copy()
  for j, b in enumerate(beta, start=1):
    xi_ -= b * np.sin(2 * j * xi) * np.cosh(2 * j * eta)
    eta_ -= b * np.cos(2 * j * xi) * np.sinh(2 * j * eta)
  chi = np.arcsin(np.sin(xi_) / np.cosh(eta_))
  lat = chi.copy()
  for j, d in enumerate(delta, start=1):
    lat += d * np.sin(2 * j * chi)
  lon = math.radians(6.0 * zone - 183.0) + np.arctan2(np.sinh(eta_), np.cos(xi_))
  return np.degrees(lon), np.degrees(lat)


def read_tile(path):
  """A tile's classes, rows from the north, and the longitude and latitude of its top-left corner and the size of its cells in degrees."""
  import numpy as np
  image = open_image(path, LandCoverError, "land cover model")
  tags = image.tag_v2
  if MODEL_PIXEL_SCALE not in tags or MODEL_TIEPOINT not in tags:
    raise LandCoverError(f"{path} has no georeference: its ModelPixelScale and ModelTiepoint tags are missing")
  dx, dy = tags[MODEL_PIXEL_SCALE][0], tags[MODEL_PIXEL_SCALE][1]
  lon0, lat0 = tags[MODEL_TIEPOINT][3], tags[MODEL_TIEPOINT][4]
  classes = np.asarray(image)
  if classes.ndim != 2:
    raise LandCoverError(f"{path} has {classes.shape[-1]} bands, not one")
  return classes, lon0, lat0, dx, dy


def share(tiles, centre, size: float, pixels: int, north: float, zone: int, wanted, chunk: int = 512):
  """The share of the cells about each pixel of the square that are of the classes `wanted`, from 0 to 1, rows from the north; and how many pixels no tile covers."""
  import numpy as np
  from scipy import ndimage
  half = size / 2.0
  along = np.linspace(-half, half, pixels)
  g = math.radians(north)
  out = np.full((pixels, pixels), np.nan, dtype=np.float32)
  for classes, lon0, lat0, dx, dy in tiles:
    h, w = classes.shape
    # the window of the tile that the square can touch
    corner = np.array([[x, y] for x in (-half, half) for y in (-half, half)])
    e = centre[0] + corner[:, 0] * math.cos(g) + corner[:, 1] * math.sin(g)
    n = centre[1] - corner[:, 0] * math.sin(g) + corner[:, 1] * math.cos(g)
    lons, lats = utm_to_geographic(e, n, zone)
    col0 = max(int(math.floor((lons.min() - lon0) / dx)) - 2, 0)
    col1 = min(int(math.ceil((lons.max() - lon0) / dx)) + 2, w)
    row0 = max(int(math.floor((lat0 - lats.max()) / dy)) - 2, 0)
    row1 = min(int(math.ceil((lat0 - lats.min()) / dy)) + 2, h)
    if col0 >= col1 or row0 >= row1:
      continue
    indicator = np.isin(classes[row0:row1, col0:col1], wanted).astype(np.float32)
    for r in range(0, pixels, chunk):
      y = along[::-1][r:r + chunk][:, None]
      x = along[None, :]
      ee = centre[0] + x * math.cos(g) + y * math.sin(g)
      nn = centre[1] - x * math.sin(g) + y * math.cos(g)
      lon, lat = utm_to_geographic(ee, nn, zone)
      # a cell's middle is at its half
      col = (lon - lon0) / dx - 0.5 - col0
      row = (lat0 - lat) / dy - 0.5 - row0
      # up to half a cell beyond the middle of the outermost cells is the tile's, so that no sliver is left between two tiles
      inside = (col >= -0.5) & (col <= col1 - col0 - 0.5) & (row >= -0.5) & (row <= row1 - row0 - 0.5)
      if not inside.any():
        continue
      value = ndimage.map_coordinates(indicator, [row, col], order=1, mode="nearest")
      block = out[r:r + chunk]
      block[inside] = value[inside]
  missing = int(np.isnan(out).sum())
  return np.nan_to_num(out, nan=0.0), missing


def add_arguments(p):
  p.add_argument("output", help="the PNG to write: an 8 bit grayscale, white where the classes cover the land")
  p.add_argument("inputs", nargs="+", metavar="input", help="the land cover model's GeoTIFFs, in geographic coordinates (EPSG:4326)")
  p.add_argument("--size", type=float, required=True, help="the square's extent in units (metres), the world's")
  p.add_argument("--pixels", type=int, default=4096, help="the image's width and height (default 4096)")
  p.add_argument("--centre", type=float, nargs=2, required=True, metavar=("E", "N"), help="the square's centre, in the metres of the UTM zone")
  p.add_argument("--north", type=float, default=0.0, help="the bearing of true north from grid north, as `terrainfu dem` takes it (default 0)")
  p.add_argument("--zone", type=int, required=True, help="the UTM zone (northern hemisphere) that --centre is in")
  p.add_argument("--classes", type=int, nargs="+", default=[10], metavar="CLASS", help="the classes that count (default 10, WorldCover's tree cover)")


def run(args) -> int:
  import numpy as np
  from PIL import Image
  try:
    if args.pixels < 2 or args.size <= 0:
      raise LandCoverError("the image needs at least 2 pixels, and the size must be positive")
    tiles = [read_tile(path) for path in args.inputs]
    mask, missing = share(tiles, args.centre, args.size, args.pixels, args.north, args.zone, args.classes)
  except LandCoverError as e:
    print(f"terrainfu landcover: {e}", file=sys.stderr)
    return 1
  if missing:
    print(f"terrainfu landcover: the tiles cover all but {missing} of the {args.pixels * args.pixels} pixels: fetch the tiles that cover the square", file=sys.stderr)
    return 1
  try:
    Image.fromarray(np.round(np.clip(mask, 0.0, 1.0) * 255.0).astype(np.uint8)).save(args.output, optimize=True)
  except OSError as e:
    print(f"terrainfu landcover: cannot write {args.output}: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu landcover: wrote {args.output}, {args.pixels} x {args.pixels}, classes {' '.join(str(c) for c in args.classes)} cover "
        f"{100 * float(mask.mean()):.1f}% of the square", file=sys.stderr)
  return 0
