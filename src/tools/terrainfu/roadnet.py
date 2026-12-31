"""Write a map's roads out as `path_corner` entities, for the vehicles that drive on them.

A vehicle that samples the painted ground to find its road must know a road a few units wide from a mask a pixel or two
across, and cannot say which way to turn at a junction. This reads the roads once, from the terrain map's red, by the blur
and threshold that `terrainfu ground` paints them with, so that its corners lie under the painted road, and writes them
as the chains of corners that the game's vehicles follow:

- a road is one chain of corners, on its centre-line, in the direction it was read; the game drives it both ways, keeping to
  the right of its travel (or to the left, where the country drives on it: the hubs' file says), and turns round at a
  dead end by itself. No chain has a `reverse`, and there is no lane;
- a corner stands at each bend, and no two are more than `--gap` apart, so that a straight run between two corners lies
  within the road's width: each straight is tested against the painted road;
- where roads meet, the junction is one place, and the corners that stand at it share a name, `j<n>`, and an origin: each
  road that begins there begins with a corner of that name, and each that ends there ends with a corner whose `target` is
  that name. A junction no road begins at has a corner of its name of its own, with no `target`. The game joins the
  corners that are one place, and Quetoo's choice among a corner's neighbours is the fork. A road's end with no junction is
  a corner with no `target` and nothing else on its far side: a dead end;
- only the roads between a map's **hubs**, the places that its file of hubs lists, are written, and not the whole
  network, which is a corner every 50 m: a map's 75 to 430 kilometres of road would be 1,500 to 8,500
  corners. Each hub's nearest corner carries its name in `hub`, and the roads between hubs are the shortest, a spanning
  tree of them and each hub's few nearest neighbours, and any pair that the file links;
- a road is cut where it comes to water, the river's bank and `--bank` more, as no map's roads but London's have bridges:
  the chains end there, and the crossings are listed in the file's head.

The file is a map's `scenarios/<map>/_roads.ent`, which the game reads whole, and never through the scenario overlay, which
would merge the corners of one name. The same reading of a mask as a net of chains, `mask_graph`, and the corners laid along
one, `chains`, serve rivers and railways, which want the same: a river is one chain, and a vessel takes either way.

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

from . import bridges as bridges_module
from . import rails as rails_module
from .roadwidths import ROAD_MAIN_OVER, ROAD_SQUARE, RoadWidths, branch_widths, from_arguments


class RoadnetError(ValueError):
  pass


# the most between two corners, and how far a straight between them may lie from the road's centre-line
GAP = 100.0
EPS = 2.0
# and on a road that was moved from a building, which the straights must follow more closely
TIGHT = 0.4
# how far inside the road's edge a corner and a straight must stay: not at all, but for the half unit of verge that is painted along it; a corner
# or a straight that is farther off than that but within SLACK is where the painting pinches the road, which is reported and
# not stopped for; and the road beside the water that is left off
MARGIN = -0.5
SLACK = 3.0
BANK = 12.0
# a vehicle keeps to the right of the line, 2.5 units, and is 1.2 wide: a building closer to the line than this is moved
# from, if the painted road has room: the line may go no nearer the road's edge than MIN_DEPTH
CLEARANCE = 4.0
# a road's line within this of a building's wall is shut by it: that stretch of road is left off
BLOCKED = 1.0
ISLAND = 300.0  # a bit of road that a landmark's cut leaves cut off, and shorter than this, is dropped
NEAR_LANDMARK = 60.0
MIN_DEPTH = 2.0
# a road is cut this far inside the chart's edge: a vehicle keeps to the right of its line, and the sky box's walls stand at the edge
EDGE = 10.0
# a branch of a junction that ends in nothing and is shorter than this is the painting's noise, and two junctions this
# close are one; a loop shorter than LOOP is a blot
SPUR = 40.0
JOIN = 25.0
LOOP = 60.0
# the centre-line is made smooth over this, a sigma in units, and drawn at this spacing
SMOOTH = 6.0
STEP = 1.0
# how far the ground under a straight may lie from the line between its two corners, in units: the game takes a vehicle's height
# from that line and looks for the ground a little above and below it, so on a crest or in a dip the corners come closer
ZEPS = 1.0
ZSLACK = 0.25  # and a file's heights are of a tenth of a unit
# a dead end's last corner stands this far short of the road's end: its tip is rounded, and a corner at it is off the road
DEAD_END = 4.0
# a hub reaches this far for a road
REACH = 300.0
# each hub is joined to this many of its nearest hubs, besides a spanning tree of them all
NEAR = 2
# a hub that no other hub's road reaches takes the roads within this far of it, by road, to the next junction
DISTRICT = 600.0
# a road goes on at a bank when it runs this far dry to the next water, or meets a fork
GOES_ON = 40.0
RAIL_ALONG = 80.0  # a road that runs this far or more within a railway's bed is the railway, painted as a street, and is left off: a shorter run is a street across it
RAIL_SLACK = 3.0  # how far beyond the bed's edge a road's middle may lie, and be on it: a painted band's middle is not the rails'


# ---------------------------------------------------------------------------------------------------------------------
# the painted roads, as distances

@dataclass
class Distances:
  """The signed distances, in units, to a map's painted road and water at the `pixels` texels of a ground `size` across:
  `inside` is how far within the road's edge, negative without, and `water` the distance from the water's edge, negative
  within it, or None where only the road is wanted: `wet` then says so."""
  inside: np.ndarray
  size: float
  pixels: int
  water: np.ndarray = None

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
    if self.water is None:
      raise ValueError("these distances were made without the water's")
    return self.at(self.water, x, y)

  def xy(self, rows, cols):
    """The units at the texels' centres."""
    return (-self.size / 2 + (np.asarray(cols) + 0.5) * self.texel, self.size / 2 - (np.asarray(rows) + 0.5) * self.texel)


def read_distances(terrain, size: float, pixels: int) -> Distances:
  """The painted road and water of a terrain map, an array of its red, green and blue, 0 to 1, over `size` units."""
  from .ground import river_edge_distance, road_edge_distance
  texel = size / pixels
  inside = -road_edge_distance(terrain[..., 0].astype(np.float32), pixels, texel)
  water = river_edge_distance(terrain[..., 2].astype(np.float32), pixels, texel)
  return Distances(inside, size, pixels, water)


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


def mask_graph(mask, fields: Distances) -> Graph:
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
  snap_pieces(g)
  return g


# two pieces of the skeleton whose nearest nodes lie closer than this, in units, are the one road: where a thick road bends, the
# thinning leaves its middle in two lines that touch without a junction between them
SNAP = 12.0
EASE_LEAST = 2.0  # the least that a hairpin's corner is eased by, units along its legs: the shorter leg is 2.5 times it or more
BACK = 72.0  # a road turns back where it turns by more than 180 less this, 108 degrees: the file keeps a tenth of a unit, which can move
# a turn of 109.9 degrees, in a leg of 6 units, past the 110 that `aces_lines.py net` counts
HOOK = 15.0  # a corner at the tip of a hook, whose one leg is no longer than this, and the road turns back on itself there, is left out


def snap_pieces(g: Graph, snap: float = SNAP):
  """Joins the pieces of a graph whose nodes lie within `snap` of each other, by a straight edge between the nearest two."""
  from scipy.spatial import cKDTree
  if not g.nodes:
    return
  names = list(g.nodes)
  index = {n: i for i, n in enumerate(names)}
  parent = list(range(len(names)))

  def find(i):
    while parent[i] != i:
      parent[i] = parent[parent[i]]
      i = parent[i]
    return i

  for edge in g.edges.values():
    parent[find(index[edge.a])] = find(index[edge.b])
  points = np.array([g.nodes[n] for n in names])
  best = {}
  for i, j in cKDTree(points).query_pairs(snap):
    ri, rj = find(i), find(j)
    if ri == rj:
      continue
    key = (min(ri, rj), max(ri, rj))
    d = float(np.hypot(*(points[i] - points[j])))
    if key not in best or d < best[key][0]:
      best[key] = (d, i, j)
  for d, i, j in best.values():
    g.add_edge(names[i], names[j], [points[i], points[j]])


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


def centre_edges(g: Graph, fields: Distances, reach: float = 15.0, taper: float = 10.0, sigma: float = 5.0):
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


