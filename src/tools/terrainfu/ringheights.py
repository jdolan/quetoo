"""Make the heights of the ground beyond a map's edge, the ring, as one 16 bit grayscale PNG of the whole world square.

A map's own heightmap covers its extent, `--size` across and centred on the origin. The ring is the land past it, out to
`--ring-size` across (the world's limit is 65536, and the sky box's walls need room inside it), at `--pixels` across, which is
about 8 units a pixel at 8192 over 64000. It is coarse, rolling land of long wavelengths only, made new, since the noise of
`terrainfu heights` is relative to its extent and cannot continue a map's: it is `--level` and `--relief` of the map's heights.
Or it is a survey's, `--survey`: an elevation model cut over the whole world square, as `terrainfu dem` cuts a map's (`--size` the world's,
the same `--centre` and `--north`, `--pixels` 8192), which is the land as it is, and the ridges and valleys of the map's run on through its edge
as they do in it. The coarse land is then the survey's, and the offset below dies away over a short `--reach`: the survey and the map's heightmap
come from the one model, and differ by little but where the map was changed (an airfield, a dam painted out).
Where the two meet there is no step: the ring is the coarse land plus an offset that dies away from the edge,

    ring(p) = coarse(p) + S(s) * exp(-d / L) + R(s) * exp(-d / E)

with d the distance from the edge and s the nearest point on it. S(s) is the map's own height there, averaged over its outermost
`--band` units, less the coarse land's, smoothed along the edge by `--smooth`; L is `--reach`, so that by three of them the coarse
land is the ring's. R(s) is what is left of the map's height at the edge, its roughness, which dies away over `--edge-reach`, E,
and is exact, so that at the edge the ring is the map's height and there is no step. The inside of the square is the same offset
carried inward from the edge, which nothing reads, and a ground painter may use: the ring is the whole world, and its inside is
only a continuation.

The PNG's z range is `--ring-z-range`, the same that `terrainfu ring` takes. Needs numpy, scipy and Pillow.
"""

import sys

SEED = 1915
WAVELENGTHS = (16000.0, 8000.0, 4000.0, 2000.0, 1000.0)
PERSISTENCE = 0.5


def coarse_land(half: float, pixels: int, seed: int = SEED, wavelengths=WAVELENGTHS, persistence: float = PERSISTENCE):
  """Rolling land over the square of `half` either way, `pixels` across, with zero mean and unit deviation, rows from the north.

  Each octave is value noise on a lattice of its wavelength, laid at a hundredth of the pixels' resolution and interpolated
  bicubically, so that a world of eight thousand pixels a side is a few seconds' work."""
  import numpy as np
  from scipy import ndimage

  rng = np.random.default_rng(seed)
  size = 2.0 * half
  # the working resolution: no finer than the shortest wavelength asks, a quarter of it
  work = int(min(pixels, max(64, size / (min(wavelengths) / 4.0))))
  land = np.zeros((work, work), np.float64)
  amplitude = 1.0
  for wavelength in wavelengths:
    cells = int(np.ceil(size / wavelength)) + 3
    lattice = rng.uniform(-1.0, 1.0, (cells, cells))
    # lattice point k lies at (k - 1) wavelengths from the south-west corner, so that the square lies inside it
    pos = np.linspace(0.0, size / wavelength, work) + 1.0
    rows, cols = np.meshgrid(pos, pos, indexing="ij")
    land += amplitude * ndimage.map_coordinates(lattice, [rows, cols], order=3, mode="nearest")
    amplitude *= persistence
  land = (land - land.mean()) / land.std()
  if work != pixels:
    land = ndimage.zoom(land, pixels / work, order=3, mode="nearest", grid_mode=False)
    land = land[:pixels, :pixels]
    if land.shape != (pixels, pixels):
      land = np.pad(land, ((0, pixels - land.shape[0]), (0, pixels - land.shape[1])), mode="edge")
  return land[::-1].copy()  # the lattice's first row is the south; the image's is the north


