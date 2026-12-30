"""Bands that leave the map's square, carried on out across its ring: the front, a river, a road, a railway.

A band's mask over the map shows where it crosses each border (`exits`): the point, the heading it leaves along (fitted over the mask
behind the border) and its profile across the border. A `Course` is that band carried on outward along the heading, with a slow sway
that is none where it leaves, in the world's own coordinates: `coords` give, at any point, how far out from the border it is and how
far across the course's axis. The ring's heights (a river's bed, `RingSample`), the ring's brushes (where they halve) and the ring's
ground (`ringworld`) all read the same course, so that what is painted as water is where the ground is low.
"""
import numpy as np

from .brushes import TerrainError

DEPTH = 1500.0
LEVEL = 0.3
LOCAL = 150.0          # a road's straight run, for where it leaves the map, is this long, and begins this far in, or one band's width if that is more
LOCAL_FROM = 60.0
COURSE_WAVELENGTH = 1500.0
RIVER_LENGTH = 5000.0   # a river dies into the land this far out
RIVER_SWAY = 120.0
LAKE_LENGTH = 1200.0   # a lake that the border cuts goes this far on
RIVER_LEAST = 0.2       # as a share of its width, which a river keeps until it ends
ROAD_LENGTH = 6000.0
ROAD_SWAY = 200.0
ROAD_FADE = 1000.0       # a road fades out over its last this many units
ROAD_SHORTEST = 150.0     # a road that a river cuts short is no road, if it is shorter than this
ROAD_CLEAR = 20.0        # a road that a river cuts short ends this far before its bank
ROAD_WIDEST = 60.0       # a band of a road's colour wider than this along a border is not a road that leaves it
ROAD_BELT = 250.0        # a road that does not go on is faded out by this far, in the map's belt of trees
ROAD_APART = 600.0       # the roads that go on keep at least this far from one another, past the belt
ROAD_GRADE = 0.12        # a road over the survey's land goes no farther than its first stretch of ROAD_OVER units that climbs more than this
ROAD_OVER = 150.0
ZONE_TOLERANCE = 2.5     # a river's bed is cut into the leaves within this many units


