#!/usr/bin/env python3
"""Scatter models over a map's ground, and merge hand-made layers into it: a .map in, a .map out.

Each pass reads a map, adds to it and writes it, so that passes chain through pipes:

  terrainfu brushes heights.png ... | sceneryfu.py --scatter models/pine.obj ... | sceneryfu.py --include entities.map

The ground is found from the map itself. A vertical ray at (x, y) meets the world's brushes, those of
worldspawn and of func_groups, and the highest top it meets is the ground there. A brush whose faces are
all tool textures (common/, such as sky, caulk and clip) is not ground. So scenery stands on any map's
brushes, not only on terrainfu's, and its extent is that of the ground brushes.

Buildings stand along a terrain map's roads, and with --aerodrome-buildings also at the back of each
func_aerodrome on the ground, or func_aerodrome_team1 or _team2, whichever its team: the manifest's "aerodrome" kind, such as hangars, which is drawn nowhere else. An
aerodrome aloft, whose brushes bound no ground, is an air start, and has none. A field's back is the end its spawn
points (info_aircraft_spawn, which target it) stand at, behind them as they face down it. The buildings
stand on an arc about a point on the field's middle line, opening toward the field, spread over --aerodrome-span
degrees at --aerodrome-radius, their doors toward the arc's center. The arc sits as far forward as keeps every
building --aerodrome-gap from the next and --aerodrome-clearance from the spawn points and from the strip the
aircraft taxi out along, so as much of it as can stands on the levelled field. The aerodromes' entities must
already be in the map, so merge them with --include in the same pass. Each building stands on the ground with
its foundation and in its hull of clip, as those along the roads do.

With --aerodrome-windsocks, a misc_windsock stands at each aerodrome on the ground, any func_aerodrome* entity: at the edge of
its field, on the left of the way its ground spawn points face, --windsock-down from them down the field and
--windsock-out beyond its edge, where a pilot waiting to take off sees it ahead. It keeps --windsock-clearance from
every misc_model, such as the hangars, and from the strip the aircraft take off along, moving on down the field,
and then to the field's right, until it may stand. It runs after any buildings in the same pass, and needs no
manifest: a misc_model the pass has none for is kept clear of as a lot 30 units square.

With --river-sound, a misc_sound stands along the terrain map's rivers (--terrain, its B channel), one in each
square of --river-spacing units that holds river, at the river nearest the middle of the pixels in it, over the
ground there, which is the water's surface. The option takes the entity's keys: `sound=ambient/water_2 radius=450`,
in which a comma stands for a space, as in `sun=-90,8`. Three of them are the pass's own, and are not keys:
`spacing=` to place this sound's emitters at another spacing; `shift=` to move its squares along by that share of
one, so that two sounds along a river do not stand together; and `lift=`, the units it stands over the water, as
a sound in the water is heard as from under it, muffled.
It is repeatable. It runs after any buildings in the same pass, and needs no manifest.

A density mask is an image over the ground's extent, with its top row to the north, as a heightmap is.
A channel's value is the chance that a model is kept there. By convention the channels are R for roads,
G for trees and B for rivers; only G is used yet.
"""

import argparse
import math
import os
import random
import sys
from dataclasses import dataclass, field
from itertools import combinations

from mapfile import HULL, Entity, MapError, brush_planes, brush_vertices, fmt, load_image, prism_brush, read_map, \
  write_map
from toolcommon import MAX_QPATH, open_image

# the size of the grid cells by which brushes and models are found near a point
GRID = 256.0


# how far a building's origin may lie below the ground at its middle: quemap looks for an entity a unit above
# its origin, and finds one buried deeper outside the map
BURIED = 0.9


class SceneryError(ValueError):
  pass


class Ground:
  """The ground of a map: the highest top of its world brushes, under any point."""

  def __init__(self, entities):
    self.cells = {}
    self.bounds = None
    for entity in entities:
      if entity.classname not in ("worldspawn", "func_group"):
        continue
      for lines in entity.brushes:
        planes = brush_planes(lines)
        if not planes or all(p.texture.startswith("common/") for p in planes):
          continue
        corners = brush_vertices(planes)
        if not corners:
          continue
        x0, y0 = min(c[0] for c in corners), min(c[1] for c in corners)
        x1, y1 = max(c[0] for c in corners), max(c[1] for c in corners)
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


def model_height(game: str, model: str) -> float:
  """The height of an OBJ model, which stands on 0 with its Y up."""
  path = os.path.join(game, model)
  try:
    with open(path) as f:
      height = max((float(line.split()[2]) for line in f if line.startswith("v ")), default=0.0)
  except OSError as e:
    raise SceneryError(f"cannot read {path}: {e}") from e
  if height <= 0:
    raise SceneryError(f"{path} has no height above 0")
  return height


@dataclass
class Scatter:
  """A scatter of one model: how many, how big, and where they may and may not stand."""
  model: str
  count: int
  heights: tuple = None
  model_height: float = 1.0
  spacing: float = 0.0
  max_slope: float = 90.0
  clusters: int = 0
  cluster_radius: tuple = None
  cluster_share: float = 1.0
  cluster_at: list = field(default_factory=list)
  keep_out: list = field(default_factory=list)
  margin: float = 0.0
  mask: object = None
  seed: int = 0


def origins(entities, classname: str = "misc_model") -> list:
  out = []
  for entity in entities:
    if entity.classname == classname and "origin" in entity.keys:
      x, y = (float(v) for v in entity.keys["origin"].split()[:2])
      out.append((x, y))
  return out


