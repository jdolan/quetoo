"""terrainfu railgrade: grades a heightmap along a railway's track, as a railway's builders would, with a cutting through a rise and a bank across a dip.

A track that the ground does not let hold the rule (a grade of 4% over 200 units at the most, and 2% on the mean: `terrainfu railnet`) needs
earth moved, and this moves the least that does it, before anything else reads the heightmap, so that the brushes, the corners' heights, the
trees, the houses and the ground's relief all agree:

  1. The track is the straights of a map's `_rails.ent`, sampled every STEP units. Its profile, the track's height at each sample, is the one
     of least earthwork (the sum of its departures from the ground, found by linear programming) that never climbs more than the rule's peak over
     a step, holds the rule's mean, bends no faster than a vertical curve of VERTICAL units' radius, so that a train does not kink, and begins
     and ends on the ground, so that there is no step at either end. It is within AIM of the rule, which the grades that are measured after
     (railnet's, over the heightmap, bilinear) then hold.
  2. A road that crosses the track is met level: where the profile lies within PIN of the ground at the crossing it is made to lie on it, which
     moves the track less than any ramp would move the road, and elsewhere the road is brought up or down to the track over a ramp of
     ROAD_GRADE at the steepest, its own bed and slopes, so that no lorry meets a step.
  3. The heightmap is graded to it. The bed is level across and as wide as the ballast asks, a little wider (BED each side of the line, or a
     texel, where the heightmap's are wider: the track's height is read from it bilinear, and must be the bed's); the sides of a cutting or a
     bank slope back to the ground at SIDE, 1 in 1.5, as earth stands, and no steeper; there are no walls. Land that the grade leaves alone is left as
     it is, pixel for pixel, and nothing is changed beyond the footprint that the report gives.

The report says each line's deepest cutting and highest bank, its grades before and after, what it crosses and how it was met, and the earth moved
in cubic units. It is an error if a line breaks the rule after grading, or cannot be graded within it: the rule's mean can be unattainable where
a line's ends are too far apart in height.

The footprint that it returns, the pixels that the grading changed and one more, is where the woods and hedges of the terrain map go too, from the
slopes as well as from the bed. `terrainfu xcf --grade-rails` does all of this as the heightmap is made, for a map that has the switch.
"""

import math
import sys

import numpy as np

from toolcommon import load_gray, open_image

from .railnet import RULE_MEAN, RULE_PEAK, STEP, WINDOW, resample, window_grades
from .terrainmap import TerrainMapError

AIM = 0.97  # the share of the rule's peak and mean that the profile is held to, so that what is measured after, at another sampling, holds it
BED = 3.5  # the bed's half width: the ballast is 5 units wide, and the bed is a little wider
SIDE = 1.0 / 1.5  # the rise of a slope to its run: earth stands at 1 in 1.5
VERTICAL = 3000.0  # the radius of the vertical curves, in units, a railway's usual: the profile's grade changes no faster than 1 / VERTICAL a unit
PIN = 0.5  # a crossing where the profile lies this near the ground, in units, is made to lie on it; further, the road is ramped to the track
LEVEL = 0.1  # a crossing that the track lies within this of the ground needs no ramp
SLACK = 1.05  # the profile may cut or bank this much deeper than it must, to move less earth in all (on Verdun's south-east line, 3% less earth for a bank 40% higher)
ROAD_GRADE = 0.06  # the steepest a road's ramp climbs, in units to a unit
ROAD_RUN = 40.0  # a stretch of painted road along the track that is longer than this is a road that runs by it, and is not a crossing
NEAREST = 16  # how many of the track's samples each pixel of the footprint is graded against
TOUCHED = 0.1  # a pixel that the grading moves less than this, in units, is left as it was, and is no part of the footprint
SAMPLE = 2.0  # the track is sampled this far apart for the bed


class GradeError(TerrainMapError):
  """A grading option or line that cannot be used, or one that cannot be graded to the rule."""