def exits(front, texel: float, depth: float = DEPTH, level: float = LEVEL, local: bool = False) -> list:
  """Where a band leaves the map's square (the front, a river, a road), as its mask shows it: for each run along a border where the mask is over `level`, a dict
  of the `point` it leaves by, in units from the square's middle (x east, y north), the unit `heading` that it leaves along, the
  `cos` of the angle between that and the way straight out, and its `profile` across the border, as (offsets along the border from
  the point, the mask there).

  The point is the middle of the mask along the border. A road's mask bends in its last few units where the map's own road does not (a road that meets
  the border at an angle is a band that runs along it for as long as the road is wide), so with `local` the point is where the straight run of the band's
  middle, from `LOCAL_FROM` units inside the border (or one band's width, if that is more) to `LOCAL` units farther, reaches the border, and the heading is that run's. A band that goes no farther in
  than that is a stub, and leaves by its middle over the whole of it."""
  import numpy as np
  n = front.shape[0]
  half = n * texel / 2.0
  centre = (np.arange(n) + 0.5) * texel - half
  rows = max(2, int(depth / texel))
  # each border: the mask along it, the mask in lines inward from it, the way out, the unit along it, the coordinate along it
  # (x for the north and south, y for the east and west, which run down the image), and the point where a coordinate leaves
  sides = (
    (front[0], front[:rows], (0.0, 1.0), (1.0, 0.0), centre, lambda s: (s, half)),
    (front[-1], front[::-1][:rows], (0.0, -1.0), (1.0, 0.0), centre, lambda s: (s, -half)),
    (front[:, -1], front[:, ::-1][:, :rows].T, (1.0, 0.0), (0.0, 1.0), -centre, lambda s: (half, s)),
    (front[:, 0], front[:, :rows].T, (-1.0, 0.0), (0.0, 1.0), -centre, lambda s: (-half, s)),
  )
  found = []
  for line, strip, out, along, coords, leaves in sides:
    on = line > level
    if not on.any():
      continue
    changes = np.flatnonzero(np.diff(np.concatenate(([False], on, [False])).astype(np.int8)))
    for a, b in zip(changes[0::2], changes[1::2]):
      w = line[a:b].astype(np.float64)
      s0 = float((coords[a:b] * w).sum() / w.sum())
      # the heading: the line that the front's middle takes in the strip behind the border, as it drifts along it
      margin = max(int(300 / texel), 4)
      lo, hi = max(0, a - margin), min(n, b + margin)
      weights = strip[:, lo:hi].astype(np.float64) * (strip[:, lo:hi] > 0.5)
      mass = weights.sum(axis=1)
      keep = mass > 0
      slope = 0.0
      if keep.sum() >= 3:
        mid = (weights * coords[lo:hi]).sum(axis=1)[keep] / mass[keep]
        outward = -(np.arange(strip.shape[0])[keep] + 0.5) * texel
        slope = float(np.polyfit(outward, mid, 1)[0])
      if local:
        # the band's own middle, row by row, from one band's width in to LOCAL units farther: the pixels joined to the band at the border
        from scipy import ndimage
        r0 = max(b - a, int(LOCAL_FROM / texel), 2)
        r1 = min(strip.shape[0], r0 + max(int(LOCAL / texel), 4))
        labels, _ = ndimage.label(strip[:r1] > level)
        ids = np.unique(labels[0, a:b])
        mine = strip[:r1].astype(np.float64) * np.isin(labels, ids[ids > 0])
        mass = mine.sum(axis=1)
        run = np.flatnonzero(mass[r0:r1] > 0) + r0
        if len(run) >= 3:
          mid = (mine[run] * coords[None, :]).sum(axis=1) / mass[run]
          slope, s0 = (float(v) for v in np.polyfit(-(run + 0.5) * texel, mid, 1))
        elif mass[:r0].sum() > 0:
          # a stub, a band that goes no farther in than that: its middle over the whole of it, which is no hook's end
          s0 = float((mine[:r0] * coords[None, :]).sum() / mass[:r0].sum())
      norm = (1.0 + slope * slope) ** 0.5
      heading = ((out[0] + along[0] * slope) / norm, (out[1] + along[1] * slope) / norm)
      pad = max(int(600 / texel), 4)
      plo, phi = max(0, a - pad), min(n, b + pad)
      found.append({"point": leaves(s0), "heading": heading, "cos": 1.0 / norm, "slope": slope, "out": out, "along": along,
                    "profile": (coords[plo:phi] - s0, line[plo:phi].astype(np.float64))})
  return found


def sway(out, k: int, amplitude: float, wavelength: float = COURSE_WAVELENGTH, ease: float = 1000.0):
  """The slow sideways wander of course `k` at `out` units from the border: none at the border, an amplitude of at most `amplitude`."""
  from scipy import ndimage
  lattice = np.random.default_rng(4000 + k).uniform(-1.0, 1.0, 96)
  out = np.asarray(out, dtype=np.float64)
  at = (np.clip(out, 0.0, None) / wavelength + 1.0).reshape(1, -1)
  v = ndimage.map_coordinates(lattice, at, order=3, mode="nearest").reshape(out.shape)
  e = np.clip(out / ease, 0.0, 1.0)
  return amplitude * v * e * e * (3.0 - 2.0 * e)