def scatter(entities, ground: Ground, s: Scatter) -> tuple:
  """Places the models of `s` on the ground, clear of each other and of the models already in the map.

  Returns their entities, and the clusters they were placed in.
  """
  if s.count <= 0:
    raise SceneryError("the count must be positive")
  if not 0 <= s.cluster_share <= 1:
    raise SceneryError("the cluster share must be from 0 to 1")
  if s.clusters and not s.cluster_radius:
    raise SceneryError("clusters need a radius")

  rng = random.Random(s.seed)
  gx0, gy0, gx1, gy1 = ground.bounds
  x0, y0, x1, y1 = gx0 + s.margin, gy0 + s.margin, gx1 - s.margin, gy1 - s.margin
  if x0 >= x1 or y0 >= y1:
    raise SceneryError("the margin leaves no ground")
  steepest = math.cos(math.radians(s.max_slope))

  near = {}
  cell = max(s.spacing, 1.0)

  def crowded(x, y):
    i, j = math.floor(x / cell), math.floor(y / cell)
    return any(math.hypot(x - ox, y - oy) < s.spacing
               for di in (-1, 0, 1) for dj in (-1, 0, 1) for ox, oy in near.get((i + di, j + dj), ()))

  def keep(x, y):
    near.setdefault((math.floor(x / cell), math.floor(y / cell)), []).append((x, y))

  if s.spacing > 0:
    for x, y in origins(entities):
      keep(x, y)

  def ground_at(x, y, spaced):
    if not (x0 <= x <= x1 and y0 <= y <= y1):
      return None
    if any(math.hypot(x - kx, y - ky) <= kr for kx, ky, kr in s.keep_out):
      return None
    if s.mask and rng.random() >= s.mask((x - gx0) / (gx1 - gx0), (y - gy0) / (gy1 - gy0)):
      return None
    hit = ground.at(x, y)
    if hit is None or hit[1][2] < steepest - 1e-9:
      return None
    if spaced and s.spacing > 0 and crowded(x, y):
      return None
    return hit[0]

  limit = max(1000, 100 * s.count)

  centers, attempts = list(s.cluster_at), 0
  while len(centers) < len(s.cluster_at) + s.clusters:
    attempts += 1
    if attempts > limit:
      raise SceneryError(f"found room for only {len(centers)} clusters in {limit} tries")
    x, y = rng.uniform(x0, x1), rng.uniform(y0, y1)
    if ground_at(x, y, False) is not None:
      centers.append((x, y, rng.uniform(*s.cluster_radius)))

  placed, attempts = [], 0
  while len(placed) < s.count:
    attempts += 1
    if attempts > limit:
      raise SceneryError(f"placed only {len(placed)} of {s.count} {s.model} in {limit} tries; loosen the "
                         f"spacing, slope, keep-outs or mask")
    if centers and rng.random() < s.cluster_share:
      cx, cy, radius = rng.choice(centers)
      x, y = rng.gauss(cx, radius / 2), rng.gauss(cy, radius / 2)
    else:
      x, y = rng.uniform(x0, x1), rng.uniform(y0, y1)
    x, y = int(x), int(y)
    z = ground_at(x, y, True)
    if z is None:
      continue
    keep(x, y)
    keys = {"classname": "misc_model", "model": s.model, "origin": f"{x} {y} {fmt(round(z, 2))}",
            "angles": f"0 {int(rng.uniform(0, 360))} 0"}
    if s.heights:
      keys["scale"] = "%.2f" % (rng.uniform(*s.heights) / s.model_height)
    placed.append(Entity(keys))
  return placed, centers


def include(entities, other) -> tuple:
  """Merges another map into this one: its worldspawn's keys and brushes into the worldspawn, and its
  other entities after this map's. Returns the counts of entities and brushes merged."""
  if not entities or entities[0].classname != "worldspawn":
    raise SceneryError("the map does not begin with its worldspawn")
  world = entities[0]
  brushes = 0
  for entity in other:
    if entity.classname == "worldspawn":
      world.keys.update((k, v) for k, v in entity.keys.items() if k != "classname")
      world.brushes.extend(entity.brushes)
      brushes += len(entity.brushes)
    else:
      entities.append(entity)
  return len(other) - sum(1 for e in other if e.classname == "worldspawn"), brushes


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


class TerrainMap:
  """A terrain map over the ground's extent: its roads (R), woods (G) and rivers (B), the edges of its roads,
  where buildings front them, and its villages, where its roads widen into squares or meet."""

  def __init__(self, rgb, bounds, city=None):
    import numpy as np
    from scipy.ndimage import binary_dilation, convolve, distance_transform_edt, gaussian_filter, maximum_filter
    from skimage.morphology import skeletonize

    self.rgb = np.asarray(rgb, dtype=np.float64)
    self.bounds = bounds
    self.h, self.w = self.rgb.shape[:2]
    self.unit = (bounds[2] - bounds[0]) / (self.w - 1)
    # the city, where the roads are built as villages' are, and the unbuilt ground is filled: a mask the size of the map
    self.city = None if city is None else np.asarray(city, dtype=bool)

    # a thin road, drawn smooth, may dip below one half between the cells of a diagonal: a quarter takes
    # in all of it, so that the cells just off it lie off it
    roads = self.rgb[..., 0]
    road = roads > 0.25
    if not road.any():
      raise SceneryError("the terrain map has no roads")

    # the edges of the roads: from each cell just off a road, the way out from it, and the road's edge, where
    # its density is a half, found by stepping back toward the road. A cell whose way out does not lead away
    # from the road, as where two roads nearly meet, is passed over
    smooth = gaussian_filter(roads, 1.0)
    gy, gx = np.gradient(smooth)
    ring = binary_dilation(road, structure=np.ones((3, 3))) & ~road
    self.edges = []
    for row, col in zip(*np.nonzero(ring)):
      g = math.hypot(gx[row, col], gy[row, col])
      if g < 1e-6:
        continue
      nx, ny = -gx[row, col] / g, gy[row, col] / g
      x, y = self.world(col, row)
      if self.sample(x - nx * self.unit, y - ny * self.unit)[0] <= self.sample(x + nx * self.unit, y + ny * self.unit)[0]:
        continue
      for step in range(1, 9):
        back = step * self.unit / 4
        if self.sample(x - nx * back, y - ny * back)[0] >= 0.5:
          self.edges.append((x - nx * back, y - ny * back, nx, ny))
          break

    # villages: where a road widens into a square, and where roads meet
    inside = distance_transform_edt(road)
    typical = float(np.median(inside[road]))
    squares = (inside == maximum_filter(inside, size=5)) & (inside >= max(3.0, 2.5 * typical))
    skeleton = skeletonize(road)
    degree = convolve(skeleton.astype(np.int32), np.ones((3, 3), dtype=np.int32), mode="constant") - 1
    junctions = skeleton & (degree >= 3)
    self.squares = [self.world(c, r) + (float(inside[r, c]),) for r, c in zip(*np.nonzero(squares))]
    self.junctions = [self.world(c, r) for r, c in zip(*np.nonzero(junctions))]

  def in_city(self, x, y):
    """True if (x, y) lies inside the city, whose roads are built up as villages' are."""
    if self.city is None:
        return False
    x0, y0, x1, y1 = self.bounds
    col, row = round((x - x0) / (x1 - x0) * (self.w - 1)), round((y1 - y) / (y1 - y0) * (self.h - 1))
    if not (0 <= col < self.w and 0 <= row < self.h):
        return False
    return bool(self.city[row, col])

  def world(self, col, row):
    x0, y0, x1, y1 = self.bounds
    return x0 + col / (self.w - 1) * (x1 - x0), y1 - row / (self.h - 1) * (y1 - y0)

  def sample(self, x, y):
    """The channels at (x, y), bilinearly; zero off the map."""
    x0, y0, x1, y1 = self.bounds
    px, py = (x - x0) / (x1 - x0) * (self.w - 1), (y1 - y) / (y1 - y0) * (self.h - 1)
    if not (0 <= px <= self.w - 1 and 0 <= py <= self.h - 1):
      return (0.0, 0.0, 0.0)
    c0, r0 = min(int(px), self.w - 2), min(int(py), self.h - 2)
    tx, ty = px - c0, py - r0
    q = self.rgb[r0:r0 + 2, c0:c0 + 2]
    top = q[0, 0] * (1 - tx) + q[0, 1] * tx
    bottom = q[1, 0] * (1 - tx) + q[1, 1] * tx
    return tuple(top * (1 - ty) + bottom * ty)

  def villages(self, radius: float) -> list:
    """The villages' centers: its squares first, the widest first, then the meetings of its roads, each
    farther than `radius` from those already taken."""
    out = []
    for x, y, *_ in sorted(self.squares, key=lambda s: -s[2]) + [(x, y) for x, y in self.junctions]:
      if all(math.hypot(x - vx, y - vy) > radius for vx, vy in out):
        out.append((x, y))
    return out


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
  weights: dict = field(default_factory=lambda: dict(CATEGORY_WEIGHTS))
  max_slope: float = 90.0
  keep_out: list = field(default_factory=list)
  margin: float = 0.0
  seed: int = 0


