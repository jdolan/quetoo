"""What the map tools share: the engine's constants they restate, reading an image as an array, where an image's pixels
lie over a terrain, what the textures that they paint are made with, and smoothstep.

Nothing here needs numpy or Pillow until it is used, so `terrainfu heights` and `brushes` still run without them.
"""

# the length of the engine's game paths, MAX_QPATH in shared.h, with their terminator
MAX_QPATH = 64

# UNITS_PER_METRE in shared.h: a unit is about an inch
UNITS_PER_METRE = 39.37


def open_image(path, error, what="image"):
  """Reads the image at `path`, fully, and returns it. Raises `error`, the calling tool's exception class,
  if Pillow is not installed or the file cannot be read; `what` names the image in the message."""
  try:
    from PIL import Image
  except ImportError:
    raise error(f"reading {path} needs Pillow, which is not installed: pip install pillow") from None
  try:
    image = Image.open(path)
    image.load()
  except (OSError, Image.DecompressionBombError) as e:
    raise error(f"cannot read {what} {path}: {e}") from e
  return image


# the modes of an image of 16 bits a channel, which a heightmap is
GRAY16 = ("I;16", "I;16L", "I;16B", "I;16N", "I")


def is_16bit(image) -> bool:
  """True if the image is of 16 bits a channel."""
  return image.mode in GRAY16


def gray(image):
  """An opened image as an array of floats from 0 to 1, of its 8 or 16 bits."""
  import numpy as np
  if is_16bit(image):
    return np.asarray(image, dtype=np.float64) / 65535.0
  return np.asarray(image.convert("L"), dtype=np.float64) / 255.0


def load_gray(path, error, what="image"):
  """The grayscale image at `path` as an array of floats from 0 to 1, its first row to the north. Raises `error` as
  `open_image` does."""
  return gray(open_image(path, error, what))


def load_rgb(path, error, what="image", dtype=None):
  """The image at `path` as an array of floats from 0 to 1 of its red, green and blue (float64 unless `dtype` says)."""
  import numpy as np
  dtype = dtype or np.float64
  return np.asarray(open_image(path, error, what).convert("RGB"), dtype=dtype) / 255.0


class Extent:
  """Where the pixels of an image over a terrain's extent lie, as those of the heightmap, the terrain map and the city's
  and the front's masks do: the centres of its corner pixels on the corners of the bounds, its first row to the north.
  `terrainfu brushes` cuts the ground so, `ground` and `chart` paint it so, and the client game reads its masks so
  (`Cg_MaskSample`), so every tool that places such a pixel in the world must. A texture stretched over the extent is
  another thing: its texels are areas, whose edges, not centres, lie on the bounds.

  `bounds` is (x0, y0, x1, y1) and `shape` the image's (rows, columns). Numbers or numpy arrays may be given."""

  def __init__(self, bounds, shape):
    self.x0, self.y0, self.x1, self.y1 = bounds
    self.rows, self.cols = shape[:2]
    # the distance from a pixel's centre to the next one's
    self.dx, self.dy = (self.x1 - self.x0) / (self.cols - 1), (self.y1 - self.y0) / (self.rows - 1)

  def world(self, col, row):
    """Where the pixel at `col`, `row`, which may be between pixels, lies."""
    return (self.x0 + col / (self.cols - 1) * (self.x1 - self.x0),
            self.y1 - row / (self.rows - 1) * (self.y1 - self.y0))

  def pixel(self, x, y):
    """The column and row, between pixels, at (x, y)."""
    return ((x - self.x0) / (self.x1 - self.x0) * (self.cols - 1),
            (self.y1 - y) / (self.y1 - self.y0) * (self.rows - 1))

  def nearest(self, x, y):
    """The (row, column) of the pixel nearest (x, y), or None where that lies off the image."""
    col, row = (round(v) for v in self.pixel(x, y))
    return (row, col) if 0 <= row < self.rows and 0 <= col < self.cols else None


def at_pixels(mask, shape):
  """A mask over a terrain's extent, at the pixels of another image of `shape` over it (see `Extent`), bilinearly, as
  float32. Where they are of one size, that is the mask itself. `terrainfu.ground.at_texels` samples at a texture's
  texels instead."""
  import numpy as np
  from scipy.ndimage import map_coordinates
  if mask.shape[:2] == tuple(shape[:2]):
    return np.asarray(mask, dtype=np.float32)
  rows, cols = ((np.arange(n) * ((m - 1) / (n - 1))).astype(np.float32) for n, m in zip(shape[:2], mask.shape[:2]))
  return map_coordinates(mask, np.meshgrid(rows, cols, indexing="ij"), order=1, mode="nearest").astype(np.float32)


def tiling_noise(rng, pixels: int, scale: float):
  """Smooth noise over a texture `pixels` square that tiles, as float32: a normal deviate of `rng`, a numpy Generator,
  to about every `scale` pixels, bilinearly between them."""
  import numpy as np
  from scipy import ndimage
  cells = max(int(pixels / scale), 1)
  small = rng.standard_normal((cells, cells)).astype(np.float32)
  return ndimage.zoom(small, pixels / cells, order=1, mode="grid-wrap", grid_mode=True)


def normal_map(height, texels_per_metre: float):
  """The normal map, from 0 to 1, of a texture that tiles, whose `height` is in metres."""
  import numpy as np
  south, east = [(np.roll(height, -1, axis) - np.roll(height, 1, axis)) * texels_per_metre / 2 for axis in (0, 1)]
  n = np.dstack((-east, -south, np.ones_like(east)))
  n /= np.linalg.norm(n, axis=2, keepdims=True)
  return n * 0.5 + 0.5


def save_picture(array, path):
  """Writes an array of colours from 0 to 255 as the image at `path`."""
  import numpy as np
  from PIL import Image
  Image.fromarray((np.clip(array, 0, 255)).astype(np.uint8)).save(path, quality=90)


def smoothstep(e0, e1, x):
  """The smooth ramp from 0 at `e0` to 1 at `e1`, of a number or, with numpy, an array."""
  t = (x - e0) / (e1 - e0)
  if hasattr(t, "shape"):
    import numpy as np
    t = np.clip(t, 0.0, 1.0)
  else:
    t = min(max(t, 0.0), 1.0)
  return t * t * (3 - 2 * t)
