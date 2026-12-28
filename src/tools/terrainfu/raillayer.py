"""Draw a map's railway as a layer of its layered GIMP file, to see there.

`terrainfu railnet` lays the lines, and `scenarios/<map>/_rails.ent` is their source. This draws them over the map as a layer of
the .xcf named `rails`, dark and two of the terrain map's pixels wide, as the roads are: a picture beside the roads and the woods, for
the painter to see where the track runs and what it crosses.

The layer is for looking at, and nothing reads it. `terrainfu xcf` takes a layer into a group by the start of its name (`forest`,
`roads`, `water`, `city`, `front` and `heightmap`), and `rails` starts none of them, so that it never goes into the heightmap, the
terrain map, the city or the front; the woods cleared under the track are cleared from the `_rails.ent`, by `xcf --rails`. Run again,
this replaces the layer and leaves every other layer as it is. GIMP 3 reads and writes the file, as it does for `terrainfu detail` and
`aerodromes`. The layer lies above all the others.
"""

import os
import sys
import tempfile

import numpy as np

LAYER = "rails"
# the track's colour, and how wide it is drawn, in the terrain map's pixels
COLOUR = (36, 32, 30)
WIDTH = 2.0

# runs inside GIMP: takes the layer of this name out of the file, if it holds one, lays the new one above all the others, and
# saves; the raw file holds the layer's pixels as 8 bit RGBA, and its size must be the image's
APPLY_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
gi.require_version("Gegl", "0.4")
from gi.repository import Gegl, Gimp, Gio

work, source, out, name = (os.environ["RAILLAYER_" + k] for k in ("WORK", "XCF", "OUT", "NAME"))
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(source))
w, h = image.get_width(), image.get_height()
expected = tuple(int(v) for v in os.environ["RAILLAYER_PIXELS"].split(","))
if (w, h) != expected:
  open(os.path.join(work, "error"), "w").write(f"the image is {w} x {h} pixels, not {expected[0]} x {expected[1]}")
  open(os.path.join(work, "done"), "w").write("done")
  Gimp.quit()
else:
  for layer in image.get_layers():
    if layer.get_name() == name:
      image.remove_layer(layer)
  layer = Gimp.Layer.new(image, name, w, h, Gimp.ImageType.RGBA_IMAGE, 100.0, Gimp.LayerMode.NORMAL)
  image.insert_layer(layer, None, 0)
  buffer = layer.get_buffer()
  buffer.set(Gegl.Rectangle.new(0, 0, w, h), "R'G'B'A u8", open(os.path.join(work, "rails.raw"), "rb").read())
  buffer.flush()
  Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, Gio.File.new_for_path(out), None)
  open(os.path.join(work, "done"), "w").write("done")
  Gimp.quit()
'''


class RaillayerError(ValueError):
  pass


def rgba(lines, size: float, pixels: int, width: float = WIDTH, colour=COLOUR):
  """The layer's raw RGBA bytes: `colour`, as opaque as the lines drawn `width` pixels wide over `size` units, `pixels` across."""
  from .rails import raster
  drawn = raster(lines, size, pixels, width)
  out = np.zeros((pixels, pixels, 4), dtype=np.uint8)
  out[..., :3] = colour
  out[..., 3] = np.round(np.clip(drawn, 0.0, 1.0) * 255).astype(np.uint8)
  return out


def add_arguments(p):
  p.add_argument("xcf", help="the layered GIMP file")
  p.add_argument("output", help="the .xcf to write, which may be the one read")
  p.add_argument("--rails", required=True, metavar="ENT", help="the railway, scenarios/<map>/_rails.ent")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--like", required=True, metavar="PNG",
                 help="an image of the map's export, such as <map>-terrain.png, whose size the layer takes: the file's own")
  p.add_argument("--width", type=float, default=WIDTH, help=f"the line's width, in pixels (default {WIDTH:g})")
  p.add_argument("--name", default=LAYER, help=f"the layer's name (default {LAYER}); it must start no group's name")


def run(args) -> int:
  from PIL import Image
  from .rails import read
  from .xcf import GROUPS, run_gimp

  if args.name.lower().startswith(GROUPS):
    print(f"terrainfu raillayer: a layer named {args.name} would be taken into a group by `terrainfu xcf`", file=sys.stderr)
    return 1
  if not os.path.isfile(args.xcf):
    print(f"terrainfu raillayer: no such file: {args.xcf}", file=sys.stderr)
    return 1
  work = tempfile.mkdtemp(prefix="terrainfu-raillayer-")
  try:
    with Image.open(args.like) as like:
      pixels = like.size
    if pixels[0] != pixels[1]:
      raise RaillayerError(f"{args.like} is {pixels[0]} x {pixels[1]} pixels: the terrain is square")
    lines = read(args.rails, args.size, RaillayerError)
    drawn = rgba(lines, args.size, pixels[0], args.width)
    drawn.tofile(os.path.join(work, "rails.raw"))
    del drawn
    run_gimp(APPLY_SCRIPT, dict(RAILLAYER_WORK=work, RAILLAYER_XCF=os.path.abspath(args.xcf), RAILLAYER_OUT=os.path.abspath(args.output),
                                RAILLAYER_NAME=args.name, RAILLAYER_PIXELS=f"{pixels[0]},{pixels[1]}"), work, 1800)
    if os.path.exists(os.path.join(work, "error")):
      with open(os.path.join(work, "error")) as f:
        raise RaillayerError(f.read())
    print(f"terrainfu raillayer: wrote {args.output}, with the layer {args.name}: {len(lines)} lines of "
          f"{sum(float(np.hypot(*np.diff(np.asarray(pts), axis=0).T).sum()) for pts in lines) / 1000:.1f} km", file=sys.stderr)
  except (RaillayerError, OSError) as e:
    print(f"terrainfu raillayer: {e}", file=sys.stderr)
    return 1
  finally:
    import shutil
    shutil.rmtree(work, ignore_errors=True)
  return 0