def build(entities, ground: Ground, terrain: TerrainMap, b: Buildings) -> tuple:
  """Stands buildings along the roads, facing them, clear of the roads, the rivers, the woods and each other.

  In a village, houses line every road and square edge but a few, and behind `yard_density` of them stands a
  barn or a shed; one landmark, such as a church, stands as near the village's center as it fits. Between villages, farms and barns stand thinly, `farm_density` to a
  kilometre of each side of the road. Trees and other models standing where a building goes are cleared.
  Returns the buildings' entities, the villages, and how many models were cleared.
  """
  rng = random.Random(b.seed)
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

  def draw(choices):
    return rng.choices([c for c, _ in choices], weights=[w for _, w in choices])[0]

  villages = terrain.villages(b.village_radius)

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
      building = rng.choice(landmarks)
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
      rng.shuffle(in_village)
      for edge in in_village:
        if rng.random() >= b.village_density:
          continue
        lot = place(draw(village_pool), edge)
        if lot is None:
          continue
        village_placed += 1
        if yard_pool and rng.random() < b.yard_density:
          (ux, uy), _ = lot.axes()
          back = (lot.x - ux * (lot.hx + b.gap * 2 - b.setback), lot.y - uy * (lot.hx + b.gap * 2 - b.setback), -ux, -uy)
          if place(draw(yard_pool), back):
            village_placed += 1

  # the city's blocks: the ground between its roads, where no road's frontage reaches. Random points of the
  # city that are free of road, river and wood, each given a house that faces the nearest road, until
  # `city_density` of that ground is built on, or the points run out
  city_placed = 0
  fill_pool = [(building, w) for building, w in village_pool if building.category != "barn"]
  if terrain.city is not None and fill_pool and b.city_density > 0:
    city_placed = infill(terrain, b, fill_pool, rng, place, draw)

  rng.shuffle(in_country)
  chance = b.farm_density * terrain.unit / 1000.0
  country_placed = 0
  if country_pool:
    for edge in in_country:
      if rng.random() < chance and place(draw(country_pool), edge):
        country_placed += 1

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

  counts = {"villages": len(villages), "landmarks": landmarks_placed, "village": village_placed, "city": city_placed,
            "countryside": country_placed, "cleared": len(cleared)}
  return placed, counts


def infill(terrain: TerrainMap, b: Buildings, pool: list, rng, place, draw) -> int:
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
  target = int(b.city_density * len(rows) * terrain.unit * terrain.unit / footprint)
  roads = cKDTree(np.array([(x, y) for x, y, *_ in terrain.edges]))

  order = np.arange(len(rows))
  rng.shuffle(order)
  placed = tried = 0
  for k in order:
    if placed >= target or tried >= 6 * target:
      break
    tried += 1
    x, y = terrain.world(cols[k], rows[k])
    x += (rng.random() - 0.5) * terrain.unit
    y += (rng.random() - 0.5) * terrain.unit
    distance, nearest = roads.query((x, y))
    ex, ey = terrain.edges[nearest][:2]
    if distance < 1e-6:
      continue
    nx, ny = (x - ex) / distance, (y - ey) / distance
    building = draw(pool)
    # `place` finds the building's middle at its setback and half its depth out from the edge along the normal
    out = b.setback + building.depth / 2
    if place(building, (x - nx * out, y - ny * out, nx, ny)):
      placed += 1
  return placed


@dataclass
class Aerodromes:
  """A pass of buildings at the aerodromes: how many to stand at each, and the arc they stand on."""
  count: int
  radius: float = 180.0
  span: float = 140.0
  gap: float = 8.0
  clearance: float = 15.0
  max_slope: float = 90.0
  seed: int = 0


# how far past a field's brushes a ground spawn point may stand and still be the field's, how far behind the
# field's back to look for room for the arc, and the step of that search, in units
AERODROME_REACH = 150.0
AERODROME_STEP = 0.5


def aerodrome_spawns(field_entity, entities) -> list:
  """The spawn points of an aerodrome: each info_aircraft_spawn that targets it, by its targetname, as
  (x, y, yaw), the yaw in radians."""
  target = field_entity.keys.get("targetname")
  spawns = []
  for e in entities:
    if target and e.classname == "info_aircraft_spawn" and e.keys.get("target") == target and "origin" in e.keys:
      x, y = (float(v) for v in e.keys["origin"].split()[:2])
      angle = e.keys["angles"].split()[1] if "angles" in e.keys else e.keys.get("angle", "0")
      spawns.append((x, y, math.radians(float(angle))))
  return spawns


