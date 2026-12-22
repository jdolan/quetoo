"""Pack a map's source images into one layered GIMP file, as `terrainfu xcf` reads one, so that a map made from images
can be painted on in GIMP from then on.

The layers are laid out as Verdun's, each over transparency, top to bottom: `forest` in green, as opaque as the
terrain map's green, so that thin woods stay thin; `roads` in red and `water` in blue, as its red and blue; `city` in
yellow, where the city mask is; `front` in brown, where the front's mask is a half or more, the shelled ground as it
shows from the air, which `terrainfu xcf` fades out again beyond it; and `heightmap`, opaque gray. So `terrainfu xcf`
gives back the images it was packed from: the terrain map and city mask as they were, the heightmap as it was to its
last bit, given --heightmap-pixels of its size and no smoothing, and the front's mask as it was drawn, to within a
level or two where its edges curve.

The file is the size of the terrain map, which the other masks are scaled to, and holds 16 bits a channel when the
heightmap does, so that the ground has no terraces. A heightmap smaller by a whole number of times is repeated, each
pixel a block, so that the means of the blocks give it back. GIMP writes the file: GIMP 3 must be installed, as for
`terrainfu xcf`.
"""

import os
import shutil
import sys
import tempfile

from .xcf import run_gimp

# the layers, top to bottom, as Verdun's are laid out, and the colour each is painted in
LAYERS = (("forest", (0, 255, 0)), ("roads", (255, 0, 0)), ("city", (255, 255, 0)), ("water", (0, 0, 255)),
          ("front", (144, 94, 0)), ("heightmap", None))

GIMP_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
gi.require_version("Gegl", "0.4")
from gi.repository import Gegl, Gimp, Gio

directory, output = os.environ["TERRAINFU_IN"], os.environ["TERRAINFU_XCF"]
width, height, bits = (int(n) for n in os.environ["TERRAINFU_SIZE"].split())
names = os.environ["TERRAINFU_LAYERS"].split(",")
precision = Gimp.Precision.U16_NON_LINEAR if bits == 16 else Gimp.Precision.U8_NON_LINEAR
image = Gimp.Image.new_with_precision(width, height, Gimp.ImageBaseType.RGB, precision)
image.set_resolution(300.0, 300.0)
for position, name in enumerate(names):
  layer = Gimp.Layer.new(image, name, width, height, Gimp.ImageType.RGBA_IMAGE, 100.0, Gimp.LayerMode.NORMAL)
  image.insert_layer(layer, None, position)
  with open(os.path.join(directory, name + ".rgba"), "rb") as f:
    data = f.read()
  buffer = layer.get_buffer()
  buffer.set(Gegl.Rectangle.new(0, 0, width, height), "R'G'B'A u%d" % bits, data)
  buffer.flush()
  layer.update(0, 0, width, height)
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, Gio.File.new_for_path(output), None)
with open(os.path.join(directory, "done"), "w") as f:
  f.write("done")