def join_decks(g: Graph, bridges, reach: float = 60.0) -> list:
  """A road bridge's deck replaces the road under it, which the painting leaves out where the deck is long (a viaduct): the road is two
  dead ends at the deck's two ends, and no hub's road crosses. Joins the dead end nearest each end of a road bridge, within `reach`
  of it, to the other's by an edge along the deck. Returns the names of the bridges that it joined."""
  joined = []
  for b in bridges:
    ends = [np.array(b.world(-b.half)), np.array(b.world(b.half))]
    inc = g.incident()
    dead = [n for n, ends_ in inc.items() if len(ends_) == 1]
    picks = []
    for end in ends:
      near = sorted(((float(np.hypot(*(g.nodes[n] - end))), n) for n in dead), key=lambda t: t[0])
      picks.append(near[0][1] if near and near[0][0] <= reach else None)
    if None in picks or picks[0] == picks[1]:
      continue
    a, c = picks
    pts = np.vstack([g.nodes[a], ends[0], ends[1], g.nodes[c]])
    seg = np.hypot(*np.diff(pts, axis=0).T)
    s = np.concatenate(([0.0], np.cumsum(seg)))
    t = np.arange(0.0, s[-1], STEP)
    t = np.append(t, s[-1])
    line = np.stack([np.interp(t, s, pts[:, 0]), np.interp(t, s, pts[:, 1])], axis=1)
    g.add_edge(a, c, line)
    joined.append(b.name)
  return joined


def cut_water(g: Graph, fields: Distances, bank: float = BANK, minimum: float = SPUR, bridges=()):
  """Cuts each edge where it comes within `bank` of the water, the road there left off, and returns the crossings:
  each a dict of where the road enters the water's bank, and where it leaves, the points between, the water's own, how far the
  road goes on dry at each side, and `bridge`, the name of the bridge that carries it, if one of `bridges` (as `bridges.Bridge`) covers
  all of its water: that road is left whole."""
  from scipy.ndimage import label
  crossings = []
  inc = g.incident()
  for e in list(g.edges):
    edge = g.edges[e]
    depth = fields.wet(edge.pts[:, 0], edge.pts[:, 1])
    if not (depth < 0).any():
      # a road that runs by the water without entering it is left as it is
      continue
    # the road that is cut is each stretch within `bank` of the water that goes into it: one that goes no nearer is dry ground
    near, count = label(depth < bank)
    wet = np.zeros(len(depth), dtype=bool)
    carried = []
    for k in range(1, count + 1):
      if (depth[near == k] < 0).any():
        under = edge.pts[(near == k) & (depth < 0)]
        bridge = next((b for b in bridges if all(b.covers(x, y, 2.0) for x, y in under)), None)
        if bridge is not None:
          carried.append((bridge, np.flatnonzero((near == k) & (depth < 0))))
        else:
          wet |= near == k
    for bridge, at in carried:
      crossings.append({"in": edge.pts[max(at[0] - 1, 0)].copy(), "out": edge.pts[min(at[-1] + 1, len(depth) - 1)].copy(),
                        "length": length(edge.pts[max(at[0] - 1, 0):min(at[-1] + 1, len(depth) - 1) + 1]),
                        "wet": float(len(at)) * STEP, "open": False, "bridge": bridge.name, "edge": e,
                        "pts": edge.pts[at[0]:at[-1] + 1].copy(), "wet_pts": edge.pts[at].copy()})
    if not wet.any():
      continue
    del g.edges[e]
    # the runs, wet and dry, of the edge's points
    change = np.flatnonzero(np.diff(wet.astype(np.int8))) + 1
    starts = np.concatenate(([0], change))
    ends = np.concatenate((change, [len(wet)]))
    pieces = []
    for r, (s, t) in enumerate(zip(starts, ends)):
      if wet[s]:
        # a crossing: from the last dry point before it to the first dry point after it
        before = (length(edge.pts[starts[r - 1]:ends[r - 1]]), starts[r - 1] == 0 and len(inc[edge.a]) >= 2) if r else (0.0, False)
        after = (length(edge.pts[starts[r + 1]:ends[r + 1]]), ends[r + 1] == len(wet) and len(inc[edge.b]) >= 2) \
          if r + 1 < len(starts) else (0.0, False)
        crossings.append({"in": edge.pts[max(s - 1, 0)].copy(), "out": edge.pts[min(t, len(wet) - 1)].copy(),
                          "length": length(edge.pts[max(s - 1, 0):min(t, len(wet) - 1) + 1]),
                          "wet": float(np.count_nonzero(fields.wet(*edge.pts[s:t].T) < 0)) * STEP,
                          "open": bool(s == 0 or t == len(wet)), "edge": e, "pts": edge.pts[s:t].copy(),
                          "wet_pts": edge.pts[s:t][depth[s:t] < 0].copy(),
                          "goes_on": (before[0] >= GOES_ON or before[1], after[0] >= GOES_ON or after[1])})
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


def cut_stretches(g: Graph, e: int, out) -> int:
  """Cuts the edge `e` where `out` is true for its points, the road there left off, and keeps the stretches between. Returns
  how many it left off. A hub at an end that is cut off goes with it."""
  edge = g.edges.pop(e)
  change = np.flatnonzero(np.diff(out.astype(np.int8))) + 1
  starts = np.concatenate(([0], change))
  ends = np.concatenate((change, [len(out)]))
  cut = 0
  for s, t in zip(starts, ends):
    if out[s]:
      cut += 1
      continue
    a = edge.a if s == 0 else g.add_node(edge.pts[s])
    b = edge.b if t == len(out) else g.add_node(edge.pts[t - 1])
    pins = [(i - s, h) for i, h in edge.pins if s <= i < t]
    if t - s >= 2:
      g.add_edge(a, b, edge.pts[s:t], pins)
  for n, gone in ((edge.a, out[0]), (edge.b, out[-1])):
    if gone:
      g.hubs.pop(n, None)
  return cut


def cut_railways(g: Graph, strips, along: float = RAIL_ALONG, slack: float = RAIL_SLACK, minimum: float = SPUR):
  """Cuts each edge where it runs along a railway, the road there left off: a stretch of it that lies within a strip of `strips`, each (a, b, half) as
  `rails.strips` gives them, and `slack` more, for `along` units or longer, which is the railway painted as a street. A street that only crosses the bed
  is a shorter run, and stays, whole: a level crossing. Returns how many stretches of road it left off."""
  from scipy.spatial import cKDTree
  places, halves = [], []
  for a, b, half in strips:
    n = max(2, int(math.dist(a, b) / 2.0) + 1)
    for t in np.linspace(0.0, 1.0, n):
      places.append((a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t))
      halves.append(half)
  if not places:
    return 0
  tree = cKDTree(places)
  halves = np.asarray(halves)
  cut = 0
  for e in list(g.edges):
    pts = g.edges[e].pts
    d, at = tree.query(pts)
    inside = d <= halves[at] + slack + 1.0  # a sample every 2 units, each no more than 1 from the straight
    if not inside.any():
      continue
    out = np.zeros(len(pts), dtype=bool)
    change = np.flatnonzero(np.diff(inside.astype(np.int8))) + 1
    for s, t in zip(np.concatenate(([0], change)), np.concatenate((change, [len(pts)]))):
      if inside[s] and length(pts[s:t]) >= along:
        out[s:t] = True
    if out.any():
      cut += cut_stretches(g, e, out)
  g.drop_bare_nodes()
  prune_spurs(g, minimum)
  return cut


def cut_edge(g: Graph, size: float, margin: float = EDGE, minimum: float = SPUR):
  """Cuts each edge where it comes within `margin` of the terrain's edge, the road there left off. Returns how many stretches
  of road it left off."""
  half = size / 2 - margin
  cut = 0
  for e in list(g.edges):
    pts = g.edges[e].pts
    out = (np.abs(pts[:, 0]) > half) | (np.abs(pts[:, 1]) > half)
    if out.any():
      cut += cut_stretches(g, e, out)
  g.drop_bare_nodes()
  prune_spurs(g, minimum)
  return cut


