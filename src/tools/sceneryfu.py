#!/usr/bin/env python3
"""Stand a map's buildings along its roads, each in a hull of clip: a .map in, a .map out.

It reads a map, adds to it and writes it, so that passes chain through pipes:

  terrainfu brushes heights.png ... | sceneryfu.py --buildings MANIFEST --terrain PNG | standinfu.py ...

The ground is found from the map itself. A vertical ray at (x, y) meets the world's brushes, those of
worldspawn and of func_groups, and the highest top it meets is the ground there. A brush whose faces are
all tool textures (common/, such as sky, caulk and clip) is not ground. So buildings stand on any map's
brushes, not only on terrainfu's, and the extent is that of the ground brushes.

Buildings stand along a terrain map's roads, whose channels are R for roads, G for woods and B for rivers. A map holds
no aerodrome of its own: each scenario lays its fields out where it likes, and stands their hangars (func_hangar) and
windsocks. The manifest's "aerodrome" kind is drawn nowhere here.
"""

import argparse
import math
import random
import sys
from dataclasses import dataclass, field
from itertools import combinations

from mapfile import HULL, Entity, MapError, aerodromes, brush_planes, brush_vertices, fmt, prism_brush, read_map, \
  write_map
from toolcommon import MAX_QPATH

# the size of the grid cells by which brushes and models are found near a point
GRID = 256.0


# how far a building's origin may lie below the ground at its middle: quemap looks for an entity a unit above
# its origin, and finds one buried deeper outside the map
BURIED = 0.9


class SceneryError(ValueError):
  pass


# a brush's planes and the box of its corners, by its face lines: sceneryfu, standinfu and bridgefu each read the ground of the same map in one run
GROUND_SHAPES = {}


def ground_shape(lines):
  """A brush's planes and the box (x0, y0, x1, y1) of its corners, or False if it shows no ground: no plane, only tool textures, or no corner."""
  planes = brush_planes(lines)
  if not planes or all(p.texture.startswith("common/") for p in planes):
    return False
  corners = brush_vertices(planes)
  if not corners:
    return False
  return planes, (min(c[0] for c in corners), min(c[1] for c in corners), max(c[0] for c in corners), max(c[1] for c in corners))


class Ground:
  """The ground of a map: the highest top of its world brushes, under any point."""

  def __init__(self, entities):
    self.cells = {}
    self.bounds = None
    shapes = GROUND_SHAPES
    for entity in entities:
      if entity.classname not in ("worldspawn", "func_group"):
        continue
      for lines in entity.brushes:
        shape = shapes.get(key := tuple(lines))
        if shape is None:
          shape = shapes[key] = ground_shape(lines)
        if shape is False:
          continue
        planes, (x0, y0, x1, y1) = shape
        if self.bounds is None:
          self.bounds = [x0, y0, x1, y1]
        else:
          self.bounds = [min(self.bounds[0], x0), min(self.bounds[1], y0),
                         max(self.bounds[2], x1), max(self.bounds[3], y1)]
        for i in range(math.floor(x0 / GRID), math.floor(x1 / GRID) + 1):
          for j in range(math.floor(y0 / GRID), math.floor(y1 / GRID) + 1):
            self.cells.setdefault((i, j), []).append(planes)
    if self.bounds is None:
      raise SceneryError("the map has no ground: no world brush shows anything but tool textures")

  def at(self, x: float, y: float):
    """The height of the ground at (x, y), and the normal of the face there; None if there is none."""
    best = None
    for planes in self.cells.get((math.floor(x / GRID), math.floor(y / GRID)), ()):
      top, low, normal = math.inf, -math.inf, None
      for p in planes:
        nx, ny, nz = p.normal
        s = p.dist - nx * x - ny * y
        if nz > 1e-9:
          if s / nz < top:
            top, normal = s / nz, p.normal
        elif nz < -1e-9:
          low = max(low, s / nz)
        elif s < -1e-6:
          break
      else:
        if normal and low <= top + 1e-6 and (best is None or top > best[0]):
          best = (top, normal)
    return best

  def lowest(self, outline):
    """The lowest ground under a convex outline, its corners counterclockwise; None if there is none.

    A brush's top is lowest at a corner of where the brush and the outline overlap: a corner of either, or
    where an upright side of the brush crosses an edge of the outline. So this is exact for brushes of
    upright sides that do not overlap, as terrainfu's are.
    """
    edges = list(zip(outline, outline[1:] + outline[:1]))

    def inside(x, y):
      return all((bx - ax) * (y - ay) - (by - ay) * (x - ax) >= -1e-9 for (ax, ay), (bx, by) in edges)

    points, seen = list(outline), set()
    xs, ys = [x for x, _ in outline], [y for _, y in outline]
    for i in range(math.floor(min(xs) / GRID), math.floor(max(xs) / GRID) + 1):
      for j in range(math.floor(min(ys) / GRID), math.floor(max(ys) / GRID) + 1):
        for planes in self.cells.get((i, j), ()):
          if id(planes) in seen:
            continue
          seen.add(id(planes))
          sides = [p for p in planes if abs(p.normal[2]) <= 1e-9]
          for p in sides:
            nx, ny, _ = p.normal
            for (ax, ay), (bx, by) in edges:
              sa, sb = nx * ax + ny * ay - p.dist, nx * bx + ny * by - p.dist
              if (sa < 0) != (sb < 0):
                t = sa / (sa - sb)
                points.append((ax + t * (bx - ax), ay + t * (by - ay)))
          for p, q in combinations(sides, 2):
            det = p.normal[0] * q.normal[1] - p.normal[1] * q.normal[0]
            if abs(det) > 1e-9:
              x = (p.dist * q.normal[1] - q.dist * p.normal[1]) / det
              y = (p.normal[0] * q.dist - q.normal[0] * p.dist) / det
              if inside(x, y):
                points.append((x, y))
    heights = [hit[0] for hit in (self.at(x, y) for x, y in points) if hit]
    return min(heights) if heights else None


# how often each kind of building is drawn, in a village and in the countryside. A kind that the manifest
# holds but this does not name is never drawn, unless --weight names it
CATEGORY_WEIGHTS = {
  "house": (10.0, 2.0),
  "barn": (2.0, 4.0),
  "farm": (1.0, 4.0),
  "shed": (1.0, 2.0),
  "ruin": (1.0, 1.0),
}

# the kinds of building that stand at most once in a village, as near its center as they fit
LANDMARKS = ("church", "chapel", "mill", "windmill", "watermill", "chateau", "tower", "hall")


