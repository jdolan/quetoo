"""The docks and works of London's leftover ground by the water, built of buildingfu's set.

Where londonfu has laid its terraces and yards, ground is left that no street reaches. By the water that is dockland: warehouses stand in rows
along the quay with their loading doors to the water, and works, mills, boiler houses and gasholders further from it. Each is a far and a
near model of the set (the list's records name them), and an undrawn solid of its footprint, which aircraft strike.
"""
import math

import buildingfu

MODELS = "models/mapobjects/streets/buildings"
QUAY = 9.0  # the apron between the water and a building's front, in metres
SIDE = 2.5  # the room about a building: two of them leave 5 m, a cart's width, between
ROAD_MARGIN = 5.0  # how far from a painted road's edge a building stands
REACH = 150.0  # how far from the water ground is dockland, where no terrace stands
LEAST = 2500.0  # the least stretch of free ground that a building stands in, in square metres
# what stands at what distance from the water: name -> (from, to, weight)
KINDS = {
  "warehouse": (0.0, 90.0, 0.22),
  "warehouse-red": (0.0, 90.0, 0.22),
  "warehouse-low": (0.0, 110.0, 0.16),
  "warehouse-low-y": (0.0, 110.0, 0.16),
  "goods-shed": (0.0, 120.0, 0.08),
  "mill": (0.0, 160.0, 0.14),
  "factory": (40.0, REACH, 0.30),
  "boiler-house": (60.0, REACH, 0.18),
  "gasholder": (110.0, REACH, 0.05),
  "mill-inland": (60.0, REACH, 0.10),
}
NAMES = {"mill-inland": "mill"}
WORKS = ("boiler-house", "factory", "gasholder", "mill")  # what stands alone on the Thames' south bank west of the bridge
WORKS_GAP = 400.0  # the room about such a work, in metres
NEIGHBOUR = 45.0  # a kind is the less likely the more of it stands within this many metres
CAPS = {"mill": 0.08, "mill-inland": 0.08, "boiler-house": 0.06, "gasholder": 0.03, "goods-shed": 0.08}  # the most of what stands that a kind may be, of all

catalog = None


def models():
  """The far and near model of each kind of building: their names in the list, its rectangles' box, the rectangles, and its height."""
  global catalog
  if catalog is None:
    catalog = {}
    for name, build in buildingfu.BUILDINGS.items():
      far, near, rects = build()
      x0 = min(r[0] for r in rects)
      y0 = min(r[1] for r in rects)
      x1 = max(r[2] for r in rects)
      y1 = max(r[3] for r in rects)
      top = max(p[2] for corners, _, _ in far.faces for p in corners)
      triangles = sum(len(c) - 2 for mesh in (far, near) for c, _, _ in mesh.faces)
      catalog[name] = {"far": f"{MODELS}/{name}_far.obj", "near": f"{MODELS}/{name}_near.obj", "box": (x0, y0, x1, y1), "rects": rects, "top": top,
                       "triangles": triangles}
  return catalog


def model_names():
  """Every path that the list must name for the set, far then near, in a fixed order."""
  kinds = models()
  return [kinds[name][way] for name in sorted(kinds) for way in ("far", "near")]


def water_fields(terrain, span):
  """The distance to the water in metres, and the unit vector toward the nearest of it, each smoothed, over the terrain map's pixels; `span` is the map's width in metres."""
  import numpy as np
  from scipy import ndimage
  water = terrain[..., 2] > 127
  metres = span / (terrain.shape[1] - 1)
  distance, indices = ndimage.distance_transform_edt(~water, return_indices=True)
  rows, cols = np.indices(water.shape)
  dx = (indices[1] - cols).astype(np.float32)
  dy = -(indices[0] - rows).astype(np.float32)  # the image's rows run south
  length = np.maximum(np.hypot(dx, dy), 1e-6)
  sigma = 20.0 / metres
  ux = ndimage.gaussian_filter(dx / length, sigma)
  uy = ndimage.gaussian_filter(dy / length, sigma)
  return (distance * metres).astype(np.float32), ux, uy


def turn_of(wx, wy):
  """The turn, in 65536ths of a circle, that lays a building, whose front is toward its y's minus and whose length runs along x, with its front toward (wx, wy)."""
  way = math.atan2(wx, -wy)
  return way, int(round(way / (2 * math.pi) * 65536)) % 65536