class Course:
  """A band carried out from where it leaves the map by a border, `length` units, tapering to `least` of its width by then (a river) or
  not at all (a road). `exit` is one of `exits`'s; `shape`, a river's, is (offsets across it, depths below its banks) at the border."""

  def __init__(self, exit: dict, k: int, width: float, length: float, amplitude: float, taper: bool, side: str = "", grow: float = 1.0):
    self.k, self.width, self.length, self.amplitude, self.taper, self.side = k, width, length, amplitude, taper, side
    self.point, self.out, self.along, self.slope = exit["point"], exit["out"], exit["along"], exit["slope"]
    self.shape = None
    self.grow = grow    # a course that does not taper has this many times its width by its end
    self.bend = 0.0     # how far it turns off its heading, as a curve: units across at `out` are bend * out ** 2
    self.fades = not taper  # it fades out over its last ROAD_FADE units, as a road does
    self.round = False   # it closes in an oval, its width the square root of 1 - (out / length) ** 2, as a lake's end does

  def aim(self, x: float, y: float):
    """Bends the course, smoothly and with no sway, so that its axis runs through (x, y), where it ends: a river that joins another's."""
    dx, dy = x - self.point[0], y - self.point[1]
    out, along = dx * self.out[0] + dy * self.out[1], dx * self.along[0] + dy * self.along[1]
    self.bend = (along - self.slope * out) / (out * out)
    self.amplitude = 0.0
    self.length = out

  def coords(self, x, y):
    """How far out from the border, and how far across the axis, at points (x, y)."""
    x, y = np.asarray(x, dtype=np.float64), np.asarray(y, dtype=np.float64)
    out = (x - self.point[0]) * self.out[0] + (y - self.point[1]) * self.out[1]
    along = (x - self.point[0]) * self.along[0] + (y - self.point[1]) * self.along[1]
    return out, along - self.slope * out - self.bend * out * out - sway(out, self.k, self.amplitude)

  def scale(self, out):
    """How much of its width and depth it has `out` units out: 1 at the border, falling to its least by `length`; or, for a course that does
    not taper, growing from 1 to `grow` by `length`."""
    out = np.asarray(out, dtype=np.float64)
    t = np.clip(1.0 - out / self.length, 0.0, 1.0)
    if self.round:
      return np.sqrt(np.clip(1.0 - (out / self.length) ** 2, 0.0, 1.0))
    return np.maximum(t, RIVER_LEAST) if self.taper else 1.0 + (self.grow - 1.0) * (1.0 - t)

  def half_width(self, out):
    return 0.5 * self.width * self.scale(out)

  def inside(self, x, y, margin: float = 0.0):
    out, across = self.coords(x, y)
    return (out > 0.0) & (out <= self.length) & (np.abs(across) <= self.half_width(out) + margin)

  def cover(self, x, y, texel: float):
    """How much of a texel of `texel` units about each point the course covers, from 0 to 1."""
    out, across = self.coords(x, y)
    inside = (out > 0.0) & (out <= self.length)
    share = np.clip((self.half_width(out) - np.abs(across)) / texel + 0.5, 0.0, 1.0)
    if self.fades:
      share = share * np.clip((self.length - out) / min(ROAD_FADE, 0.5 * self.length), 0.0, 1.0)
    return np.where(inside, share, 0.0)

  def carve(self, x, y):
    """How far below its banks a river's bed is, at points, in units: its shape across, scaled with its width, and its depth by the
    1.5th power of how much of it is left; none past its end."""
    if self.shape is None:
      return np.zeros(np.shape(x))
    out, across = self.coords(x, y)
    t = np.clip(1.0 - out / self.length, 0.0, 1.0)
    width = np.maximum(self.scale(out), RIVER_LEAST)
    offsets, depths = self.shape
    depth = np.interp(across / width, offsets, depths, left=0.0, right=0.0)
    fall = self.scale(out) ** 1.5 if self.round else t ** 1.5 if self.taper else 1.0
    return np.where((out > 0.0) & (out <= self.length), depth * fall, 0.0)

  def axis(self, out):
    """The course's axis at `out` units, as points (x, y)."""
    out = np.asarray(out, dtype=np.float64)
    across = self.slope * out + self.bend * out * out + sway(out, self.k, self.amplitude)
    return (self.point[0] + out * self.out[0] + across * self.along[0], self.point[1] + out * self.out[1] + across * self.along[1])

  def rects(self, reach: float, step: float = 100.0, margin: float = 70.0) -> list:
    """Rectangles (x0, y0, x1, y1) that cover the first `reach` units of the course, for the leaves that must follow it."""
    outs = np.arange(0.0, min(reach, self.length) + step, step)
    xs, ys = self.axis(outs)
    half = self.half_width(outs) + margin
    return [(float(x - h), float(y - h), float(x + h), float(y + h)) for x, y, h in zip(xs, ys, half)]

  def windows(self, half: float, pixels: int, reach: float, margin: float = 120.0) -> list:
    """The windows of the world's image, as `window` gives them, that the first `reach` units of the course can lie in: one, for a course that runs straight."""
    return [window(self, half, pixels, reach, margin)]


