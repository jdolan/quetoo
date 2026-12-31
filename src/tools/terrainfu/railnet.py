"""Lay a railway for each team across a map, the flattest way between points chosen by hand, and write the rails it follows.

A map's railways are few and plain: a line or two for each team, which serve the front from its own side. Each line is a short
list of points in a file of the map's own (`scripts/aces/vehicles/<map>-rails.json`): the first is where it comes in, from the
back edge, the last its railhead, and the points between draw the way an engineer would go. This finds the flattest line from the
first to the last that lies within the line's `corridor` of the points' polyline, and measures it. It reads the ground as
`terrainfu aerodromes` does, and changes nothing in it:

- A line is the path of least cost over a grid of 25 units to a cell, whose moves go 125 units on one of sixteen headings and turn
  no more than one heading a move, so that its curves are 300 units across or more before they are smoothed (a line's `radius`
  asks for a tighter one, 200 in a valley). A move costs its length times what the ground costs, and times the grade it climbs,
  which is steeply more as it is steeper than a hundredth. The heights are smoothed over 30 units first, as a cutting and an
  embankment smooth them.
- The water is a wall, with a margin beside it; so are the front and its margin, ground steeper than `STEEP_WALL`, the aerodromes'
  landing grounds, villages, buildings, and guns and nests. A road is crossed square, and costs a good deal to run along; a wood
  costs, for a cutting is made through it. A line keeps 1500 units from the map's edge, but where an end runs off it.
- The rule that a line is measured against (`breaks_rule`): its grade over any 200 units is 4% at the most and 2% on the mean, it is
  3 km long at least, and it stays 1500 units from the front. Where it lies between 1500 and 7000 units from the front, and what it
  passes (villages, aerodromes), are reported for a line to be judged by.
- A line that cannot be laid says how far it got, and what to move: a point may be on ground that is kept off, or on the far side
  of a river, or in a pocket.

This search is how a map's first railway is made: its result, `--ent`, goes into the painter's `rails` layer (`terrainfu raillayer` draws it
there, once), and the painter owns the railway from then on. It is not run again on a map that has a drawn railway, for it would lay lines of
its own beside what is painted; `--drawn` lays the rails along the layer instead.

`--drawn MASK` takes the lines from what is drawn, which is the railway itself: the layer `rails` of the map's .xcf, which `terrainfu xcf`
writes as `<map>-rails.png`. Each line of the file is then the line that is drawn from its first point (its ends may be as far as 1,200
units from where the file puts them): the rails follow the drawing, a little eased where a curve of it is sharper than the line's radius,
and the file says only what a drawing cannot, which team a line is, and its name. The search, the corridor and the rule's front are not
used: a drawn line is as it is drawn, and is reported against the rule's grade and what it stands on. A line drawn that no line of the file
is at, or one of the file's that is not drawn, is an error, so that a line that is painted is never left out without a word.
`--check-only ENT` reads a `_rails.ent` back against the drawing and fails where they lie apart.

It writes a report; a picture of the lines over the map's chart, each coloured by its grade, with the grade written along it; the
lines as JSON; and `--ent`, a map's `_rails.ent`: one chain of `path_corner` a line, a corner no more than 100 units from the next
and, on a curve, close enough that the straight between two lies within a third of a unit of the arc. `terrainfu ground`,
`chart` and `mask` take that file with `--rails` and paint the rails from its lines, and the game's trains follow it. It needs
numpy, scipy and Pillow.
"""

import json
import math
import os
import sys
from dataclasses import dataclass, field

import numpy as np

import mapfile

from .aerodromes import Grid, fill, read_fields
from .terrainmap import TerrainMapError, slopes


# the work grid: units to a cell. Smaller makes finer routes and slower ones: a cell of 25 is 420,000 cells on a 16 km map, and sixteen
# headings each
CELL = 25.0
# the heights are smoothed by a Gaussian this many units across (one sigma), as a cutting and an embankment would smooth them
HEIGHT_SMOOTH = 30.0
# the grade wanted, the grade that is the most over any WINDOW units, and the length that a grade is measured over
GRADE_WANTED = 0.01
GRADE_MAX = 0.02
WINDOW = 200.0
# what a step costs, times its length: 1 plus this times the square of its grade in hundredths, and a good deal more for each
# hundredth that it climbs beyond GRADE_MAX
GRADE_COST = 0.9
GRADE_WALL_COST = 40.0
# no step climbs more than this, whatever the way round costs: a line that cannot be laid without is said not to be
GRADE_HARD = 0.25
# the ground's own slope, in degrees: a cutting is made through what is steeper than STEEP and no line goes over WALL
STEEP = 6.0
STEEP_WALL = 14.0
# the woods cost a cell this much more, and a road's cell, which is crossed and not run along
WOOD_COST = 6.0
ROAD_COST = 14.0
NEAR_ROAD_COST = 2.0
# a road is crossed square: a cell on it costs this much times how far from square the line crosses it, 0 at right angles and 1
# along it, squared
ROAD_SQUARE_COST = 160.0
# the water is kept off by this many units and the front, which is a wall at its mask's half, by this many, with the ground
# beyond it as far as FRONT_NEAR costing the more the nearer it is
WATER_MARGIN = 50.0
FRONT_WALL = 0.5
FRONT_MARGIN = 350.0
FRONT_NEAR = 1800.0
FRONT_COST = 3.0
# the places that a line stands clear of: a village's streets, a building's walls, a gun, a nest, a landing ground's box and the line
# along which aircraft take off, which is a field's own, so far
VILLAGE_CLEAR = 200.0
BUILDING_CLEAR = 40.0
POINT_CLEAR = 100.0
FIELD_CLEAR = 120.0
# the curve of a line is held to a radius of this many units, and it is measured over this far to each side
MIN_RADIUS = 300.0
RADIUS_SPAN = 50.0
# the path is resampled to a point this many units apart, and smoothed by a Gaussian of SMOOTH units
STEP = 10.0
SMOOTH = 50.0
# the edge of the map: no line is laid within this many units of it, but where it begins or ends
EDGE = 60.0
# a crossing that is not square: the angle between the line and the road, in degrees, below which it is said
OBLIQUE = 55.0
# the route's states are a cell and one of HEADINGS directions, and a move goes STRIDE units in the same direction or one turn to either
# side: a turn is 360/HEADINGS degrees, and over STRIDE units that is a curve of 330 units radius or more, which MIN_RADIUS asks
HEADINGS = 16
STRIDE = 125.0
# what a turn costs, in units of a straight move's length: a line is kept straight but for what the ground asks of it
TURN_COST = 0.08
# the route may end this far from the point asked
END_REACH = 70.0
# a drawn line (`--drawn`) belongs to the file's line whose first point is within DRAWN_REACH of one of its ends; the smoothing that eases
# its curves to the line's radius grows by EASE_STEP up to EASE_MOST; and the rails and their drawing agree where each lies within
# DRAWN_APART of the other
DRAWN_REACH = 1200.0
EASE_STEP = 50.0
EASE_MOST = 800.0
DRAWN_APART = 120.0


class RailnetError(TerrainMapError):
  pass


@dataclass
class Line:
  """One line of the file: its name, its team, its points in the world and the limits on where it goes."""
  name: str
  team: int
  points: list
  band: tuple = None  # (near, far): units behind the front, on the side of its first point
  corridor: float = 0.0  # units from the line the points draw, within which the route may move to flatter ground, or 0 for the whole map
  radius: float = 0.0  # the tightest curve it may take, or 0 for MIN_RADIUS: a line in a valley may ask for 200
  edge: float = 1500.0  # units from the map's edge that it keeps, but where an end runs off it, or 0 for none