def perimeter(h: float, step: float):
  """The points around the square of `h` either way, `step` apart, counterclockwise from its south-west corner, and the
  inward normal at each: arrays of x, y, nx, ny, and the distance along from the start."""
  import numpy as np
  n = max(8, int(round(2 * h / step)))
  t = np.linspace(0.0, 2 * h, n, endpoint=False)
  zero, one = np.zeros(n), np.ones(n)
  x = np.concatenate([-h + t, h * one, h - t, -h * one])
  y = np.concatenate([-h * one, -h + t, h * one, h - t])
  nx = np.concatenate([zero, -one, zero, one])
  ny = np.concatenate([one, zero, -one, zero])
  return x, y, nx, ny, np.arange(len(x)) * (2 * h / n)


def edge_frame(gx, gy, h: float):
  """For points (arrays `gx`, `gy`) about the square of `h` either way: the distance of each from the nearest point of its edge (inside it,
  the distance from the nearest side), its place `u` along the perimeter, from 0 to `8 * h`, counterclockwise from the south-west corner,
  as `perimeter` goes round it, and whether it lies inside the square."""
  import numpy as np

  sx, sy = np.clip(gx, -h, h), np.clip(gy, -h, h)
  distance = np.hypot(gx - sx, gy - sy)
  # points inside the square go to the nearest side: the same offset, carried in from it
  inside_x, inside_y = (np.abs(gx) < h), (np.abs(gy) < h)
  inside_both = inside_x & inside_y
  depth = np.minimum.reduce([h - np.abs(gx), h - np.abs(gy)])
  nearest_x = np.where(h - np.abs(gx) <= h - np.abs(gy), np.sign(gx) * h, gx)
  nearest_y = np.where(h - np.abs(gx) <= h - np.abs(gy), gy, np.sign(gy) * h)
  sx = np.where(inside_both, nearest_x, sx)
  sy = np.where(inside_both, nearest_y, sy)
  distance = np.where(inside_both, depth, distance)
  u = np.where(np.isclose(sy, -h), sx + h,
      np.where(np.isclose(sx, h), 2 * h + sy + h,
      np.where(np.isclose(sy, h), 4 * h + h - sx, 6 * h + h - sy)))
  return distance, u, inside_both


def edge_weight(distance, reach: float, carry: float = 0.0):
  """How much of the edge's roughness is left `distance` units out from it: all of it to `carry`, and past that (1 + x) exp(-x) of x, the
  distance beyond `carry` in `reach`s, which leaves the carry without a crease: it falls to three quarters in one reach, and to a fifth in three."""
  import numpy as np
  x = np.maximum(np.asarray(distance, dtype=np.float64) - carry, 0.0) / reach
  return (1.0 + x) * np.exp(-x)


