"""terrainfu bridges: the decks that carry a road, or a railway, over a river.

A map's bridges are a small file, `<map>-bridges.json`, that a person may edit: each one's middle, its heading (the way along the
road, degrees from east, counterclockwise), its length from bank to bank, its width and its kind.

  {"bridges": [
    {"name": "somme-1", "kind": "road", "at": [-3700.5, -5008.5], "heading": 243.1, "length": 69.0, "width": 8.0}
  ]}

  `kind`    "road" or "rail": a road's deck is as wide as the road and has a parapet each side, a rail's the rails' width
  `length`  the deck's, from its sunk end on one bank to its sunk end on the other: the water, and EXTRA beyond it each side
  `width`   the road's, in units (6 for a side road, 8 for a main road), or the rails', 4: the parapets are beyond it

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


# a deck that stands this far above the ground under it, or more, is a viaduct: the road does not lie on the ground beneath it
VIADUCT = 25.0


def viaduct_mask(bridges, ground_z, size: float, slack: float = 2.0, clear: float = VIADUCT):
  """True where a road's deck stands `clear` units or more above the ground under it, a bool array like `ground_z`, the heights of the ground in
  units, over a square `size` units across (its pixels' centres at its texels'). A deck's top is level with the ground at its two ends and slopes between
  them, as `levels` has it where the deck is not lifted; its footprint is as wide as the road and its parapets, and `slack` besides. A railway's deck is
  not one, as the painting's rails are laid by their own."""
  import numpy as np
  n = ground_z.shape[0]
  texel = size / n
  out = np.zeros(ground_z.shape, dtype=bool)

  def at(x, y):
    col = min(max(int((x + size / 2) / texel), 0), n - 1)
    row = min(max(int((size / 2 - y) / texel), 0), n - 1)
    return float(ground_z[row, col])

  for b in bridges:
    if b.kind != "road":
      continue
    za, zb = at(*b.world(-b.half)), at(*b.world(b.half))
    reach = b.half + b.width / 2 + PARAPET + slack + texel
    col0, col1 = max(int((b.x - reach + size / 2) / texel) - 1, 0), min(int((b.x + reach + size / 2) / texel) + 2, n)
    row0, row1 = max(int((size / 2 - b.y - reach) / texel) - 1, 0), min(int((size / 2 - b.y + reach) / texel) + 2, n)
    x = -size / 2 + (np.arange(col0, col1) + 0.5) * texel
    y = size / 2 - (np.arange(row0, row1) + 0.5) * texel
    xx, yy = np.meshgrid(x, y)
    c, s = b.frame()
    u = (xx - b.x) * c + (yy - b.y) * s
    v = -(xx - b.x) * s + (yy - b.y) * c
    top = za + (zb - za) * (u + b.half) / (2 * b.half)
    under = (np.abs(u) <= b.half) & (np.abs(v) <= b.width / 2 + PARAPET + slack) & (top - ground_z[row0:row1, col0:col1] >= clear)
    out[row0:row1, col0:col1] |= under
  return out


# ---------------------------------------------------------------------------------------------------------------------
# the layer

# a stroke is this many texels thick where a bridge is painted (`paint`): thin enough that its middle is its line, thick enough to be seen
STROKE = 2.0
# a stroke joins a railway or a road that lies within this many units of its end (a road, three times as many: it stops short of the water)
REACH_PATH = 40.0
# a stroke is a bridge's where it is painted over half opaque
DRAWN = 0.5


