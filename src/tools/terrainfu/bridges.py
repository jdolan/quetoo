"""terrainfu bridges: the decks that carry a road, or a railway, over a river.

A map's bridges are a small file, `<map>-bridges.json`, that a person may edit: each one's middle, its heading (the way along the
road, degrees from east, counterclockwise), its length from bank to bank, its width and its kind.

  {"bridges": [
    {"name": "somme-1", "kind": "road", "at": [-3700.5, -5008.5], "heading": 243.1, "length": 69.0, "width": 8.0}
  ]}

  `kind`    "road" or "rail": a road's deck is as wide as the road and has a parapet each side, a rail's a track's width
  `length`  the deck's, from its sunk end on one bank to its sunk end on the other: the water, and EXTRA beyond it each side
  `width`   the road's, in units (6 for a side road, 8 for a main road), or a rail's track, 4: the parapets are beyond it

`terrainfu bridges` writes the file from a map's roads, where a river is crossed that a road plainly goes over; `bridgefu` makes the
brushes from it, and `terrainfu roadnet --bridges` carries the road over the deck. Where a deck stands and how high, besides these, is
the ground's: a deck's top is level with the ground at both its ends, and at least CLEAR over the water between them; if the banks
are lower than that, the deck is lifted, and a ramp joins each end to the ground at a grade of GRADE. `levels` works that out from
the map's brushes, for the brushes and the roads alike.
"""

import json
import math
import re
import sys
from dataclasses import dataclass, field

# a deck reaches this far beyond the water's painted edge onto each bank, sunk into it
EXTRA = 8.0
# the least a deck's top stands over the water, in units
CLEAR = 2.0
# the deck's thickness, and the parapet's height and thickness; the deck is wider than the road by a PARAPET each side
THICK = 1.2
PARAPET = 1.0
PARAPET_HEIGHT = 1.0
PARAPET_THICK = 0.8
# a ramp up to a lifted deck rises this much to a unit along it
GRADE = 0.08
# the straights of a road are no longer than this (roadnet's GAP, less a little): a long deck has a corner in each
CORNER_SPACING = 90.0
# a river is bridged to this width, in units of water along the road, and any road under SMALL that plainly goes on at the far bank
LIMIT = 210.0
SMALL = 40.0
# a road that wanders farther than this from the straight line between its two banks, or than BEND of the water's width, is not bridged by
# one deck: over water the road is not painted, so a wide river's road may bow a little, and the deck is straight
LATERAL = 3.0
BEND = 0.08
# a crossing that is water all the way (at least SOLID of the road's length between its first wet point and its last) may turn so far from
# the deck's straight, a corner in the water, that the deck cuts: this share of its length. A road that runs along a bank, in and out of
# the water, is no crossing and is left cut
ALSO = 30.0
SOLID = 0.75
CUT = 0.4
# a road is said to go on at a bank when it runs this far before the next water or fork, or meets a fork
GOES_ON = 40.0
# the kinds, and each one's width, as the file gives it where it names none: a road's is a main road's, as `terrainfu ground --road-width` paints it
# (a side road's deck names its 6), not roadwidths' ROAD_MAIN_OVER, which tells main from side by the width the terrain map draws
KINDS = {"road": 8.0, "rail": 4.0}


class BridgeError(ValueError):
  pass


@dataclass
class Bridge:
  """A deck's place: where its middle is, the way it runs, and how long and wide it is."""
  name: str
  kind: str
  x: float
  y: float
  heading: float
  length: float
  width: float

  @property
  def half(self) -> float:
    return self.length / 2

  def frame(self):
    t = math.radians(self.heading)
    return math.cos(t), math.sin(t)

  def local(self, x, y):
    """(u, v): how far along the deck from its middle, and how far to its left."""
    c, s = self.frame()
    dx, dy = x - self.x, y - self.y
    return dx * c + dy * s, -dx * s + dy * c

  def world(self, u: float, v: float = 0.0):
    c, s = self.frame()
    return self.x + u * c - v * s, self.y + u * s + v * c

  @property
  def bow(self) -> float:
    """How far the road that the deck replaces may lie from its straight: the water's width over BEND, and at least LATERAL."""
    return max(LATERAL, BEND * max(self.length - 2 * EXTRA, 0.0))

  def covers(self, x, y, slack: float = 0.0) -> bool:
    u, v = self.local(x, y)
    return abs(u) <= self.half + slack and abs(v) <= self.width / 2 + PARAPET + slack + self.bow

  def to_json(self) -> dict:
    return {"name": self.name, "kind": self.kind, "at": [round(self.x, 1), round(self.y, 1)], "heading": round(self.heading % 360.0, 1),
            "length": round(self.length, 1), "width": round(self.width, 1)}