@dataclass
class Route:
  """A line laid: its points in the world, a STEP apart, and what the report says of it."""
  line: Line
  points: list = field(default_factory=list)
  length: float = 0.0
  straight: float = 0.0  # the distance between its ends
  worst: float = 0.0  # the steepest grade over any WINDOW, in hundredths
  worst_at: tuple = (0.0, 0.0)
  mean: float = 0.0
  over_wanted: float = 0.0  # units of it at more than GRADE_WANTED over a window
  over_max: float = 0.0  # units of it at more than GRADE_MAX over a window
  climb: float = 0.0  # metres, all the rises added
  radius: float = 0.0  # the tightest curve, in units
  woods: float = 0.0  # units through a wood
  along_road: float = 0.0  # units on a road, less its crossings
  crossings: list = field(default_factory=list)  # (x, y, angle) of each road it crosses
  grades: list = field(default_factory=list)  # grade over a window at each point, hundredths, signed
  problems: list = field(default_factory=list)
  said: list = field(default_factory=list)
  warnings: list = field(default_factory=list)  # what a drawn line may do and is told of: it stands where a village holds the ground
  drawn: bool = False  # the line is as it was drawn, which a village does not bar
  front_near: float = 0.0  # the nearest it comes to the front, and the farthest it goes from it, in units
  front_far: float = 0.0
  in_band: float = 0.0  # units of it between RULE_FRONT's two distances from the front
  edge: float = 0.0  # the nearest it comes to the map's edge, off the ends
  passes: list = field(default_factory=list)  # what it passes within PASS_BY units: "village at x y", "aerodrome name"


def read_lines(path: str) -> tuple:
  """The lines of a map's file of rails, and its settings: JSON, with `//` comments allowed."""
  from . import rails as rails_module
  with open(path, encoding="utf-8") as f:
    text = rails_module.without_comments(f)
  try:
    data = json.loads(text)
  except ValueError as err:
    raise RailnetError(f"{path}: {err}") from err
  lines = []
  for k, entry in enumerate(data.get("lines", [])):
    try:
      points = [(float(x), float(y)) for x, y in entry["points"]]
      name = entry["name"]
    except (KeyError, TypeError, ValueError) as err:
      raise RailnetError(f"{path}: line {k + 1} lacks a name or its points, each [x, y]: {err!r}") from err
    if len(points) < 2:
      raise RailnetError(f"{path}: line {name} has fewer than two points")
    band = tuple(float(v) for v in entry["band"]) if "band" in entry else None
    lines.append(Line(name, int(entry.get("team", 0)), points, band, float(entry.get("corridor", 0.0)), float(entry.get("radius", 0.0)),
                      float(entry.get("edge", RULE_EDGE))))
  if not lines:
    raise RailnetError(f"{path}: no lines")
  return lines, data


# -- the ground --------------------------------------------------------------------------------------------------------

def sample(a, n: int, reduce: str = "mean"):
  """An image whose corner pixels' centers lie on the corners of the terrain, taken at `n` nodes across, the same: the mean of the
  pixels that a node covers, or the most of them, which keeps a thin river or road."""
  from scipy.ndimage import map_coordinates, maximum_filter, uniform_filter
  a = np.asarray(a, dtype=np.float32)
  k = (a.shape[0] - 1) / (n - 1)
  if k > 1.0:
    width = int(math.ceil(k))
    a = maximum_filter(a, size=width) if reduce == "max" else uniform_filter(a, size=width)
  at = np.arange(n) * k
  rows, cols = np.meshgrid(at, at, indexing="ij")
  return map_coordinates(a, [rows, cols], order=0 if reduce == "max" else 1, mode="nearest")


def road_angles(road):
  """The direction of the road at each cell, in radians in the world's frame (x east, y north), from the structure tensor of the road's
  mask blurred a little: the gradient points across a road, and the road lies at right angles to it."""
  from scipy.ndimage import gaussian_filter
  m = gaussian_filter(road.astype(np.float32), 1.2)
  gr, gc = np.gradient(m)
  gx, gy = gc, -gr
  jxx, jxy, jyy = (gaussian_filter(v, 2.0) for v in (gx * gx, gx * gy, gy * gy))
  across = 0.5 * np.arctan2(2.0 * jxy, jxx - jyy)
  return (across + math.pi / 2).astype(np.float32)


class Ground:
  """A map's ground at the work grid's cells, whose corners lie on the terrain's, as the images' do."""

  def __init__(self, terrain, heights, front, size: float, z_range, cell: float = CELL, exact: bool = False):
    from scipy.ndimage import gaussian_filter
    self.size = size
    self.n = int(round(size / cell)) + 1
    self.cell = size / (self.n - 1)
    n = self.n
    lo, hi = z_range
    z = lo + (hi - lo) * sample(heights, n)
    self.z = gaussian_filter(z, HEIGHT_SMOOTH / self.cell, mode="nearest")
    # a graded map's rails lie in a bed that the work grid's cells and their smoothing would fill in: its heights are the heightmap's own
    self.fine = (lo + (hi - lo) * heights.astype(np.float64)) if exact else None
    self.road = sample(terrain[..., 0], n, "max") > 0.5
    self.wood = sample(terrain[..., 1], n) > 0.5
    self.water = sample(terrain[..., 2], n, "max") > 0.25
    self.front = sample(front, n, "max")
    self.slope = slopes(self.z, (self.cell, self.cell))
    self.road_angle = road_angles(self.road)
    self.forbidden = np.zeros((n, n), dtype=bool)
    self.village_zone = np.zeros((n, n), dtype=bool)  # what a village holds, of the forbidden ground, which a drawn line is told of and not barred from
    self.cost = np.ones((n, n), dtype=np.float32)
    self.wall = self.front >= FRONT_WALL
    self.territories = None  # label of the part of the map that lies between the front's walls, one for each team's, once the costs are made
    self.places = []  # (kind, x, y) of each village and aerodrome, which a line is said to pass

  def height(self, pts):
    """The ground's height at world points, bilinear: the smoothed work grid's, or with `exact` the heightmap's own."""
    if self.fine is not None:
      from .railgrade import interpolate
      pts = np.asarray(pts)
      return interpolate(self.fine, pts[:, 0], pts[:, 1], self.size)
    return height_at(self.z, self, pts)

  def xy(self, row, col):
    return col * self.cell - self.size / 2, self.size / 2 - row * self.cell

  def rc(self, x, y):
    """The cell nearest a world point, as floats."""
    return (self.size / 2 - y) / self.cell, (x + self.size / 2) / self.cell

  def cell_of(self, x, y):
    r, c = self.rc(x, y)
    return int(min(max(round(r), 0), self.n - 1)), int(min(max(round(c), 0), self.n - 1))

  def grid(self):
    """The cell grid as a Grid that `terrainfu aerodromes`' helpers draw into, one pixel a node."""
    return Grid(self.n, self.size)

  def keep_off(self, fields=(), villages=(), buildings=(), points=()):
    """Builds the walls and the costs."""
    from scipy.ndimage import binary_dilation, distance_transform_edt, gaussian_filter, label
    n, cell = self.n, self.cell
    grid = self.grid()

    def disc_mask(items, radius):
      mask = np.zeros((n, n), dtype=bool)
      for item in items:
        x, y = item[0], item[1]
        r = (item[2] if len(item) > 2 else 0.0) + radius
        row, col = self.rc(x, y)
        k = int(math.ceil(r / cell)) + 1
        r0, r1, c0, c1 = max(0, int(row) - k), min(n, int(row) + k + 2), max(0, int(col) - k), min(n, int(col) + k + 2)
        if r0 >= r1 or c0 >= c1:
          continue
        yy, xx = np.mgrid[r0:r1, c0:c1]
        mask[r0:r1, c0:c1] |= np.hypot(yy - row, xx - col) * cell <= r
      return mask

    margin = max(1, int(round(WATER_MARGIN / cell)))
    water = binary_dilation(self.water, iterations=margin)
    # the front's own distance, in units, from its wall: the strip of country on a team's side is made from it
    self.front_distance = distance_transform_edt(~self.wall) * cell
    forbidden = water | (self.front_distance < FRONT_MARGIN) | self.wall
    forbidden |= self.slope > STEEP_WALL
    for f in fields:
      zone = np.zeros((n, n), dtype=bool)
      fill(grid, zone, f.zone())
      fill(grid, zone, f.line())
      forbidden |= distance_transform_edt(~zone) * cell < FIELD_CLEAR
    self.village_zone = disc_mask(villages, VILLAGE_CLEAR)
    forbidden |= self.village_zone
    forbidden |= disc_mask(buildings, BUILDING_CLEAR)
    forbidden |= disc_mask(points, POINT_CLEAR)
    edge = max(1, int(round(EDGE / cell)))
    forbidden[:edge, :] = forbidden[-edge:, :] = True
    forbidden[:, :edge] = forbidden[:, -edge:] = True
    self.forbidden = forbidden
    self.places = [("village", float(v[0]), float(v[1])) for v in villages] + [("aerodrome", f.x, f.y) for f in fields]

    cost = np.ones((n, n), dtype=np.float32)
    cost += WOOD_COST * self.wood
    cost += ROAD_COST * self.road
    cost += NEAR_ROAD_COST * binary_dilation(self.road, iterations=2)
    cost *= 1.0 + 0.5 * (np.maximum(self.slope - STEEP, 0.0) / STEEP) ** 2
    cost += FRONT_COST * np.clip(1.0 - self.front_distance / FRONT_NEAR, 0.0, 1.0)
    self.cost = cost.astype(np.float32)

    # which territory a cell is in, the part of the map that a team stands on, cut off from the others' by the front, for a line that keeps to its team's
    self.territories, _ = label(~self.wall)

  def snap(self, x, y, reach: int = 8):
    """The free cell nearest a point, within `reach` cells, and how far from the point it is, in units."""
    r, c = self.cell_of(x, y)
    if not self.forbidden[r, c]:
      return r, c, 0.0
    best = None
    for dr in range(-reach, reach + 1):
      for dc in range(-reach, reach + 1):
        rr, cc = r + dr, c + dc
        if 0 <= rr < self.n and 0 <= cc < self.n and not self.forbidden[rr, cc]:
          d = math.hypot(dr, dc)
          if best is None or d < best[0]:
            best = (d, rr, cc)
    if best is None:
      raise RailnetError(f"the ground at {x:.0f} {y:.0f} is a wall for 8 cells about it: water, the front, a field, a village, a building or a gun")
    return best[1], best[2], best[0] * self.cell