@dataclass
class Building:
  """A building model from the manifest. Its front faces +X: its depth runs along X, its width along Y.

  Its hull is the box that aircraft strike, (x0, y0, x1, y1, top) about its origin: by default its footprint,
  up to its height. Its walls reach `foundation` below the ground.
  """
  name: str
  model: str
  category: str
  depth: float
  width: float
  height: float
  hull: tuple = None
  foundation: float = 0.0


def load_manifest(path: str) -> list:
  """Reads a buildings manifest: a JSON list of entries, or an object holding one as "buildings", and the
  depth of the models' "foundation" below the ground. Each entry gives a model, a category, a footprint,
  [x, y] or {"x": x, "y": y}, and a height, in units, and may give a "hull" of {"x": [x0, x1], "y": [y0, y1],
  "height": top} where the footprint takes in more than aircraft should strike, such as a windmill's sails."""
  import json
  try:
    with open(path) as f:
      data = json.load(f)
  except (OSError, ValueError) as e:
    raise SceneryError(f"cannot read the buildings manifest {path}: {e}") from e
  entries = data.get("buildings") if isinstance(data, dict) else data
  if not isinstance(entries, list) or not entries:
    raise SceneryError(f"{path} lists no buildings")
  try:
    foundation = float(data.get("foundation", 0.0)) if isinstance(data, dict) else 0.0
  except (TypeError, ValueError) as err:
    raise SceneryError(f"{path}: the foundation is not a depth ({err})") from err
  out = []
  for k, e in enumerate(entries):
    try:
      footprint = e["footprint"]
      x, y = (footprint["x"], footprint["y"]) if isinstance(footprint, dict) else footprint
      out.append(Building(str(e.get("name", e["model"])), str(e["model"]), str(e["category"]).lower(),
                          float(x), float(y), float(e.get("height", 0.0)), foundation=foundation))
    except (KeyError, TypeError, ValueError) as err:
      raise SceneryError(f"{path}: entry {k} lacks a model, a category or a footprint of x and y ({err})") from err
    building = out[-1]
    if building.depth <= 0 or building.width <= 0:
      raise SceneryError(f"{path}: {building.name} has no footprint")
    # the engine's game paths hold 63 characters, and a longer one is cut short and not found
    if len(building.model) > MAX_QPATH - 1:
      raise SceneryError(f"{path}: {building.name}'s model path is {len(building.model)} characters, past the "
                         f"engine's {MAX_QPATH - 1}: {building.model}")
    if building.height <= 0:
      raise SceneryError(f"{path}: {building.name} has no height, which its hull needs")
    if "hull" in e:
      try:
        (x0, x1), (y0, y1) = e["hull"]["x"], e["hull"]["y"]
        building.hull = (float(x0), float(y0), float(x1), float(y1), float(e["hull"]["height"]))
      except (KeyError, TypeError, ValueError) as err:
        raise SceneryError(f"{path}: {building.name}'s hull lacks x and y ranges or a height ({err})") from err
      if building.hull[0] >= building.hull[2] or building.hull[1] >= building.hull[3] or building.hull[4] <= 0:
        raise SceneryError(f"{path}: {building.name}'s hull is empty")
  return out


@dataclass
class Lot:
  """Where a building stands: the center of its footprint, the yaw of its front, in radians, and its half
  extents along its front and its side."""
  x: float
  y: float
  yaw: float
  hx: float
  hy: float

  def axes(self):
    c, s = math.cos(self.yaw), math.sin(self.yaw)
    return (c, s), (-s, c)

  def points(self):
    """Its corners, the middles of its sides, and its center."""
    (ux, uy), (vx, vy) = self.axes()
    return [(self.x + a * self.hx * ux + b * self.hy * vx, self.y + a * self.hx * uy + b * self.hy * vy)
            for a in (-1, 0, 1) for b in (-1, 0, 1)]

  def reach(self, nx, ny):
    (ux, uy), (vx, vy) = self.axes()
    return self.hx * abs(ux * nx + uy * ny) + self.hy * abs(vx * nx + vy * ny)

  def overlaps(self, other, gap: float = 0.0) -> bool:
    """Whether the two footprints come within `gap` of each other, by their separating axes."""
    for nx, ny in self.axes() + other.axes():
      if abs((self.x - other.x) * nx + (self.y - other.y) * ny) >= self.reach(nx, ny) + other.reach(nx, ny) + gap:
        return False
    return True

  def contains(self, x, y, margin: float = 0.0) -> bool:
    (ux, uy), (vx, vy) = self.axes()
    dx, dy = x - self.x, y - self.y
    return abs(dx * ux + dy * uy) <= self.hx + margin and abs(dx * vx + dy * vy) <= self.hy + margin


