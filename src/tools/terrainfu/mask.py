"""Make the density mask misc_grass grows grass by, from a terrain map.

The terrain map holds roads (R), woods (G) and rivers (B), as `terrainfu map` writes it. It has no channel
of its own for fields, which are what is left once the roads, woods, rivers and villages (which
`terrainfu map` paints as road) are taken, so the mask is that remainder: grass in every channel.

It needs numpy, scipy and Pillow, as the other image subcommands do.
"""

import sys

import numpy as np

from toolcommon import open_image


class MaskError(ValueError):
  pass


def fields(terrain, margin, front=None, sites=None, size=None):
  """The density of grass over a terrain map's extent, from 0 to 1: 1 in the fields, and 0 on the roads, in the
  villages, under the woods and in the rivers, and for `margin` pixels about them, softened at their edges.

  No man's land, a `front` mask over the same extent as `terrainfu front` draws, grows none: its cratered earth
  takes the grass out as it takes the fields, fading with it. Nor do the clearings and tracks of the gun `sites`, as
  `terrainfu.sites` loads them, over the terrain's extent, `size`, where their crews have trodden it bare.

  The green of the lone trees the terrain map holds between its woods is a few 255ths, which is not a wood.
  """
  from scipy import ndimage

  red, green, blue = terrain[..., 0], terrain[..., 1], terrain[..., 2]

  taken = np.maximum.reduce([np.clip(red * 2.0, 0.0, 1.0), np.clip(blue * 2.0, 0.0, 1.0),
                             np.clip((green - 0.05) * 2.5, 0.0, 1.0)])
  if margin > 0:
    taken = ndimage.maximum_filter(taken, size=2 * margin + 1)

  density = (1.0 - ndimage.gaussian_filter(taken, 0.7)).clip(0.0, 1.0)
  if front is not None:
    from .ground import at_texels
    from toolcommon import smoothstep
    density *= 1.0 - smoothstep(0.02, 0.5, at_texels(front, density.shape[0]))
  if sites:
    from . import sites as gunsites
    xs, ys = gunsites.grid(size, density.shape[0], texels=False)
    clearing, pits, _ = gunsites.layers(sites, xs, ys, terrain, size)
    density *= 1.0 - np.maximum(clearing, pits)
  return density


def mask(terrain_path, output, margin, front_path=None, sites_path=None, size=None):
  from PIL import Image
  from .ground import load_gray
  from . import sites as gunsites

  terrain = np.asarray(open_image(terrain_path, MaskError).convert("RGB"), dtype=np.float64) / 255.0
  sites = gunsites.load(sites_path) if sites_path else None
  density = fields(terrain, margin, load_gray(front_path) if front_path else None, sites, size)
  density = np.rint(density * 255.0).astype(np.uint8)

  Image.fromarray(np.dstack([density] * 3), "RGB").save(output, optimize=True)
  return density


def add_arguments(p):
  p.add_argument("terrain", help="the terrain map: roads R, woods G, rivers B")
  p.add_argument("output", help="the mask to write, grass in every channel")
  p.add_argument("--front", metavar="MASK", help="a front mask, as `terrainfu front` draws, to keep grass out of")
  p.add_argument("--margin", type=int, default=1, help="the pixels kept clear about roads, woods and rivers (default 1)")
  p.add_argument("--sites", metavar="FILE",
                 help="a map's gun sites, X Y ANGLE GUNS to a line, as `terrainfu ground --sites` paints them, to keep grass "
                      "out of their clearings and tracks; it needs --size")
  p.add_argument("--size", type=float, nargs=2, metavar=("X", "Y"), help="the terrain's extent, which --sites needs")


def run(args) -> int:
  from .sites import SitesError
  try:
    if args.sites and not args.size:
      raise MaskError("--sites needs --size, the terrain's extent")
    density = mask(args.terrain, args.output, args.margin, args.front, args.sites, args.size)
  except (MaskError, SitesError, OSError) as e:
    print(f"terrainfu mask: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu mask: wrote {args.output}, {(density > 127).mean():.0%} of it grass", file=sys.stderr)
  return 0