@dataclass
class Footprint:
  """A building's base: its middle, the yaw of its front, and its half depth (along the front's way) and half width."""
  x: float
  y: float
  yaw: float
  hx: float
  hy: float

  @property
  def radius(self) -> float:
    return math.hypot(self.hx, self.hy)

  def clearance(self, pts):
    """For each of the points, how far it is from the base (0 within it), and the unit vector from the base's nearest place
    to it, or from its middle where it is within."""
    d = np.asarray(pts, dtype=np.float64) - (self.x, self.y)
    c, s = math.cos(self.yaw), math.sin(self.yaw)
    u = d[:, 0] * c + d[:, 1] * s
    v = -d[:, 0] * s + d[:, 1] * c
    qu, qv = u - np.clip(u, -self.hx, self.hx), v - np.clip(v, -self.hy, self.hy)
    dist = np.hypot(qu, qv)
    inside = dist < 1e-9
    qu = np.where(inside, u, qu)
    qv = np.where(inside, v, qv)
    norm = np.maximum(np.hypot(qu, qv), 1e-9)
    away = np.stack(((qu * c - qv * s) / norm, (qu * s + qv * c) / norm), axis=-1)
    return dist, away


@dataclass
class Disc:
  """A round base: a prism's, as a gasholder's, by its outer circle."""
  x: float
  y: float
  r: float

  @property
  def radius(self) -> float:
    return self.r

  def clearance(self, pts):
    """As `Footprint.clearance`."""
    d = np.asarray(pts, dtype=np.float64) - (self.x, self.y)
    far = np.hypot(d[:, 0], d[:, 1])
    return np.maximum(far - self.r, 0.0), d / np.maximum(far, 1e-9)[:, None]


def landmark_footprints(path: str) -> list:
  """The bases of the landmarks that `blockfu --landmarks` stands, from the same JSON: a box's and a vault's rectangle, turned
  with its landmark, and a prism's circle about its outer corners. Only these: the blocks that cover London's streets are not."""
  try:
    with open(path) as f:
      marks = json.load(f)
    out = []
    for mark in marks:
      x, y = mark["at"]
      turn = math.radians(mark.get("angle", 0))
      c, s = math.cos(turn), math.sin(turn)
      for part in mark["parts"]:
        px, py = part.get("at", (0, 0))
        cx, cy = x + px * c - py * s, y + px * s + py * c
        if "box" in part or "vault" in part:
          w, d = part["box"] if "box" in part else part["vault"]
          out.append(Footprint(cx, cy, turn, w / 2, d / 2))
        else:
          out.append(Disc(cx, cy, max(part["radius"])))
    return out
  except (OSError, ValueError, KeyError, TypeError) as e:
    raise RoadnetError(f"{path}: not the landmarks of blockfu: {e}") from e


def read_footprints(map_path: str, manifest_path: str) -> list:
  """The bases of a generated map's buildings, as `chart.read_buildings` reads them."""
  from .chart import ChartError, read_buildings
  try:
    return [Footprint(x, y, math.radians(yaw), size[0] / 2, size[1] / 2) for _, x, y, _, yaw, size in read_buildings(map_path, manifest_path)]
  except ChartError as e:
    raise RoadnetError(str(e)) from e


def building_clearance(tree, footprints, reach: float, pts):
  """For each of `pts`, how far it is from the nearest base of `footprints` within `reach` of it (`inf` where none), and the
  unit vector away from that wall; `tree` is a k-d tree of the bases' middles."""
  best = np.full(len(pts), np.inf)
  away = np.zeros((len(pts), 2))
  for i in sorted({i for lists in tree.query_ball_point(pts, reach) for i in lists}):
    dist, vec = footprints[i].clearance(pts)
    closer = dist < best
    best[closer], away[closer] = dist[closer], vec[closer]
  return best, away


def near_buildings(g: Graph, footprints, within: float) -> set:
  """The ids of the edges of `g` with a point within `within` of a base of `footprints`."""
  from scipy.spatial import cKDTree
  if not footprints:
    return set()
  tree = cKDTree([(f.x, f.y) for f in footprints])
  reach = max(f.radius for f in footprints) + within
  near = set()
  for e, edge in g.edges.items():
    best, _ = building_clearance(tree, footprints, reach, edge.pts)
    if (best < within).any():
      near.add(e)
  return near


def drop_islands(g: Graph, footprints, least: float = ISLAND, near: float = NEAR_LANDMARK) -> int:
  """Drops each bit of road that joins no other, is shorter than `least` units in all and lies within `near` of a footprint: what
  a cut there leaves, a hub would stand on as the nearest road, and no vehicle could go from it. Returns how many it dropped."""
  from scipy.spatial import cKDTree
  if not footprints or not g.edges:
    return 0
  parent = {}

  def find(a):
    while parent.setdefault(a, a) != a:
      parent[a] = parent[parent[a]]
      a = parent[a]
    return a

  for edge in g.edges.values():
    parent[find(edge.a)] = find(edge.b)
  total, close = {}, set()
  tree = cKDTree([(f.x, f.y) for f in footprints])
  reach = max(f.radius for f in footprints) + near
  for edge in g.edges.values():
    root = find(edge.a)
    total[root] = total.get(root, 0.0) + edge.length
    best, _ = building_clearance(tree, footprints, reach, edge.pts)
    if (best < near).any():
      close.add(root)
  gone = {root for root in total if total[root] < least and root in close}
  dropped = 0
  for e in list(g.edges):
    if find(g.edges[e].a) in gone:
      del g.edges[e]
      dropped += 1
  g.drop_bare_nodes()
  return dropped