def stand(ground: Ground, lot: Lot, building: Building, steepest: float):
  """The height at which a building stands on its lot, or None if it may not stand there.

  It stands on the ground at its middle, but no higher than its foundation reaches above the lowest ground
  under it, so that its walls meet the ground all round; where the ground falls away too far for both, from
  its middle to its lowest, it would bury its origin. `steepest` is the tangent of the steepest slope, taken
  across the lot's longer half extent.
  """
  heights = []
  for px, py in lot.points()[::2]:
    hit = ground.at(px, py)
    if hit is None:
      return None
    heights.append(hit[0])
  if max(heights) - min(heights) > steepest * 2 * max(lot.hx, lot.hy):
    return None
  (ux, uy), (vx, vy) = lot.axes()
  outline = [(lot.x + a * lot.hx * ux + c * lot.hy * vx, lot.y + a * lot.hx * uy + c * lot.hy * vy)
             for a, c in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
  lowest = ground.lowest(outline)
  z = min(heights[2], (min(heights) if lowest is None else lowest) + building.foundation)
  if heights[2] - z > BURIED:
    return None
  return z


# how close a building may stand to an aerodrome's field. A bomber rolls up to 290 m in still air, up to 45 degrees off the
# field's length as it turns into the wind, and is 20 m up some 150 m after it lifts off, so its run may leave the field
FIELD_MARGIN = 100.0
# a railway's bed is 5 units wide: nothing stands on it, nor within this many units of its edge
RAIL_MARGIN = 4.0


def aerodrome_fields(paths) -> list:
  """The aerodromes' fields in the scenarios at `paths`, each its low and high corners, x0, y0, x1, y1: a
  `func_aerodrome_team1` or `2` with `mins` and `maxs` about its `origin`. One without is a place aloft, not a field."""
  fields = []
  for path in paths:
    found = [e for e in aerodromes(path) if {"origin", "mins", "maxs"} <= e.keys.keys()]
    if not found:
      raise SceneryError(f"no aerodrome's field in {path}: none has an origin, mins and maxs")
    for entity in found:
      origin, mins, maxs = ([float(v) for v in entity.keys[k].split()] for k in ("origin", "mins", "maxs"))
      fields.append((origin[0] + mins[0], origin[1] + mins[1], origin[0] + maxs[0], origin[1] + maxs[1]))
  return fields

def graded_footprint(path):
  """The earthworks of a graded railway, `NAME-grade.png` that `terrainfu xcf --grade-rails` writes, as a boolean mask: True where the heightmap was moved."""
  from PIL import Image
  try:
    with Image.open(path) as image:
      import numpy as np
      return np.asarray(image.convert("L")) > 127
  except OSError as e:
    raise SceneryError(f"{path}: {e}") from e


def mask_touches(mask, bounds, x0, y0, x1, y1) -> bool:
  """True if any pixel of `mask`, which covers `bounds` (its corner pixels' centres on the bounds' corners, as a heightmap's do), lies within the box."""
  bx0, by0, bx1, by1 = bounds
  rows, cols = mask.shape
  c0 = max(0, math.floor((x0 - bx0) / (bx1 - bx0) * (cols - 1)))
  c1 = min(cols - 1, math.ceil((x1 - bx0) / (bx1 - bx0) * (cols - 1)))
  r0 = max(0, math.floor((by1 - y1) / (by1 - by0) * (rows - 1)))
  r1 = min(rows - 1, math.ceil((by1 - y0) / (by1 - by0) * (rows - 1)))
  return c0 <= c1 and r0 <= r1 and bool(mask[r0:r1 + 1, c0:c1 + 1].any())


def railway_lines(paths) -> list:
  """The lines of the railways in the scenarios at `paths`: each a list of the corners, (x, y), of a chain of path_corner, the
  straights between which are the rails. `terrainfu railnet` writes them, as a map's `_rails.ent`."""
  from terrainfu.rails import read
  lines = []
  for path in paths:
    if not str(path).endswith(".ent"):  # rails.read takes a mask over an extent, which no size is given here to read
      raise SceneryError(f"{path}: --rails takes a map's `_rails.ent`, the corners of its railways")
    try:
      lines += [[(float(x), float(y)) for x, y in pts] for pts in read(path, 0.0, SceneryError)]
    except OSError as e:
      raise SceneryError(f"{path}: {e}") from e
  return lines


def near_line(outline, line, reach: float) -> bool:
  """True if a convex outline, as `footprint` gives it, lies within `reach` of any straight of the polyline `line`."""
  xs, ys = zip(*outline)
  x0, x1, y0, y1 = min(xs) - reach, max(xs) + reach, min(ys) - reach, max(ys) + reach
  edges = list(zip(outline, outline[1:] + outline[:1]))

  def point_to_segment(px, py, ax, ay, bx, by):
    dx, dy = bx - ax, by - ay
    t = 0.0 if dx == dy == 0 else max(0.0, min(1.0, ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)))
    return math.hypot(px - ax - t * dx, py - ay - t * dy)

  def inside(px, py):
    return all((bx - ax) * (py - ay) - (by - ay) * (px - ax) >= 0 for (ax, ay), (bx, by) in edges)

  def crosses(a, b, c, d):
    def side(p, q, r):
      return (q[0] - p[0]) * (r[1] - p[1]) - (q[1] - p[1]) * (r[0] - p[0])
    return side(a, b, c) * side(a, b, d) < 0 and side(c, d, a) * side(c, d, b) < 0

  for a, b in zip(line, line[1:]):
    if max(a[0], b[0]) < x0 or min(a[0], b[0]) > x1 or max(a[1], b[1]) < y0 or min(a[1], b[1]) > y1:
      continue
    if inside(*a) or inside(*b) or any(crosses(a, b, c, d) for c, d in edges):
      return True
    if any(point_to_segment(*c, *a, *b) <= reach for c, _ in edges) \
        or any(point_to_segment(*p, *c, *d) <= reach for p in (a, b) for c, d in edges):
      return True
  return False


_MASK64 = (1 << 64) - 1


def _mix64(x: int) -> int:
  """One round of splitmix64: a well-spread 64 bits from any 64."""
  x = (x + 0x9E3779B97F4A7C15) & _MASK64
  x = ((x ^ (x >> 30)) * 0xBF58476D1CE4E5B9) & _MASK64
  x = ((x ^ (x >> 27)) * 0x94D049BB133111EB) & _MASK64
  return x ^ (x >> 31)


def site_uniform(seed: int, kind: int, *place) -> float:
  """A number from 0 up to 1 that is the map's `seed`'s, for one decision of one `kind` at one place: `place` is its whole numbers, a site's x and y rounded to a unit, and
  the sweep it is drawn in. Nothing runs between one call and the next, so that a decision is the same whatever else is drawn: a house fewer at a river moves no house beyond
  its own reach, as it would if each took the next number of one sequence."""
  h = _mix64((seed & _MASK64) ^ (kind * 0x2545F4914F6CDD1D & _MASK64))
  for n in place:
    h = _mix64(h ^ (int(n) & _MASK64))
  return (h >> 11) / float(1 << 53)


# the decisions sceneryfu makes at a place, one kind to each
# the share of a city's cells that are tried, over the share that stand a house: most of the cells that are tried are refused (a road, a wood, a neighbour)
ATTEMPTS = 1.6
ORDER, ACCEPT, DRAW, YARD, YARD_DRAW, COUNTRY, COUNTRY_DRAW, LANDMARK, CELL, JITTER_X, JITTER_Y, ATTEMPT, INFILL_DRAW, STEAD_SIZE, STEAD_TURN, STEAD_HOUSE, STEAD_OUT = range(1, 18)


@dataclass
class Buildings:
  """A pass of buildings along the roads: what to draw from, and how close to the roads and each other."""
  manifest: list
  setback: float = 4.0
  gap: float = 2.0
  village_radius: float = 220.0
  village_density: float = 0.85
  yard_density: float = 0.5
  farm_density: float = 1.5
  city_density: float = 0.3
  # the villages' centers, given; empty, they are the terrain map's squares and the meetings of its roads
  villages: list = field(default_factory=list)
  weights: dict = field(default_factory=lambda: dict(CATEGORY_WEIGHTS))
  max_slope: float = 90.0
  keep_out: list = field(default_factory=list)
  # the aerodromes' fields, as `aerodrome_fields` gives them, and how far about each nothing stands
  fields: list = field(default_factory=list)
  field_margin: float = FIELD_MARGIN
  # the railways' lines, as `railway_lines` gives them, and how far from each's middle nothing stands, beside its bed, and beyond the earthworks' pixels
  rails: list = field(default_factory=list)
  rail_margin: float = RAIL_MARGIN
  # where a graded railway's earthworks are (`terrainfu xcf --grade-rails` writes it): a mask over the ground's bounds, True where the heightmap was
  # moved. A cutting's slope would bury a house, and a bank's carry it up
  graded: object = None
  # a road's round yards, no village's, each get a farmstead: how wide a blob of road is one, in cells of the terrain map (0: none is looked for), and what a farmstead is
  yard_least: float = 2.2
  stead_outbuildings: tuple = (2, 4)
  margin: float = 0.0
  seed: int = 0


