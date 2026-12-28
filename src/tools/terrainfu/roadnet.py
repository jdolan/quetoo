"""Write a map's roads out as `path_corner` entities, for the vehicles that drive on them.

A vehicle that samples the painted ground to find its road must know a road a few units wide from a mask a pixel or two
across, and cannot say which way to turn at a junction. This reads the roads once, from the terrain map's red, by the blur
and threshold that `terrainfu ground` paints them with, so that its corners lie under the painted road, and writes them
as the chains of corners that the game's vehicles follow:

- a road is two chains of corners, a lane each, each about a lane's width from the road's centre on the right of its
  travel, or on the left where the country drives on it (`--drive left`); the corners of the two lanes lie two by two,
  and each corner's `reverse` is the one beside it in the other lane, where a vehicle turns round;
- a corner stands at each bend, and no two are more than `--gap` apart, so that a straight run between two corners lies
  within the road's width: each straight of each lane is tested against the painted road;
- where roads meet, every lane that leaves the junction begins with a corner of the same name, `j<n>`, and every lane
  that comes to it ends with a `target` of that name: Quetoo's choice among the corners of one name is the fork. A lane
  that comes to a dead end has no `target`, and a vehicle turns there by its `reverse`;
- only the roads between a map's **hubs**, the places that its file of hubs lists, are written, and not the whole
  network, which is a corner every 50 m in two lanes: a map's 75 to 430 kilometres of road would be 3,000 to 17,000
  corners. Each hub's nearest corners carry its name in `hub`, and the roads between hubs are the shortest, a spanning
  tree of them and each hub's few nearest neighbours, and any pair that the file links;
- a road is cut where it comes to water, the river's bank and `--bank` more, as no map's roads but London's have bridges:
  the chains end there, and the crossings are listed in the file's head.

The file is a map's `scenarios/<map>/_roads.ent`, which the game reads whole, and never through the scenario overlay, which
would merge the corners of one name. The same reading of a mask as a net of chains, `mask_graph`, and the corners laid along
one, `lanes`, serve rivers and railways, which want the same: a river's lane is a direction, and a vessel takes either.

The file of hubs is JSON, with `//` comments allowed:

    { "drive": "right",
      "hubs": [ { "name": "bertangles", "kind": "aerodrome", "at": [-6821.5, 3318.5] },
                { "name": "frise", "kind": "village", "at": [1149, -3912], "reach": 150 } ],
      "links": [ ["frise", "bertangles"] ] }

A hub joins the road nearest it, within its `reach` (`--reach`, 300 units) or the tool stops and says which hub lies
how far from any road. It needs numpy, scipy, scikit-image and Pillow, as `terrainfu map` does.
"""

import json
import math
import re
import sys
from dataclasses import dataclass, field

import numpy as np

from toolcommon import load_rgb


class RoadnetError(ValueError):
  pass


# a lane's distance from its road's centre, in units
LANE = 1.5
# the most between two corners, and how far a straight between them may lie from the road's centre-line
GAP = 100.0
EPS = 2.0
# how far inside the road's edge a lane must stay: not at all, but for the half unit of verge that is painted along it; a corner
# or a straight that is farther off than that but within SLACK is where the painting pinches the road, which is reported and
# not stopped for; and the road beside the water that is left off
MARGIN = -0.5
SLACK = 3.0
BANK = 12.0
# a branch of a junction that ends in nothing and is shorter than this is the painting's noise, and two junctions this
# close are one; a loop shorter than LOOP is a blot
SPUR = 40.0
JOIN = 25.0
LOOP = 60.0
# the centre-line is made smooth over this, a sigma in units, and drawn at this spacing
SMOOTH = 6.0
STEP = 1.0
# how far from a junction's centre its lanes begin, the first that lets every straight across it lie on the road
SETBACKS = (8.0, 6.0, 4.0, 2.5, 1.0)
# a dead end's lanes stop this far short of the road's end
DEAD_END = 4.0
# the corner that follows a junction's first corner stands about this far from it
NEAR_GATE = 10.0
# a hub reaches this far for a road
REACH = 300.0
# each hub is joined to this many of its nearest hubs, besides a spanning tree of them all
NEAR = 2
# a hub that no other hub's road reaches takes the roads within this far of it, by road, to the next junction
DISTRICT = 600.0


# ---------------------------------------------------------------------------------------------------------------------
# the painted roads, as distances

@dataclass
class Fields:
  """The signed distances, in units, to a map's painted road and water at the `pixels` texels of a ground `size` across:
  `inside` is how far within the road's edge, negative without, and `water` the distance from the water's edge, negative
  within it."""
  inside: np.ndarray
  water: np.ndarray
  size: float
  pixels: int

  @property
  def texel(self) -> float:
    return self.size / self.pixels

  def at(self, field, x, y):
    """The field, bilinearly, at the points x, y, which lie on the ground's units."""
    from scipy.ndimage import map_coordinates
    scalar = np.ndim(x) == 0 and np.ndim(y) == 0
    x, y = np.atleast_1d(np.asarray(x, dtype=np.float64)), np.atleast_1d(np.asarray(y, dtype=np.float64))
    rows = (self.size / 2 - y) / self.texel - 0.5
    cols = (x + self.size / 2) / self.texel - 0.5
    out = map_coordinates(field, (rows, cols), order=1, mode="nearest")
    return float(out[0]) if scalar else out

  def road(self, x, y):
    return self.at(self.inside, x, y)

  def wet(self, x, y):
    return self.at(self.water, x, y)

  def xy(self, rows, cols):
    """The units at the texels' centres."""
    return (-self.size / 2 + (np.asarray(cols) + 0.5) * self.texel, self.size / 2 - (np.asarray(rows) + 0.5) * self.texel)


def read_fields(terrain, size: float, pixels: int) -> Fields:
  """The painted road and water of a terrain map, an array of its red, green and blue, 0 to 1, over `size` units."""
  from .ground import river_edge_distance, road_edge_distance
  texel = size / pixels
  inside = -road_edge_distance(terrain[..., 0].astype(np.float32), pixels, texel)
  water = river_edge_distance(terrain[..., 2].astype(np.float32), pixels, texel)
  return Fields(inside, water, size, pixels)


# ---------------------------------------------------------------------------------------------------------------------
# a net of chains

def length(pts) -> float:
  return float(np.hypot(*np.diff(pts, axis=0).T).sum()) if len(pts) > 1 else 0.0


def resample(pts, step: float = STEP):
  """The polyline at an even spacing of about `step` along it, from its first point to its last."""
  pts = np.asarray(pts, dtype=np.float64)
  d = np.hypot(*np.diff(pts, axis=0).T)
  s = np.concatenate(([0.0], np.cumsum(d)))
  if s[-1] < 1e-9:
    return pts[:1].copy()
  n = max(2, int(math.ceil(s[-1] / step)) + 1)
  t = np.linspace(0.0, s[-1], n)
  return np.column_stack((np.interp(t, s, pts[:, 0]), np.interp(t, s, pts[:, 1])))


def smooth(pts, sigma: float = SMOOTH, step: float = STEP):
  """The polyline, resampled and smoothed along its length by a Gaussian of `sigma`, its ends where they were: the pixels'
  steps and the skeleton's wander are not a road's."""
  from scipy.ndimage import gaussian_filter1d
  pts = resample(pts, step)
  if len(pts) < 4 or sigma <= 0:
    return pts
  width = int(math.ceil(3 * sigma / step))
  padded = np.pad(pts, ((width, width), (0, 0)), mode="reflect", reflect_type="odd")
  out = gaussian_filter1d(padded, sigma / step, axis=0, mode="nearest")[width:-width]
  out[0], out[-1] = pts[0], pts[-1]
  return out