def clear_buildings(g: Graph, fields: Distances, footprints, clear: float = CLEARANCE, min_depth: float = MIN_DEPTH,
                    taper: float = 12.0, sigma: float = 4.0) -> int:
  """Moves each edge's line away from the buildings that stand within `clear` of it, where the painted road has room: the
  line may go no nearer its edge than `min_depth`. The move is smoothed along the line, and tapers to nothing at the ends,
  where junctions are. Returns the ids of the edges that moved."""
  from scipy.ndimage import gaussian_filter1d, maximum_filter1d
  from scipy.spatial import cKDTree
  if not footprints:
    return set()
  tree = cKDTree([(f.x, f.y) for f in footprints])
  reach = max(f.radius for f in footprints) + clear
  moved = set()
  for e, edge in g.edges.items():
    pts = edge.pts
    best, away = building_clearance(tree, footprints, reach, pts)
    want = np.where(best < clear, clear - best, 0.0)[:, None] * away
    if not want.any():
      continue
    # the move reaches a little along the line each way, and is as smooth as the line
    size = np.hypot(want[:, 0], want[:, 1])
    width = int(2 * sigma / STEP) * 2 + 1
    held = maximum_filter1d(size, size=width)
    spread = np.where(size[:, None] > 0, want, 0.0)
    nearest = np.zeros_like(want)
    # each point takes the largest move within the reach
    for k in range(len(pts)):
      lo, hi = max(0, k - width // 2), min(len(pts), k + width // 2 + 1)
      nearest[k] = spread[lo + int(np.argmax(size[lo:hi]))]
    del held
    shift = gaussian_filter1d(nearest, sigma / STEP, axis=0, mode="nearest")
    s = arclength(pts)
    ramp = np.clip(np.minimum(s, s[-1] - s) / taper, 0.0, 1.0)
    shift *= ramp[:, None]
    # each point takes as much of the move as leaves the line on the road: `min_depth` inside its edge, or where the road is
    # narrower than that no nearer than it was
    floor = np.minimum(min_depth, fields.road(pts[:, 0], pts[:, 1])) - 0.05
    scale = np.zeros(len(pts))
    for part in (0.25, 0.5, 0.75, 1.0):
      moved_to = pts + shift * part
      scale = np.where(fields.road(moved_to[:, 0], moved_to[:, 1]) >= floor, part, scale)
    scale = gaussian_filter1d(scale, sigma / STEP, mode="nearest")
    new = pts + shift * scale[:, None]
    new = np.where((fields.road(new[:, 0], new[:, 1]) >= floor)[:, None], new, pts)
    if np.abs(new - pts).max() > 0.05:
      edge.pts = new
      moved.add(e)
  return moved


def cut_blocked(g: Graph, footprints, blocked: float = BLOCKED) -> int:
  """Cuts each edge where its line comes within `blocked` of a building's wall or goes through one, which no move cleared: a
  lane between two houses that stand across it. The road there is left off, and the roads either side end short of it.
  Returns how many stretches of road it left off."""
  from scipy.spatial import cKDTree
  if not footprints:
    return 0
  tree = cKDTree([(f.x, f.y) for f in footprints])
  reach = max(f.radius for f in footprints) + blocked
  cut = 0
  for e in list(g.edges):
    best, _ = building_clearance(tree, footprints, reach, g.edges[e].pts)
    out = best < blocked
    if out.any():
      cut += cut_stretches(g, e, out)
  g.drop_bare_nodes()
  return cut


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
    key = tuple(sorted((ids[edge.a], ids[edge.b])))  # two roads between two junctions are one hop, whichever way each is stored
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
    if a in names and b in names:  # a link to an optional hub that no road reaches goes with the hub, which is left out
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
# chains and corners

def left(v):
  """The unit vector a quarter turn left of v (a row, or rows)."""
  v = np.asarray(v, dtype=np.float64)
  n = np.hypot(v[..., 0], v[..., 1])[..., None]
  v = v / np.maximum(n, 1e-12)
  return np.stack((-v[..., 1], v[..., 0]), axis=-1)


def chord_depth(fields: Distances, p, q) -> float:
  """How far inside the painted road the straight from p to q goes at its worst, tested every unit: negative where it leaves."""
  d = float(np.hypot(*(np.asarray(q) - np.asarray(p))))
  t = np.linspace(0.0, 1.0, max(2, int(math.ceil(d / STEP)) + 1))
  x = p[0] + (q[0] - p[0]) * t
  y = p[1] + (q[1] - p[1]) * t
  return float(fields.road(x, y).min())


def chord_inside(fields: Distances, p, q, margin: float = MARGIN) -> bool:
  """Whether the straight from p to q lies within the painted road, `margin` inside its edge."""
  return chord_depth(fields, p, q) >= margin


class Heights:
  """The ground's height, from a heightmap whose corner pixels' centres lie on the terrain's corners, over `size` units, its
  black and white standing for the heights `z_range`."""

  def __init__(self, heights, z_range, size: float):
    self.heights = heights
    self.z_range = z_range
    self.size = size

  def at(self, x, y):
    from scipy.ndimage import map_coordinates
    h, w = self.heights.shape
    rows = (self.size / 2 - np.asarray(y, dtype=np.float64)) / self.size * (h - 1)
    cols = (np.asarray(x, dtype=np.float64) + self.size / 2) / self.size * (w - 1)
    v = map_coordinates(self.heights, (np.atleast_1d(rows), np.atleast_1d(cols)), order=1, mode="nearest")
    out = self.z_range[0] + v * (self.z_range[1] - self.z_range[0])
    return float(out[0]) if np.ndim(x) == 0 and np.ndim(y) == 0 else out


class Surface:
  """The ground that a vehicle drives on: the top of the map's brushes, `brushes` (a `sceneryfu.Ground`), where there is one, and `fallback`'s
  (the heightmap's, a `Heights`) where there is none. The brushes simplify the heightmap by their tolerance, up to 6 m on a steep bank, so
  that a road at the heightmap's height lies as much under the baked ground, or over it. `at` takes a point or arrays of them, as `Heights.at`."""

  def __init__(self, brushes, fallback: Heights = None):
    self.brushes = brushes
    self.fallback = fallback

  def at(self, x, y):
    if np.ndim(x) == 0 and np.ndim(y) == 0:
      hit = self.brushes.at(float(x), float(y))
      if hit is not None:
        return float(hit[0])
      return self.fallback.at(x, y) if self.fallback is not None else float("nan")
    xs, ys = np.asarray(x, dtype=np.float64), np.asarray(y, dtype=np.float64)
    out = self.fallback.at(xs, ys).astype(np.float64) if self.fallback is not None else np.full(xs.shape, np.nan)
    flat = out.reshape(-1)
    for i, (a, b) in enumerate(zip(xs.reshape(-1), ys.reshape(-1))):
      hit = self.brushes.at(float(a), float(b))
      if hit is not None:
        flat[i] = hit[0]
    return out


def ground_deviation(ground: Heights, p, q, zp: float, zq: float) -> float:
  """How far the ground lies from the line between the corners p and q, whose z are zp and zq, at its worst, tested every unit."""
  d = float(np.hypot(q[0] - p[0], q[1] - p[1]))
  t = np.linspace(0.0, 1.0, max(2, int(math.ceil(d / STEP)) + 1))
  z = ground.at(p[0] + (q[0] - p[0]) * t, p[1] + (q[1] - p[1]) * t)
  return float(np.abs(z - (zp + (zq - zp) * t)).max())


def straight_sound(D, i, j, fields: Distances, gap: float = GAP, eps: float = EPS, margin: float = MARGIN, z=None, zeps: float = ZEPS,
                   ground=None):
  """Whether one straight from D[i] to D[j] will do for the road between them: no longer than `gap`, within `eps` of the
  road's centre-line at every point, on the painted road, and, given `z`, the ground's height at each of D's points, no more
  than `zeps` from the line between its heights at the two corners, and, given the `ground` itself, the same of the ground
  under the straight, which is up to `eps` to one side of the road's and is what a vehicle drives on. If not, and it is the
  centre-line that it leaves, the index of the point farthest from it."""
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
  if run >= 1e-9 and not chord_inside(fields, p, q, margin):
    return False, None
  if z is not None and run >= 1e-9:
    along = np.clip((seg[:, 0] * v[0] + seg[:, 1] * v[1]) / (run * run), 0.0, 1.0)
    off = np.abs(z[i:j + 1] - (z[i] + (z[j] - z[i]) * along))
    if off.max() > zeps:
      return False, int(i + np.argmax(off))
    if ground is not None:
      under = ground.at(p[0] + v[0] * along, p[1] + v[1] * along)
      if np.abs(under - (z[i] + (z[j] - z[i]) * along)).max() > zeps:
        return False, None
  return True, None


def place_corners(D, fields: Distances, pins=(), gap: float = GAP, eps: float = EPS, margin: float = MARGIN, z=None,
                  zeps: float = ZEPS, ground=None):
  """The indices, into the polyline `D` drawn a unit apart, of the corners that a road turns on: the ends, the pins, and
  between them as few as keep each straight within `eps` of the road's centre-line, no more than `gap` long, and on the
  painted road, and, given `z`, the ground's height along `D`, with the ground within `zeps` of the line between its corners,
  under the straight as well as under `D`, given the `ground`.
  From each corner the next is the farthest along the road that one straight reaches: a straight road is
  corners `gap` apart, and a bend takes a corner where the straight would leave `eps`."""
  D = np.asarray(D, dtype=np.float64)
  marks = sorted({0, len(D) - 1} | set(int(i) for i in pins))
  idx = [marks[0]]
  for end in marks[1:]:
    i = idx[-1]
    while i < end:
      if straight_sound(D, i, end, fields, gap, eps, margin, z, zeps, ground)[0]:
        j = end
      else:
        # the farthest corner that one straight reaches: a straight from i to the next point always does, and the search
        # is for where one stops doing
        lo, hi = i + 1, end
        while hi - lo > 1:
          mid = (lo + hi) // 2
          if straight_sound(D, i, mid, fields, gap, eps, margin, z, zeps, ground)[0]:
            lo = mid
          else:
            hi = mid
        j = lo
      idx.append(j)
      i = j
  return idx


@dataclass
class Chain:
  """A road between two nodes as the corners on its centre-line, from a to b."""
  a: int
  b: int
  centre: np.ndarray
  pins: list  # (corner index, hub name)
  off: int = 0  # how many straights are off the road


def arclength(pts):
  return np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(pts, axis=0).T))))


def make_chain(edge: Edge, a_set: float, b_set: float, fields: Distances, ground=None, eps: float = EPS) -> Chain:
  """The corners of an edge, from `a_set` along it to `b_set` before its end. The edge's points are a unit or so apart
  already."""
  D = edge.pts
  s = arclength(D)
  total = s[-1]
  a_set = min(a_set, max(total / 2 - 1.0, 0.0))
  b_set = min(b_set, max(total / 2 - 1.0, 0.0))
  i0 = int(np.searchsorted(s, a_set))
  i1 = int(np.searchsorted(s, total - b_set, side="right")) - 1
  if i1 - i0 < 1:
    i0, i1 = 0, len(D) - 1
  sub = D[i0:i1 + 1]
  pinned = [(i - i0, name) for i, name in edge.pins if i0 <= i <= i1]
  z = ground.at(sub[:, 0], sub[:, 1]) if ground is not None else None
  idx = place_corners(sub, fields, [k for k, _ in pinned], eps=eps, z=z, ground=ground)
  c = sub[idx]
  off = sum(1 for k in range(len(c) - 1) if not chord_inside(fields, c[k], c[k + 1]))
  return Chain(edge.a, edge.b, c, [(idx.index(k), name) for k, name in pinned], off)