def interpolate(z, x, y, size: float):
  """The heights of `z`, a heightmap whose corner pixels' centres lie on the corners of the terrain, `size` units across, at points; bilinear."""
  from scipy.ndimage import map_coordinates
  n = z.shape[0]
  per = (n - 1) / size
  return map_coordinates(z, [(size / 2 - np.asarray(y)) * per, (np.asarray(x) + size / 2) * per], order=1, mode="nearest")


def profile(ground, step: float, pins=(), peak: float = RULE_PEAK / 100.0 * AIM, mean: float = RULE_MEAN / 100.0 * AIM, vertical: float = VERTICAL,
            ends: bool = True, slack: float = SLACK):
  """The profile of least earthwork over `ground`, the ground's height at each station, `step` apart. Its heights never climb more than `peak` a
  unit (the rule's peak is a window's, and this is a step's, which is stricter), bend by no more than `step / vertical` a step, and have a mean
  grade over a window, as `railnet` measures it, of `mean` at the most; they begin and end at the ground's, if `ends`, and lie on it at the stations
  `pins`. Of those, the deepest cutting or bank is the least there is, and, within `slack` times it, the earth moved is the least (the sum of the
  departures from the ground). Raises GradeError where there is none."""
  from scipy.optimize import linprog
  from scipy.sparse import coo_matrix
  ground = np.asarray(ground, dtype=np.float64)
  n = len(ground)
  if n < 3:
    raise GradeError("a track of fewer than three stations cannot be graded")
  w = max(1, int(round(WINDOW / step)))
  m = max(n - w, 0)
  # variables: the heights z[0..n), the departures t[0..n) with t >= |z - ground|, the windows' u[0..m) with u >= |z[j + w] - z[j]|, and the deepest, T
  deepest = 2 * n + m
  nv = deepest + 1
  rows, cols, vals, rhs = [], [], [], []

  def add(entries, bound):
    r = len(rhs)
    for c, v in entries:
      rows.append(r)
      cols.append(c)
      vals.append(v)
    rhs.append(bound)

  for i in range(n):
    add(((i, 1.0), (n + i, -1.0)), ground[i])
    add(((i, -1.0), (n + i, -1.0)), -ground[i])
    add(((n + i, 1.0), (deepest, -1.0)), 0.0)
  climb = peak * step
  for i in range(n - 1):
    add(((i + 1, 1.0), (i, -1.0)), climb)
    add(((i, 1.0), (i + 1, -1.0)), climb)
  bend = step * step / vertical
  for i in range(1, n - 1):
    add(((i - 1, 1.0), (i, -2.0), (i + 1, 1.0)), bend)
    add(((i - 1, -1.0), (i, 2.0), (i + 1, -1.0)), bend)
  if m:
    half = w // 2
    weights = np.ones(m)
    weights[0] += half
    weights[-1] += w - half
    for j in range(m):
      add(((j + w, 1.0), (j, -1.0), (2 * n + j, -1.0)), 0.0)
      add(((j + w, -1.0), (j, 1.0), (2 * n + j, -1.0)), 0.0)
    add(tuple((2 * n + j, float(weights[j])) for j in range(m)), mean * n * w * step)
  matrix = coo_matrix((vals, (rows, cols)), shape=(len(rhs), nv)).tocsr()
  free = (None, None)
  bounds = [free] * n + [(0.0, None)] * (n + m + 1)
  for i in ((0, n - 1) if ends else ()) + tuple(pins):
    bounds[i] = (ground[i], ground[i])

  def solve(cost, bounds):
    got = linprog(cost, A_ub=matrix, b_ub=np.asarray(rhs), bounds=bounds, method="highs")
    if got.status != 0:
      raise GradeError("no profile holds the rule between these ends" if got.status == 2 else f"the grading did not finish: {got.message}")
    return got.x

  cost = np.zeros(nv)
  cost[deepest] = 1.0
  least = solve(cost, bounds)[deepest]
  cost = np.zeros(nv)
  cost[n:2 * n] = 1.0
  bounds[deepest] = (0.0, least * slack + 1e-6)
  return solve(cost, bounds)[:n]


