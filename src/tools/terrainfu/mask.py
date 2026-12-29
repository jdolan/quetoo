"""Make the density mask misc_grass grows grass by, from a terrain map.

The terrain map holds roads (R), woods (G) and rivers (B), as `terrainfu map` writes it. It has no channel
of its own for fields, which are what is left once the roads, woods, rivers and villages (which
`terrainfu map` paints as road) are taken, so the mask is that remainder: grass in every channel.

It needs numpy, scipy and Pillow, as the other image subcommands do.
"""

import sys

import numpy as np

from toolcommon import at_pixels, load_gray, load_rgb, smoothstep


class MaskError(ValueError):
  pass


def fields(terrain, margin, front=None, rails=None):
  """The density of grass over a terrain map's extent, from 0 to 1: 1 in the fields, and 0 on the roads, in the
  villages, under the woods and in the rivers, and for `margin` pixels about them, softened at their edges.

  No man's land, a `front` mask over the same extent as `terrainfu front` draws, grows none: its cratered earth
  takes the grass out as it takes the fields, fading with it.

  A railway, the `rails` lines over the same extent, grows none as a road grows none: its line is as wide as a road's on the map.

  The green of the lone trees the terrain map holds between its woods is a few 255ths, which is not a wood.
  """
  from scipy import ndimage

  red, green, blue = terrain[..., 0], terrain[..., 1], terrain[..., 2]

  taken = np.maximum.reduce([np.clip(red * 2.0, 0.0, 1.0), np.clip(blue * 2.0, 0.0, 1.0),
                             np.clip((green - 0.05) * 2.5, 0.0, 1.0)])
  if rails is not None:
    taken = np.maximum(taken, np.clip(rails * 2.0, 0.0, 1.0))
  if margin > 0:
    taken = ndimage.maximum_filter(taken, size=2 * margin + 1)

  density = (1.0 - ndimage.gaussian_filter(taken, 0.7)).clip(0.0, 1.0)
  if front is not None:
    density *= 1.0 - smoothstep(0.02, 0.5, at_pixels(front, density.shape))
  return density


def mask(terrain_path, output, margin, front_path=None, city_path=None, rails_path=None, size=None):
  from PIL import Image

  terrain = load_rgb(terrain_path, MaskError)
  rails = None
  if rails_path:
    from . import rails as rails_module
    if not size:
      raise MaskError("--rails needs --size, the map's extent in units")
    rails = rails_module.raster(rails_module.read(rails_path, size, MaskError), size, terrain.shape[0], rails_module.GRASS_KEEP)
  density = fields(terrain, margin, load_gray(front_path, MaskError) if front_path else None, rails)
  if city_path:
    density = np.where(at_pixels(load_gray(city_path, MaskError), density.shape) > 0.5, 0.0, density)
  density = np.rint(density * 255.0).astype(np.uint8)

  Image.fromarray(np.dstack([density] * 3), "RGB").save(output, optimize=True)
  return density


def add_arguments(p):
  p.add_argument("terrain", help="the terrain map: roads R, woods G, rivers B")
  p.add_argument("output", help="the mask to write, grass in every channel")
  p.add_argument("--front", metavar="MASK", help="a front mask, as `terrainfu front` draws, to keep grass out of")
  p.add_argument("--city", metavar="MASK", help="a city's mask, white inside it, to keep grass out of: a terraced city's "
                                                 "streets and yards, on whose roofs it would grow")
  p.add_argument("--rails", metavar="FILE", help="a railway, the corners of its `_rails.ent` or its mask, to keep grass off as it is off the roads")
  p.add_argument("--size", type=float, help="the terrain map's extent in units, for --rails")
  p.add_argument("--margin", type=int, default=1, help="the pixels kept clear about roads, woods and rivers (default 1)")


def run(args) -> int:
  try:
    density = mask(args.terrain, args.output, args.margin, args.front, args.city, args.rails, args.size)
  except (MaskError, OSError) as e:
    print(f"terrainfu mask: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu mask: wrote {args.output}, {(density > 127).mean():.0%} of it grass", file=sys.stderr)
  return 0