@dataclass
class Corner:
  name: str
  x: float
  y: float
  z: float = 0.0
  target: str = ""
  hub: list = field(default_factory=list)
  net: str = "road"
  reverse: str = ""  # no corner of today's format has one: a file that does is an old one, and `verify` says so
  width: float = 0.0  # how wide its road is painted, in units, or 0 if the ground paints it as the terrain map draws it


def chains(g: Graph, fields: Distances, net: str = "road", first: int = 1, ground=None, tight=()) -> tuple:
  """The corners of every edge, one chain a road on its centre-line, named and joined as the file describes. A node that
  two or more roads meet at is a junction, `j<n>`, one place: the roads that begin there begin with a corner of its name, at
  the node, and those that end there end with a `target` of it. Returns the corners, in the order of the file, how many
  straights lie off the road, and each edge's chain. The graph's edges are ordered by where they begin, so that a net drawn
  twice is named alike."""
  inc = g.incident()
  joined = {n: len(ends) >= 2 for n, ends in inc.items()}
  order = sorted(g.edges, key=lambda e: (round(float(g.edges[e].pts[0][0]), 1), round(float(g.edges[e].pts[0][1]), 1),
                                         round(float(g.edges[e].pts[-1][0]), 1), round(float(g.edges[e].pts[-1][1]), 1)))
  corners, off = [], 0
  started = set()
  road_of = {}
  for road, e in enumerate(order, first):
    edge = g.edges[e]
    chain = make_chain(edge, 0.0 if joined[edge.a] else DEAD_END, 0.0 if joined[edge.b] else DEAD_END, fields, ground,
                       TIGHT if e in tight else EPS)
    off += chain.off
    m = len(chain.centre)
    names = [f"r{road}f{k}" for k in range(m)]
    at = [tuple(p) for p in chain.centre]
    if joined[edge.a]:
      names[0] = f"j{edge.a}"
      at[0] = tuple(g.nodes[edge.a])
      started.add(edge.a)
    # a road's end at a junction is the junction's own corner, which the corner before it targets
    emitted = m - 1 if joined[edge.b] else m
    for k in range(emitted):
      if k + 1 < emitted:
        target = names[k + 1]
      else:
        target = f"j{edge.b}" if joined[edge.b] else ""
      corners.append(Corner(names[k], at[k][0], at[k][1], target=target, net=net))
    road_of[e] = (road, chain, names)
  # a junction that no road begins at has a corner of its own, which they come to
  for n, ok in joined.items():
    if ok and n not in started:
      corners.append(Corner(f"j{n}", float(g.nodes[n][0]), float(g.nodes[n][1]), net=net))
  return corners, off, road_of


def label_hubs(corners, hub_places: dict):
  """Writes each hub's name on the corner nearest it: on the first, in the file, of the corners that a junction's name makes
  one place."""
  from scipy.spatial import cKDTree
  if not corners:
    return {}
  tree = cKDTree([(c.x, c.y) for c in corners])
  first = {}
  for c in corners:
    first.setdefault(c.name, c)
  where = {}
  for name, (x, y) in hub_places.items():
    d, k = tree.query([x, y])
    c = first[corners[int(k)].name]
    c.hub.append(name)
    where[name] = (c.name, float(d))
  return where


def between(p, q, fields: Distances, ground=None) -> list:
  """The corners that a straight from the corner `p` to the corner `q` needs to be no longer than GAP, on the painted road, and
  within ZEPS of the ground, given the `ground`: points, in order, that lie on it, without its ends."""
  d = math.hypot(q.x - p.x, q.y - p.y)
  if d < 1.0:
    return []
  n = int(math.ceil(d / STEP)) + 1
  t = np.linspace(0.0, 1.0, n)
  D = np.column_stack((p.x + (q.x - p.x) * t, p.y + (q.y - p.y) * t))
  z = ground.at(D[:, 0], D[:, 1]) if ground is not None else None
  idx = place_corners(D, fields, (), z=z, ground=ground)
  return [tuple(D[i]) for i in idx[1:-1]]


def drop_hooks(corners, fields: Distances = None, hook: float = HOOK, back: float = BACK) -> int:
  """Leaves out the corner at the tip of each hook of a road: one whose road turns back by more than 180 - `back` degrees in a leg of
  `hook` units or less, as where two pieces were joined and the road's own end stands out past the join, which a vehicle drives to the tip
  and back from. The straight that is left, from the corner before the tip to the corner after it, must lie within the painted road,
  given `fields`. A junction's corner, and the first and the last of a chain, stay. Returns how many were left out."""
  by_name = {}
  for c in corners:
    by_name.setdefault(c.name, c)
  cut = 0
  while True:
    before = {}
    for c in corners:
      if c.target:
        before.setdefault(c.target, []).append(c)
    gone = []
    for c in corners:
      if not c.target or c.target not in by_name or re.fullmatch(r"j\d+", c.name) or len(before.get(c.name, ())) != 1:
        continue
      p, n = before[c.name][0], by_name[c.target]
      a, b = (p.x - c.x, p.y - c.y), (n.x - c.x, n.y - c.y)
      la, lb = math.hypot(*a), math.hypot(*b)
      if la < 1e-6 or lb < 1e-6 or min(la, lb) > hook:
        continue
      if (a[0] * b[0] + a[1] * b[1]) / (la * lb) <= math.cos(math.radians(back)):
        continue
      if fields is not None and not chord_inside(fields, (p.x, p.y), (n.x, n.y)):
        continue
      if any(g.name == p.name or g.name == n.name for g in gone):
        continue  # one at a time along a chain: the next pass sees the new straight
      gone.append(c)
      p.target = n.name
    if not gone:
      return cut
    dead = {id(c) for c in gone}
    corners[:] = [c for c in corners if id(c) not in dead]
    cut += len(gone)


def ease_hairpins(corners, fields: Distances = None, reach: float = 4.0, back: float = BACK) -> int:
  """Eases the corner of a hairpin, where a road turns back by more than 180 - `back` degrees between legs longer than a hook: it is replaced
  by two corners `reach` units along the legs from its place (and `<name>e` for the second), so that the road turns by about half as much
  at each, which a vehicle can drive. The two lie on the legs, within the painted road, and their straight must too, given `fields`; the
  road is 8 units wide at most, which is why a corner is eased so little. Where the shorter leg is under 2.5 `reach`, down to 5 units,
  the corners lie two fifths of it along the legs: London's narrow streets turn back in a leg of 6. A junction's corner and a chain's ends
  stay. Returns how many."""
  by_name = {}
  for c in corners:
    by_name.setdefault(c.name, c)
  before = {}
  for c in corners:
    if c.target:
      before.setdefault(c.target, []).append(c)
  eased = []
  for c in corners:
    if not c.target or c.target not in by_name or re.fullmatch(r"j\d+", c.name) or len(before.get(c.name, ())) != 1:
      continue
    p, n = before[c.name][0], by_name[c.target]
    a, b = (p.x - c.x, p.y - c.y), (n.x - c.x, n.y - c.y)
    la, lb = math.hypot(*a), math.hypot(*b)
    by = min(reach, min(la, lb) / 2.5)
    if by < EASE_LEAST or (a[0] * b[0] + a[1] * b[1]) / (la * lb) <= math.cos(math.radians(back)):
      continue
    first, second = (c.x + a[0] / la * by, c.y + a[1] / la * by), (c.x + b[0] / lb * by, c.y + b[1] / lb * by)
    if fields is not None and not chord_inside(fields, first, second):
      continue
    eased.append((c, Corner(c.name + "e", second[0], second[1], c.z, c.target, net=c.net, width=c.width), first))
  for c, e, first in eased:
    c.x, c.y = first
    c.target = e.name
    corners.insert(corners.index(c) + 1, e)
  return len(eased)