@dataclass
class Edge:
  """A stretch of road between two nodes: its points from `a` to `b`, and where along them a hub stands that is no node."""
  a: int
  b: int
  pts: np.ndarray
  pins: list = field(default_factory=list)  # (index into pts, hub name)

  @property
  def length(self) -> float:
    return length(self.pts)


class Graph:
  """Nodes, junctions and ends of roads, and the edges between them."""

  def __init__(self):
    self.nodes = {}
    self.edges = {}
    self.hubs = {}  # node -> the names of the hubs that stand on it
    self._node = 0
    self._edge = 0

  def add_node(self, p) -> int:
    self.nodes[self._node] = np.asarray(p, dtype=np.float64)
    self._node += 1
    return self._node - 1

  def add_edge(self, a: int, b: int, pts, pins=None) -> int:
    self.edges[self._edge] = Edge(a, b, np.asarray(pts, dtype=np.float64), list(pins or []))
    self._edge += 1
    return self._edge - 1

  def incident(self) -> dict:
    """For each node, the (edge, end) pairs that meet there, end 0 where the edge begins and 1 where it ends: a loop that
    begins and ends at one node is in its list twice."""
    inc = {n: [] for n in self.nodes}
    for e, edge in self.edges.items():
      inc[edge.a].append((e, 0))
      inc[edge.b].append((e, 1))
    return inc

  def copy(self) -> "Graph":
    g = Graph()
    g.nodes = {n: p.copy() for n, p in self.nodes.items()}
    g.edges = {e: Edge(x.a, x.b, x.pts.copy(), list(x.pins)) for e, x in self.edges.items()}
    g.hubs = {n: list(h) for n, h in self.hubs.items()}
    g._node, g._edge = self._node, self._edge
    return g

  def drop_bare_nodes(self):
    used = {n for edge in self.edges.values() for n in (edge.a, edge.b)}
    for n in list(self.nodes):
      if n not in used:
        del self.nodes[n]
        self.hubs.pop(n, None)

  def merge_through(self, pin: bool = False):
    """Joins the two edges at each node that only two meet at: it is no junction. A hub that stands on such a node
    keeps it, unless `pin`, which pins the hub to the joined edge, at the node's place along it."""
    changed = True
    while changed:
      changed = False
      inc = self.incident()
      for n, ends in inc.items():
        if len(ends) != 2 or (n in self.hubs and not pin) or ends[0][0] == ends[1][0]:
          continue
        (e1, end1), (e2, end2) = ends
        one, two = self.edges[e1], self.edges[e2]
        # the first runs to n and the second from it
        pts1, pins1 = (one.pts, one.pins) if end1 == 1 else (one.pts[::-1], [(len(one.pts) - 1 - i, h) for i, h in one.pins])
        other1 = one.a if end1 == 1 else one.b
        pts2, pins2 = (two.pts, two.pins) if end2 == 0 else (two.pts[::-1], [(len(two.pts) - 1 - i, h) for i, h in two.pins])
        other2 = two.b if end2 == 0 else two.a
        base = len(pts1) - 1
        pts = np.vstack((pts1, pts2[1:]))
        pins = list(pins1) + [(base + i, h) for i, h in pins2] + [(base, h) for h in self.hubs.pop(n, [])]
        del self.edges[e1], self.edges[e2], self.nodes[n]
        self.add_edge(other1, other2, pts, pins)
        changed = True
        break

  def clean(self):
    self.drop_bare_nodes()
    self.merge_through()


def mask_graph(mask, fields: Fields) -> Graph:
  """The net of roads a mask holds, as a graph: the mask thinned to a line a texel wide, its junctions' pixels each a node
  at their centre, its ends nodes, and the lines between them edges, as the units of the map."""
  from scipy import ndimage
  from skimage.morphology import skeletonize

  rows = np.flatnonzero(mask.any(axis=1))
  g = Graph()
  if not len(rows):
    return g
  cols = np.flatnonzero(mask.any(axis=0))
  r0, r1, c0, c1 = max(rows[0] - 2, 0), rows[-1] + 3, max(cols[0] - 2, 0), cols[-1] + 3
  skeleton = skeletonize(mask[r0:r1, c0:c1])
  ones = np.ones((3, 3), dtype=np.uint8)
  count = ndimage.convolve(skeleton.astype(np.uint8), ones, mode="constant", cval=0) - skeleton.astype(np.uint8)
  junction = skeleton & (count >= 3)
  clusters, n_clusters = ndimage.label(junction, structure=ones)
  parts, n_parts = ndimage.label(skeleton & ~junction, structure=ones)

  def xy(r, c):
    x, y = fields.xy(r + r0, c + c0)
    return np.array([float(x), float(y)])

  # a node at the centre of each junction's pixels
  node_of = {}
  if n_clusters:
    jr, jc = np.nonzero(junction)
    jl = clusters[jr, jc]
    sums = np.bincount(jl, minlength=n_clusters + 1)
    cr = np.bincount(jl, weights=jr, minlength=n_clusters + 1) / np.maximum(sums, 1)
    cc = np.bincount(jl, weights=jc, minlength=n_clusters + 1) / np.maximum(sums, 1)
    for k in range(1, n_clusters + 1):
      if sums[k]:
        node_of[("j", k)] = g.add_node(xy(cr[k], cc[k]))

  pr, pc = np.nonzero(skeleton & ~junction)
  pl = parts[pr, pc]
  order = np.argsort(pl, kind="stable")
  pr, pc, pl = pr[order], pc[order], pl[order]
  bounds = np.flatnonzero(np.diff(pl)) + 1
  height, width = skeleton.shape
  for seg_r, seg_c in zip(np.split(pr, bounds), np.split(pc, bounds)):
    if not len(seg_r):
      continue
    pixels = list(zip(seg_r.tolist(), seg_c.tolist()))
    there = set(pixels)

    def near(p, among):
      r, c = p
      return [(r + dr, c + dc) for dr in (-1, 0, 1) for dc in (-1, 0, 1) if (dr or dc) and (r + dr, c + dc) in among]

    ends = [p for p in pixels if len(near(p, there)) <= 1]
    start = min(ends) if ends else pixels[0]
    path, seen = [start], {start}
    while True:
      nxt = [q for q in near(path[-1], there) if q not in seen]
      if not nxt:
        break
      # an orthogonal neighbour before a diagonal one, so that a staircase is walked and not cut
      nxt.sort(key=lambda q: (q[0] != path[-1][0] and q[1] != path[-1][1], q))
      path.append(nxt[0])
      seen.add(nxt[0])
    if len(path) < 2 and not ends:
      continue

    def join(p):
      """The junction that a pixel touches, nearest, or None."""
      r, c = p
      found = {}
      for dr in (-1, 0, 1):
        for dc in (-1, 0, 1):
          rr, cc2 = r + dr, c + dc
          if 0 <= rr < height and 0 <= cc2 < width and clusters[rr, cc2]:
            found[int(clusters[rr, cc2])] = 1
      if not found:
        return None
      best = min(found, key=lambda k: float(np.hypot(*(g.nodes[node_of[("j", k)]] - xy(*p)))))
      return node_of[("j", best)]

    pts = [xy(r, c) for r, c in path]
    a, b = join(path[0]), join(path[-1])
    if a is None:
      a = g.add_node(pts[0])
    else:
      pts.insert(0, g.nodes[a])
    if b is None:
      b = g.add_node(pts[-1])
    else:
      pts.append(g.nodes[b])
    g.add_edge(a, b, pts)
  g.drop_bare_nodes()
  return g


