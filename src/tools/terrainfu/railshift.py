"""terrainfu railshift: a railway's lines moved sideways to where their earthworks are least.

`terrainfu railnet` finds a line on the ground smoothed over 30 units, and the cuttings and banks that `terrainfu railgrade` then needs come from
the relief that is finer than that. A surveyor walks the line sideways, a few tens of units either way, to where the ground serves it better.
This does so for each line, on the heightmap at its own resolution: it lays the profile of least earthwork along the line, and moves the line, at each
station, to the offset whose ground is nearest that profile, by dynamic programming over the offsets of a lattice with a penalty for each sideways
step, and again with the new line's profile, for as long as the earthwork is less. The ends move with it, along the line's normal, or stay where they are
(`--end-taper`); on built ground, where a band is painted and houses stand, it may move a little (`--city`, `--built-reach`); it keeps its curves no tighter
than the line's radius (`railnet.ease`), and off the ground that `railnet` keeps lines off, and off roads that it did not cross before.

It writes the lines as points, `{"lines": [[[x, y], ...], ...]}`, which `terrainfu railnet --drawn` lays the track along and `raillayer` draws, as a
surveyed line is: its heights are the heightmap's as it is made without grading, so run it over images that were made so.
"""
import json
import math
import sys

import numpy as np

from . import railgrade, railnet
from .terrainmap import TerrainMapError

REACH = 60.0  # units either side of the line that it may move
OFFSET = 3.0  # the lattice's spacing across, a half of the heightmap's texels or so
MOST_STEP = 2  # the most the offset moves between two stations, in lattice steps
ROUNDS = 6
WORKERS = 8  # processes that measure the swings of a place, which is most of the time
STARTS = 3  # the lines that the swings begin from: the best that each penalty made, and the line as it was
SWEEPS = 80  # the most swings
END_TAPER = 0.0  # units over which a swing dies away before an end, which then stays where it is (none: the ends move too, within the reach)
BUILT_REACH = 10.0  # how far a line may move on built ground (`--city`): where a painted band or houses stand, a few units is all that they allow
PEAKS = 4  # the farthest places tried in turn, until a swing about one serves
PEAK_APART = 150.0  # units between them
WIDTHS = (100.0, 200.0, 400.0)  # the swings' widths along the line, in units
AMOUNTS = (-48.0, -36.0, -24.0, -12.0, -6.0, 6.0, 12.0, 24.0, 36.0, 48.0)  # how far each swings it
SCORE_EARTH = 800.0  # square units of earth that count for a unit of the deepest departure
PENALTIES = (0.4, 0.1, 0.02)  # square units of departure that a unit of sideways step squared costs, tried in turn
ROAD_PENALTY = 6.0  # square units for a station on a road that the line was not on
GAIN = 0.02  # the least that the deepest departure must fall by, in units, to count as less
CROSSING_ANGLE = 55.0


class ShiftError(TerrainMapError):
  pass


def normals(pts):
  d = np.gradient(pts, axis=0)
  d /= np.maximum(np.hypot(d[:, 0], d[:, 1]), 1e-9)[:, None]
  return np.column_stack((-d[:, 1], d[:, 0]))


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


