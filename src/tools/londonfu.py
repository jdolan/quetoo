#!/usr/bin/env python3
"""Builds London house by house, as a list of where each terrace stands, which the aces client game draws.

  ... | blockfu.py ... --hide X0 Y0 X1 Y1 | londonfu.py --terrain IMAGE --city MASK --list charts/london/terraces.dat
      --models models/mapobjects/london [--within X0 Y0 X1 Y1] | standinfu.py ... -o map.map

Terraces of two to five houses line the streets of the city mask, then grow back to back into its blocks behind their
yards, with sheds in what ground is left. There are too many for the BSP, so they are not the map's brushes: each is
one of a few designs, a mesh that the client game draws wherever the list says, its walls and roof at any distance and
its chimneys, back additions, yard walls and garden near the aircraft. The map gains a misc_terraces entity that names
the list. blockfu's blocks stay as they are, undrawn, for aircraft to strike and the chart to show.

--rails RAILS keeps the terraces and sheds off a railway as blockfu's --rails does the blocks: none stands within 7 units (rails.KEEP_OFF) of a straight of a map's
`_rails.ent`, painted in the terrain map or not.
"""

import argparse
import math
import os
import random
import struct
import sys

import blockfu
import docksfu
import sceneryfu
import terracefu
from mapfile import CAULK, Entity, add_pipe_arguments, brush_planes, brush_vertices, read_piped_map, write_map
from toolcommon import Extent, add_city_arguments, load_city_images, tiling_noise, write_texture

HOUSE = 5.6  # a house's width: ten to the texture's span
HOUSES = (2, 5)  # a terrace's
STOREYS = (2, 3)
# the designs: a terrace's houses and storeys. A shed is the model after them
DESIGNS = [(houses, storeys) for houses in range(HOUSES[0], HOUSES[1] + 1) for storeys in STOREYS]
DEPTH = 8.4  # no deeper than its roof's band covers
EAVE_OVER = 0.25  # a design's eaves above its storeys
SETBACKS = tuple(range(6, 13))  # from a street's middle to a terrace's front, the nearest first
THREE_STOREYS = 0.45  # the share of the streets' terraces of three storeys; a third of it behind them
WAY_THROUGH = 0.2  # the share of terraces with a gap after them
STACK = (0.25, 0.7)  # a chimney stack's half-width along its terrace, and across it
STACK_OVER = (0.9, 1.6)  # how far it stands above the ridge
POT = (0.14, 0.45)  # a pot's half-width and height
ANNEX = 2.5  # a back addition's half-width, which two houses share
ANNEX_LONG = (3.5, 5.0)
ANNEX_RISE = 1.1  # how far its roof falls from the house to its end
YARD = 7.0  # how deep a yard is, where it is free
# how far within a yard's edges its ground is tried, so that the grid's cells that its house and its neighbours' yards
# take along those edges do not count against it
INSET = 1.2
BACK_TO_BACK = (1.5, 4.0)  # the passage between a yard and the terrace behind it
SHED = (6.0, 5.0, 3.6)  # a shed's width, depth and height
CLEAR_MARGIN = 0.3  # how far inside a rectangle's edges the grid's `clear` tries its ground: a bed is barred this much wider, that no wall stands within it
SHED_GRID = 9.0  # the spacing of the places where a shed may stand in what ground is left
TILE = 1000.0  # the city is built a square of this width at a time, each apart from the others
# each model material's span in metres, and its texture's size in pixels; the details' texture holds them in quarters,
# each QUARTER metres square
MATERIALS = {"brick": (4.0, 512), "slate": (4.0, 512), "pot": (1.0, 128), "garden": (16.0, 1024)}
QUARTERS = {"brick": (0, 0), "slate": (1, 0), "pot": (0, 1), "garden": (1, 1)}
QUARTER = 16.0
# the list: a header, the models' paths, then a record to each terrace: where its middle stands, its turn in 65536ths
# of a circle, and the models it wears at any distance and near by, NONE for none
MAGIC = b"TERR"
VERSION = 1
HEADER = "<4siii"
NAME = 64
RECORD = "<fffHBB"
NONE = 255
# the colour of the houses' brick by the atlas's ten houses, in runs: yellow stock, a rendered house, red brick and
# stock gone brown with soot; and the house that each design's texture starts from, so that a terrace is of a piece
HOUSE_STYLES = ("yellow",) * 4 + ("stucco",) + ("red",) * 3 + ("brown",) * 2
DESIGN_STARTS = {(2, 2): 8, (3, 2): 5, (4, 2): 0, (5, 2): 0, (2, 3): 5, (3, 3): 8, (4, 3): 1, (5, 3): 8}
BRICKS = {"yellow": ((180, 146, 88), (168, 134, 82), (188, 156, 100), (156, 128, 84)),
          "red": ((150, 74, 50), (134, 64, 46), (162, 86, 56)),
          "brown": ((112, 90, 68), (98, 80, 62), (126, 100, 74), (88, 76, 64)),
          "stucco": ((214, 204, 178), (204, 190, 160), (190, 186, 172))}
REARS = {"yellow": ((140, 116, 84), (150, 128, 92)), "red": ((132, 92, 70), (120, 86, 66)),
         "brown": ((108, 90, 70), (96, 82, 66)), "stucco": ((150, 128, 92), (126, 106, 82))}
# what each surface shines with, as its specular map says it: how brightly, and how sharply, from 0 to 1 of the
# material's specularity
SPECULARITY = 2.0  # the sharpest highlight, at a gloss of 1
REFLECTANCE = 56 / 255  # what every surface reflects, 0.04 linear as 8 bits: stone, brick, slate, clay, plaster, paint and glass alike


def shine(gloss):
  """What a surface of this gloss shines with: the reflectance that is the same for every one, as the brightness that `reflectance` turns back into it at the
  material's specularity, and its gloss."""
  return (REFLECTANCE / (8.0 / ((1.0 + SPECULARITY * gloss) ** 4 + 2.0)) ** (1.0 / 2.2), gloss)


WALL = shine(0.02)  # a broad, soft sheen, which the moon shows a city by
STONE = shine(0.1)
PAINT = shine(0.3)
GLASS = shine(1.0)
SLATE = shine(0.12)
TILES = shine(0.05)
LEAD = shine(0.2)
SOIL = shine(0.0)


class LondonError(ValueError):
  pass


# where the terraces stand