def along_nearest(path, along, p) -> float:
  """How far along the polyline `path`, whose corners lie `along` it, the point of it nearest `p` is: on a straight, and not at a corner."""
  a, d = path[:-1], np.diff(path, axis=0)
  run = np.maximum((d * d).sum(axis=1), 1e-9)
  t = np.clip(((np.asarray(p, dtype=np.float64) - a) * d).sum(axis=1) / run, 0.0, 1.0)
  k = int(np.argmin(np.hypot(*(a + d * t[:, None] - np.asarray(p)).T)))
  return float(along[k] + t[k] * math.sqrt(run[k]))


def lay_decks(corners, decks, fields: Distances = None, ground=None) -> tuple:
  """Carries the roads of `corners` over `decks`, each a `bridges.Deck`: the corners that stand on a deck, or on a ramp to it, are
  taken out of the chain, and the deck's own put in their place at the deck's heights, in the road's direction, named `b<n><k>`, and as
  many between them and the corners that stay as GAP and the ground want (`b<n>x<k>`). Returns the names of the corners laid, and the
  names of the bridges that no road crossed. A bridge that a fork stands on, or that the chain does not run over in one piece, is left
  to be reported unused."""
  placed, unused = set(), []
  for n, deck in enumerate(decks, 1):
    b = deck.bridge
    reach = b.half + max(deck.ramp_a, deck.ramp_b)
    inside = [i for i, c in enumerate(corners) if abs(b.local(c.x, c.y)[0]) <= reach + 0.01 and abs(b.local(c.x, c.y)[1]) <= b.width / 2 + 1.0 + b.bow]
    if not inside or inside[-1] - inside[0] + 1 != len(inside) or any(re.fullmatch(r"j\d+", corners[i].name) for i in inside):
      unused.append(b.name)
      continue
    first, last = inside[0], inside[-1]
    tail = corners[last].target
    wide, net = corners[first].width, corners[first].net
    before = corners[first - 1] if first > 0 and corners[first - 1].target == corners[first].name else None
    after = next((c for c in corners if c.name == tail), None) if tail else None
    # the road's direction over the deck: from the corner before it to the one after, or by the corners taken out
    start, end = (before or corners[first]), (after or corners[last])
    forward = b.local(end.x, end.y)[0] >= b.local(start.x, start.y)[0]
    profile = deck.profile() if forward else deck.profile()[::-1]
    if len(profile) < 2:
      unused.append(b.name)
      continue
    made = []
    for k, (u, z) in enumerate(profile):
      x, y = b.world(u)
      made.append(Corner(f"b{n}{chr(97 + k) if k < 26 else k}", x, y, z, net=net, width=wide))
    if len(profile) > 2 and (deck.ramp_a or deck.ramp_b):
      # a ramp's foot lies on the painted road, which the straight through the deck's ends leaves where the road bends near a bank:
      # on the road that the corners taken out made, as far from the deck's end as the ramp is long
      path = np.array(([(before.x, before.y)] if before else []) + [(c.x, c.y) for c in corners[first:last + 1]] + ([(after.x, after.y)] if after else []))
      along = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(path, axis=0).T))))
      if len(path) >= 2 and along[-1] > 1.0:
        feet = (made[0], made[-1])
        ends = (b.world(-b.half if forward else b.half), b.world(b.half if forward else -b.half))
        ramps = (deck.ramp_a if forward else deck.ramp_b, deck.ramp_b if forward else deck.ramp_a)
        for k, (foot, end, ramp) in enumerate(zip(feet, ends, ramps)):
          if not ramp:
            continue
          at = float(np.clip(along_nearest(path, along, end) + (-ramp if k == 0 else ramp), 0.0, along[-1]))
          x, y = float(np.interp(at, along, path[:, 0])), float(np.interp(at, along, path[:, 1]))
          # beyond the deck's end, as the road runs: a foot that the road's bend leaves on the deck, or behind its end, stays on the deck's
          # own straight, or else the chain would go past the deck's end and come back to it
          u = b.local(x, y)[0] * (1.0 if forward else -1.0)
          if (u <= -b.half - 0.5) if k == 0 else (u >= b.half + 0.5):
            foot.x, foot.y = x, y
    # between a corner that stays and the deck's first, and the deck's last and the next that stays
    head, rear = [], []
    if before is not None and fields is not None:
      head = [Corner(f"b{n}x{k}", x, y, float(ground.at(x, y)) if ground is not None else 0.0, net=net, width=wide)
              for k, (x, y) in enumerate(between(before, made[0], fields, ground))]
    if after is not None and fields is not None:
      rear = [Corner(f"b{n}y{k}", x, y, float(ground.at(x, y)) if ground is not None else 0.0, net=net, width=wide)
              for k, (x, y) in enumerate(between(made[-1], after, fields, ground))]
    run = head + made + rear
    for k, c in enumerate(run):
      c.target = run[k + 1].name if k + 1 < len(run) else tail
    if before is not None:
      before.target = run[0].name
    corners[first:last + 1] = run
    placed.update(c.name for c in run)
  return placed, unused


def heights_at(corners, ground: Heights):
  """Writes each corner's z, the ground's."""
  if not corners:
    return
  z = ground.at(np.array([c.x for c in corners]), np.array([c.y for c in corners]))
  for c, v in zip(corners, z):
    c.z = float(v)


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
  if c.width:
    keys.append(("width", f"{c.width:g}"))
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
    corners.append(Corner(k.get("targetname", ""), x, y, z, k.get("target", ""), k.get("hub", "").split(), k.get("net", "road"),
                          k.get("reverse", ""), float(k.get("width", 0) or 0)))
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


def verify(corners, fields: Distances, margin: float = MARGIN, gap: float = GAP, hubs=None, links=(), ground=None, decks=()) -> Report:
  """Checks a net of corners against the painted road: each corner on the road, each straight between two corners inside it
  and none longer than `gap`, given the `ground`, none more than `ZEPS` (and the file's tenth of a unit) off it, every `target` a corner of the file, the corners of one name one place, no `reverse` (an old
  file's), and the pieces that the chains make; and, given the hubs and links, that each link's two hubs are joined."""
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

  neighbours = {}
  old, off_corner, off_straight, long_straight, pinched, off_ground = [], [], [], [], [], []
  total = 0.0
  for c in corners:
    if not c.name:
      rep.errors.append(f"a corner at {c.x:.0f} {c.y:.0f} has no targetname")
      continue
    neighbours.setdefault(c.name, set())
    if c.reverse:
      old.append(c.name)
    if c.target:
      if c.target not in by_name:
        rep.errors.append(f"corner {c.name} targets {c.target}, which no corner is named")
      else:
        neighbours[c.name].add(c.target)
        neighbours.setdefault(c.target, set()).add(c.name)
        t = by_name[c.target][0]
        union(index[id(c)], index[id(t)])
        run = math.hypot(t.x - c.x, t.y - c.y)
        total += run
        rep.longest = max(rep.longest, run)
        if run > gap + 1.0:
          long_straight.append(c.name)
        depth = chord_depth(fields, (c.x, c.y), (t.x, t.y))
        # over a deck the road is not painted, the water is: its own straights are left out of the test
        if depth < margin and not (c.name in decks and t.name in decks):
          (off_straight if depth < margin - SLACK else pinched).append((c.name, c.target))
        if ground is not None and c.name not in decks and t.name not in decks \
            and ground_deviation(ground, (c.x, c.y), (t.x, t.y), c.z, t.z) > ZEPS + ZSLACK:
          off_ground.append(c.name)
    depth = fields.road(c.x, c.y)
    # a deck's corner stands where the road is not painted: over water, or over a valley that the deck spans, whose road is painted out
    if depth < margin and c.name not in decks:
      (off_corner if depth < margin - SLACK else pinched).append(c.name)
  for name, group in by_name.items():
    for c in group[1:]:
      union(index[id(c)], index[id(group[0])])
    if len(group) > 1:
      if not re.fullmatch(r"j\d+", name):
        rep.errors.append(f"{len(group)} corners are named {name}, which is no junction's")
      elif any(math.hypot(c.x - group[0].x, c.y - group[0].y) > 0.15 for c in group[1:]):
        rep.errors.append(f"the {len(group)} corners named {name} do not stand in one place, as a junction's do")
  for name, near in neighbours.items():
    if not near:
      rep.errors.append(f"corner {name} targets nothing and nothing targets it")
    elif len(near) == 1:
      rep.dead_ends += 1
    elif len(near) >= 3:
      rep.junctions += 1
  at = {c.name: c for c in corners}

  def place(name):
    c = at.get(name)
    return f"{name} ({c.x:.0f} {c.y:.0f})" if c else name

  if old:
    rep.errors.append(f"{len(old)} corners have a reverse, as {', '.join(old[:4])}: the file is of the old format, with a lane each "
                      "way, and is to be made again")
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
  if off_ground:
    rep.errors.append(f"{len(off_ground)} straights lie more than {ZEPS:g} unit from the ground, as "
                      f"{', '.join(place(n) for n in off_ground[:4])}")
  rep.kilometres = total / 1000.0
  groups = {}
  for i, c in enumerate(corners):
    groups.setdefault(find(i), []).append(c)
  for group in groups.values():
    run = 0.0
    for c in group:
      ahead = by_name.get(c.target, [])
      if ahead:
        run += math.hypot(ahead[0].x - c.x, ahead[0].y - c.y)
    rep.pieces.append((len(group), run / 1000.0, sorted({h for c in group for h in c.hub})))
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
        rep.warnings.append(f"hubs {a} and {b} are linked but no road joins them")
  return rep


