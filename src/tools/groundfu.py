#!/usr/bin/env python3
"""Paint the ground of a whole terrain into one texture, a mega-map, from its heightmap and scenery map.

The mega-map is stretched once over the terrain, by terrainfu's --texture-span, so it shows no repeat
from any height. Its first texel lies at the terrain's north-west corner, where the heightmap's first
pixel lies, and each texel is coloured by the heightmap and the scenery map at its center.

The farmland preset paints the Western Front: a patchwork of fields, most of them in long strips of
crops, fallow, meadow and ploughed earth, in greens, yellows and browns; wet meadow along the rivers,
dark water in them, forest floor under the woods, pale dirt roads, and bare chalky earth on the steepest
slopes. The scenery map's channels are roads (R), woods (G) and rivers (B), as overlayfu writes them.

No light is painted in: the engine lights the ground, and casts the sun's shadows on it. Colours vary
only gently, from field to field and across the land.

Reading and writing the images needs Pillow, and the rest numpy and scipy.
"""

import argparse
import sys

import numpy as np

PRESETS = {
  # the fields, woods, roads and rivers of the Western Front
  "farmland": {
    "seed": 1918,
    "parcel": 450.0,  # the spacing of the parcels of land, in units
    "strips": 0.75,  # the share of parcels farmed in strips
    "strip_width": (25.0, 90.0),
    "strip_turn": 0.3,  # how far, in radians, a parcel's strips turn from the run of the land's
    "crops_per_parcel": 3,
    "contrast": 0.7,  # how far the crops' colours stand from their mean
    # the crops, as colours and how common they are
    "crops": (
      ((178, 160, 98), 0.17),  # ripe wheat
      ((112, 128, 64), 0.13),  # green wheat
      ((160, 150, 92), 0.10),  # oats and barley
      ((80, 102, 54), 0.09),  # beet and potatoes
      ((100, 124, 66), 0.16),  # meadow
      ((138, 136, 92), 0.11),  # fallow
      ((122, 101, 76), 0.12),  # ploughed loam
      ((150, 133, 106), 0.05),  # ploughed over chalk
      ((92, 118, 72), 0.07),  # clover and lucerne
    ),
    "wet_meadow": (84, 114, 60),
    "forest_floor": (64, 74, 44),
    "road": (186, 176, 150),
    "water": (52, 62, 60),
    "chalk": (164, 156, 132),
    "bare_slope": (24.0, 40.0),  # degrees, from where the earth begins to show to where it is bare
    "variation": 0.06,  # the variation of colour across the land, and half of it from strip to strip
  },
}


class GroundError(ValueError):
  pass


def load_gray(path: str):
  from PIL import Image
  try:
    image = Image.open(path)
    image.load()
  except OSError as e:
    raise GroundError(f"cannot read {path}: {e}") from e
  if image.mode in ("I;16", "I;16L", "I;16B", "I;16N", "I"):
    return np.asarray(image, dtype=np.float64) / 65535.0
  return np.asarray(image.convert("L"), dtype=np.float64) / 255.0


def load_rgb(path: str):
  from PIL import Image
  try:
    image = Image.open(path)
    image.load()
  except OSError as e:
    raise GroundError(f"cannot read {path}: {e}") from e
  return np.asarray(image.convert("RGB"), dtype=np.float32) / 255.0


def at_texels(image, pixels: int):
  """Samples an image whose corner pixels' centers lie on the terrain's corners at the centers of a
  texture's texels, whose edges lie on them, bilinearly."""
  from scipy.ndimage import map_coordinates
  h, w = image.shape[:2]
  rows = (np.arange(pixels) + 0.5) / pixels * (h - 1)
  cols = (np.arange(pixels) + 0.5) / pixels * (w - 1)
  r, c = np.meshgrid(rows.astype(np.float32), cols.astype(np.float32), indexing="ij")
  if image.ndim == 2:
    return map_coordinates(image, (r, c), order=1, mode="nearest").astype(np.float32)
  return np.dstack([map_coordinates(image[..., k], (r, c), order=1, mode="nearest") for k in range(image.shape[2])])


def smoothstep(e0, e1, x):
  t = np.clip((x - e0) / (e1 - e0), 0.0, 1.0)
  return t * t * (3 - 2 * t)


def noise(rng, pixels: int, size: float, wavelength: float):
  """Smooth noise from about -1 to 1, with features about `wavelength` units across."""
  from scipy.ndimage import zoom
  coarse = max(4, int(round(size / wavelength)) + 3)
  field = zoom(rng.standard_normal((coarse, coarse)), pixels / coarse, order=3, grid_mode=True, mode="grid-wrap")
  field = field[:pixels, :pixels]
  return (field / (2.5 * field.std())).astype(np.float32)