def load(images: str, name: str, size: float, z_range, cell: float = CELL, exact: bool = False) -> Ground:
  """A map's ground from its images: `<name>-terrain.png`, `-heightmap.png` and `-front.png` in a folder. With `exact`, heights are
  read from the heightmap at its own resolution (`Ground.height`), as a graded map's must be."""
  from PIL import Image
  Image.MAX_IMAGE_PIXELS = None

  def read(kind, mode):
    path = os.path.join(images, f"{name}-{kind}.png")
    if not os.path.isfile(path):
      raise RailnetError(f"no {path}: bake the map's images first (`make -C src/aces/maps ../../../build/aces/images/{name}-{kind}.png`)")
    return Image.open(path).convert(mode)

  terrain = np.asarray(read("terrain", "RGB"), dtype=np.float32) / 255.0
  heights = np.asarray(read("heightmap", "I"), dtype=np.float32) / 65535.0
  front = np.asarray(read("front", "L"), dtype=np.float32) / 255.0
  ground = Ground(terrain, heights, front, size, z_range, cell, exact)
  ground.terrain = terrain
  return ground


# -- the route ---------------------------------------------------------------------------------------------------------

def moves(cell: float, stride: float = STRIDE):
  """The HEADINGS vectors, in cells as (row, column), that a move of `stride` units goes in each direction, the same number of cells
  along the longer axis, and the cells that each passes through, one a step: heading 0 is east, and they go round to the north."""
  k = max(2, int(round(stride / cell)))
  out = []
  for h in range(HEADINGS):
    a = 2.0 * math.pi * h / HEADINGS
    x, y = math.cos(a), math.sin(a)
    s = k / max(abs(x), abs(y))
    dc, dr = int(round(x * s)), -int(round(y * s))
    m = max(abs(dr), abs(dc))
    along = [(int(round(dr * j / m)), int(round(dc * j / m))) for j in range(m + 1)]
    out.append(((dr, dc), along))
  return out


def step_costs(ground: Ground, allowed, vectors):
  """For each heading, an array over the cells: what a move that starts there costs, or inf where it leaves the map or crosses a cell
  that is not `allowed`. The cost is the ground's, and the grade's, taken cell by cell along the move."""
  n = ground.n
  z, cost = ground.z, ground.cost
  out = []
  for (dr, dc), along in vectors:
    w = np.zeros((n, n), dtype=np.float32)
    ok = np.ones((n, n), dtype=bool)
    r0, r1 = max(0, -dr), min(n, n - dr)
    c0, c1 = max(0, -dc), min(n, n - dc)
    inside = np.zeros((n, n), dtype=bool)
    inside[r0:r1, c0:c1] = True
    ok &= inside
    for (ar, ac), (br, bc) in zip(along, along[1:]):
      # the sub-move from cell a to cell b, for every cell c that starts the whole move, c + a and c + b
      sr0, sr1 = max(0, -ar, -br), min(n, n - ar, n - br)
      sc0, sc1 = max(0, -ac, -bc), min(n, n - ac, n - bc)
      if sr0 >= sr1 or sc0 >= sc1:
        ok[:] = False
        continue
      s = (slice(sr0, sr1), slice(sc0, sc1))
      sa = (slice(sr0 + ar, sr1 + ar), slice(sc0 + ac, sc1 + ac))
      sb = (slice(sr0 + br, sr1 + br), slice(sc0 + bc, sc1 + bc))
      length = math.hypot(br - ar, bc - ac) * ground.cell
      grade = np.abs(z[sb] - z[sa]) / length
      hundredths = grade / GRADE_WANTED
      mult = 1.0 + GRADE_COST * hundredths ** 2 + GRADE_WALL_COST * np.maximum(grade - GRADE_MAX, 0.0) / GRADE_WANTED
      w[s] += length * mult * 0.5 * (cost[sa] + cost[sb])
      # a road's cell is crossed square: along it, the cost is the more
      heading = math.atan2(-(br - ar), bc - ac)
      off = np.abs(np.sin(heading - ground.road_angle[sb]))
      w[s] += length * ROAD_SQUARE_COST * ground.road[sb] * (1.0 - off) ** 2
      ok[s] &= allowed[sb] & (grade <= GRADE_HARD)
    out.append(np.where(ok & allowed, w, np.inf).astype(np.float32))
  return out


def search(ground: Ground, allowed, a, headings=None, stride: float = STRIDE):
  """The cost of the cheapest path over the cells `allowed` from cell `a` to every state, the line turning no more than one heading a move,
  and the state before each on it: (dist, pred, source), where a state is `heading * n * n + row * n + col`. `headings` are those it may
  begin on, all if none are given."""
  from scipy.sparse import csr_matrix
  from scipy.sparse.csgraph import dijkstra
  n = ground.n
  nn = n * n
  states = HEADINGS * nn
  source = states
  vectors = moves(ground.cell, stride)
  weights = step_costs(ground, allowed, vectors)
  src, dst, w = [], [], []
  cells = np.arange(nn, dtype=np.int32).reshape(n, n)
  for hp, ((dr, dc), _) in enumerate(vectors):
    r0, r1 = max(0, -dr), min(n, n - dr)
    c0, c1 = max(0, -dc), min(n, n - dc)
    if r0 >= r1 or c0 >= c1:
      continue
    base = weights[hp][r0:r1, c0:c1]
    good = np.isfinite(base)
    if not good.any():
      continue
    start = cells[r0:r1, c0:c1][good]
    end = cells[r0 + dr:r1 + dr, c0 + dc:c1 + dc][good]
    step = base[good]
    for turn in (-1, 0, 1):
      h = (hp - turn) % HEADINGS
      src.append(h * nn + start)
      dst.append(hp * nn + end)
      w.append(step + abs(turn) * TURN_COST * math.hypot(dr, dc) * ground.cell)
  ra, ca = a
  for h in (range(HEADINGS) if headings is None else headings):
    src.append(np.array([source], dtype=np.int32))
    dst.append(np.array([h * nn + ra * n + ca], dtype=np.int32))
    w.append(np.array([0.0], dtype=np.float32))
  src, dst, w = np.concatenate(src), np.concatenate(dst), np.concatenate(w)
  graph = csr_matrix((w, (src, dst)), shape=(states + 1, states + 1))
  del src, dst, w
  dist, pred = dijkstra(graph, directed=True, indices=source, return_predecessors=True)
  return dist, pred, source