def zone(grid, fields, square, works=None):
  """The cells of `grid` within REACH of the water and within `square`: where no terrace stands, that the docks may."""
  import numpy as np
  distance = grid.field(fields[0])
  rows, cols = np.indices(grid.blocked.shape)
  x = grid.x0 + (cols + 0.5)
  y = grid.y1 - (rows + 0.5)
  clear = (distance <= REACH) if works is None else (distance <= REACH) & (grid.field(works) < 0.5)
  return clear & (x >= square[0]) & (x < square[2]) & (y >= square[1]) & (y < square[3])


def stand(grid, ground, rng, fields, square, strips=(), roads=None, works=None):
  """Docks and works in the free ground of `grid` within `square` (x0, y0, x1, y1): a list of (kind, x, y, z, turn, way, corners of each rectangle)."""
  import numpy as np
  from scipy import ndimage
  distance, ux, uy = (grid.field(f) for f in fields)
  before = grid.blocked.copy()
  grid.blocked &= ~grid.soft  # the docks stand where the city's mask ends, as a quay does: its edge is no reason to keep them off
  view = grid.blocked.copy()
  for a, b, half in strips:
    grid.bar_strip(a, b, half)
  if roads is not None:  # the painted roads, and a margin about them of ROAD_MARGIN metres
    grid.blocked |= ndimage.binary_dilation(grid.field(roads) > 0.5, iterations=int(ROAD_MARGIN))
  single = grid.field(works) >= 0.5 if works is not None else np.zeros(grid.blocked.shape, bool)
  rows, cols = np.indices(grid.blocked.shape)
  x = grid.x0 + (cols + 0.5) * 1.0
  y = grid.y1 - (rows + 0.5) * 1.0
  inside = (x >= square[0]) & (x < square[2]) & (y >= square[1]) & (y < square[3])
  free = ~grid.blocked & inside & (distance <= REACH)
  labels, count = ndimage.label(free)
  sizes = np.bincount(labels.ravel())
  eligible = np.isin(labels, np.nonzero(sizes >= LEAST)[0]) & (labels > 0)
  kinds = models()
  out = []
  counts = {}
  placed = []
  candidates = np.argwhere(eligible[::3, ::3]) * 3
  order = np.argsort(distance[candidates[:, 0], candidates[:, 1]] + np.array([rng.random() * 6 for _ in range(len(candidates))]))
  for i, j in candidates[order]:
    if grid.blocked[i, j]:
      continue
    d = float(distance[i, j])
    wx, wy = float(ux[i, j]), float(uy[i, j])
    norm = math.hypot(wx, wy)
    if norm < 0.3:
      continue
    wx, wy = wx / norm, wy / norm
    px, py = x[i, j], y[i, j]
    alone = bool(single[i, j])
    if alone and any(abs(nx - px) < WORKS_GAP and abs(ny - py) < WORKS_GAP for nx, ny, _ in placed):
      continue
    pool = [(name, weight) for name, (lo, hi, weight) in KINDS.items() if lo <= d <= hi and (not alone or NAMES.get(name, name) in WORKS)]
    if not pool:
      continue
    for _ in range(3):
      near = [k for (nx, ny, k) in placed if abs(nx - px) < NEIGHBOUR and abs(ny - py) < NEIGHBOUR]
      name = rng.choices([n for n, _ in pool], [w * 0.2 ** near.count(NAMES.get(n, n)) for n, w in pool])[0]
      made = counts.get(NAMES.get(name, name), 0)
      if made > CAPS.get(name, 1.0) * (len(out) + 6):
        continue
      kind = kinds[NAMES.get(name, name)]
      way, turn = turn_of(wx, wy)
      ex, ey = math.cos(way), math.sin(way)
      fx, fy = -math.sin(way), math.cos(way)
      bx0, by0, bx1, by1 = kind["box"]
      cx, cy = (bx0 + bx1) / 2, (by0 + by1) / 2
      ox, oy = px - (ex * cx + fx * cy), py - (ey * cx + fy * cy)  # where the model's origin stands

      def world(u, w):
        return (ox + ex * u + fx * w, oy + ey * u + fy * w)
      start = world(bx0 - SIDE, by0 - SIDE)
      length, depth = bx1 - bx0 + 2 * SIDE, by1 - by0 + 2 * SIDE
      cells = grid.points(start, (ex, ey), (fx, fy), length, depth, 0.3, 0.8)
      if cells is None or grid.blocked[cells].any():
        continue
      if not eligible[cells].all():
        continue
      front = grid.points(world(bx0, by0), (ex, ey), (fx, fy), bx1 - bx0, by1 - by0, 0.3, 0.8)
      if front is None or distance[front].min() < QUAY:
        continue
      corners = [world(bx0, by0), world(bx1, by0), world(bx1, by1), world(bx0, by1)]
      low = ground.lowest(corners)
      if low is None:
        continue
      grid.take(start, (ex, ey), (fx, fy), length, depth)
      rects = [[world(r[0], r[1]), world(r[2], r[1]), world(r[2], r[3]), world(r[0], r[3])] for r in kind["rects"]]
      out.append((NAMES.get(name, name), ox, oy, low, turn, way, rects))
      placed.append((px, py, NAMES.get(name, name)))
      counts[NAMES.get(name, name)] = counts.get(NAMES.get(name, name), 0) + 1
      break
  grid.blocked = before | (grid.blocked & ~view)  # the city's own edge blocks again, and what the docks took and barred stays taken
  return out


