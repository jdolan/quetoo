#!/usr/bin/env python3
"""Builds a rectangle of London house by house: terraces of houses along its streets, with chimneys, back additions and
yards behind them.

  ... | blockfu.py ... --leave X0 Y0 X1 Y1 | londonfu.py --terrain IMAGE --city MASK --within X0 Y0 X1 Y1
      --models DIR | standinfu.py ... -o map.map
  londonfu.py --paint textures/aces/terraces-london.jpg

A terrace is terracefu's brush, a whole number of houses long, its texture laid so that each house has a front of its
own between its party walls. They are the map's func_walls, one to each square of the town, as terracefu's are. The
chimney stacks on the party walls, the houses' back additions, the walls, gardens and flagged fronts, and the streets'
setts are models, so that none of them adds to the BSP. It keeps off what already stands in a func_wall, a landmark or
a bridge.
"""

import argparse
import math
import os
import random
import sys

import sceneryfu
import terracefu
from mapfile import Entity, brush_planes, brush_vertices, read_map, write_map
from toolcommon import Extent, normal_map, save_picture, tiling_noise

TEXTURE = "aces/terraces-london"
HOUSE = 5.6  # a house's width: ten to the texture's span
HOUSES = (3, 9)  # a terrace's, wished for
FEWEST = 2
DEPTH = (7.6, 9.0)  # no deeper than its roof's band covers at its steepest
SETBACKS = tuple(range(6, 13))  # from a street's middle to a terrace's front, the nearest first
THREE_STOREYS = 0.45  # the share of terraces of three storeys, the rest of two
PARAPET = 0.5  # how much one terrace's eaves may stand above another's of as many storeys
PITCH = (32.0, 42.0)  # a roof's, in degrees
SLATE = 0.82  # the share of slate roofs, the rest tiled
WAY_THROUGH = 0.2  # the share of terraces with a gap after them
STACK = (0.25, 0.7)  # a chimney stack's half-width along its terrace, and across it
STACK_OVER = (0.9, 1.6)  # how far it stands above the ridge
POT = (0.14, 0.45)  # a pot's half-width and height
ANNEX = 2.5  # a back addition's half-width, which two houses share
ANNEX_LONG = (3.5, 5.0)
ANNEX_RISE = 1.1  # how far its roof falls from the house to its end
YARDS = (11.0, 9.0, 7.0, 5.5, 4.0)  # how deep a yard is, the deepest that is free
# how far within a yard's edges its ground is tried, so that the grid's cells that its house and its neighbours' yards
# take along those edges do not count against it
INSET = 1.2
BACK_TO_BACK = (1.5, 4.0)  # the passage between a yard and the terrace behind it
SHED_GRID = 7.0  # the spacing of the places where a workshop or a shed may stand in what ground is left
FLOOR = 12.0  # the tiles that the block's ground is laid in
# each model material's span in metres, and its texture's size in pixels
MATERIALS = {"brick": (4.0, 512), "slate": (4.0, 512), "pot": (1.0, 128), "garden": (16.0, 1024), "flags": (4.0, 512),
             "yard": (32.0, 1024)}


class LondonError(ValueError):
  pass


def terrace_row(start, along, away, houses, depth, ground, rng, three):
  """A row of houses from `start`, `three` of them in ten of three storeys, or None where there is no ground."""
  long = houses * HOUSE
  ends = [start, (start[0] + along[0] * long, start[1] + along[1] * long)]
  corners = ends + [(e[0] + away[0] * depth, e[1] + away[1] * depth) for e in reversed(ends)]
  if (corners[1][0] - corners[0][0]) * (corners[2][1] - corners[0][1]) \
      - (corners[1][1] - corners[0][1]) * (corners[2][0] - corners[0][0]) < 0:
    corners.reverse()
  low = ground.lowest([(round(x, 3), round(y, 3)) for x, y in corners])
  under = [hit[0] for hit in (ground.at(*c) for c in corners) if hit]
  if low is None or not under:
    return None
  storeys = 3 if rng.random() < three else 2
  return {"start": start, "along": along, "away": away, "houses": houses, "depth": depth, "low": low,
          "high": max(under), "eave": max(under) + terracefu.STOREYS[storeys] + rng.uniform(0, PARAPET),
          "pitch": math.radians(rng.uniform(*PITCH)), "roof": "slate" if rng.random() < SLATE else "tile",
          "storeys": storeys, "setback": None, "yard": 0.0}


def give_yard(grid, row):
  """The deepest yard that is free behind a row."""
  long = row["houses"] * HOUSE
  for yard in YARDS:
    if grid.clear(at(row, INSET, row["depth"] + INSET), row["along"], row["away"], long - 2 * INSET, yard - INSET):
      grid.take(at(row, 0, row["depth"]), row["along"], row["away"], long, yard)
      row["yard"] = yard
      return