def trace(ground: Ground, pred, source, state):
  """The cells, as (row, col), of the path to a state from `search`, and the heading it ends on."""
  n = ground.n
  nn = n * n
  path = []
  k = int(state)
  while k != source:
    path.append(k)
    k = int(pred[k])
  path.reverse()
  return [divmod(s % nn, n) for s in path], path[-1] // nn


def best_end(ground: Ground, dist, b):
  """The state nearest in cost to cell `b` that lies within END_REACH of it, and what it costs, or (None, inf)."""
  n = ground.n
  nn = n * n
  rb, cb = b
  reach = int(math.ceil(END_REACH / ground.cell))
  best, cost = None, math.inf
  for rr in range(max(0, rb - reach), min(n, rb + reach + 1)):
    for cc in range(max(0, cb - reach), min(n, cb + reach + 1)):
      off = math.hypot(rr - rb, cc - cb) * ground.cell
      if off > END_REACH:
        continue
      for h in range(HEADINGS):
        d = dist[h * nn + rr * n + cc] + off
        if d < cost:
          best, cost = h * nn + rr * n + cc, d
  return best, cost


def leg(ground: Ground, allowed, a, b, headings=None, radius: float = MIN_RADIUS):
  """The path of least cost over the cells `allowed` from cell `a` to the cells within END_REACH of cell `b`, the line turning no more than
  one heading a move, and its curves no tighter than `radius`: as a list of (row, col) and the heading the path ends on, or, if there is
  no way, None and the cell that it reached nearest to `b`."""
  dist, pred, source = search(ground, allowed, a, headings, STRIDE * radius / MIN_RADIUS)
  state, cost = best_end(ground, dist, b)
  if state is None or not math.isfinite(cost):
    # how far it got: the reached cell nearest the end
    n = ground.n
    best = np.min(dist[:HEADINGS * n * n].reshape(HEADINGS, n, n), axis=0)
    rows, cols = np.nonzero(np.isfinite(best))
    k = int(np.argmin(np.hypot(rows - b[0], cols - b[1])))
    return None, (int(rows[k]), int(cols[k]))
  return trace(ground, pred, source, state)


def resample(points, step: float = STEP):
  """A polyline of (x, y) as points a `step` apart along it, its ends kept."""
  pts = np.asarray(points, dtype=np.float64)
  seg = np.hypot(*np.diff(pts, axis=0).T)
  at = np.concatenate(([0.0], np.cumsum(seg)))
  total = at[-1]
  m = max(2, int(round(total / step)) + 1)
  s = np.linspace(0.0, total, m)
  return np.column_stack((np.interp(s, at, pts[:, 0]), np.interp(s, at, pts[:, 1])))


def smooth(points, sigma: float, step: float = STEP):
  """A resampled polyline, smoothed by a Gaussian of `sigma` units along it, its ends held where they are and the line carried on
  past them straight, so that they stay put."""
  from scipy.ndimage import gaussian_filter1d
  pts = np.asarray(points, dtype=np.float64)
  s = sigma / step
  if len(pts) < 3 or s <= 0:
    return pts
  pad = min(int(4 * s) + 1, len(pts) - 1)
  head = 2 * pts[0] - pts[1:pad + 1][::-1]
  tail = 2 * pts[-1] - pts[-pad - 1:-1][::-1]
  out = gaussian_filter1d(np.vstack((head, pts, tail)), s, axis=0, mode="nearest")[pad:pad + len(pts)]
  out[0], out[-1] = pts[0], pts[-1]
  return out


def radii(points, span: float = RADIUS_SPAN, step: float = STEP):
  """The radius of the curve at each point of a resampled polyline, from it and the points `span` units to either side, in units:
  infinite where it is straight, and at the ends."""
  pts = np.asarray(points, dtype=np.float64)
  k = max(1, int(round(span / step)))
  out = np.full(len(pts), np.inf)
  if len(pts) <= 2 * k:
    return out
  a, b, c = pts[:-2 * k], pts[k:-k], pts[2 * k:]
  ab, bc, ca = np.hypot(*(b - a).T), np.hypot(*(c - b).T), np.hypot(*(a - c).T)
  cross = np.abs((b[:, 0] - a[:, 0]) * (c[:, 1] - a[:, 1]) - (b[:, 1] - a[:, 1]) * (c[:, 0] - a[:, 0]))
  with np.errstate(divide="ignore", invalid="ignore"):
    r = ab * bc * ca / (2.0 * cross)
  out[k:-k] = np.where(cross < 1e-9, np.inf, r)
  return out


SNAP_REACH = 8  # cells: a hand-drawn line's ends move this far, to open ground

# the rule on a line: its grade over any WINDOW units is at most RULE_PEAK hundredths, and its mean at most RULE_MEAN; it is RULE_LENGTH units
# long at least; it lies RULE_FRONT[0] to RULE_FRONT[1] units behind the front, as far as it can (it comes from the map's back edge, and ends
# short of the front); and it keeps RULE_EDGE units from the map's edge, but where it runs off it
RULE_PEAK = 4.0
RULE_MEAN = 2.0
RULE_LENGTH = 3000.0
RULE_FRONT = (1500.0, 7000.0)
RULE_EDGE = 1500.0
PASS_BY = 700.0


def breaks_rule(route: Route) -> list:
  """What a route breaks of the rule, as a list of sentences, empty if it holds."""
  out = []
  if route.worst > RULE_PEAK:
    out.append(f"worst grade {route.worst:.1f}% over {WINDOW:g} m, where {RULE_PEAK:g}% is the most")
  if route.mean > RULE_MEAN:
    out.append(f"mean grade {route.mean:.1f}%, where {RULE_MEAN:g}% is the most")
  if route.length < RULE_LENGTH:
    out.append(f"{route.length / 1000:.1f} km long, where {RULE_LENGTH / 1000:g} km is the least")
  if route.front_near < RULE_FRONT[0] * 0.95:
    out.append(f"comes within {route.front_near / 1000:.1f} km of the front")
  return out


