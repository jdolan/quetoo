"""What the map tools share: the engine's constants they restate, reading an image, and smoothstep.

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


def smoothstep(e0, e1, x):
  """The smooth ramp from 0 at `e0` to 1 at `e1`, of a number or, with numpy, an array."""
  t = (x - e0) / (e1 - e0)
  if hasattr(t, "shape"):
    import numpy as np
    t = np.clip(t, 0.0, 1.0)
  else:
    t = min(max(t, 0.0), 1.0)
  return t * t * (3 - 2 * t)