def build(entities, ground: Ground, terrain, b: Buildings) -> tuple:
  """Stands buildings along the roads, facing them, clear of the roads, the rivers, the woods and each other.

  In a village, houses line every road and square edge but a few, and behind `yard_density` of them stands a
  barn or a shed; one landmark, such as a church, stands as near the village's center as it fits. Between villages, farms and barns stand thinly, `farm_density` to a
  kilometre of each side of the road. Trees and other models standing where a building goes are cleared.
  Returns the buildings' entities, the villages, and how many models were cleared.
  """
  seed = b.seed

  def u(kind, *place):
    return site_uniform(seed, kind, *place)
  gx0, gy0, gx1, gy1 = ground.bounds
  steepest = math.tan(math.radians(min(b.max_slope, 89.9)))
  by_model = {building.model: building for building in b.manifest}

  def pool(column):
    entries = [(building, b.weights.get(building.category, (0.0, 0.0))[column]) for building in b.manifest]
    return [e for e in entries if e[1] > 0]

  village_pool, country_pool = pool(0), pool(1)
  landmarks = [building for building in b.manifest if building.category in LANDMARKS]
  if not village_pool and not country_pool and not landmarks:
    raise SceneryError("no building in the manifest is of a weighted kind; name one with --weight")

  lots, near = [], {}
  # two footprints, however they turn, overlap only if their centers are within both their circumradii and the
  # gap, so a cell that wide puts every candidate in the cell of a lot, or in one beside it. A tree to clear
  # lies within one circumradius and the gap of the center
  cell = max(1.0, 2 * max((math.hypot(building.depth, building.width) / 2 for building in b.manifest), default=0.0) + b.gap)

  def neighbours(lot):
    i, j = math.floor(lot.x / cell), math.floor(lot.y / cell)
    for di in (-1, 0, 1):
      for dj in (-1, 0, 1):
        yield from near.get((i + di, j + dj), ())

  def keep(lot):
    lots.append(lot)
    near.setdefault((math.floor(lot.x / cell), math.floor(lot.y / cell)), []).append(lot)

  # the buildings already in the map stand in the way
  for entity in entities:
    building = by_model.get(entity.keys.get("model"))
    if entity.classname == "misc_model" and building:
      x, y = (float(v) for v in entity.keys["origin"].split()[:2])
      yaw = math.radians(float(entity.keys.get("angles", "0 0 0").split()[1]))
      keep(Lot(x, y, yaw, building.depth / 2, building.width / 2))
  existing = len(lots)

  def fit(building, edge):
    """The building fronting the road at this edge, or None if it may not stand there."""
    ex, ey, nx, ny = edge
    lot = Lot(ex + nx * (b.setback + building.depth / 2), ey + ny * (b.setback + building.depth / 2),
              math.atan2(-ny, -nx), building.depth / 2, building.width / 2)
    if lot.x - lot.hx < gx0 + b.margin or lot.x + lot.hx > gx1 - b.margin or \
       lot.y - lot.hy < gy0 + b.margin or lot.y + lot.hy > gy1 - b.margin:
      return None
    if any(math.hypot(lot.x - kx, lot.y - ky) <= kr + max(lot.hx, lot.hy) for kx, ky, kr in b.keep_out):
      return None
    for px, py in lot.points():
      r, g, w = terrain.sample(px, py)
      if r > 0.35 or w > 0.35 or g > 0.5:
        return None
    if any(lot.overlaps(other, b.gap) for other in neighbours(lot)):
      return None
    z = stand(ground, lot, building, steepest)
    if z is None:
      return None
    return lot, z

  placed = []

  def place(building, edge):
    found = fit(building, edge)
    if found is None:
      return None
    lot, z = found
    keep(lot)
    placed.append(Entity({"classname": "misc_model", "model": building.model,
                          "origin": f"{fmt(round(lot.x, 1))} {fmt(round(lot.y, 1))} {fmt(round(z, 2))}",
                          "angles": f"0 {fmt(round(math.degrees(lot.yaw) % 360, 1))} 0"}))
    return lot

  def draw(choices, kind, *place):
    """The choice at this place, by the weights: the first whose running share of them is over the number that the place draws."""
    total = sum(w for _, w in choices)
    point = u(kind, *place) * total
    for c, w in choices:
      point -= w
      if point < 0:
        return c
    return choices[-1][0]

  def undo(count, stood):
    """Takes back the buildings that `place` stood after `lots` held `count` and `placed` held `stood`."""
    for lot in lots[count:]:
      near[(math.floor(lot.x / cell), math.floor(lot.y / cell))].remove(lot)
    del lots[count:]
    del placed[stood:]

  def pool_all(column, barns=False):
    entries = [(building, b.weights.get(building.category, (0.0, 0.0))[column]) for building in b.manifest]
    # a farmstead's own buildings stand whatever their weights, so that it has them; a kind that is weighted at nothing is left out
    return [(c, w if w > 0 else 1.0) for c, w in entries if (w > 0 or c.category in ("farm", "barn", "shed")) and b.weights.get(c.category, (1.0, 1.0)) != (0.0, 0.0)]

  villages = [tuple(v) for v in b.villages] or terrain.villages(b.village_radius)

  def village_of(x, y):
    best = None
    for k, (vx, vy) in enumerate(villages):
      d = math.hypot(x - vx, y - vy)
      if d <= b.village_radius and (best is None or d < best[1]):
        best = (k, d)
    return best

  in_village, in_country = [], []
  for edge in terrain.edges:
    (in_village if village_of(edge[0], edge[1]) or terrain.in_city(edge[0], edge[1]) else in_country).append(edge)

  # one landmark to a village, as near its center as it fits
  landmarks_placed = 0
  if landmarks:
    for vx, vy in villages:
      building = landmarks[int(u(LANDMARK, round(vx), round(vy)) * len(landmarks))]
      for edge in sorted(in_village, key=lambda e: math.hypot(e[0] - vx, e[1] - vy)):
        if math.hypot(edge[0] - vx, edge[1] - vy) > b.village_radius / 2:
          break
        if place(building, edge):
          landmarks_placed += 1
          break

  # the village's houses, in two sweeps along its frontage, so that the second fills what the first left;
  # behind some of them, yard_density of them, stands a barn or a shed, across a yard
  yard_pool = [(building, w) for building, w in village_pool if building.category in ("barn", "shed")]
  village_placed = 0
  if village_pool:
    for sweep in range(2):
      sweep_order = sorted(in_village, key=lambda e: u(ORDER, sweep, round(e[0]), round(e[1])))
      for edge in sweep_order:
        at = (round(edge[0]), round(edge[1]))
        if u(ACCEPT, sweep, *at) >= b.village_density:
          continue
        lot = place(draw(village_pool, DRAW, sweep, *at), edge)
        if lot is None:
          continue
        village_placed += 1
        if yard_pool and u(YARD, sweep, round(lot.x), round(lot.y)) < b.yard_density:
          (ux, uy), _ = lot.axes()
          back = (lot.x - ux * (lot.hx + b.gap * 2 - b.setback), lot.y - uy * (lot.hx + b.gap * 2 - b.setback), -ux, -uy)
          if place(draw(yard_pool, YARD_DRAW, sweep, round(lot.x), round(lot.y)), back):
            village_placed += 1

  # the city's blocks: the ground between its roads, where no road's frontage reaches. Random points of the
  # city that are free of road, river and wood, each given a house that faces the nearest road, until
  # `city_density` of that ground is built on, or the points run out
  city_placed = 0
  fill_pool = [(building, w) for building, w in village_pool if building.category != "barn"]
  if terrain.city is not None and fill_pool and b.city_density > 0:
    city_placed = infill(terrain, b, fill_pool, u, place, draw)

  # every yard, a blob of road at a lane's end that is no village's square, has a farmstead: a farmhouse and two to four barns and sheds round it, facing it. The buildings
  # are tried round the yard from a turn that the yard's place draws; where they will not all stand, none does, and the yard is bare, to be taken out of the painting
  steads = bare = 0
  bare_yards = []
  yards = terrain.yards(b.yard_least) if b.yard_least > 0 and hasattr(terrain, "yards") else []
  house_pool = [(c, w) for c, w in pool_all(0) if c.category == "farm" and c.name != "dovecote"] or [(c, w) for c, w in village_pool if c.category == "house"]
  out_pool = [(c, w) for c, w in pool_all(0, True) if c.category in ("barn", "shed") or c.name == "dovecote"]
  for yx, yy, radius in yards if house_pool and out_pool else []:
    if village_of(yx, yy) or terrain.in_city(yx, yy):
      continue
    if any(x0 - radius < yx < x1 + radius and y0 - radius < yy < y1 + radius for x0, y0, x1, y1 in b.fields):
      continue
    at = (round(yx), round(yy))
    ring = []
    for ex, ey, nx, ny in terrain.edges:
      dx, dy = ex - yx, ey - yy
      d = math.hypot(dx, dy)
      if 0.75 * radius <= d <= 1.25 * radius and (nx * dx + ny * dy) / d >= 0.8:
        ring.append((math.atan2(dy, dx), (ex, ey, nx, ny)))
    if len(ring) < 4:
      continue
    low, high = b.stead_outbuildings
    wanted = low + int(u(STEAD_SIZE, *at) * (high - low + 1))
    turn = u(STEAD_TURN, *at) * math.tau
    mark = (len(lots), len(placed))
    stood = 0
    outs = list(out_pool)
    for k in range(wanted + 1):
      aim = turn + math.tau * k / (wanted + 1)
      building = draw(house_pool, STEAD_HOUSE, *at) if k == 0 else draw(outs, STEAD_OUT, k, *at)
      for angle, edge in sorted(ring, key=lambda r: abs((r[0] - aim + math.pi) % math.tau - math.pi))[:8]:
        if place(building, edge):
          stood += 1
          if building.name == "dovecote":
            outs = [o for o in outs if o[0].name != "dovecote"] or outs  # a farmstead has the one
          break
    if stood == wanted + 1:
      steads += 1
    else:
      undo(*mark)
      bare += 1
      bare_yards.append(at)

  chance = b.farm_density * terrain.unit / 1000.0
  country_placed = 0
  if country_pool:
    for edge in sorted(in_country, key=lambda e: u(ORDER, 7, round(e[0]), round(e[1]))):
      at = (round(edge[0]), round(edge[1]))
      if u(COUNTRY, *at) < chance and place(draw(country_pool, COUNTRY_DRAW, *at), edge):
        country_placed += 1

  # none stands on an aerodrome's field, or close about it. They are taken out once all are drawn, not refused as
  # each is, so that a field that is moved, or a map that is given its fields, keeps every other building where it was
  def on_field(entity):
    x, y = (float(v) for v in entity.keys["origin"].split()[:2])
    building = by_model[entity.keys["model"]]
    yaw = math.radians(float(entity.keys["angles"].split()[1]))
    c, s = abs(math.cos(yaw)), abs(math.sin(yaw))
    hx = (c * building.depth + s * building.width) / 2 + b.field_margin
    hy = (s * building.depth + c * building.width) / 2 + b.field_margin
    return any(x0 - hx < x < x1 + hx and y0 - hy < y < y1 + hy for x0, y0, x1, y1 in b.fields)

  stood = len(placed)
  placed = [entity for entity in placed if not on_field(entity)]

  # nor on a railway, as none stands on a road: a farm by a road that a line crosses, or a house at a village's edge
  def on_rail(entity):
    outline, _ = footprint(entity, by_model[entity.keys["model"]])
    return any(near_line(outline, line, b.rail_margin + 2.5) for line in b.rails)

  def on_graded(entity):
    outline, _ = footprint(entity, by_model[entity.keys["model"]])
    xs, ys = zip(*outline)
    return mask_touches(b.graded, ground.bounds, min(xs) - b.rail_margin, min(ys) - b.rail_margin,
                        max(xs) + b.rail_margin, max(ys) + b.rail_margin)

  on_field_count = stood - len(placed)
  if b.rails:
    placed = [entity for entity in placed if not on_rail(entity)]
  if b.graded is not None:
    placed = [entity for entity in placed if not on_graded(entity)]

  # clear the trees and the like that stand where the new buildings do
  new = {id(lot) for lot in lots[existing:]}
  cleared = []
  for entity in entities:
    if entity.classname == "misc_model" and entity.keys.get("model") not in by_model and "origin" in entity.keys:
      x, y = (float(v) for v in entity.keys["origin"].split()[:2])
      i, j = math.floor(x / cell), math.floor(y / cell)
      if any(lot.contains(x, y, b.gap) for di in (-1, 0, 1) for dj in (-1, 0, 1)
             for lot in near.get((i + di, j + dj), ()) if id(lot) in new):
        cleared.append(entity)
  for entity in cleared:
    entities.remove(entity)

  counts = {"yards": len(yards), "steads": steads, "bare": bare, "bare_yards": bare_yards, "villages": len(villages), "landmarks": landmarks_placed, "village": village_placed, "city": city_placed,
            "countryside": country_placed, "cleared": len(cleared), "fields": on_field_count,
            "rails": stood - on_field_count - len(placed)}
  return placed, counts