class PathCourse(Course):
  """A course that runs along a path, a valley floor (`ringvalleys`), and not along a heading: how far out it is, is the length of the path
  to the nearest point on it, and how far across, the distance from the path, to the course's `along` side (the way `Course.along` points, at the border)
  positive. It is `course` (its width, its depth, its taper) carried along `path`, an array of points (x, y) from where it leaves, close enough
  that the straight line between two is the path: its length is no more than the path's."""

  def __init__(self, course: Course, path, length: float = None):
    from scipy import spatial
    self.__dict__.update(course.__dict__)
    self.path = np.asarray(path, dtype=np.float64)
    self.arc = np.concatenate([[0.0], np.cumsum(np.hypot(*np.diff(self.path, axis=0).T))])
    tangent = np.gradient(self.path, axis=0)
    self.tangent = tangent / np.maximum(np.hypot(*tangent.T), 1e-12)[:, None]
    normal = np.stack([self.tangent[:, 1], -self.tangent[:, 0]], axis=1)
    self.normal = normal if float(np.dot(normal[0], self.along)) >= 0.0 else -normal
    natural = self.length if length is None else length
    self.length = float(min(natural, self.arc[-1]))
    # a river that tapers and whose valley ends before it would is at the head of that valley: it dies there, to nothing, and does not stop at RIVER_LEAST
    # of its width, which is how a river ends that dies in a field
    self.dies = bool(self.taper and self.length < natural)
    self.slope, self.bend, self.amplitude = 0.0, 0.0, 0.0
    self.tree = spatial.cKDTree(self.path)

  def scale(self, out):
    if self.dies:
      return np.clip(1.0 - np.asarray(out, dtype=np.float64) / self.length, 0.0, 1.0)
    return super().scale(out)

  def coords(self, x, y):
    x, y = np.asarray(x, dtype=np.float64), np.asarray(y, dtype=np.float64)
    shape = np.broadcast(x, y).shape
    points = np.stack([np.broadcast_to(x, shape).ravel(), np.broadcast_to(y, shape).ravel()], axis=1)
    _, i = self.tree.query(points)
    delta = points - self.path[i]
    out = self.arc[i] + (delta * self.tangent[i]).sum(axis=1)
    across = (delta * self.normal[i]).sum(axis=1)
    return out.reshape(shape), across.reshape(shape)

  def axis(self, out):
    out = np.asarray(out, dtype=np.float64)
    x, y = np.interp(out, self.arc, self.path[:, 0]), np.interp(out, self.arc, self.path[:, 1])
    over = np.maximum(out - self.arc[-1], 0.0)
    return x + over * self.tangent[-1][0], y + over * self.tangent[-1][1]

  def aim(self, x: float, y: float):
    raise ValueError("a course along a path is not aimed")

  def windows(self, half: float, pixels: int, reach: float, margin: float = 120.0, block: int = 256) -> list:
    """The `block` pixel squares of the world's image that lie within the course's width (and `margin`) of the path, over its first `reach` units: a course
    that winds across the world has a bounding box that is most of it."""
    from scipy import spatial
    r0, r1, c0, c1 = window(self, half, pixels, reach, margin)
    texel = 2 * half / pixels
    last = np.searchsorted(self.arc, min(reach, self.length)) + 1
    tree = self.tree if last >= len(self.path) else spatial.cKDTree(self.path[:last])
    wide = float(np.max(self.half_width(self.arc[:last]))) + margin
    out = []
    for r in range(r0, r1, block):
      for c in range(c0, c1, block):
        rr, cc = min(r + block, r1), min(c + block, c1)
        x, y = ((c + cc) / 2.0) * texel - half, half - ((r + rr) / 2.0) * texel
        radius = 0.5 * float(np.hypot(rr - r, cc - c)) * texel + wide
        if tree.query([x, y])[0] <= radius:
          out.append((r, rr, c, cc))
    return out