def crossings(points, roads, size: float, step: float = SAMPLE):
  """The places where the track crosses a painted road: [(station index, x, y)], each the middle of a run of road along the track. `roads` is the
  terrain map's red as booleans. A run that is longer than ROAD_RUN is a road that runs by the track, and is none."""
  pts = np.asarray(points)
  seg = np.hypot(*np.diff(pts, axis=0).T)
  at = np.concatenate(([0.0], np.cumsum(seg)))
  fine = np.arange(0.0, at[-1], step)
  x, y = np.interp(fine, at, pts[:, 0]), np.interp(fine, at, pts[:, 1])
  n = roads.shape[0]
  per = (n - 1) / size
  r = np.clip(np.round((size / 2 - y) * per).astype(int), 0, n - 1)
  c = np.clip(np.round((x + size / 2) * per).astype(int), 0, n - 1)
  on = roads[r, c]
  found = []
  k = 0
  while k < len(fine):
    if not on[k]:
      k += 1
      continue
    j = k
    while j < len(fine) and on[j]:
      j += 1
    if (j - k) * step <= ROAD_RUN and k > 0 and j < len(fine):
      mid = (k + j - 1) // 2
      found.append((int(round(fine[mid] / (at[-1] / (len(pts) - 1)))), float(x[mid]), float(y[mid])))
    k = j
  return found


def bed_of(points, heights, step: float = SAMPLE):
  """The samples of the track `step` apart for the bed: their (x, y) and heights, which `heights` gives at the stations `points`, interpolated."""
  pts = np.asarray(points)
  at = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))
  fine = np.arange(0.0, at[-1] + step * 0.5, step)
  fine[-1] = min(fine[-1], at[-1])
  return np.column_stack((np.interp(fine, at, pts[:, 0]), np.interp(fine, at, pts[:, 1]))), np.interp(fine, at, heights)


