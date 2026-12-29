"""Draw a map's first railway as a layer of its layered GIMP file, for the painter to paint on from then on.

`terrainfu railnet` searches out the lines of a map's first railway, and `scenarios/<map>/_rails.ent` is the result. This draws them over
the map as a layer of the .xcf named `rails`, dark and two of the terrain map's pixels wide, as the roads are, to see where the track
runs and what it crosses, and to move: from then on the layer is the railway. `terrainfu xcf` writes it as `<map>-rails.png`, and
`terrainfu railnet --drawn` lays the track along what is painted there. The search is not run again after this, so that what the painter has
done to the layer is not laid over by it.

So this seeds the layer once. It stops where the file has a layer of the name already, which the painter owns, unless `--replace` says to
draw it again from `_rails.ent`, in which the painter's changes to it are lost. `terrainfu xcf` takes a layer into a group by the start of
its name (`forest`, `roads`, `water`, `city`, `front` and `heightmap`), and `rails` starts none of them, so that it never goes into the
heightmap, the terrain map, the city or the front; the woods cleared under the track are cleared from the drawing, by `xcf`. It leaves every
other layer as it is. GIMP 3 reads and writes the file, as it does for `terrainfu detail` and `aerodromes`. The layer lies above all the others.
"""

import os
import sys
import tempfile

import numpy as np

LAYER = "rails"
# the track's colour, and how wide it is drawn, in the terrain map's pixels
COLOUR = (36, 32, 30)
WIDTH = 2.0

# runs inside GIMP, before the layer is laid: stops where the file has a layer of this name, which the painter owns
REFUSE = r'''
if any(layer.get_name().lower() == extra["name"].lower() for layer in image.get_layers()):
  error = (f"the file has a layer {extra['name']} already, which is the painter's from the time that it was first drawn: "
           f"--replace draws it again from the railway, and loses what has been done to it")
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
  p.add_argument("--replace", action="store_true",
                 help="draw the layer again where the file has one, which loses what the painter has done to it (default: stop)")


def run(args) -> int:
  from PIL import Image
  from .rails import read
  from .xcf import GROUPS, XcfError, add_layers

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
    add_layers(args.xcf, args.output, [(args.name, rgba(lines, args.size, pixels[0], args.width))], work,
               remove=(args.name,) if args.replace else (), also="" if args.replace else REFUSE, extra=dict(name=args.name))
    print(f"terrainfu raillayer: wrote {args.output}, with the layer {args.name}: {len(lines)} lines of "
          f"{sum(float(np.hypot(*np.diff(np.asarray(pts), axis=0).T).sum()) for pts in lines) / 1000:.1f} km", file=sys.stderr)
  except (RaillayerError, XcfError, OSError) as e:
    print(f"terrainfu raillayer: {e}", file=sys.stderr)
    return 1
  finally:
    import shutil
    shutil.rmtree(work, ignore_errors=True)
  return 0
