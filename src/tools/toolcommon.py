"""What the map tools share: the engine's constants they restate, reading an image as an array, and smoothstep.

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


def smoothstep(e0, e1, x):
  """The smooth ramp from 0 at `e0` to 1 at `e1`, of a number or, with numpy, an array."""
  t = (x - e0) / (e1 - e0)
  if hasattr(t, "shape"):
    import numpy as np
    t = np.clip(t, 0.0, 1.0)
  else:
    t = min(max(t, 0.0), 1.0)
  return t * t * (3 - 2 * t)