def header(title: str, result, spec, args_text: str) -> str:
  rep = result["report"]
  side = spec["drive"]
  lines = [f"// {title}'s roads, as chains of path_corner for the vehicles that drive on them: one chain a road, on the road's middle, that a",
           f"// vehicle drives both ways, on the {side} of its travel. Made by `terrainfu roadnet {args_text}`: do not edit it, but its",
           "// hubs' file, and make it again. The game reads this whole, and not through the scenario overlay, which would merge",
           "// the corners of one name. Where roads meet, the junction is one place, named j<n>: each road that begins there begins",
           "// with a corner of that name, all at one origin, and each that ends there ends with a target of it. A corner with no target",
           "// and nothing past it is a dead end, where a vehicle turns round.",
           "//",
           f"// {rep.corners} corners, {rep.kilometres:.1f} km of road in {len(rep.pieces)} piece{'s' * (len(rep.pieces) != 1)}, the longest straight "
           f"{rep.longest:.0f} units, {result['junctions']} junctions, {rep.dead_ends} dead ends"]
  if result["hubs"]:
    lines.append("//\n// hubs, and how far from its road each stands, and the corner nearest it:")
    for h in result["hub_list"]:
      if h.name in result["hubs"]:
        d, c = result["hubs"][h.name]
        lines.append(f"//   {h.name:<24} {h.kind:<10} {h.x:8.0f} {h.y:8.0f}  {d:5.0f} from its road, at {c}")
  if result["skipped"]:
    lines.append("//\n// hubs with no road within their reach, left out: "
                 + ", ".join(f"{n} {d:.0f} units away" for n, d in result["skipped"].items()))
  if result["edged"]:
    lines.append(f"//\n// {result['edged']} stretches of road within {EDGE:g} units of the chart's edge are left off, where the sky box's walls stand")
  if result["shifted"]:
    lines.append(f"//\n// {result['shifted']} roads are moved from the buildings within {CLEARANCE:g} units of their middle, where the painting has room")
  if result["shut"]:
    lines.append(f"//\n// {result['shut']} stretches of road that buildings shut, within {BLOCKED:g} unit of a wall, are left off")
  cut = [x for x in result["crossings"] if not x.get("bridge")]
  if result["carried"]:
    lines.append("//\n// bridges, which carry the roads over water on decks, as the map's bridges file lists them: "
                 + ", ".join(sorted({x["bridge"] for x in result["crossings"] if x.get("bridge")})))
  if cut:
    lines.append("//\n// crossings of water, where the roads are cut, and the net stops at the banks: they have no bridge")
    for k, x in enumerate(cut, 1):
      lines.append(f"//   {k:>3}  from {x['in'][0]:7.0f} {x['in'][1]:7.0f}  to {x['out'][0]:7.0f} {x['out'][1]:7.0f}  "
                   f"{x['length']:5.0f} units, {x['wet']:4.0f} of them wet{'  (needed by a hub route)' if x.get('needed') else ''}")
  return "\n".join(lines) + "\n\n"


def assign_widths(corners, road_of, g: Graph, deep: Distances, widths: RoadWidths):
  """Writes each corner's `width`, how wide its road is painted by `terrainfu ground --road-width`, which `deep`, the road at
  the ground's texels, tells: the class's width, and less where the road is narrower, as `terrainfu ground` measures it. A
  junction is as wide as the widest road that meets it."""
  by_edge = branch_widths(g, deep, widths)
  by_name = {}
  for c in corners:
    by_name.setdefault(c.name, []).append(c)
  for e, (road, chain, names) in road_of.items():
    for name in (*names, f"j{g.edges[e].b}"):
      for c in by_name.get(name, ()):
        c.width = max(c.width, by_edge[e])


def build(fields: Distances, spec: dict, heights=None, z_range=(0.0, 0.0), whole: bool = False,
          bank: float = BANK, fords: bool = False, edge: float = EDGE, footprints=(), widths: RoadWidths = None, deep: Distances = None,
          decks=(), surface=None, landmarks=(), rails=()) -> dict:
  """A map's roads as corners: reads the road from `fields`, and keeps the roads between the hubs of `spec`, or all of them if
  `whole`. Given `widths`, as `terrainfu ground` takes them, and `deep`, the road at the ground's texels, each corner has the
  width that its road is painted. Given `decks`, each a `bridges.Deck`, a road that goes over the water where one of them lies is
  carried over it, with a corner at each end, as many between as its length wants, and at the foot of each ramp, at the deck's heights.
  `landmarks` are footprints that the roads are cleared of before they are routed, where `footprints` are cleared of the roads that
  the hubs keep: a road that a landmark shuts is left off the graph, and the hubs' roads go by another street, where there is one.
  `rails` are the strips of a railway's bed, each (a, b, half): a road that runs along one is the railway painted as a street, and is left off
  as a landmark's is.
  Returns the corners and what was found."""
  g = mask_graph(fields.inside > 0.0, fields)
  if not g.edges:
    raise RoadnetError("the terrain map's red holds no road")
  prune_spurs(g)
  contract(g)
  smooth_edges(g)
  centre_edges(g, fields)
  railed = cut_railways(g, rails) if rails else 0
  join_decks(g, [d.bridge for d in decks])
  hubs = spec["hubs"]
  needed = None
  if not whole and hubs and not fords:
    # the roads that the hubs would use if the water were no bar: the crossings they need
    free = g.copy()
    places, _ = attach_hubs(free, hubs)
    keep, _ = routes(free, [h for h in hubs if h.name in places], {n: v[1] for n, v in places.items()}, spec["links"], spec["near"])
    needed = np.vstack([free.edges[e].pts for e in keep]) if keep else np.zeros((0, 2))
  by_edge = branch_widths(g, deep, widths) if widths is not None and deep is not None else {}
  crossings = [] if fords else cut_water(g, fields, bank, bridges=[d.bridge for d in decks])
  for x in crossings:
    if by_edge.get(x.get("edge")):
      x["width"] = by_edge[x["edge"]]
  edged = cut_edge(g, fields.size, edge) if edge > 0 else 0
  if needed is not None and len(needed):
    from scipy.spatial import cKDTree
    tree = cKDTree(needed)
    for x in crossings:
      x["needed"] = bool(tree.query(x["in"])[0] < 3.0 and tree.query(x["out"])[0] < 3.0)
  clear_buildings(g, fields, landmarks)
  shut_first = cut_blocked(g, landmarks)
  drop_islands(g, landmarks)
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
  ground = Heights(heights, z_range, fields.size) if heights is not None else None
  if surface is not None:
    ground = Surface(surface, ground)
  moved = clear_buildings(net, fields, [*footprints, *landmarks])
  if landmarks:
    # the lines that were moved before the routes were, whose merged edges hold the moves: they are simplified as closely
    moved |= near_buildings(net, landmarks, CLEARANCE * 1.5)
  shut = cut_blocked(net, [*footprints, *landmarks]) + shut_first
  corners, off, road_of = chains(net, fields, ground=ground, tight=moved)
  if widths is not None:
    assign_widths(corners, road_of, net, deep, widths)
  drop_hooks(corners, fields)
  ease_hairpins(corners, fields)
  where = label_hubs(corners, hub_places)
  if ground is not None:
    heights_at(corners, ground)
  carried, unused = lay_decks(corners, decks, fields, ground)
  rep = verify(corners, fields, hubs=[h.name for h in hubs] if not whole else None, links=spec["links"], ground=ground, decks=carried)
  if unused:
    rep.warnings.append(f"{len(unused)} bridges carry no road of the net, which the hubs do not need or that is cut: " + ", ".join(unused))
  if lonely:
    rep.warnings.append(f"{len(lonely)} hubs are joined to no other hub, no road between them surviving the water or being painted, "
                        f"and have the roads within {spec['district']:g} units of them instead: {', '.join(lonely)}")
  if skipped:
    rep.warnings.append(f"{len(skipped)} optional hubs have no road within reach and are left out: "
                        + ", ".join(f"{n} ({d:.0f} units)" for n, d in skipped.items()))
  junctions = sum(1 for ends in net.incident().values() if len(ends) >= 3)
  return {"corners": corners, "report": rep, "crossings": crossings, "carried": sorted(carried), "hubs": {n: (places[n][0], where[n][0]) for n in where},
          "junctions": junctions, "edged": edged, "railed": railed, "shifted": len(moved), "shut": shut, "off": off, "lonely": lonely, "skipped": skipped, "hub_list": hubs}