def parse(spec: dict, where: str = "the bridges") -> list:
  if not isinstance(spec, dict) or not isinstance(spec.get("bridges"), list):
    raise BridgeError(f"{where}: expected an object with a list \"bridges\"")
  out, names = [], set()
  for i, b in enumerate(spec["bridges"], 1):
    try:
      kind = b.get("kind", "road")
      if kind not in KINDS:
        raise BridgeError(f"{where}: bridge {i}: kind is one of {', '.join(KINDS)}")
      x, y = (float(v) for v in b["at"])
      bridge = Bridge(str(b.get("name") or f"bridge-{i}"), kind, x, y, float(b["heading"]), float(b["length"]),
                      float(b.get("width", KINDS[kind])))
    except (KeyError, TypeError, ValueError) as e:
      raise BridgeError(f"{where}: bridge {i} lacks or garbles its at, heading or length: {e!r}") from e
    if bridge.length <= 2 * EXTRA or bridge.width <= 0:
      raise BridgeError(f"{where}: bridge {bridge.name}: a length over {2 * EXTRA:g} and a width over 0 are needed")
    if bridge.name in names:
      raise BridgeError(f"{where}: two bridges are named {bridge.name}")
    names.add(bridge.name)
    out.append(bridge)
  return out


def read(path: str) -> list:
  try:
    with open(path, encoding="utf-8") as f:
      text = f.read()
  except OSError as e:
    raise BridgeError(f"cannot read the bridges {path}: {e}") from e
  text = re.sub(r"^\s*//.*$", "", text, flags=re.MULTILINE)
  try:
    return parse(json.loads(text), path)
  except json.JSONDecodeError as e:
    raise BridgeError(f"{path}: not JSON: {e}") from e


def format_file(bridges, head: str = "") -> str:
  lines = [f"// {t}" if t else "//" for t in head.splitlines()]
  lines.append("{\"bridges\": [")
  for i, b in enumerate(bridges):
    lines.append("  " + json.dumps(b.to_json()) + ("," if i + 1 < len(bridges) else ""))
  lines.append("]}")
  return "\n".join(lines) + "\n"


# ---------------------------------------------------------------------------------------------------------------------
# the levels

@dataclass
class Deck:
  """A bridge at the heights of a map's ground: the top of its deck at its two ends, `za` at u = -half and `zb` at u = +half,
  the water's surface between, and the lengths of the ramps, along u outward from each end, that a lifted deck needs."""
  bridge: Bridge
  za: float
  zb: float
  water: float
  ground_a: float
  ground_b: float
  ramp_a: float = 0.0
  ramp_b: float = 0.0

  def top(self, u):
    """The top of the deck at u from its middle, between its ends."""
    h = self.bridge.half
    return self.za + (self.zb - self.za) * (u + h) / (2 * h)

  def profile(self):
    """The road's heights over the deck, (u, z) from its first ramp's foot or its first end to its last, with a point at least every
    CORNER_SPACING: at both ends, in the middle, and at each ramp's foot."""
    h = self.bridge.half
    n = max(2, int(math.ceil(2 * h / CORNER_SPACING)))
    pts = [(-h + 2 * h * k / n, self.top(-h + 2 * h * k / n)) for k in range(n + 1)]
    if self.ramp_a:
      pts.insert(0, (-h - self.ramp_a, self.ground_a))
    if self.ramp_b:
      pts.append((h + self.ramp_b, self.ground_b))
    return pts


def top_of(ground, x, y) -> float:
  hit = ground.at(x, y)
  if not hit:
    raise BridgeError(f"the map has no ground at {x:.0f} {y:.0f}")
  return hit[0]