def prune_spurs(g: Graph, spur: float = SPUR):
  """Drops each branch that ends in nothing and is shorter than `spur`, and each short bit of road that joins none."""
  inc = g.incident()
  for e, edge in list(g.edges.items()):
    if edge.length >= spur or edge.pins:
      continue
    da, db = len(inc[edge.a]), len(inc[edge.b])
    if edge.a != edge.b and ((da == 1 and db != 2) or (db == 1 and da != 2)):
      if edge.a in g.hubs or edge.b in g.hubs:
        continue
      del g.edges[e]
      inc = g.incident()
  g.clean()


def contract(g: Graph, join: float = JOIN, loop: float = LOOP):
  """Joins two junctions that lie less than `join` apart into one, at their midpoint, and drops the little loops and the
  doubled short edges that a blot of road leaves."""
  while True:
    inc = g.incident()
    short = [(edge.length, e) for e, edge in g.edges.items()
             if edge.a != edge.b and edge.length < join and len(inc[edge.a]) >= 3 and len(inc[edge.b]) >= 3
             and edge.a not in g.hubs and edge.b not in g.hubs]
    if not short:
      break
    _, e = min(short)
    edge = g.edges.pop(e)
    mid = (g.nodes[edge.a] + g.nodes[edge.b]) / 2
    keep, gone = edge.a, edge.b
    g.nodes[keep] = mid
    for other in g.edges.values():
      if other.a == gone:
        other.a = keep
      if other.b == gone:
        other.b = keep
    del g.nodes[gone]
    for other in g.edges.values():
      if other.a == keep:
        other.pts[0] = mid
      if other.b == keep:
        other.pts[-1] = mid
  for e, edge in list(g.edges.items()):
    if edge.a == edge.b and edge.length < loop and not edge.pins:
      del g.edges[e]
  seen = {}
  for e, edge in sorted(g.edges.items(), key=lambda kv: kv[1].length):
    key = (min(edge.a, edge.b), max(edge.a, edge.b))
    if edge.a != edge.b and key in seen and edge.length < 2 * join + 20.0 and not edge.pins:
      del g.edges[e]
    else:
      seen.setdefault(key, e)
  g.clean()


def smooth_edges(g: Graph, sigma: float = SMOOTH):
  for edge in g.edges.values():
    edge.pts = smooth(edge.pts, sigma)


def centre_edges(g: Graph, fields: Fields, reach: float = 15.0, taper: float = 10.0, sigma: float = 5.0):
  """Moves each edge onto the middle of the painted road that it runs along. A line thinned from a mask lies up to a texel
  off the road's centre, which is a lane's width on a narrow road: so across the road at each point, its two edges are
  found, as far as `reach`, and the point moved to halfway between them, the moves smoothed along the road and tapered to
  nothing within `taper` of a node. Where an edge is not found on both sides, at a junction's mouth or in a village's square,
  the point stays."""
  from scipy.ndimage import gaussian_filter1d
  offsets = np.arange(-reach, reach + 1e-9, 0.25)
  mid = len(offsets) // 2
  for edge in g.edges.values():
    P = edge.pts
    n = len(P)
    if n < 5:
      continue
    along = arclength(P)
    tangent = np.gradient(gaussian_filter1d(P, 2.0, axis=0, mode="nearest"), axis=0)
    normal = left(tangent)
    X = P[:, 0, None] + normal[:, 0, None] * offsets[None, :]
    Y = P[:, 1, None] + normal[:, 1, None] * offsets[None, :]
    V = fields.road(X.ravel(), Y.ravel()).reshape(X.shape)
    top = np.argmax(V, axis=1)
    columns = np.arange(len(offsets))[None, :]
    outward = (V <= 0.0) & (columns > top[:, None])
    inward = (V <= 0.0) & (columns < top[:, None])
    has_left, has_right = outward.any(axis=1), inward.any(axis=1)
    j = np.argmax(outward, axis=1)
    i = len(offsets) - 1 - np.argmax(inward[:, ::-1], axis=1)
    rows = np.arange(n)
    # where the road's value falls through zero, between the sample before and the one at the edge
    def crossing(a, b):
      va, vb = V[rows, a], V[rows, b]
      t = np.where(va - vb > 1e-9, va / np.maximum(va - vb, 1e-9), 0.5)
      return offsets[a] + (offsets[b] - offsets[a]) * np.clip(t, 0.0, 1.0)
    t_left = crossing(np.maximum(j - 1, 0), j)
    t_right = crossing(np.minimum(i + 1, len(offsets) - 1), i)
    found = has_left & has_right & (V[rows, top] > 0.0)
    if not found.any():
      continue
    shift = np.where(found, (t_left + t_right) / 2.0, np.nan)
    # a point not found takes its neighbours', so that the smoothing has something to smooth
    good = np.flatnonzero(found)
    shift = np.interp(along, along[good], shift[good])
    shift = gaussian_filter1d(shift, sigma, mode="nearest")
    ramp = np.clip(np.minimum(along, along[-1] - along) / taper, 0.0, 1.0)
    edge.pts = P + normal * (shift * ramp * ramp * (3 - 2 * ramp))[:, None]


def cut_water(g: Graph, fields: Fields, bank: float = BANK, minimum: float = SPUR):
  """Cuts each edge where it comes within `bank` of the water, the road there left off, and returns the crossings:
  each a dict of where the road enters the water's bank, and where it leaves."""
  crossings = []
  for e in list(g.edges):
    edge = g.edges[e]
    depth = fields.wet(edge.pts[:, 0], edge.pts[:, 1])
    if not (depth < 0).any():
      # a road that runs by the water without entering it is left as it is
      continue
    # the road that is cut is each stretch within `bank` of the water that goes into it: one that goes no nearer is dry ground
    from scipy.ndimage import label
    near, count = label(depth < bank)
    wet = np.zeros(len(depth), dtype=bool)
    for k in range(1, count + 1):
      if (depth[near == k] < 0).any():
        wet |= near == k
    del g.edges[e]
    # the runs, wet and dry, of the edge's points
    change = np.flatnonzero(np.diff(wet.astype(np.int8))) + 1
    starts = np.concatenate(([0], change))
    ends = np.concatenate((change, [len(wet)]))
    pieces = []
    for s, t in zip(starts, ends):
      if wet[s]:
        # a crossing: from the last dry point before it to the first dry point after it
        crossings.append({"in": edge.pts[max(s - 1, 0)].copy(), "out": edge.pts[min(t, len(wet) - 1)].copy(),
                          "length": length(edge.pts[max(s - 1, 0):min(t, len(wet) - 1) + 1]),
                          "wet": float(np.count_nonzero(fields.wet(*edge.pts[s:t].T) < 0)) * STEP,
                          "open": bool(s == 0 or t == len(wet))})
      else:
        pieces.append((s, t))
    for s, t in pieces:
      a = edge.a if s == 0 else g.add_node(edge.pts[s])
      b = edge.b if t == len(wet) else g.add_node(edge.pts[t - 1])
      pins = [(i - s, h) for i, h in edge.pins if s <= i < t]
      if t - s >= 2:
        g.add_edge(a, b, edge.pts[s:t], pins)
    for n in (edge.a, edge.b):
      if n in g.hubs and n in g.nodes and fields.wet(*g.nodes[n]) < bank:
        g.hubs.pop(n, None)
  g.drop_bare_nodes()
  prune_spurs(g, minimum)
  return crossings


# ---------------------------------------------------------------------------------------------------------------------
# hubs, and the roads between them

@dataclass
class Hub:
  name: str
  kind: str
  x: float
  y: float
  reach: float = REACH
  optional: bool = False