def infill(terrain, b: Buildings, pool: list, u, place, draw) -> int:
  """Stands buildings on the free ground of the city, between its roads, and returns how many stood.

  The ground is the city mask's cells that are off the roads, the rivers and the woods. `b.city_density` of it is
  to be built on: its area over the mean footprint of the pool's buildings, and the gap about them. A point is drawn
  at random in a cell, each building is stood there facing the nearest road edge, as a house on a street does, and
  `place` refuses it if it overlaps another, stands in the way of a road, a river or a wood, or is on too steep
  ground. Points are drawn until the target is reached, or six for each building it asks for have been tried.
  """
  import numpy as np
  from scipy.spatial import cKDTree

  rgb = terrain.rgb
  free = terrain.city & (rgb[..., 0] < 0.35) & (rgb[..., 2] < 0.35) & (rgb[..., 1] < 0.5)
  rows, cols = np.nonzero(free)
  if not len(rows) or not terrain.edges:
    return 0
  footprint = sum((c.depth + b.gap) * (c.width + b.gap) * w for c, w in pool) / sum(w for _, w in pool)
  roads = cKDTree(np.array([(x, y) for x, y, *_ in terrain.edges]))

  # each free cell of the city is its own: whether it is tried (`ATTEMPTS` cells in every `target`'s worth), in what order, where in it the house stands and which, are drawn from
  # its own place, so that a change of the painting moves the houses of the cells it touches, and no other
  attempt = min(1.0, ATTEMPTS * b.city_density * terrain.unit * terrain.unit / footprint)
  order = sorted(range(len(rows)), key=lambda k: u(CELL, int(cols[k]), int(rows[k])))
  placed = 0
  for k in order:
    c, r = int(cols[k]), int(rows[k])
    if u(ATTEMPT, c, r) >= attempt:
      continue
    x, y = terrain.world(c, r)
    x += (u(JITTER_X, c, r) - 0.5) * terrain.unit
    y += (u(JITTER_Y, c, r) - 0.5) * terrain.unit
    distance, nearest = roads.query((x, y))
    ex, ey = terrain.edges[nearest][:2]
    if distance < 1e-6:
      continue
    nx, ny = (x - ex) / distance, (y - ey) / distance
    building = draw(pool, INFILL_DRAW, c, r)
    # `place` finds the building's middle at its setback and half its depth out from the edge along the normal
    out = b.setback + building.depth / 2
    if place(building, (x - nx * out, y - ny * out, nx, ny)):
      placed += 1
  return placed