def class_water(terrain, span, config):
  """The water that counts, as (mask, labels, the Thames' label, the pixels' size in metres): the largest water (the Thames), the bodies of at least `min_area`
  square metres within `near` metres of it, and those farther off that are east of `east_of`, but for those within `park` metres of a point in `parks`."""
  import math
  import numpy as np
  from scipy import ndimage
  height, width = terrain.shape[:2]
  metres = span / (width - 1)
  water = terrain[..., 2] > 127
  labels, count = ndimage.label(water)
  sizes = np.bincount(labels.ravel()) * metres * metres
  sizes[0] = 0
  thames = int(np.argmax(sizes))
  near = ndimage.distance_transform_edt(labels != thames) * metres
  objects = ndimage.find_objects(labels)
  member = np.zeros(count + 1, bool)
  member[thames] = True
  for k in range(1, count + 1):
    if k == thames or sizes[k] < config["min_area"]:
      continue
    sl = objects[k - 1]
    cx = (sl[1].start + sl[1].stop) / 2 * metres - span / 2
    cy = span / 2 - (sl[0].start + sl[0].stop) / 2 * metres
    if any(math.hypot(cx - px, cy - py) < config["park"] for px, py in config["parks"]):
      continue
    member[k] = near[labels == k].min() < config["near"] or cx > config["east_of"]
  return member[labels] & water, labels, thames, metres


def dock_class(terrain, span, config):
  """What counts as dock water, and where docks may stand, from a map's docks config (a dict): the fields of the distance to the class water (see
  `class_water`), the unit vectors toward it, and an image of the ground where only single works may stand.

  Landmarks' grounds (`margins`, in metres, by name and a `default`) are kept clear, and so is everything west of `bridge`, but for the Thames'
  south bank, where only single works stand, one to each `works_gap` metres."""
  import numpy as np
  height, width = terrain.shape[:2]
  klass, labels, thames, metres = class_water(terrain, span, config)
  xs = (np.arange(width) * metres - span / 2)[None, :]
  ys = (span / 2 - np.arange(height) * metres)[:, None]
  off = np.zeros(klass.shape, bool)
  for name, at in config["landmarks"]:
    off |= np.hypot(xs - at[0], ys - at[1]) < config["margins"].get(name, config["margins"]["default"])
  west = xs < config["bridge"]
  middle = np.zeros(width)
  for c in range(width):
    rows = np.nonzero(labels[:, c] == thames)[0]
    middle[c] = (rows.min() + rows.max()) / 2 if len(rows) else height / 2
  south = np.arange(height)[:, None] > middle[None, :]
  works = west & south & ~off
  distance, ux, uy = water_fields(np.where(klass[..., None], terrain, 0).astype(terrain.dtype), span)
  distance = np.where(off | (west & ~works), 1e6, distance).astype(np.float32)
  return distance, ux, uy, works.astype(np.float32)


def read_class(path):
  """A map's docks config, the JSON at `path`, with its landmarks read from the file it names beside it."""
  import json
  import os
  with open(path) as f:
    config = json.load(f)
  with open(os.path.join(os.path.dirname(os.path.abspath(path)), config["landmarks"])) as f:
    config["landmarks"] = [(l["name"], l["at"]) for l in json.load(f)]
  return config