def paint(bridges, size: float, pixels: int, thick: float = STROKE):
  """The layer `bridges` of a map's painting, from a list of bridges: a bar of `thick` texels from one end of each deck to the other, an array of `pixels`
  square from 0 to 1, soft at the edges. It is what `from_strokes` reads back, and how a map's bridges are first painted into its file. A pixel's opacity is the
  share of its square that the bar covers, counted at 8 x 8 points."""
  import numpy as np
  texel = size / pixels
  grid = 8
  out = np.zeros((pixels, pixels), dtype=np.float32)
  for b in bridges:
    c, s = b.frame()
    reach = b.half + thick * texel + texel
    col0 = max(int((b.x - reach + size / 2) / texel) - 1, 0)
    col1 = min(int((b.x + reach + size / 2) / texel) + 2, pixels)
    row0 = max(int((size / 2 - b.y - reach) / texel) - 1, 0)
    row1 = min(int((size / 2 - b.y + reach) / texel) + 2, pixels)
    offsets = (np.arange(grid) + 0.5) / grid
    cols = (np.arange(col0, col1)[:, None] + offsets[None, :]).ravel()
    rows = (np.arange(row0, row1)[:, None] + offsets[None, :]).ravel()
    x = -size / 2 + cols * texel
    y = size / 2 - rows * texel
    xx, yy = np.meshgrid(x, y)
    u = (xx - b.x) * c + (yy - b.y) * s
    v = -(xx - b.x) * s + (yy - b.y) * c
    inside = (np.abs(u) <= b.half) & (np.abs(v) <= thick * texel / 2)
    share = inside.reshape(row1 - row0, grid, col1 - col0, grid).mean(axis=(1, 3))
    out[row0:row1, col0:col1] = np.maximum(out[row0:row1, col0:col1], share.astype(np.float32))
  return out


def from_strokes(opacity, size: float, widths_of=None, name: str = "b"):
  """The bridges that the layer `opacity` (0 to 1, `size` units across, square) draws, and what was said of its strokes: ([Bridge], [text]). Each stroke is a
  connected run of pixels painted over half opaque, from one bank to the other, with the pixels about it for the soft edges: its middle is the deck's, its way the
  heading (mod 180, the deck is the same either way), and its length the deck's, from the stroke's end to its end. `widths_of(x0, y0, x1, y1)` gives the (kind,
  width) of the road or rails that the stroke joins at its two ends, as `find` gives a deck's width, or None: a road of KINDS' width. The bridges are numbered
  `name`1, `name`2 and so on from the north, and from the west where two are as far north."""
  import numpy as np
  from scipy import ndimage
  pixels = opacity.shape[0]
  texel = size / pixels
  labels, count = ndimage.label(opacity >= DRAWN, structure=np.ones((3, 3), dtype=bool))
  found, said = [], []
  for k in range(1, count + 1):
    region = ndimage.binary_dilation(labels == k, structure=np.ones((3, 3), dtype=bool)) & (labels == 0) | (labels == k)
    rows, cols = np.nonzero(region)
    w = opacity[rows, cols].astype(np.float64)
    x = -size / 2 + (cols + 0.5) * texel
    y = size / 2 - (rows + 0.5) * texel
    total = float(w.sum())
    cx, cy = float((w * x).sum() / total), float((w * y).sum() / total)
    dx, dy = x - cx, y - cy
    cov = np.array([[(w * dx * dx).sum(), (w * dx * dy).sum()], [(w * dx * dy).sum(), (w * dy * dy).sum()]]) / total
    values, vectors = np.linalg.eigh(cov)
    axis = vectors[:, 1]
    along = dx * axis[0] + dy * axis[1]
    across = -dx * axis[1] + dy * axis[0]
    # a pixel is a square of `texel`, whose own variance adds texel^2 / 12 to what the pixels' centres show (Sheppard's correction)
    thick = math.sqrt(max(12.0 * float((w * across ** 2).sum() / total) - texel ** 2, 0.0))
    length = math.sqrt(max(12.0 * float((w * along ** 2).sum() / total) - texel ** 2, 0.0))
    heading = math.degrees(math.atan2(axis[1], axis[0])) % 180.0
    if length <= 2 * EXTRA:
      said.append(f"a stroke at {cx:.0f} {cy:.0f} is {length:.0f} units long: no bridge is under {2 * EXTRA:g}, and it is left out")
      continue
    kind, width = (widths_of(*(cx - axis[0] * length / 2, cy - axis[1] * length / 2, cx + axis[0] * length / 2, cy + axis[1] * length / 2))
                   if widths_of else None) or ("road", KINDS["road"])
    found.append(Bridge("", kind, cx, cy, heading, length, float(width)))
  found.sort(key=lambda b: (-round(b.y, 1), round(b.x, 1)))
  for i, b in enumerate(found, 1):
    b.name = f"{name}{i}"
  return found, said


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
  p.add_argument("--strokes", metavar="IMAGE", help="makes the file from the strokes that a map's `bridges` layer draws (`<map>-bridges.png`, which `terrainfu xcf` writes) "
                                                    "and not from the roads that cross water: --hubs and the other finding options are then of no use")
  p.add_argument("--rails-mask", metavar="IMAGE", help="with --strokes, the railway's mask (`<map>-rails.png`): a stroke that ends at it carries rails, 4 units wide")
  p.add_argument("--hubs", metavar="JSON", help="the file of the map's hubs, as `terrainfu roadnet` takes it")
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


