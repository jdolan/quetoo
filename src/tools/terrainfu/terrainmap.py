"""Make a terrain map for a heightmap: an RGB overlay of roads (R), woods (G) and rivers (B).

The terrain map covers the same extent as the heightmap, with its top row to the north and the centers
of its corner pixels on the terrain's corners, so that `terrainfu ground` colours the ground by it and sceneryfu
plants trees by its green.

- Rivers run where water gathers, and down every ravine from its head. Water drains from every point to
  the edge, out of a hollow along its floor and over its lowest lip, and the cells that drain enough of the
  land are the rivers, wider as they gather more; on a ravine's floor, a little is enough.
- Roads join a few villages on gentle ground, by the paths of least effort: they climb as little as
  they can and cross rivers rarely.
- Woods are patches of irregular outline, placed after the roads and avoiding them and the rivers. Elsewhere green holds a low
  density, for trees standing alone in the fields.

Each channel's value is a density from 0 to 1. Reading and writing the images needs Pillow, and the
rest numpy, scipy and scikit-image, as quetoo's other image tools do.
"""

import heapq
import math
import sys

import numpy as np

from toolcommon import open_image

PRESETS = {
  # the rolling, wooded farmland of the Western Front, as in cappy
  "farmland": {
    "seed": 1916,
    "rivers_area": 20e6,  # the land a river drains, in square units, before it shows
    "river_width": (24, 32),  # its width, in units, where it shows and at its widest
    "ravine_depth": 120,  # how far a ravine's floor lies below the ground within ravine_reach of it, in units
    "ravine_reach": 600,
    "ravine_area": 0.2e6,  # the land a river drains before it shows on a ravine's floor
    # above that, toward its head, the river climbs on up the floor while the ravine is still this deep, its
    # floor no steeper than this many degrees, and it is half this far from a divide or more, so that two
    # rivers that drain away from one either side of it rise at least this far apart
    "ravine_head_depth": 90,
    "ravine_climb": 7,
    "divide_gap": 100,
    "hollow_depth": 100,  # the deepest hollow, in units below its lip, that a river runs on through
    "tributary_length": 1000,  # the least length, in units, of a river that joins another
    "villages": 6,
    "village_spacing": 3000,
    "village_slope": 6,  # degrees
    "village_radius": 40,
    "road_width": 9,
    "roads_off_map": 3,
    "woods": 30,
    "wood_radius": (100, 400),
    "wood_ruggedness": 0.5,
    "lone_trees": 3 / 255,  # the green between the woods
  },
}

WORK = 512  # the cells across which roads are found

# the most cells across which rivers are found, finer than the roads, so that a river keeps to the floor of
# its valley: a heightmap's own pixels, if it has fewer
RIVER_WORK = 1024


class TerrainMapError(ValueError):
  pass


def load_heights(path: str):
  """Reads a grayscale heightmap as an array of heights from 0 to 1, its first row to the north."""
  image = open_image(path, TerrainMapError, "heightmap")
  if image.mode in ("I;16", "I;16L", "I;16B", "I;16N", "I"):
    return np.asarray(image, dtype=np.float64) / 65535.0
  return np.asarray(image.convert("L"), dtype=np.float64) / 255.0


def resample(heights, pixels: int):
  """The heights at `pixels` across, keeping the corner pixels' centers on the corners."""
  from scipy.ndimage import zoom
  h, w = heights.shape
  return zoom(heights, (pixels / h, pixels / w), order=1, grid_mode=False, mode="nearest")


def slopes(z, cell):
  """The slope of the ground at each cell, in degrees."""
  gy, gx = np.gradient(z, cell[1], cell[0])
  return np.degrees(np.arctan(np.hypot(gx, gy)))


def flood(z, outlets):
  """Floods the ground from its `outlets`, the lowest cell next, and returns, for each cell, the cell the flood
  reached it from (-1 at an outlet), and the cells in the order the flood reached them."""
  n, m = z.shape
  flat = z.ravel()
  receiver = np.full(n * m, -1, dtype=np.int64)
  visited = np.zeros(n * m, dtype=bool)
  heap = [(flat[idx], idx) for idx in outlets]
  heapq.heapify(heap)
  visited[outlets] = True
  order = []
  neighbours = [(-1, -1), (-1, 0), (-1, 1), (0, -1), (0, 1), (1, -1), (1, 0), (1, 1)]
  while heap:
    _, idx = heapq.heappop(heap)
    order.append(idx)
    i, j = divmod(idx, m)
    for di, dj in neighbours:
      a, b = i + di, j + dj
      if 0 <= a < n and 0 <= b < m:
        k = a * m + b
        if not visited[k]:
          visited[k] = True
          receiver[k] = idx
          heapq.heappush(heap, (flat[k], k))
  return receiver, order