def hull(entity, building: Building, ground: Ground) -> list:
  """The lines of a building's hull, a brush of clip that aircraft strike and nothing draws: its box, turned
  as the building stands, from its foundation below the lowest ground under it to its top."""
  x, y, z = (float(v) for v in entity.keys["origin"].split())
  yaw = math.radians(float(entity.keys["angles"].split()[1]))
  c, s = math.cos(yaw), math.sin(yaw)
  x0, y0, x1, y1, top = building.hull or (-building.depth / 2, -building.width / 2, building.depth / 2,
                                          building.width / 2, building.height)
  outline = [(round(x + c * u - s * v, 3), round(y + s * u + c * v, 3))
             for u, v in ((x0, y0), (x1, y0), (x1, y1), (x0, y1))]
  low = ground.lowest(outline)
  if low is None:
    raise SceneryError(f"no ground under the {building.name} at {fmt(x)} {fmt(y)}, for its hull")
  return prism_brush(outline, math.floor(low - building.foundation), round(z + top, 2), HULL)


# neighbouring buildings share a hull, a box about them all, no longer than HULL_SPAN, over no open ground wider than
# HULL_GAP, of buildings whose tops are within HULL_RISE of each other, and of no more than HULL_MOST of them
HULL_SPAN = 40.0
HULL_GAP = 6.0
HULL_RISE = 3.0
HULL_MOST = 12


def footprint(entity, building: Building):
  """A building's hull as it stands: the corners of its box, counterclockwise from above, and its top."""
  x, y, z = (float(v) for v in entity.keys["origin"].split())
  yaw = math.radians(float(entity.keys["angles"].split()[1]))
  c, s = math.cos(yaw), math.sin(yaw)
  x0, y0, x1, y1, top = building.hull or (-building.depth / 2, -building.width / 2, building.depth / 2,
                                          building.width / 2, building.height)
  outline = [(x + c * u - s * v, y + s * u + c * v) for u, v in ((x0, y0), (x1, y0), (x1, y1), (x0, y1))]
  return outline, z + top


def oriented_box(points):
  """The smallest rectangle about the points, as its corners counterclockwise from above, its area and its longer
  side: one of its sides lies along an edge of the points' convex hull."""
  hull_points = sorted(set(points))
  if len(hull_points) < 3:
    raise SceneryError("a box needs three points or more")

  def cross(o, a, b):
    return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])

  lower, upper = [], []
  for p in hull_points:
    while len(lower) >= 2 and cross(lower[-2], lower[-1], p) <= 0:
      lower.pop()
    lower.append(p)
  for p in reversed(hull_points):
    while len(upper) >= 2 and cross(upper[-2], upper[-1], p) <= 0:
      upper.pop()
    upper.append(p)
  convex = lower[:-1] + upper[:-1]

  best = None
  for a, b in zip(convex, convex[1:] + convex[:1]):
    length = math.hypot(b[0] - a[0], b[1] - a[1])
    if length < 1e-9:
      continue
    ux, uy = (b[0] - a[0]) / length, (b[1] - a[1]) / length
    us = [px * ux + py * uy for px, py in convex]
    vs = [-px * uy + py * ux for px, py in convex]
    area = (max(us) - min(us)) * (max(vs) - min(vs))
    if best is None or area < best[0]:
      best = (area, ux, uy, min(us), max(us), min(vs), max(vs))
  area, ux, uy, u0, u1, v0, v1 = best
  corners = [(u * ux - v * uy, u * uy + v * ux) for u, v in ((u0, v0), (u1, v0), (u1, v1), (u0, v1))]
  return corners, area, max(u1 - u0, v1 - v0)