def courses(mask, texel: float, k0: int, length: float = RIVER_LENGTH, amplitude: float = RIVER_SWAY, taper: bool = True,
            depth: float = 800.0, widest: float = None, narrowest: float = 0.0, local: bool = False) -> list:
  """The courses of the bands that leave a map's `mask` by its borders, `k0` the first one's number. Each takes the width that its mask has
  along the border, no less than `narrowest`; a band wider than `widest` there runs along the border and is no course."""
  out = []
  for k, e in enumerate(exits(mask, texel, depth=depth, local=local)):
    offsets, values = e["profile"]
    width = float((values > LEVEL).sum()) * texel
    if widest is not None and width > widest:
      continue
    out.append(Course(e, k0 + k, max(width, narrowest), length, amplitude, taper))
  return out


def world_courses(terrain, size: float, bed=None, keep=(), widen=None, joins=(), reach: float = None, lakes=(), lake_length: float = LAKE_LENGTH,
                 half: float = None, valleys=None):
  """The rivers and the roads that leave a map by its borders, from its terrain map (an RGB array, red roads, blue rivers) over `size` units:
  (rivers, roads). `bed`, a function of a river's course that sets its `shape`, is given each river.

  A river dies into the land RIVER_LENGTH out, but those that `keep` (their numbers: the order in which they leave, round the map from its
  north border, each from its north to its south) go on `reach` units, as far as the world does, as wide as they leave and, if `widen`
  (a dict of river numbers and how many times) says so, that many times as wide by the end, and no less deep: a great river, which does not end in a field. One of `joins`, (a, b, out), is a river bent to run
  into the course of the river b at `out` units out along it, and to end on its axis: a creek or a dock that joins a river. A road that runs into a river's band
  is cut short before it, and gone if that is no road: the ring has no bridges. Where `reach` and `half` (the world's half extent) are known, the roads are thinned
  (`thin_roads`): of those that leave close together, a few go on to the haze, apart from one another, and the rest are faded out in the belt of trees. A river that is a `lakes` one (a lake that the map's border cuts, which
  leaves in runs between its islands and its banks) goes straight out, none of it swaying, `lake_length` units and ends in an oval.

  With `valleys` (`ringvalleys.Valleys`, the land's own) a river that is none of those, nor one that a join bends or runs into, goes on along its valley floor
  and not along its heading: down from the border if the land there falls away from the map, and up its main stem if it rises, never off the way that water
  runs. It ends where its valley does, if that is before it would."""
  texel = size / terrain.shape[0]
  rgb = np.asarray(terrain, dtype=np.float32) / 255.0
  rivers = courses(rgb[..., 2], texel, 0)
  thin = reach is not None and half is not None
  roads = courses(rgb[..., 0], texel, 100, reach if thin else ROAD_LENGTH, ROAD_SWAY, False, widest=ROAD_WIDEST, narrowest=texel, local=True)
  by_number = {river.k: river for river in rivers}
  for k in keep:
    if k in by_number:
      river = by_number[k]
      river.taper, river.fades, river.grow = False, False, (widen or {}).get(k, 1.0)
      river.length = reach if reach is not None else RIVER_LENGTH
  for k in lakes:
    if k in by_number:
      lake = by_number[k]
      lake.taper, lake.fades, lake.round = False, False, True
      lake.slope, lake.amplitude, lake.length = 0.0, 0.0, lake_length
  for a, b, out in joins:
    if a in by_number and b in by_number:
      mine, other = by_number[a], by_number[b]
      mine.taper, mine.fades = False, False
      x, y = other.axis(np.array([out]))
      mine.aim(float(x[0]), float(y[0]))
  if valleys is not None:
    joined = {k for a, b, _ in joins for k in (a, b)}
    rivers = [river if river.round or river.k in joined else follow(river, valleys) for river in rivers]
  if bed is not None:
    for river in rivers:
      bed(river)
  roads = cut_roads(roads, rivers)
  if valleys is not None:
    roads = grade_roads(roads, valleys)
  return rivers, thin_roads(roads, half) if thin else roads


