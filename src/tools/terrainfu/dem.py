"""Cut a map's heightmap from an elevation model, as a 16 bit grayscale PNG for `terrainfu brushes`.

The model is a GeoTIFF or an ESRI ASCII grid, in one metric projection, such as a national survey's bare-earth
model, fetched in tiles. The models are read whole and mosaicked, so fetch them at the resolution the map needs:
an 8 m model is ample for a 2048 pixel heightmap, and a 1 m one is not worth its memory. Each tile must lie on
the same grid as the first, which a survey's tiles do; heights are in metres, as aces's maps take their units.

The map is a square of --size units, centred on --centre in the models' own coordinates. --north is the bearing
of true north from grid north, degrees east of it, which the map's +Y takes, so that its compass is the real
one. Pixel (c, r) of the heightmap lies at the same place as `terrainfu heights` lays out its grid: its corner
pixels' centres lie on the square's corners, and the top row to +Y. Each height is bilinear from the model, and
a point the models do not cover, or that they hold no height for, is an error rather than a guess.

Heights from --z-range MIN MAX are written black to white, as `terrainfu brushes` reads them; heights outside
the range are clipped, and reported.

--flatten X Y W H levels a field of the map, W by H units and centred on X and Y, to its mean height, easing
back to the land over --falloff units, as `terrainfu heights` levels an airfield.

Needs numpy, scipy and Pillow.
"""

import math
import sys

from toolcommon import open_image, smoothstep

# GeoTIFF tags: the pixel size, the tie point of the top-left pixel, and GDAL's no-data value
MODEL_PIXEL_SCALE = 33550
MODEL_TIEPOINT = 33922
GDAL_NODATA = 42113


class DemError(Exception):
  pass


class Model:
  """An elevation model: its heights in metres, rows from the north, and the corner of its top-left cell."""

  def __init__(self, path, left, top, cell, heights):
    self.path = path
    self.left = left
    self.top = top
    self.cell = cell
    self.heights = heights

  @property
  def right(self):
    return self.left + self.heights.shape[1] * self.cell

  @property
  def bottom(self):
    return self.top - self.heights.shape[0] * self.cell


def read_geotiff(path):
  import numpy as np

  image = open_image(path, DemError, "elevation model")
  tags = image.tag_v2
  if MODEL_PIXEL_SCALE not in tags or MODEL_TIEPOINT not in tags:
    raise DemError(f"{path} has no georeference, which a DEM needs; its ModelPixelScale and ModelTiepoint tags are missing")
  sx, sy = tags[MODEL_PIXEL_SCALE][0], tags[MODEL_PIXEL_SCALE][1]
  if abs(sx - sy) > 1e-9 * max(sx, sy):
    raise DemError(f"{path} has rectangular pixels ({sx:g} by {sy:g}), which a map does not take")
  i, j, _, x, y, _ = tags[MODEL_TIEPOINT][:6]
  if i != 0 or j != 0:
    raise DemError(f"{path} is tied at pixel ({i:g}, {j:g}), not its corner, which a DEM is not")
  heights = np.asarray(image, dtype=np.float64)
  if heights.ndim != 2:
    raise DemError(f"{path} has {heights.shape[-1]} bands, not one")
  nodata = tags.get(GDAL_NODATA)
  if nodata is not None:
    heights = np.where(heights == float(nodata), np.nan, heights)
  return Model(path, x, y, sx, heights)