def aerodrome_aloft(field_entity, ground: Ground) -> bool:
  """True for an aerodrome aloft, an air start, as the game finds it: its brushes bound no ground, their bottom
  above the ground under each of their corners and their middle."""
  corners = [c for lines in field_entity.brushes for c in brush_vertices(brush_planes(lines))]
  if not corners:
    return False
  bottom = min(c[2] for c in corners)
  middle = (sum(c[0] for c in corners) / len(corners), sum(c[1] for c in corners) / len(corners))
  for x, y in [(c[0], c[1]) for c in corners] + [middle]:
    at = ground.at(x, y)
    if at and at[0] >= bottom:
      return False
  return True


def aerodrome_fields(entities, ground: Ground) -> list:
  """The aerodromes on the ground, each a func_aerodrome* with a brush that is not aloft."""
  return [e for e in entities if e.classname.startswith("func_aerodrome") and e.brushes and not aerodrome_aloft(e, ground)]


def aerodrome_hangars(entities, ground: Ground, manifest: list, a: Aerodromes) -> tuple:
  """Stands `a.count` buildings of the manifest's "aerodrome" kind at the back of each func_aerodrome (or func_aerodrome_team1 or _team2), on an
  arc that opens toward the field, each with its doors toward the field's middle.

  A field's own frame has u down the field, the way its ground spawn points face, and v across it. Its back
  is the end its spawn points stand at: behind them, where u is less than theirs. The arc is `a.radius` about
  a point on the field's middle line, spread over `a.span` degrees about the direction of the back, its
  buildings at equal steps of angle. The point is the one furthest down the field where every building
  stands clear of the others by `a.gap`, of every spawn point and of the strip the aircraft taxi out along
  by `a.clearance`, and where it can stand on the ground; so the arc sits as far forward, on the levelled
  field, as the spawn points allow. The strip runs from the spawn points down the field, across their width.

  Returns the buildings' entities, and a report for each field: its name, the buildings placed, how far the
  ground under them departs from the field's level, and how far the rearmost reaches past the field's back.
  """
  halls = [building for building in manifest if building.category == "aerodrome"]
  if not halls:
    raise SceneryError("the manifest has no building of the aerodrome kind")
  if a.count <= 0 or a.radius <= 0 or not 0 <= a.span < 360 or a.gap < 0 or a.clearance < 0:
    raise SceneryError("the aerodrome buildings need a positive count and radius, a span from 0 to 360 degrees, "
                       "and no negative gap or clearance")
  fields = aerodrome_fields(entities, ground)
  if not fields:
    raise SceneryError("the map has no func_aerodrome (or func_aerodrome_team1, or _team2) on the ground; merge its entities first, with --include")
  by_model = {building.model: building for building in manifest}
  steepest = math.tan(math.radians(min(a.max_slope, 89.9)))
  rng = random.Random(a.seed)

  standing = []
  for entity in entities:
    building = by_model.get(entity.keys.get("model"))
    if entity.classname == "misc_model" and building:
      x, y = (float(v) for v in entity.keys["origin"].split()[:2])
      yaw = math.radians(float(entity.keys.get("angles", "0 0 0").split()[1]))
      standing.append(Lot(x, y, yaw, building.depth / 2, building.width / 2))

  placed, reports = [], []
  for field_entity in fields:
    name = field_entity.keys.get("name", "func_aerodrome")
    corners = [c for lines in field_entity.brushes for c in brush_vertices(brush_planes(lines))]
    if not corners:
      raise SceneryError(f"{name}'s brushes have no corners")
    xs, ys = [c[0] for c in corners], [c[1] for c in corners]
    spawns = aerodrome_spawns(field_entity, entities)
    if not spawns:
      raise SceneryError(f"{name} has no spawn points that target it, to find its back by")

    # the frame: u down the field, the way the spawn points face, and v across it, to their left
    yaw = math.atan2(sum(math.sin(s[2]) for s in spawns), sum(math.cos(s[2]) for s in spawns))
    cos, sin = math.cos(yaw), math.sin(yaw)

    def to_field(x, y):
      return x * cos + y * sin, -x * sin + y * cos

    def to_world(u, v):
      return u * cos - v * sin, u * sin + v * cos

    us, vs = zip(*(to_field(x, y) for x, y, _ in corners))
    u0, u1, v0, v1 = min(us), max(us), min(vs), max(vs)
    points = [to_field(x, y) for x, y, _ in spawns]
    spawn_u = sum(u for u, _ in points) / len(points)
    spawn_v0, spawn_v1 = min(v for _, v in points), max(v for _, v in points)
    if spawn_u >= (u0 + u1) / 2:
      raise SceneryError(f"{name}'s spawn points are not at the back of its field, the end they face away from")
    middle = (v0 + v1) / 2
    level = ground.at(*to_world((u0 + u1) / 2, middle))
    if level is None:
      raise SceneryError(f"no ground under {name}")

    # the strip the aircraft taxi out along: from the spawn points, down the field, across their width
    start = spawn_u - a.clearance
    strip = Lot((start + u1) / 2, (spawn_v0 + spawn_v1) / 2, 0.0, (u1 - start) / 2,
                (spawn_v1 - spawn_v0) / 2 + a.clearance)
    kinds = [rng.choice(halls) for _ in range(a.count)]
    steps = [0.0] if a.count == 1 else [-a.span / 2 + a.span * k / (a.count - 1) for k in range(a.count)]
    cx, cy = sum(xs) / len(xs), sum(ys) / len(ys)
    nearby = [lot for lot in standing if math.hypot(lot.x - cx, lot.y - cy) < max(u1 - u0, v1 - v0) + a.radius + 200]

    def arc(centre):
      """The buildings on an arc about this point down the field, each with its lot in the field's frame, its lot
      in the world and the height it stands at; or None if any may not stand."""
      out = []
      for building, degrees in zip(kinds, steps):
        theta = math.radians(degrees)
        u, v = centre - a.radius * math.cos(theta), middle + a.radius * math.sin(theta)
        lot = Lot(u, v, -theta, building.depth / 2, building.width / 2)
        out.append((building, lot, Lot(*to_world(u, v), yaw - theta, lot.hx, lot.hy)))
      for k, (_, lot, _) in enumerate(out):
        if lot.overlaps(strip) or any(Lot(u, v, 0.0, 0.0, 0.0).overlaps(lot, a.clearance) for u, v in points):
          return None
        if any(lot.overlaps(other, a.gap) for _, other, _ in out[k + 1:]):
          return None
      heights = []
      for building, _, world in out:
        if any(world.overlaps(other, a.gap) for other in nearby):
          return None
        z = stand(ground, world, building, steepest)
        if z is None:
          return None
        heights.append(z)
      return out, heights

    found, centre = None, spawn_u + a.radius
    while found is None and centre >= u0 + a.radius - AERODROME_REACH:
      found = arc(centre)
      centre -= AERODROME_STEP
    if found is None:
      raise SceneryError(f"no room for {a.count} buildings on an arc of {a.radius:g} about {name}: loosen the "
                         f"radius, the span, the gap or the clearance")
    off, back = 0.0, 0.0
    for (building, lot, world), z in zip(*found):
      placed.append(Entity({"classname": "misc_model", "model": building.model,
                            "origin": f"{fmt(round(world.x, 1))} {fmt(round(world.y, 1))} {fmt(round(z, 2))}",
                            "angles": f"0 {fmt(round(math.degrees(world.yaw) % 360, 1))} 0"}))
      for px, py in world.points():
        hit = ground.at(px, py)
        off = max(off, abs(hit[0] - level[0]) if hit else math.inf)
      back = max(back, u0 - min(u for u, _ in lot.points()))
      standing.append(world)
    reports.append({"name": name, "count": len(found[0]), "off_level": off, "past_back": back})
  return placed, reports


