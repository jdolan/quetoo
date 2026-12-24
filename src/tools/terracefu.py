#!/usr/bin/env python3
"""Builds a painted city up in terraces: houses joined wall to wall down both sides of its streets, with yards behind.

  sceneryfu.py ... | terracefu.py --terrain IMAGE --city MASK --buildings MANIFEST | standinfu.py ... -o map.map
  terracefu.py --paint textures/aces/terraces.jpg

A terrace is one solid brush with a pitched roof, which aircraft strike and the BSP draws at any distance, its walls,
roof and gables mapped into the bands of one texture that `--paint` draws. It takes the place of every building that
sceneryfu stood in the city, whose models and hulls of clip it removes, so it runs before standinfu.py, which stands
the rest. A landmark, a church or a town hall, stays, and the terraces keep clear of it; `--landmark` stands one more
where it is asked for, on any building it lands on.

The streets are the terrain map's roads (red) inside the city mask (white). Each straight stretch gets terraces on
either side, as near the street as they fit, and none stands on a road, water, woods, another terrace or a building
that stays.
"""

import argparse
import math
import os
import random
import sys

from mapfile import HULL, Entity, brush_planes, brush_vertices, read_map, write_map
import sceneryfu

TEXTURE = "aces/terraces"
PIXELS = 4096  # the texture's width and height
SPAN = 56.0  # the metres that its width, and height, cover
# the texture's bands from the top, each a height in metres: fronts of three storeys and of two, the backs, two roofs
# and the gable ends
BANDS = (("front3", 10.0), ("front2", 7.2), ("rear", 10.0), ("tile", 6.5), ("slate", 6.5), ("gable", 15.8))
PLINTH = 1.0  # the stone below a wall's ground floor, which the slope of the ground shows more of or less
STOREYS = {3: 9.0, 2: 6.2}  # a house's wall, up to its eaves, by its storeys
PITCH = math.radians(38)
DEPTH = (8.0, 10.0)  # no deeper than its roof's band covers
LENGTH = (14.0, 34.0)
SHORTEST = 8.0
SETBACKS = tuple(range(3, 13))  # from a street's middle to a terrace's front, the nearest first
CELL = 1.0  # the grid on which the free ground is kept
FIELD_MARGIN = 100.0  # how far about an aerodrome's field nothing stands
DETAIL = 0x8000000  # CONTENTS_DETAIL: never a node of the BSP


class TerraceError(ValueError):
  pass


def band(name: str):
  """A band's top and height in the texture, in texels."""
  top = 0.0
  for key, height in BANDS:
    if key == name:
      return top * PIXELS / SPAN, height * PIXELS / SPAN
    top += height
  raise KeyError(name)


def num(v):
  return ("%.5f" % v).rstrip("0").rstrip(".") if abs(v) > 5e-6 else "0"