def read_ascii(path):
  import numpy as np

  try:
    with open(path, encoding="ascii", errors="strict") as f:
      lines = f.read().split("\n")
  except (OSError, UnicodeDecodeError) as e:
    raise DemError(f"cannot read the ASCII grid {path}: {e}") from e
  header, body = {}, 0
  for line in lines:
    parts = line.split()
    if len(parts) == 2 and parts[0].lower() in ("ncols", "nrows", "xllcorner", "yllcorner", "xllcenter", "yllcenter",
                                               "cellsize", "nodata_value"):
      header[parts[0].lower()] = float(parts[1])
      body += 1
    else:
      break
  try:
    cols, rows, cell = int(header["ncols"]), int(header["nrows"]), header["cellsize"]
  except KeyError as e:
    raise DemError(f"{path} is not an ESRI ASCII grid: no {e.args[0]}") from None
  if "xllcorner" in header:
    left = header["xllcorner"]
  elif "xllcenter" in header:
    left = header["xllcenter"] - cell / 2
  else:
    raise DemError(f"{path} has no xllcorner or xllcenter")
  if "yllcorner" in header:
    bottom = header["yllcorner"]
  elif "yllcenter" in header:
    bottom = header["yllcenter"] - cell / 2
  else:
    raise DemError(f"{path} has no yllcorner or yllcenter")
  heights = np.array([[float(v) for v in line.split()] for line in lines[body:] if line.strip()], dtype=np.float64)
  if heights.shape != (rows, cols):
    raise DemError(f"{path} holds {heights.shape[0]} rows of {heights.shape[1]} values, not {rows} of {cols}")
  if "nodata_value" in header:
    heights = np.where(heights == header["nodata_value"], np.nan, heights)
  return Model(path, left, bottom + rows * cell, cell, heights)


def read_model(path):
  lower = path.lower()
  if lower.endswith(".asc"):
    return read_ascii(path)
  return read_geotiff(path)


def mosaic(models, left, top, cell, width, height):
  """A canvas of `width` by `height` cells of `cell` from the corner (left, top), holding each model's heights
  where it lies, NaN elsewhere. Every model's cells must lie on the canvas's grid."""
  import numpy as np

  canvas = np.full((height, width), np.nan)
  for m in models:
    if abs(m.cell - cell) > 1e-9 * cell:
      raise DemError(f"{m.path} has cells of {m.cell:g} m, not {cell:g} m as the first model has")
    col = (m.left - left) / cell
    row = (top - m.top) / cell
    if abs(col - round(col)) > 1e-3 or abs(row - round(row)) > 1e-3:
      raise DemError(f"{m.path} is not on the first model's grid")
    c, r = round(col), round(row)
    h, w = m.heights.shape
    c0, r0, c1, r1 = max(c, 0), max(r, 0), min(c + w, width), min(r + h, height)
    if c0 < c1 and r0 < r1:
      canvas[r0:r1, c0:c1] = m.heights[r0 - r:r1 - r, c0 - c:c1 - c]
  return canvas


def heightmap(models, centre, size, pixels, north):
  """The map's heights, in metres, rows from the north: an array of `pixels` by `pixels`, and the grid of
  its columns' and rows' coordinates along the model's own axes."""
  import numpy as np
  from scipy import ndimage

  cx, cy = centre
  half = size / 2
  # the map's grid, its corners on the square's corners
  along = np.linspace(-half, half, pixels)
  x = along[None, :]
  y = along[::-1][:, None]
  g = math.radians(north)
  # the map's +X and +Y, taken in the models' axes: east is grid east turned by the bearing of true north
  dx = x * math.cos(g) + y * math.sin(g)
  dy = -x * math.sin(g) + y * math.cos(g)
  X = cx + dx
  Y = cy + dy

  # the canvas: the models' grid, from the first model, covering every point the map needs, with a cell's margin
  first = models[0]
  cell = first.cell
  left = first.left + math.floor((X.min() - first.left) / cell - 1) * cell
  top = first.top - math.floor((first.top - Y.max()) / cell - 1) * cell
  width = math.ceil((X.max() - left) / cell) + 2
  height = math.ceil((top - Y.min()) / cell) + 2
  canvas = mosaic(models, left, top, cell, width, height)

  # the canvas lies beyond every point the map needs, so a point the models do not cover is NaN on it
  cols = (X - left) / cell - 0.5
  rows = (top - Y) / cell - 0.5
  z = ndimage.map_coordinates(canvas, [rows, cols], order=1, mode="nearest")
  missing = int(np.isnan(z).sum())
  if missing:
    raise DemError(f"the models hold no height at {missing} of the map's {pixels * pixels} pixels, which lie outside "
                   f"their data (sea, or a tile missing): fetch the tiles that cover the map")
  return z, x[0], y[:, 0]