def grade(z, size: float, lines, roads=None, bed: float = BED, side: float = SIDE, vertical: float = VERTICAL, ramps: bool = True):
  """Grades the heightmap `z`, in units and `size` across, along `lines`, polylines of (x, y). `roads`, the terrain map's red as booleans (of any
  size), are the roads that the track meets level. Returns the graded heights, the footprint (a boolean image of the pixels that were changed
  and those that touch them) and a report, a dict: `lines`, one dict to each line, and the whole's `volume` (cut, banked), `touched`, `texel`
  and `bed`, the bed's half width as the heightmap's texels allow it. `ramps` False leaves out the ramps of the roads that the track crosses above
  or below its level, and grades the track's own bed and banks alone."""
  from scipy.ndimage import binary_dilation, distance_transform_edt
  z = np.asarray(z, dtype=np.float64)
  n = z.shape[0]
  if z.shape[0] != z.shape[1]:
    raise GradeError("the heightmap must be square")
  texel = size / (n - 1)
  half = max(bed, texel)
  road_mask = blocks(roads, n) if roads is not None else None
  tracks, found = [], []
  for number, line in enumerate(lines, 1):
    pts = resample(line, STEP)
    step = float(np.hypot(*np.diff(pts, axis=0).T).sum() / (len(pts) - 1))
    ground = interpolate(z, pts[:, 0], pts[:, 1], size)
    before = window_grades(ground, step)
    crossed = crossings(pts, road_mask, size) if road_mask is not None else []
    levels = profile(ground, step, (), vertical=vertical)
    pinned = sorted({s for s, _, _ in crossed if 0 < s < len(pts) - 1 and abs(levels[s] - ground[s]) <= PIN})
    if pinned:
      try:
        levels = profile(ground, step, pinned, vertical=vertical)
      except GradeError:
        pinned = []
    after = window_grades(levels, step)
    deviation = levels - ground
    low, high = int(np.argmin(deviation)), int(np.argmax(deviation))
    ramps = [(x, y, float(ground[s] - levels[s]), float(levels[s])) for s, x, y in crossed
             if s not in pinned and abs(ground[s] - levels[s]) > LEVEL]
    tracks.append(bed_of(pts, levels))
    found.append({
      "line": number, "length": float(step * (len(pts) - 1)), "start": tuple(float(v) for v in pts[0]),
      "cut": float(max(0.0, -deviation[low])), "cut_at": tuple(float(v) for v in pts[low]),
      "bank": float(max(0.0, deviation[high])), "bank_at": tuple(float(v) for v in pts[high]),
      "worst_before": float(np.abs(before).max() * 100.0), "mean_before": float(np.abs(before).mean() * 100.0),
      "worst_after": float(np.abs(after).max() * 100.0), "mean_after": float(np.abs(after).mean() * 100.0),
      "crossings": len(crossed), "pinned": len(pinned), "ramped": len(ramps), "ramps": ramps,
      "points": pts, "levels": levels, "ground": ground,
    })
  track_xy = np.vstack([t[0] for t in tracks])
  track_z = np.concatenate([t[1] for t in tracks])
  cut_seeds, bank_seeds = [], []
  for r in found:
    for x, y, d, level in (r["ramps"] if ramps else []):
      seeds = ramp_seeds(road_mask, size, (x, y), abs(d) / ROAD_GRADE, level, d, texel)
      (cut_seeds if d > 0 else bank_seeds).append(seeds)
  most = max([r["cut"] for r in found] + [r["bank"] for r in found] + [0.0])
  reach = half + (most + 1.0) / side + texel
  # the pixels within reach of the track, or of a ramp, are those that the footprint may hold
  marks = np.zeros((n, n), dtype=bool)
  for xy in [track_xy, *[s[0] for s in cut_seeds + bank_seeds]]:
    if len(xy):
      marks[np.clip(np.round((size / 2 - xy[:, 1]) / texel).astype(int), 0, n - 1), np.clip(np.round((xy[:, 0] + size / 2) / texel).astype(int), 0, n - 1)] = True
  near = distance_transform_edt(~marks) * texel <= reach + texel
  r0, c0 = np.nonzero(near)
  px = np.column_stack((c0 * texel - size / 2, size / 2 - r0 * texel))
  ground = z[r0, c0]
  upper, lower, bed_z, nearest = surface(px, (track_xy, track_z), half, side, reach)
  for seeds in cut_seeds:
    upper = np.minimum(upper, cone(px, seeds, half, side, reach, True))
  for seeds in bank_seeds:
    lower = np.maximum(lower, cone(px, seeds, half, side, reach, False))
  graded = np.where(nearest <= half, bed_z, np.maximum(np.minimum(ground, upper), lower))
  moved = np.abs(graded - ground) >= TOUCHED
  out = z.copy()
  out[r0[moved], c0[moved]] = graded[moved]
  touched = np.zeros((n, n), dtype=bool)
  touched[r0[moved], c0[moved]] = True
  footprint = binary_dilation(touched, structure=np.ones((3, 3), dtype=bool))
  change = (out - z)[touched]
  report = {"lines": found, "volume": (float(-change[change < 0].sum() * texel * texel), float(change[change > 0].sum() * texel * texel)),
            "touched": int(touched.sum()), "texel": texel, "bed": half}
  return out, footprint, report


def neighbours(tree, px, k: int, reach: float):
  """The distances to and the numbers of the `k` samples of `tree` nearest each of `px`, as (m, k) arrays; a distance beyond `reach` is infinite."""
  d, at = tree.query(px, k=k, distance_upper_bound=reach)
  if k == 1:
    d, at = d[:, None], at[:, None]
  return d, at