@dataclass
class Windsocks:
  """A pass of windsocks at the aerodromes: how far down each field from its ground spawn points one stands, how
  far beyond the field's edge, on the left of the way they face, and how far from any building and from the strip
  the aircraft take off along."""
  down: float = 200.0
  out: float = 12.0
  clearance: float = 25.0
  max_slope: float = 90.0


# how far a windsock's sock reaches from its pole as it turns, the half extent of a misc_model's lot that the
# manifest does not give, and the step by which a windsock that may not stand moves on down the field, in units
WINDSOCK_REACH = 4.0
WINDSOCK_LOT = 15.0
WINDSOCK_STEP = 5.0


@dataclass
class Field:
  """An aerodrome's field in its own frame: u down it, the way its ground spawn points face, and v across it, to
  their left, with its extent in that frame, and the spawn points' (u, v); or, with none, u along its longer side."""
  name: str
  yaw: float
  u0: float
  u1: float
  v0: float
  v1: float
  spawns: list

  def to_world(self, u, v):
    c, s = math.cos(self.yaw), math.sin(self.yaw)
    return u * c - v * s, u * s + v * c


def aerodrome_field(field_entity, entities) -> Field:
  """The frame of a func_aerodrome's field, as aerodrome_hangars finds it: its spawn points, which target it,
  face down it. A field with none runs along its longer side."""
  name = field_entity.keys.get("name", field_entity.classname)
  corners = [c for lines in field_entity.brushes for c in brush_vertices(brush_planes(lines))]
  if not corners:
    raise SceneryError(f"{name}'s brushes have no corners")
  xs, ys = [c[0] for c in corners], [c[1] for c in corners]
  spawns = aerodrome_spawns(field_entity, entities)
  if spawns:
    yaw = math.atan2(sum(math.sin(s[2]) for s in spawns), sum(math.cos(s[2]) for s in spawns))
  else:
    mx, my = sum(xs) / len(xs), sum(ys) / len(ys)
    sxx = sum((x - mx) ** 2 for x in xs)
    syy = sum((y - my) ** 2 for y in ys)
    sxy = sum((x - mx) * (y - my) for x, y in zip(xs, ys))
    yaw = 0.5 * math.atan2(2 * sxy, sxx - syy)
  c, s = math.cos(yaw), math.sin(yaw)
  us = [x * c + y * s for x, y in zip(xs, ys)]
  vs = [-x * s + y * c for x, y in zip(xs, ys)]
  points = [(x * c + y * s, -x * s + y * c) for x, y, _ in spawns]
  return Field(name, yaw, min(us), max(us), min(vs), max(vs), points)


def aerodrome_windsocks(entities, ground: Ground, manifest: list, w: Windsocks) -> tuple:
  """Stands a misc_windsock at each aerodrome on the ground, any func_aerodrome* with a brush that is not aloft: at
  the edge of its field, `w.out`
  beyond it on the left of the way its ground spawn points face, and `w.down` down the field from them, where a
  pilot waiting to take off sees it ahead, and the whole field sees it. It keeps `w.clearance` from every misc_model,
  such as the hangars, by its footprint in the manifest or WINDSOCK_LOT about it, and from the strip the aircraft
  take off along, from the spawn points down the field across their width. Where it may not stand, on no ground or
  ground too steep, it moves on down the field, and then tries the field's right. A field with no spawn points runs
  along its longer side, and the windsock stands `w.down` from its end.

  Returns the windsocks' entities, and a report for each field: its name, where its windsock stands, how far down
  the field from the spawn points, and how far from the nearest misc_model."""
  fields = aerodrome_fields(entities, ground)
  if not fields:
    raise SceneryError("the map has no func_aerodrome on the ground; merge its entities first, with --include")
  by_model = {building.model: building for building in manifest}
  flattest = math.cos(math.radians(min(w.max_slope, 90.0)))

  standing = []
  for entity in entities:
    if entity.classname == "misc_model" and "origin" in entity.keys:
      x, y = (float(v) for v in entity.keys["origin"].split()[:2])
      yaw = math.radians(float(entity.keys.get("angles", "0 0 0").split()[1]))
      building = by_model.get(entity.keys.get("model"))
      hx, hy = (building.depth / 2, building.width / 2) if building else (WINDSOCK_LOT, WINDSOCK_LOT)
      standing.append(Lot(x, y, yaw, hx, hy))

  placed, reports = [], []
  for field_entity in fields:
    f = aerodrome_field(field_entity, entities)
    if f.spawns:
      start = sum(u for u, _ in f.spawns) / len(f.spawns)
      v0, v1 = min(v for _, v in f.spawns), max(v for _, v in f.spawns)
      strip = Lot((start + f.u1) / 2, (v0 + v1) / 2, 0.0, (f.u1 - start) / 2, (v1 - v0) / 2)
    else:
      start, strip = f.u0, None

    def stands(u, v):
      """The ground the windsock stands on here, or None if it may not stand here."""
      if strip and Lot(u, v, 0.0, WINDSOCK_REACH, WINDSOCK_REACH).overlaps(strip, w.clearance):
        return None
      x, y = f.to_world(u, v)
      sock = Lot(x, y, 0.0, WINDSOCK_REACH, WINDSOCK_REACH)
      if any(sock.overlaps(lot, w.clearance) for lot in standing):
        return None
      hit = ground.at(x, y)
      if hit is None or hit[1][2] < flattest:
        return None
      return x, y, hit[0]

    found = None
    for side in (f.v1 + w.out, f.v0 - w.out):
      u = start + w.down
      while found is None and u <= f.u1:
        found = stands(u, side)
        u += WINDSOCK_STEP
      if found:
        break
    if found is None:
      raise SceneryError(f"no room for a windsock beside {f.name}: loosen its distance down the field, its distance "
                         f"beyond the edge or its clearance")
    x, y, z = found
    placed.append(Entity({"classname": "misc_windsock",
                          "origin": f"{fmt(round(x, 1))} {fmt(round(y, 1))} {fmt(round(z, 2))}",
                          "angle": fmt(round(math.degrees(f.yaw) % 360, 1))}))
    nearest = min((math.hypot(lot.x - x, lot.y - y) for lot in standing), default=math.inf)
    u = x * math.cos(f.yaw) + y * math.sin(f.yaw)
    reports.append({"name": f.name, "origin": (x, y, z), "down": u - start, "nearest": nearest})
  return placed, reports