def flatten(z, xs, ys, field, falloff):
  """Levels the rectangle `field`, (x, y, width, height) in units, of heights `z` over the grid of `xs` and `ys`, to
  its mean, easing back to the land over `falloff` units outside it."""
  import numpy as np

  fx, fy, fw, fh = field
  x0, x1 = fx - fw / 2, fx + fw / 2
  y0, y1 = fy - fh / 2, fy + fh / 2
  X, Y = np.meshgrid(xs, ys)
  inside = (X >= x0) & (X <= x1) & (Y >= y0) & (Y <= y1)
  if not inside.any():
    raise DemError(f"the field at {fx:g} {fy:g} covers no pixel of the map")
  level = z[inside].mean()
  dx = np.maximum(np.maximum(x0 - X, 0.0), X - x1)
  dy = np.maximum(np.maximum(y0 - Y, 0.0), Y - y1)
  distance = np.hypot(dx, dy)
  if falloff > 0:
    weight = 1.0 - smoothstep(0.0, falloff, distance)
  else:
    weight = (distance == 0).astype(float)
  return z + (level - z) * weight


def write_png(path, values):
  """Writes values from 0 to 1 as a 16 bit grayscale PNG, as `terrainfu heights` does."""
  import numpy as np
  from PIL import Image

  pixels = values.shape[0]
  quantized = np.round(values * 65535).astype(np.uint16)
  if sys.byteorder == "big":
    quantized = quantized.byteswap()
  Image.frombytes("I;16", (pixels, pixels), quantized.tobytes()).save(path, optimize=True)


def add_arguments(p):
  p.add_argument("output", help="the PNG to write")
  p.add_argument("inputs", nargs="+", metavar="input",
                 help="the elevation models: GeoTIFFs or ESRI ASCII grids, in one metric projection, on one grid")
  p.add_argument("--size", type=float, required=True, help="the map's extent in units, a square")
  p.add_argument("--pixels", type=int, default=2048, help="the image's width and height (default 2048)")
  p.add_argument("--centre", type=float, nargs=2, required=True, metavar=("X", "Y"),
                 help="the map's centre, in the models' own coordinates")
  p.add_argument("--north", type=float, default=0.0,
                 help="the bearing of true north from grid north, degrees east of it, which the map's +Y takes "
                      "(default 0)")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the heights, in metres, that the PNG's black and white stand for, as `terrainfu brushes` reads them")
  p.add_argument("--flatten", type=float, nargs=4, action="append", default=[], metavar=("X", "Y", "W", "H"),
                 help="level a field W by H units, centred on X and Y, to its mean height; may be given again")
  p.add_argument("--falloff", type=float, default=150.0,
                 help="the distance in units over which a flattened field eases back to the land (default 150)")


def run(args) -> int:
  import numpy as np

  try:
    if args.pixels < 2 or args.size <= 0:
      raise DemError("the image needs at least 2 pixels, and the size must be positive")
    zmin, zmax = args.z_range
    if zmax <= zmin:
      raise DemError("--z-range MAX must be above MIN")
    models = [read_model(path) for path in args.inputs]
    z, xs, ys = heightmap(models, args.centre, args.size, args.pixels, args.north)
    for field in args.flatten:
      z = flatten(z, xs, ys, tuple(field), args.falloff)
  except DemError as e:
    print(f"terrainfu dem: {e}", file=sys.stderr)
    return 1

  values = (z - zmin) / (zmax - zmin)
  clipped = int(((values < 0) | (values > 1)).sum())
  values = np.clip(values, 0.0, 1.0)
  try:
    write_png(args.output, values)
  except OSError as e:
    print(f"terrainfu dem: cannot write {args.output}: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu dem: wrote {args.output}, {args.pixels} x {args.pixels}, heights {z.min():.2f} to {z.max():.2f} m, "
        f"{clipped} pixels clipped to --z-range", file=sys.stderr)
  return 0