def describe(river: Course) -> str:
  """What a river is, for the stage's log: its number, its width where it leaves, and where it ends and how far out that is."""
  x, y = river.axis(np.array([river.length]))
  kind = "taper" if river.taper else "round" if river.round else "keeps its width"
  return f"river {river.k}: {river.width:g} wide, leaves at ({river.point[0]:g}, {river.point[1]:g}), {kind}, {river.length:g} units out, ends at ({float(x[0]):.0f}, {float(y[0]):.0f})"


def follow(river: Course, valleys) -> Course:
  """`river` run along its valley floor, over `valleys`: the same course, as a `PathCourse`. A river that does not taper, one that `--river-keep` carries
  to the world's edge, must go its whole length: if its valley ends before that, at the head of the land that drains through it, there is no valley for it to
  run along, and that is an error that says where."""
  path, _ = valleys.follow(river.point, river.out, river.length)
  arc = float(np.hypot(*np.diff(path, axis=0).T).sum()) if len(path) > 1 else 0.0
  if not river.taper and arc < river.length - 1.0:
    raise TerrainError(f"river {river.k}, which --river-keep carries {river.length:g} units out to the world's edge, ends {arc:g} out, at "
                       f"({path[-1][0]:g}, {path[-1][1]:g}), where its valley does: it has no valley to run along, and --river-valleys is for a survey's land; "
                       f"carry it on its heading, without it")
  return PathCourse(river, path)


def cut_roads(roads, rivers, step: float = 25.0):
  """The roads, each cut short where its course meets a river's band, to end ROAD_CLEAR units before the bank; a road left shorter than
  ROAD_SHORTEST is dropped."""
  kept = []
  for road in roads:
    outs = np.arange(step, road.length + step, step)
    xs, ys = road.axis(outs)
    hit = np.zeros(outs.shape, bool)
    for river in rivers:
      hit |= river.inside(xs, ys, margin=0.5 * road.width + ROAD_CLEAR)
    road.cut = bool(hit.any())
    if hit.any():
      road.length = float(outs[int(np.argmax(hit))]) - ROAD_CLEAR
      if road.length < ROAD_SHORTEST:
        continue
    kept.append(road)
  return kept


def grade_roads(roads, valleys, grade: float = ROAD_GRADE, over: float = ROAD_OVER, belt: float = ROAD_BELT, step: float = 50.0):
  """The roads, each ended where the land (`valleys`, the ring's heights) first climbs more than `grade` over `over` units along it: a road runs straight on
  from where it leaves the map, and a straight line over a survey's mountains is no road. It is no shorter than `belt`, which is faded out in the belt of
  trees, as the roads that are thinned out are."""
  k = max(1, int(round(over / step)))
  for road in roads:
    outs = np.arange(0.0, road.length + step, step)
    x, y = road.axis(outs)
    z = valleys.height(x, y)
    if len(z) <= k:
      continue
    steep = np.abs(z[k:] - z[:-k]) > grade * k * step
    if steep.any():
      road.length = min(road.length, max(float(outs[int(np.argmax(steep))]), belt))
  return roads