def lay_line(ground: Ground, line: Line) -> Route:
  """One line laid: the flattest way from its first point to its last, within its corridor of the line its points draw, whose curves are
  nowhere sharper than MIN_RADIUS."""
  route = Route(line)
  free = ~ground.forbidden
  ends = [line.points[0], line.points[-1]]
  snapped = []
  for x, y in ends:
    r, c, off = ground.snap(x, y, SNAP_REACH)
    snapped.append((r, c))
    if off > 3 * ground.cell:
      route.said.append(f"the point {x:.0f} {y:.0f} is a wall, and the line starts {off:.0f} units from it")
  # the territory that its team stands on: that of its first point
  territory = ground.territories[snapped[0]] if ground.territories is not None else 0
  if territory == 0 and ground.territories is not None:
    raise RailnetError(f"{line.name}: its first point is in the front")
  allowed = free.copy()
  if line.band is not None:
    near, far = line.band
    allowed &= (ground.territories == territory) & (ground.front_distance >= near) & (ground.front_distance <= far)
  # it keeps RULE_EDGE units from the map's edge, but for where it runs off: an end within a stride of the edge has that much of the line
  # about it to come in square
  if line.edge > 0:
    half = ground.size / 2
    rows, cols = np.mgrid[0:ground.n, 0:ground.n]
    x = cols * ground.cell - half
    y = half - rows * ground.cell
    keep = np.minimum(half - np.abs(x), half - np.abs(y)) >= line.edge
    for ex, ey in ends:
      if min(half - abs(ex), half - abs(ey)) < RULE_EDGE / 4:
        keep |= np.hypot(x - ex, y - ey) <= line.edge
    allowed &= keep
  if line.corridor > 0:
    near_line = np.zeros_like(allowed)
    for a, b in zip(line.points, line.points[1:]):
      near_line |= corridor(ground, a, b, line.corridor)
    allowed &= near_line
  for (x, y), cell in zip(ends, snapped):
    if not allowed[cell]:
      d = ground.front_distance[cell]
      raise RailnetError(f"{line.name}: the end {x:.0f} {y:.0f} is {d:.0f} units from the front, and the band is {line.band[0]:.0f} to {line.band[1]:.0f}: "
                       f"move it out" if line.band is not None and not line.band[0] <= d <= line.band[1] else
                       f"{line.name}: the end {x:.0f} {y:.0f} lies on ground that is kept off, 200 units about it, or not on its team's side of the front")
  found, reached = leg(ground, allowed, snapped[0], snapped[1], None, line.radius or MIN_RADIUS)
  if found is None:
    x, y = ground.xy(*reached)
    raise RailnetError(f"{line.name}: no way from {ends[0][0]:.0f} {ends[0][1]:.0f} to {ends[1][0]:.0f} {ends[1][1]:.0f} within "
                     f"{line.corridor:g} units of its points, off water, the front, fields, villages, buildings, guns and steep ground: "
                     f"it gets as far as {x:.0f} {y:.0f}, {math.dist((x, y), ends[1]):.0f} units short")
  return finish(ground, route, found, line.radius or MIN_RADIUS)


def finish(ground: Ground, route: Route, path, radius: float = MIN_RADIUS) -> Route:
  """A route from the cells of its path: resampled, its corners rounded by a light smoothing, and measured."""
  pts = resample([ground.xy(r, c) for r, c in path])
  # the path is a polygon of strides, its turns no sharper than a heading; a light smoothing rounds them and keeps it where it went
  line_pts = smooth(pts, SMOOTH * radius / MIN_RADIUS)
  route.points = [tuple(p) for p in line_pts]
  analyse(ground, route, radii(line_pts), radius)
  return route


def pair_drawn(lines, drawn) -> list:
  """The line of the file that each drawn line is, as [(line, points)] in the order of the file, the points from the end nearer the
  line's first point: the nearest pairs first, none farther than DRAWN_REACH. A line of the file with no drawing, and a drawing that no
  line is at, are errors that say what to do."""
  drawn = [np.asarray(d, dtype=np.float64) for d in drawn]
  costs = []
  for i, line in enumerate(lines):
    x, y = line.points[0]
    for j, pts in enumerate(drawn):
      costs.append((min(math.dist((x, y), pts[0]), math.dist((x, y), pts[-1])), i, j))
  taken, used, out = {}, set(), {}
  for cost, i, j in sorted(costs):
    if cost > DRAWN_REACH:
      break
    if i in taken or j in used:
      continue
    taken[i] = j
    used.add(j)
  errors = []
  for i, line in enumerate(lines):
    if i not in taken:
      errors.append(f"{line.name}: nothing is drawn within {DRAWN_REACH:.0f} units of its first point, {line.points[0][0]:.0f} {line.points[0][1]:.0f}: "
                    f"draw it in the layer rails, or take it out of the file")
  for j, pts in enumerate(drawn):
    if j not in used:
      a, b = pts[0], pts[-1]
      errors.append(f"a line is drawn in the layer rails from {a[0]:.0f} {a[1]:.0f} to {b[0]:.0f} {b[1]:.0f} that no line of the file is at: add it to the file, "
                    f"with its name and team and its first point (where a junction cuts a drawn line into pieces, each piece is a line)")
  if errors:
    raise RailnetError("; ".join(errors))
  pairs = []
  for i, line in enumerate(lines):
    pts = drawn[taken[i]]
    x, y = line.points[0]
    if math.dist((x, y), pts[-1]) < math.dist((x, y), pts[0]):
      pts = pts[::-1]
    pairs.append((line, pts))
  return pairs


def apart(a, b, reach: float = DRAWN_APART):
  """How far each of two sets of polylines lies from the other: the most any point of `a` is from `b`, and of `b` from `a`, and where."""
  from scipy.spatial import cKDTree
  def points(lines):
    return np.vstack([resample(pts, 10.0) for pts in lines])
  pa, pb = points(a), points(b)
  da, ia = cKDTree(pb).query(pa)
  db, ib = cKDTree(pa).query(pb)
  ka, kb = int(np.argmax(da)), int(np.argmax(db))
  return float(da[ka]), tuple(pa[ka]), float(db[kb]), tuple(pb[kb])


def ease(drawn, radius: float = MIN_RADIUS):
  """A drawn polyline as points a STEP apart, smoothed no more than a curve needs to be no tighter than `radius`, and the smoothing's sigma."""
  pts = resample(drawn, STEP)
  sigma = SMOOTH * radius / MIN_RADIUS
  eased = smooth(pts, sigma)
  while float(radii(eased).min()) < radius * 0.95 and sigma < EASE_MOST:
    sigma += EASE_STEP
    eased = smooth(pts, sigma)
  return eased, sigma


def lay_drawn(ground: Ground, line: Line, drawn) -> Route:
  """One line laid along its drawing: the drawn points as they are, a STEP apart, smoothed no more than a curve needs to be no tighter
  than the line's radius, and measured."""
  route = Route(line, drawn=True)
  radius = line.radius or MIN_RADIUS
  eased, sigma = ease(drawn, radius)
  route.points = [tuple(p) for p in eased]
  analyse(ground, route, radii(eased), radius)
  away = apart([np.asarray(route.points)], [np.asarray(drawn)])
  route.said.append(f"laid along its drawing, the rails at most {max(away[0], away[2]):.0f} units from it (eased by {sigma:g})")
  return route


def corridor(ground: Ground, a, b, width: float):
  """The cells within `width` units of the straight from `a` to `b`."""
  n = ground.n
  rows, cols = np.mgrid[0:n, 0:n]
  x = cols * ground.cell - ground.size / 2
  y = ground.size / 2 - rows * ground.cell
  ax, ay = a
  dx, dy = b[0] - ax, b[1] - ay
  length2 = dx * dx + dy * dy
  t = np.clip(((x - ax) * dx + (y - ay) * dy) / max(length2, 1e-9), 0.0, 1.0)
  return np.hypot(x - (ax + t * dx), y - (ay + t * dy)) <= width


def height_at(z, ground: Ground, pts):
  """The heights of `z` at world points, bilinear."""
  from scipy.ndimage import map_coordinates
  pts = np.asarray(pts)
  rows = (ground.size / 2 - pts[:, 1]) / ground.cell
  cols = (pts[:, 0] + ground.size / 2) / ground.cell
  return map_coordinates(z, [rows, cols], order=1, mode="nearest")


def window_grades(z, step: float = STEP):
  """The grade over WINDOW units at each of the heights `z`, which lie `step` apart along a line, a fraction and signed: the window that is
  centred on a point is its, and an end's is that of the window it is in. A line no longer than the window has none, and its grades are 0."""
  w = max(1, int(round(WINDOW / step)))
  grades = np.zeros(len(z))
  if len(z) > w:
    ahead = (z[w:] - z[:-w]) / (w * step)
    half = w // 2
    grades[half:half + len(ahead)] = ahead
    grades[:half] = ahead[0]
    grades[half + len(ahead):] = ahead[-1]
  return grades