def fill(grid, rows, ground, rng):
  """Gives each row its yard, then grows the block's inside from the rows: a terrace behind one, its yard behind it,
  or one beyond either end, as long as any fits. Adds them to `rows`."""
  for row in rows:
    give_yard(grid, row)
  queue = list(rows)
  i = 0
  while i < len(queue):
    row = queue[i]
    i += 1
    along, away = row["along"], row["away"]
    gap = rng.uniform(*BACK_TO_BACK)
    places = (("behind", 0.0, row["depth"] + row["yard"] + gap), ("beyond", row["houses"] * HOUSE + gap, 0.0),
              ("before", None, 0.0))
    for where, u, w in places:
      for houses in (row["houses"], max(FEWEST, row["houses"] // 2), FEWEST):
        start = at(row, u if u is not None else -houses * HOUSE - gap, w)
        depth = rng.uniform(*DEPTH)
        if grid.clear(start, along, away, houses * HOUSE, depth):
          new = terrace_row(start, along, away, houses, depth, ground, rng, THREE_STOREYS / 3)
          if new:
            grid.take(start, along, away, houses * HOUSE, depth)
            give_yard(grid, new)
            rows.append(new)
            queue.append(new)
          break


def sheds(grid, rows, ground, rng):
  """Workshops and sheds in what ground is left, turned as the nearest row is. Returns their faces."""
  import numpy as np
  from scipy.spatial import cKDTree
  if not rows:
    return []
  middles = cKDTree([at(r, r["houses"] * HOUSE / 2, r["depth"] / 2) for r in rows])
  faces = []
  step = int(SHED_GRID / terracefu.CELL)
  rows_, cols = np.nonzero(~grid.blocked[::step, ::step])
  for i, j in zip(rows_, cols):
    x = grid.x0 + (j * step + 0.5) * terracefu.CELL + rng.uniform(-1.5, 1.5)
    y = grid.y1 - (i * step + 0.5) * terracefu.CELL + rng.uniform(-1.5, 1.5)
    row = rows[middles.query((x, y))[1]]
    along, away = row["along"], row["away"]
    wide, deep = rng.uniform(4.0, 9.0), rng.uniform(3.5, 6.5)
    start = (x - along[0] * wide / 2 - away[0] * deep / 2, y - along[1] * wide / 2 - away[1] * deep / 2)
    cells = grid.points(start, along, away, wide, deep, 0.3, 0.8)
    if cells is None or grid.blocked[cells].any():
      continue
    under = ground.at(x, y)
    if not under:
      continue
    grid.take(start, along, away, wide, deep)
    shed = {"start": start, "along": along, "away": away}
    top = under[0] + rng.uniform(2.6, 5.0)
    walls = box(shed, wide / 2, deep / 2, wide / 2, deep / 2, under[0] - 0.4, top, "brick")
    faces += walls[:-1] + [("slate", walls[-1][1], walls[-1][2], MATERIALS["slate"][0])]
  return faces


def lay(grid, segments, ground, rng):
  """Stands terraces along the segments, the longest first. Returns each one's row of houses: the corner of its front
  where it starts, the way along it and to its back, how many houses, its depth, the ground under it, its eaves' height,
  its roof's pitch and band, its storeys and its setback."""
  rows = []
  for p, q in sorted(segments, key=lambda s: -math.dist(*s)):
    length = math.dist(p, q)
    along = ((q[0] - p[0]) / length, (q[1] - p[1]) / length)
    for side in (1, -1):
      away = (-along[1] * side, along[0] * side)
      t = rng.uniform(0, 3)
      while t < length - FEWEST * HOUSE / 2:
        depth, wish = rng.uniform(*DEPTH), rng.randint(*HOUSES)
        found = None
        for setback in SETBACKS:
          start = (p[0] + along[0] * t + away[0] * setback, p[1] + along[1] * t + away[1] * setback)
          for houses in (wish, max(FEWEST, wish * 2 // 3), FEWEST):
            long = houses * HOUSE
            if t + long <= length + 4 and grid.clear(start, along, away, long, depth):
              found = setback, start, houses
              break
          if found:
            break
        if not found:
          t += 3
          continue
        setback, start, houses = found
        long = houses * HOUSE
        row = terrace_row(start, along, away, houses, depth, ground, rng, THREE_STOREYS)
        if row:
          row["setback"] = setback
          rows.append(row)
          grid.take(start, along, away, long, depth)
        t += long + (rng.uniform(2, 5) if rng.random() < WAY_THROUGH else 0)
  return rows


def at(row, u, w):
  """The point `u` along a row from where it starts, and `w` back from its front."""
  return (row["start"][0] + row["along"][0] * u + row["away"][0] * w,
          row["start"][1] + row["along"][1] * u + row["away"][1] * w)


def brush(row, rng):
  """A row's terrace, its texture's houses between its party walls."""
  origin = at(row, 0, row["depth"] / 2)
  texel = terracefu.SPAN / terracefu.PIXELS
  first = rng.randrange(10) * terracefu.PIXELS / 10
  offset = (first - (origin[0] * row["along"][0] + origin[1] * row["along"][1]) / texel) % terracefu.PIXELS
  faces = (f"front{row['storeys']}", "rear", row["roof"], row["storeys"])
  return terracefu.terrace(origin, row["along"], (-row["away"][0], -row["away"][1]), row["houses"] * HOUSE, row["depth"],
                           math.floor(row["low"] - 1), row["eave"], faces, offset, TEXTURE, row["pitch"])


def box(row, u, w, half_u, half_w, z0, z1, material):
  """The faces of a box that stands about a point of a row, turned with it: its four sides and its top."""
  ring = [(*at(row, u + du * half_u, w + dw * half_w),) for du, dw in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
  along, away = row["along"], row["away"]
  normals = ((-away[0], -away[1]), (along[0], along[1]), (away[0], away[1]), (-along[0], -along[1]))
  span = MATERIALS[material][0]
  faces = []
  for i, (nx, ny) in enumerate(normals):
    a, b = ring[i], ring[(i + 1) % 4]
    faces.append((material, [(*a, z0), (*b, z0), (*b, z1), (*a, z1)], (nx, ny, 0.0), span))
  faces.append((material, [(*p, z1) for p in ring], (0.0, 0.0, 1.0), span))
  return faces


def chimneys(row, rng):
  """A stack astride the ridge on each party wall of a row and at its ends, each with its pots."""
  ridge = row["eave"] + row["depth"] / 2 * math.tan(row["pitch"])
  half_u, half_w = STACK
  long = row["houses"] * HOUSE
  faces = []
  for k in range(row["houses"] + 1):
    u = min(max(k * HOUSE, half_u), long - half_u)
    top = ridge + rng.uniform(*STACK_OVER)
    faces += box(row, u, row["depth"] / 2, half_u, half_w, ridge - half_w * math.tan(row["pitch"]) - 0.3, top, "brick")
    for side in (-0.36, 0.36):
      faces += box(row, u, row["depth"] / 2 + side, POT[0], POT[0], top, top + POT[1] * rng.uniform(0.8, 1.2), "pot")
  return faces


def annex(row, k, rng, yard):
  """The back addition that two houses share, astride the party wall `k` of a row, its roof falling from the house."""
  long = min(rng.uniform(*ANNEX_LONG), yard - 1.5)
  u, w0 = k * HOUSE, row["depth"]
  w1 = w0 + long
  eave = row["high"] + (4.4 if row["storeys"] == 2 else 5.4)
  head = eave + ANNEX_RISE
  foot = row["low"] - 0.5
  near, far = [at(row, u + du, w0) for du in (-ANNEX, ANNEX)], [at(row, u + du, w1) for du in (-ANNEX, ANNEX)]
  (ax, ay), (wx, wy) = row["along"], row["away"]
  span = MATERIALS["brick"][0]
  faces = [("brick", [(*far[0], foot), (*far[1], foot), (*far[1], eave), (*far[0], eave)], (wx, wy, 0.0), span)]
  for side, sign in ((0, -1), (1, 1)):
    faces.append(("brick", [(*near[side], foot), (*far[side], foot), (*far[side], eave), (*near[side], head)],
                  (ax * sign, ay * sign, 0.0), span))
  faces.append(("slate", [(*near[0], head), (*near[1], head), (*far[1], eave), (*far[0], eave)], (0.0, 0.0, 1.0),
                MATERIALS["slate"][0]))
  faces += box(row, u, w0 + long - 0.6, 0.3, 0.3, eave - 0.1, eave + 1.1, "brick")  # the scullery's chimney
  return faces


class Floors:
  """Lays flat pieces on the ground, cut along its own facets."""

  def __init__(self, tops):
    self.near = {}
    for outline, plane in tops:
      xs, ys = [p[0] for p in outline], [p[1] for p in outline]
      for i in range(int(min(xs) // 64), int(max(xs) // 64) + 1):
        for j in range(int(min(ys) // 64), int(max(ys) // 64) + 1):
          self.near.setdefault((i, j), []).append((outline, plane))

  def lay(self, quad, lift, material):
    """The faces of a convex quad of points, `lift` above the ground."""
    area = sum(p[0] * q[1] - q[0] * p[1] for p, q in zip(quad, quad[1:] + quad[:1]))
    if area < 0:
      quad = quad[::-1]
    xs, ys = [c[0] for c in quad], [c[1] for c in quad]
    facets = {}
    for i in range(int(min(xs) // 64), int(max(xs) // 64) + 1):
      for j in range(int(min(ys) // 64), int(max(ys) // 64) + 1):
        for outline, plane in self.near.get((i, j), ()):
          facets[id(outline)] = outline, plane
    faces = []
    for outline, ((nx, ny, nz), dist) in facets.values():
      piece = terracefu.clip(quad, outline)
      if piece:
        faces.append((material, [(x, y, (dist - nx * x - ny * y) / nz + lift) for x, y in piece], (0.0, 0.0, 1.0),
                      MATERIALS[material][0]))
    return faces


def yards(rows, ground, floors, rng):
  """Each row's yard, a wall at its end and between each two houses, a garden's ground and the houses' back additions,
  and flags from a street's terrace to the street. Returns the faces."""
  faces, segments = [], []
  for row in rows:
    depth, yard = row["depth"], row["yard"]
    if row["setback"]:
      pavement = row["setback"] - terracefu.CARRIAGE / 2
      for k in range(row["houses"]):
        faces += floors.lay([at(row, k * HOUSE, -pavement), at(row, (k + 1) * HOUSE, -pavement), at(row, (k + 1) * HOUSE, 0),
                             at(row, k * HOUSE, 0)], 0.15, "flags")
    if not yard:
      continue
    walls = [(at(row, k * HOUSE, depth + yard), at(row, (k + 1) * HOUSE, depth + yard)) for k in range(row["houses"])]
    walls += [(at(row, k * HOUSE, depth), at(row, k * HOUSE, depth + yard)) for k in range(row["houses"] + 1)]
    for a, b in walls:
      if not terracefu.stands_on(segments, a, b):
        segments.append((a, b))
    for k in range(row["houses"]):
      faces += floors.lay([at(row, k * HOUSE, depth), at(row, (k + 1) * HOUSE, depth), at(row, (k + 1) * HOUSE, depth + yard),
                           at(row, k * HOUSE, depth + yard)], 0.12, "garden")
    if yard >= 5:
      for k in range(1, row["houses"], 2):
        faces += annex(row, k, rng, yard)
  for a, b in segments:
    faces += [("brick", corners, normal, MATERIALS["brick"][0]) for corners, normal in terracefu.wall(a, b, ground)]
  return faces


def paving(inside, extent, floors):
  """The ground of the blocks, laid in tiles over the city within the square. Returns the faces."""
  import numpy as np
  rows_, cols = np.nonzero(inside)
  xs, ys = extent.world(cols, rows_)
  tiles = {(int(x), int(y)) for x, y in zip(np.floor(xs / FLOOR), np.floor(ys / FLOOR))}
  faces = []
  for i, j in sorted(tiles):
    x, y = i * FLOOR, j * FLOOR
    faces += floors.lay([(x, y), (x + FLOOR, y), (x + FLOOR, y + FLOOR), (x, y + FLOOR)], 0.06, "yard")
  return faces


def standing(entities):
  """The boxes of what already stands in the map's func_walls."""
  for e in entities:
    if e.classname != "func_wall":
      continue
    for lines in e.brushes:
      corners = brush_vertices(brush_planes(lines))
      if corners:
        xs, ys = [c[0] for c in corners], [c[1] for c in corners]
        yield min(xs), min(ys), max(xs), max(ys)


def build(entities, terrain, city, within, seed=1916, models=None, trees=None):
  """Stands London house by house in the map, inside the rectangle `within`, and writes its models under `models` and,
  to `trees`, the mask of clumps of trees in what ground is left. Returns (terraces, houses, the streets' length)."""
  import numpy as np
  if entities[0].classname != "worldspawn":
    raise LondonError("the map does not begin with its worldspawn")
  if terrain.shape[:2] != city.shape:
    raise LondonError("the city mask and the terrain map differ in size")
  if not models:
    raise LondonError("chimneys and yards are models, which need a directory to be written to")
  ground = sceneryfu.Ground(entities)
  bounds = ground.bounds
  extent = Extent(bounds, city.shape)
  x0, y0, x1, y1 = within
  cols, lines = np.meshgrid(np.arange(city.shape[1]), np.arange(city.shape[0]))
  xs, ys = extent.world(cols, lines)
  inside = city & (xs >= x0) & (xs < x1) & (ys >= y0) & (ys < y1)

  grid = terracefu.Grid(terrain, inside, bounds)
  for bx0, by0, bx1, by1 in standing(entities):
    if bx1 > x0 - 40 and bx0 < x1 + 40 and by1 > y0 - 40 and by0 < y1 + 40:
      grid.bar(bx0, by0, bx1, by1)
  segments = terracefu.streets((terrain[..., 0] > 127) & inside, bounds)
  rng = random.Random(seed)
  rows = lay(grid, segments, ground, rng)
  tops = list(terracefu.ground_tops(entities[0]))
  floors = Floors(tops)
  fill(grid, rows, ground, rng)
  faces = yards(rows, ground, floors, rng)
  faces += sheds(grid, rows, ground, rng)
  faces += paving(inside & (terrain[..., 0] < 128), extent, floors)  # not the streets and the wide viaducts
  for row in rows:
    faces += chimneys(row, rng)

  if trees:
    from PIL import Image
    mask, _ = terracefu.clumps(grid, bounds, random.Random(seed + 1))
    Image.fromarray(mask).save(trees)

  squares = {}
  for row in rows:
    x, y = at(row, row["houses"] * HOUSE / 2, row["depth"] / 2)
    squares.setdefault((math.floor(x / terracefu.SQUARE), math.floor(y / terracefu.SQUARE)), []).append(brush(row, rng))
  for _, held in sorted(squares.items()):
    wall = Entity({"classname": "func_wall"})
    wall.brushes = held
    entities.append(wall)
  entities += terracefu.write_models(models, terracefu.pave(segments, tops), [], seed, faces)
  for name in MATERIALS:
    paint_material(models, name, seed)
  return len(rows), sum(r["houses"] for r in rows), sum(math.dist(*s) for s in segments)


class Canvas:
  """A texture being painted: its colours, its height in metres out of the surface, and where snow lies, over `span`
  metres of `pixels` texels. It wraps round in its width."""

  def __init__(self, pixels: int, span: float):
    import numpy as np
    self.pixels, self.span, self.k = pixels, span, pixels / span
    self.colour = np.zeros((pixels, pixels, 3), np.float32)
    self.height = np.zeros((pixels, pixels), np.float32)
    self.snow = np.zeros((pixels, pixels), np.float32)

  def cells(self, left, top, width, tall):
    """The rows' slice and the columns' slices of a rectangle in metres from the top left."""
    r0, r1 = max(int(round(top * self.k)), 0), min(int(round((top + tall) * self.k)), self.pixels)
    c0, c1 = int(round(left * self.k)), int(round((left + width) * self.k))
    start = c0 % self.pixels
    spans = [(start, min(start + c1 - c0, self.pixels)), (0, max(start + c1 - c0 - self.pixels, 0))]
    return slice(r0, max(r1, r0)), [slice(a, b) for a, b in spans if b > a]

  def rect(self, left, top, width, tall, value=None, lift=None, snow=None):
    rows, columns = self.cells(left, top, width, tall)
    for cols in columns:
      if value is not None:
        self.colour[rows, cols] = value
      if lift is not None:
        self.height[rows, cols] = lift
      if snow is not None:
        self.snow[rows, cols] = snow

  def shade(self, left, top, width, tall, factor):
    rows, columns = self.cells(left, top, width, tall)
    for cols in columns:
      self.colour[rows, cols] *= factor

  def bricks(self, left, top, width, tall, base, rng, course=0.15, length=0.24, mortar=(168, 158, 142)):
    import numpy as np
    base = np.array(base, np.float32)
    self.rect(left, top, width, tall, mortar, -0.012)
    for i in range(int(tall / course + 1)):
      y = top + i * course
      high = min(course, top + tall - y) - 0.022
      if high <= 0:
        break
      x = -(i % 2) * length / 2
      while x < width:
        a, b = max(x, 0), min(x + length, width) - 0.022
        if b - a > 0.03:
          self.rect(left + a, y, b - a, high, base * rng.uniform(0.8, 1.16), rng.uniform(-0.004, 0.008))
        x += length


def sash(canvas, x, y, w, h, rng, lintel):
  """A sash window: a stone sill, a brick or stone arch above, a white frame and two sashes of dark glass."""
  canvas.rect(x - 0.09, y - 0.28, w + 0.18, 0.28, lintel, 0.035)
  for i in range(7):
    canvas.rect(x - 0.09 + i * (w + 0.18) / 7, y - 0.28, 0.018, 0.28, tuple(c * 0.8 for c in lintel), 0.015)
  canvas.rect(x - 0.02, y - 0.02, w + 0.04, h + 0.04, (222, 218, 204), -0.05)
  blind = rng.random() < 0.3
  for half, (top, tall) in enumerate(((y + 0.07, h / 2 - 0.1), (y + h / 2 + 0.03, h / 2 - 0.1))):
    for i in range(6):
      tone = 40 + 36 * (i + half * 6) / 12 + rng.uniform(-5, 5)
      canvas.rect(x + 0.07, top + i * tall / 6, w - 0.14, tall / 6 + 0.012, (tone * 0.82, tone * 0.96, tone * 1.18), -0.12)
    if blind and not half:
      canvas.rect(x + 0.07, top, w - 0.14, tall * rng.uniform(0.3, 0.9), (196, 186, 158), -0.11)
    canvas.rect(x + w / 2 - 0.022, top, 0.044, tall, (214, 210, 196), -0.09)
  canvas.rect(x - 0.12, y + h + 0.02, w + 0.24, 0.11, (196, 188, 170), 0.09, snow=0.95)
  canvas.shade(x - 0.12, y + h + 0.13, w + 0.24, 0.09, 0.72)
  canvas.shade(x - 0.02, y, w + 0.04, 0.09, 0.66)


def paint(path: str, seed: int = 1916):
  """Draws London's terraces' texture at `path`, laid out as terracefu's bands, ten houses across, with its normal map
  beside it as <name>_norm, and both again for winter, as <name>-winter."""
  import numpy as np
  from scipy import ndimage
  rng = random.Random(seed)
  noise_rng = np.random.default_rng(seed)
  canvas = Canvas(terracefu.PIXELS, terracefu.SPAN)
  pixels, k = canvas.pixels, canvas.k
  fine, broad, patchy = (tiling_noise(noise_rng, pixels, scale) for scale in (3, 90, 24))
  stock = ((178, 146, 94), (164, 134, 90), (150, 126, 92), (172, 150, 108), (136, 116, 88))
  red = ((154, 82, 56), (138, 72, 52), (164, 94, 62))
  stucco = ((214, 204, 178), (204, 190, 160), (190, 186, 172))
  doors = ((48, 76, 56), (116, 42, 36), (38, 52, 88), (44, 38, 34), (96, 62, 40))

  def front(name, storeys):
    top, rows = (v / k for v in terracefu.band(name))
    wall = terracefu.STOREYS[storeys]
    ground = top + rows - terracefu.PLINTH
    for house in range(10):
      x = house * HOUSE
      kind = rng.random()
      plastered = kind > 0.86
      base = rng.choice(stucco if plastered else red if kind > 0.68 else stock)
      if plastered:
        canvas.rect(x, top, HOUSE, rows, base, 0.0)
      else:
        canvas.bricks(x, top, HOUSE, rows, base, rng)
      each = wall / storeys
      lintel = rng.choice(((174, 92, 60), (208, 198, 176), (190, 150, 110)))
      ground_floor = None if plastered or rng.random() < 0.45 else rng.choice(stucco)
      if ground_floor:
        canvas.rect(x, ground - each, HOUSE, each, ground_floor, 0.03)
        for y in np.arange(ground - each + 0.3, ground, 0.32):
          canvas.rect(x, y, HOUSE, 0.028, tuple(c * 0.78 for c in ground_floor), 0.0)
      left = house % 2 == 0  # doors lie in pairs
      door = x + (0.55 if left else HOUSE - 0.55 - 1.05)
      canvas.rect(door - 0.18, ground - 2.95, 1.41, 2.95, (216, 208, 188), 0.06)
      colour = rng.choice(doors)
      canvas.rect(door, ground - 2.3, 1.05, 2.3, colour, -0.1)
      for px, py, pw, ph in ((0.12, -2.15, 0.34, 0.85), (0.59, -2.15, 0.34, 0.85), (0.12, -1.12, 0.34, 0.9),
                             (0.59, -1.12, 0.34, 0.9)):
        canvas.rect(door + px, ground + py, pw, ph, tuple(c * 0.72 for c in colour), -0.14)
      canvas.rect(door, ground - 2.75, 1.05, 0.38, (62, 74, 92), -0.1)
      canvas.rect(door + 0.5, ground - 2.75, 0.05, 0.38, (220, 216, 202), -0.08)
      canvas.rect(door - 0.25, ground - 0.12, 1.55, 0.14, (188, 182, 168), 0.12, snow=0.9)
      # a bay's two sashes beside the door
      bay = x + (2.3 if left else 0.55)
      canvas.rect(bay - 0.15, ground - 2.95, 2.9, 2.35, (210, 202, 182), 0.07)
      for wx in (bay + 0.08, bay + 1.45):
        sash(canvas, wx, ground - 2.55, 1.07, 1.75, rng, (214, 206, 186))
      canvas.rect(bay - 0.22, ground - 3.1, 3.04, 0.17, (196, 188, 168), 0.14, snow=0.95)
      canvas.shade(bay - 0.15, ground - 2.93, 2.9, 0.14, 0.75)
      for floor in range(1, storeys):
        foot = ground - floor * each
        tall = 1.75 if floor == 1 else 1.4
        for wx in (x + 0.85, x + HOUSE - 0.85 - 1.05):
          sash(canvas, wx, foot - 0.65 - tall, 1.05, tall, rng, lintel)
        canvas.rect(x, foot - 0.05, HOUSE, 0.1, (200, 190, 168), 0.05)
      canvas.rect(x, ground - wall, HOUSE, 0.3, (192, 180, 156), 0.13, snow=0.8)  # the parapet's coping
      canvas.rect(x, ground - wall + 0.3, HOUSE, 0.06, (84, 70, 58), 0.05)
      canvas.shade(x, ground - wall + 0.36, HOUSE, 0.16, 0.72)
      canvas.shade(x, ground - wall + 0.52, HOUSE, 0.5, 0.9)  # soot under it
      canvas.rect(x, ground, HOUSE, terracefu.PLINTH, (108, 94, 76), 0.04)
      canvas.rect(x + (1.9 if left else 1.0), ground + 0.25, 1.1, 0.55, (30, 32, 36), -0.12)  # the cellar's light
      canvas.rect(x - 0.06, ground - wall, 0.12, wall, (56, 54, 52), 0.09)  # the pipe on the party wall
      canvas.shade(x + 0.06, ground - wall, 0.1, wall, 0.72)

  def rear(name):
    top, rows = (v / k for v in terracefu.band(name))
    ground = top + rows - terracefu.PLINTH
    for house in range(10):
      x = house * HOUSE
      canvas.bricks(x, top, HOUSE, rows, rng.choice(((140, 116, 84), (126, 106, 82), (150, 128, 92), (118, 96, 76))), rng)
      for floor in range(3):
        foot = ground - floor * 3.0
        sash(canvas, x + rng.uniform(0.5, 1.0), foot - 2.3, 0.95, 1.45, rng, (150, 84, 60))
        canvas.rect(x + 3.2, foot - 2.0, 0.7, 0.85, (214, 210, 198), -0.06)
        canvas.rect(x + 3.26, foot - 1.94, 0.58, 0.73, (44, 52, 66), -0.1)
      canvas.rect(x + 4.3, ground - 2.0, 0.9, 2.0, rng.choice(doors), -0.1)
      canvas.rect(x + 2.5, top, 0.1, rows, (58, 56, 54), 0.08)
      canvas.rect(x - 0.05, top, 0.1, rows, (90, 76, 60), 0.05)
      canvas.shade(x, top, HOUSE, rng.uniform(0.6, 1.6), 0.85)

  def roof(name, base, spread, ridge, course, tile):
    top, rows = (v / k for v in terracefu.band(name))
    for i in range(int(rows / course) + 1):
      y = top + i * course
      tall = min(course, top + rows - y)
      if tall <= 0:
        break
      x = -(i % 2) * tile / 2
      while x < canvas.span - tile / 4:
        canvas.rect(x, y, tile + 0.01, tall, np.array(base, np.float32) * (1 + rng.uniform(-spread, spread)), 0.0)
        x += tile
      r0, r1 = int(round(y * k)), int(round((y + tall) * k))
      canvas.height[r0:r1] += np.linspace(0, 0.05, r1 - r0, dtype=np.float32)[:, None]
      canvas.shade(0, y, canvas.span, 0.055, 0.68)
    r0, r1 = int(top * k), int((top + rows) * k)
    canvas.snow[r0:r1] = 0.86
    canvas.colour[r0:r1] *= (1 + 0.07 * broad[r0:r1] + 0.05 * patchy[r0:r1])[..., None]
    for x in np.arange(0, canvas.span - 0.01, 0.45):  # the ridge's tiles
      canvas.rect(x, top, 0.43, 0.3, np.array(ridge, np.float32) * rng.uniform(0.9, 1.15), 0.12)
    canvas.shade(0, top + 0.3, canvas.span, 0.09, 0.62)
    for house in range(10):  # the party walls, which stand above the roof with their coping
      x = house * HOUSE
      canvas.rect(x - 0.17, top, 0.34, rows, (168, 152, 128), 0.16, snow=0.6)
      for y in np.arange(top, top + rows - 0.6, 0.6):
        canvas.rect(x - 0.17, y, 0.34, 0.03, (112, 100, 84), 0.12)
      canvas.shade(x + 0.17, top, 0.2, rows, 0.66)
      if rng.random() < 0.3:  # a skylight
        sx, sy = x + rng.uniform(1.0, 3.6), top + rng.uniform(1.6, 3.6)
        canvas.rect(sx, sy, 0.9, 0.8, (196, 192, 180), 0.08)
        canvas.rect(sx + 0.08, sy + 0.08, 0.74, 0.64, (86, 108, 132), 0.05)

  front("front3", 3)
  front("front2", 2)
  rear("rear")
  roof("tile", (138, 90, 72), 0.14, (120, 72, 56), 0.3, 0.25)
  roof("slate", (84, 90, 108), 0.14, (168, 92, 62), 0.34, 0.32)
  top, rows = (v / k for v in terracefu.band("gable"))
  for i in range(7):
    x = i * canvas.span / 7
    width = canvas.span / 7
    base = rng.choice(((146, 122, 88), (132, 110, 84), (158, 134, 96)))
    canvas.bricks(x, top, width, rows, base, rng)
    canvas.rect(x + width / 2 - 1.1, top, 2.2, rows, np.array(base, np.float32) * 0.95, 0.1)  # the chimney's breast
    if rng.random() < 0.5:
      sash(canvas, x + 1.0, top + rng.uniform(5, 9), 0.8, 1.1, rng, (150, 84, 60))

  colour, height = canvas.colour, canvas.height
  colour *= (1 + 0.05 * fine + 0.06 * broad + 0.05 * patchy)[..., None]
  colour = terracefu.richer(colour, 1.15, 1.12)
  height = ndimage.gaussian_filter(height, (1.2, 1.2), mode="wrap") * 1.8
  height += 0.0022 * ndimage.gaussian_filter(fine, 0.8) + 0.005 * ndimage.gaussian_filter(patchy, 2.0)
  write_texture(path, colour, height, canvas.snow * (1 + 0.1 * broad), k)


def write_texture(path, colour, height, snow, texels_per_metre):
  """Writes a texture, its normal map and both again for winter."""
  import numpy as np
  stem, extension = os.path.splitext(path)
  save_picture(colour, path)
  save_picture(normal_map(height, texels_per_metre) * 255, f"{stem}_norm{extension}")
  white = np.clip(snow, 0, 0.96)[..., None]
  winter = colour * 0.93 * (1 - white) + np.array((222, 228, 236), np.float32) * white
  save_picture(winter, f"{stem}-winter{extension}")
  save_picture(normal_map(height * (1 - 0.6 * white[..., 0]), texels_per_metre) * 255, f"{stem}-winter_norm{extension}")


def paint_material(directory: str, name: str, seed: int = 1916):
  """Draws a model material's texture, and writes its .mat, in the models' directory."""
  import numpy as np
  span, pixels = MATERIALS[name]
  rng = random.Random(seed + len(name))
  noise_rng = np.random.default_rng(seed + len(name))
  canvas = Canvas(pixels, span)
  fine, broad, patchy = (tiling_noise(noise_rng, pixels, scale) for scale in (3, pixels / 4, pixels / 20))
  snow = np.full((pixels, pixels), 0.55, np.float32)
  if name == "brick":
    canvas.bricks(0, 0, span, span, (146, 112, 80), rng, course=0.2, length=0.5)
    snow[:] = 0.2
  elif name == "slate":
    for i in range(int(span / 0.32) + 1):
      x = -(i % 2) * 0.16
      while x < span:
        canvas.rect(x, i * 0.32, 0.31, 0.32, np.array((86, 92, 110), np.float32) * rng.uniform(0.85, 1.15), 0.0)
        x += 0.32
      canvas.shade(0, i * 0.32, span, 0.05, 0.68)
    snow[:] = 0.85
  elif name == "pot":
    canvas.colour[:] = (176, 98, 66)
    canvas.shade(0, 0, span, 0.12, 0.55)
    snow[:] = 0.2
  elif name == "garden":
    canvas.colour[:] = (106, 92, 68)  # earth
    grass = np.clip((broad + 0.7 * patchy - 0.1) * 2, 0, 1)[..., None]
    canvas.colour += (np.array((86, 100, 54), np.float32) - canvas.colour) * grass
    for _ in range(90):  # beds, flags, sheds' felt and washing
      x, y, w, h = rng.uniform(0, span), rng.uniform(0, span - 3), rng.uniform(0.8, 2.6), rng.uniform(0.6, 2.2)
      canvas.rect(x, y, w, h, rng.choice(((138, 132, 118), (122, 112, 96), (74, 62, 46), (70, 70, 74), (128, 82, 62))))
    for _ in range(50):
      canvas.rect(rng.uniform(0, span), rng.uniform(0, span - 1), rng.uniform(0.3, 0.8), rng.uniform(0.2, 0.5),
                  (206, 204, 196))
  elif name == "yard":
    canvas.colour[:] = (92, 84, 72)  # sooty earth and paving, seen between the buildings
    worn = np.clip((broad + 0.6 * patchy) * 1.5, 0, 1)[..., None]
    canvas.colour += (np.array((116, 108, 94), np.float32) - canvas.colour) * worn
    for _ in range(420):
      x, y, w, h = rng.uniform(0, span), rng.uniform(0, span - 3), rng.uniform(0.6, 2.8), rng.uniform(0.6, 2.4)
      canvas.rect(x, y, w, h, rng.choice(((128, 122, 108), (70, 64, 56), (98, 72, 60), (64, 66, 70), (84, 90, 58))))
    snow[:] = 0.7
  else:  # flags
    for i in range(int(span / 0.6) + 1):
      x = -(i % 2) * 0.4
      while x < span:
        canvas.rect(x, i * 0.6, 0.78, 0.58, np.array((146, 138, 122), np.float32) * rng.uniform(0.88, 1.1), 0.0)
        canvas.rect(x + 0.78, i * 0.6, 0.02, 0.6, (90, 84, 74), -0.008)
        x += 0.8
      canvas.rect(0, i * 0.6 + 0.58, span, 0.02, (90, 84, 74), -0.008)
  colour = canvas.colour * (1 + 0.07 * fine + 0.06 * broad + 0.05 * patchy)[..., None]
  write_texture(os.path.join(directory, f"{name}.jpg"), colour, canvas.height + 0.002 * fine, snow + 0.1 * broad,
                pixels / span)
  at_ = os.path.abspath(directory).replace(os.sep, "/")
  root = at_[at_.index("/models/") + len("/models/"):]
  with open(os.path.join(directory, f"{name}.mat"), "w") as f:
    f.write(f"{{\n\tdiffusemap {root}/{name}\n\troughness 1.4\n\thardness 1\n\tspecularity 0.2\n}}\n")


def parse_args(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  p.add_argument("-i", "--input", help="input .map file; standard input if omitted")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")
  p.add_argument("--terrain", metavar="IMAGE", help="the terrain map over the ground's extent, of roads (R), woods (G) "
                                                    "and water (B)")
  p.add_argument("--city", metavar="MASK", help="the city, white inside it, the same size as --terrain")
  p.add_argument("--within", type=float, nargs=4, metavar=("X0", "Y0", "X1", "Y1"), help="the rectangle to build")
  p.add_argument("--models", metavar="DIR", help="where to write the models and their textures, a directory under the "
                                                 "game data's models/")
  p.add_argument("--trees", metavar="IMAGE", help="write the mask of the clumps of trees in the ground that is left here")
  p.add_argument("--seed", type=int, default=1916)
  p.add_argument("--paint", metavar="IMAGE", help="paint the terraces' texture here, with its normal map and winter's, "
                                                  "and do nothing else")
  args = p.parse_args(argv)
  if not args.paint and not (args.terrain and args.city and args.within and args.models):
    p.error("--terrain, --city, --within and --models are needed, or --paint")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    if args.paint:
      paint(args.paint, args.seed)
      print(f"londonfu: painted {args.paint}", file=sys.stderr)
      return 0
    import numpy as np
    from PIL import Image
    Image.MAX_IMAGE_PIXELS = None
    terrain = np.asarray(Image.open(args.terrain).convert("RGB"))
    city = np.asarray(Image.open(args.city).convert("L")) > 127
    entities = read_map(args.input)
    if not entities:
      raise LondonError(f"{args.input or 'the input'} holds no map")
    stood, houses, length = build(entities, terrain, city, args.within, args.seed, args.models, args.trees)
    write_map(entities, args.output)
  except (LondonError, terracefu.TerraceError, sceneryfu.SceneryError, OSError) as e:
    print(f"londonfu: {e}", file=sys.stderr)
    return 1
  print(f"londonfu: stood {stood} terraces of {houses} houses along {length / 1000:.1f} km of street", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