def terrace_row(start, along, away, houses, ground, rng, three):
  """A row of houses from `start`, `three` of them in ten of three storeys, or None where there is no ground."""
  long = houses * HOUSE
  ends = [start, (start[0] + along[0] * long, start[1] + along[1] * long)]
  corners = ends + [(e[0] + away[0] * DEPTH, e[1] + away[1] * DEPTH) for e in reversed(ends)]
  if (corners[1][0] - corners[0][0]) * (corners[2][1] - corners[0][1]) \
      - (corners[1][1] - corners[0][1]) * (corners[2][0] - corners[0][0]) < 0:
    corners.reverse()
  low = ground.lowest([(round(x, 3), round(y, 3)) for x, y in corners])
  if low is None:
    return None
  return {"start": start, "along": along, "away": away, "houses": houses, "low": low,
          "storeys": 3 if rng.random() < three else 2, "yard": False}


def at(row, u, w):
  """The point `u` along a row from where it starts, and `w` back from its front."""
  return (row["start"][0] + row["along"][0] * u + row["away"][0] * w,
          row["start"][1] + row["along"][1] * u + row["away"][1] * w)


def lay(grid, segments, ground, rng):
  """Stands terraces along the segments, the longest first; returns their rows."""
  rows = []

  def draw():
    return rng.randint(*HOUSES)

  def sizes(wish):
    return [(houses * HOUSE, DEPTH, houses) for houses in (wish, max(HOUSES[0], wish * 2 // 3), HOUSES[0])]

  def gap():  # at times a way through
    return rng.uniform(2, 5) if rng.random() < WAY_THROUGH else 0

  sites = terracefu.street_sites(grid, segments, rng, setbacks=SETBACKS, shortest=HOUSES[0] * HOUSE, miss=3, draw=draw,
                                 sizes=sizes, gap=gap)
  for start, along, away, _, long, _, houses in sites:
    row = terrace_row(start, along, away, houses, ground, rng, THREE_STOREYS)
    if row:
      rows.append(row)
      grid.take(start, along, away, long, DEPTH)
  return rows


def give_yard(grid, row):
  """A yard behind a row, where one is free."""
  long = row["houses"] * HOUSE
  if grid.clear(at(row, INSET, DEPTH + INSET), row["along"], row["away"], long - 2 * INSET, YARD - INSET):
    grid.take(at(row, 0, DEPTH), row["along"], row["away"], long, YARD)
    row["yard"] = True


def fill(grid, rows, ground, rng):
  """Gives each row its yard, then grows the block's inside from the rows: a terrace behind one, or one beyond either
  end, as long as any fits. Adds them to `rows`."""
  for row in rows:
    give_yard(grid, row)
  i = 0
  while i < len(rows):
    row = rows[i]
    i += 1
    along, away = row["along"], row["away"]
    gap = rng.uniform(*BACK_TO_BACK)
    behind = DEPTH + (YARD if row["yard"] else 0) + gap
    for u, w in ((0.0, behind), (row["houses"] * HOUSE + gap, 0.0), (None, 0.0)):
      for houses in (row["houses"], max(HOUSES[0], row["houses"] // 2), HOUSES[0]):
        start = at(row, u if u is not None else -houses * HOUSE - gap, w)
        if grid.clear(start, along, away, houses * HOUSE, DEPTH):
          new = terrace_row(start, along, away, houses, ground, rng, THREE_STOREYS / 3)
          if new:
            grid.take(start, along, away, houses * HOUSE, DEPTH)
            give_yard(grid, new)
            rows.append(new)
          break


def sheds(grid, rows, ground, rng):
  """Sheds in what ground is left, turned as the nearest row is: each as its middle, height and way."""
  import numpy as np
  from scipy.spatial import cKDTree
  if not rows:
    return []
  middles = cKDTree([at(r, r["houses"] * HOUSE / 2, DEPTH / 2) for r in rows])
  out = []
  step = int(SHED_GRID / terracefu.CELL)
  wide, deep, _ = SHED
  for i, j in zip(*np.nonzero(~grid.blocked[::step, ::step])):
    x = grid.x0 + (j * step + 0.5) * terracefu.CELL + rng.uniform(-1.5, 1.5)
    y = grid.y1 - (i * step + 0.5) * terracefu.CELL + rng.uniform(-1.5, 1.5)
    row = rows[middles.query((x, y))[1]]
    along, away = row["along"], row["away"]
    start = (x - along[0] * wide / 2 - away[0] * deep / 2, y - along[1] * wide / 2 - away[1] * deep / 2)
    cells = grid.points(start, along, away, wide, deep, 0.3, 0.8)
    if cells is None or grid.blocked[cells].any():
      continue
    under = ground.at(x, y)
    if under:
      grid.take(start, along, away, wide, deep)
      out.append((x, y, under[0], along))
  return out


def turn_of(along, away):
  """The turn, in 65536ths of a circle, that lays a design, built along x with its back toward y, along a row."""
  way = math.atan2(along[1], along[0])
  if along[0] * away[1] - along[1] * away[0] < 0:
    way += math.pi  # its back would lie the other way: turned about, the design's ends change places
  return int(round(way / (2 * math.pi) * 65536)) % 65536


def records(rows, shed_list, stood=()):
  """The list's records of the rows and sheds, and of the docks' buildings after them."""
  out = []
  for row in rows:
    design = DESIGNS.index((row["houses"], row["storeys"]))
    near = model_names().index(("near" if row["yard"] else "stacks") + str(design))
    x, y = at(row, row["houses"] * HOUSE / 2, DEPTH / 2)
    out.append((x, y, row["low"], turn_of(row["along"], row["away"]), design, near))
  shed = model_names().index("shed")
  for x, y, z, along in shed_list:
    out.append((x, y, z, turn_of(along, (-along[1], along[0])), shed, NONE))
  names = model_names() + docksfu.model_names()
  for kind, x, y, z, turn, _, _ in stood:
    out.append((x, y, z, turn, names.index(docksfu.models()[kind]["far"]), names.index(docksfu.models()[kind]["near"])))
  return out


def model_names():
  """The models' names, in the order that the list names them: the designs' from any distance, the shed, then each
  design's near by with its yard, and without."""
  return ([f"far{i}" for i in range(len(DESIGNS))] + ["shed"] + [f"near{i}" for i in range(len(DESIGNS))] +
          [f"stacks{i}" for i in range(len(DESIGNS))])


def write_list(path: str, names, terraces):
  """Writes the list of the terraces, their models named by `names`, paths under the game data."""
  os.makedirs(os.path.dirname(path) or ".", exist_ok=True)
  with open(path, "wb") as f:
    f.write(struct.pack(HEADER, MAGIC, VERSION, len(names), len(terraces)))
    for name in names:
      if len(name.encode()) >= NAME:
        raise LondonError(f"the model's path is too long for the list: {name}")
      f.write(name.encode().ljust(NAME, b"\0"))
    for record in terraces:
      f.write(struct.pack(RECORD, *record))


def read_list(path: str):
  """The list at `path`, as write_list writes it: its models' names, and its records as an array of x, y, z, turn, far
  and near."""
  import numpy as np
  with open(path, "rb") as f:
    data = f.read()
  head = struct.calcsize(HEADER)
  if len(data) < head or data[:4] != MAGIC:
    raise LondonError(f"{path} is not a list of terraces")
  _, version, models, count = struct.unpack_from(HEADER, data)
  if version != VERSION or len(data) != head + models * NAME + count * struct.calcsize(RECORD):
    raise LondonError(f"{path} is not a list of terraces of version {VERSION}")
  names = [data[head + i * NAME:head + (i + 1) * NAME].split(b"\0")[0].decode() for i in range(models)]
  kinds = [("x", "<f4"), ("y", "<f4"), ("z", "<f4"), ("turn", "<u2"), ("far", "u1"), ("near", "u1")]
  return names, np.frombuffer(data, dtype=kinds, offset=head + models * NAME, count=count)


def standing(entities):
  """The boxes of what stands in the map's func_walls, but for blockfu's undrawn blocks."""
  for e in entities:
    if e.classname != "func_wall":
      continue
    for lines in e.brushes:
      if all(f" {CAULK} " in line for line in lines):
        continue
      corners = brush_vertices(brush_planes(lines))
      if corners:
        xs, ys = [c[0] for c in corners], [c[1] for c in corners]
        yield min(xs), min(ys), max(xs), max(ys)


shared = None  # the images, the ground and what stands, which the workers that build the tiles inherit


def build_tile(tile):
  """The rows and sheds of one tile of the city."""
  import numpy as np
  terrain, city, ground, barred, laid, within, seed, extent, docks = shared
  i, j = tile
  x0, y0 = max(i * TILE, within[0]), max(j * TILE, within[1])
  x1, y1 = min((i + 1) * TILE, within[2]), min((j + 1) * TILE, within[3])
  c0, r1 = (int(v) for v in np.floor(extent.pixel(x0, y0)))
  c1, r0 = (int(v) for v in np.ceil(extent.pixel(x1, y1)))
  inside = np.zeros_like(city)
  cols, lines = np.arange(max(c0, 0), min(c1 + 1, city.shape[1])), np.arange(max(r0, 0), min(r1 + 1, city.shape[0]))
  if not len(cols) or not len(lines):
    return [], [], []
  xs, ys = extent.world(cols[None, :], lines[:, None])
  within_tile = (xs >= x0) & (xs < x1) & (ys >= y0) & (ys < y1)
  part = city[lines[0]:lines[-1] + 1, cols[0]:cols[-1] + 1] & within_tile
  if not part.any():
    return [], [], []
  inside[lines[0]:lines[-1] + 1, cols[0]:cols[-1] + 1] = part
  grid = terracefu.Grid(terrain, inside, ground.bounds)
  for bx0, by0, bx1, by1 in barred:
    if bx1 > x0 - 40 and bx0 < x1 + 40 and by1 > y0 - 40 and by0 < y1 + 40:
      grid.bar(bx0, by0, bx1, by1)
  for a, b, half in laid:
    if max(a[0], b[0]) + half > x0 - 40 and min(a[0], b[0]) - half < x1 + 40 and max(a[1], b[1]) + half > y0 - 40 and min(a[1], b[1]) - half < y1 + 40:
      grid.bar_strip(a, b, half + CLEAR_MARGIN)
  roads = (terrain[..., 0] > 127) & inside
  segments = terracefu.streets(roads, ground.bounds) if roads.any() else []
  rng = random.Random(f"{seed} {i} {j}")
  dock_tile = docks and docks["square"][0] < x1 and docks["square"][2] > x0 and docks["square"][1] < y1 and docks["square"][3] > y0
  if dock_tile:  # no terrace, yard or shed on ground by the water, where the docks stand
    zone = docksfu.zone(grid, docks["fields"], docks["square"], docks.get("works"))
    kept = grid.blocked[zone].copy()
    grid.blocked[zone] = True
  rows = lay(grid, segments, ground, rng)
  fill(grid, rows, ground, rng)
  stood, held = [], None
  if dock_tile:
    grid.blocked[zone] = kept
    stood = docksfu.stand(grid, ground, random.Random(f"docks {seed} {i} {j}"), docks["fields"], docks["square"], docks["strips"], docks["roads"], docks.get("works"))
    held = sheds(grid, rows, ground, rng)
    held = [s for s in held if not zone[min(max(int((grid.y1 - s[1]) / terracefu.CELL), 0), zone.shape[0] - 1), min(max(int((s[0] - grid.x0) / terracefu.CELL), 0), zone.shape[1] - 1)]]
  else:
    held = sheds(grid, rows, ground, rng)
  return rows, held, stood


def place(entities, terrain, city, within=None, seed=1916, jobs=1, rails=(), docks=None):
  """The rows of houses and the sheds of the city, within the rectangle `within` or all of it, none within the strips `rails` (a, b, half) of a railway."""
  global shared
  import multiprocessing
  import numpy as np
  ground = sceneryfu.Ground(entities)
  extent = Extent(ground.bounds, city.shape)
  within = within or ground.bounds
  rows_, cols = np.nonzero(city)
  xs, ys = extent.world(cols, rows_)
  keep = (xs >= within[0]) & (xs < within[2]) & (ys >= within[1]) & (ys < within[3])
  tiles = sorted({(int(a), int(b)) for a, b in zip(np.floor(xs[keep] / TILE), np.floor(ys[keep] / TILE))})
  shared = terrain, city, ground, list(standing(entities)), list(rails), within, seed, extent, docks
  if jobs > 1 and len(tiles) > 1:
    with multiprocessing.get_context("fork").Pool(jobs) as pool:
      built = pool.map(build_tile, tiles, chunksize=1)
  else:
    built = [build_tile(tile) for tile in tiles]
  shared = None
  return [row for rows, _, _ in built for row in rows], [shed for _, held, _ in built for shed in held], [d for _, _, stood in built for d in stood]


# the designs' models


def design_row(houses, storeys):
  """A design's terrace, built about the origin along x, its front to the south."""
  return {"start": (-houses * HOUSE / 2, -DEPTH / 2), "along": (1.0, 0.0), "away": (0.0, 1.0), "houses": houses,
          "storeys": storeys, "eave": terracefu.STOREYS[storeys] + EAVE_OVER}


def shell(houses, storeys, rng):
  """A design's walls, gables and roof, as terracefu's brush has them: each face's corners in turn, its normal and its
  texture coordinates."""
  import numpy as np
  import re
  row = design_row(houses, storeys)
  origin = at(row, 0, DEPTH / 2)
  texel = terracefu.SPAN / terracefu.PIXELS
  offset = (DESIGN_STARTS[houses, storeys] * terracefu.PIXELS / 10 - origin[0] / texel) % terracefu.PIXELS
  faces = (f"front{storeys}", "rear", "slate" if rng.random() < 0.8 else "tile", storeys)
  lines = terracefu.terrace(origin, row["along"], (0.0, -1.0), houses * HOUSE, DEPTH, -1, row["eave"], faces, offset,
                            "shell")
  planes = brush_planes(lines)
  corners = brush_vertices(planes)
  out = []
  for line, plane in zip(lines, planes):
    if " shell " not in line:
      continue  # the caulked foot
    axes = [[float(v) for v in m.split()] for m in re.findall(r"\[ ([^\]]+) \]", line)]
    scale = float(line.split()[-1])
    n = np.array(plane.normal)
    on = [np.array(c) for c in corners if abs(n @ np.array(c) - plane.dist) < 1e-2]
    middle = sum(on) / len(on)
    u = (on[0] - middle) / np.linalg.norm(on[0] - middle)
    v = np.cross(n, u)
    on.sort(key=lambda p: math.atan2((p - middle) @ v, (p - middle) @ u))
    uvs = [tuple((p @ np.array(axis[:3]) / scale + axis[3]) / terracefu.PIXELS for axis in axes) for p in on]
    out.append(([tuple(p) for p in on], tuple(n), uvs))
  return out


def box(row, u, w, half_u, half_w, z0, z1, material):
  """The faces of a box that stands about a point of a row, turned with it: its four sides and its top."""
  ring = [at(row, u + du * half_u, w + dw * half_w) for du, dw in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
  along, away = row["along"], row["away"]
  normals = ((-away[0], -away[1]), (along[0], along[1]), (away[0], away[1]), (-along[0], -along[1]))
  faces = []
  for i, (nx, ny) in enumerate(normals):
    a, b = ring[i], ring[(i + 1) % 4]
    faces.append((material, [(*a, z0), (*b, z0), (*b, z1), (*a, z1)], (nx, ny, 0.0)))
  faces.append((material, [(*p, z1) for p in ring], (0.0, 0.0, 1.0)))
  return faces


def chimneys(row, rng):
  """A stack astride the ridge on each party wall of a row and at its ends, each with its pots."""
  ridge = row["eave"] + DEPTH / 2 * math.tan(terracefu.PITCH)
  half_u, half_w = STACK
  long = row["houses"] * HOUSE
  faces = []
  for k in range(row["houses"] + 1):
    u = min(max(k * HOUSE, half_u), long - half_u)
    top = ridge + rng.uniform(*STACK_OVER)
    faces += box(row, u, DEPTH / 2, half_u, half_w, ridge - half_w * math.tan(terracefu.PITCH) - 0.3, top, "brick")
    for side in (-0.36, 0.36):
      faces += box(row, u, DEPTH / 2 + side, POT[0], POT[0], top, top + POT[1] * rng.uniform(0.8, 1.2), "pot")
  return faces


def annex(row, k, rng):
  """The back addition that two houses share, astride the party wall `k` of a row, its roof falling from the house."""
  u, w0 = k * HOUSE, DEPTH
  w1 = w0 + min(rng.uniform(*ANNEX_LONG), YARD - 1.5)
  eave = 4.4 if row["storeys"] == 2 else 5.4
  head = eave + ANNEX_RISE
  foot = -0.5
  near, far = [at(row, u + du, w0) for du in (-ANNEX, ANNEX)], [at(row, u + du, w1) for du in (-ANNEX, ANNEX)]
  (ax, ay), (wx, wy) = row["along"], row["away"]
  faces = [("brick", [(*far[0], foot), (*far[1], foot), (*far[1], eave), (*far[0], eave)], (wx, wy, 0.0))]
  for side, sign in ((0, -1), (1, 1)):
    faces.append(("brick", [(*near[side], foot), (*far[side], foot), (*far[side], eave), (*near[side], head)],
                  (ax * sign, ay * sign, 0.0)))
  faces.append(("slate", [(*near[0], head), (*near[1], head), (*far[1], eave), (*far[0], eave)], (0.0, 0.0, 1.0)))
  faces += box(row, u, w1 - 0.6, 0.3, 0.3, eave - 0.1, eave + 1.1, "brick")  # the scullery's chimney
  return faces


class Flat:
  """Level ground, which a design stands on."""

  def at(self, x, y):
    return 0.0, (0, 0, 1)


def near_faces(houses, storeys, yard, rng):
  """What stands about a design: its chimneys, and with `yard` its back additions, yard walls and garden."""
  row = design_row(houses, storeys)
  faces = chimneys(row, rng)
  if not yard:
    return faces
  for k in range(1, houses, 2):
    faces += annex(row, k, rng)
  walls = [(at(row, k * HOUSE, DEPTH + YARD), at(row, (k + 1) * HOUSE, DEPTH + YARD)) for k in range(houses)]
  walls += [(at(row, k * HOUSE, DEPTH), at(row, k * HOUSE, DEPTH + YARD)) for k in range(houses + 1)]
  for a, b in walls:
    faces += [("brick", corners, normal) for corners, normal in terracefu.wall(a, b, Flat())]
  for k in range(houses):
    faces.append(("garden", [(*at(row, k * HOUSE, DEPTH), 0.1), (*at(row, (k + 1) * HOUSE, DEPTH), 0.1),
                             (*at(row, (k + 1) * HOUSE, DEPTH + YARD), 0.1), (*at(row, k * HOUSE, DEPTH + YARD), 0.1)],
                  (0.0, 0.0, 1.0)))
  return faces


def quartered(material, corners, normal):
  """A face's texture coordinates within its material's quarter of the details' texture."""
  nx, ny, nz = normal
  flat = [(x, y) for x, y, z in corners] if nz > 0.5 else [(y * nx - x * ny, -z) for x, y, z in corners]
  u0, v0 = min(p[0] for p in flat), min(p[1] for p in flat)
  qu, qv = QUARTERS[material]
  return [(qu / 2 + (0.25 + u - u0) / (2 * QUARTER), qv / 2 + (0.25 + v - v0) / (2 * QUARTER)) for u, v in flat]


def shed_faces():
  """A shed, its walls in the backs' band of the terraces' texture and its roof in the slates'."""
  wide, deep, high = SHED
  row = {"start": (-wide / 2, -deep / 2), "along": (1.0, 0.0), "away": (0.0, 1.0)}
  tops = {name: terracefu.band(name)[0] / terracefu.PIXELS for name in ("rear", "slate")}
  faces = []
  for _, corners, normal in box(row, wide / 2, deep / 2, wide / 2, deep / 2, -1.0, high, "brick"):
    top = normal[2] > 0.5
    nx, ny, _ = normal
    flat = [(x, y) for x, y, z in corners] if top else [(y * nx - x * ny, high - z) for x, y, z in corners]
    u0, v0 = min(p[0] for p in flat), min(p[1] for p in flat)
    band = tops["slate" if top else "rear"] + 0.5 / terracefu.SPAN
    faces.append((corners, normal, [((u - u0) / terracefu.SPAN, band + (v - v0) / terracefu.SPAN) for u, v in flat]))
  return faces


def write_model(path: str, material: str, faces):
  """Writes a mesh of one material, its faces each (corners, normal, texture coordinates from the top left)."""
  lines = [f"usemtl {material}"]
  vertexes = normals = 0
  for corners, normal, uvs in faces:
    a, b, c = corners[0], corners[1], corners[2]
    u, v = [b[k] - a[k] for k in range(3)], [c[k] - a[k] for k in range(3)]
    turn = ((u[1] * v[2] - u[2] * v[1]) * normal[0] + (u[2] * v[0] - u[0] * v[2]) * normal[1] +
            (u[0] * v[1] - u[1] * v[0]) * normal[2])
    # aces's models wind clockwise, seen from the way they face
    order = range(len(corners)) if turn < 0 else range(len(corners) - 1, -1, -1)
    low = min(p[2] for p in corners)
    for k in order:
      x, y, z = corners[k]
      shade = " 0.55 0.55 0.55" if abs(normal[2]) < 0.5 and z <= low + 0.01 else ""  # a wall's foot
      lines.append(f"v {x:.2f} {z:.2f} {y:.2f}{shade}")
      lines.append(f"vt {uvs[k][0]:.5f} {-uvs[k][1]:.5f}")  # the loader turns v over
    lines.append(f"vn {normal[0]:.4f} {normal[2]:.4f} {normal[1]:.4f}")
    normals += 1
    for k in range(1, len(corners) - 1):
      lines.append("f " + " ".join(f"{vertexes + m + 1}/{vertexes + m + 1}/{normals}" for m in (0, k, k + 1)))
    vertexes += len(corners)
  with open(path, "w") as f:
    f.write("\n".join(lines) + "\n")


def models_root(directory: str) -> str:
  """A models' directory as the game names it, from models/ on."""
  full = os.path.abspath(directory).replace(os.sep, "/")
  if "/models/" not in full:
    raise LondonError(f"{directory} is not under a game data's models/")
  return full[full.index("/models/") + 1:]


def write_models(directory: str, seed: int = 1916):
  """Writes the designs' models and their two textures under `directory`, a game data's models/... directory. Returns
  the models' paths, as the list names them."""
  os.makedirs(directory, exist_ok=True)
  root = models_root(directory)
  material = root[len("models/"):]
  rng = random.Random(seed)
  for i, (houses, storeys) in enumerate(DESIGNS):
    write_model(os.path.join(directory, f"far{i}.obj"), f"{material}/terraces", shell(houses, storeys, rng))
    for name, yard in (("near", True), ("stacks", False)):
      faces = near_faces(houses, storeys, yard, random.Random(seed + i))
      write_model(os.path.join(directory, f"{name}{i}.obj"), f"{material}/details",
                  [(corners, normal, quartered(m, corners, normal)) for m, corners, normal in faces])
  write_model(os.path.join(directory, "shed.obj"), f"{material}/terraces", shed_faces())
  paint(os.path.join(directory, "terraces.jpg"), seed)
  paint_details(os.path.join(directory, "details.jpg"), seed)
  for name in ("terraces", "details"):
    with open(os.path.join(directory, f"{name}.mat"), "w") as f:
      f.write(f"{{\n\tdiffusemap {material}/{name}\n\troughness 1.3\n\tspecularity {SPECULARITY:g}\n}}\n")
  return [f"{root}/{name}.obj" for name in model_names()]


# the textures


class Canvas:
  """A texture being painted: its colours, its height in metres out of the surface, and where snow lies, over `span`
  metres of `pixels` texels. It wraps round in its width."""

  def __init__(self, pixels: int, span: float):
    import numpy as np
    self.pixels, self.span, self.k = pixels, span, pixels / span
    self.colour = np.zeros((pixels, pixels, 3), np.float32)
    self.height = np.zeros((pixels, pixels), np.float32)
    self.snow = np.zeros((pixels, pixels), np.float32)
    self.shine = np.zeros((pixels, pixels, 2), np.float32) + np.array(WALL, np.float32)

  def cells(self, left, top, width, tall):
    """The rows' slice and the columns' slices of a rectangle in metres from the top left."""
    r0, r1 = max(int(round(top * self.k)), 0), min(int(round((top + tall) * self.k)), self.pixels)
    c0, c1 = int(round(left * self.k)), int(round((left + width) * self.k))
    start = c0 % self.pixels
    spans = [(start, min(start + c1 - c0, self.pixels)), (0, max(start + c1 - c0 - self.pixels, 0))]
    return slice(r0, max(r1, r0)), [slice(a, b) for a, b in spans if b > a]

  def rect(self, left, top, width, tall, value=None, lift=None, snow=None, shine=None):
    rows, columns = self.cells(left, top, width, tall)
    for cols in columns:
      if value is not None:
        self.colour[rows, cols] = value
      if lift is not None:
        self.height[rows, cols] = lift
      if snow is not None:
        self.snow[rows, cols] = snow
      if shine is not None:
        self.shine[rows, cols] = shine

  def shade(self, left, top, width, tall, factor):
    rows, columns = self.cells(left, top, width, tall)
    for cols in columns:
      self.colour[rows, cols] *= factor

  def bricks(self, left, top, width, tall, base, rng, course=0.15, length=0.24, mortar=(168, 158, 142)):
    import numpy as np
    base = np.array(base, np.float32)
    self.rect(left, top, width, tall, mortar, -0.012, shine=WALL)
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
  canvas.rect(x - 0.09, y - 0.28, w + 0.18, 0.28, lintel, 0.035, shine=STONE)
  for i in range(7):
    canvas.rect(x - 0.09 + i * (w + 0.18) / 7, y - 0.28, 0.018, 0.28, tuple(c * 0.8 for c in lintel), 0.015)
  canvas.rect(x - 0.02, y - 0.02, w + 0.04, h + 0.04, (222, 218, 204), -0.05, shine=PAINT)
  blind = rng.random() < 0.3
  for half, (top, tall) in enumerate(((y + 0.07, h / 2 - 0.1), (y + h / 2 + 0.03, h / 2 - 0.1))):
    for i in range(6):
      tone = 24 + 34 * (i + half * 6) / 12 + rng.uniform(-4, 4)
      canvas.rect(x + 0.07, top + i * tall / 6, w - 0.14, tall / 6 + 0.012, (tone * 0.82, tone * 0.96, tone * 1.18), -0.12, shine=GLASS)
    if blind and not half:
      canvas.rect(x + 0.07, top, w - 0.14, tall * rng.uniform(0.3, 0.9), (196, 186, 158), -0.11)
    canvas.rect(x + w / 2 - 0.022, top, 0.044, tall, (214, 210, 196), -0.09, shine=PAINT)
  canvas.rect(x - 0.12, y + h + 0.02, w + 0.24, 0.11, (196, 188, 170), 0.09, snow=0.95, shine=STONE)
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
  stucco = BRICKS["stucco"]
  doors = ((48, 76, 56), (116, 42, 36), (38, 52, 88), (44, 38, 34), (96, 62, 40))

  def front(name, storeys):
    top, rows = (v / k for v in terracefu.band(name))
    wall = terracefu.STOREYS[storeys]
    ground = top + rows - terracefu.PLINTH
    for house in range(10):
      x = house * HOUSE
      plastered = HOUSE_STYLES[house] == "stucco"
      base = rng.choice(BRICKS[HOUSE_STYLES[house]])
      if plastered:
        canvas.rect(x, top, HOUSE, rows, base, 0.0, shine=STONE)
      else:
        canvas.bricks(x, top, HOUSE, rows, base, rng)
      each = wall / storeys
      lintel = rng.choice(((174, 92, 60), (208, 198, 176), (190, 150, 110)))
      ground_floor = None if plastered or rng.random() < 0.45 else rng.choice(stucco)
      if ground_floor:
        canvas.rect(x, ground - each, HOUSE, each, ground_floor, 0.03, shine=STONE)
        for y in np.arange(ground - each + 0.3, ground, 0.32):
          canvas.rect(x, y, HOUSE, 0.028, tuple(c * 0.78 for c in ground_floor), 0.0)
      left = house % 2 == 0  # doors lie in pairs
      door = x + (0.55 if left else HOUSE - 0.55 - 1.05)
      canvas.rect(door - 0.18, ground - 2.95, 1.41, 2.95, (216, 208, 188), 0.06, shine=STONE)
      colour = rng.choice(doors)
      canvas.rect(door, ground - 2.3, 1.05, 2.3, colour, -0.1, shine=PAINT)
      for px, py, pw, ph in ((0.12, -2.15, 0.34, 0.85), (0.59, -2.15, 0.34, 0.85), (0.12, -1.12, 0.34, 0.9),
                             (0.59, -1.12, 0.34, 0.9)):
        canvas.rect(door + px, ground + py, pw, ph, tuple(c * 0.72 for c in colour), -0.14)
      canvas.rect(door, ground - 2.75, 1.05, 0.38, (62, 74, 92), -0.1, shine=GLASS)
      canvas.rect(door + 0.5, ground - 2.75, 0.05, 0.38, (220, 216, 202), -0.08)
      canvas.rect(door - 0.25, ground - 0.12, 1.55, 0.14, (188, 182, 168), 0.12, snow=0.9, shine=STONE)
      # a bay's two sashes beside the door
      bay = x + (2.3 if left else 0.55)
      canvas.rect(bay - 0.15, ground - 2.95, 2.9, 2.35, (210, 202, 182), 0.07, shine=STONE)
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
      canvas.rect(x, ground - wall, HOUSE, 0.3, (192, 180, 156), 0.13, snow=0.8, shine=STONE)  # the parapet's coping
      canvas.rect(x, ground - wall + 0.3, HOUSE, 0.06, (84, 70, 58), 0.05)
      canvas.shade(x, ground - wall + 0.36, HOUSE, 0.16, 0.72)
      canvas.shade(x, ground - wall + 0.52, HOUSE, 0.5, 0.9)  # soot under it
      canvas.rect(x, ground, HOUSE, terracefu.PLINTH, (108, 94, 76), 0.04)
      canvas.rect(x + (1.9 if left else 1.0), ground + 0.25, 1.1, 0.55, (30, 32, 36), -0.12, shine=GLASS)  # a light
      canvas.rect(x - 0.06, ground - wall, 0.12, wall, (56, 54, 52), 0.09)  # the pipe on the party wall
      canvas.shade(x + 0.06, ground - wall, 0.1, wall, 0.72)

  def rear(name):
    top, rows = (v / k for v in terracefu.band(name))
    ground = top + rows - terracefu.PLINTH
    for house in range(10):
      x = house * HOUSE
      canvas.bricks(x, top, HOUSE, rows, rng.choice(REARS[HOUSE_STYLES[house]]), rng)
      for floor in range(3):
        foot = ground - floor * 3.0
        sash(canvas, x + rng.uniform(0.5, 1.0), foot - 2.3, 0.95, 1.45, rng, (150, 84, 60))
        canvas.rect(x + 3.2, foot - 2.0, 0.7, 0.85, (214, 210, 198), -0.06)
        canvas.rect(x + 3.26, foot - 1.94, 0.58, 0.73, (44, 52, 66), -0.1, shine=GLASS)
      canvas.rect(x + 4.3, ground - 2.0, 0.9, 2.0, rng.choice(doors), -0.1)
      canvas.rect(x + 2.5, top, 0.1, rows, (58, 56, 54), 0.08)
      canvas.rect(x - 0.05, top, 0.1, rows, (90, 76, 60), 0.05)
      canvas.shade(x, top, HOUSE, rng.uniform(0.6, 1.6), 0.85)

  def roof(name, base, spread, ridge, course, tile, shine):
    top, rows = (v / k for v in terracefu.band(name))
    for i in range(int(rows / course) + 1):
      y = top + i * course
      tall = min(course, top + rows - y)
      if tall <= 0:
        break
      x = -(i % 2) * tile / 2
      while x < canvas.span - tile / 4:
        canvas.rect(x, y, tile + 0.01, tall, np.array(base, np.float32) * (1 + rng.uniform(-spread, spread)), 0.0,
                    shine=shine)
        x += tile
      r0, r1 = int(round(y * k)), int(round((y + tall) * k))
      canvas.height[r0:r1] += np.linspace(0, 0.05, r1 - r0, dtype=np.float32)[:, None]
      canvas.shade(0, y, canvas.span, 0.06, 0.46)
    r0, r1 = int(top * k), int((top + rows) * k)
    canvas.snow[r0:r1] = 0.86
    canvas.colour[r0:r1] *= (1 + 0.07 * broad[r0:r1] + 0.05 * patchy[r0:r1])[..., None]
    for x in np.arange(0, canvas.span - 0.01, 0.45):  # the ridge's tiles
      canvas.rect(x, top, 0.43, 0.3, np.array(ridge, np.float32) * rng.uniform(0.9, 1.15), 0.12, shine=LEAD)
    canvas.shade(0, top + 0.3, canvas.span, 0.09, 0.62)
    for house in range(10):  # the party walls, which stand above the roof with their coping
      x = house * HOUSE
      canvas.rect(x - 0.17, top, 0.34, rows, (200, 188, 164), 0.16, snow=0.6, shine=STONE)
      for y in np.arange(top, top + rows - 0.6, 0.6):
        canvas.rect(x - 0.17, y, 0.34, 0.03, (112, 100, 84), 0.12)
      canvas.shade(x + 0.17, top, 0.2, rows, 0.45)
      if rng.random() < 0.3:  # a skylight
        sx, sy = x + rng.uniform(1.0, 3.6), top + rng.uniform(1.6, 3.6)
        canvas.rect(sx, sy, 0.9, 0.8, (196, 192, 180), 0.08)
        canvas.rect(sx + 0.08, sy + 0.08, 0.74, 0.64, (86, 108, 132), 0.05, shine=GLASS)

  front("front3", 3)
  front("front2", 2)
  rear("rear")
  roof("tile", (150, 88, 64), 0.2, (124, 72, 54), 0.3, 0.25, TILES)
  roof("slate", (66, 72, 92), 0.22, (176, 98, 66), 0.34, 0.32, SLATE)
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
  # the roofs, rears and gables are what is seen from the air, and are flatter than the fronts: each is stretched
  # about its own mean
  for name, gain in (("rear", 1.35), ("tile", 1.5), ("slate", 1.6), ("gable", 1.5)):
    top, rows = (v / k for v in terracefu.band(name))
    part = colour[int(top * k):int((top + rows) * k)]
    mean = part.mean(axis=(0, 1))
    colour[int(top * k):int((top + rows) * k)] = np.clip(mean + (part - mean) * gain, 0, 255)
  height = ndimage.gaussian_filter(height, (1.2, 1.2), mode="wrap") * 1.8
  height += 0.0022 * ndimage.gaussian_filter(fine, 0.8) + 0.005 * ndimage.gaussian_filter(patchy, 2.0)
  write_texture(path, colour, height, canvas.snow * (1 + 0.1 * broad), k, canvas.shine, SPECULARITY)


def material(name: str, seed: int = 1916):
  """A model material's colours, height in metres, snow and shine."""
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
  else:  # garden
    canvas.colour[:] = (106, 92, 68)  # earth
    grass = np.clip((broad + 0.7 * patchy - 0.1) * 2, 0, 1)[..., None]
    canvas.colour += (np.array((86, 100, 54), np.float32) - canvas.colour) * grass
    for _ in range(90):  # beds, flags, sheds' felt and washing
      x, y, w, h = rng.uniform(0, span), rng.uniform(0, span - 3), rng.uniform(0.8, 2.6), rng.uniform(0.6, 2.2)
      canvas.rect(x, y, w, h, rng.choice(((138, 132, 118), (122, 112, 96), (74, 62, 46), (70, 70, 74), (128, 82, 62))))
    for _ in range(50):
      canvas.rect(rng.uniform(0, span), rng.uniform(0, span - 1), rng.uniform(0.3, 0.8), rng.uniform(0.2, 0.5),
                  (206, 204, 196))
  colour = canvas.colour * (1 + 0.07 * fine + 0.06 * broad + 0.05 * patchy)[..., None]
  canvas.shine[:] = {"brick": WALL, "slate": SLATE, "pot": TILES, "garden": SOIL}[name]
  return colour, canvas.height + 0.002 * fine, snow + 0.1 * broad, canvas.shine


def paint_details(path: str, seed: int = 1916):
  """Draws the details' texture at `path`, the materials each tiled over a quarter of it."""
  import numpy as np
  from PIL import Image
  per_metre = 64
  half = int(QUARTER * per_metre)
  sheets = [np.zeros((2 * half, 2 * half, 3), np.float32), np.zeros((2 * half, 2 * half), np.float32),
            np.zeros((2 * half, 2 * half), np.float32), np.zeros((2 * half, 2 * half, 2), np.float32)]
  for name, (qu, qv) in QUARTERS.items():
    span = MATERIALS[name][0]
    size = int(span * per_metre)
    for sheet, part in zip(sheets, material(name, seed)):
      bands = part[..., None] if part.ndim == 2 else part
      small = np.stack([np.asarray(Image.fromarray(bands[..., c]).resize((size, size), Image.BOX))
                        for c in range(bands.shape[2])], axis=-1)
      tiled = np.tile(small, (int(QUARTER / span), int(QUARTER / span), 1))
      sheet[qv * half:(qv + 1) * half, qu * half:(qu + 1) * half] = tiled[..., 0] if part.ndim == 2 else tiled
  write_texture(path, sheets[0], sheets[1], sheets[2], per_metre, sheets[3], SPECULARITY)


# the command


def lane_strips(path, half):
  """A strip, as (a, b, half), along each link of the chains of `path_corner`s that the .ent at `path` holds: the lorries' lanes."""
  from mapfile import read_map
  corners = {e.keys.get("targetname"): e for e in read_map(path) if e.classname == "path_corner"}
  strips = []
  for e in corners.values():
    follow = corners.get(e.keys.get("target"))
    if follow:
      a, b = (tuple(float(v) for v in c.keys["origin"].split()[:2]) for c in (e, follow))
      strips.append((a, b, half))
  return strips


def water_of(terrain, entities):
  """The fields of the distance to the water and the way to it, over the terrain map's pixels, for the extent of the ground."""
  ground = sceneryfu.Ground(entities)
  return docksfu.water_fields(terrain, ground.bounds[2] - ground.bounds[0])


def solids(stood, ground_level=0.0):
  """One func_wall whose brushes are the undrawn solids of the docks' buildings' rectangles."""
  import numpy as np
  rng = random.Random(1916)
  wall = Entity({"classname": "func_wall"})
  wall.brushes = []
  for kind, ox, oy, z, _, _, rects in stood:
    top = z + docksfu.models()[kind]["top"]
    for corners in rects:
      wall.brushes.append(blockfu.block([(float(x), float(y)) for x, y in corners], math.floor(z - 1), top, rng, hidden=True))
  return wall


def build(entities, terrain, city, list_path, models, within=None, seed=1916, jobs=1, rails=None, docks=None, lanes=None, docks_class=None):
  """Places the city's terraces, writes their models under `models` and their list to `list_path`, and names the list in
  the map, none within KEEP_OFF of the straights of the `rails` file. With `docks`, a rectangle, its free ground by the water holds the docks
  of the building set, and no shed. Returns (terraces, houses, sheds), and the docks' buildings as a fourth, a list."""
  if entities[0].classname != "worldspawn":
    raise LondonError("the map does not begin with its worldspawn")
  if terrain.shape[:2] != city.shape:
    raise LondonError("the city mask and the terrain map differ in size")
  full = os.path.abspath(list_path).replace(os.sep, "/")
  if "/charts/" not in full:
    raise LondonError(f"{list_path} is not under a game data's charts/")
  from terrainfu import rails as railways
  trial = None
  if docks:
    trial = {"square": tuple(docks), "strips": lane_strips(lanes, 6.0) if lanes else [], "roads": (terrain[..., 0] > 127).astype(float)}
    if docks_class:
      *fields, works = docksfu.dock_class(terrain, sceneryfu.Ground(entities).bounds[2] - sceneryfu.Ground(entities).bounds[0], docksfu.read_class(docks_class))
      config = docksfu.read_class(docks_class)
      trial.update(fields=tuple(fields), works=works)
      boxes = config.get("clear_roads", [])  # a street of what the XCF clears is no lane: the docks stand there
      inside = lambda p: any(b[0] <= p[0] <= b[2] and b[1] <= p[1] <= b[3] for b in boxes)
      trial["strips"] = [s for s in trial["strips"] if not (inside(s[0]) and inside(s[1]))]
    else:
      trial["fields"] = water_of(terrain, entities)
  rows, held, stood = place(entities, terrain, city, within, seed, jobs, railways.strips(rails, LondonError) if rails else (), trial)
  names = write_models(models, seed) + (docksfu.model_names() if docks else [])
  write_list(list_path, names, records(rows, held, stood))
  entities.append(Entity({"classname": "misc_terraces", "list": full[full.index("/charts/") + 1:], "origin": "0 0 1000"}))
  if stood:
    entities.append(solids(stood))
  return len(rows), sum(r["houses"] for r in rows), len(held), stood


def add_arguments(p):
  """The options of the tool, on the parser `p`."""
  add_pipe_arguments(p)
  add_city_arguments(p, required=True)
  p.add_argument("--list", metavar="FILE", required=True, help="where to write the list of the terraces, under the game "
                                                               "data's charts/")
  p.add_argument("--models", metavar="DIR", required=True, help="where to write the designs' models and textures, under "
                                                                "the game data's models/")
  p.add_argument("--within", type=float, nargs=4, metavar=("X0", "Y0", "X1", "Y1"), help="build this rectangle alone")
  p.add_argument("--rails", metavar="RAILS", help="no terrace or shed within the half width of a bed of the path_corner chains of this .ent, as `terrainfu railnet` writes it")
  p.add_argument("--jobs", type=int, default=os.cpu_count() or 1, help="how many tiles to build at once")
  p.add_argument("--seed", type=int, default=1916)
  p.add_argument("--docks", type=float, nargs=4, metavar=("X0", "Y0", "X1", "Y1"), help="stand docks and works of the building set on the free ground by the water within this rectangle, as a trial")
  p.add_argument("--docks-class", metavar="JSON", help="what counts as dock water, and what is kept clear, as docksfu's dock_class reads it (default: all the map's water)")
  p.add_argument("--lanes", metavar="ENT", help="the .ent whose chains of path_corners are the lorries' lanes, which the docks keep clear")


def parse_args(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  add_arguments(p)
  return p.parse_args(argv)


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    terrain, city = load_city_images(args.terrain, args.city, LondonError)
    entities = read_piped_map(args.input, LondonError)
    stood, houses, held, docks = build(entities, terrain, city, args.list, args.models, args.within, args.seed, args.jobs, args.rails, args.docks, args.lanes, args.docks_class)
    write_map(entities, args.output)
  except (LondonError, terracefu.TerraceError, sceneryfu.SceneryError, OSError) as e:
    print(f"londonfu: {e}", file=sys.stderr)
    return 1
  print(f"londonfu: stood {stood} terraces of {houses} houses, and {held} sheds" + (f", and {len(docks)} docks' buildings" if args.docks else ""), file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