def open_ground(corners, outlines, step: float = 1.0) -> float:
  """The widest open ground inside a box, its corners counterclockwise from above, that none of the outlines
  covers: the diameter of the largest circle that fits between them and the box's sides, to about `step`."""
  import numpy as np
  from scipy.ndimage import distance_transform_edt
  (ax, ay), (bx, by), _, (dx, dy) = corners
  lu, lv = math.hypot(bx - ax, by - ay), math.hypot(dx - ax, dy - ay)
  if lu < 1e-9 or lv < 1e-9:
    return 0.0
  ux, uy, vx, vy = (bx - ax) / lu, (by - ay) / lu, (dx - ax) / lv, (dy - ay) / lv
  nu, nv = max(math.ceil(lu / step), 1), max(math.ceil(lv / step), 1)
  u, v = np.meshgrid((np.arange(nu) + 0.5) * lu / nu, (np.arange(nv) + 0.5) * lv / nv)
  x, y = ax + u * ux + v * vx, ay + u * uy + v * vy
  covered = np.zeros(u.shape, dtype=bool)
  for outline in outlines:
    inside = np.ones(u.shape, dtype=bool)
    for (px, py), (qx, qy) in zip(outline, outline[1:] + outline[:1]):
      inside &= (qx - px) * (y - py) - (qy - py) * (x - px) >= -1e-9
    covered |= inside
  # the box's sides bound the open ground as the buildings do
  open_cells = np.pad(~covered, 1, constant_values=False)
  if not open_cells.any():
    return 0.0
  return 2.0 * float(distance_transform_edt(open_cells).max()) * max(lu / nu, lv / nv)


def over_road(terrain, outline) -> bool:
  """True if a convex outline, its corners counterclockwise, covers any of the terrain map's road, where its
  density is a half or more."""
  import numpy as np
  x0, y0, x1, y1 = terrain.bounds
  cols = [(x - x0) / (x1 - x0) * (terrain.w - 1) for x, _ in outline]
  rows = [(y1 - y) / (y1 - y0) * (terrain.h - 1) for _, y in outline]
  c0, c1 = max(math.floor(min(cols)), 0), min(math.ceil(max(cols)), terrain.w - 1)
  r0, r1 = max(math.floor(min(rows)), 0), min(math.ceil(max(rows)), terrain.h - 1)
  if c0 > c1 or r0 > r1:
    return False
  c, r = np.meshgrid(np.arange(c0, c1 + 1), np.arange(r0, r1 + 1))
  inside = np.ones(c.shape, dtype=bool)
  # the outline runs counterclockwise in the world, whose y the rows turn over: so clockwise in pixels
  for (ac, ar), (bc, br) in zip(zip(cols, rows), list(zip(cols, rows))[1:] + [(cols[0], rows[0])]):
    inside &= (bc - ac) * (r - ar) - (br - ar) * (c - ac) <= 1e-9
  return bool((terrain.rgb[r0:r1 + 1, c0:c1 + 1, 0][inside] >= 0.5).any())


def hulls(placed, by_model: dict, ground: Ground, span: float = HULL_SPAN, terrain=None) -> list:
  """The hulls of the buildings, brushes of clip that aircraft strike and nothing draws. Neighbouring buildings
  share one: the smallest box about their hulls, from a foundation below the lowest ground under it to the highest
  of their tops, if it is no longer than `span`, covers no open ground between them wider than HULL_GAP, a gap no
  aircraft flies through, covers none of the `terrain` map's roads, and their tops are within HULL_RISE of each
  other. Each building gathers its nearest
  neighbours first. A building with a hull of its own in the manifest, as the church and the post mill have, keeps
  it alone, as does every building if `span` is 0."""
  from scipy.spatial import cKDTree

  brushes, shared = [], []
  for e in placed:
    building = by_model[e.keys["model"]]
    if span > 0 and building.hull is None:
      shared.append((e, building))
    else:
      brushes.append(hull(e, building, ground))
  if not shared:
    return brushes

  feet = [footprint(e, building) for e, building in shared]
  centres = [(sum(x for x, _ in outline) / 4, sum(y for _, y in outline) / 4) for outline, _ in feet]
  tree = cKDTree(centres)
  grouped = [False] * len(shared)
  for i in range(len(shared)):
    if grouped[i]:
      continue
    grouped[i] = True
    members = [i]
    box = feet[i][0]
    for j in sorted(tree.query_ball_point(centres[i], span), key=lambda j: math.dist(centres[i], centres[j])):
      if grouped[j] or len(members) >= HULL_MOST:
        continue
      tops = [feet[k][1] for k in members] + [feet[j][1]]
      if max(tops) - min(tops) > HULL_RISE:
        continue
      corners, _, length = oriented_box([p for k in members + [j] for p in feet[k][0]])
      if length > span or open_ground(corners, [feet[k][0] for k in members + [j]]) > HULL_GAP:
        continue
      if terrain is not None and over_road(terrain, corners):
        continue
      members.append(j)
      grouped[j] = True
      box = corners
    if len(members) == 1:
      brushes.append(hull(*shared[i], ground))
      continue
    outline = [(round(x, 3), round(y, 3)) for x, y in box]
    low = ground.lowest(outline)
    if low is None:
      raise SceneryError(f"no ground under the buildings about {fmt(centres[i][0])} {fmt(centres[i][1])}, for their hull")
    foundation = max(shared[k][1].foundation for k in members)
    top = max(feet[k][1] for k in members)
    brushes.append(prism_brush(outline, math.floor(low - foundation), round(top, 2), HULL))
  return brushes


def read_roadmap(path: str, bounds, city: str = None, spur: float = 0.0):
  """The roads of the terrain map at `path`, as terrainfu's `RoadMap` finds them."""
  try:
    from terrainfu.roadmap import RoadMap
    from terrainfu.terrainmap import TerrainMapError
  except ImportError:
    raise SceneryError("buildings need numpy, scipy, scikit-image and Pillow, which are not installed") from None
  try:
    return RoadMap.read(path, bounds, city, spur)
  except TerrainMapError as e:
    raise SceneryError(str(e)) from e