def levels(bridge: Bridge, ground) -> Deck:
  """The heights of `bridge` over `ground`, which tells the map's highest top at a point as `sceneryfu.Ground.at` does: water's
  surface, where there is water. The deck is level with the ground at both ends, and sloped between; if that leaves the water's
  surface closer than CLEAR beneath it, both ends are lifted, with a ramp each."""
  h = bridge.half
  za = top_of(ground, *bridge.world(-h))
  zb = top_of(ground, *bridge.world(h))
  inner = [top_of(ground, *bridge.world(u)) for u in _span(-h + EXTRA, h - EXTRA)]
  if not inner:
    raise BridgeError(f"{bridge.name}: no water between the banks: it is too short")
  inner.sort()
  water = inner[len(inner) // 2]
  worst = inner[int(0.8 * (len(inner) - 1))]
  deck = Deck(bridge, za, zb, water, za, zb)
  low = min(deck.top(-h + EXTRA), deck.top(h - EXTRA))
  lift = max(0.0, worst + CLEAR - low)
  if lift > 0.05:
    deck.za, deck.zb = za + lift, zb + lift
    deck.ramp_a = lift / GRADE
    deck.ramp_b = lift / GRADE
  return deck


def _span(a: float, b: float, step: float = 1.0):
  n = int((b - a) // step)
  return [a + k * step for k in range(n + 1)] if b >= a else []


# ---------------------------------------------------------------------------------------------------------------------
# finding them

@dataclass
class Found:
  """A crossing that was looked at: its bridge, if it is to have one, and why not if it is not."""
  crossing: dict
  bridge: Bridge = None
  why: str = ""
  water: float = 0.0
  kind_of_water: str = ""
  needed: bool = False


def water_class(blue, texel: float, at, narrow: float = 260.0, slender: float = 4.0):
  """What kind of water lies at the point `at` (row, column) of the mask `blue`, a river or a lake, by its shape: the connected water
  there, its mean width (its area over the length of its skeleton), and how many widths long it is. A river is no wider than `narrow`
  units on the average and `slender` times longer than wide; the rest is a lake, a pond or flooded land. Returns the class, the mean
  width and the length in widths."""
  import numpy as np
  from scipy import ndimage
  from skimage.morphology import skeletonize
  # at a texel of 8 units or so: a shape does not need the ground's texels
  k = max(1, int(round(8.0 / texel)))
  small = ndimage.zoom(blue.astype(np.float32), 1.0 / k, order=1) > 0.5 if k > 1 else blue.astype(bool)
  r, c = int(at[0] / k), int(at[1] / k)
  r, c = min(max(r, 0), small.shape[0] - 1), min(max(c, 0), small.shape[1] - 1)
  labels, _ = ndimage.label(small, structure=np.ones((3, 3)))
  label = labels[r, c]
  if label == 0:
    near = ndimage.distance_transform_edt(labels == 0, return_indices=True)[1]
    label = labels[near[0][r, c], near[1][r, c]]
  if label == 0:
    return "river", 0.0, 0.0
  mask = labels == label
  rows, cols = np.nonzero(mask)
  window = mask[rows.min():rows.max() + 1, cols.min():cols.max() + 1]
  skeleton = skeletonize(window)
  long_ = float(np.count_nonzero(skeleton)) * 8.0 * 1.15
  area = float(np.count_nonzero(window)) * 64.0
  mean = area / max(long_, 1.0)
  ratio = long_ / max(mean, 1.0)
  return ("river" if mean <= narrow and ratio >= slender else "lake"), mean, ratio


def find(result: dict, fields, widths_of=None, limit: float = LIMIT, small: float = SMALL, blue=None, name: str = "b", also=()) -> list:
  """The bridges a roadnet `result`'s crossings call for, each a Found: a river (not a lake or flooded land) of no more than `limit`
  units of water, on the way of a hub's route or no more than `small` wide and plainly gone on from at the far bank, and not so bent
  that one straight deck will not do. `widths_of(crossing)` gives the road's width there. Each of `also`, a point (x, y), names a
  crossing whose water begins within ALSO units of it, which is bridged as if a hub's route needed it: where it is all that keeps an
  aerodrome's road from the net, say."""
  import numpy as np
  texel = fields.texel
  found, n = [], 0
  for x in result["crossings"]:
    f = Found(x, needed=bool(x.get("needed")) or any(math.hypot(*(np.asarray(x["wet_pts"][0]) - p)) <= ALSO for p in also))
    pts, wet = x["pts"], x["wet_pts"]
    # the deck runs between the road's points EXTRA before the first water and after the last, a straight between them
    arc = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))
    first = int(np.argmin(np.hypot(*(pts - wet[0]).T)))
    last = int(np.argmin(np.hypot(*(pts - wet[-1]).T)))
    i0 = int(np.searchsorted(arc, max(arc[first] - EXTRA, 0.0)))
    i1 = min(int(np.searchsorted(arc, arc[last] + EXTRA)), len(pts) - 1)
    a, b = pts[i0], pts[i1]
    chord = b - a
    span = float(np.hypot(*chord))
    f.water = float(arc[last] - arc[first])
    if span < 2 * EXTRA + 1.0:
      f.why = "the water is under a unit across"
      found.append(f)
      continue
    # the line's wander from its chord over the water
    unit = chord / span
    side = (wet[:, 0] - a[0]) * -unit[1] + (wet[:, 1] - a[1]) * unit[0]
    bend = float(np.abs(side).max())
    solid = float(x.get("wet", f.water)) / max(f.water, 1.0) >= SOLID
    if bend > max(LATERAL, BEND * f.water, CUT * span if solid else 0.0):
      f.why = (f"the road bends {bend:.0f} units from the straight over the water" if solid
               else f"the road runs along the bank, in the water for {x.get('wet', 0.0):.0f} of {f.water:.0f} units, and bends {bend:.0f} from the straight")
      found.append(f)
      continue
    if blue is not None:
      mid = (wet[0] + wet[-1]) / 2
      row, col = (fields.size / 2 - mid[1]) / texel, (mid[0] + fields.size / 2) / texel
      f.kind_of_water, mean, ratio = water_class(blue, texel, (row, col))
      if f.kind_of_water != "river":
        f.why = f"a lake or flooded land (water {mean:.0f} units wide on the average, {ratio:.1f} widths long)"
        found.append(f)
        continue
    if f.water > limit:
      f.why = f"{f.water:.0f} units of water is over the limit of {limit:g}"
      found.append(f)
      continue
    goes_on = x.get("goes_on", (True, True))
    if not f.needed and not (f.water <= small and all(goes_on)):
      f.why = "not on a hub's route, and " + ("over " + f"{small:g} wide" if f.water > small else "the road does not go on at the far bank")
      found.append(f)
      continue
    n += 1
    width = widths_of(x) if widths_of else KINDS["road"]
    centre = (a + b) / 2
    f.bridge = Bridge(f"{name}{n}", "road", float(centre[0]), float(centre[1]), math.degrees(math.atan2(chord[1], chord[0])) % 360.0,
                      span, float(width))
    found.append(f)
  return found