def read_spec(path: str, reach: float = REACH) -> dict:
  """The file of a map's hubs: its hubs, its links between them and the side its country drives on."""
  try:
    with open(path, encoding="utf-8") as f:
      text = f.read()
  except OSError as e:
    raise RoadnetError(f"cannot read the hubs {path}: {e}") from e
  text = re.sub(r"^\s*//.*$", "", text, flags=re.MULTILINE)
  try:
    spec = json.loads(text)
  except json.JSONDecodeError as e:
    raise RoadnetError(f"{path}: not JSON: {e}") from e
  return parse_spec(spec, path, reach)


def parse_spec(spec: dict, where: str = "the hubs", reach: float = REACH) -> dict:
  if not isinstance(spec, dict) or not isinstance(spec.get("hubs"), list):
    raise RoadnetError(f"{where} needs a list of \"hubs\"")
  drive = spec.get("drive", "right")
  if drive not in ("right", "left"):
    raise RoadnetError(f"{where}: \"drive\" is \"right\" or \"left\", not {drive!r}")
  hubs, names = [], set()
  for i, h in enumerate(spec["hubs"]):
    try:
      name, (x, y) = h["name"], h["at"]
      hub = Hub(name, h.get("kind", "hub"), float(x), float(y), float(h.get("reach", reach)), bool(h.get("optional", False)))
    except (KeyError, TypeError, ValueError) as e:
      raise RoadnetError(f"{where}: hub {i + 1} wants a \"name\" and an \"at\" of [x, y]: {e!r}") from e
    if not re.fullmatch(r"[a-z0-9_-]+", name):
      raise RoadnetError(f"{where}: hub name {name!r} is lower case letters, digits, - and _ alone")
    if name in names:
      raise RoadnetError(f"{where}: hub {name} is listed twice")
    names.add(name)
    hubs.append(hub)
  links = []
  for pair in spec.get("links", []):
    if not (isinstance(pair, list) and len(pair) == 2 and all(n in names for n in pair)):
      raise RoadnetError(f"{where}: a link is a pair of the hubs' names, not {pair!r}")
    links.append((pair[0], pair[1]))
  return {"drive": drive, "hubs": hubs, "links": links, "near": int(spec.get("near", NEAR)),
          "district": float(spec.get("district", DISTRICT))}


def attach_hubs(g: Graph, hubs) -> dict:
  """Stands each hub on the road nearest it, within its reach: a node where one stands, else the edge is split there, at a
  node that no junction is. Returns each hub's distance from the road and the node, and the optional hubs, with their
  distances, that no road came within reach of."""
  from scipy.spatial import cKDTree
  if not g.edges:
    raise RoadnetError("the terrain map's red holds no road")
  owner, index, points = [], [], []
  for e, edge in g.edges.items():
    owner.extend([e] * len(edge.pts))
    index.extend(range(len(edge.pts)))
    points.append(edge.pts)
  tree = cKDTree(np.vstack(points))
  owner, index = np.array(owner), np.array(index)
  found, far, skipped = {}, [], {}
  for hub in hubs:
    d, k = tree.query([hub.x, hub.y])
    if d > hub.reach:
      if hub.optional:
        skipped[hub.name] = float(d)
        continue
      far.append(f"{hub.name} at {hub.x:g} {hub.y:g} lies {d:.0f} units from any road, beyond its reach of {hub.reach:g}")
    found[hub.name] = (int(owner[k]), int(index[k]), float(d))
  if far:
    raise RoadnetError(f"{len(far)} hubs have no road within their reach: move them, give each a longer \"reach\", or paint a "
                       "road to it:\n    " + "\n    ".join(far))
  # split each edge at its hubs, from the far end back, so that an index stays what it was
  by_edge = {}
  for name, (e, i, _) in found.items():
    by_edge.setdefault(e, []).append((i, name))
  nodes = {}
  for e, stands in by_edge.items():
    edge = g.edges[e]
    stands.sort()
    last = len(edge.pts) - 1
    cuts = []
    for i, name in stands:
      if i == 0:
        nodes[name] = edge.a
        g.hubs.setdefault(edge.a, []).append(name)
      elif i == last:
        nodes[name] = edge.b
        g.hubs.setdefault(edge.b, []).append(name)
      else:
        cuts.append((i, name))
    if not cuts:
      continue
    del g.edges[e]
    previous, first, ahead = edge.a, 0, edge.pts
    grouped = {}
    for i, name in cuts:
      grouped.setdefault(i, []).append(name)
    for i in sorted(grouped):
      n = g.add_node(edge.pts[i])
      g.hubs[n] = list(grouped[i])
      for name in grouped[i]:
        nodes[name] = n
      g.add_edge(previous, n, edge.pts[first:i + 1], [(j - first, h) for j, h in edge.pins if first <= j <= i])
      previous, first = n, i
    g.add_edge(previous, edge.b, edge.pts[first:], [(j - first, h) for j, h in edge.pins if j >= first])
  return {name: (found[name][2], nodes[name]) for name in found}, skipped


def routes(g: Graph, hubs, nodes: dict, links, near: int, district: float = 0.0) -> tuple:
  """The edges on the shortest roads between hubs: a spanning tree of them, each hub's `near` nearest and the links. A hub
  that no other hub's road reaches takes the roads within `district` of it, to the next junction. Returns those edges, and
  the names of the hubs that no other hub's road reaches."""
  from scipy.sparse import csr_matrix
  from scipy.sparse.csgraph import dijkstra, minimum_spanning_tree

  ids = {n: i for i, n in enumerate(g.nodes)}
  best = {}
  for e, edge in g.edges.items():
    key = (ids[edge.a], ids[edge.b])
    if key[0] != key[1] and (key not in best or edge.length < best[key][0]):
      best[key] = (edge.length, e)
  rows = [k[0] for k in best] + [k[1] for k in best]
  cols = [k[1] for k in best] + [k[0] for k in best]
  data = [v[0] for v in best.values()] * 2
  matrix = csr_matrix((data, (rows, cols)), shape=(len(ids), len(ids)))
  names = [h.name for h in hubs]
  sources = [ids[nodes[n]] for n in names]
  dist, pred = dijkstra(matrix, directed=False, indices=sources, return_predecessors=True)
  pairs = set()
  for a, b in links:
    pairs.add((a, b))
  hub_dist = np.array([[dist[i, sources[j]] for j in range(len(names))] for i in range(len(names))])
  finite = np.where(np.isfinite(hub_dist), hub_dist, 0.0)
  if len(names) > 1:
    tree = minimum_spanning_tree(csr_matrix(finite + 1e-9 * (finite > 0))).tocoo()
    for i, j in zip(tree.row, tree.col):
      pairs.add((names[i], names[j]))
  for i, name in enumerate(names):
    order = [j for j in np.argsort(hub_dist[i]) if j != i and np.isfinite(hub_dist[i, j])]
    for j in order[:near]:
      pairs.add((name, names[j]))
  edge_of = {}
  for (a, b), (_, e) in best.items():
    edge_of[(a, b)] = e
    edge_of[(b, a)] = e
  keep, joined = set(), set()
  for a, b in pairs:
    i, j = names.index(a), names.index(b)
    if not np.isfinite(hub_dist[i, j]):
      continue
    joined.update((a, b))
    node = sources[j]
    while node != sources[i]:
      before = pred[i, node]
      if before < 0:
        break
      keep.add(edge_of[(int(before), int(node))])
      node = before
  # a hub that no other hub's road reaches has its own district
  lonely = [n for n in names if n not in joined]
  if district > 0:
    for i, name in enumerate(names):
      if name in joined:
        continue
      for e, edge in g.edges.items():
        if min(dist[i, ids[edge.a]], dist[i, ids[edge.b]]) < district:
          keep.add(e)
  return keep, lonely