def terrace(origin, along, out, length, depth, base, eave, faces, offset, texture=TEXTURE, detail=False):
  """A terrace's brush. `origin` is the middle of one end, `along` the unit vector down its length, `out` the one that
  its front faces; `base` and `eave` are heights, `faces` names the bands of its front, back and roof, and `offset` is
  where its pattern starts along the texture, in texels."""
  import numpy as np
  o = np.array([origin[0], origin[1], 0.0])
  a = np.array([along[0], along[1], 0.0])
  f = np.array([out[0], out[1], 0.0])
  z = np.array([0.0, 0.0, 1.0])
  front, back, roof, storeys = faces
  sin, cos = math.sin(PITCH), math.cos(PITCH)
  ridge = eave + depth / 2 * math.tan(PITCH)
  texel = SPAN / PIXELS
  centre = o + a * length / 2 + z * (base + eave) / 2
  flags = f" {DETAIL} 0 0" if detail else ""
  lines = []

  def face(normal, through, u=None, v=None, su=0.0, sv=0.0, name=texture):
    p = centre - (normal @ centre - normal @ through) * normal
    s = np.cross(normal, z)
    s = np.array([1.0, 0.0, 0.0]) if np.linalg.norm(s) < 1e-6 else s / np.linalg.norm(s)
    t = np.cross(normal, s)
    points = " ".join("( %s )" % " ".join(num(c) for c in q) for q in (p + 64 * s, p, p + 64 * t))
    if u is None:
      lines.append(f"{points} common/caulk [ {num(s[0])} {num(s[1])} {num(s[2])} 0 ] [ {num(t[0])} {num(t[1])} {num(t[2])} 0 ] "
                   f"0 0.25 0.25{flags}")
    else:
      lines.append(f"{points} {name} [ {num(u[0])} {num(u[1])} {num(u[2])} {num(su)} ] "
                   f"[ {num(v[0])} {num(v[1])} {num(v[2])} {num(sv)} ] 0 {num(texel)} {num(texel)}{flags}")

  # a wall's eaves lie at the top of its band, but that a back of two storeys takes the lower part of a band of three
  def wall(normal, name, height, start):
    top, rows = band(name)
    spare = rows * texel - PLINTH - height
    face(normal, o + normal * depth / 2, a, -z, start, top + (spare + eave) / texel)

  wall(f, front, STOREYS[storeys], offset)
  wall(-f, back, STOREYS[storeys], offset + PIXELS // 2)
  top, _ = band("gable")
  face(a, o + a * length, f, -z, offset, top + ridge / texel)
  face(-a, o, f, -z, offset + PIXELS // 3, top + ridge / texel)
  top, _ = band(roof)
  for side in (f, -f):
    down = side * cos - z * sin
    face(side * sin + z * cos, o + side * depth / 2 + z * eave, a, down, offset, top - ((o + z * ridge) @ down) / texel)
  face(-z, o + z * base)
  return lines


class Grid:
  """The free ground of the city, on a grid of CELL over its bounds."""

  def __init__(self, terrain, city, bounds):
    import numpy as np
    from scipy import ndimage
    x0, y0, x1, y1 = bounds
    rows, cols = np.nonzero(city)
    n, m = city.shape
    wx = x0 + (cols + 0.5) * (x1 - x0) / m
    wy = y1 - (rows + 0.5) * (y1 - y0) / n
    if not len(rows):
      raise TerraceError("the city mask is empty")
    self.x0, self.y1 = wx.min() - 40, wy.max() + 40
    w, h = int((wx.max() + 40 - self.x0) / CELL) + 1, int((self.y1 - (wy.min() - 40)) / CELL) + 1
    gx = self.x0 + (np.arange(w) + 0.5) * CELL
    gy = self.y1 - (np.arange(h) + 0.5) * CELL
    at = [((y1 - gy[:, None]) / (y1 - y0) * n - 0.5) * np.ones((1, w)), ((gx[None, :] - x0) / (x1 - x0) * m - 0.5) * np.ones((h, 1))]
    sample = lambda image: ndimage.map_coordinates(image, at, order=1, mode="nearest")
    self.blocked = sample(city.astype(np.float32)) < 0.5
    for channel, level in ((0, 0.5), (1, 0.5), (2, 0.35)):
      self.blocked |= sample(terrain[..., channel].astype(np.float32) / 255) > level

  def points(self, origin, along, away, length, depth, margin, step):
    """The grid's cells under the rectangle that runs `length` from `origin` and `depth` away from it, or None where it
    leaves the grid."""
    import numpy as np
    u = np.linspace(margin, length - margin, max(2, int(length / step) + 1))
    w = np.linspace(margin, depth - margin, max(2, int(depth / step) + 1))
    u, w = np.meshgrid(u, w)
    x = origin[0] + along[0] * u + away[0] * w
    y = origin[1] + along[1] * u + away[1] * w
    i = ((self.y1 - y) / CELL).astype(int).ravel()
    j = ((x - self.x0) / CELL).astype(int).ravel()
    if i.min() < 0 or j.min() < 0 or i.max() >= self.blocked.shape[0] or j.max() >= self.blocked.shape[1]:
      return None
    return i, j

  def bar(self, x0, y0, x1, y1):
    """Takes what of the grid lies in the box, which may reach beyond it."""
    i0, i1 = max(int((self.y1 - y1) / CELL), 0), max(int((self.y1 - y0) / CELL) + 1, 0)
    j0, j1 = max(int((x0 - self.x0) / CELL), 0), max(int((x1 - self.x0) / CELL) + 1, 0)
    self.blocked[i0:i1, j0:j1] = True

  def clear(self, *rectangle):
    cells = self.points(*rectangle, 0.3, 0.8)
    return cells is not None and not self.blocked[cells].any()

  def take(self, *rectangle):
    cells = self.points(*rectangle, 0.0, 0.5)
    if cells is not None:
      self.blocked[cells] = True


def streets(roads, bounds):
  """The straight stretches of the roads, as pairs of points: the middles of the painted roads, simplified."""
  import numpy as np
  from skimage.measure import approximate_polygon
  from skimage.morphology import skeletonize
  x0, y0, x1, y1 = bounds
  n, m = roads.shape
  skeleton = skeletonize(roads)
  pixels = {(int(r), int(c)) for r, c in zip(*np.nonzero(skeleton))}

  def beside(p):
    r, c = p
    near = [(r + dr, c + dc) for dr, dc in ((-1, 0), (1, 0), (0, -1), (0, 1))]
    near += [(r + dr, c + dc) for dr in (-1, 1) for dc in (-1, 1)
             if (r + dr, c) not in pixels and (r, c + dc) not in pixels]  # a corner, where no side leads to it
    return [q for q in near if q in pixels]

  joins = {p: beside(p) for p in pixels}
  walked, chains = set(), []

  def walk(start, step):
    chain = [start, step]
    walked.add(frozenset((start, step)))
    while len(joins[chain[-1]]) == 2:
      a, b = joins[chain[-1]]
      after = a if b == chain[-2] else b
      if frozenset((chain[-1], after)) in walked:
        break
      walked.add(frozenset((chain[-1], after)))
      chain.append(after)
    chains.append(chain)

  for ends in (True, False):  # from the crossings and ends first, then what closes on itself
    for p in sorted(pixels):
      if ends == (len(joins[p]) != 2):
        for q in joins[p]:
          if frozenset((p, q)) not in walked:
            walk(p, q)
  out = []
  for chain in chains:
    line = approximate_polygon(np.array(chain, dtype=float), 1.2)
    points = [(x0 + (c + 0.5) * (x1 - x0) / m, y1 - (r + 0.5) * (y1 - y0) / n) for r, c in line]
    out += [(p, q) for p, q in zip(points, points[1:]) if math.dist(p, q) > 1]
  return out


def lay(grid, segments, ground, rng, detail=False):
  """Stands terraces along the segments, the longest first; returns their brushes."""
  brushes = []
  for p, q in sorted(segments, key=lambda s: -math.dist(*s)):
    length = math.dist(p, q)
    along = ((q[0] - p[0]) / length, (q[1] - p[1]) / length)
    for side in (1, -1):
      away = (-along[1] * side, along[0] * side)
      t = rng.uniform(0, 3)
      while t < length - SHORTEST / 2:
        depth, wish = rng.uniform(*DEPTH), rng.uniform(*LENGTH)
        found = None
        for setback in SETBACKS:
          start = (p[0] + along[0] * t + away[0] * setback, p[1] + along[1] * t + away[1] * setback)
          for long in (wish, wish * 0.6, SHORTEST):
            long = max(SHORTEST, long)
            if t + long <= length + 4 and grid.clear(start, along, away, long, depth):
              found = setback, start, long
              break
          if found:
            break
        if not found:
          t += 4
          continue
        _, start, long = found
        ends = [start, (start[0] + along[0] * long, start[1] + along[1] * long)]
        corners = ends + [(e[0] + away[0] * depth, e[1] + away[1] * depth) for e in reversed(ends)]
        if side < 0:
          corners.reverse()
        low = ground.lowest([(round(x, 3), round(y, 3)) for x, y in corners])
        under = [ground.at(*c) for c in corners]
        under = [hit[0] for hit in under if hit]
        if low is not None and under:
          storeys = 3 if rng.random() < 0.4 else 2
          middle = (start[0] + away[0] * depth / 2, start[1] + away[1] * depth / 2)
          faces = (f"front{storeys}", "rear", "tile" if rng.random() < 0.65 else "slate", storeys)
          brushes.append(terrace(middle, along, (-away[0], -away[1]), long, depth, math.floor(low - 1),
                                 max(under) + STOREYS[storeys], faces, rng.randrange(PIXELS), detail=detail))
          grid.take(start, along, away, long, depth)
        t += long + (3 if rng.random() < 0.2 else 0)  # mostly wall to wall, at times a way through to the yards
  return brushes


def build(entities, terrain, city, manifest, seed=1916, detail=False, landmarks=(), fields=(), margin=FIELD_MARGIN):
  """Takes the city's buildings out of the map and stands its terraces. Returns (buildings removed, terraces, the
  street's length)."""
  world = entities[0]
  if world.classname != "worldspawn":
    raise TerraceError("the map does not begin with its worldspawn, which holds the terraces")
  ground = sceneryfu.Ground(entities)
  bounds = ground.bounds
  x0, y0, x1, y1 = bounds
  n, m = city.shape

  def in_city(x, y):
    i, j = int((y1 - y) / (y1 - y0) * n), int((x - x0) / (x1 - x0) * m)
    return 0 <= i < n and 0 <= j < m and bool(city[i, j])

  by_model = {b.model: b for b in manifest}
  by_name = {b.name: b for b in manifest}
  reach = lambda building: max(building.depth, building.width) / 2 + 2
  placed = []
  for name, x, y, yaw in landmarks:
    building = by_name.get(name) or by_model.get(name)
    if not building:
      raise TerraceError(f"the manifest holds no landmark {name}")
    placed.append((building, float(x), float(y), float(yaw)))

  kept, removed, staying = [], 0, []
  for e in entities:
    building = by_model.get(e.keys.get("model")) if e.classname == "misc_model" else None
    if building:
      x, y = (float(v) for v in e.keys["origin"].split()[:2])
      landmark = building.category in sceneryfu.LANDMARKS
      if (in_city(x, y) and not landmark) or any(math.hypot(x - a, y - b_) < reach(b) + reach(building) - 4
                                                  for b, a, b_, _ in placed):
        removed += 1
        continue
      staying.append((x, y, reach(building)))
    kept.append(e)
  for building, x, y, yaw in placed:
    hit = ground.at(x, y)
    if not hit:
      raise TerraceError(f"no ground under the landmark {building.name} at {x:g} {y:g}")
    kept.append(Entity({"classname": "misc_model", "model": building.model,
                        "origin": f"{num(x)} {num(y)} {num(round(hit[0], 2))}", "angles": f"0 {num(yaw)} 0"}))
    staying.append((x, y, reach(building)))
  entities[:] = kept

  def centre(lines):
    corners = brush_vertices(brush_planes(lines))
    return sum(c[0] for c in corners) / len(corners), sum(c[1] for c in corners) / len(corners)

  world.brushes = [b for b in world.brushes if not (any(f" {HULL} " in line for line in b) and in_city(*centre(b)))]

  grid = Grid(terrain, city, bounds)
  for x, y, r in staying:
    grid.bar(x - r, y - r, x + r, y + r)
  for x0, y0, x1, y1 in fields:
    grid.bar(x0 - margin, y0 - margin, x1 + margin, y1 + margin)
  import numpy as np
  across = np.asarray(terrain[..., 0]) > 127
  mask = city
  if across.shape != mask.shape:
    raise TerraceError("the city mask and the terrain map differ in size")
  segments = streets(across & mask, bounds)
  brushes = lay(grid, segments, ground, random.Random(seed), detail)
  world.brushes += brushes
  return removed, len(brushes), sum(math.dist(*s) for s in segments)


# what the texture is painted in: a house front's plaster, stone and brick, and its shutters
WALLS = ((214, 198, 165), (196, 160, 108), (190, 172, 156), (168, 160, 146), (150, 92, 70), (205, 188, 170), (178, 140, 112),
         (222, 212, 188), (160, 148, 128))
SHUTTERS = ((92, 112, 92), (120, 124, 128), (110, 80, 60), (86, 100, 126), (150, 150, 138))


def paint(path: str, seed: int = 1916):
  """Draws the terraces' texture at `path`, its normal map beside it as <name>_norm, and both again for winter, as
  <name>-winter."""
  import numpy as np
  from PIL import Image
  from scipy import ndimage
  rng = random.Random(seed)
  noise_rng = np.random.default_rng(seed)
  k = PIXELS / SPAN  # texels to a metre
  colour = np.zeros((PIXELS, PIXELS, 3), np.float32)
  height = np.zeros((PIXELS, PIXELS), np.float32)  # metres, out of the wall or roof
  snow = np.zeros((PIXELS, PIXELS), np.float32)

  def noise(scale):
    small = noise_rng.standard_normal((int(PIXELS / scale) + 2,) * 2).astype(np.float32)
    return ndimage.zoom(small, PIXELS / (small.shape[0] - 1), order=1)[:PIXELS, :PIXELS]

  fine, broad = noise(3), noise(90)

  def rect(left, top, width, tall, value=None, lift=None):
    """A rectangle in metres from the texture's top left, wrapping round in its width."""
    r0, r1 = max(int(round(top * k)), 0), min(int(round((top + tall) * k)), PIXELS)
    c0, c1 = int(round(left * k)), int(round((left + width) * k))
    if r1 <= r0 or c1 <= c0:
      return
    for a, b in ((c0 % PIXELS, min(c0 % PIXELS + (c1 - c0), PIXELS)), (0, max(c0 % PIXELS + (c1 - c0) - PIXELS, 0))):
      if b > a:
        if value is not None:
          colour[r0:r1, a:b] = value
        if lift is not None:
          height[r0:r1, a:b] = lift

  def shade(left, top, width, tall, factor):
    r0, r1 = max(int(round(top * k)), 0), min(int(round((top + tall) * k)), PIXELS)
    c0, c1 = int(round(left * k)) % PIXELS, int(round(left * k)) % PIXELS + int(round(width * k))
    colour[r0:r1, c0:min(c1, PIXELS)] *= factor

  def window(x, y, w, h, shutters, closed):
    stone = (206, 198, 180)
    rect(x - 0.12, y - 0.14, w + 0.24, h + 0.22, stone, 0.04)
    for row in range(8):
      tone = 34 + 26 * row / 7 + rng.uniform(-4, 4)
      rect(x, y + row * h / 8, w, h / 8 + 0.01, (tone * 0.85, tone * 0.98, tone * 1.18), -0.13)
    for part in ((x + w / 2 - 0.035, y, 0.07, h), (x, y + h * 0.3, w, 0.06), (x, y, w, 0.06), (x, y + h - 0.06, w, 0.06),
                 (x, y, 0.06, h), (x + w - 0.06, y, 0.06, h)):
      rect(*part, (212, 208, 198), -0.08)
    rect(x - 0.16, y + h + 0.06, w + 0.32, 0.1, stone, 0.11)
    rect(x - 0.16, y + h + 0.16, w + 0.32, 0.07, None, 0.0)
    shade(x - 0.16, y + h + 0.16, w + 0.32, 0.1, 0.75)
    snow[int((y + h + 0.02) * k):int((y + h + 0.11) * k), int((x - 0.16) % SPAN * k):int((x - 0.16) % SPAN * k + (w + 0.32) * k)] = 0.95
    if shutters is not None:
      for left in ((x, x + w / 2) if closed else (x - w / 2 - 0.13, x + w + 0.13)):
        rect(left, y, w / 2, h, shutters, 0.06)
        for slat in np.arange(0.08, h - 0.05, 0.11):
          rect(left + 0.05, y + slat, w / 2 - 0.1, 0.045, tuple(c * 0.68 for c in shutters), 0.03)

  def front(name, storeys, back):
    top, rows = (v / k for v in band(name))
    wall = STOREYS[storeys]
    ground = top + rows - PLINTH
    x = 0.0
    while x < SPAN - 0.01:
      width = rng.uniform(5.2, 8.0)
      if SPAN - (x + width) < 5.2:
        width = SPAN - x
      base = np.array(rng.choice(WALLS), np.float32) * rng.uniform(0.9, 1.05)
      if back:
        base = base * 0.86
      rect(x, top, width, rows, base, 0.0)
      brick = base[0] > base[2] * 1.5
      if brick:
        for i, y in enumerate(np.arange(top, ground, 0.15)):
          rect(x, y, width, 0.025, (178, 166, 150), -0.012)
          for j in np.arange((i % 2) * 0.12, width, 0.24):
            rect(x + j, y, 0.022, 0.15, (178, 166, 150), -0.012)
      each = wall / storeys
      columns = max(2, int(width // (2.6 if back else 2.15)))
      shutters = None if back or rng.random() < 0.25 else rng.choice(SHUTTERS)
      door = rng.randrange(columns)
      shop = not back and rng.random() < 0.18
      for floor in range(storeys):
        foot = ground - floor * each
        for c in range(columns):
          middle = x + (c + 0.5) * width / columns
          if back and rng.random() < 0.18:
            continue
          if floor == 0 and c == door:
            rect(middle - 0.75, foot - 2.55, 1.5, 2.55, (200, 192, 174), 0.05)
            wood = rng.choice(((82, 56, 40), (60, 72, 58), (66, 66, 74)))
            rect(middle - 0.58, foot - 2.4, 1.16, 2.4, wood, -0.1)
            for panel in (middle - 0.48, middle + 0.06):
              rect(panel, foot - 2.25, 0.42, 1.0, tuple(v * 0.75 for v in wood), -0.14)
              rect(panel, foot - 1.1, 0.42, 0.9, tuple(v * 0.75 for v in wood), -0.14)
          elif floor == 0 and shop:
            continue
          else:
            tall = 1.2 if back else (1.7 if floor == 0 else 1.55 if floor == 1 else 1.35)
            window(middle - 0.5, foot - 0.85 - tall, 1.0, tall, shutters, shutters is not None and rng.random() < 0.12)
        if floor:
          rect(x, foot - 0.06, width, 0.12, np.minimum(base * 1.18, 235), 0.05)
      if shop:
        sign = rng.choice(((92, 48, 40), (44, 68, 92), (58, 80, 56), (120, 104, 76)))
        free = [c for c in range(columns) if c != door]
        left, right = x + min(free) * width / columns + 0.25, x + (max(free) + 1) * width / columns - 0.25
        if max(free) < door or min(free) > door:
          rect(left, ground - 2.45, right - left, 2.05, (48, 56, 66), -0.12)
          for bar in np.arange(left, right, 0.9):
            rect(bar, ground - 2.45, 0.06, 2.05, (190, 184, 170), -0.07)
          rect(left - 0.1, ground - 2.9, right - left + 0.2, 0.45, sign, 0.07)
          rect(left - 0.1, ground - 0.4, right - left + 0.2, 0.4, sign, 0.04)
      rect(x, ground - wall, width, 0.28, np.minimum(base * 1.22, 236), 0.14)
      shade(x, ground - wall + 0.28, width, 0.14, 0.72)
      rect(x, ground, width, PLINTH, (134, 128, 116), 0.05)
      for j in np.arange(0, width, 0.9):
        rect(x + j, ground, 0.03, PLINTH, (108, 102, 92), 0.02)
      rect(x, ground + 0.5, width, 0.03, (108, 102, 92), 0.02)
      shade(x, ground - 0.5, width, 0.5, 0.92)
      rect(x + 0.02, ground - wall, 0.11, wall, (84, 80, 74), 0.1)
      x += width

  def roof(name, base, spread):
    top, rows = (v / k for v in band(name))
    course, tile = 0.3, 0.24
    for i in range(int(rows / course) + 1):
      y = top + i * course
      if y >= top + rows:
        break
      tall = min(course, top + rows - y)
      j = -(i % 2) * tile / 2
      while j < SPAN - tile / 4:
        tone = np.array(base, np.float32) * (1 + rng.uniform(-spread, spread))
        rect(j, y, tile + 0.01, tall, tone, 0.0)
        j += tile
      r0, r1 = int(round(y * k)), int(round((y + tall) * k))
      height[r0:r1] += np.linspace(0, 0.045, r1 - r0, dtype=np.float32)[:, None]
      shade(0, y, SPAN, 0.05, 0.72)
      for j in np.arange(-(i % 2) * tile / 2, SPAN - 0.02, tile):
        rect(j, y, 0.018, tall, None, -0.012)
    rect(0, top, SPAN, 0.22, tuple(c * 1.12 for c in base), 0.1)
    r0, r1 = int(top * k), int((top + rows) * k)
    snow[r0:r1] = 0.86
    colour[r0:r1] *= (1 + 0.09 * broad[r0:r1])[..., None]

  front("front3", 3, False)
  front("front2", 2, False)
  front("rear", 3, True)
  roof("tile", (150, 84, 62), 0.16)
  roof("slate", (82, 88, 100), 0.12)
  top, rows = (v / k for v in band("gable"))
  x = 0.0
  while x < SPAN - 0.01:
    width = min(rng.uniform(7, 11), SPAN - x)
    base = np.array(rng.choice(WALLS), np.float32) * 0.9
    rect(x, top, width, rows, base, 0.0)
    if width > 5 and rng.random() < 0.6:
      window(x + width / 2 - 0.35, top + 2.4, 0.7, 0.8, None, False)
    for _ in range(3):
      rect(x + rng.uniform(0, width - 1.2), top + rng.uniform(3, rows - 3), rng.uniform(0.5, 1.2), rng.uniform(0.3, 1.0),
           base * rng.uniform(0.86, 0.94), -0.008)
    x += width

  colour *= (1 + 0.035 * fine + 0.045 * broad)[..., None]
  height += 0.0025 * ndimage.gaussian_filter(fine, 1.0)

  def normals(h):
    south, east = np.gradient(h, 1 / k)
    n = np.dstack((-east, -south, np.ones_like(east)))
    n /= np.linalg.norm(n, axis=2, keepdims=True)
    return n * 0.5 + 0.5

  def save(array, target):
    Image.fromarray((np.clip(array, 0, 255)).astype(np.uint8)).save(target, quality=90)

  stem, extension = os.path.splitext(path)
  save(colour, path)
  save(normals(height) * 255, f"{stem}_norm{extension}")
  white = np.clip(snow * (1 + 0.1 * broad), 0, 0.96)[..., None]
  winter = colour * 0.93 * (1 - white) + np.array((222, 228, 236), np.float32) * white
  save(winter, f"{stem}-winter{extension}")
  save(normals(height * (1 - 0.6 * white[..., 0])) * 255, f"{stem}-winter_norm{extension}")


def parse_args(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  p.add_argument("-i", "--input", help="input .map file; standard input if omitted")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")
  p.add_argument("--terrain", metavar="IMAGE", help="the terrain map over the ground's extent, of roads (R), woods (G) "
                                                    "and water (B)")
  p.add_argument("--city", metavar="MASK", help="the city, white inside it, the same size as --terrain")
  p.add_argument("--buildings", metavar="MANIFEST", help="sceneryfu's manifest, whose buildings in the city are removed")
  p.add_argument("--fields", metavar="ENT", action="append", default=[],
                 help="a scenario of the map, on whose aerodromes' fields no terrace stands, nor close about them; repeatable")
  p.add_argument("--field-margin", type=float, default=FIELD_MARGIN,
                 help=f"how far about each of the --fields no terrace stands (default {FIELD_MARGIN:g})")
  p.add_argument("--detail", action="store_true", help="make the terraces detail brushes, which never split the BSP")
  p.add_argument("--seed", type=int, default=1916)
  p.add_argument("--landmark", nargs=4, action="append", default=[], metavar=("NAME", "X", "Y", "YAW"),
                 help="stand the manifest's building of this name here, facing this way; repeatable")
  p.add_argument("--paint", metavar="IMAGE", help="paint the terraces' texture here, with its normal map and winter's, "
                                                  "and do nothing else")
  args = p.parse_args(argv)
  if not args.paint and not (args.terrain and args.city and args.buildings):
    p.error("--terrain, --city and --buildings are needed, or --paint")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    if args.paint:
      paint(args.paint, args.seed)
      print(f"terracefu: painted {args.paint}, {PIXELS} x {PIXELS}", file=sys.stderr)
      return 0
    import numpy as np
    from PIL import Image
    terrain = np.asarray(Image.open(args.terrain).convert("RGB"))
    city = np.asarray(Image.open(args.city).convert("L")) > 127
    manifest = sceneryfu.load_manifest(args.buildings)
    entities = read_map(args.input)
    if not entities:
      raise TerraceError(f"{args.input or 'the input'} holds no map")
    removed, stood, length = build(entities, terrain, city, manifest, args.seed, args.detail, args.landmark,
                                   sceneryfu.aerodrome_fields(args.fields), args.field_margin)
    write_map(entities, args.output)
  except (TerraceError, sceneryfu.SceneryError, OSError) as e:
    print(f"terracefu: {e}", file=sys.stderr)
    return 1
  print(f"terracefu: took {removed} buildings out of the city; stood {stood} terraces along {length / 1000:.1f} km of "
        f"street", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
