"""What the map tools share: the engine's constants they restate, reading an image, smoothstep, and a map's flats.

Nothing here needs numpy or Pillow until it is used, so `terrainfu heights` and `brushes` still run without them.
"""

from dataclasses import dataclass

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


@dataclass
class Flat:
  """A flat: the level ground of an aerodrome's field, which a map shapes and a scenario lays its field out on. It is
  `length` by `width` units about (`x`, `y`), its length along `heading`, the way the aircraft take off along it, in
  degrees with 0 to the east, as the game's `angle` is."""
  x: float
  y: float
  length: float
  width: float
  heading: float


def load_flats(path: str, error) -> list:
  """The flats in a flats file, one to a line, as `X Y LENGTH WIDTH HEADING`, a `#` beginning a comment. Raises
  `error`, the calling tool's exception class, if it cannot be read or a line is not a flat."""
  try:
    with open(path) as f:
      lines = f.read().splitlines()
  except OSError as e:
    raise error(f"cannot read the flats {path}: {e}") from e
  flats = []
  for n, line in enumerate(lines, 1):
    words = line.split("#", 1)[0].split()
    if not words:
      continue
    try:
      if len(words) != 5:
        raise ValueError
      flat = Flat(*(float(w) for w in words))
      if flat.length <= 0 or flat.width <= 0:
        raise ValueError
    except ValueError:
      raise error(f"{path}:{n}: a flat is X Y LENGTH WIDTH HEADING, its length and width positive, not "
                  f"{line.strip()!r}") from None
    flats.append(flat)
  return flats