def analyse(ground: Ground, route: Route, radius, least: float = MIN_RADIUS):
  """Fills in a route's report: its length, its grade over every WINDOW units, its tightest curve, what it crosses, and what it
  breaks."""
  pts = np.asarray(route.points)
  seg = np.hypot(*np.diff(pts, axis=0).T)
  route.length = float(seg.sum())
  route.straight = float(math.dist(pts[0], pts[-1]))
  route.radius = float(radius.min())
  z = ground.height(pts)
  grades = window_grades(z)
  route.grades = [float(g * 100.0) for g in grades]
  magnitude = np.abs(grades)
  worst = int(np.argmax(magnitude))
  route.worst = float(magnitude[worst] * 100.0)
  route.worst_at = tuple(float(v) for v in pts[worst])
  route.mean = float(magnitude.mean() * 100.0)
  route.over_wanted = float(np.count_nonzero(magnitude > GRADE_WANTED) * STEP)
  route.over_max = float(np.count_nonzero(magnitude > GRADE_MAX) * STEP)
  route.climb = float(np.maximum(np.diff(z), 0.0).sum())

  rows = np.clip(np.round((ground.size / 2 - pts[:, 1]) / ground.cell).astype(int), 0, ground.n - 1)
  cols = np.clip(np.round((pts[:, 0] + ground.size / 2) / ground.cell).astype(int), 0, ground.n - 1)
  route.woods = float(np.count_nonzero(ground.wood[rows, cols]) * STEP)
  on_road = ground.road[rows, cols]
  # a crossing is a run of points on a road: its angle is the line's against the road's, which is the road's pixels' principal axis
  k = 0
  m = len(pts)
  run_total = 0.0
  while k < m:
    if not on_road[k]:
      k += 1
      continue
    j = k
    while j < m and on_road[j]:
      j += 1
    run = (j - k) * STEP
    mid = (k + j) // 2
    a = pts[max(0, k - 2)]
    b = pts[min(m - 1, j + 1)]
    heading = math.atan2(b[1] - a[1], b[0] - a[0])
    road_heading = float(ground.road_angle[ground.cell_of(*pts[mid])])
    d = abs(math.degrees(heading - road_heading)) % 180.0
    angle = min(d, 180.0 - d)
    route.crossings.append((float(pts[mid][0]), float(pts[mid][1]), float(angle), run))
    if run > 3.0 * ground.cell:
      run_total += run - 2.0 * ground.cell
    k = j
  route.along_road = run_total

  for x, y in pts[::5]:
    r, c = ground.cell_of(x, y)
    if ground.water[r, c]:
      route.problems.append(f"stands in the water at {x:.0f} {y:.0f}")
      break
  for x, y in pts[::5]:
    r, c = ground.cell_of(x, y)
    if ground.wall[r, c]:
      route.problems.append(f"stands in the front at {x:.0f} {y:.0f}")
      break
  bad = [(x, y) for x, y in pts[::5] if ground.forbidden[ground.cell_of(x, y)] and not ground.wall[ground.cell_of(x, y)]
         and not ground.water[ground.cell_of(x, y)]]
  # the ends are where a line starts and may be on forbidden ground by a cell; what is farther in is a fault
  bad = bad[2:-2]
  if route.drawn:
    # a drawn line is as drawn: a city is all villages, and a railway runs through one. It is told, and not stopped
    held = [p for p in bad if ground.village_zone[ground.cell_of(*p)]]
    bad = [p for p in bad if not ground.village_zone[ground.cell_of(*p)]]
    if held:
      route.warnings.append(f"stands where a village holds the ground, as it is drawn, for {len(held) * 5 * STEP:.0f} m of it, from {held[0][0]:.0f} {held[0][1]:.0f}")
  if bad:
    route.problems.append(f"stands on ground that it should keep off at {bad[0][0]:.0f} {bad[0][1]:.0f}")
  if route.radius < least * 0.95:
    route.problems.append(f"curves to a radius of {route.radius:.0f}")

  # where it lies: from the front, from the map's edge, and what it passes
  fd = np.array([ground.front_distance[ground.cell_of(x, y)] for x, y in pts])
  route.front_near, route.front_far = float(fd.min()), float(fd.max())
  route.in_band = float(np.count_nonzero((fd >= RULE_FRONT[0]) & (fd <= RULE_FRONT[1])) * STEP)
  inner = pts[int(RULE_EDGE / STEP):-int(RULE_EDGE / STEP)] if len(pts) > 2 * RULE_EDGE / STEP else pts
  half = ground.size / 2
  route.edge = float(min(half - np.abs(inner).max(axis=0)))
  route.passes = []
  line_distance = None
  if ground.places:
    from scipy.ndimage import distance_transform_edt
    mask = np.ones((ground.n, ground.n), dtype=bool)
    mask[np.clip(np.round((half - pts[:, 1]) / ground.cell).astype(int), 0, ground.n - 1),
         np.clip(np.round((pts[:, 0] + half) / ground.cell).astype(int), 0, ground.n - 1)] = False
    line_distance = distance_transform_edt(mask) * ground.cell
    for kind, x, y in ground.places:
      if line_distance[ground.cell_of(x, y)] <= PASS_BY:
        route.passes.append((kind, x, y))


# -- the pictures and the reports ---------------------------------------------------------------------------------------

def grade_colour(g: float):
  """The colour of a grade, in hundredths: green to the mean the rule allows, yellow to the most it does, red above."""
  g = abs(g)
  if g <= RULE_MEAN:
    return (40, 200, 60)
  if g <= RULE_PEAK:
    return (240, 200, 30)
  return (230, 40, 40)