def surface(px, track, bed: float, side: float, reach: float):
  """What the track's samples, ((x, y), heights), allow at `px`: the highest the ground may stand (the least, over the samples, of the sample's
  height and `side` of the distance beyond `bed` from it), the lowest it may, the bed's height at the nearest sample and how far that is."""
  from scipy.spatial import cKDTree
  xy, h = track
  d, at = neighbours(cKDTree(xy), px, min(NEAREST, len(xy)), reach)
  found = np.isfinite(d)
  zq = h[np.minimum(at, len(h) - 1)]
  beyond = np.where(found, np.maximum(d - bed, 0.0), 0.0)
  upper = np.where(found, zq + side * beyond, np.inf).min(axis=1)
  lower = np.where(found, zq - side * beyond, -np.inf).max(axis=1)
  return upper, lower, zq[:, 0], np.where(found[:, 0], d[:, 0], np.inf)


def cone(px, seeds, bed: float, side: float, reach: float, up: bool):
  """The highest (`up`) or lowest a surface may stand at `px`, (x, y) points, over `seeds`, ((x, y) points, heights): the least of each seed's height
  and `side` of the distance beyond `bed` from it, or the greatest of its height less that."""
  from scipy.spatial import cKDTree
  xy, h = seeds
  if not len(xy):
    return np.full(len(px), np.inf if up else -np.inf)
  d, at = neighbours(cKDTree(xy), px, min(NEAREST, len(xy)), reach)
  found = np.isfinite(d)
  zq = h[np.minimum(at, len(h) - 1)]
  beyond = np.where(found, np.maximum(d - bed, 0.0), 0.0)
  if up:
    return np.where(found, zq + side * beyond, np.inf).min(axis=1)
  return np.where(found, zq - side * beyond, -np.inf).max(axis=1)


def ramp_seeds(road_mask, size: float, centre, run: float, z_track: float, delta: float, texel: float):
  """The pixels of a painted road within `run` of a crossing at `centre`, and the heights of the ramp there: the track's height, which the
  road climbs away from at ROAD_GRADE, `delta` being the ground's height above it at the crossing. As ([(x, y)], [z])."""
  n = road_mask.shape[0]
  per = (n - 1) / size
  cx, cy = centre
  half = run + 2.0 * texel
  r0, r1 = max(int((size / 2 - cy - half) * per), 0), min(int((size / 2 - cy + half) * per) + 2, n)
  c0, c1 = max(int((cx + size / 2 - half) * per), 0), min(int((cx + size / 2 + half) * per) + 2, n)
  rr, cc = np.mgrid[r0:r1, c0:c1]
  inside = road_mask[r0:r1, c0:c1]
  x, y = cc[inside] / per - size / 2, size / 2 - rr[inside] / per
  t = np.hypot(x - cx, y - cy)
  keep = t <= half
  x, y, t = x[keep], y[keep], t[keep]
  sign = 1.0 if delta > 0 else -1.0
  return np.column_stack((x, y)), z_track + sign * ROAD_GRADE * t


def blocks(mask, n: int):
  """`mask`, a boolean image of any size, as booleans `n` across: each pixel is set where any of the pixels that it covers is."""
  mask = np.asarray(mask, dtype=bool)
  if mask.shape[0] == n:
    return mask
  if mask.shape[0] % n == 0:
    f = mask.shape[0] // n
    return mask.reshape(n, f, n, f).any(axis=(1, 3))
  from PIL import Image
  return np.asarray(Image.fromarray(mask.astype(np.uint8) * 255).resize((n, n), Image.NEAREST)) > 127


def apply(z, size: float, lines, roads=None):
  """`grade`, and a check of what it made against the rule, bilinear over the graded heights as `railnet` reads them: returns the graded heights,
  the footprint and the report, which holds each line's grades `after`, as measured so. Raises GradeError where a line breaks the rule after it."""
  graded, footprint, report = grade(z, size, lines, roads)
  report["after"] = verify(graded, size, lines)
  broken = [f"line {k}: worst grade {w:.2f}% and mean {m:.2f}% on the graded heightmap" for k, (w, m) in enumerate(report["after"], 1)
            if w > RULE_PEAK or m > RULE_MEAN]
  if broken:
    raise GradeError("the rule (worst grade " + f"{RULE_PEAK:g}% over {WINDOW:g} units, mean {RULE_MEAN:g}%) is broken after grading, " + "; ".join(broken))
  return graded, footprint, report


