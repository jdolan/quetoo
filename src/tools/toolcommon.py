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
  # the maps' images are large on purpose, a ground 8192 pixels square and a survey 16384, past the 179 million at which
  # Pillow refuses an image as a decompression bomb. They are the project's own files, not an upload
  Image.MAX_IMAGE_PIXELS = None
  try:
    image = Image.open(path)
    image.load()
  except OSError as e:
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


def add_city_arguments(p, required=False, terrain_note=""):
  """Adds `--terrain` and `--city`, the images that the tools laying a city read, to the parser `p`."""
  p.add_argument("--terrain", metavar="IMAGE", required=required,
                 help="the terrain map over the ground's extent, of roads (R), woods (G) and water (B)" + terrain_note)
  p.add_argument("--city", metavar="MASK", required=required, help="the city, white inside it, the same size as --terrain")


def load_city_images(terrain, city, error):
  """The terrain map at the path `terrain`, as an array of its red, green and blue from 0 to 255, and the city's mask at
  `city`, as booleans, true where it is white. Raises `error` as `open_image` does."""
  import numpy as np
  return (np.asarray(open_image(terrain, error, "terrain map").convert("RGB")),
          np.asarray(open_image(city, error, "city mask").convert("L")) > 127)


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


def reflectance(shine, specularity: float = 1.0, gloss=1.0):
  """What a specularmap holds for a surface that is to shine by `shine`, from 0 to 1, at the peak of its highlight: the engine scales a
  highlight by `(p + 2) / 8`, where its exponent p is `(1 + specularity * gloss)^4`, so that the map holds that much less, encoded."""
  return shine * (8.0 / ((1.0 + specularity * gloss) ** 4 + 2.0)) ** (1.0 / 2.2)


def save_image(image, path, **options):
  """Saves the PIL `image` as `path`, in the format that its extension says, under a name of its own first and then renamed, so that no one who reads `path`
  while it is being written reads half of it: quemap, which sizes a map's textures, runs beside the painter."""
  from PIL import Image
  import os
  format = Image.registered_extensions()[os.path.splitext(path)[1].lower()]
  part = path + ".part"
  image.save(part, format=format, **options)
  os.replace(part, path)


def save_picture(array, path):
  """Writes an array of colours from 0 to 255 as the image at `path`."""
  import numpy as np
  from PIL import Image
  save_image(Image.fromarray((np.clip(array, 0, 255)).astype(np.uint8)), path, quality=90)


def write_texture(path, colour, height, snow, texels_per_metre, shine=None, specularity=1.0):
  """Writes a texture, its normal map, and both again for winter, to `path`, `_norm` beside it, `-winter` and
  `-winter_norm`. `colour` is from 0 to 255, `height` in metres, and `snow` how much of each texel winter whitens, from 0
  to 1: where it lies the relief is softened too. With `shine`, an array whose first two layers say how brightly and how
  sharply each texel shines, from 0 to 1, also the specular maps `_spec.png` and `-winter_spec.png`: brightness in
  their red, green and blue, as its `reflectance` by the material's `specularity`, and gloss in their alpha."""
  import os
  import numpy as np
  stem, extension = os.path.splitext(path)
  save_picture(colour, path)
  save_picture(normal_map(height, texels_per_metre) * 255, f"{stem}_norm{extension}")
  white = np.clip(snow, 0, 0.96)[..., None]
  winter = colour * 0.93 * (1 - white) + np.array((222, 228, 236), np.float32) * white
  save_picture(winter, f"{stem}-winter{extension}")
  save_picture(normal_map(height * (1 - 0.6 * white[..., 0]), texels_per_metre) * 255, f"{stem}-winter_norm{extension}")
  if shine is not None:
    from PIL import Image
    for name, share in ((f"{stem}_spec.png", 1.0), (f"{stem}-winter_spec.png", 1.0 - white[..., 0])):
      bright, gloss = (np.clip(shine[..., i] * share, 0, 1) for i in (0, 1))
      layers = [Image.fromarray(np.round(x * 255).astype(np.uint8)) for x in (reflectance(bright, specularity, gloss), gloss)]
      Image.merge("RGBA", (layers[0], layers[0], layers[0], layers[1])).save(name, optimize=True)


def smoothstep(e0, e1, x):
  """The smooth ramp from 0 at `e0` to 1 at `e1`, of a number or, with numpy, an array."""
  t = (x - e0) / (e1 - e0)
  if hasattr(t, "shape"):
    import numpy as np
    t = np.clip(t, 0.0, 1.0)
  else:
    t = min(max(t, 0.0), 1.0)
  return t * t * (3 - 2 * t)


def depth_blue(opacity, threshold: float = 0.5):
  """The terrain map's blue for a layer `water` of this opacity (0 to 1): where there is water at all, the threshold and that much of what lies above it, so that every
  tool that tests the blue against the threshold reads the water where it is painted; none where the opacity is 0. The one place the formula is written: `blue_depth` is
  its inverse and the one place it is read."""
  import numpy as np
  opacity = np.asarray(opacity, dtype=np.float64)
  return np.where(opacity > 0, threshold + (1.0 - threshold) * opacity, 0.0)


def blue_depth(blue, threshold: float = 0.5):
  """The depth of the water, 0 to 1, as a fraction of the map's, that a terrain map's blue holds: how far it is above the threshold, of what lies above it."""
  import numpy as np
  return np.clip((np.asarray(blue, dtype=np.float64) - threshold) / (1.0 - threshold), 0.0, 1.0)