def picture(ground: Ground, routes, chart: str, out: str, name: str, pixels: int = 2400, label_every: float = 2500.0):
  """The lines laid over the map's chart, each coloured by its grade, with the grade in hundredths written along it, and a head of
  what each is."""
  from PIL import Image, ImageDraw, ImageFont
  Image.MAX_IMAGE_PIXELS = None
  base = Image.open(chart).convert("RGB").resize((pixels, pixels), Image.LANCZOS)
  # the front, shaded over it, and the walls the lines keep from
  a = np.asarray(base, dtype=np.float32)
  front = np.asarray(Image.fromarray((ground.front * 255).astype(np.uint8)).resize((pixels, pixels), Image.BILINEAR),
                     dtype=np.float32) / 255.0
  a[..., 0] = a[..., 0] * (1 - .45 * front) + 190 * .45 * front
  a[..., 1] = a[..., 1] * (1 - .45 * front) + 40 * .45 * front
  a[..., 2] = a[..., 2] * (1 - .45 * front) + 190 * .45 * front
  image = Image.fromarray(a.astype(np.uint8))
  draw = ImageDraw.Draw(image)
  font = ImageFont.load_default(size=max(16, pixels // 110))
  small = ImageFont.load_default(size=max(13, pixels // 150))
  k = pixels / ground.size

  def at(x, y):
    return (x + ground.size / 2) * k, (ground.size / 2 - y) * k

  # a kilometre grid
  step = 2000.0
  for i in range(int(-ground.size / 2 // step) + 1, int(ground.size / 2 // step) + 1):
    p = i * step
    gx = at(p, 0)[0]
    gy = at(0, p)[1]
    draw.line([(gx, 0), (gx, pixels)], fill=(255, 255, 255), width=1)
    draw.line([(0, gy), (pixels, gy)], fill=(255, 255, 255), width=1)
    draw.text((gx + 3, 3), f"{p / 1000:g}", fill=(255, 255, 0), font=small)
    draw.text((3, gy + 3), f"{p / 1000:g}", fill=(255, 255, 0), font=small)
  head = [f"{name}   {ground.size / 1000:g} km square, 20 m cell; the front is shaded; lines coloured by grade over 200 m: green <= {RULE_MEAN:g}%, yellow <= {RULE_PEAK:g}%, red more"]
  for route in routes:
    pts = route.points
    width = max(4, pixels // 400)
    for (x0, y0), (x1, y1), g in zip(pts, pts[1:], route.grades):
      draw.line([at(x0, y0), at(x1, y1)], fill=grade_colour(g), width=width)
    # the labels: the grade over a window, every `label_every` units along the line, on a white tag
    travelled, next_at = 0.0, label_every / 2
    for i in range(1, len(pts)):
      travelled += math.dist(pts[i - 1], pts[i])
      if travelled >= next_at:
        next_at += label_every
        text = f"{route.grades[i]:+.1f}%"
        px, py = at(*pts[i])
        w = draw.textlength(text, font=small)
        draw.rectangle([px - 2, py - 18, px + w + 2, py - 2], fill=(255, 255, 255))
        draw.text((px, py - 18), text, fill=(0, 0, 0), font=small)
    for p in route.points[:1] + route.points[-1:]:
      px, py = at(*p)
      draw.ellipse([px - 8, py - 8, px + 8, py + 8], outline=(0, 0, 0), width=3, fill=(255, 255, 255))
    px, py = at(*pts[len(pts) // 2])
    tag = f"{route.line.name}"
    w = draw.textlength(tag, font=font)
    draw.rectangle([px - 3, py + 6, px + w + 3, py + 6 + font.size + 4], fill=(0, 0, 0))
    draw.text((px, py + 6), tag, fill=(255, 255, 255), font=font)
    broken = breaks_rule(route)
    head.append(f"{route.line.name} (team {route.line.team}): {route.length / 1000:.1f} km (straight {route.straight / 1000:.1f}), worst {route.worst:.1f}% over 200 m, "
                f"mean {route.mean:.1f}%, tightest curve {route.radius:.0f} m, {route.front_near / 1000:.1f} to {route.front_far / 1000:.1f} km from the front, "
                f"passes {sum(1 for p in route.passes if p[0] == 'village')} villages and {sum(1 for p in route.passes if p[0] == 'aerodrome')} aerodromes: "
                + ("holds the rule" if not broken else "BREAKS THE RULE: " + "; ".join(broken)))
  pad = len(head) * (font.size + 6) + 12
  sheet = Image.new("RGB", (pixels, pixels + pad), (255, 255, 255))
  sheet.paste(image, (0, pad))
  d2 = ImageDraw.Draw(sheet)
  for i, text in enumerate(head):
    d2.text((10, 6 + i * (font.size + 6)), text, fill=(0, 0, 0), font=font)
  sheet.save(out, quality=88)


def report(routes, name: str, out=sys.stderr):
  for route in routes:
    print(f"terrainfu railnet: {name} {route.line.name}: {route.length / 1000:.1f} km ({route.straight / 1000:.1f} straight), "
          f"worst grade {route.worst:.2f}% over {WINDOW:g} m at {route.worst_at[0]:.0f} {route.worst_at[1]:.0f}, mean {route.mean:.2f}%, "
          f"{route.over_wanted:.0f} m over {GRADE_WANTED * 100:g}%, {route.over_max:.0f} m over {GRADE_MAX * 100:g}%, climbs {route.climb:.0f} m in all; "
          f"tightest curve {route.radius:.0f} m; {route.woods:.0f} m through woods; {len(route.crossings)} road crossings, "
          f"{sum(1 for c in route.crossings if c[2] < OBLIQUE)} of them under {OBLIQUE:g} degrees, {route.along_road:.0f} m along a road",
          file=out)
    for text in route.said:
      print(f"terrainfu railnet: {name} {route.line.name}: {text}", file=out)
    print(f"terrainfu railnet: {name} {route.line.name}: {route.front_near / 1000:.1f} to {route.front_far / 1000:.1f} km from the front, "
          f"{route.in_band / 1000:.1f} km of it between {RULE_FRONT[0] / 1000:g} and {RULE_FRONT[1] / 1000:g}; {route.edge / 1000:.1f} km from the map's edge at the least; passes "
          + ", ".join(f"{k} {x:.0f} {y:.0f}" for k, x, y in route.passes), file=out)
    for text in breaks_rule(route):
      print(f"terrainfu railnet: WARNING: {name} {route.line.name} breaks the rule: {text}", file=out)
    for text in route.warnings:
      print(f"terrainfu railnet: WARNING: {name} {route.line.name} {text}", file=out)
    for text in route.problems:
      print(f"terrainfu railnet: ERROR: {name} {route.line.name} {text}", file=out)


# how far a chord of the line may lie from its arc, and the farthest and the nearest two corners stand apart: a 300 m curve is
# 29 m between corners, and a straight is 100
SAGITTA = 0.35
CORNER_GAP = 100.0
CORNER_NEAR = 15.0


def corners(ground: Ground, route: Route, first: int = 1) -> list:
  """A route as the chain of corners that the trains follow, named `<line><k>`, each with the next as its target, the last with none: no
  two more than CORNER_GAP apart, and on a curve as close as keeps the chord within SAGITTA of the arc."""
  from .roadnet import Corner
  pts = np.asarray(route.points)
  fine = resample(pts, 5.0)
  radius = radii(fine, RADIUS_SPAN, 5.0)
  at = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(fine, axis=0).T))))
  total = at[-1]
  picks = [0]
  while True:
    here = at[picks[-1]]
    k = picks[-1]
    window = radius[max(0, k - 6):k + 13]
    r = float(window.min()) if len(window) else math.inf
    gap = CORNER_GAP if not math.isfinite(r) else min(CORNER_GAP, max(CORNER_NEAR, math.sqrt(8.0 * r * SAGITTA)))
    if here + gap >= total:
      break
    # the farthest point that is no more than `gap` on, never none
    picks.append(max(picks[-1] + 1, int(np.searchsorted(at, here + gap, side="right")) - 1))
  # the end is the last corner; one that stands too close before it is dropped
  if len(picks) > 1 and total - at[picks[-1]] < CORNER_NEAR:
    picks.pop()
  picks.append(len(fine) - 1)
  zs = ground.height(fine[picks])
  out = []
  for i, (k, z) in enumerate(zip(picks, zs)):
    out.append(Corner(f"{route.line.name}{first + i}", float(fine[k][0]), float(fine[k][1]), float(z),
                      f"{route.line.name}{first + i + 1}" if i + 1 < len(picks) else "", [], "rail", "", 0.0))
  return out


def ent_text(ground: Ground, routes, name: str, args_text: str) -> str:
  """The map's `_rails.ent`: a head of comment lines, then every line's chain of `path_corner`. A name that two corners have is refused: the
  game reads a corner by its name, and a line `west` with a corner 21 and a line `west2` with a corner 1 have both `west21`."""
  from .roadnet import corner_text
  chains = [corners(ground, r) for r in routes]
  owner, clashes = {}, {}
  for route, chain in zip(routes, chains):
    for c in chain:
      if owner.setdefault(c.name, route.line.name) != route.line.name:
        clashes.setdefault(c.name, {owner[c.name]}).add(route.line.name)
  if clashes:
    raise RailnetError("two lines have a corner of one name: " + "; ".join(f"{n} of {' and '.join(sorted(lines))}" for n, lines in sorted(clashes.items()))
                       + ": name the lines so that none is another's name and digits")
  head = [f"// {name}'s railways, as chains of path_corner for the trains that run on them: one chain a line, in the order of the points file, from its",
          f"// first end to its last, which a train runs both ways and turns round at the end of. Made by `terrainfu railnet {args_text}`: do not edit it, but its",
          "// points file, and make it again. Corners stand no more than 100 units apart, and on a curve so that no chord lies",
          f"// more than {SAGITTA:g} unit from its arc. The game reads this whole, and not through the scenario overlay.",
          "//"]
  for route, chain in zip(routes, chains):
    head.append(f"//   {route.line.name:<12} team {route.line.team}  {route.length / 1000:5.1f} km  {len(chain):4d} corners  worst grade {route.worst:.1f}% over {WINDOW:g} m, "
                f"mean {route.mean:.1f}%, tightest curve {route.radius:.0f}, {len(route.crossings)} road crossings")
  head.append("")
  return "\n".join(head) + "\n" + "\n".join(corner_text(c) for chain in chains for c in chain)


def lines_json(routes, every: float = 100.0):
  """The routes as JSON-able data: each line's name and team, its points `every` units apart, and what it measured."""
  out = []
  for route in routes:
    pts = resample(route.points, every)
    out.append(dict(name=route.line.name, team=route.line.team, length=round(route.length, 1), worst_grade=round(route.worst, 3),
                    mean_grade=round(route.mean, 3), radius=round(route.radius, 1), points=[[round(x, 1), round(y, 1)] for x, y in pts]))
  return out


def lay(ground: Ground, lines, drawn=None):
  """Every line of a file laid, and what each that cannot be laid said, by name. With `drawn`, the lines that are drawn (polylines in
  units), each is laid along its drawing."""
  routes, errors = [], []
  if drawn is not None:
    try:
      pairs = pair_drawn(lines, drawn)
    except RailnetError as err:
      return routes, [str(err)]
    return [lay_drawn(ground, line, pts) for line, pts in pairs], errors
  for line in lines:
    try:
      routes.append(lay_line(ground, line))
    except RailnetError as err:
      errors.append(str(err))
  return routes, errors


def add_arguments(p):
  p.add_argument("name", help="the map's name, which its images are named for")
  p.add_argument("--points", metavar="JSON", help="the map's file of rails: scripts/aces/vehicles/<map>-rails.json")
  p.add_argument("--images", metavar="DIR", help="the folder of the map's baked images: <name>-terrain.png, "
                                                 "-heightmap.png and -front.png")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--z-range", type=float, nargs=2, metavar=("LOW", "HIGH"),
                 help="the heights that the heightmap's black and white stand for")
  p.add_argument("--drawn", metavar="PNG", help="the railway as it is drawn, the layer rails of the map's .xcf, <name>-rails.png: each line of the "
                                                "file is laid along its drawing, and a drawing that no line is at, or a line not drawn, is an error")
  p.add_argument("--check-only", metavar="ENT", help="lays nothing: reads this _rails.ent back against the --drawn mask, and fails where they lie "
                                                     f"more than {DRAWN_APART:g} units apart")
  p.add_argument("--aerodromes", metavar="ENT", help="the scenario part that holds the fields, scenarios/<map>/_aerodromes.ent")
  p.add_argument("--map", metavar="MAP", help="the generated .map, whose buildings the lines keep off")
  p.add_argument("--buildings", metavar="JSON", help="the buildings' manifest, buildings.json, which gives their footprints")
  p.add_argument("--keep-off", nargs="*", default=[], metavar="ENT", help="scenario parts whose entities the lines keep clear of: guns, nests")
  p.add_argument("--village-spur", type=float, default=300.0, help="as sceneryfu's: dead ends shorter than this make no village")
  p.add_argument("--chart", metavar="JPG", help="the map's chart, for the picture")
  p.add_argument("--picture", metavar="JPG", help="writes the lines over the chart, with their grades, to look at")
  p.add_argument("--json", metavar="JSON", help="writes the lines, their points and their grades, as JSON")
  p.add_argument("--ent", metavar="ENT", help="writes the lines as chains of path_corner, a map's scenarios/<map>/_rails.ent, which the trains follow and "
                                              "which the ground and the chart paint the rails from")
  p.add_argument("--cell", type=float, default=CELL, help=f"the work grid's cell, in units (default {CELL:g})")
  p.add_argument("--graded", action="store_true", help="the heightmap is graded (`terrainfu xcf --grade-rails`): the corners' heights and the grades "
                                                       "are read from it as it is, and not from the ground smoothed over the work grid, which would fill in "
                                                       "the rails' bed")


def check_only(args) -> int:
  """Reads a `_rails.ent` back against the drawn layer."""
  from . import rails as rails_module
  if not args.drawn:
    print("terrainfu railnet: --check-only needs --drawn", file=sys.stderr)
    return 1
  try:
    laid = rails_module.read(args.check_only, args.size, RailnetError)
    drawn = rails_module.read(args.drawn, args.size, RailnetError)
  except RailnetError as e:
    print(f"terrainfu railnet: {e}", file=sys.stderr)
    return 1
  a, at_a, b, at_b = apart(laid, drawn)
  print(f"terrainfu railnet: {args.name}: the rails lie at most {a:.0f} units from their drawing (at {at_a[0]:.0f} {at_a[1]:.0f}), "
        f"and the drawing at most {b:.0f} from the rails (at {at_b[0]:.0f} {at_b[1]:.0f})", file=sys.stderr)
  if max(a, b) > DRAWN_APART:
    print(f"terrainfu railnet: ERROR: {args.name}: {args.check_only} and the layer rails lie more than {DRAWN_APART:g} units apart: "
          f"make the railway again, `make rails-{args.name}`", file=sys.stderr)
    return 1
  return 0


def build_ground(args, exact=None) -> Ground:
  """The map's ground, with what a line keeps off (the fields, villages, buildings and kept-off points that `args` name) built, as `run` has it;
  `exact` is --graded unless it says otherwise."""
  ground = load(args.images, args.name, args.size, tuple(args.z_range), args.cell, args.graded if exact is None else exact)
  fields, footprints, points = [], [], []
  if args.aerodromes:
    with open(args.aerodromes, encoding="utf-8") as f:
      fields = read_fields(mapfile.parse_map(f.read()))
  from .detail import villages
  villages_found = villages(ground.terrain, args.size, args.village_spur)
  if args.map:
    if not args.buildings:
      raise RailnetError("--map needs --buildings, the manifest that gives the buildings' footprints")
    from .chart import read_buildings
    footprints = [(x, y, math.hypot(*size) / 2) for _, x, y, _, _, size in read_buildings(args.map, args.buildings)]
  for path in args.keep_off:
    with open(path, encoding="utf-8") as f:
      points += [tuple(float(v) for v in e.keys["origin"].split()[:2]) for e in mapfile.parse_map(f.read()) if "origin" in e.keys]
  ground.keep_off(fields, villages_found, footprints, points)
  return ground


def run(args) -> int:
  if args.check_only:
    return check_only(args)
  for needed in ("points", "images", "z_range"):
    if getattr(args, needed) is None:
      print(f"terrainfu railnet: --{needed.replace('_', '-')} is needed", file=sys.stderr)
      return 1
  try:
    lines, data = read_lines(args.points)
    ground = build_ground(args)
    drawn = None
    if args.drawn:
      from . import rails as rails_module
      drawn = rails_module.read(args.drawn, args.size, RailnetError)
    routes, errors = lay(ground, lines, drawn)
  except (TerrainMapError, OSError, mapfile.MapError) as e:
    print(f"terrainfu railnet: {e}", file=sys.stderr)
    return 1
  for text in errors:
    print(f"terrainfu railnet: ERROR: {args.name} {text}", file=sys.stderr)
  report(routes, args.name)
  if args.picture:
    if not args.chart:
      print("terrainfu railnet: --picture needs --chart", file=sys.stderr)
      return 1
    picture(ground, routes, args.chart, args.picture, args.name)
  if errors:
    # a line that could not be laid is rails with a gap: the files the map is built from are left as they were, not written without it
    if args.ent or args.json:
      print(f"terrainfu railnet: {len(errors)} of {len(lines)} lines could not be laid, so {' and '.join(p for p in (args.ent, args.json) if p)} "
            "is not written", file=sys.stderr)
    return 1
  try:
    if args.ent:
      mapfile.write_atomic(args.ent, ent_text(ground, routes, args.name, " ".join(sys.argv[2:])))
    if args.json:
      mapfile.write_atomic(args.json, json.dumps(dict(map=args.name, size=args.size, lines=lines_json(routes)), indent=1))
  except (RailnetError, OSError) as e:
    print(f"terrainfu railnet: {e}", file=sys.stderr)
    return 1
  return 1 if any(r.problems for r in routes) else 0