def river_sounds(entities, ground: Ground, image, specs: list, spacing: float) -> tuple:
  """Stands a misc_sound along the rivers of the terrain map `image`, its blue channel, for each of `specs`, a dict
  of the entity's keys: one in each square of `spacing` units that holds river, at the river pixel nearest the
  middle of the river's pixels in it, `lift` units over the ground there, which is the water's surface: a sound
  stood on it would be heard as from under the water, which muffles it. A spec's own `spacing`, `shift` and `lift`
  are not keys.
  Returns the entities, and how many each spec made."""
  import numpy as np

  rgb = np.asarray(image.convert("RGB"))
  river = rgb[..., 2] > 127
  h, w = river.shape
  x0, y0, x1, y1 = ground.bounds
  rows, cols = np.nonzero(river)
  xs = x0 + cols / (w - 1) * (x1 - x0)
  ys = y1 - rows / (h - 1) * (y1 - y0)

  placed, counts = [], []
  for spec in specs:
    keys = dict(spec)
    size = float(keys.pop("spacing", spacing))
    shift = float(keys.pop("shift", 0.0))
    lift = float(keys.pop("lift", 0.0))
    cells = {}
    for i in range(len(xs)):
      cells.setdefault((math.floor(xs[i] / size + shift), math.floor(ys[i] / size + shift)), []).append(i)
    count = 0
    for cell in sorted(cells):
      members = cells[cell]
      mx, my = float(np.mean(xs[members])), float(np.mean(ys[members]))
      i = min(members, key=lambda m: (xs[m] - mx) ** 2 + (ys[m] - my) ** 2)
      found = ground.at(float(xs[i]), float(ys[i]))
      if found is None:
        continue
      entity = {"classname": "misc_sound", "origin": f"{fmt(round(float(xs[i]), 1))} {fmt(round(float(ys[i]), 1))} {fmt(round(found[0] + lift, 2))}"}
      entity.update(keys)
      placed.append(Entity(entity))
      count += 1
    counts.append(count)
  return placed, counts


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


def load_terrain(path: str, bounds, city: str = None):
  try:
    import numpy as np
    from PIL import Image
  except ImportError:
    raise SceneryError("buildings need numpy, scipy, scikit-image and Pillow, which are not installed") from None
  image = open_image(path, SceneryError, "the terrain map")
  mask = None
  if city:
    mask = open_image(city, SceneryError, "the city mask").convert("L")
    if mask.size != image.size:
      mask = mask.resize(image.size, Image.NEAREST)
    mask = np.asarray(mask) > 127
  return TerrainMap(np.asarray(image.convert("RGB"), dtype=np.float64) / 255.0, bounds, city=mask)


SCATTER_OPTIONS = ("count", "height", "spacing", "clusters", "cluster_radius", "cluster_at", "mask")
BUILDING_OPTIONS = ("terrain", "setback", "gap", "village_radius", "village_density", "yard_density", "farm_density", "city_density",
                    "weight", "aerodrome_buildings")
AERODROME_OPTIONS = ("aerodrome_radius", "aerodrome_span", "aerodrome_gap", "aerodrome_clearance")
WINDSOCK_OPTIONS = ("windsock_down", "windsock_out", "windsock_clearance")