def keep_edges(g: Graph, keep) -> Graph:
  """The graph of the edges `keep`, and the hubs on their nodes."""
  out = g.copy()
  for e in list(out.edges):
    if e not in keep:
      del out.edges[e]
  out.drop_bare_nodes()
  out.merge_through(pin=True)
  return out


# ---------------------------------------------------------------------------------------------------------------------
# lanes and corners

def left(v):
  """The unit vector a quarter turn left of v (a row, or rows)."""
  v = np.asarray(v, dtype=np.float64)
  n = np.hypot(v[..., 0], v[..., 1])[..., None]
  v = v / np.maximum(n, 1e-12)
  return np.stack((-v[..., 1], v[..., 0]), axis=-1)


def chord_depth(fields: Fields, p, q) -> float:
  """How far inside the painted road the straight from p to q goes at its worst, tested every unit: negative where it leaves."""
  d = float(np.hypot(*(np.asarray(q) - np.asarray(p))))
  t = np.linspace(0.0, 1.0, max(2, int(math.ceil(d / STEP)) + 1))
  x = p[0] + (q[0] - p[0]) * t
  y = p[1] + (q[1] - p[1]) * t
  return float(fields.road(x, y).min())


def chord_inside(fields: Fields, p, q, margin: float = MARGIN) -> bool:
  """Whether the straight from p to q lies within the painted road, `margin` inside its edge."""
  return chord_depth(fields, p, q) >= margin


def lane_points(centres, offset: float, side: int):
  """The lane that runs alongside the corners `centres`, `offset` from them on `side` (+1 their left, -1 their right), each
  point along the bisector of the two chords that meet there, as far out as keeps the lane `offset` from both."""
  c = np.asarray(centres, dtype=np.float64)
  n = len(c)
  offset = np.broadcast_to(np.asarray(offset, dtype=np.float64), (n,))[:, None]
  if n < 2:
    return c.copy()
  d = np.diff(c, axis=0)
  nl = left(d)
  normal = np.empty_like(c)
  scale = np.ones(n)
  normal[0], normal[-1] = nl[0], nl[-1]
  if n > 2:
    bis = nl[:-1] + nl[1:]
    norm = np.hypot(bis[:, 0], bis[:, 1])
    ok = norm > 1e-9
    bis[ok] /= norm[ok][:, None]
    bis[~ok] = nl[1:][~ok]
    normal[1:-1] = bis
    cos = np.maximum((bis * nl[1:]).sum(axis=1), 0.5)
    scale[1:-1] = 1.0 / cos
  return c + side * offset * (normal * scale[:, None])


def straight_sound(D, i, j, fields: Fields, offset, gap: float = GAP, eps: float = EPS, margin: float = MARGIN):
  """Whether one straight from D[i] to D[j] will do for the road between them: no longer than `gap`, within `eps` of the
  road's centre-line at every point, and with the straights of both lanes, each `offset` out, on the painted road. If not,
  and it is the centre-line that it leaves, the index of the point farthest from it."""
  p, q = D[i], D[j]
  v = q - p
  run = float(np.hypot(*v))
  if run > gap:
    return False, None
  seg = D[i:j + 1] - p
  if run < 1e-9:
    deviation = np.hypot(seg[:, 0], seg[:, 1])
  else:
    deviation = np.abs(seg[:, 0] * v[1] - seg[:, 1] * v[0]) / run
  if deviation.max() > eps:
    return False, int(i + np.argmax(deviation))
  if run >= 1e-9:
    nl = left(v)
    off = float(offset[i:j + 1].min())
    for side in (-1, 1):
      if not chord_inside(fields, p + side * off * nl, q + side * off * nl, margin):
        return False, None
  return True, None


def place_corners(D, fields: Fields, offset, pins=(), gap: float = GAP, eps: float = EPS, margin: float = MARGIN):
  """The indices, into the polyline `D` drawn a unit apart, of the corners that a road's lanes turn on: the ends, the pins,
  and as many bends between as keep each straight within `eps` of the road's centre-line, no more than `gap` long, and
  with both lanes' straights on the painted road. The road is split where it strays most, and then each corner is dropped
  that the straight between its neighbours does without, so that there are no more than the road wants."""
  D = np.asarray(D, dtype=np.float64)
  offset = np.broadcast_to(np.asarray(offset, dtype=np.float64), (len(D),))
  marks = sorted({0, len(D) - 1} | set(int(i) for i in pins))
  chosen = set(marks)
  stack = [(a, b) for a, b in zip(marks[:-1], marks[1:])]
  while stack:
    i, j = stack.pop()
    if j - i <= 1:
      continue
    good, at = straight_sound(D, i, j, fields, offset, gap, eps, margin)
    if good:
      continue
    k = at if at is not None and i < at < j else (i + j) // 2
    chosen.add(k)
    stack.append((i, k))
    stack.append((k, j))
  idx = sorted(chosen)
  held = set(marks)
  k = 1
  while k < len(idx) - 1:
    if idx[k] not in held and straight_sound(D, idx[k - 1], idx[k + 1], fields, offset, gap, eps, margin)[0]:
      del idx[k]
    else:
      k += 1
  return idx


def straights_off(fields: Fields, lane, margin: float = MARGIN):
  return [k for k in range(len(lane) - 1) if not chord_inside(fields, lane[k], lane[k + 1], margin)]


@dataclass
class Chain:
  """A road between two nodes as the corners of its lanes: `forward` runs from a to b, `back` from b to a, and the two are
  the corners beside one another, in the same order."""
  a: int
  b: int
  centre: np.ndarray  # the corners on the road's centre-line
  forward: np.ndarray
  back: np.ndarray
  pins: list  # (corner index, hub name)
  off: int = 0  # how many straights are off the road
  offset: float = LANE


def arclength(pts):
  return np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))