def verify(z, size: float, lines):
  """What each line of `lines` holds of the rule over the heightmap `z`, in units, bilinear, at STEP: [(worst grade, mean grade)] in hundredths."""
  out = []
  for line in lines:
    pts = resample(line, STEP)
    step = float(np.hypot(*np.diff(pts, axis=0).T).sum() / (len(pts) - 1))
    g = np.abs(window_grades(interpolate(z, pts[:, 0], pts[:, 1], size), step))
    out.append((float(g.max() * 100.0), float(g.mean() * 100.0)))
  return out


def describe(report, label: str = "railgrade"):
  """The report, as lines of text."""
  lines = []
  for r in report["lines"]:
    lines.append(f"terrainfu {label}: line {r['line']} from {r['start'][0]:.0f} {r['start'][1]:.0f}, {r['length'] / 1000:.2f} km: "
                 f"worst grade {r['worst_before']:.2f}% over {WINDOW:g} m before and {r['worst_after']:.2f}% after, mean {r['mean_before']:.2f}% before "
                 f"and {r['mean_after']:.2f}% after; deepest cutting {r['cut']:.1f} m at {r['cut_at'][0]:.0f} {r['cut_at'][1]:.0f}, highest bank "
                 f"{r['bank']:.1f} m at {r['bank_at'][0]:.0f} {r['bank_at'][1]:.0f}; {r['crossings']} road crossings, {r['pinned']} met on the ground "
                 f"and {r['ramped']} ramped")
  cut, bank = report["volume"]
  lines.append(f"terrainfu {label}: {report['touched']} pixels of the heightmap changed, {cut:.0f} cubic units cut and {bank:.0f} banked "
               f"(its texels are {report['texel']:.2f} across, so the bed is {report['bed'] * 2:.1f} wide)")
  return lines


def add_arguments(p):
  p.add_argument("heightmap", help="the heightmap, 16 or 8 bit, as `terrainfu xcf` makes it")
  p.add_argument("rails", help="the map's `_rails.ent`")
  p.add_argument("output", help="the graded heightmap to write, 16 bit, the size of the heightmap")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("LOW", "HIGH"), help="the z of the heightmap's black and white")
  p.add_argument("--terrain", metavar="IMAGE", help="the terrain map, whose red are the roads that the track crosses level")
  p.add_argument("--footprint", metavar="IMAGE", help="writes the footprint as an image, white where the grading touched")


def run(args) -> int:
  from PIL import Image
  from .rails import read
  try:
    heights = load_gray(args.heightmap, GradeError, "heightmap")
    low, high = args.z_range
    if high <= low:
      raise GradeError("--z-range's high must be above its low")
    lines = read(args.rails, args.size, GradeError)
    roads = None
    if args.terrain:
      roads = np.asarray(open_image(args.terrain, GradeError, "terrain map").convert("RGB").getchannel("R")) > 127
    z = low + (high - low) * heights
    graded, footprint, report = apply(z, args.size, lines, roads)
  except (OSError, TerrainMapError, ValueError) as e:
    print(f"terrainfu railgrade: ERROR: {e}", file=sys.stderr)
    return 1
  for text in describe(report):
    print(text, file=sys.stderr)
  out = np.clip((graded - low) / (high - low), 0.0, 1.0)
  quantized = np.round(out * 65535).astype(np.uint16)
  if sys.byteorder == "big":
    quantized = quantized.byteswap()
  Image.frombytes("I;16", (quantized.shape[1], quantized.shape[0]), quantized.tobytes()).save(args.output, optimize=True)
  if args.footprint:
    Image.fromarray(np.where(footprint, 255, 0).astype(np.uint8), "L").save(args.footprint, optimize=True)
  print(f"terrainfu railgrade: wrote {args.output}, {quantized.shape[1]} x {quantized.shape[0]}", file=sys.stderr)
  return 0
