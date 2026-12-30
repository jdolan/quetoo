"""terrainfu railshift: a railway's lines moved sideways to where their earthworks are least.

`terrainfu railnet` finds a line on the ground smoothed over 30 units, and the cuttings and banks that `terrainfu railgrade` then needs come from
the relief that is finer than that. A surveyor walks the line sideways, a few tens of units either way, to where the ground serves it better.
This does so for each line, on the heightmap at its own resolution: it lays the profile of least earthwork along the line, and swings the line
sideways, about the place where the profile is farthest from the ground, for as long as the earthwork is less. The ends move with it, along the
line's normal, or stay where they are (`--end-taper`); on built ground, where a band is painted and houses stand, it may move a little (`--city`,
`--built-reach`); it keeps its curves no tighter than the line's radius (`railnet.ease`), and off the ground that `railnet` keeps lines off, and off
roads that it did not cross before.

It writes the lines as points, `{"lines": [[[x, y], ...], ...]}`, which `terrainfu railnet --drawn` lays the track along and `raillayer` draws, as a
surveyed line is: its heights are the heightmap's as it is made without grading, so run it over images that were made so.
"""
import json
import sys

import numpy as np

from . import railgrade, railnet
from .terrainmap import TerrainMapError

REACH = 60.0  # units either side of the line that it may move
WORKERS = 8  # processes that measure the swings of a place, which is most of the time
SWEEPS = 80  # the most swings
END_TAPER = 0.0  # units over which a swing dies away before an end, which then stays where it is (none: the ends move too, within the reach)
BUILT_REACH = 10.0  # how far a line may move on built ground (`--city`): where a painted band or houses stand, a few units is all that they allow
PEAKS = 4  # the farthest places tried in turn, until a swing about one serves
PEAK_APART = 150.0  # units between them
WIDTHS = (100.0, 200.0, 400.0)  # the swings' widths along the line, in units
AMOUNTS = (-48.0, -36.0, -24.0, -12.0, -6.0, 6.0, 12.0, 24.0, 36.0, 48.0)  # how far each swings it
SCORE_EARTH = 800.0  # square units of earth that count for a unit of the deepest departure
CROSSING_ANGLE = 55.0


class ShiftError(TerrainMapError):
  pass


def normals(pts):
  d = np.gradient(pts, axis=0)
  d /= np.maximum(np.hypot(d[:, 0], d[:, 1]), 1e-9)[:, None]
  return np.column_stack((-d[:, 1], d[:, 0]))


def cells(ground, pts):
  """The rows and columns of the work grid's cells that `pts` stand in."""
  return (np.clip(np.round((ground.size / 2 - pts[:, 1]) / ground.cell).astype(int), 0, ground.n - 1),
          np.clip(np.round((pts[:, 0] + ground.size / 2) / ground.cell).astype(int), 0, ground.n - 1))


def measure(ground, path, step=railnet.STEP):
  """What the earthwork of a path would be: (deepest departure, its earth, deepest cutting, highest bank), by the profile of least earthwork, as
  `railgrade` lays it, or None where there is none."""
  pts = railnet.resample(path, step)
  seg = float(np.hypot(*np.diff(pts, axis=0).T).sum() / (len(pts) - 1))
  g = ground.height(pts)
  try:
    z = railgrade.profile(g, seg, slack=1.0)
  except railgrade.GradeError:
    return None
  d = z - g
  return float(np.abs(d).max()), float(np.abs(d).sum() * seg), float(-d.min()), float(d.max())


def score(m):
  """What a measure is worth, the less the better: the deepest departure, and the earth moved at SCORE_EARTH square units to the unit."""
  return m[0] + m[1] / SCORE_EARTH


def crossings(ground, path):
  """The roads that a path crosses, as (angle) each, and the units of it that run along a road."""
  line = railnet.Line("x", 0, [tuple(p) for p in path[:2]])
  route = railnet.Route(line, drawn=True)
  route.points = [tuple(p) for p in path]
  railnet.analyse(ground, route, railnet.radii(np.asarray(path)))
  return [c[2] for c in route.crossings], route.along_road


# what a worker has of the job, set before it is forked and read there: the line's own functions, which are not passed through a pipe
_job = {}


def _try(o):
  """One swing laid and measured, in a worker: (its measure, its path), or None where it is not allowed or has no profile."""
  path = _job["lay"](o)
  m = measure(_job["ground"], path)
  if m is None or not _job["allowed"](path):
    return None
  return m, path


def bump(t):
  """A raised cosine, 1 at t = 0 and 0 from |t| = 1 on."""
  return np.where(np.abs(t) < 1.0, np.cos(np.pi * t / 2.0) ** 2, 0.0)