def format_file(result: dict, spec: dict, title: str, args_text: str) -> str:
  return header(title, result, spec, args_text) + "\n".join(corner_text(c) for c in result["corners"])


def describe(rep: Report) -> list:
  lines = [f"{rep.corners} corners, {rep.kilometres:.1f} km of road, the longest straight {rep.longest:.0f} units, "
           f"{rep.junctions} forks, {rep.dead_ends} dead ends"]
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
  p.add_argument("--bank", type=float, default=BANK,
                 help=f"how far from the water's edge a road is cut (default {BANK:g})")
  p.add_argument("--fords", action="store_true", help="leave the roads through the water, to see what they would reach")
  p.add_argument("--edge", type=float, default=EDGE,
                 help=f"how far inside the chart's edge a road is cut: a vehicle keeps to the right of the line (default {EDGE:g}; 0 cuts none)")
  p.add_argument("--map", metavar="MAP", help="the generated .map, whose brushes give the corners' heights, and whose buildings the line "
                                               f"is moved from, with --buildings, where it is within {CLEARANCE:g} units of one and the painted road has room")
  p.add_argument("--buildings", metavar="JSON", help="the buildings' manifest, buildings.json, which gives their footprints: leave it off "
                                                      "where the footprints, the bounding boxes of the models, cover the streets (London's blocks)")
  p.add_argument("--landmarks", metavar="JSON", help="the landmarks that blockfu stands, whose footprints the roads go round, or are cut "
                                                      "by where they cannot: the buildings of London, which --buildings must leave off")
  p.add_argument("--rails", metavar="RAILS", help="the path_corner chains of the map's `_rails.ent`, as `terrainfu railnet` writes it: a road that runs "
                                                  f"{RAIL_ALONG:g} units or more along a railway's bed, which is a band that is painted as a street, is left off, and a street that "
                                                  "crosses the bed stays, as a level crossing")
  p.add_argument("--reach", type=float, default=REACH, help=f"how far a hub reaches for a road (default {REACH:g})")
  p.add_argument("--road-width", type=float, nargs="+", metavar="UNITS",
                 help="how wide the ground paints a side road, or a side road and a main road, as `terrainfu ground --road-width` takes "
                      "them: each corner then has a `width`, its road's painted width, for the vehicles' lanes")
  p.add_argument("--road-main-over", type=float, default=ROAD_MAIN_OVER, metavar="UNITS", help="as `terrainfu ground` takes it")
  p.add_argument("--road-square", type=float, default=ROAD_SQUARE, metavar="UNITS", help="as `terrainfu ground` takes it")
  p.add_argument("--main-roads", metavar="TERRAIN", help="as `terrainfu ground` takes it: the roads that this terrain map lacks are side roads")
  p.add_argument("--heightmap-heights", action="store_true",
                 help="the corners' heights are the heightmap's, not the --map's baked ground, which the brushes' tolerance lowers or raises "
                      "from the heightmap's by metres where a bank is steep (the default, with a --map)")
  p.add_argument("--bridges", metavar="JSON", help="the map's bridges file, `<map>-bridges.json`, as `terrainfu bridges` writes it: a road that "
                                                    "goes over water where a bridge lies is carried over its deck, whose heights come from --map")


def run(args) -> int:
  import os
  from toolcommon import load_gray
  import mapfile
  try:
    if args.pixels < 256 or args.pixels % 2:
      raise RoadnetError("--pixels is an even number, 256 or more")
    if args.bank < 0 or args.edge < 0:
      raise RoadnetError("--bank and --edge are not negative")
    if args.buildings and not args.map:
      raise RoadnetError("--buildings gives the footprints of the --map's buildings: name the --map too")
    spec = read_spec(args.hubs, args.reach) if args.hubs else {"drive": "right", "hubs": [], "links": [], "near": NEAR}
    if args.drive:
      spec["drive"] = args.drive
    if not args.hubs and not args.whole:
      raise RoadnetError("--hubs names the map's hubs, or --whole writes the whole network")
    terrain = load_rgb(args.terrain, RoadnetError, "terrain map", np.float32)
    heights = load_gray(args.heights, RoadnetError, "heightmap") if args.heights else None
    fields = read_distances(terrain, args.size, args.pixels)
    widths, deep = from_arguments(args, terrain, RoadnetError, args.size)
    del terrain
    footprints = read_footprints(args.map, args.buildings) if args.buildings else []
    landmarks = landmark_footprints(args.landmarks) if getattr(args, "landmarks", None) else []
    decks = []
    brushes = None
    if args.map and not getattr(args, "heightmap_heights", False) or getattr(args, "bridges", None):
      import sceneryfu
      if not args.map:
        raise RoadnetError("--bridges takes the decks' heights from the --map, whose water and banks they lie on")
      brushes = sceneryfu.Ground(mapfile.read_map(args.map))
    if getattr(args, "bridges", None):
      decks = [bridges_module.levels(b, brushes) for b in bridges_module.read(args.bridges) if b.kind == "road"]
    # the corners' heights are the baked ground's, which the brushes' tolerance moves from the heightmap's by metres
    surface = brushes if args.map and not getattr(args, "heightmap_heights", False) else None
    strips = rails_module.strips(args.rails, RoadnetError) if getattr(args, "rails", None) else ()
    result = build(fields, spec, heights, tuple(args.z_range), args.whole, args.bank, args.fords, args.edge, footprints, widths, deep, decks,
                   surface, landmarks, strips)
    title = os.path.basename(os.path.dirname(os.path.abspath(args.output))) or "a map"
    mapfile.write_atomic(args.output, format_file(result, spec, title, " ".join(sys.argv[2:]) if sys.argv[1:2] == ["roadnet"] else "roadnet"))
  except (RoadnetError, bridges_module.BridgeError, OSError, mapfile.MapError) as e:  # a bridge that the ground cannot place is told as the tool's own error
    print(f"terrainfu roadnet: {e}", file=sys.stderr)
    return 1
  rep = result["report"]
  print(f"terrainfu roadnet: wrote {args.output}: " + "\n  ".join(describe(rep)), file=sys.stderr)
  cut = [x for x in result["crossings"] if not x.get("bridge")]
  if result["carried"]:
    print(f"  {len(result['carried'])} corners carry the roads over {len({x['bridge'] for x in result['crossings'] if x.get('bridge')})} bridges",
          file=sys.stderr)
  if result["railed"]:
    print(f"  {result['railed']} stretches of road along a railway's bed left off", file=sys.stderr)
  if cut:
    need = sum(1 for x in cut if x.get("needed"))
    print(f"  {len(cut)} crossings of water left off, {need} of them on roads the hubs would use", file=sys.stderr)
  for w in rep.warnings:
    print(f"  warning: {w}", file=sys.stderr)
  for e in rep.errors:
    print(f"  ERROR: {e}", file=sys.stderr)
  return 1 if rep.errors else 0