def parse_args(argv=None):
  p = argparse.ArgumentParser(
    description="Scatter models over a map's ground, and merge other maps into it. Reads a .map and writes it, "
                "so that passes chain through pipes.",
    epilog="The ground is the highest top of the world brushes under each point, skipping brushes of tool "
           "textures only (common/). A --mask covers the ground's extent, top row to +Y; its channels are, by "
           "convention, R roads, G trees and B rivers. Includes are merged before the scatter.")
  p.add_argument("-i", "--input", help="input .map file; standard input if omitted")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")
  p.add_argument("--include", action="append", default=[], metavar="FILE",
                 help="merge this map: its worldspawn keys and brushes into worldspawn, its other entities after "
                      "the map's; repeatable")
  p.add_argument("--scatter", metavar="MODEL", help="scatter misc_models of this model, a path in the game")
  p.add_argument("--count", type=int, help="scatter: how many to place")
  p.add_argument("--height", type=float, nargs=2, metavar=("MIN", "MAX"),
                 help="scatter: the range of their heights, in units; each is scaled from the model's own height")
  p.add_argument("--game", help="scatter: the game data directory holding the model, to read its height")
  p.add_argument("--spacing", type=float, default=0.0,
                 help="scatter: the least distance between two misc_models, these or the map's (default 0)")
  p.add_argument("--max-slope", type=float, default=90.0,
                 help="the steepest ground to stand on, in degrees from level (default 90)")
  p.add_argument("--clusters", type=int, default=0, help="scatter: how many clusters to place at random (default 0)")
  p.add_argument("--cluster-radius", type=float, nargs=2, metavar=("MIN", "MAX"),
                 help="scatter: the range of the random clusters' radii")
  p.add_argument("--cluster-share", type=float, default=1.0,
                 help="scatter: the share of the models placed in clusters, the rest anywhere (default 1)")
  p.add_argument("--cluster-at", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="scatter: a cluster at this point, of this radius, besides the random ones; repeatable")
  p.add_argument("--mask", metavar="IMAGE", help="scatter: a density mask over the ground's extent")
  p.add_argument("--channel", choices=("R", "G", "B"), default="G", help="scatter: the mask's channel (default G)")
  p.add_argument("--buildings", metavar="MANIFEST",
                 help="stand buildings from this manifest along the roads of the --terrain map, facing them, each "
                      "in a hull of clip that aircraft strike")
  p.add_argument("--terrain", metavar="IMAGE",
                 help="buildings: the terrain map over the ground's extent, of roads (R), woods (G) and rivers (B)")
  p.add_argument("--city", metavar="MASK",
                 help="buildings: the city, white inside it, the same size as --terrain; its roads are built up as a village's "
                      "are, from every road edge inside it, and the ground between them is filled with buildings")
  p.add_argument("--hull-span", type=float, default=HULL_SPAN,
                 help="buildings: the longest a hull that neighbouring buildings share may be, or 0 for a hull to each "
                      f"(default {HULL_SPAN:g})")
  p.add_argument("--setback", type=float, help="buildings: from the road's edge to a building's front (default 4)")
  p.add_argument("--gap", type=float, help="buildings: the least distance between two buildings (default 2)")
  p.add_argument("--village-radius", type=float,
                 help="buildings: how far a village reaches from its square or crossroads (default 220)")
  p.add_argument("--village-density", type=float,
                 help="buildings: the share of a village's road frontage that is built on, from 0 to 1 (default 0.85)")
  p.add_argument("--city-density", type=float,
                 help="buildings: the share of the --city's free ground, between its roads, that is built on, from 0 "
                      "to 1 (default 0.3)")
  p.add_argument("--yard-density", type=float,
                 help="buildings: the share of a village's houses with a barn or a shed behind them, across a yard, "
                      "from 0 to 1 (default 0.5)")
  p.add_argument("--farm-density", type=float,
                 help="buildings: farms and barns to a kilometre of each side of the road between villages "
                      "(default 1.5)")
  p.add_argument("--weight", nargs=3, action="append", default=[], metavar=("KIND", "VILLAGE", "COUNTRYSIDE"),
                 help="buildings: how often a kind of building is drawn in a village and in the countryside, over "
                      "the defaults; repeatable")
  p.add_argument("--aerodrome-buildings", type=int, metavar="N",
                 help="buildings: stand N buildings of the manifest's aerodrome kind, such as hangars, at the back of "
                      "each func_aerodrome on the ground, on an arc that opens toward the field, their doors toward "
                      "its middle; the back is behind the field's spawn points (info_aircraft_spawn, which target "
                      "it), which face down it. The aerodrome kind is drawn nowhere else. The arc sits as far forward as the spawn "
                      "points allow")
  p.add_argument("--aerodrome-radius", type=float,
                 help="aerodrome buildings: the arc's radius, in units (default 180: wide enough that the arc's "
                      "ends stand beside the strip the aircraft taxi along, on the field's flanks)")
  p.add_argument("--aerodrome-span", type=float,
                 help="aerodrome buildings: the arc's span, in degrees about the direction of the field's back, "
                      "from the first building to the last (default 140)")
  p.add_argument("--aerodrome-gap", type=float,
                 help="aerodrome buildings: the least distance between two of them (default 8)")
  p.add_argument("--aerodrome-clearance", type=float,
                 help="aerodrome buildings: the least distance from a ground spawn point, and from the strip the "
                      "aircraft taxi out along, which runs from the spawn points down the field across their "
                      "width (default 15)")
  p.add_argument("--aerodrome-windsocks", action="store_true",
                 help="stand a misc_windsock at each aerodrome (func_aerodrome*), at its field's edge on the left of "
                      "the way its ground spawn points face, down the field from them, clear of the buildings and of "
                      "the strip the aircraft take off along; after any buildings this pass stands")
  p.add_argument("--windsock-down", type=float,
                 help="aerodrome windsocks: how far down the field from the spawn points, in units (default 200), "
                      "and further if it may not stand there")
  p.add_argument("--windsock-out", type=float,
                 help="aerodrome windsocks: how far beyond the field's edge (default 12)")
  p.add_argument("--windsock-clearance", type=float,
                 help="aerodrome windsocks: the least distance from a building and from the strip (default 25)")
  p.add_argument("--river-sound", action="append", default=[], metavar="KEY=VALUE...",
                 help="stand a misc_sound along the terrain map's rivers, with these keys, which are separated by spaces "
                      "(sound=ambient/water_2 radius=450, a comma standing for a space); spacing=, shift= and lift= (units over the water) are the pass's own. Repeatable; needs "
                      "--terrain")
  p.add_argument("--river-spacing", type=float, default=300.0,
                 help="river sounds: the side of the squares each of which holds one emitter, in units (default 300)")
  p.add_argument("--keep-out", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="place nothing within R of this point; repeatable")
  p.add_argument("--margin", type=float, default=0.0,
                 help="place nothing within this distance of the ground's edges (default 0)")
  p.add_argument("--seed", type=int, default=0, help="the random seed (default 0)")
  args = p.parse_args(argv)
  if args.scatter and args.buildings:
    p.error("a pass either scatters a model or stands buildings, not both")
  if not args.scatter:
    given = [name for name in SCATTER_OPTIONS if getattr(args, name) not in (None, [], 0, 0.0)]
    if given:
      p.error(f"--{given[0].replace('_', '-')} needs --scatter")
  elif args.count is None:
    p.error("--scatter needs --count")
  elif args.height and not args.game:
    p.error("--height needs --game, to read the model's own height")
  if not args.buildings:
    given = [name for name in BUILDING_OPTIONS
             if getattr(args, name) not in (None, []) and not (name == "terrain" and args.river_sound)]
    if given:
      p.error(f"--{given[0].replace('_', '-')} needs --buildings")
  elif not args.terrain:
    p.error("--buildings needs --terrain, for its roads")
  if args.river_sound and not args.terrain:
    p.error("--river-sound needs --terrain, for its rivers")
  if args.aerodrome_buildings is None:
    given = [name for name in AERODROME_OPTIONS if getattr(args, name) is not None]
    if given:
      p.error(f"--{given[0].replace('_', '-')} needs --aerodrome-buildings")
  if not args.aerodrome_windsocks:
    given = [name for name in WINDSOCK_OPTIONS if getattr(args, name) is not None]
    if given:
      p.error(f"--{given[0].replace('_', '-')} needs --aerodrome-windsocks")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    entities = read_map(args.input)
    if not entities:
      raise SceneryError(f"{args.input or 'the input'} holds no map")
    for path in args.include:
      merged, brushes = include(entities, read_map(path))
      print(f"sceneryfu: merged {merged} entities and {brushes} brushes from {path}", file=sys.stderr)

    # the buildings' pass finds the ground and reads the manifest, which the windsocks' use after it
    ground, manifest = None, []

    if args.scatter:
      s = Scatter(args.scatter, args.count, tuple(args.height) if args.height else None,
                  model_height(args.game, args.scatter) if args.height else 1.0, args.spacing, args.max_slope,
                  args.clusters, tuple(args.cluster_radius) if args.cluster_radius else None, args.cluster_share,
                  [tuple(c) for c in args.cluster_at], [tuple(k) for k in args.keep_out], args.margin,
                  load_image(args.mask, args.channel) if args.mask else None, args.seed)
      placed, centers = scatter(entities, Ground(entities), s)
      entities.extend(placed)
      where = f" in {len(centers)} clusters and alone" if centers else ""
      print(f"sceneryfu: placed {len(placed)} {args.scatter}{where}", file=sys.stderr)

    if args.buildings:
      weights = dict(CATEGORY_WEIGHTS)
      for kind, village, country in args.weight:
        try:
          weights[kind.lower()] = (float(village), float(country))
        except ValueError:
          raise SceneryError(f"--weight {kind} needs two numbers, not {village} {country}") from None
      manifest = load_manifest(args.buildings)
      unweighted = sorted({b.category for b in manifest} - set(weights) - set(LANDMARKS) -
                          ({"aerodrome"} if args.aerodrome_buildings else set()))
      if unweighted:
        print(f"sceneryfu: never drawing {', '.join(unweighted)}, which --weight does not name", file=sys.stderr)
      ground = Ground(entities)
      b = Buildings(manifest, weights=weights, max_slope=args.max_slope, keep_out=[tuple(k) for k in args.keep_out],
                    margin=args.margin, seed=args.seed)
      for name in ("setback", "gap", "village_radius", "village_density", "yard_density", "farm_density", "city_density"):
        if getattr(args, name) is not None:
          setattr(b, name, getattr(args, name))
      if entities[0].classname != "worldspawn":
        raise SceneryError("the map does not begin with its worldspawn, to hold the buildings' hulls")
      terrain = load_terrain(args.terrain, ground.bounds, args.city)
      placed, counts = build(entities, ground, terrain, b)
      entities.extend(placed)
      hangars = []
      if args.aerodrome_buildings:
        a = Aerodromes(args.aerodrome_buildings, max_slope=args.max_slope, seed=args.seed)
        for name in ("radius", "span", "gap", "clearance"):
          if getattr(args, "aerodrome_" + name) is not None:
            setattr(a, name, getattr(args, "aerodrome_" + name))
        hangars, reports = aerodrome_hangars(entities, ground, manifest, a)
        for r in reports:
          print(f"sceneryfu: {r['name']}: stood {r['count']} aerodrome buildings on an arc of {a.radius:g} over "
                f"{a.span:g} degrees; the ground under them departs from the field's level by up to "
                f"{r['off_level']:.1f}, and the rearmost reaches {max(r['past_back'], 0):.1f} past the field's back",
                file=sys.stderr)
        placed += hangars
        entities.extend(hangars)
      by_model = {building.model: building for building in manifest}
      boxes = hulls(placed, by_model, ground, args.hull_span, terrain)
      entities[0].brushes.extend(boxes)
      print(f"sceneryfu: stood {len(placed)} buildings, in {len(boxes)} hulls of clip: {counts['village']} houses and "
            f"{counts['landmarks']} landmarks in {counts['villages']} villages, {counts['city']} filling the "
            f"city, {counts['countryside']} in the countryside, {len(hangars)} at the aerodromes; cleared {counts['cleared']} models from their ground",
            file=sys.stderr)

    if args.aerodrome_windsocks:
      w = Windsocks(max_slope=args.max_slope)
      for name in ("down", "out", "clearance"):
        if getattr(args, "windsock_" + name) is not None:
          setattr(w, name, getattr(args, "windsock_" + name))
      socks, reports = aerodrome_windsocks(entities, ground or Ground(entities), manifest, w)
      entities.extend(socks)
      for r in reports:
        x, y, z = r["origin"]
        near = "no model" if math.isinf(r["nearest"]) else f"{r['nearest']:.0f} from the nearest model"
        print(f"sceneryfu: {r['name']}: stood a windsock at {x:.1f} {y:.1f} {z:.2f}, {r['down']:.0f} down the field "
              f"and {w.out:g} beyond its edge, {near}", file=sys.stderr)

    if args.river_sound:
      specs = []
      for text in args.river_sound:
        spec = {k: v.replace(",", " ") for k, v in (pair.split("=", 1) for pair in text.split() if "=" in pair)}
        if "sound" not in spec:
          raise SceneryError(f"--river-sound \"{text}\" names no sound=")
        specs.append(spec)
      image = open_image(args.terrain, SceneryError, "the terrain map")
      sounds, counts = river_sounds(entities, ground or Ground(entities), image, specs, args.river_spacing)
      entities.extend(sounds)
      for spec, count in zip(specs, counts):
        print(f"sceneryfu: stood {count} misc_sound {spec['sound']} along the rivers", file=sys.stderr)

    write_map(entities, args.output)
  except (SceneryError, MapError, OSError) as e:
    print(f"sceneryfu: {e}", file=sys.stderr)
    return 1
  return 0


if __name__ == "__main__":
  sys.exit(main())