def shift_line(ground, line, reach=REACH, radius=railnet.MIN_RADIUS, say=None, end_taper=None, built=None, built_reach=BUILT_REACH):
  """One line moved: (the new points, its measure before, its measure after). `line` is an array of (x, y). `say` is told each improvement.

  The line is carried by an offset at each station of its own, along its normal, and the offsets are put right one place at a time, as a surveyor
  would: a swing of the line of some width sideways about the place where its profile is farthest from the ground, kept if the score is less.

  The ends move with the rest, sideways along the map's edge and at a railhead in open country, unless `end_taper` (default END_TAPER) is more than
  0, the length over which a swing dies away before an end, which then stays where it is. `built`, a function of points that says which stand on
  built ground, limits the line to `built_reach` of where it was there."""
  if end_taper is None:
    end_taper = END_TAPER
  base = railnet.resample(line, railnet.STEP)
  n = normals(base)
  count = len(base)
  none = np.zeros(count)
  reach_at = np.full(count, float(reach))
  if built is not None:
    reach_at = np.where(built(base), min(built_reach, reach), reach_at)
  at = np.arange(count) * railnet.STEP
  taper = np.clip(np.minimum(at, at[-1] - at) / end_taper, 0.0, 1.0) if end_taper > 0 else np.ones(count)

  def lay(o):
    eased, _ = railnet.ease(base + n * o[:, None], radius)
    return eased

  original = lay(none)
  before = measure(ground, original)
  if before is None:
    raise ShiftError("the line cannot be graded as it is")

  # what a station may stand on: the ground that the line keeps off, but where it stood on it, and not the edge
  shut = ground.forbidden | ground.water | ground.wall
  from scipy.ndimage import binary_dilation
  mark = np.zeros_like(shut)
  rows, cols = cells(ground, original)
  mark[rows, cols] = shut[rows, cols]
  shut_at_first = binary_dilation(mark, iterations=2) & shut  # the ground that it stood on that it should have kept off, and a cell about
  start = crossings(ground, original)
  if built is not None:
    from scipy.spatial import cKDTree
    tree = cKDTree(railnet.resample(original, 2.0))

  def allowed(path):
    """A path is allowed where it stands on nothing that the original did not, and crosses no more roads, nor more obliquely, nor runs along one."""
    r, c = cells(ground, path)
    if (shut[r, c] & ~shut_at_first[r, c]).any():
      return False
    if built is not None:
      # on built ground, no farther from the original than built_reach (a little over, for the easing)
      on = built(path)
      if on.any() and (tree.query(path[on])[0] > built_reach + 2.0).any():
        return False
    angles, along = crossings(ground, path)
    return (len(angles) <= len(start[0]) and sum(a < CROSSING_ANGLE for a in angles) <= sum(a < CROSSING_ANGLE for a in start[0])
            and along <= start[1] + 1e-6)

  # the workers that measure the swings of a place are forked here, and have the ground as it is
  _job.update(lay=lay, allowed=allowed, ground=ground)
  pool = None
  if WORKERS > 1:
    import multiprocessing
    import warnings
    with warnings.catch_warnings():
      warnings.simplefilter("ignore", DeprecationWarning)
      pool = multiprocessing.get_context("fork").Pool(WORKERS)
  try:
    if say:
      say(f"swinging: deepest departure {before[0]:.2f}, earth {before[1]:.0f}")
    _, after, path = swing(pool, ground, base, count, taper, reach_at, none, before, original, say)
  finally:
    if pool:
      pool.terminate()
  return path, before, after


def swing(pool, ground, base, count, taper, reach, best_o, best_m, best_path, say):
  """The offsets put right a place at a time: a swing of the offsets about a station where the profile is far from the ground, the farthest first,
  kept if the score is less. Returns what the best offsets are, their measure and their path."""
  for sweep in range(SWEEPS):
    pts = railnet.resample(best_path, railnet.STEP)
    step = float(np.hypot(*np.diff(pts, axis=0).T).sum() / (len(pts) - 1))
    on = ground.height(pts)
    d = np.abs(railgrade.profile(on, step, slack=1.0) - on)
    peaks = []
    for i in np.argsort(-d):
      if all(abs(int(i) - j) * step >= PEAK_APART for j in peaks):
        peaks.append(int(i))
      if len(peaks) == PEAKS:
        break
    tried = None
    for worst in peaks:
      # the base's station nearest to the path's
      centre = int(np.argmin(np.hypot(*(base - pts[worst]).T)))
      swings = []
      for width in WIDTHS:
        for shift in range(centre - int(width / railnet.STEP), centre + int(width / railnet.STEP) + 1, max(1, int(width / 4 / railnet.STEP))):
          for amount in AMOUNTS:
            o = np.clip(best_o + amount * taper * bump((np.arange(count) - shift) * railnet.STEP / width), -reach, reach)
            if not np.array_equal(o, best_o):
              swings.append(o)
      for o, found in zip(swings, pool.map(_try, swings, chunksize=2) if pool else map(_try, swings)):
        if found is not None and score(found[0]) < score(best_m) - 1e-6 and (tried is None or score(found[0]) < tried[0]):
          tried = (score(found[0]), o, found[0], found[1])
      if tried is not None:
        break
    if tried is None:
      break
    best_o, best_m, best_path = tried[1], tried[2], tried[3]
    if say:
      say(f"swing {sweep + 1}: deepest departure {best_m[0]:.2f}, earth {best_m[1]:.0f} (cut {best_m[2]:.1f}, bank {best_m[3]:.1f})")
  return best_o, best_m, best_path