def thin_roads(roads, half: float, belt: float = ROAD_BELT, apart: float = ROAD_APART, step: float = 50.0):
  """The roads that leave a map, thinned: a road that runs on, to its length (the haze, or the bank of a river that cuts it short), keeps `apart` units
  from every other that runs on, from the belt out, and crosses none; the rest are faded out by `belt` units, in the belt of trees, and end in no
  field. The wider road is kept before the narrower, and the lower number before the higher. `half` is the world's half extent: no road is measured
  beyond it."""
  def spine(road):
    outs = np.arange(belt, road.length + step, step)
    x, y = road.axis(outs)
    inside = (np.abs(x) <= half) & (np.abs(y) <= half)
    return np.stack([x[inside], y[inside]], axis=1)

  going, spines = [], []
  for road in sorted(roads, key=lambda road: (-road.width, road.k)):
    mine = spine(road)
    clear = len(mine) > 0 and all(len(other) == 0 or float(np.min(np.hypot(mine[:, None, 0] - other[None, :, 0], mine[:, None, 1] - other[None, :, 1]))) >= apart
                                  for other in spines)
    if clear:
      going.append(road)
      spines.append(mine)
    else:
      road.length = min(road.length, belt)
  return roads


def add_river_arguments(p):
  """The arguments that `world_courses` takes beside the map's terrain map, for the stages that read the courses: `ring` and `ring-world`."""
  p.add_argument("--river-keep", type=int, nargs="*", default=[], metavar="N",
                 help="the rivers (numbered as they leave, round the map from its north border) that go on to the world's edge, as wide as they leave "
                      "and no less deep, and not dying into the land after a few kilometres: a great river's")
  p.add_argument("--river-widen", type=float, nargs=2, action="append", default=[], metavar=("N", "TIMES"),
                 help="the river N, which goes on, is this many times as wide at the world's edge as it leaves the map (default 1); repeatable")
  p.add_argument("--river-lake", type=int, nargs="*", default=[], metavar="N",
                 help="the rivers that are a lake that the map's border cuts: each goes straight out and ends in an oval, as long as --lake-length")
  p.add_argument("--lake-length", type=float, default=LAKE_LENGTH, help=f"how far a lake goes on past the map's edge (default {LAKE_LENGTH:g})")
  p.add_argument("--river-join", type=float, nargs=3, action="append", default=[], metavar=("A", "B", "OUT"),
                 help="the river A bends to run into the river B, OUT units out along it, and ends there; repeatable")
  p.add_argument("--river-valleys", action="store_true",
                 help="the rivers (but a lake, or one that a join bends) go on along their valley floors, over the ring's heights, and never climb: "
                      "down from where they leave the map if the land falls away from it, up their main stem if it rises")
  p.add_argument("--valley-cell", type=float, default=64.0, help="the size of the cells, in units, that the valleys are found over (default 64)")


def river_rules(args, ring_size: float, size: float) -> dict:
  """`world_courses`'s keywords from the arguments of `add_river_arguments`: `ring_size` is the world's extent, and `size` the map's. With
  `--river-valleys`, the valleys are of the ring's heights, `--ring`, which the stage reads, as a PNG over `--ring-z-range`."""
  rules = {"keep": args.river_keep, "widen": {int(k): times for k, times in args.river_widen}, "joins": [(int(a), int(b), out) for a, b, out in args.river_join],
           "reach": 0.5 * (ring_size - size) + 2000.0, "half": 0.5 * ring_size, "lakes": args.river_lake,
           "lake_length": args.lake_length}
  if args.river_valleys:
    rules["valleys"] = read_valleys(args.ring, args.ring_z_range, 0.5 * ring_size, args.valley_cell)
  return rules


def read_valleys(path, z_range, half: float, cell: float):
  """The valleys of the ring's heights, a 16 bit PNG over `z_range`, over the world of `half` either way."""
  from PIL import Image
  from .ringvalleys import Valleys
  Image.MAX_IMAGE_PIXELS = None
  with Image.open(path) as image:
    peak = 65535.0 if image.mode.startswith("I;16") or image.mode == "I" else 255.0
    heights = np.asarray(image, dtype=np.float32) / peak
  lo, hi = z_range
  return Valleys(lo + (hi - lo) * heights, half, cell)


def river_zones(rivers, reach: float = 3000.0) -> list:
  """The rectangles, for `build_terrain`, in which the leaves of the first `reach` units of each river follow its bed."""
  return [(x0, y0, x1, y1, ZONE_TOLERANCE) for river in rivers for x0, y0, x1, y1 in river.rects(reach)]