def report(found: list) -> str:
  lines = []
  for f in found:
    x = f.crossing
    at = f"({x['wet_pts'][0][0]:.0f}, {x['wet_pts'][0][1]:.0f})"
    if f.bridge:
      b = f.bridge
      lines.append(f"{b.name}: {b.length:.0f} units, {f.water:.0f} of water, at {at}, heading {b.heading:.0f}, width {b.width:g}"
                   + (", on a hub's route" if f.needed else ""))
    else:
      lines.append(f"left cut: {f.water:.0f} units of water at {at}" + (", needed by a hub route" if f.needed else "") + f": {f.why}")
  return "\n".join(lines)


def add_arguments(p):
  p.add_argument("terrain", help="the terrain map, of roads (R), woods (G) and rivers (B)")
  p.add_argument("output", help="the file to write, a map's <map>-bridges.json")
  p.add_argument("--hubs", metavar="JSON", required=True, help="the file of the map's hubs, as `terrainfu roadnet` takes it")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--pixels", type=int, default=8192, help="the texels the roads are read at, as `terrainfu roadnet` takes it (default 8192)")
  p.add_argument("--also", type=float, nargs=2, action="append", metavar=("X", "Y"), default=[],
                 help=f"bridge the crossing whose water begins within {ALSO:g} units of this point, as if a hub's route needed it (repeatable)")
  p.add_argument("--limit", type=float, default=LIMIT, help=f"the most water a river is bridged over, in units (default {LIMIT:g})")
  p.add_argument("--small", type=float, default=SMALL,
                 help=f"a crossing no wider than this is bridged if the road goes on at the far bank, though no route needs it (default {SMALL:g})")
  p.add_argument("--road-width", type=float, nargs="+", metavar="UNITS", help="as `terrainfu roadnet` takes it")
  p.add_argument("--road-main-over", type=float, default=None, metavar="UNITS", help="as `terrainfu roadnet` takes it")
  p.add_argument("--road-square", type=float, default=None, metavar="UNITS", help="as `terrainfu roadnet` takes it")
  p.add_argument("--main-roads", metavar="TERRAIN", help="as `terrainfu roadnet` takes it")
  p.add_argument("--reach", type=float, default=None, help="as `terrainfu roadnet` takes it")
  p.add_argument("--bank", type=float, default=None, help="as `terrainfu roadnet` takes it")
  p.add_argument("--edge", type=float, default=None, help="as `terrainfu roadnet` takes it")
  p.add_argument("--dry-run", action="store_true", help="report the bridges and write no file")