def drainage(z, deepest=math.inf):
  """For each cell, the cell it drains into (-1 at an outlet) and how many cells drain through it.

  The ground is flooded from its edges, and each cell drains into the one the flood reached it from. Water
  leaves a hollow by the least-cost path, along its floor and over its lowest lip, and so a river keeps to
  the floor of a valley that rises and falls. Filling the hollow instead would send it across the flat in a
  straight line from the lip, along a side of the valley as often as not. A hollow deeper than `deepest`
  below its lip is an outlet, as the edges are: it would be a lake, and the rivers that run into it end there
  rather than climbing out over a lip far above them."""
  n, m = z.shape
  edges = [idx for idx in range(n * m) if idx // m in (0, n - 1) or idx % m in (0, m - 1)]
  receiver, order = flood(z, edges)
  if deepest < math.inf:
    from scipy.ndimage import label, minimum, minimum_position
    # the height of the lip that each cell's water leaves over, and the hollows below their lips
    flat, lip = z.ravel(), z.ravel().copy()
    for idx in order:
      if receiver[idx] >= 0:
        lip[idx] = max(lip[idx], lip[receiver[idx]])
    lip = lip.reshape(z.shape)
    hollows, count = label(lip > z, structure=np.ones((3, 3)))
    if count:
      index = np.arange(1, count + 1)
      floors = minimum_position(z, hollows, index)
      deep = [r * m + c for (r, c), low in zip(floors, minimum(z, hollows, index)) if lip[r, c] - low > deepest]
      receiver, order = flood(z, edges + deep)
  area = np.ones(n * m)
  for idx in reversed(order):
    if receiver[idx] >= 0:
      area[receiver[idx]] += area[idx]
  return receiver, area


def chaikin(points, rounds: int = 2):
  """Smooths a polyline of grid cells, keeping its ends: a running mean takes out the cells' steps, and
  Chaikin's corner cutting rounds what is left."""
  if len(points) > 4:
    xs, ys = np.array(points, dtype=float).T
    kernel = np.ones(5) / 5
    xs = np.concatenate([xs[:2], np.convolve(xs, kernel, "valid"), xs[-2:]])
    ys = np.concatenate([ys[:2], np.convolve(ys, kernel, "valid"), ys[-2:]])
    points = list(zip(xs, ys))
  for _ in range(rounds):
    if len(points) < 3:
      return points
    out = [points[0]]
    for (x0, y0), (x1, y1) in zip(points, points[1:]):
      out += [(0.75 * x0 + 0.25 * x1, 0.75 * y0 + 0.25 * y1), (0.25 * x0 + 0.75 * x1, 0.25 * y0 + 0.75 * y1)]
    out.append(points[-1])
    points = out
  return points


def ravines(z, cell, reach):
  """How far the ground lies below the ground within `reach` of it each way: deep, at a ravine's floor and its
  lower sides."""
  from scipy.ndimage import grey_closing
  size = (2 * max(1, round(reach / cell[1])) + 1, 2 * max(1, round(reach / cell[0])) + 1)
  return grey_closing(z, size=size) - z


def divides(receiver, shape):
  """Where the ground drains to one outlet, beside ground that drains to another."""
  outlet = np.where(receiver >= 0, receiver, np.arange(receiver.size))
  while True:
    further = outlet[outlet]
    if np.array_equal(further, outlet):
      break
    outlet = further
  outlet = outlet.reshape(shape)
  out = np.zeros(shape, dtype=bool)
  for a, b in ((np.s_[:, 1:], np.s_[:, :-1]), (np.s_[1:, :], np.s_[:-1, :]), (np.s_[1:, 1:], np.s_[:-1, :-1]),
               (np.s_[1:, :-1], np.s_[:-1, 1:])):
    differ = outlet[a] != outlet[b]
    out[a] |= differ
    out[b] |= differ
  return out


def climb(path, receiver, z, cell, deep, ok, steepest):
  """A river's `path` of cells, and before its source the way on up: into the cell that drains into the source
  and lies the deepest, by `deep`, and on, while that cell is `ok` to climb and the way rises to it no more
  steeply than `steepest` degrees."""
  n, m = z.shape
  rise = math.tan(math.radians(steepest))
  (j, i), above = path[0], []
  while True:
    ups = [(a, b) for a in range(max(i - 1, 0), min(i + 2, n)) for b in range(max(j - 1, 0), min(j + 2, m))
           if receiver[a * m + b] == i * m + j]
    if not ups:
      break
    a, b = max(ups, key=lambda c: deep[c])
    if not ok[a, b] or z[a, b] - z[i, j] > rise * math.hypot((b - j) * cell[0], (a - i) * cell[1]):
      break
    i, j = a, b
    above.append((j, i))
  return above[::-1] + list(path)


def rivers(receiver, area, cell, threshold, m, ravine=None, shortest=0.0):
  """The rivers as polylines of cells `cell` units across, from their sources to the edge or to a bigger
  river, each with the area it drains at its mouth. A cell that drains `threshold` of the land is a river's,
  and so is any `ravine` cell. Where rivers meet, the one with the longer course above the junction goes on,
  and the other ends there, a tributary, which is a gully down a valley's side if it is under `shortest`
  long, and is left out."""
  big = area * cell[0] * cell[1] >= threshold
  if ravine is not None:
    big |= ravine.ravel()
  # a source is a river cell that no other river cell drains into
  fed = np.zeros(len(area), dtype=bool)
  for idx in np.nonzero(big)[0]:
    r = receiver[idx]
    if r >= 0 and big[r]:
      fed[r] = True
  sources = [idx for idx in np.nonzero(big & ~fed)[0]]
  sources.sort(key=lambda idx: -area[idx])

  # every cell a river runs through on its way to the edge; then, upstream cells first, since a cell drains
  # more than any above it, the longest course of river down to each, and the cell it comes down through
  wet = np.zeros(len(area), dtype=bool)
  for idx in sources:
    while idx >= 0 and not wet[idx]:
      wet[idx] = True
      idx = receiver[idx]
  cells = np.nonzero(wet)[0]
  above, main = np.zeros(len(area)), np.full(len(area), -1)

  def step(a, b):
    return math.hypot((a % m - b % m) * cell[0], (a // m - b // m) * cell[1])

  for idx in cells[np.argsort(area[cells], kind="stable")]:
    r = receiver[idx]
    if r >= 0 and above[idx] + step(idx, r) > above[r]:
      above[r], main[r] = above[idx] + step(idx, r), idx

  out = []
  for idx in sources:
    path = [idx]
    while receiver[idx] >= 0 and main[receiver[idx]] == idx:
      idx = receiver[idx]
      path.append(idx)
    if receiver[idx] >= 0:
      if above[idx] + step(idx, receiver[idx]) < shortest:
        continue
      path.append(receiver[idx])
    if len(path) > 1:
      out.append(([(p % m, p // m) for p in path], [area[p] for p in path]))
  return out


def disk_spaced(rng, candidates, count, spacing):
  """Up to `count` of the candidates, picked at random, no two nearer than `spacing`."""
  picked = []
  for k in rng.permutation(len(candidates)):
    p = candidates[k]
    if all(math.dist(p, q) >= spacing for q in picked):
      picked.append(p)
      if len(picked) == count:
        break
  return picked


def roads(cost, villages, rng, off_map):
  """Polylines of work cells joining the villages, as a spanning tree of least-cost paths, with a few
  roads on to the edges of the map."""
  from skimage.graph import MCP_Geometric
  n, m = cost.shape
  paths, links = {}, []
  for a, va in enumerate(villages):
    mcp = MCP_Geometric(cost)
    costs, _ = mcp.find_costs([va[::-1]])
    for b in range(a + 1, len(villages)):
      vb = villages[b]
      links.append((costs[vb[1], vb[0]], a, b))
      paths[(a, b)] = [(c, r) for r, c in mcp.traceback(vb[::-1])]

  # Kruskal's spanning tree, joining the cheapest links that join two unjoined groups
  group = list(range(len(villages)))

  def root(k):
    while group[k] != k:
      k = group[k]
    return k

  out = []
  for _, a, b in sorted(links):
    if root(a) != root(b):
      group[root(a)] = root(b)
      out.append(paths[(a, b)])

  # a road off the map heads for the nearest edge, rather than wandering along one
  for v in rng.choice(len(villages), size=min(off_map, len(villages)), replace=False):
    x, y = villages[v]
    end = min(((y, 0), (y, m - 1), (0, x), (n - 1, x)), key=lambda e: abs(e[0] - y) + abs(e[1] - x))
    mcp = MCP_Geometric(cost)
    mcp.find_costs([(y, x)])
    out.append([(c, r) for r, c in mcp.traceback(end)])
  return out


def smooth_noise(rng, shape, sigma):
  """Gaussian-filtered noise from about -1 to 1, with features about `sigma` cells across."""
  from scipy.ndimage import gaussian_filter
  field = gaussian_filter(rng.standard_normal(shape), sigma, mode="wrap")
  return field / (3 * field.std())


def overlay(heights, size, z_range, pixels, preset, seed, woods_at=(), lakes=(), river_width=None,
            city=None, city_block=150.0, city_angle=0.0, city_out=None, river_lines=()):
  """The terrain map, an array of `pixels` square by 3 channels of densities from 0 to 1."""
  from PIL import Image, ImageDraw
  rng = np.random.default_rng(seed)
  sx, sy = size
  lo, hi = z_range

  z = lo + (hi - lo) * resample(heights, WORK)
  cell = (sx / (WORK - 1), sy / (WORK - 1))
  slope = slopes(z, cell)
  to_pixels = (pixels - 1) / (WORK - 1)
  unit = (pixels - 1) / sx  # pixels per unit

  def pixel(x, y):
    return (x + sx / 2) / sx * (pixels - 1), (sy / 2 - y) / sy * (pixels - 1)

  # lines are drawn at twice the size and reduced, which smooths their edges
  def canvas():
    return Image.new("F", (2 * pixels, 2 * pixels), 0.0)

  def reduce(image):
    return np.asarray(image.reduce(2))

  # rivers, wider as they drain more, down every ravine and wherever enough water gathers
  fine = min(max(heights.shape), RIVER_WORK)
  zf = lo + (hi - lo) * resample(heights, fine)
  fcell = (sx / (fine - 1), sy / (fine - 1))
  receiver, area = drainage(zf, preset["hollow_depth"])
  deep = ravines(zf, fcell, preset["ravine_reach"])
  floor = (deep >= preset["ravine_depth"]) & (area.reshape(fine, fine) * fcell[0] * fcell[1] >= preset["ravine_area"])
  # toward its head a ravine's floor drains too little to make a river, which climbs on up it instead, along
  # its deepest cells, until the ravine grows shallow, or its floor steep, as it is at the head, or it nears
  # a divide: two rivers draining away from one would be one body of water, which could not fall both ways
  from scipy.ndimage import distance_transform_edt
  near_divide = distance_transform_edt(~divides(receiver, zf.shape), sampling=(fcell[1], fcell[0]))
  ok = (deep >= preset["ravine_head_depth"]) & (near_divide >= preset["divide_gap"] / 2)
  blue = canvas()
  draw = ImageDraw.Draw(blue)
  w0, w1 = river_width if river_width else preset["river_width"]
  largest = area.max() * fcell[0] * fcell[1]
  river_cells = np.zeros((WORK, WORK), dtype=bool)
  scale = (pixels - 1) / (fine - 1)
  for path, drained in rivers(receiver, area, fcell, preset["rivers_area"], fine, floor, preset["tributary_length"]):
    if floor[path[0][1], path[0][0]]:
      path = climb(path, receiver, zf, fcell, deep, ok, preset["ravine_climb"])
    points = chaikin([(2 * x * scale, 2 * y * scale) for x, y in path])
    share = math.sqrt(max(drained[-1] * fcell[0] * fcell[1] - preset["rivers_area"], 0.0) /
                      max(largest - preset["rivers_area"], 1.0))
    draw.line(points, fill=1.0, width=max(1, round(2 * (w0 + (w1 - w0) * share) * unit)), joint="curve")
    # a river's cells are a step apart on the finer grid, and further apart on the work grid when the
    # heightmap is coarser, so each step is walked, or a road could slip between two of them
    to_work = (WORK - 1) / (fine - 1)
    for (x0, y0), (x1, y1) in zip(path, path[1:] or path):
      steps = max(1, math.ceil(max(abs(x1 - x0), abs(y1 - y0)) * to_work))
      for k in range(steps + 1):
        t = k / steps
        river_cells[round((y0 + (y1 - y0) * t) * to_work), round((x0 + (x1 - x0) * t) * to_work)] = True

  # rivers drawn as they are asked for, each a polyline from (w0, w1, [(x, y), ...]) whose width tapers from w0 at its
  # head to w1 at its mouth; they are water, and the cells they run through are river cells, as the traced rivers' are
  for w0, w1, line in river_lines:
    lengths = [0.0]
    for (ax, ay), (bx, by) in zip(line, line[1:]):
      lengths.append(lengths[-1] + math.hypot(bx - ax, by - ay))
    total = lengths[-1] or 1.0
    samples = []
    for k in range(int(total // 10) + 2):
      d = min(total, k * 10.0)
      seg = max(1, next(i for i in range(1, len(lengths)) if lengths[i] >= d))
      t = (d - lengths[seg - 1]) / max(lengths[seg] - lengths[seg - 1], 1e-9)
      x = line[seg - 1][0] + (line[seg][0] - line[seg - 1][0]) * t
      y = line[seg - 1][1] + (line[seg][1] - line[seg - 1][1]) * t
      samples.append((x, y, w0 + (w1 - w0) * (d / total)))
    for (x0, y0, wa), (x1, y1, wb) in zip(samples, samples[1:]):
      p0, p1 = pixel(x0, y0), pixel(x1, y1)
      draw.line([2 * p0[0], 2 * p0[1], 2 * p1[0], 2 * p1[1]], fill=1.0, width=max(1, round(2 * (wa + wb) / 2 * unit)))
    for x, y, w in samples:
      px, py = pixel(x, y)
      r = max(1.0, w * unit)
      draw.ellipse((2 * px - r, 2 * py - r, 2 * px + r, 2 * py + r), fill=1.0)
      river_cells[round((sy / 2 - y) / sy * (WORK - 1)), round((x + sx / 2) / sx * (WORK - 1))] = True

  # lakes, each an ellipse of water in the blue, which brushes plans and fills as a flat pond
  for x, y, rx, ry in lakes:
    px, py = pixel(x, y)
    draw.ellipse((2 * px - 2 * rx * unit, 2 * py - 2 * ry * unit, 2 * px + 2 * rx * unit, 2 * py + 2 * ry * unit), fill=1.0)

  # villages on gentle ground, away from the rivers and the edges, joined by roads
  near_river = distance_transform_edt(~river_cells) * cell[0]
  margin = int(1000 / cell[0])
  gentle = (slope < preset["village_slope"]) & (near_river > 150)
  gentle[:margin, :] = gentle[-margin:, :] = gentle[:, :margin] = gentle[:, -margin:] = False
  candidates = [(int(c), int(r)) for r, c in zip(*np.nonzero(gentle))]
  villages = disk_spaced(rng, candidates, preset["villages"], preset["village_spacing"] / cell[0])

  red = canvas()
  draw = ImageDraw.Draw(red)
  if city:
    # the city's centre is a village too, so the roads of the network join it: a spanning tree, with no stub
    # villages are cells of the work grid, so the centre goes there too
    cell_x = (city[0] + sx / 2) / sx * (WORK - 1)
    cell_y = (sy / 2 - city[1]) / sy * (WORK - 1)
    villages = list(villages) + [(int(round(cell_x)), int(round(cell_y)))]
  if len(villages) >= 2:
    cost = 1.0 + 4.0 * (slope / 10.0) ** 2 + 40.0 * river_cells
    for path in roads(cost, villages, rng, preset["roads_off_map"]):
      points = chaikin([(2 * x * to_pixels, 2 * y * to_pixels) for x, y in path], 3)
      draw.line(points, fill=1.0, width=max(1, round(2 * preset["road_width"] * unit)), joint="curve")
  city_layer = None
  city_parks = []
  if city:
    # a walled town, drawn as the out-of-town roads are: coarse polylines, smoothed by chaikin, at the same width.
    # The wall hugs the river where it runs near; a square stands at the centre; radial streets run from it to the
    # wall, and lanes wander round it and break. Parks inside the wall are ringed by roads. Streets stay inside the
    # wall and off the water, bar two bridges. The town's streets are drawn to a layer of their own, merged below.
    from scipy.ndimage import binary_dilation
    cx, cy, cr = city
    city_angle_rad = math.radians(city_angle)
    city_layer = canvas()
    cdraw = ImageDraw.Draw(city_layer)
    phases = [(k, rng.uniform(0, 2 * math.pi), rng.uniform(0.1, 0.2) / k) for k in (2, 3, 5, 7)]
    bins = 360

    def lumps(a):
      return sum(amp * math.sin(k * a + ph) for k, ph, amp in phases)

    blue_arr = np.asarray(blue)
    ry, rx = np.nonzero(blue_arr > 0.5)
    wx = (rx / 2.0) / (pixels - 1) * sx - sx / 2
    wy = sy / 2 - (ry / 2.0) / (pixels - 1) * sy
    near = np.hypot(wx - cx, wy - cy) < 2.0 * cr
    wx, wy = wx[near], wy[near]
    angle = (np.arctan2(wy - cy, wx - cx) - city_angle_rad) % (2 * math.pi)
    dist = np.hypot(wx - cx, wy - cy)
    nearest = np.full(bins, np.inf)
    bin_of = (angle / (2 * math.pi) * bins).astype(int) % bins
    np.minimum.at(nearest, bin_of, dist)

    table = np.zeros(bins)
    for i in range(bins):
      a = 2 * math.pi * i / bins
      table[i] = cr * (1 + lumps(a))
      if np.isfinite(nearest[i]) and abs(nearest[i] - table[i]) < 500 and nearest[i] > 0.5 * cr:
        table[i] = nearest[i] + 70  # hug the bank, just outside the water
    table = np.array([np.mean([table[(i + k) % bins] for k in range(-2, 3)]) for i in range(bins)])

    def wall(a):
      return table[int((a % (2 * math.pi)) / (2 * math.pi) * bins) % bins]

    def point(a, r):
      return cx + r * math.cos(a + city_angle_rad), cy + r * math.sin(a + city_angle_rad)

    def canvas_points(points):
      out = []
      for x, y in points:
        px, py = pixel(x, y)
        out.append((2 * px, 2 * py))
      return out

    road = max(1, round(2 * preset["road_width"] * unit))  # the width of the roads out of town

    def street(points):
      cdraw.line(chaikin(canvas_points(points), 3), fill=1.0, width=road, joint="curve")

    # the town's wall, as a polygon for the town mask
    wall_pts = [point(a, wall(a)) for a in np.linspace(0, 2 * math.pi, 73)[:-1]]
    if city_out is not None:
      town_img = canvas()
      ImageDraw.Draw(town_img).polygon(canvas_points(wall_pts), fill=1.0)
      city_out.append(np.asarray(town_img.reduce(2)))

    bridges = []
    inside = np.hypot(wx - cx, wy - cy) < 0.95 * np.array([wall(a) for a in angle]) if len(wx) else np.array([], bool)
    cands = np.column_stack([wx[inside], wy[inside]]) if inside.any() else np.zeros((0, 2))
    if len(cands):
      first = cands[np.argmin(np.hypot(cands[:, 0] - cx, cands[:, 1] - cy))]
      far = cands[np.argmax(np.hypot(cands[:, 0] - first[0], cands[:, 1] - first[1]))]
      bridges = [first, far] if np.hypot(*(far - first)) > 600 else [first]
    bridge_angles = [(math.atan2(by - cy, bx - cx) - city_angle_rad) % (2 * math.pi) for bx, by in bridges]

    gates = list(bridge_angles) + [rng.uniform(0, 2 * math.pi) for _ in range(4 - len(bridge_angles))]

    def at_gate(a):
      return any(abs((a - g + math.pi) % (2 * math.pi) - math.pi) < math.radians(6) for g in gates)

    run = []
    for a in np.linspace(0, 2 * math.pi, 73):
      if at_gate(a):
        if len(run) > 1:
          street(run)
        run = []
      else:
        run.append(point(a, wall(a)))
    if len(run) > 1:
      street(run)

    street([point(a, 90.0) for a in np.linspace(0, 2 * math.pi, 13)])

    # parks: a few woods inside the wall, each ringed by a road, which the streets go round rather than through
    for _ in range(int(rng.integers(2, 4))):
      for _try in range(50):
        a = rng.uniform(0, 2 * math.pi)
        d = rng.uniform(600.0, 0.6 * wall(a))
        pr = rng.uniform(150.0, 230.0)
        x, y = point(a, d)
        if math.hypot(x - cx, y - cy) > 500 and all(math.hypot(x - px_, y - py_) > pr + pr2 + 200 for px_, py_, pr2 in city_parks):
          city_parks.append((x, y, pr))
          break
    for x, y, pr in city_parks:
      street([(x + 1.2 * pr * math.cos(a), y + 1.2 * pr * math.sin(a)) for a in np.linspace(0, 2 * math.pi, 13)])

    spokes = int(rng.integers(12, 17))
    for k in range(spokes):
      a0 = 2 * math.pi * (k + rng.uniform(-0.3, 0.3)) / spokes
      end = rng.uniform(0.75, 1.0)
      pts = [point(a0 + 0.04 * math.sin(r / 300.0 + k), r) for r in np.linspace(90.0, wall(a0) * end, 9)]
      if rng.uniform() < 0.2:
        pts = pts[: len(pts) // 2 + 1]
      street(pts)

    wander = [(k, rng.uniform(0, 2 * math.pi), rng.uniform(0.04, 0.12) / k) for k in (2, 3, 4, 6, 9)]
    rho = 90.0 + city_block * rng.uniform(0.6, 1.0)
    while rho < cr * 1.2:
      run = []
      for a in np.linspace(0, 2 * math.pi, 49):
        r = rho * (1 + sum(amp * math.sin(k * a + ph + rho / 300.0) for k, ph, amp in wander))
        x, y = point(a, r)
        inside_wall = math.hypot(x - cx, y - cy) < wall(math.atan2(y - cy, x - cx) - city_angle_rad) * 0.97
        if inside_wall and rng.uniform() > 0.05:
          run.append((x, y))
        else:
          if len(run) > 2:
            street(run)
          run = []
      if len(run) > 2:
        street(run)
      rho += city_block * rng.uniform(0.5, 1.5)

    # the streets and wall stay off the water, bar the two bridges, where a street may cross, and out of the parks
    water = binary_dilation(blue_arr > 0.5, iterations=max(1, road))
    parkland = np.zeros_like(water)
    yy, xx = np.ogrid[:water.shape[0], :water.shape[1]]
    for x, y, pr in city_parks:
      px, py = pixel(x, y)
      parkland |= (xx - 2 * px) ** 2 + (yy - 2 * py) ** 2 <= (2 * pr * unit) ** 2
    for bx, by in bridges:
      px, py = pixel(bx, by)
      water &= ~((xx - 2 * px) ** 2 + (yy - 2 * py) ** 2 <= (2 * 90 * unit) ** 2)
    city_layer = np.where(water | parkland, 0.0, np.asarray(city_layer))

  radius = 2 * preset["village_radius"] * unit
  for x, y in villages:
    px, py = 2 * x * to_pixels, 2 * y * to_pixels
    draw.ellipse((px - radius, py - radius, px + radius, py + radius), fill=1.0)

  # woods of ragged outline, kept off the roads and rivers
  ragged = smooth_noise(rng, (pixels, pixels), 90 * unit)
  green = np.zeros((pixels, pixels))
  r0, r1 = preset["wood_radius"]
  if city_layer is not None:
    # the town's streets and wall, merged into the roads
    red = Image.fromarray(np.maximum(np.asarray(red), city_layer).astype(np.float32))
  red, blue = reduce(red), reduce(blue)
  roads_rivers = np.maximum(red, blue)
  spots = [(x, y, r) for x, y, r in woods_at]
  spots += city_parks
  while len(spots) < preset["woods"] + len(woods_at):
    x, y = rng.uniform(-sx / 2 + r1, sx / 2 - r1), rng.uniform(-sy / 2 + r1, sy / 2 - r1)
    px, py = pixel(x, y)
    if city and math.hypot(x - city[0], y - city[1]) < city[2] * 1.05:
      continue  # the town's woods are its parks, and no others
    if roads_rivers[int(py), int(px)] < 0.5:
      spots.append((x, y, rng.uniform(r0, r1)))
  edge = 15 * unit
  for x, y, r in spots:
    px, py = pixel(x, y)
    reach = r * unit * (1 + 2 * preset["wood_ruggedness"]) + edge
    i0, i1 = max(0, int(py - reach)), min(pixels, int(py + reach) + 1)
    j0, j1 = max(0, int(px - reach)), min(pixels, int(px + reach) + 1)
    jj, ii = np.meshgrid(np.arange(j0, j1), np.arange(i0, i1))
    d = np.hypot(jj - px, ii - py) - r * unit * (1 + preset["wood_ruggedness"] * ragged[i0:i1, j0:j1])
    green[i0:i1, j0:j1] = np.maximum(green[i0:i1, j0:j1], np.clip(0.5 - d / edge, 0.0, 1.0))
  green = np.maximum(green, preset["lone_trees"]) * (1.0 - np.clip(roads_rivers * 2.0, 0.0, 1.0))

  return np.dstack([red, green, blue]).clip(0.0, 1.0), villages, spots


EPILOG = "The map covers the heightmap's extent, top row to +Y. Each channel is a density from 0 to 1."


def add_arguments(p):
  p.add_argument("heightmap", help="a grayscale heightmap, 16 or 8 bit")
  p.add_argument("output", help="the PNG to write")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent, square")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--pixels", type=int, default=2048, help="the terrain map's width and height (default 2048)")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland", help="the terrain map's kind (default farmland)")
  p.add_argument("--seed", type=int, help="the random seed (default: the preset's)")
  p.add_argument("--woods", type=int, metavar="N",
                 help="how many random woods to scatter, besides any --wood (default: the preset's; 0 for open country)")
  p.add_argument("--wood", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="a wood centered here, of this radius, besides the random ones; repeatable")
  p.add_argument("--river-width", type=float, nargs=2, metavar=("MIN", "MAX"),
                 help="the width of a river in units, from its head to its widest, in place of the preset's")
  p.add_argument("--river-line", type=float, nargs="+", action="append", default=[], metavar="V",
                 help="a river drawn along points, W0 W1 X Y X Y ..., its width tapering from W0 at its head to W1 at "
                      "its mouth, in units; repeatable")
  p.add_argument("--lake", type=float, nargs=4, action="append", default=[], metavar=("X", "Y", "RX", "RY"),
                 help="a lake, an ellipse of these radii centred here, drawn as water; repeatable")
  p.add_argument("--city", type=float, nargs=3, metavar=("X", "Y", "R"),
                 help="a city centred here, of this radius: a street grid, a ring road and avenues, joined to the roads")
  p.add_argument("--city-block", type=float, default=150.0, help="the city's street spacing in units (default 150)")
  p.add_argument("--city-mask", metavar="PATH", help="write the city's mask here, white inside its wall (with --city)")
  p.add_argument("--city-angle", type=float, default=0.0, help="the city's grid bearing in degrees (default 0)")


def run(args) -> int:
  preset = dict(PRESETS[args.preset])
  if args.woods is not None:
    preset["woods"] = args.woods
  seed = preset["seed"] if args.seed is None else args.seed
  try:
    if args.woods is not None and args.woods < 0:
      raise TerrainMapError("--woods must be zero or more")
    if args.pixels < 64:
      raise TerrainMapError("the terrain map needs at least 64 pixels across")
    if args.size[0] != args.size[1] or args.size[0] <= 0:
      raise TerrainMapError("the terrain's extent must be square: woods, villages and fields are sized from its x")
    heights = load_heights(args.heightmap)
    town = []
    rgb, villages, woods = overlay(heights, args.size, args.z_range, args.pixels, preset, seed, args.wood,
                                   args.lake, args.river_width, args.city, args.city_block, args.city_angle,
                                   city_out=town if args.city_mask else None,
                                   river_lines=[(v[0], v[1], list(zip(v[2::2], v[3::2]))) for v in args.river_line])
    from PIL import Image
    Image.fromarray(np.round(rgb * 255).astype(np.uint8), "RGB").save(args.output, optimize=True)
    if args.city_mask:
      # the town's mask, white inside its wall: `terrainfu ground --city` paints it as a city's ground
      Image.fromarray(np.round(town[0] * 255).astype(np.uint8), "L").save(args.city_mask, optimize=True)
  except (TerrainMapError, OSError) as e:
    print(f"terrainfu map: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu map: wrote {args.output}, {args.pixels} x {args.pixels}, {len(villages)} villages, {len(woods)} woods",
        file=sys.stderr)
  return 0