def river_shape(course: Course, profile, reach: float = 24.0):
  """A river's bed across, from the map's own edge brushes: (offsets, depths) below the line between the banks, where `profile` is as
  `RingSample` holds it ((s, z) arrays for each side). The course takes it as its `shape`."""
  side = {(1.0, 0.0): "east", (-1.0, 0.0): "west", (0.0, 1.0): "north", (0.0, -1.0): "south"}[tuple(course.out)]
  s, z = profile[side]
  centre = course.point[1] if side in ("east", "west") else course.point[0]
  half = course.width / 2.0 + reach
  lo, hi = centre - half, centre + half
  inside = (s >= lo) & (s <= hi)
  if inside.sum() < 3:
    course.shape = (np.array([-half, 0.0, half]), np.array([0.0, 0.3 * course.width, 0.0]))
    return
  ss, zz = s[inside], z[inside]
  chord = zz[0] + (zz[-1] - zz[0]) * (ss - ss[0]) / max(ss[-1] - ss[0], 1e-9)
  depth = np.clip(chord - zz, 0.0, None)
  course.shape = (ss - centre, depth)


def profile_of_heightmap(heights, size: float, z_range) -> dict:
  """The map's edge heights from its heightmap, as `river_shape` takes them: for each side, (s, z) arrays, s the y of the east and west
  and the x of the north and south, in units from the middle. The brushes' own are `boundary_profile`'s, which are the same to a unit."""
  n = heights.shape[0]
  lo, hi = z_range
  at = np.arange(n) * size / (n - 1)
  z = lambda line: lo + (hi - lo) * np.asarray(line, dtype=np.float64)
  return {"east": (size / 2 - at, z(heights[:, -1])), "west": (size / 2 - at, z(heights[:, 0])),
          "north": (at - size / 2, z(heights[0])), "south": (at - size / 2, z(heights[-1]))}


def window(course: Course, half: float, pixels: int, reach: float, margin: float = 120.0):
  """The rows and columns of the world's image (`pixels` square over `half` * 2 units, north up) that a course's first `reach` units can lie
  in: (row0, row1, col0, col1)."""
  texel = 2 * half / pixels
  boxes = np.array(course.rects(reach, margin=margin))
  x0, y0, x1, y1 = boxes[:, 0].min(), boxes[:, 1].min(), boxes[:, 2].max(), boxes[:, 3].max()
  col = lambda x: int(np.clip(np.floor((x + half) / texel), 0, pixels))
  row = lambda y: int(np.clip(np.floor((half - y) / texel), 0, pixels))
  return row(y1), min(row(y0) + 1, pixels), col(x0), min(col(x1) + 1, pixels)


def lay_courses(world, heights, rivers, roads, half: float, z_span: float) -> None:
  """Lays the courses on the world's image: the rivers' blue and the roads' red into `world` (an RGB uint8 array), as how much of each
  texel they cover, and the rivers' beds into `heights` (the world's heights as fractions of `z_span`, which they lower)."""
  pixels = world.shape[0]
  texel = 2 * half / pixels
  for course, channel in [(c, 2) for c in rivers] + [(c, 0) for c in roads]:
    for r0, r1, c0, c1 in course.windows(half, pixels, course.length):
      rows, cols = np.mgrid[r0:r1, c0:c1]
      x, y = (cols + 0.5) * texel - half, half - (rows + 0.5) * texel
      cover = course.cover(x, y, texel)
      block = world[r0:r1, c0:c1, channel]
      world[r0:r1, c0:c1, channel] = np.maximum(block, np.round(255.0 * cover).astype(np.uint8))
      if channel == 2:   # no wood stands in the water
        world[r0:r1, c0:c1, 1] = np.round(world[r0:r1, c0:c1, 1] * (1.0 - cover)).astype(np.uint8)
      if channel == 2:
        heights[r0:r1, c0:c1] -= course.carve(x, y) / z_span