def run(args) -> int:
  import numpy as np
  from toolcommon import load_rgb
  from . import roadnet
  from .ground import road_edge_distance
  from .roadwidths import RoadWidths, apart_of, deep_fields, branch_widths
  try:
    spec = roadnet.read_spec(args.hubs, args.reach or roadnet.REACH)
    terrain = load_rgb(args.terrain, BridgeError, "terrain map", np.float32)
    widths = deep = None
    if args.road_width:
      apart = None
      if args.main_roads:
        main = load_rgb(args.main_roads, BridgeError, "main roads' terrain map", np.float32)
        apart = apart_of(terrain[..., 0], main[..., 0])
        del main
      over = roadnet.ROAD_MAIN_OVER if args.road_main_over is None else args.road_main_over
      widths = RoadWidths(args.road_width[0], args.road_width[-1], over, apart,
                          roadnet.ROAD_SQUARE if args.road_square is None else args.road_square)
      deep = deep_fields(road_edge_distance(terrain[..., 0], roadnet.ROAD_PIXELS, args.size / roadnet.ROAD_PIXELS), args.size)
    fields = roadnet.read_distances(terrain, args.size, args.pixels)
    blue = fields.water < 0
    del terrain
    result = roadnet.build(fields, spec, None, (0.0, 0.0), False, args.bank if args.bank is not None else roadnet.BANK, False,
                           args.edge if args.edge is not None else roadnet.EDGE, (), widths, deep)
    # a deck is never narrower than a side road, as a town's lane that the painted streets make a little narrower than one is
    floor = float(args.road_width[0]) if args.road_width else 0.0
    widths_of = (lambda x: max(x.get("width") or KINDS["road"], floor))
    found = find(result, fields, widths_of, args.limit, args.small, blue, also=[tuple(p) for p in args.also])
  except (BridgeError, roadnet.RoadnetError, OSError) as e:
    print(f"terrainfu bridges: {e}", file=sys.stderr)
    return 1
  bridges = [f.bridge for f in found if f.bridge]
  print(report(found), file=sys.stderr)
  if not args.dry_run:
    head = (f"The bridges of this map: where a road is carried over a river, by `terrainfu bridges`, which may be run again or the file\n"
            f"edited. `terrainfu roadnet --bridges` and `bridgefu` read it. See the head of terrainfu/bridges.py.\n"
            f"Left cut: " + (", ".join(f"({f.crossing['wet_pts'][0][0]:.0f}, {f.crossing['wet_pts'][0][1]:.0f})" for f in found if not f.bridge)
                              or "none"))
    with open(args.output, "w", encoding="utf-8") as f:
      f.write(format_file(bridges, head))
  print(f"terrainfu bridges: {len(bridges)} bridges of {len(found)} crossings" + ("" if args.dry_run else f", written to {args.output}"),
        file=sys.stderr)
  return 0