def ring_heights(inside, size: float, z_range, half: float, pixels: int, ring_z, level: float, relief: float, reach: float,
                 band: float, smooth: float, seed: int = SEED, edge_reach: float = 120.0, edge_carry: float = 0.0, survey=None):
  """The ring's heights as an array of `pixels` square over the world of `half` either way, rows from the north, in units.

  `inside(x, y)` is the map's height in units at arrays of points within its extent, `size` across.

  Out from the edge the ring is the map's height there, its roughness (a valley, a ridge) carried straight on along the edge's normal for
  `edge_carry` units, and then eased into the coarse land by `edge_weight` over about `edge_reach` more: a valley that the map has at its edge
  goes on, and does not close at once in a wall.

  `survey`, if given, is the land's heights in units over the whole world, `pixels` square, rows from the north: the coarse land is that, and
  `level`, `relief` and `seed` are not read."""
  import numpy as np
  from scipy import ndimage

  h = size / 2.0
  coarse = level + relief * coarse_land(half, pixels, seed) if survey is None else np.asarray(survey, dtype=np.float64)
  scale = (pixels - 1) / (2.0 * half)

  def coarse_at(x, y):
    """The coarse land at points, bilinear in its image."""
    px, py = (np.asarray(x) + half) * scale, (half - np.asarray(y)) * scale
    return ndimage.map_coordinates(coarse, [py, px], order=1, mode="nearest")

  # the map's heights about its edge, averaged over the outermost `band`, against the coarse land's there
  step = 8.0
  x, y, nx, ny, along = perimeter(h, step)
  taps = np.linspace(0.0, band, 7)
  inner = np.mean([inside(np.clip(x + nx * t, -h, h), np.clip(y + ny * t, -h, h)) for t in taps], axis=0)
  there = coarse_at(x, y)
  slow = ndimage.gaussian_filter1d(inner - there, smooth / step, mode="wrap")
  rough = inside(x, y) - there - slow

  # each pixel's nearest point on the edge: its distance from it, and its place along the perimeter
  axis = -half + np.arange(pixels) / scale
  gx, gy = np.meshgrid(axis, axis[::-1], indexing="xy")
  distance, u, _ = edge_frame(gx, gy, h)
  at = np.append(along, 8 * h)
  slow_at = np.interp(u, at, np.append(slow, slow[0]))
  rough_at = np.interp(u, at, np.append(rough, rough[0]))
  return coarse + slow_at * np.exp(-distance / reach) + rough_at * edge_weight(distance, edge_reach, edge_carry)


def read_survey(path, z_range, pixels: int, smooth: float, ring_size: float):
  """A survey's PNG (a 16 bit grayscale over `z_range`, the world square with its corner pixels' centres on its corners, as `terrainfu dem` cuts it), as heights in units,
  `pixels` square, smoothed by `smooth` units (a gaussian's deviation) so that the noise that a survey's cells have does not ask the ring for faces."""
  import numpy as np
  from PIL import Image
  from scipy import ndimage
  Image.MAX_IMAGE_PIXELS = None
  lo, hi = z_range
  with Image.open(path) as image:
    peak = 65535.0 if image.mode.startswith("I;16") or image.mode == "I" else 255.0
    land = lo + (hi - lo) * np.asarray(image, dtype=np.float32) / peak
  if land.shape != (pixels, pixels):
    if land.shape[0] != land.shape[1]:
      raise ValueError(f"the survey {path} is not square")
    at = np.linspace(0.0, land.shape[0] - 1.0, pixels)
    land = ndimage.map_coordinates(land, np.meshgrid(at, at, indexing="ij"), order=1).astype(np.float32)
  if smooth > 0.0:
    land = ndimage.gaussian_filter(land, smooth / (ring_size / (pixels - 1)), mode="nearest")
  return land


def add_arguments(p):
  p.add_argument("output", help="the PNG to write: the ring's heights, over the whole world square")
  p.add_argument("--heightmap", required=True, help="the map's heightmap, a grayscale PNG over --size")
  p.add_argument("--size", type=float, required=True, help="the map's extent, in units")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the heights that the map's heightmap stands for, black to white")
  p.add_argument("--ring-size", type=float, default=64000.0, help="the world's extent, which the ring fills (default 64000)")
  p.add_argument("--ring-z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the heights that the ring's PNG stands for: wide enough for the land, which is not clipped but may fail")
  p.add_argument("--pixels", type=int, default=8192, help="the ring's width and height in pixels (default 8192)")
  p.add_argument("--level", type=float, help="the coarse land's mean height (default the mean of the map's edge)")
  p.add_argument("--relief", type=float, help="the coarse land's deviation in units (default the map's)")
  p.add_argument("--reach", type=float, default=2000.0, help="the distance, in units, over which the map's edge height dies away (default 2000)")
  p.add_argument("--band", type=float, default=300.0, help="the outermost units of the map that its edge height is averaged over (default 300)")
  p.add_argument("--smooth", type=float, default=500.0, help="the distance along the edge that its height is smoothed over (default 500)")
  p.add_argument("--edge-reach", type=float, default=120.0,
                 help="the distance beyond the carry over which the edge's roughness dies away: to three quarters in one, and to a fifth in three (default 120)")
  p.add_argument("--edge-carry", type=float, default=0.0,
                 help="the distance, in units, that the edge's roughness is carried straight on out from it before it dies away (default 0)")
  p.add_argument("--seed", type=int, default=SEED, help=f"the random seed (default {SEED})")
  p.add_argument("--survey", help="a survey's heights over the whole world square, cut as `terrainfu dem` cuts a map's, for the coarse land in place of the noise")
  p.add_argument("--survey-z-range", type=float, nargs=2, metavar=("MIN", "MAX"), help="the heights, in units, that the survey's PNG stands for, black to white")
  p.add_argument("--survey-smooth", type=float, default=0.0,
                 help="the deviation, in units, that the survey is smoothed by before it is used: the faces of the ring grow with its detail (default 0)")