def add_arguments(p):
  """The options of the tool, on the parser `p`."""
  p.add_argument("-i", "--input", help="input .map file; standard input if omitted")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")
  p.add_argument("--max-slope", type=float, default=90.0,
                 help="the steepest ground to stand on, in degrees from level (default 90)")
  p.add_argument("--buildings", required=True, metavar="MANIFEST",
                 help="stand buildings from this manifest along the roads of the --terrain map, facing them, each "
                      "in a hull of clip that aircraft strike")
  p.add_argument("--terrain", required=True, metavar="IMAGE",
                 help="the terrain map over the ground's extent, of roads (R), woods (G) and rivers (B)")
  p.add_argument("--city", metavar="MASK",
                 help="the city, white inside it, the same size as --terrain; its roads are built up as a village's "
                      "are, from every road edge inside it, and the ground between them is filled with buildings")
  p.add_argument("--hull-span", type=float, default=HULL_SPAN,
                 help="the longest a hull that neighbouring buildings share may be, or 0 for a hull to each "
                      f"(default {HULL_SPAN:g})")
  p.add_argument("--setback", type=float, help="from the road's edge to a building's front (default 4)")
  p.add_argument("--gap", type=float, help="the least distance between two buildings (default 2)")
  p.add_argument("--village", type=float, nargs=2, action="append", default=[], metavar=("X", "Y"),
                 help="a village's center, as a real map's are known; given, the villages are these alone, "
                      "not the terrain map's squares and crossroads; repeatable")
  p.add_argument("--village-radius", type=float,
                 help="how far a village reaches from its square or crossroads (default 220)")
  p.add_argument("--village-spur", type=float,
                 help="without --village, a dead-end road no longer than this, in units, makes no village where it meets "
                      "another road, as a lane to a farm or to a gun's position does not (default 0: every meeting "
                      "of roads may)")
  p.add_argument("--village-density", type=float,
                 help="the share of a village's road frontage that is built on, from 0 to 1 (default 0.85)")
  p.add_argument("--city-density", type=float,
                 help="the share of the --city's free ground, between its roads, that is built on, from 0 "
                      "to 1 (default 0.3)")
  p.add_argument("--yard-density", type=float,
                 help="the share of a village's houses with a barn or a shed behind them, across a yard, "
                      "from 0 to 1 (default 0.5)")
  p.add_argument("--yard-least", type=float, default=2.2,
                 help="a blob of road this many terrain-map cells in radius, no village's square, is a yard and has a farmstead (0: none is looked for; default 2.2)")
  p.add_argument("--bare-yards", help="write the yards that had no room for a farmstead, as a JSON list of [x, y], to this file")
  p.add_argument("--farm-density", type=float,
                 help="farms and barns to a kilometre of each side of the road between villages "
                      "(default 1.5)")
  p.add_argument("--weight", nargs=3, action="append", default=[], metavar=("KIND", "VILLAGE", "COUNTRYSIDE"),
                 help="how often a kind of building is drawn in a village and in the countryside, over "
                      "the defaults; repeatable")
  p.add_argument("--keep-out", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="place nothing within R of this point; repeatable")
  p.add_argument("--fields", metavar="ENT", action="append", default=[],
                 help="a scenario of the map, on whose aerodromes' fields nothing stands, nor close about them; repeatable")
  p.add_argument("--field-margin", type=float, default=FIELD_MARGIN,
                 help=f"how far about each of the --fields nothing stands (default {FIELD_MARGIN:g})")
  p.add_argument("--rails", metavar="ENT", action="append", default=[],
                 help="a scenario of the map, `_rails.ent`, on whose railways nothing stands, nor beside their bed; repeatable")
  p.add_argument("--rail-margin", type=float, default=RAIL_MARGIN,
                 help=f"how far beside the edge of each railway's bed, and beyond its earthworks' pixels, nothing stands (default {RAIL_MARGIN:g})")
  p.add_argument("--rail-footprint", metavar="PNG",
                 help="a graded railway's earthworks, `<map>-grade.png` of `terrainfu xcf --grade-rails`, on which nothing stands, nor beside them")
  p.add_argument("--margin", type=float, default=0.0,
                 help="place nothing within this distance of the ground's edges (default 0)")
  p.add_argument("--seed", type=int, default=0, help="the random seed (default 0)")


def parse_args(argv=None):
  p = argparse.ArgumentParser(
    description="Stand buildings along a map's roads, each in a hull of clip. Reads a .map and writes it, "
                "so that passes chain through pipes.",
    epilog="The ground is the highest top of the world brushes under each point, skipping brushes of tool "
           "textures only (common/).")
  add_arguments(p)
  args = p.parse_args(argv)
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    entities = read_map(args.input)
    if not entities:
      raise SceneryError(f"{args.input or 'the input'} holds no map")
    weights = dict(CATEGORY_WEIGHTS)
    for kind, village, country in args.weight:
      try:
        weights[kind.lower()] = (float(village), float(country))
      except ValueError:
        raise SceneryError(f"--weight {kind} needs two numbers, not {village} {country}") from None
    manifest = load_manifest(args.buildings)
    unweighted = sorted({b.category for b in manifest} - set(weights) - set(LANDMARKS) - {"aerodrome"})
    if unweighted:
      print(f"sceneryfu: never drawing {', '.join(unweighted)}, which --weight does not name", file=sys.stderr)
    ground = Ground(entities)
    b = Buildings(manifest, weights=weights, max_slope=args.max_slope, keep_out=[tuple(k) for k in args.keep_out],
                  fields=aerodrome_fields(args.fields), field_margin=args.field_margin,
                  rails=railway_lines(args.rails), rail_margin=args.rail_margin,
                  graded=graded_footprint(args.rail_footprint) if args.rail_footprint else None,
                  margin=args.margin, villages=[tuple(v) for v in args.village],
                  seed=args.seed, yard_least=args.yard_least)
    for name in ("setback", "gap", "village_radius", "village_density", "yard_density", "farm_density", "city_density"):
      if getattr(args, name) is not None:
        setattr(b, name, getattr(args, name))
    if entities[0].classname != "worldspawn":
      raise SceneryError("the map does not begin with its worldspawn, to hold the buildings' hulls")
    terrain = read_roadmap(args.terrain, ground.bounds, args.city, args.village_spur or 0.0)
    placed, counts = build(entities, ground, terrain, b)
    if args.bare_yards:
      import json
      with open(args.bare_yards, "w") as f:
        json.dump([list(y) for y in counts["bare_yards"]], f)
    entities.extend(placed)
    by_model = {building.model: building for building in manifest}
    boxes = hulls(placed, by_model, ground, args.hull_span, terrain)
    entities[0].brushes.extend(boxes)
    print(f"sceneryfu: stood {len(placed)} buildings, in {len(boxes)} hulls of clip: {counts['village']} houses and "
          f"{counts['landmarks']} landmarks in {counts['villages']} villages, {counts['city']} filling the "
          f"city, {counts['countryside']} in the countryside; {counts['steads']} of {counts['steads'] + counts['bare']} yards have a farmstead; cleared {counts['cleared']} models from their ground"
          + (f"; took {counts['fields']} buildings off the aerodromes' {len(b.fields)} fields" if b.fields else "")
          + (f"; and {counts['rails']} off the {len(b.rails)} railways" + (" and their earthworks" if b.graded is not None else "") if b.rails else ""),
          file=sys.stderr)

    if counts["bare_yards"]:
      print("sceneryfu: no room for a farmstead at the yards " + ", ".join("(%d, %d)" % y for y in counts["bare_yards"]) + ": paint them out, and their lanes", file=sys.stderr)
    write_map(entities, args.output)
  except (SceneryError, MapError, OSError) as e:
    print(f"sceneryfu: {e}", file=sys.stderr)
    return 1
  return 0


if __name__ == "__main__":
  sys.exit(main())