def shift_line(ground, line, reach=REACH, offset=OFFSET, radius=railnet.MIN_RADIUS, say=None, end_taper=None, built=None, built_reach=BUILT_REACH):
  """One line moved: (the new points, its measure before, its measure after). `line` is an array of (x, y). `say` is told each improvement.

  The line is carried by an offset at each station of its own, from its ends, which stay where they are; the offsets are put right, first at
  every station at once, by dynamic programming over a lattice of offsets, and then by moving one place at a time, as a surveyor would: a swing
  of the line of some width sideways about the place where its profile is farthest from the ground, kept if the earthwork is less by `score`.

  `end_taper` (default END_TAPER) is the length over which a swing dies away before an end, which stays where it is if it is any. `built`, a
  function of points that says which stand on built ground, limits the line to `built_reach` of where it was there."""
  if end_taper is None:
    end_taper = END_TAPER
  base = railnet.resample(line, railnet.STEP)
  n = normals(base)
  offsets = np.arange(-reach, reach + offset / 2, offset)
  k0 = int(np.argmin(np.abs(offsets)))
  count = len(base)
  q = base[:, None, :] + n[:, None, :] * offsets[None, :, None]
  heights = ground.height(q.reshape(-1, 2)).reshape(count, len(offsets))

  # what a station may stand on: the ground that the line keeps off, but where it stood on it, and not the edge
  rows = np.clip(np.round((ground.size / 2 - q[..., 1]) / ground.cell).astype(int), 0, ground.n - 1)
  cols = np.clip(np.round((q[..., 0] + ground.size / 2) / ground.cell).astype(int), 0, ground.n - 1)
  barred = ground.forbidden[rows, cols] & ~ground.forbidden[rows[:, k0], cols[:, k0]][:, None]
  barred |= ground.water[rows, cols]
  barred |= ground.wall[rows, cols]
  road = ground.road[rows, cols] & ~ground.road[rows[:, k0], cols[:, k0]][:, None]
  # built ground: the line was drawn there, and its bed and its band are painted, and houses stand beside it: it may move a little, and no more
  reach_at = np.full(count, float(reach))
  if built is not None:
    where = built(q.reshape(-1, 2)).reshape(count, len(offsets))
    barred |= where & (np.abs(offsets)[None, :] > built_reach)
    reach_at = np.where(built(base), min(built_reach, reach), float(reach))
  barred[:, k0] = False
  barred[0, :] = barred[-1, :] = True
  barred[0, k0] = barred[-1, k0] = False

  # a swing may die away over END_TAPER units before either end, which then stays; by default the ends move with the rest, along the line's normal:
  # sideways along the map's edge, and a railhead in open country
  at = np.arange(count) * railnet.STEP
  taper = np.clip(np.minimum(at, at[-1] - at) / end_taper, 0.0, 1.0) if end_taper > 0 else np.ones(count)

  def lay(o):
    eased, _ = railnet.ease(base + n * o[:, None], radius)
    return eased

  def allowed(path):
    """A path is allowed where it stands on nothing that the original did not, and crosses no more roads, nor more obliquely, nor runs along one."""
    r = np.clip(np.round((ground.size / 2 - path[:, 1]) / ground.cell).astype(int), 0, ground.n - 1)
    c = np.clip(np.round((path[:, 0] + ground.size / 2) / ground.cell).astype(int), 0, ground.n - 1)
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

  shut = ground.forbidden | ground.water | ground.wall
  here = np.zeros(count)
  original = lay(here)
  if built is not None:
    from scipy.spatial import cKDTree
    tree = cKDTree(railnet.resample(original, 2.0))
  shut_at_first = np.zeros_like(shut)
  r0 = np.clip(np.round((ground.size / 2 - original[:, 1]) / ground.cell).astype(int), 0, ground.n - 1)
  c0 = np.clip(np.round((original[:, 0] + ground.size / 2) / ground.cell).astype(int), 0, ground.n - 1)
  from scipy.ndimage import binary_dilation
  mark = np.zeros_like(shut)
  mark[r0, c0] = shut[r0, c0]
  shut_at_first = binary_dilation(mark, iterations=2) & shut  # the ground that it stood on that it should have kept off, and a cell about
  start = crossings(ground, original)

  # the workers that measure the swings of a place are forked here, before the first profile, and have the ground as it is
  _job.update(lay=lay, allowed=allowed, ground=ground)
  pool = None
  if WORKERS > 1:
    import multiprocessing
    import warnings
    with warnings.catch_warnings():
      warnings.simplefilter("ignore", DeprecationWarning)
      pool = multiprocessing.get_context("fork").Pool(WORKERS)
  try:
    return shift_with(pool, ground, base, n, count, k0, offset, offsets, heights, barred, road, taper, reach_at, lay, allowed, original, start, say)
  finally:
    if pool:
      pool.terminate()


def shift_with(pool, ground, base, n, count, k0, offset, offsets, heights, barred, road, taper, reach, lay, allowed, original, start, say):
  before = measure(ground, original)
  if before is None:
    raise ShiftError("the line cannot be graded as it is")

  def score(m):
    return m[0] + m[1] / SCORE_EARTH

  best_o, best_m, best_path = np.zeros(count), before, original

  # every station at once: the lattice's cheapest way across, from the profile of the line as it is, for each penalty
  starts = [(score(before), best_o, best_m, best_path)]
  for penalty in PENALTIES:
    current = np.full(count, k0)
    kept = None
    for round_ in range(ROUNDS):
      g = heights[np.arange(count), current]
      try:
        z = railgrade.profile(g, railnet.STEP, slack=1.0)
      except railgrade.GradeError:
        break
      d = heights - z[:, None]
      cost = np.where(barred, 1e12, d * d + 0.5 * np.abs(d) + ROAD_PENALTY * road)
      total = cost[0].copy()
      back = np.zeros((count, len(offsets)), dtype=np.int32)
      moves = np.arange(-MOST_STEP, MOST_STEP + 1)
      side = penalty * (moves * offset) ** 2
      for i in range(1, count):
        options = np.full((len(moves), len(offsets)), np.inf)
        for m, (dk, extra) in enumerate(zip(moves, side)):
          lo, hi = max(0, dk), min(len(offsets), len(offsets) + dk)
          options[m, lo:hi] = total[lo - dk:hi - dk] + extra
        pick = options.argmin(axis=0)
        back[i] = np.arange(len(offsets)) - moves[pick]
        total = cost[i] + options[pick, np.arange(len(offsets))]
      moved = np.zeros(count, dtype=int)
      moved[-1] = int(np.argmin(total))
      for i in range(count - 1, 0, -1):
        moved[i - 1] = back[i, moved[i]]
      o = offsets[moved]
      path = lay(o)
      m = measure(ground, path)
      if m is None or not allowed(path):
        break
      if say:
        say(f"every station, penalty {penalty:g} round {round_ + 1}: deepest departure {m[0]:.2f}, earth {m[1]:.0f}")
      if kept is None or score(m) < kept[0]:
        kept = (score(m), o, m, path)
      current = moved
    if kept is not None:
      starts.append(kept)

  # one place at a time, from the line as it was and from the best that each penalty made: the swings find the nearest of many ways down
  chosen = None
  for k, (_, o, m, path) in enumerate(sorted(starts, key=lambda t: t[0])[:STARTS]):
    if say:
      say(f"swinging from start {k + 1}: deepest departure {m[0]:.2f}, earth {m[1]:.0f}")
    o, m, path = swing(pool, ground, base, count, taper, reach, lay, allowed, score, o, m, path, say)
    if chosen is None or score(m) < chosen[0]:
      chosen = (score(m), m, path)
  return chosen[2], before, chosen[1]


def swing(pool, ground, base, count, taper, reach, lay, allowed, score, best_o, best_m, best_path, say):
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