class Fields:
  """The fields: parcels of land around jittered points, most of them farmed in strips of one crop each.

  Strips run with the lie of the land, which turns slowly from parcel to parcel. Each parcel grows a few
  crops, and each strip one of them, by a hash of the parcel and the strip. Where a texel straddles the
  edge of a strip or of a parcel, it takes the colours on either side as they cover it, so that the edges
  are smooth rather than stepped.
  """

  def __init__(self, rng, size, preset):
    from scipy.ndimage import gaussian_filter
    self.preset = preset
    self.spacing = preset["parcel"]
    self.lo = (int(np.floor(-size[0] / 2 / self.spacing)) - 2, int(np.floor(-size[1] / 2 / self.spacing)) - 2)
    self.span = (int(np.ceil(size[0] / self.spacing)) + 5, int(np.ceil(size[1] / self.spacing)) + 5)
    shape = (self.span[1], self.span[0])
    self.jitter = rng.uniform(0.1, 0.9, (2,) + shape).astype(np.float32)
    run = gaussian_filter(rng.standard_normal(shape), 2.0, mode="wrap")
    self.angle = run / run.std() * np.pi / 2 + rng.uniform(-1, 1, shape) * preset["strip_turn"]
    self.width = rng.uniform(*preset["strip_width"], shape)
    self.striped = rng.random(shape) < preset["strips"]
    self.phase = rng.random(shape)
    self.tint = rng.uniform(-1, 1, shape).astype(np.float32)
    colours = np.array([c for c, _ in preset["crops"]], dtype=np.float32) / 255.0
    self.colours = colours.mean(axis=0) + preset["contrast"] * (colours - colours.mean(axis=0))
    weights = np.cumsum([w for _, w in preset["crops"]])
    self.grown = np.searchsorted(weights / weights[-1], rng.random((shape[0] * shape[1], preset["crops_per_parcel"])))

  def crop(self, cx, cy, strip):
    """The colour of a strip of a parcel."""
    parcel = cy.astype(np.int64) * self.span[0] + cx
    h = (parcel * 73856093) ^ ((strip + 1000003) * 19349663)
    h = (h ^ (h >> 13)) * 1274126177
    h = (h ^ (h >> 16)) & 0x7fffffff
    crop = self.grown[parcel, h % self.preset["crops_per_parcel"]]
    shade = 1.0 + self.preset["variation"] * (0.5 * ((h >> 17) % 1000 / 500.0 - 1.0) + 0.5 * self.tint[cy, cx])
    return self.colours[crop] * shade[..., None]

  def parcel(self, cx, cy, x, y, texel):
    """The colour of a parcel at each point, its strips' edges smoothed over a texel."""
    theta = self.angle[cy, cx]
    width = self.width[cy, cx]
    along = (x * np.cos(theta) + y * np.sin(theta)) / width + self.phase[cy, cx]
    strip = np.floor(along)
    frac = along - strip
    striped = self.striped[cy, cx]
    strip = np.where(striped, strip, 0).astype(np.int64)
    beside = np.where(frac < 0.5, strip - 1, strip + 1)
    cover = np.where(striped, np.clip(0.5 + np.minimum(frac, 1 - frac) * width / texel, 0.5, 1.0), 1.0)
    return self.crop(cx, cy, strip) * cover[..., None] + self.crop(cx, cy, beside) * (1 - cover[..., None])

  def colour(self, x, y, texel):
    """The colour of the fields at each point, the parcels' edges smoothed over a texel."""
    gx, gy = x / self.spacing, y / self.spacing
    ax, ay = np.floor(gx).astype(np.int32), np.floor(gy).astype(np.int32)
    inf = np.full(x.shape, np.inf, dtype=np.float32)
    best, second = inf, inf.copy()
    best_xy = [np.zeros(x.shape, dtype=np.int32) for _ in range(4)]
    second_xy = [np.zeros(x.shape, dtype=np.int32) for _ in range(4)]
    centers = {}
    for dy in (-1, 0, 1):
      for dx in (-1, 0, 1):
        cx, cy = ax + dx - self.lo[0], ay + dy - self.lo[1]
        px, py = ax + dx + self.jitter[0, cy, cx], ay + dy + self.jitter[1, cy, cx]
        d = (gx - px) ** 2 + (gy - py) ** 2
        nearest, nearer = d < best, d < second
        second = np.where(nearest, best, np.where(nearer, d, second))
        for k, (old, new) in enumerate(zip(best_xy, (cx, cy, px, py))):
          second_xy[k] = np.where(nearest, old, np.where(nearer, new, second_xy[k]))
        for k, new in enumerate((cx, cy, px, py)):
          best_xy[k] = np.where(nearest, new, best_xy[k])
        best = np.where(nearest, d, best)
    # the distance to the edge between the nearest parcel and the next, in units
    (cx1, cy1, px1, py1), (cx2, cy2, px2, py2) = best_xy, second_xy
    apart = np.hypot(px2 - px1, py2 - py1)
    edge = (second - best) / (2 * np.maximum(apart, 1e-6)) * self.spacing
    cover = np.clip(0.5 + edge / texel, 0.5, 1.0)[..., None]
    return self.parcel(cx1, cy1, x, y, texel) * cover + self.parcel(cx2, cy2, x, y, texel) * (1 - cover)