# how far a path's end is looked at for water ahead, how much beyond the water it is looked for again, and how far a deck's end may lie from a path's end
LOOK_WATER = 40.0
LOOK_BEYOND = 230.0
LOOK_ROAD = 70.0
NEAR_DECK = 45.0


def path_ends(rails_mask, size: float):
  """The ends of a railway's drawn lines (`rails_mask`, over `size` units), [((x, y), (dx, dy))], each with the unit way that the line was going when it stopped.
  (A road's graph carries on through a river's gap in its painting, so roads are looked at along their lines instead: `wet_runs`.)"""
  import numpy as np
  out = []
  if rails_mask is not None and rails_mask.any():
    from scipy import ndimage
    from skimage.morphology import skeletonize
    skeleton = skeletonize(rails_mask)
    count = ndimage.convolve(skeleton.astype(int), np.ones((3, 3), dtype=int), mode="constant") - 1
    ends = np.argwhere(skeleton & (count == 1))
    texel = size / rails_mask.shape[0]
    for r, c in ends:
      # walk eight pixels back along the skeleton from the end to see the way it came
      path, seen, at = [(r, c)], {(r, c)}, (r, c)
      for _ in range(8):
        nxt = [(at[0] + i, at[1] + j) for i in (-1, 0, 1) for j in (-1, 0, 1) if (i or j) and 0 <= at[0] + i < skeleton.shape[0]
               and 0 <= at[1] + j < skeleton.shape[1] and skeleton[at[0] + i, at[1] + j] and (at[0] + i, at[1] + j) not in seen]
        if not nxt:
          break
        at = nxt[0]
        seen.add(at)
        path.append(at)
      if len(path) < 4:
        continue
      d = np.array([(path[0][1] - path[-1][1]), -(path[0][0] - path[-1][0])], dtype=float)
      if np.hypot(*d) > 1e-6:
        out.append(((-size / 2 + (c + 0.5) * texel, size / 2 - (r + 0.5) * texel), tuple(d / np.hypot(*d))))
  return out


def wet_runs(lines, wet, step: float = 4.0, least: float = 12.0):
  """The stretches of `lines`, polylines of (x, y), that lie in water for `least` units or more: [(first point, last point, length)]; a road that only dips into a
  river's edge is no crossing."""
  import numpy as np
  out = []
  for pts in lines:
    pts = np.asarray(pts, dtype=float)
    seg = np.hypot(*np.diff(pts, axis=0).T)
    arc = np.concatenate(([0.0], np.cumsum(seg)))
    if arc[-1] <= 0:
      continue
    t = np.arange(0.0, arc[-1], step)
    xs, ys = np.interp(t, arc, pts[:, 0]), np.interp(t, arc, pts[:, 1])
    flags = np.array([bool(wet(x, y)) for x, y in zip(xs, ys)])
    k = 0
    while k < len(flags):
      if flags[k]:
        m = k
        while m + 1 < len(flags) and flags[m + 1]:
          m += 1
        if (m - k + 1) * step >= least:
          out.append(((float(xs[k]), float(ys[k])), (float(xs[m]), float(ys[m])), (m - k + 1) * step))
        k = m + 1
      else:
        k += 1
  return out