Gimp.quit()
'''


class PackError(ValueError):
  pass


def scaled(values, pixels: int, smooth: bool):
  """A square array of floats at `pixels`: repeated when it is smaller by a whole number of times, else resampled,
  smoothly or to the nearest pixel."""
  import numpy as np
  from PIL import Image
  n = values.shape[0]
  if values.shape[0] != values.shape[1]:
    raise PackError(f"an image of {values.shape[1]} x {values.shape[0]} is not square")
  if n == pixels:
    return values
  if pixels % n == 0:
    k = pixels // n
    return np.repeat(np.repeat(values, k, axis=0), k, axis=1)
  resample = Image.BILINEAR if smooth else Image.NEAREST
  return np.asarray(Image.fromarray(values.astype(np.float32), "F").resize((pixels, pixels), resample), np.float64)


def layers(heightmap, terrain, city=None, front=None, bits: int = 16) -> dict:
  """Each layer's RGBA, {name: array of `bits`}, at the terrain map's size, from the images as floats from 0 to 1:
  `heightmap` gray, `terrain` RGB, and `city` and `front` gray, or None for an empty layer."""
  import numpy as np
  pixels = terrain.shape[0]
  if terrain.shape[0] != terrain.shape[1]:
    raise PackError(f"the terrain map's {terrain.shape[1]} x {terrain.shape[0]} pixels are not square")
  top = (1 << bits) - 1
  dtype = np.uint16 if bits == 16 else np.uint8
  opacity = {
    "forest": terrain[..., 1],
    "roads": terrain[..., 0],
    "water": terrain[..., 2],
    "city": (scaled(city, pixels, False) >= 0.5).astype(np.float64) if city is not None else np.zeros((pixels, pixels)),
    "front": (scaled(front, pixels, True) >= 0.5).astype(np.float64) if front is not None else np.zeros((pixels, pixels)),
  }
  out = {}
  for name, colour in LAYERS:
    rgba = np.empty((pixels, pixels, 4), np.float64)
    if colour is None:
      gray = scaled(heightmap, pixels, True)
      rgba[..., :3] = gray[..., None]
      rgba[..., 3] = 1.0
    else:
      rgba[..., :3] = np.asarray(colour, np.float64) / 255.0
      rgba[..., 3] = opacity[name]
    out[name] = np.round(np.clip(rgba, 0.0, 1.0) * top).astype(dtype)
  return out


def load_gray(path):
  """A grayscale image as floats from 0 to 1, of 8 or 16 bits, and its bits."""
  import numpy as np
  from PIL import Image
  image = Image.open(path)
  if image.mode in ("I;16", "I;16B", "I;16L", "I"):
    return np.asarray(image, np.float64) / 65535.0, 16
  return np.asarray(image.convert("L"), np.float64) / 255.0, 8


def add_arguments(p):
  p.add_argument("xcf", help="the layered GIMP file to write")
  p.add_argument("--heightmap", required=True, help="the heightmap, a grayscale PNG of 8 or 16 bits")
  p.add_argument("--terrain", required=True, help="the terrain map, of roads (R), woods (G) and rivers (B), whose "
                                                  "size the file takes")
  p.add_argument("--city", help="the city mask, as sceneryfu's --city reads it (default: an empty city layer)")
  p.add_argument("--front", help="the front's mask, as `terrainfu front` draws it (default: an empty front layer)")
  p.add_argument("--bits", type=int, choices=(8, 16),
                 help="the file's bits a channel (default 16 for a heightmap of 16 bits, else 8)")


def run(args) -> int:
  import numpy as np
  from PIL import Image
  try:
    heightmap, height_bits = load_gray(args.heightmap)
    terrain = np.asarray(Image.open(args.terrain).convert("RGB"), np.float64) / 255.0
    city = load_gray(args.city)[0] if args.city else None
    front = load_gray(args.front)[0] if args.front else None
    bits = args.bits or height_bits
    made = layers(heightmap, terrain, city, front, bits)
  except (PackError, OSError) as e:
    print(f"terrainfu pack: {e}", file=sys.stderr)
    return 1
  pixels = terrain.shape[0]
  directory = tempfile.mkdtemp(prefix="terrainfu-pack-")
  try:
    for name, rgba in made.items():
      with open(os.path.join(directory, name + ".rgba"), "wb") as f:
        f.write(rgba.tobytes())
    output = os.path.abspath(args.xcf)
    run_gimp(GIMP_SCRIPT, dict(TERRAINFU_IN=directory, TERRAINFU_XCF=output, TERRAINFU_SIZE=f"{pixels} {pixels} {bits}",
                               TERRAINFU_LAYERS=",".join(name for name, _ in LAYERS)), directory)
  finally:
    shutil.rmtree(directory, ignore_errors=True)
  print(f"terrainfu pack: wrote {args.xcf}, {pixels} x {pixels} of {bits} bits, layers "
        f"{', '.join(name for name, _ in LAYERS)}", file=sys.stderr)
  return 0