def run(args) -> int:
  try:
    import numpy as np
    from PIL import Image
    from scipy import ndimage
  except ImportError as e:
    print(f"terrainfu ring-heights: needs numpy, scipy and Pillow: {e}", file=sys.stderr)
    return 1
  Image.MAX_IMAGE_PIXELS = None
  lo, hi = args.z_range
  rlo, rhi = args.ring_z_range
  if not rlo < rhi or args.ring_size <= args.size or args.pixels < 64:
    print("terrainfu ring-heights: the ring's z range wants MIN < MAX, and its size is more than the map's", file=sys.stderr)
    return 1
  if args.survey and not (args.survey_z_range and args.survey_z_range[0] < args.survey_z_range[1]):
    print("terrainfu ring-heights: --survey wants --survey-z-range MIN MAX, with MIN < MAX", file=sys.stderr)
    return 1
  with Image.open(args.heightmap) as image:
    peak = 65535.0 if image.mode.startswith("I;16") or image.mode == "I" else 255.0
    pixels = np.asarray(image, dtype=np.float64) / peak
  h, w = pixels.shape[:2]
  half_map = args.size / 2.0

  def inside(x, y):
    px, py = (np.asarray(x) + half_map) / args.size * (w - 1), (half_map - np.asarray(y)) / args.size * (h - 1)
    return lo + (hi - lo) * ndimage.map_coordinates(pixels, [py, px], order=1, mode="nearest")

  survey = None
  if args.survey:
    try:
      survey = read_survey(args.survey, args.survey_z_range, args.pixels, args.survey_smooth, args.ring_size)
    except (OSError, ValueError) as e:
      print(f"terrainfu ring-heights: {e}", file=sys.stderr)
      return 1
  edge = np.concatenate([lo + (hi - lo) * pixels[0], lo + (hi - lo) * pixels[-1], lo + (hi - lo) * pixels[:, 0], lo + (hi - lo) * pixels[:, -1]])
  level = float(edge.mean()) if args.level is None else args.level
  relief = float((lo + (hi - lo) * pixels).std()) if args.relief is None else args.relief
  heights = ring_heights(inside, args.size, (lo, hi), args.ring_size / 2.0, args.pixels, (rlo, rhi), level, relief, args.reach,
                         args.band, args.smooth, args.seed, args.edge_reach, args.edge_carry, survey)
  low, high = float(heights.min()), float(heights.max())
  clipped = float(((heights < rlo) | (heights > rhi)).mean())
  scaled = np.clip((heights - rlo) / (rhi - rlo), 0.0, 1.0)
  Image.fromarray(np.round(scaled * 65535.0).astype(np.uint16)).save(args.output)
  print(f"terrainfu ring-heights: wrote {args.output}: {args.pixels} square over {args.ring_size:g} units, "
        f"z {low:.0f} to {high:.0f} ({'the survey' if survey is not None else f'level {level:.0f}, relief {relief:.0f}'}), "
        f"{100 * clipped:.2f}% outside the range", file=sys.stderr)
  return 1 if clipped > 0.001 else 0