def check(bridges, ends, wet, there, size: float, said=None, lines=()):
  # `lines`, a road's polylines, are looked at for water along them
  """What is wrong with `bridges` against the map: a list of lines, each naming its place. `wet(x, y)` and `there(x, y)` say whether water, and a road or rails,
  are drawn at a point; `ends` are `path_ends`. A stroke is wrong where its ends are in the water or it crosses none; a path is wrong where it stops at water,
  no deck is by, and it is drawn again beyond (a path that only dips into the water's edge has nothing drawn beyond it). A stroke that joins no road or rails
  is in `said`, which `from_strokes` fills."""
  import numpy as np
  out = list(said or [])
  for b in bridges:
    steps = np.linspace(-b.half, b.half, max(int(b.length), 2))
    inside = [bool(wet(*b.world(u))) for u in steps]
    ends_wet = [bool(wet(*b.world(-b.half))), bool(wet(*b.world(b.half)))]
    if not any(inside):
      out.append(f"{b.name}: the stroke at {b.x:.0f} {b.y:.0f} crosses no water")
    elif any(ends_wet):
      out.append(f"{b.name}: the stroke at {b.x:.0f} {b.y:.0f} misses a bank: its {'first' if ends_wet[0] else 'last'} end, "
                 f"{'%.0f %.0f' % b.world(-b.half if ends_wet[0] else b.half)}, is in the water")
  for a, z, length in wet_runs(lines, wet):
    if not any(b.covers(*a, 2.0) or b.covers(*z, 2.0) for b in bridges):
      out.append(f"a road goes through {length:.0f} units of water from {a[0]:.0f} {a[1]:.0f} to {z[0]:.0f} {z[1]:.0f} with no bridge")
  for (x, y), (dx, dy) in ends:
    if any(abs(b.local(x, y)[0]) <= b.half + NEAR_DECK and abs(b.local(x, y)[1]) <= b.width / 2 + NEAR_DECK for b in bridges):
      continue
    ahead = [t for t in np.arange(0.0, LOOK_WATER, 4.0) if wet(x + dx * t, y + dy * t)]
    if not ahead:
      continue
    t = ahead[0]
    while t < LOOK_BEYOND and wet(x + dx * t, y + dy * t):
      t += 4.0
    for u in np.arange(t, t + LOOK_ROAD, 4.0):
      px, py = x + dx * u, y + dy * u
      if any(there(px - dy * v, py + dx * v) for v in (-8.0, 0.0, 8.0)):
        out.append(f"a path stops at the water at {x:.0f} {y:.0f} and is drawn again at {px:.0f} {py:.0f}, {u:.0f} units on, with no bridge")
        break
  return out


def widths_by_path(terrain, size: float, args, rails_mask=None):
  """`widths_of` for `from_strokes`: what a stroke joins at its ends, rails where the railway's mask lies within REACH_PATH units of an end, else the road
  nearest an end, as wide as `roadnet` measures it (`--road-width`, `--main-roads`), or a main road's width where the map has no widths."""
  import numpy as np
  from . import roadwidths
  pixels = terrain.shape[0]
  rail_points = None
  if rails_mask is not None:
    rows, cols = np.nonzero(rails_mask)
    rail_points = np.column_stack((-size / 2 + (cols + 0.5) * size / pixels, size / 2 - (rows + 0.5) * size / pixels))
  widths, deep = roadwidths.from_arguments(args, terrain, BridgeError, size)
  points = edge_widths = None
  if widths is not None:
    g, fields = roadwidths.road_lines(terrain[..., 0], size)
    per = roadwidths.branch_widths(g, deep, widths)
    points = np.vstack([e.pts for e in g.edges.values()])
    edge_widths = np.concatenate([np.full(len(e.pts), per[k]) for k, e in g.edges.items()])
  from scipy.spatial import cKDTree
  rail_tree = cKDTree(rail_points) if rail_points is not None and len(rail_points) else None
  road_tree = cKDTree(points) if points is not None else None

  def widths_of(x0, y0, x1, y1):
    ends = [(x0, y0), (x1, y1)]
    if rail_tree is not None and min(rail_tree.query(p)[0] for p in ends) <= REACH_PATH:
      return "rail", KINDS["rail"]
    if road_tree is not None:
      d, i = min((road_tree.query(p) for p in ends), key=lambda r: r[0])
      if d <= REACH_PATH * 3:
        return "road", float(edge_widths[i])
    return None
  return widths_of