def built_ground(path, size):
  """A function of points that says which stand on the built ground of the mask at `path`, which covers `size` units (its pixels' centres at the corners')."""
  from PIL import Image
  try:
    with Image.open(path) as image:
      mask = np.asarray(image.convert("L")) > 127
  except OSError as e:
    raise ShiftError(f"{path}: {e}") from e
  rows, cols = mask.shape

  def built(pts):
    pts = np.asarray(pts)
    r = np.clip(np.round((size / 2 - pts[:, 1]) / size * (rows - 1)).astype(int), 0, rows - 1)
    c = np.clip(np.round((pts[:, 0] + size / 2) / size * (cols - 1)).astype(int), 0, cols - 1)
    return mask[r, c]

  return built


def read_lines(path, size):
  from . import rails
  return rails.read(path, size, ShiftError)


def add_arguments(p):
  p.add_argument("name", help="the map's name, which its images are named for")
  p.add_argument("--lines", required=True, metavar="FILE", help="the lines to move: a `_rails.ent`, or points as JSON (`terrainfu railnet --drawn`'s)")
  p.add_argument("--images", required=True, metavar="DIR", help="the folder of the map's images, made without grading: <name>-terrain.png, -heightmap.png, -front.png")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("LOW", "HIGH"), help="the heights that the heightmap's black and white stand for")
  p.add_argument("--aerodromes", metavar="ENT", help="the scenario part that holds the fields, which the lines keep off")
  p.add_argument("--keep-off", nargs="*", default=[], metavar="ENT", help="scenario parts whose entities the lines keep clear of: guns, nests")
  p.add_argument("--village-spur", type=float, default=300.0, help="as railnet's: dead ends shorter than this make no village")
  p.add_argument("--cell", type=float, default=railnet.CELL, help=f"the work grid's cell, in units (default {railnet.CELL:g})")
  p.add_argument("--reach", type=float, default=REACH, help=f"how far either side of a line it may move (default {REACH:g})")
  p.add_argument("--radius", type=float, default=railnet.MIN_RADIUS, help=f"the tightest curve a line may have (default {railnet.MIN_RADIUS:g})")
  p.add_argument("--end-taper", type=float, default=END_TAPER, metavar="UNITS",
                 help="a swing dies away over this many units before an end, which then stays where it is: a station, a tunnel's mouth (default: the ends move too)")
  p.add_argument("--city", metavar="PNG", help="a mask of the built ground, over --size, white where a painted band or houses stand (the city layer, <name>-city.png)")
  p.add_argument("--built-reach", type=float, default=BUILT_REACH,
                 help=f"how far a line may move on that ground (default {BUILT_REACH:g}), where it may move --reach elsewhere")
  p.add_argument("-o", "--output", required=True, metavar="JSON", help="writes the lines as points")


def run(args) -> int:
  args.map, args.buildings, args.graded = None, None, False
  try:
    lines = read_lines(args.lines, args.size)
    ground = railnet.build_ground(args, exact=True)
    built = built_ground(args.city, args.size) if args.city else None
    out, said = [], []
    for k, line in enumerate(lines, 1):
      moved, before, after = shift_line(ground, line, args.reach, radius=args.radius, end_taper=args.end_taper, built=built, built_reach=args.built_reach,
                                        say=lambda text, k=k: print(f"terrainfu railshift: line {k}: {text}", file=sys.stderr))
      out.append(moved)
      said.append((before, after))
      print(f"terrainfu railshift: line {k}: deepest departure {before[0]:.2f} to {after[0]:.2f} units, earth {before[1]:.0f} to {after[1]:.0f}, "
            f"deepest cutting {before[2]:.1f} to {after[2]:.1f}, highest bank {before[3]:.1f} to {after[3]:.1f}", file=sys.stderr)
    head = (f"// {args.name}'s railways, moved sideways, no more than {args.reach:g} units, to where their earthworks are least (`terrainfu railshift`), "
            f"over the heightmap as it is made without grading. The lines are points, as `terrainfu railnet --drawn` takes them.\n")
    for k, (before, after) in enumerate(said, 1):
      head += (f"// line {k}: the least deepest departure of a profile from the ground {before[0]:.1f} to {after[0]:.1f}, "
               f"deepest cutting {before[2]:.1f} to {after[2]:.1f} and highest bank {before[3]:.1f} to {after[3]:.1f}\n")
    body = json.dumps({"lines": [[[round(float(x), 1), round(float(y), 1)] for x, y in pts] for pts in out]})
    with open(args.output, "w", encoding="utf-8") as f:
      f.write(head + body + "\n")
  except (TerrainMapError, OSError) as e:
    print(f"terrainfu railshift: {e}", file=sys.stderr)
    return 1
  return 0