def ground(heights, scenery, size, z_range, pixels: int, preset: dict, seed: int):
  """The mega-map, `pixels` square, as an array of RGB from 0 to 1."""
  rng = np.random.default_rng(seed)
  sx, sy = size
  lo, hi = z_range

  # the texels' centers in the world, rows from the north, painted a band of rows at a time
  xs = (-sx / 2 + (np.arange(pixels) + 0.5) / pixels * sx).astype(np.float32)
  ys = (sy / 2 - (np.arange(pixels) + 0.5) / pixels * sy).astype(np.float32)
  texel = sx / pixels
  farm = Fields(rng, size, preset)
  colour = np.empty((pixels, pixels, 3), dtype=np.float32)
  for row in range(0, pixels, 256):
    x, y = np.meshgrid(xs, ys[row:row + 256])
    colour[row:row + 256] = farm.colour(x, y, texel)

  vary = 1.0 + preset["variation"] * (noise(rng, pixels, max(sx, sy), 1200.0) +
                                      0.5 * noise(rng, pixels, max(sx, sy), 250.0))
  colour *= vary[..., None]

  def paint(where, rgb):
    nonlocal colour
    colour += (np.asarray(rgb, dtype=np.float32) / 255.0 - colour) * where[..., None]

  # the slope of the ground, in degrees
  h, w = heights.shape
  gy, gx = np.gradient(lo + (hi - lo) * heights, sy / (h - 1), sx / (w - 1))
  slope = at_texels(np.degrees(np.arctan(np.hypot(gx, gy))), pixels)
  paint(smoothstep(*preset["bare_slope"], slope) * 0.7, preset["chalk"])
  del slope

  if scenery is not None:
    from scipy.ndimage import gaussian_filter
    scene = at_texels(scenery, pixels)
    roads, woods, rivers = scene[..., 0], scene[..., 1], scene[..., 2]
    banks = np.clip(gaussian_filter(rivers, 20.0 * pixels / sx) * 4.0, 0.0, 1.0)
    paint(banks * 0.8, preset["wet_meadow"])
    # the scenery map keeps its woods off the roads and rivers that cross them, but the forest floor runs
    # on under their edges, so that the water and the roads, painted over it, meet it without a seam
    from scipy.ndimage import maximum_filter
    near = np.maximum(roads, rivers) > 0.02
    woods = np.where(near, maximum_filter(woods, size=7), woods)
    paint(smoothstep(0.3, 0.7, woods) * (0.85 + 0.15 * noise(rng, pixels, max(sx, sy), 60.0)), preset["forest_floor"])
    paint(smoothstep(0.25, 0.75, roads), preset["road"])
    paint(smoothstep(0.25, 0.75, rivers), preset["water"])

  return np.clip(colour, 0.0, 1.0)


def parse_args(argv=None):
  p = argparse.ArgumentParser(
    description="Paint the ground of a whole terrain into one texture, from its heightmap and scenery map.",
    epilog="The texture's first texel lies at the terrain's north-west corner, where the heightmap's first pixel "
           "lies. Stretch it over the terrain with terrainfu --texture-span.")
  p.add_argument("heightmap", help="a grayscale heightmap, 16 or 8 bit")
  p.add_argument("output", help="the JPEG to write")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--scenery", help="a scenery map over the same extent: roads (R), woods (G), rivers (B)")
  p.add_argument("--pixels", type=int, default=4096, help="the texture's width and height (default 4096)")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland", help="the ground's kind (default farmland)")
  p.add_argument("--seed", type=int, help="the random seed (default: the preset's)")
  p.add_argument("--quality", type=int, default=90, help="the JPEG's quality (default 90)")
  return p.parse_args(argv)


def main(argv=None) -> int:
  args = parse_args(argv)
  preset = PRESETS[args.preset]
  seed = preset["seed"] if args.seed is None else args.seed
  try:
    if args.pixels < 16:
      raise GroundError("the texture needs at least 16 pixels across")
    heights = load_gray(args.heightmap)
    scenery = load_rgb(args.scenery) if args.scenery else None
    rgb = ground(heights, scenery, args.size, args.z_range, args.pixels, preset, seed)
    from PIL import Image
    Image.fromarray(np.round(rgb * 255).astype(np.uint8), "RGB").save(args.output, quality=args.quality, optimize=True)
  except (GroundError, OSError) as e:
    print(f"groundfu: {e}", file=sys.stderr)
    return 1
  print(f"groundfu: wrote {args.output}, {args.pixels} x {args.pixels}, {args.preset}, seed {seed}", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