def problems(found, terrain, size: float, args, rails, widths_of):
  """`check` of the bridges against the terrain map's roads and water and the railway's mask."""
  import numpy as np
  from . import roadwidths
  pixels = terrain.shape[0]
  blue, red = terrain[..., 2] > 0.5, terrain[..., 0] > 0.5

  def sampled(image):
    def at(x, y):
      c, r = int((x + size / 2) / size * pixels), int((size / 2 - y) / size * pixels)
      return 0 <= r < pixels and 0 <= c < pixels and bool(image[r, c])
    return at
  road_there, rail_there = sampled(red), sampled(rails if rails is not None else np.zeros_like(red))
  g = roadwidths.road_lines(terrain[..., 0], size)[0] if red.any() else None
  lines = [e.pts for e in g.edges.values()] if g is not None else []
  said = []
  for b in found:
    ends = [b.world(-b.half), b.world(b.half)]
    if widths_of(*ends[0], *ends[1]) is None:
      said.append(f"{b.name}: the stroke at {b.x:.0f} {b.y:.0f} joins no road and no rails")
  return check(found, path_ends(rails, size), sampled(blue), lambda x, y: road_there(x, y) or rail_there(x, y), size, said, lines)


def run_strokes(args) -> int:
  import numpy as np
  import mapfile
  from PIL import Image
  from toolcommon import load_rgb
  try:
    layer = np.asarray(Image.open(args.strokes).convert("L"), dtype=np.float32) / 255.0
    terrain = load_rgb(args.terrain, BridgeError, "terrain map", np.float32)
    rails = np.asarray(Image.open(args.rails_mask).convert("L")) > 127 if args.rails_mask else None
    widths_of = widths_by_path(terrain, args.size, args, rails)
    found, said = from_strokes(layer, args.size, widths_of)
    said += problems(found, terrain, args.size, args, rails, widths_of)
  except (BridgeError, OSError) as e:
    print(f"terrainfu bridges: {e}", file=sys.stderr)
    return 1
  for line in said:
    print("terrainfu bridges: " + line, file=sys.stderr)
  head = "The bridges of this map, as its painting's layer `bridges` draws them: by `terrainfu bridges --strokes`. `bridgefu` reads it."
  mapfile.write_atomic(args.output, format_file(found, head))
  print(f"terrainfu bridges: {len(found)} bridges from the layer, written to {args.output}", file=sys.stderr)
  return 0


def run(args) -> int:
  import numpy as np
  import mapfile
  from toolcommon import load_rgb
  from . import roadnet, roadwidths
  if args.strokes:
    return run_strokes(args)
  if not args.hubs:
    print("terrainfu bridges: --hubs (or --strokes) is needed", file=sys.stderr)
    return 1
  try:
    spec = roadnet.read_spec(args.hubs, args.reach or roadnet.REACH)
    terrain = load_rgb(args.terrain, BridgeError, "terrain map", np.float32)
    widths, deep = roadwidths.from_arguments(args, terrain, BridgeError, args.size)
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
    try:
      mapfile.write_atomic(args.output, format_file(bridges, head))
    except OSError as e:
      print(f"terrainfu bridges: {e}", file=sys.stderr)
      return 1
  print(f"terrainfu bridges: {len(bridges)} bridges of {len(found)} crossings" + ("" if args.dry_run else f", written to {args.output}"),
        file=sys.stderr)
  return 0