def make_chain(edge: Edge, a_set: float, b_set: float, fields: Fields, side: int, lane: float = LANE, near=(False, False),
               dead=(False, False)) -> Chain:
  """The lanes of an edge, from `a_set` along it to `b_set` before its end, each up to `lane` from its centre, and nearer
  where the road is narrow. `side` is where its forward lane lies against its travel: -1 to the right. The edge's points
  are a unit or so apart already."""
  D = edge.pts
  s = arclength(D)
  total = s[-1]
  a_set = min(a_set, max(total / 2 - 1.0, 0.0))
  b_set = min(b_set, max(total / 2 - 1.0, 0.0))
  i0 = int(np.searchsorted(s, a_set))
  i1 = int(np.searchsorted(s, total - b_set, side="right")) - 1
  if i1 - i0 < 1:
    i0, i1 = 0, len(D) - 1
  # a road that ends in a point, or in a taper, is no road for two lanes where it is narrower than they are
  if dead[0] or dead[1]:
    wide = fields.road(D[:, 0], D[:, 1]) >= 1.5
    while dead[0] and i0 < i1 - 2 and not wide[i0]:
      i0 += 1
    while dead[1] and i1 > i0 + 2 and not wide[i1]:
      i1 -= 1
  sub = D[i0:i1 + 1]
  here = offsets_along(fields, sub, lane)
  pinned = [(i - i0, name) for i, name in edge.pins if i0 <= i <= i1]
  # at a junction's end the second corner stands close to the first, which is what a lane that turns round there goes to
  close = []
  if near[0]:
    close.append(int(np.searchsorted(s, s[i0] + NEAR_GATE)))
  if near[1]:
    close.append(int(np.searchsorted(s, s[i1] - NEAR_GATE)))
  close = [k - i0 for k in close if 0 < k - i0 < i1 - i0]
  idx = place_corners(sub, fields, here, [k for k, _ in pinned] + close)
  for _ in range(8):
    c = sub[idx]
    f, b = lane_points(c, here[idx], side), lane_points(c, here[idx], -side)
    bad = sorted(set(straights_off(fields, f)) | set(straights_off(fields, b)))
    more = {(idx[k] + idx[k + 1]) // 2 for k in bad if idx[k + 1] - idx[k] > 1}
    if not more:
      break
    idx = sorted(set(idx) | more)
  c = sub[idx]
  f, b = lane_points(c, here[idx], side), lane_points(c, here[idx], -side)
  bad = len(set(straights_off(fields, f)) | set(straights_off(fields, b)))
  return Chain(edge.a, edge.b, c, f, b, [(idx.index(k), name) for k, name in pinned], bad, float(here.mean()))


def offsets_along(fields: Fields, pts, lane: float = LANE):
  """A lane's distance from its road's centre at each of the points: `lane`, or less where the road is too narrow for two
  lanes that far apart, a road being as narrow as the painted road's depth at its centre is."""
  pts = np.asarray(pts, dtype=np.float64).reshape(-1, 2)
  return np.clip(0.45 * fields.road(pts[:, 0], pts[:, 1]), 0.15, lane)


def setbacks(g: Graph, fields: Fields, drive: str, lane: float = LANE) -> dict:
  """How far from each junction's centre the lanes that meet there begin: the first of `SETBACKS` for which every straight
  from a lane that comes to the junction to one that leaves it lies on the painted road. A dead end is a node that begins
  at the end of the road."""
  out_side = -1 if drive == "right" else 1
  inc = g.incident()
  result = {}
  for n, ends in inc.items():
    if len(ends) < 3:
      # a road's end is rounded, and a lane at its very tip is off it
      result[n] = DEAD_END
      continue
    best, best_bad = SETBACKS[-1], None
    for s in SETBACKS:
      arrive, leave = [], []
      for e, end in ends:
        edge = g.edges[e]
        D = edge.pts if end == 0 else edge.pts[::-1]
        along = arclength(D)
        i = min(int(np.searchsorted(along, min(s, along[-1] / 2))), len(D) - 2)
        j = min(int(np.searchsorted(along, along[i] + 4.0)), len(D) - 1)
        away = left(D[j] - D[i]) if j > i else left(D[-1] - D[0])
        off = float(offsets_along(fields, D[i], lane)[0])
        leave.append(D[i] + out_side * off * away)
        arrive.append(D[i] - out_side * off * away)
      bad = sum(1 for i, p in enumerate(arrive) for j, q in enumerate(leave) if i != j and not chord_inside(fields, p, q))
      if best_bad is None or bad < best_bad:
        best, best_bad = s, bad
      if bad == 0:
        break
    result[n] = best
  return result


@dataclass
class Corner:
  name: str
  x: float
  y: float
  z: float = 0.0
  target: str = ""
  reverse: str = ""
  hub: list = field(default_factory=list)
  net: str = "road"


def lanes(g: Graph, fields: Fields, drive: str = "right", lane: float = LANE, net: str = "road", first: int = 1) -> tuple:
  """The corners of every edge's two lanes, named and joined as the file describes. Returns the corners, in the order of the
  file, and how many straights lie off the road. The graph's edges are ordered by where they begin, so that a net drawn
  twice is named alike."""
  side = -1 if drive == "right" else 1
  inc = g.incident()
  junction = {n: len(ends) >= 3 for n, ends in inc.items()}
  back = setbacks(g, fields, drive, lane)
  order = sorted(g.edges, key=lambda e: (round(float(g.edges[e].pts[0][0]), 1), round(float(g.edges[e].pts[0][1]), 1),
                                         round(float(g.edges[e].pts[-1][0]), 1), round(float(g.edges[e].pts[-1][1]), 1)))
  corners, off = [], 0
  road_of = {}
  for road, e in enumerate(order, first):
    edge = g.edges[e]
    chain = make_chain(edge, back[edge.a], back[edge.b], fields, side, lane,
                       (junction[edge.a], junction[edge.b]), (len(inc[edge.a]) == 1, len(inc[edge.b]) == 1))
    off += chain.off
    m = len(chain.centre)
    fwd = [f"r{road}f{k}" for k in range(m)]
    bwd = [f"r{road}b{k}" for k in range(m)]
    if junction[edge.a]:
      fwd[0] = f"j{edge.a}"
    if junction[edge.b]:
      bwd[m - 1] = f"j{edge.b}"
    road_of[e] = (road, chain, fwd, bwd)
    unique_f, unique_b = [f"r{road}f{k}" for k in range(m)], [f"r{road}b{k}" for k in range(m)]
    for k in range(m):
      cf = Corner(fwd[k], *chain.forward[k], net=net)
      cb = Corner(bwd[k], *chain.back[k], net=net)
      cf.target = fwd[k + 1] if k + 1 < m else (f"j{edge.b}" if junction[edge.b] else "")
      cb.target = bwd[k - 1] if k > 0 else (f"j{edge.a}" if junction[edge.a] else "")
      # the corner beside it, but where that is a junction's shared name, the one after it
      cf.reverse = unique_b[k] if not (k == m - 1 and junction[edge.b]) else unique_b[max(m - 2, 0)]
      cb.reverse = unique_f[k] if not (k == 0 and junction[edge.a]) else unique_f[min(1, m - 1)]
      corners.extend((cf, cb))
    # a corner of the one name is a single place for each hub: they are labelled below
  return corners, off, road_of


def label_hubs(corners, hub_places: dict):
  """Writes each hub's name on the nearest corner to it, and on the corner beside that, in the other lane."""
  from scipy.spatial import cKDTree
  if not corners:
    return {}
  tree = cKDTree([(c.x, c.y) for c in corners])
  by_name = {}
  for c in corners:
    by_name.setdefault(c.name, []).append(c)
  where = {}
  for name, (x, y) in hub_places.items():
    d, k = tree.query([x, y])
    c = corners[int(k)]
    c.hub.append(name)
    partner = by_name.get(c.reverse, [None])[0]
    if partner is not None and partner is not c:
      partner.hub.append(name)
    where[name] = (c.name, float(d))
  return where


def heights_at(corners, heights, z_range, size: float):
  """Writes each corner's z, from a heightmap whose corner pixels' centres lie on the terrain's corners."""
  from scipy.ndimage import map_coordinates
  if not corners:
    return
  h, w = heights.shape
  x = np.array([c.x for c in corners])
  y = np.array([c.y for c in corners])
  rows = (size / 2 - y) / size * (h - 1)
  cols = (x + size / 2) / size * (w - 1)
  v = map_coordinates(heights, (rows, cols), order=1, mode="nearest")
  for c, z in zip(corners, z_range[0] + v * (z_range[1] - z_range[0])):
    c.z = float(z)


# ---------------------------------------------------------------------------------------------------------------------
# the file, and its check

def corner_text(c: Corner) -> str:
  keys = [("classname", "path_corner"), ("targetname", c.name)]
  if c.target:
    keys.append(("target", c.target))
  if c.reverse:
    keys.append(("reverse", c.reverse))
  if c.net != "road":
    keys.append(("net", c.net))
  if c.hub:
    keys.append(("hub", " ".join(c.hub)))
  keys.append(("origin", f"{c.x:.1f} {c.y:.1f} {c.z:.1f}"))
  return "{\n" + "".join(f'\t"{k}" "{v}"\n' for k, v in keys) + "}\n"


def parse_corners(entities) -> list:
  """The `path_corner`s of parsed entities, as corners."""
  corners = []
  for e in entities:
    if e.classname != "path_corner":
      continue
    k = e.keys
    try:
      x, y, z = (float(v) for v in k["origin"].split())
    except (KeyError, ValueError) as err:
      raise RoadnetError(f"path_corner {k.get('targetname', '?')} has no origin of x y z: {err!r}") from err
    corners.append(Corner(k.get("targetname", ""), x, y, z, k.get("target", ""), k.get("reverse", ""),
                          k.get("hub", "").split(), k.get("net", "road")))
  return corners


@dataclass
class Report:
  errors: list = field(default_factory=list)
  warnings: list = field(default_factory=list)
  corners: int = 0
  kilometres: float = 0.0
  longest: float = 0.0
  pieces: list = field(default_factory=list)  # (corners, kilometres, hubs) of each connected piece
  dead_ends: int = 0
  junctions: int = 0


def verify(corners, fields: Fields, margin: float = MARGIN, gap: float = GAP, hubs=None, links=()) -> Report:
  """Checks a net of corners against the painted road: each corner on the road, each straight between two corners inside it
  and none longer than `gap` (a junction's straights are short), every `target` and `reverse` a corner of the file, and
  the pieces that the lanes make; and, given the hubs and links, that each link's two hubs are joined by lanes."""
  rep = Report(corners=len(corners))
  by_name = {}
  for c in corners:
    by_name.setdefault(c.name, []).append(c)
  index = {id(c): i for i, c in enumerate(corners)}
  parent = list(range(len(corners)))

  def find(i):
    while parent[i] != i:
      parent[i] = parent[parent[i]]
      i = parent[i]
    return i

  def union(i, j):
    parent[find(i)] = find(j)

  off_corner, off_straight, long_straight, pinched = [], [], [], []
  total = 0.0
  for c in corners:
    if not c.name:
      rep.errors.append(f"a corner at {c.x:.0f} {c.y:.0f} has no targetname")
      continue
    if not c.target and not c.reverse:
      rep.errors.append(f"corner {c.name} has neither a target nor a reverse")
    if not c.target:
      rep.dead_ends += 1
    if c.target:
      if c.target not in by_name:
        rep.errors.append(f"corner {c.name} targets {c.target}, which no corner is named")
      else:
        ahead = by_name[c.target]
        if len(ahead) > 1:
          rep.junctions += 1
        for t in ahead:
          union(index[id(c)], index[id(t)])
          run = math.hypot(t.x - c.x, t.y - c.y)
          if len(ahead) == 1:
            total += run
            rep.longest = max(rep.longest, run)
            if run > gap + 1.0:
              long_straight.append(c.name)
          depth = chord_depth(fields, (c.x, c.y), (t.x, t.y))
          if depth < margin:
            (off_straight if depth < margin - SLACK else pinched).append((c.name, t.name))
    if c.reverse:
      beside = by_name.get(c.reverse)
      if beside is None:
        rep.errors.append(f"corner {c.name} reverses to {c.reverse}, which no corner is named")
      elif len(beside) > 1:
        rep.errors.append(f"corner {c.name} reverses to {c.reverse}, which {len(beside)} corners are named")
      else:
        union(index[id(c)], index[id(beside[0])])
        if math.hypot(beside[0].x - c.x, beside[0].y - c.y) > 30.0:
          rep.errors.append(f"corner {c.name} is more than 30 units from the corner {c.reverse} that it reverses to")
    depth = fields.road(c.x, c.y)
    if depth < margin:
      (off_corner if depth < margin - SLACK else pinched).append(c.name)
  for name, group in by_name.items():
    if len(group) > 1 and not re.fullmatch(r"j\d+", name):
      rep.errors.append(f"{len(group)} corners are named {name}, which is no junction's")
  at = {c.name: c for c in corners}

  def place(name):
    c = at.get(name)
    return f"{name} ({c.x:.0f} {c.y:.0f})" if c else name

  if off_corner:
    rep.errors.append(f"{len(off_corner)} corners are off the painted road, as {', '.join(place(n) for n in off_corner[:4])}")
  if off_straight:
    rep.errors.append(f"{len(off_straight)} straights between corners leave the painted road, as "
                      f"{', '.join(f'{place(a)} to {b}' for a, b in off_straight[:4])}")
  if pinched:
    spots = sorted({(round(at[n].x / 10) * 10, round(at[n].y / 10) * 10) for item in pinched for n in (item if isinstance(item, tuple) else (item,)) if n in at})
    rep.warnings.append(f"the painting pinches the road at {len(spots)} places, where corners lie on its verge, as "
                        + ", ".join(f"{x:.0f} {y:.0f}" for x, y in spots[:6]))
  if long_straight:
    rep.errors.append(f"{len(long_straight)} straights are longer than {gap:g}, as {', '.join(long_straight[:4])}")
  rep.kilometres = total / 2000.0
  groups = {}
  for i, c in enumerate(corners):
    groups.setdefault(find(i), []).append(c)
  for group in groups.values():
    run = 0.0
    for c in group:
      ahead = by_name.get(c.target, [])
      if len(ahead) == 1:
        run += math.hypot(ahead[0].x - c.x, ahead[0].y - c.y)
    rep.pieces.append((len(group), run / 2000.0, sorted({h for c in group for h in c.hub})))
  rep.pieces.sort(key=lambda p: -p[0])
  if hubs is not None:
    where = {}
    for i, c in enumerate(corners):
      for h in c.hub:
        where.setdefault(h, []).append(find(i))
    for h in hubs:
      if h not in where:
        rep.warnings.append(f"hub {h} is on no corner")
    for a, b in links:
      if a in where and b in where and not set(where[a]) & set(where[b]):
        rep.warnings.append(f"hubs {a} and {b} are linked but no lane joins them")
  return rep


def header(title: str, result, spec, args_text: str) -> str:
  rep = result["report"]
  lines = [f"// {title}'s roads, as chains of path_corner for the vehicles that drive on them: a lane each way, each {result['lane']:g} units",
           f"// from the road's centre on the {spec['drive']} of its travel. Made by `terrainfu roadnet {args_text}`: do not edit it, but its",
           "// hubs' file, and make it again. The game reads this whole, and not through the scenario overlay, which would merge",
           "// the corners of one name. Every lane that leaves a junction begins with a corner named j<n>; every lane that comes to",
           "// one ends with a target of that name; a corner with no target turns round by its reverse.",
           "//",
           f"// {rep.corners} corners, {rep.kilometres:.1f} km of road in {len(rep.pieces)} piece{'s' * (len(rep.pieces) != 1)}, the longest straight "
           f"{rep.longest:.0f} units, {result['junctions']} junctions, {rep.dead_ends} lanes that end"]
  if result["hubs"]:
    lines.append("//\n// hubs, and how far from its road each stands, and the corner nearest it:")
    for h in result["hub_list"]:
      if h.name in result["hubs"]:
        d, c = result["hubs"][h.name]
        lines.append(f"//   {h.name:<24} {h.kind:<10} {h.x:8.0f} {h.y:8.0f}  {d:5.0f} from its road, at {c}")
  if result["skipped"]:
    lines.append("//\n// hubs with no road within their reach, left out: "
                 + ", ".join(f"{n} {d:.0f} units away" for n, d in result["skipped"].items()))
  if result["crossings"]:
    lines.append("//\n// crossings of water, where the roads are cut, and the net stops at the banks: no road but London's has a bridge")
    for k, x in enumerate(result["crossings"], 1):
      lines.append(f"//   {k:>3}  from {x['in'][0]:7.0f} {x['in'][1]:7.0f}  to {x['out'][0]:7.0f} {x['out'][1]:7.0f}  "
                   f"{x['length']:5.0f} units, {x['wet']:4.0f} of them wet{'  (needed by a hub route)' if x.get('needed') else ''}")
  return "\n".join(lines) + "\n\n"


def build(fields: Fields, spec: dict, heights=None, z_range=(0.0, 0.0), whole: bool = False, lane: float = LANE,
          bank: float = BANK, fords: bool = False) -> dict:
  """A map's roads as corners: reads the road from `fields`, and keeps the roads between the hubs of `spec`, or all of them if
  `whole`. Returns the corners and what was found."""
  g = mask_graph(fields.inside > 0.0, fields)
  if not g.edges:
    raise RoadnetError("the terrain map's red holds no road")
  prune_spurs(g)
  contract(g)
  smooth_edges(g)
  centre_edges(g, fields)
  hubs = spec["hubs"]
  needed = None
  if not whole and hubs and not fords:
    # the roads that the hubs would use if the water were no bar: the crossings they need
    free = g.copy()
    places, _ = attach_hubs(free, hubs)
    keep, _ = routes(free, [h for h in hubs if h.name in places], {n: v[1] for n, v in places.items()}, spec["links"], spec["near"])
    needed = np.vstack([free.edges[e].pts for e in keep]) if keep else np.zeros((0, 2))
  crossings = [] if fords else cut_water(g, fields, bank)
  if needed is not None and len(needed):
    from scipy.spatial import cKDTree
    tree = cKDTree(needed)
    for x in crossings:
      x["needed"] = bool(tree.query(x["in"])[0] < 3.0 and tree.query(x["out"])[0] < 3.0)
  lonely, places, hub_places, skipped = [], {}, {}, {}
  if whole or not hubs:
    net = g.copy()
    net.hubs = {}
    net.merge_through(pin=True)
  else:
    places, skipped = attach_hubs(g, hubs)
    hubs = [h for h in hubs if h.name in places]
    hub_places = {name: tuple(g.nodes[n]) for name, (_, n) in places.items()}
    keep, lonely = routes(g, hubs, {n: v[1] for n, v in places.items()}, spec["links"], spec["near"], spec["district"])
    net = keep_edges(g, keep)
  corners, off, _ = lanes(net, fields, spec["drive"], lane)
  where = label_hubs(corners, hub_places)
  if heights is not None:
    heights_at(corners, heights, z_range, fields.size)
  rep = verify(corners, fields, hubs=[h.name for h in hubs] if not whole else None, links=spec["links"])
  if lonely:
    rep.warnings.append(f"{len(lonely)} hubs are joined to no other hub, no road between them surviving the water or being painted, "
                        f"and have the roads within {spec['district']:g} units of them instead: {', '.join(lonely)}")
  if skipped:
    rep.warnings.append(f"{len(skipped)} optional hubs have no road within reach and are left out: "
                        + ", ".join(f"{n} ({d:.0f} units)" for n, d in skipped.items()))
  junctions = sum(1 for ends in net.incident().values() if len(ends) >= 3)
  return {"corners": corners, "report": rep, "crossings": crossings, "hubs": {n: (places[n][0], where[n][0]) for n in where},
          "lane": lane, "junctions": junctions, "off": off, "lonely": lonely, "skipped": skipped, "hub_list": hubs}


def format_file(result: dict, spec: dict, title: str, args_text: str) -> str:
  return header(title, result, spec, args_text) + "\n".join(corner_text(c) for c in result["corners"])


def describe(rep: Report) -> list:
  lines = [f"{rep.corners} corners, {rep.kilometres:.1f} km of road, the longest straight {rep.longest:.0f} units, "
           f"{rep.junctions} forks, {rep.dead_ends} lanes that end"]
  for k, (n, km, hubs) in enumerate(rep.pieces[:8], 1):
    lines.append(f"  piece {k}: {n} corners, {km:.1f} km" + (f", hubs {', '.join(hubs)}" if hubs else ""))
  if len(rep.pieces) > 8:
    lines.append(f"  and {len(rep.pieces) - 8} more pieces")
  return lines


def add_arguments(p):
  p.add_argument("terrain", help="the terrain map, of roads (R), woods (G) and rivers (B)")
  p.add_argument("output", help="the file to write, a map's scenarios/<map>/_roads.ent")
  p.add_argument("--hubs", metavar="JSON", help="the file of the map's hubs; without it, with --whole, the whole network")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--heights", metavar="IMAGE", help="the heightmap, for each corner's z; without it z is 0")
  p.add_argument("--z-range", type=float, nargs=2, metavar=("LOW", "HIGH"), default=(0.0, 0.0),
                 help="the heights the heightmap's black and white stand for")
  p.add_argument("--pixels", type=int, default=8192, help="the texels the roads are read at, as the ground's (default 8192)")
  p.add_argument("--drive", choices=("right", "left"), help="the side the country drives on; the hubs' file says, else right")
  p.add_argument("--whole", action="store_true", help="write every road and not the hubs', to see how many corners that is")
  p.add_argument("--lane", type=float, default=LANE, help=f"a lane's distance from its road's centre (default {LANE:g})")
  p.add_argument("--bank", type=float, default=BANK,
                 help=f"how far from the water's edge a road is cut (default {BANK:g})")
  p.add_argument("--fords", action="store_true", help="leave the roads through the water, to see what they would reach")
  p.add_argument("--reach", type=float, default=REACH, help=f"how far a hub reaches for a road (default {REACH:g})")


def run(args) -> int:
  import os
  from toolcommon import load_gray
  import mapfile
  try:
    if args.pixels < 256 or args.pixels % 2:
      raise RoadnetError("--pixels is an even number, 256 or more")
    if args.lane <= 0 or args.bank < 0:
      raise RoadnetError("--lane is more than 0 and --bank is not negative")
    spec = read_spec(args.hubs, args.reach) if args.hubs else {"drive": "right", "hubs": [], "links": [], "near": NEAR}
    if args.drive:
      spec["drive"] = args.drive
    if not args.hubs and not args.whole:
      raise RoadnetError("--hubs names the map's hubs, or --whole writes the whole network")
    terrain = load_rgb(args.terrain, RoadnetError, "terrain map", np.float32)
    heights = load_gray(args.heights, RoadnetError, "heightmap") if args.heights else None
    fields = read_fields(terrain, args.size, args.pixels)
    del terrain
    result = build(fields, spec, heights, tuple(args.z_range), args.whole, args.lane, args.bank, args.fords)
    title = os.path.basename(os.path.dirname(os.path.abspath(args.output))) or "a map"
    mapfile.write_atomic(args.output, format_file(result, spec, title, " ".join(sys.argv[2:]) if sys.argv[1:2] == ["roadnet"] else "roadnet"))
  except (RoadnetError, OSError, mapfile.MapError) as e:
    print(f"terrainfu roadnet: {e}", file=sys.stderr)
    return 1
  rep = result["report"]
  print(f"terrainfu roadnet: wrote {args.output}: " + "\n  ".join(describe(rep)), file=sys.stderr)
  if result["crossings"]:
    need = sum(1 for x in result["crossings"] if x.get("needed"))
    print(f"  {len(result['crossings'])} crossings of water left off, {need} of them on roads the hubs would use", file=sys.stderr)
  for w in rep.warnings:
    print(f"  warning: {w}", file=sys.stderr)
  for e in rep.errors:
    print(f"  ERROR: {e}", file=sys.stderr)
  return 1 if rep.errors else 0
