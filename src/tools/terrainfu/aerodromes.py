"""Lay a road from each of a map's aerodromes to the nearest road, as a layer of its layered GIMP file.

A map's aerodromes are flat fields with their hangars along the back, behind the line that aircraft spawn on and take off
from. A lorry that unloads at the hangars wants a road, and a pilot who has lost his bearings wants one to follow home, as
wide and as plain from the air as the other main roads. This lays one from each field to the nearest road that the map
already has, as `terrainfu roads` lays a road: the path of least effort over the ground, which climbs little, crosses no
river, skirts the woods and runs on along any road that it meets. What it adds to that:

- The road ends behind the hangars, at a lorry's apron: 22 units behind the back wall of the end hangar of the row, and
  never in the field. It does not enter a field's landing ground, beside the box that the aerodrome entity gives it and a
  margin, or cross the line that aircraft take off and land along, the axis of that box carried on beyond it. It keeps off
  the other fields too, the buildings that the map stands, and the guns and nests, which keep off their own.
- It is made at the terrain map's own pixels, and its ends are where they are asked, not at the nearest of a coarse grid's
  cells.
- The front is a wall, as a river is: no army's lorries drive across the trenches, and a pilot who follows a road home must
  not be led over the lines. The road keeps out of the front's mask where it is a half or more, the band as it is painted, and
  the shelled ground's fade beyond it costs more. A field that no road reaches without crossing the water or the front is said,
  and left without one.
- It joins the roads that lead to villages, not a lane to a gun, nor to a farm: a branch of the roads shorter than
  --spur is left out of the roads that it reaches for.
- A piece of road that the painting leaves apart from the rest, a village or two and an aerodrome with no road to the others, is
  joined to them by a link (--link X1 Y1 X2 Y2: a point on the stranded road, a point on the road to reach): the same path of least
  effort, from all of the first road's pixels to all of the second's, by the same rules, and a road that is not water-cut from either.
- It is a layer of its own in the `.xcf`, `roads-aerodromes`: a road as any other of the group `roads`, the terrain map's
  red, wherever it is, but not where `sceneryfu` stands its houses and farms. Those stand at random along the edges of the
  roads, and a road more would change where every one of them stands, so that `terrainfu xcf` writes the terrain map
  without the layers that end in `-aerodromes` as `<map>-houses.png`, for it to read. The woods are cleared from the road, a
  texel beyond its edges, in the terrain map that the rest reads.
- Trees line its sides, as they line a share of the other roads, in long stretches: the layer `forest-aerodromes`, of the
  group `forest`, the terrain map's green, laid by `terrainfu detail`'s own rule for the roads' roadside trees, from the
  same noise, so that a road has hedges along 55% of its length and none along the rest, and they show from the air as the
  old roads' do, each road by itself. None stands within 300 units of a landing ground or of the ends of the line aircraft
  take off along, nor by a building, a gun or a nest, in the woods, the villages, the water or the front.

The layers are the painter's from then on, to keep, change or delete as any layer is. Run again, the pass replaces them
and routes anew, reading the map as it was painted without them. GIMP 3 renders and writes the .xcf, as `terrainfu detail`
does; the rest needs numpy, scipy, scikit-image and Pillow.
"""

import math
import os
import shutil
import sys
import tempfile
from dataclasses import dataclass, field

import numpy as np

import mapfile

from .detail import distance_outside, rings, roadside_layer, roadside_noise, villages
from .ground import PRESETS
from .roads import RIVER_COST, ROAD_COST, WOOD_COST
from .terrainmap import TerrainMapError, resample, slopes
from .xcf import APART

LAYER = "roads" + APART
VERGES_LAYER = "forest" + APART
# the colour that `terrainfu detail` paints its roadside trees in, so that the painter sees what they are
VERGES_COLOUR = (110, 170, 40)

# a road's width, in units: as wide as the maps' own roads are at their median, which is 12 (measured on Argonne's, 12.4, and Verdun's,
# 11.7); a road that joins another is never wider than it
WIDTH = 12.0

# a hangar's half depth and half width, as the entities give them (hangar-medium: mins -14.97 -11.36, maxs 14.97 11.36)
HANGAR_DEPTH = 15.0
HANGAR_WIDTH = 11.4
# the road ends this far behind the back wall of the hangars, to leave a lorry room to turn
APRON = 22.0
# the landing ground, the box of the aerodrome, is kept clear this far beyond its sides and front, and its rear (the
# hangars' back wall) this far
SIDE = 25.0
FRONT = 25.0
REAR = 6.0
# the line aircraft take off and land along, the box's axis, is kept uncrossed for this far beyond the box at either end,
# and the wall that stands for it is this many units across to a side
LINE = 300.0
LINE_WIDTH = 12.0
# the ground within this far of the landing ground costs a little more, so that a road keeps to it a distance
KEEP_OFF = 60.0

# what the ground costs a road: a river's banks, which a road may not stand in, and the woods that are thick, besides
# `roads.cost`'s own
WOODS_THICK = 60.0
WATER_MARGIN = 1  # cells
BUILDING_MARGIN = 8.0
POINT_RADIUS = 40.0  # a gun's or a nest's
# a branch of the roads shorter than this, in units, is a lane to a farm or a gun, and is not reached for
SPUR = 300.0
# a slope that a road is reported for, in degrees, and what a cell of it costs a road more, so that it goes a little round
STEEP = 15.0
STEEP_COST = 150.0
# and ground steeper than this, the gradient and not the grade along the road, is a wall to it as the water is: no lorry's road
# crosses ground at 35 degrees, and a road that Grappa's mountain ground would take at 60 is no road
STEEP_WALL = 35.0
# the path of cells is smoothed by a Gaussian of this many cells, its ends held where they are, which rounds its bends
# by a few units and no more
SMOOTH = 3.0
# the share of the approaches' length lined with trees, as `terrainfu detail --roadside` has it
VERGES = 0.55
# no trees within this many units of a landing ground and the line aircraft take off along, nor this many from a building's
# walls, which a tree's crown would reach; a gun's and a nest's are POINT_RADIUS
VERGES_CLEAR = 300.0
VERGES_BUILDING = 10.0
# only beside the approaches: a road's verge that lies within this many units of the new roads
VERGES_REACH = 20.0

# a road is laid again, more clear of what it must keep off, if the line that is smoothed from its cells strays on to it:
# by this many cells beyond what it may not stand on
PADS = (1, 2, 3, 5)

# a link starts from the road nearest a point and joins the road nearest another, if within this many units of it
LINK_REACH = 200.0
# and it meets the road where that has run on for this many units from its ends and branches, which the roadnet's spurs are not
LINK_SPUR = 60.0
# a link between two points of one road is laid from the road nearest the one, within this many units of it, to that nearest the other
LINK_PINCH = 25.0

# the front is a wall to a road, as a river is: no army's lorries drive across the trenches, and a pilot who follows a road home
# must not be led over the lines. A road keeps out of the front's mask from FRONT_WALL up, the band as it is painted (the mask is
# a half where the painted band's edge is), and the shelled ground's fade beyond it costs a cell FRONT_COST for all of its mask
FRONT_WALL = 0.5
FRONT_COST = 30.0


class AerodromesError(TerrainMapError):
  pass


class Unreachable(AerodromesError):
  """No road that the field could join is within reach, without crossing water or the front, or keeping off the landing grounds."""


@dataclass
class Field:
  """An aerodrome: its entity's origin and box, the heading its aircraft spawn on, its hangars and its spawn points."""
  name: str
  team: str
  x: float
  y: float
  half_length: float  # of the rectangle along the heading that holds the box
  half_width: float
  heading: float  # degrees, 0 along +x
  hangars: list = field(default_factory=list)  # (x, y)
  spawns: list = field(default_factory=list)

  def axes(self):
    """The unit vectors along the heading, and to its left."""
    a = math.radians(self.heading)
    return (math.cos(a), math.sin(a)), (-math.sin(a), math.cos(a))

  def local(self, x, y):
    """(u, v) of a world point: along the heading and to its left, from the field's origin."""
    (fx, fy), (nx, ny) = self.axes()
    return (x - self.x) * fx + (y - self.y) * fy, (x - self.x) * nx + (y - self.y) * ny

  def world(self, u, v):
    (fx, fy), (nx, ny) = self.axes()
    return self.x + u * fx + v * nx, self.y + u * fy + v * ny

  def back(self):
    """u of the hangars' back wall: the box's rear edge where a field has no hangars."""
    if not self.hangars:
      return -self.half_length
    return min(self.local(x, y)[0] for x, y in self.hangars) - HANGAR_DEPTH

  def ends(self):
    """The two places that a road may end, behind the end hangars of the row, one to each side of the axis, as world
    points. A field with no hangars ends behind the middle of its rear."""
    u = self.back() - APRON
    if not self.hangars:
      return [self.world(u, 0.0)]
    vs = [self.local(x, y)[1] for x, y in self.hangars]
    return [self.world(u, min(vs)), self.world(u, max(vs))]

  def zone(self):
    """The corners, in the world, of the landing ground and the margin kept beyond it: the box, with the hangars' wall
    for its back."""
    rear = min(-self.half_length, self.back()) - REAR
    front = self.half_length + FRONT
    side = self.half_width + SIDE
    return [self.world(rear, -side), self.world(front, -side), self.world(front, side), self.world(rear, side)]

  def line(self):
    """The corners of the thin wall that stands for the line aircraft take off and land along, beyond the box both ways."""
    u = self.half_length + FRONT + LINE
    return [self.world(-u, -LINE_WIDTH), self.world(u, -LINE_WIDTH), self.world(u, LINE_WIDTH), self.world(-u, LINE_WIDTH)]


def read_fields(entities) -> list:
  """The fields of a scenario part's parsed entities: each `func_aerodrome_team*` that has a box, its `info_aircraft_spawn`s by
  `target`, and the hangars, which belong to the field they stand nearest. A `func_aerodrome_team*` with no `mins` and `maxs` is an
  air start, in the sky, and is left out.

  A field's box lies along the world's axes, whichever way its aircraft face, so its half extents along the heading and across it are
  those of the smallest rectangle along the heading that holds the box: for a heading `a` and a box of half extents (bx, by), the
  length is bx |cos a| + by |sin a|, and the width bx |sin a| + by |cos a|. A road kept out of the field's zone is then kept out of the
  box itself, which the box's x extent taken for the length is not for a field that faces along y or a little off an axis."""
  def vec(text):
    return [float(v) for v in text.split()]

  fields, boxes = {}, {}
  for e in entities:
    if e.classname.startswith("func_aerodrome_team"):
      k = e.keys
      if "mins" not in k and "maxs" not in k and "targetname" in k:
        # an air start, where a bomber's stream begins in the sky, has no box and no ground to lay a road to
        continue
      try:
        origin, mins, maxs = vec(k["origin"]), vec(k["mins"]), vec(k["maxs"])
        name = k["targetname"]
      except (KeyError, ValueError) as err:
        raise AerodromesError(f"an aerodrome lacks its targetname, origin, mins or maxs: {err!r}") from err
      boxes[name] = max(abs(mins[0]), abs(maxs[0])), max(abs(mins[1]), abs(maxs[1]))
      fields[name] = Field(name, e.classname[-1], origin[0], origin[1], boxes[name][0], boxes[name][1], 0.0)
  if not fields:
    raise AerodromesError("no func_aerodrome_team1 or _team2 in the file")
  headings = {}
  for e in entities:
    k = e.keys
    if e.classname == "info_aircraft_spawn" and k.get("target") in fields:
      f = fields[k["target"]]
      f.spawns.append(tuple(vec(k["origin"])[:2]))
      headings.setdefault(f.name, []).append(round(vec(k.get("angles", "0 0 0"))[1]) % 360)
  for name, angles in headings.items():
    fields[name].heading = float(max(set(angles), key=angles.count))
  for name, f in fields.items():
    c, s = abs(math.cos(math.radians(f.heading))), abs(math.sin(math.radians(f.heading)))
    (bx, by) = boxes[name]
    f.half_length, f.half_width = bx * c + by * s, bx * s + by * c
  for e in entities:
    if e.classname == "func_hangar":
      x, y = vec(e.keys["origin"])[:2]
      nearest = min(fields.values(), key=lambda f: math.hypot(f.x - x, f.y - y))
      nearest.hangars.append((x, y))
  return list(fields.values())


# -- the grid ----------------------------------------------------------------------------------------------------------

class Grid:
  """The terrain map's pixels over the terrain's extent, square, whose corner pixels' centers lie on the terrain's
  corners, as the other tools have them."""

  def __init__(self, pixels: int, size: float):
    self.pixels, self.size = pixels, size
    self.unit = (pixels - 1) / size  # pixels to a unit of the world

  def cell(self, x, y):
    """(row, col) of the pixel nearest a world point, kept on the map."""
    col = (x + self.size / 2) * self.unit
    row = (self.size / 2 - y) * self.unit
    return (int(min(max(round(row), 0), self.pixels - 1)), int(min(max(round(col), 0), self.pixels - 1)))

  def pixel(self, x, y):
    """(col, row) of a world point, as a float."""
    return (x + self.size / 2) * self.unit, (self.size / 2 - y) * self.unit

  def world(self, col, row):
    return col / self.unit - self.size / 2, self.size / 2 - row / self.unit


def fill(grid: Grid, mask, polygon):
  """Sets the pixels inside the polygon of world points."""
  from skimage.draw import polygon as draw_polygon
  cols, rows = zip(*(grid.pixel(x, y) for x, y in polygon))
  rr, cc = draw_polygon(rows, cols, mask.shape)
  mask[rr, cc] = True


def disc(grid: Grid, mask, x, y, radius):
  from skimage.draw import disk
  col, row = grid.pixel(x, y)
  rr, cc = disk((row, col), max(radius * grid.unit, 0.75), shape=mask.shape)
  mask[rr, cc] = True


def road_targets(old, grid: Grid, spur: float = SPUR):
  """The pixels of the roads that a new road may join, the skeleton of the old ones less their short branches."""
  from skimage.morphology import skeletonize
  from .roadmap import prune_spurs
  skeleton = skeletonize(old)
  return prune_spurs(skeleton, spur * grid.unit) if spur > 0 else skeleton


def cost_grid(terrain, z, grid: Grid, fields, buildings=(), points=(), front=None, steep_wall: float = STEEP_WALL, wet_wall: bool = True):
  """What each pixel costs a road: the ground's slope, woods and rivers as `terrainfu roads` reckons them, and a road a
  little less than level fields; and a mask of where it may not run: in the water and a little from it, in a field's
  landing ground and along its line, and by a building, a gun or a nest, and in the front, whose fade costs it more. Not a wall,
  the water, if `wet_wall` is not set, but dear, so that a road that has to cross it crosses where it is narrowest."""
  from scipy.ndimage import binary_dilation, gaussian_filter
  cell = (grid.size / (grid.pixels - 1),) * 2
  slope = slopes(z, cell)
  out = 1.0 + 4.0 * (slope / 10.0) ** 2 + STEEP_COST * (slope > STEEP)
  green = terrain[..., 1]
  out += WOOD_COST * (green > 0.5)
  # a wood's heart costs more than the hedge rows between the fields, which a road passes through by a gap
  out += WOODS_THICK * (gaussian_filter(green, 4.0) > 0.5)
  out[terrain[..., 0] > 0.5] = ROAD_COST
  water = terrain[..., 2] > 0.25
  out += RIVER_COST * water
  forbidden = ((slope > steep_wall) & (terrain[..., 0] <= 0.5))
  if wet_wall:
    forbidden |= binary_dilation(water, iterations=WATER_MARGIN)
  for f in fields:
    soft = np.zeros(out.shape, dtype=bool)
    fill(grid, soft, f.zone())
    fill(grid, forbidden, f.zone())
    fill(grid, forbidden, f.line())
    # the ground about the landing ground costs more, a road keeping some way from it
    near = binary_dilation(soft, iterations=max(1, int(KEEP_OFF * grid.unit))) & ~soft
    out[near] += 4.0
  for x, y, radius in buildings:
    disc(grid, forbidden, x, y, radius)
  for x, y in points:
    disc(grid, forbidden, x, y, POINT_RADIUS)
  if front is not None:
    out += FRONT_COST * front
    forbidden |= front >= FRONT_WALL
  forbidden[[0, -1], :] = True
  forbidden[:, [0, -1]] = True
  return out, forbidden


def smooth_path(cells, sigma: float = SMOOTH):
  """A path of (col, row) cells, a step or a diagonal apart, as a smooth line from the first cell to the last: each point
  the Gaussian mean of those about it, the path carried on past its ends in a straight line, so that they stay put."""
  from scipy.ndimage import gaussian_filter1d
  pts = np.asarray(cells, dtype=np.float64)
  if len(pts) < 3 or sigma <= 0:
    return [tuple(p) for p in pts]
  pad = min(int(4 * sigma) + 1, len(pts) - 1)  # the filter reaches 4 sigma
  head = 2 * pts[0] - pts[1:pad + 1][::-1]
  tail = 2 * pts[-1] - pts[-pad - 1:-1][::-1]
  padded = np.vstack((head, pts, tail))
  out = gaussian_filter1d(padded, sigma, axis=0, mode="nearest")[pad:pad + len(pts)]
  out[0], out[-1] = pts[0], pts[-1]
  return [tuple(p) for p in out]


@dataclass
class Approach:
  """A road laid to a field: where it ends, where it meets the roads, the points it is drawn through (pixels), its
  length in units and the facts that the report gives."""
  name: str
  end: tuple  # world (x, y), the apron behind the hangars
  join: tuple  # world (x, y), where it meets a road
  points: list  # (col, row) of the smoothed line
  length: float
  steepest: float  # degrees
  woods: int  # cells of its path that cross a wood
  shared: float  # units of it that run along a road that an earlier approach laid
  cells: list = field(default_factory=list)  # (row, col) of the path of least cost, before it was smoothed
  problems: list = field(default_factory=list)  # what the line breaks, which is a fault
  steep: float = 0.0  # units of the path on a slope of more than STEEP degrees
  wet: float = 0.0  # units of the path in water: a crossing's, which wants a deck


def route(grid: Grid, costs, targets, field: Field):
  """The path of least cost from the field's ends to the nearest of `targets`, as a list of (row, col) from the end to
  the road, and the end it began from, in the world."""
  starts = []
  for x, y in field.ends():
    r, c = grid.cell(x, y)
    if np.isfinite(costs[r, c]):
      starts.append((r, c))
  if not starts:
    raise AerodromesError(f"{field.name}: no road may end behind its hangars: the ground there is in the way")
  return path_between(costs, targets, starts, field.name)


def path_between(costs, targets, starts, name: str):
  """The path of least cost from the nearest of the `starts`, a list of (row, col), to the nearest of the `targets`, a mask,
  as a list of (row, col) from the start to the target."""
  from skimage.graph import MCP_Geometric
  mcp = MCP_Geometric(costs)
  total, _ = mcp.find_costs(starts)
  reach = np.where(targets, total, np.inf)
  if not np.isfinite(reach).any():
    raise Unreachable(f"{name}: no road that it could join is within reach, with the water and the front a wall")
  end = np.unravel_index(int(np.argmin(reach)), reach.shape)
  path = [tuple(int(v) for v in p) for p in mcp.traceback(end)]
  if tuple(path[0]) not in set(starts):
    path.reverse()
  return path


def pieces(grid: Grid, roads, water):
  """The roads that the roadnet will see, as labelled pieces of skeleton: the `roads` that are not in the `water`, thinned to their
  middles and cut back where a branch of them is a spur shorter than LINK_SPUR, which the roadnet drops. Two roads are one if they
  have a label, and a road that is joined by a stub only is not."""
  from scipy.ndimage import label
  skeleton = road_targets(roads & ~water, grid, LINK_SPUR)
  labels, _ = label(skeleton, structure=np.ones((3, 3), dtype=int))
  return labels


def piece(grid: Grid, labels, x: float, y: float, reach: float = LINK_REACH):
  """The piece, a mask of `labels`', whose skeleton is nearest the world point, if within `reach` units of it, else nothing."""
  from scipy.ndimage import distance_transform_edt
  out = np.zeros(labels.shape, dtype=bool)
  if not labels.any():
    return out
  distance, (rows, cols) = distance_transform_edt(labels == 0, return_indices=True)
  r, c = grid.cell(x, y)
  if distance[r, c] > reach * grid.unit:
    return out
  return labels == labels[rows[r, c], cols[r, c]]
def lay(terrain, heights, size: float, z_range, fields, buildings=(), points=(), width: float = WIDTH, spur: float = SPUR,
        only=None, front=None, left=None, steep_wall: float = STEEP_WALL, links=(), wade=()):
  """The approaches laid from each of `fields`, a layer of road: the opacity of the new roads, over the map as it is, and
  one `Approach` for each, in the order of the fields. `terrain` is the terrain map's R, G and B as floats from 0 to 1,
  `heights` the heightmap as floats from 0 to 1, over `size`. An approach whose line still breaks a rule after the widest
  margin has its faults in `problems`. `front`, if given, is the front's mask as floats from 0 to 1, a wall to a road. A field that
  no road reaches is an error, or, if `left` is a list, is put on it as (name, why) and has no road. Each of `links`, ((x, y), (x,
  y)), is laid after the fields as a road between the road at one point and the road at the other, and has an `Approach` as the
  fields do, named for its first point; one that cannot be laid is put on `left` as a field is, or is an error. The fields named
  in `wade` have their roads through water, where it is narrowest, as a crossing does, for a field across a river from every road. A link may be
  ((x, y), (x, y), True), a crossing, which may run through water, where it is narrowest: the deck is the bridges' to put."""
  from PIL import Image, ImageDraw
  from scipy.ndimage import binary_dilation
  terrain = np.asarray(terrain, dtype=np.float64)
  pixels = terrain.shape[0]
  grid = Grid(pixels, size)
  lo, hi = z_range
  z = lo + (hi - lo) * resample(heights, pixels)
  cell = (size / (pixels - 1),) * 2
  slope = slopes(z, cell)
  if front is not None:
    front = np.clip(resample(np.asarray(front, dtype=np.float64), pixels), 0.0, 1.0)
  free, forbidden = cost_grid(terrain, z, grid, fields, buildings, points, front, steep_wall)
  old = terrain[..., 0] > 0.5
  targets = road_targets(old, grid, spur)
  built = np.zeros(old.shape, dtype=bool)  # the pixels of the roads laid, for the links to join
  canvas = Image.new("F", (2 * pixels, 2 * pixels), 0.0)
  draw = ImageDraw.Draw(canvas)
  line_width = max(1, round(2 * width * grid.unit))
  approaches = []
  wading = None
  for f in fields:
    if only and f.name not in only:
      continue
    # the apron's own ground is never padded away: the road ends there, a few cells from the landing ground's margin
    apron = np.zeros(free.shape, dtype=bool)
    for x, y in f.ends():
      disc(grid, apron, x, y, 2.5 / grid.unit)
    attempt = None
    wades = f.name in wade
    if wades and wading is None:
      wading = cost_grid(terrain, z, grid, fields, buildings, points, front, steep_wall, wet_wall=False)[1]
    for pad in PADS:
      blocked = binary_dilation(wading if wades else forbidden, structure=np.ones((3, 3), dtype=bool), iterations=pad) & ~apron
      costs = np.where(blocked, np.inf, free)
      try:
        path = route(grid, costs, targets, f)
      except Unreachable as e:
        if attempt is None and left is not None:
          left.append((f.name, str(e)))
          break
        if attempt is None:
          raise
        break  # no way is left with so wide a margin: the last road laid stands, with its faults
      except AerodromesError:
        if attempt is None:
          raise
        break
      cells = [(c, r) for r, c in path]
      end = min(f.ends(), key=lambda p: math.dist(p, grid.world(*cells[0])))
      line = smooth_path([grid.pixel(*end)] + cells[1:])
      rows = np.array([r for r, _ in path])
      cols = np.array([c for _, c in path])
      world = [grid.world(c, r) for c, r in line]
      approach = Approach(f.name, world[0], world[-1], line, sum(math.dist(a, b) for a, b in zip(world, world[1:])),
                    float(slope[rows, cols].max()), int(np.count_nonzero(terrain[rows, cols, 1] > 0.5)),
                    float(np.count_nonzero(old[rows, cols]) / grid.unit), path)
      approach.problems = violations(approach, f, fields, grid, terrain, buildings, front=front, wet_ok=wades)
      approach.steep = float(np.count_nonzero(slope[rows, cols] > STEEP)) / max(len(rows), 1) * approach.length
      approach.wet = float(np.count_nonzero(terrain[rows, cols, 2] > 0.25)) / max(len(rows), 1) * approach.length
      attempt = approach
      if not approach.problems:
        break
    if attempt is None:
      continue  # no road reaches it: it is on `left`
    draw.line([(2 * c, 2 * r) for c, r in attempt.points], fill=1.0, width=line_width, joint="curve")
    approaches.append(attempt)
    # the next field finds this road as easy going as the old ones, and may join it
    rows = np.array([r for r, _ in attempt.cells])
    cols = np.array([c for _, c in attempt.cells])
    free[rows, cols] = np.minimum(free[rows, cols], ROAD_COST)
    targets[rows, cols] = True
    old[rows, cols] = True
    built[rows, cols] = True
  painted = terrain[..., 0] > 0.5
  if links:
    # an old road runs where it runs: by a house, up a slope or through a village, which a new road keeps off. A link may run along
    # one, where only the water, the front and the fields' ground are walls to it
    _, bare = cost_grid(terrain, z, grid, fields, (), (), front, steep_wall)
  for a, b, *across in links:
    across = bool(across and across[0])
    name = f"{'cross' if across else 'link'} {a[0]:.0f} {a[1]:.0f}"
    if across:
      forbidden_x = cost_grid(terrain, z, grid, fields, buildings, points, front, steep_wall, wet_wall=False)[1]
      bare_x = cost_grid(terrain, z, grid, fields, (), (), front, steep_wall, wet_wall=False)[1]
    water = terrain[..., 2] > 0.25
    labels = pieces(grid, painted | binary_dilation(built, structure=np.ones((3, 3), dtype=bool)), water)
    start, goal = piece(grid, labels, *a), piece(grid, labels, *b)
    if not start.any() or not goal.any():
      why = f"{name}: no road within {LINK_REACH:g} units of " + (f"{a[0]:.0f} {a[1]:.0f}" if not start.any() else f"{b[0]:.0f} {b[1]:.0f}")
      if left is None:
        raise AerodromesError(why)
      left.append((name, why))
      continue
    if (start & goal).any():
      # one road already, but for a pinch that the painting leaves in it and that the roadnet reads as a break: laid over, at the
      # width of the others, from the road at one point to the road at the other
      whole = start
      start, goal = np.zeros(whole.shape, dtype=bool), np.zeros(whole.shape, dtype=bool)
      disc(grid, start, *a, LINK_PINCH)
      disc(grid, goal, *b, LINK_PINCH)
      start, goal = start & whole, goal & whole
      if not start.any() or not goal.any() or (start & goal).any():
        why = f"{name}: the two roads are one already, and the two points too near for a road between them"
        if left is None:
          raise AerodromesError(why)
        left.append((name, why))
        continue
    # from the middle of one road to the middle of the other, so that the new road overlaps each by its own width, and not to a
    # stub's end, which the roadnet cuts back as a spur and which then joins nothing
    attempt = None
    for pad in PADS:
      blocked = binary_dilation(forbidden_x if across else forbidden, structure=np.ones((3, 3), dtype=bool), iterations=pad)
      along = (binary_dilation(painted | built, structure=np.ones((3, 3), dtype=bool))
               & ~binary_dilation(bare_x if across else bare, iterations=pad))
      costs = np.where(blocked & ~along, np.inf, free)
      starts = [tuple(int(v) for v in rc) for rc in np.argwhere(start & np.isfinite(costs))]
      try:
        if not starts:
          raise Unreachable(f"{name}: no road that it could join is within reach: the ground at its start is in the way")
        path = path_between(costs, goal & np.isfinite(costs), starts, name)
      except Unreachable as e:
        if attempt is None and left is not None:
          left.append((name, str(e)))
        elif attempt is None:
          raise
        break
      cells = [(c, r) for r, c in path]
      line = smooth_path(cells)
      rows = np.array([r for r, _ in path])
      cols = np.array([c for _, c in path])
      world = [grid.world(c, r) for c, r in line]
      approach = Approach(name, world[0], world[-1], line, sum(math.dist(u, v) for u, v in zip(world, world[1:])),
                          float(slope[rows, cols].max()), int(np.count_nonzero(terrain[rows, cols, 1] > 0.5)),
                          float(np.count_nonzero(old[rows, cols]) / grid.unit), path)
      # the houses that stand by an old road, where a link runs along it, are the road's own: it is the houses' place that the old road
      # keeps clear of, not the other way
      approach.problems = violations(approach, None, fields, grid, terrain, (), front=front, wet_ok=across)
      approach.steep = float(np.count_nonzero(slope[rows, cols] > STEEP)) / max(len(rows), 1) * approach.length
      approach.wet = float(np.count_nonzero(terrain[rows, cols, 2] > 0.25)) / max(len(rows), 1) * approach.length
      attempt = approach
      if not approach.problems:
        break
    if attempt is None:
      continue
    draw.line([(2 * c, 2 * r) for c, r in attempt.points], fill=1.0, width=line_width, joint="curve")
    approaches.append(attempt)
    rows = np.array([r for r, _ in attempt.cells])
    cols = np.array([c for _, c in attempt.cells])
    free[rows, cols] = np.minimum(free[rows, cols], ROAD_COST)
    old[rows, cols] = True
    built[rows, cols] = True
  laid = np.clip(np.asarray(canvas.reduce(2), dtype=np.float64), 0.0, 1.0)
  return laid, approaches


def violations(approach: Approach, f: Field, fields, grid: Grid, terrain, buildings=(), step: float = 2.0, front=None, wet_ok: bool = False):
  """What a laid approach breaks: the places along its line, a unit or two apart, where it stands in a field's landing
  ground or across a field's line, in the water, in the front or on a building. Empty if it is sound."""
  world = [grid.world(c, r) for c, r in approach.points]
  out = []
  samples = []
  for (ax, ay), (bx, by) in zip(world, world[1:]):
    n = max(1, int(math.dist((ax, ay), (bx, by)) / step))
    samples += [(ax + (bx - ax) * k / n, ay + (by - ay) * k / n) for k in range(n)]
  samples.append(world[-1])
  half = WIDTH / 2
  for other in fields:
    for x, y in samples:
      u, v = other.local(x, y)
      if -other.half_length - REAR + half <= u <= other.half_length + FRONT - half and abs(v) <= other.half_width + SIDE - half:
        out.append(f"enters the landing ground of {other.name} at {x:.0f} {y:.0f}")
        break
    side = None
    for x, y in samples:
      u, v = other.local(x, y)
      if abs(u) > other.half_length + FRONT + LINE:
        side = None  # round the end of the wall: the road starts again on whichever side it comes back
        continue
      s = v > 0
      if side is not None and s != side and abs(v) < other.half_width + SIDE:
        out.append(f"crosses the line of {other.name} at {x:.0f} {y:.0f}")
        break
      side = s
  for x, y in samples[::5] if not wet_ok else ():
    r, c = grid.cell(x, y)
    if terrain[r, c, 2] > 0.25:
      out.append(f"stands in the water at {x:.0f} {y:.0f}")
      break
  if front is not None:
    for x, y in samples[::5]:
      r, c = grid.cell(x, y)
      if front[r, c] >= FRONT_WALL:
        out.append(f"stands in the front at {x:.0f} {y:.0f}")
        break
  for bx, by, radius in buildings:
    if any(math.hypot(x - bx, y - by) < radius - BUILDING_MARGIN for x, y in samples[::3]):
      out.append(f"runs over a building at {bx:.0f} {by:.0f}")
      break
  return out


def verges(terrain, city, front, laid, size: float, seed: int, fields, footprints=(), points=(), share: float = VERGES,
           spur: float = 0.0, lines=()):
  """The trees that line the new roads' sides, a layer's opacity from 0 to 1, as the pass of `terrainfu detail` lines a
  share of the old roads', by the same rule and from the same noise: in long stretches, in a row a texel and a half across
  that begins 2 units from the road's edge, on open land but not in a village, nor on a road nor in the water.

  `terrain` is the terrain map as it was, floats from 0 to 1, `city` and `front` the city's mask and the front's, `laid`
  the new roads, `seed` the ground's. None stands within VERGES_CLEAR units of a field's landing ground or of either end
  of its line, a building's footprint (`footprints`, each (x, y, radius)) and VERGES_BUILDING units, or a gun's or a nest's
  (`points`). `share` of the land beside the new roads is lined, of each road by itself if `lines` gives their pixels, each
  a list of (col, row), as the approaches' `points` are, and of them all together if not: the noise that picks the stretches
  runs a good way across the country, and a road that lay in a hollow of it would have none."""
  pixels = terrain.shape[0]
  texel = size / pixels
  grid = Grid(pixels, size)
  roads = terrain[..., 0] >= 0.3
  new = (laid >= 0.3) & ~roads
  if not new.any() or share <= 0.0:
    return np.zeros(terrain.shape[:2], np.float32)
  both = roads | (laid >= 0.3)
  road_d, new_d = distance_outside(both, texel), distance_outside(new, texel)
  water_d = distance_outside(terrain[..., 2] >= 0.05, texel)
  centers = villages(terrain, size, spur)
  streets = rings(centers, roads.shape, size, 220.0) if centers else np.zeros(roads.shape, bool)
  built = city | (streets & (road_d < 60.0))
  open_land = (terrain[..., 1] < 0.5) & ~built & (front < 0.2)
  # the landing grounds, and the ends of the lines that aircraft take off and land along, where they are low, a good way
  # round, which no trees may stand in
  landing = np.zeros(roads.shape, dtype=bool)
  ends = np.zeros(roads.shape, dtype=bool)
  for f in fields:
    fill(grid, landing, f.zone())
    u = f.half_length + FRONT + LINE
    for end in (-u, u):
      disc(grid, ends, *f.world(end, 0.0), VERGES_CLEAR)
  open_land &= (distance_outside(landing, texel) >= VERGES_CLEAR) & ~ends
  keep = np.zeros(roads.shape, dtype=bool)
  for x, y, radius in footprints:
    disc(grid, keep, x, y, radius + VERGES_BUILDING)
  for x, y in points:
    disc(grid, keep, x, y, POINT_RADIUS)
  open_land &= ~keep
  along = roadside_noise(seed, pixels, size)
  beside = new_d < VERGES_REACH
  if lines:
    # each road by itself: the share of its own sides, the nearest road's to each pixel
    from PIL import Image, ImageDraw
    from scipy.ndimage import distance_transform_edt
    canvas = Image.new("I", (pixels, pixels), 0)
    draw = ImageDraw.Draw(canvas)
    for k, line in enumerate(lines, 1):
      draw.line([(c, r) for c, r in line], fill=k, width=3, joint="curve")
    label = np.asarray(canvas)
    _, (rows, cols) = distance_transform_edt(label == 0, return_indices=True)
    nearest = label[rows, cols]
    layer = np.zeros(roads.shape, np.float32)
    for k in range(1, len(lines) + 1):
      mine = nearest == k
      part, _ = roadside_layer(road_d, water_d, open_land, streets, along, texel, share, where=beside & mine)
      layer += part * mine
  else:
    layer, _ = roadside_layer(road_d, water_d, open_land, streets, along, texel, share, where=beside)
  dry = (terrain[..., 2] < 0.05) & ~both
  return np.clip(layer * (new_d < VERGES_REACH) * dry, 0.0, 1.0).astype(np.float32)


def rgba(laid, colour=(255, 0, 0)):
  """The layer's raw RGBA bytes: `colour`, as opaque as the road, which is red."""
  out = np.zeros(laid.shape + (4,), dtype=np.uint8)
  out[..., :3] = colour
  out[..., 3] = np.round(laid * 255).astype(np.uint8)
  return out


# runs inside GIMP: takes the layers of the group out of a copy of the file, so that a pass run again reads the map as it was
# painted without them
STRIP_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
from gi.repository import Gimp, Gio

work, source, apart = os.environ["AERODROMES_WORK"], os.environ["AERODROMES_XCF"], os.environ["AERODROMES_APART"]
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(source))
removed = []
for layer in image.get_layers():
  name = layer.get_name().lower()
  if name.endswith(apart) and name.startswith(("roads", "forest")):
    removed.append(layer.get_name())
    image.remove_layer(layer)
open(os.path.join(work, "removed.txt"), "w").write("\n".join(removed))
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, Gio.File.new_for_path(os.path.join(work, "stripped.xcf")), None)
open(os.path.join(work, "done"), "w").write("done")
Gimp.quit()
'''

# then lays the pass's layers above all the others, each named and read from a raw file in the work directory
APPLY_SCRIPT = r'''
import os
import gi
gi.require_version("Gimp", "3.0")
gi.require_version("Gegl", "0.4")
from gi.repository import Gegl, Gimp, Gio

work, out = os.environ["AERODROMES_WORK"], os.environ["AERODROMES_OUT"]
image = Gimp.file_load(Gimp.RunMode.NONINTERACTIVE, Gio.File.new_for_path(os.path.join(work, "stripped.xcf")))
w, h = image.get_width(), image.get_height()
for pair in os.environ["AERODROMES_LAYERS"].split(","):
  name, raw = pair.split(":")
  layer = Gimp.Layer.new(image, name, w, h, Gimp.ImageType.RGBA_IMAGE, 100.0, Gimp.LayerMode.NORMAL)
  image.insert_layer(layer, None, 0)
  buffer = layer.get_buffer()
  buffer.set(Gegl.Rectangle.new(0, 0, w, h), "R'G'B'A u8", open(os.path.join(work, raw), "rb").read())
  buffer.flush()
Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, image, Gio.File.new_for_path(out), None)
open(os.path.join(work, "done"), "w").write("done")
Gimp.quit()
'''


def add_arguments(p):
  p.add_argument("xcf", help="the layered GIMP file")
  p.add_argument("output", help="the .xcf to write, which may be the one read")
  p.add_argument("--size", type=float, required=True, help="the terrain's extent, square, in units")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("LOW", "HIGH"),
                 help="the heights that the heightmap's black and white stand for")
  p.add_argument("--aerodromes", required=True, metavar="ENT",
                 help="the scenario part that holds the fields, as scenarios/<map>/_aerodromes.ent does")
  p.add_argument("--map", metavar="MAP", help="the generated .map, whose buildings the roads keep off")
  p.add_argument("--buildings", metavar="JSON", help="the buildings' manifest, buildings.json, which gives their footprints")
  p.add_argument("--keep-off", nargs="*", default=[], metavar="ENT",
                 help="scenario parts whose entities the roads keep 40 units from, its guns and nests")
  p.add_argument("--only", nargs="*", metavar="NAME", help="lay the roads of these fields alone")
  p.add_argument("--wade", nargs="*", default=[], metavar="NAME",
                 help="the fields whose roads may go through water, where it is narrowest, because a river lies between them and every road")
  p.add_argument("--cross", type=float, nargs=4, action="append", default=[], metavar=("X1", "Y1", "X2", "Y2"),
                 help="as --link, but through water, where it is narrowest, for a piece across a river from the net that has no crossing "
                      "painted: `terrainfu bridges --also` then puts a deck over it (repeatable)")
  p.add_argument("--link", type=float, nargs=4, action="append", default=[], metavar=("X1", "Y1", "X2", "Y2"),
                 help="a road from the road at the first point to the road at the second, for a piece that the painting leaves apart "
                      "from the net: laid by the same rules (repeatable)")
  p.add_argument("--preset", default="farmland", choices=sorted(PRESETS),
                 help="the preset `terrainfu ground` paints the ground with, whose seed picks the trees' stretches")
  p.add_argument("--seed", type=int, help="the seed `terrainfu ground` paints the ground with (default: the preset's)")
  p.add_argument("--verges", type=float, default=VERGES,
                 help=f"the share of the new roads' length lined with trees, as `terrainfu detail --roadside` (default "
                      f"{VERGES:g}; 0 lays none)")
  p.add_argument("--village-spur", type=float, default=0.0,
                 help="as sceneryfu's: dead ends shorter than this, in units, make no village, whose streets keep the trees "
                      "off (default 0)")
  p.add_argument("--width", type=float, default=WIDTH, help=f"a road's width in units (default {WIDTH:g})")
  p.add_argument("--steep-wall", type=float, default=STEEP_WALL, metavar="DEGREES",
                 help=f"ground steeper than this is a wall to a road, as the water is (default {STEEP_WALL:g}); lower, a road goes round")
  p.add_argument("--spur", type=float, default=SPUR,
                 help=f"a branch of the roads shorter than this, in units, is not joined (default {SPUR:g})")
  p.add_argument("--preview", metavar="PNG", help="writes the roads over the terrain, a texel to a pixel, to look at")
  p.add_argument("--dry-run", action="store_true", help="lays the roads and reports them, and writes no .xcf")


def run(args) -> int:
  from PIL import Image
  from .xcf import images, load, render, run_gimp

  if not os.path.isfile(args.xcf):
    print(f"terrainfu aerodromes: no such file: {args.xcf}", file=sys.stderr)
    return 1
  work = tempfile.mkdtemp(prefix="terrainfu-aerodromes-")
  try:
    with open(args.aerodromes, encoding="utf-8") as f:
      fields = read_fields(mapfile.parse_map(f.read()))
    buildings, footprints = [], []
    if args.map:
      if not args.buildings:
        raise AerodromesError("--map needs --buildings, the manifest that gives the buildings' footprints")
      from .chart import read_buildings
      footprints = [(x, y, math.hypot(*size) / 2) for _, x, y, _, _, size in read_buildings(args.map, args.buildings)]
      buildings = [(x, y, radius + BUILDING_MARGIN + args.width / 2) for x, y, radius in footprints]
    points = []
    for path in args.keep_off:
      with open(path, encoding="utf-8") as f:
        points += [tuple(float(v) for v in e.keys["origin"].split()[:2]) for e in mapfile.parse_map(f.read())
                   if "origin" in e.keys]

    run_gimp(STRIP_SCRIPT, dict(AERODROMES_WORK=work, AERODROMES_XCF=os.path.abspath(args.xcf), AERODROMES_APART=APART), work, 1800)
    stripped = os.path.join(work, "stripped.xcf")
    sizes, _ = render(stripped, work)
    groups = {g: load(work, g, sizes[g]) for g in sizes}
    made = images(groups, 0, 0.0, args.size)
    terrain = np.asarray(made["terrain"], dtype=np.float64) / 255.0
    heights = np.asarray(made["heightmap"], dtype=np.float64) / 65535.0
    del groups
    front = np.asarray(made["front"], dtype=np.float64) / 255.0
    left = []
    laid, approaches = lay(terrain, heights, args.size, tuple(args.z_range), fields, buildings, points, args.width, args.spur,
                           set(args.only) if args.only else None, front, left, args.steep_wall,
                           [((x1, y1), (x2, y2)) for x1, y1, x2, y2 in args.link] +
                           [((x1, y1), (x2, y2), True) for x1, y1, x2, y2 in args.cross], set(args.wade))
    for name, why in left:
      print(f"terrainfu aerodromes: {why}: {name} is left without a road", file=sys.stderr)
    seed = args.seed if args.seed is not None else PRESETS[args.preset]["seed"]
    lined = verges(terrain, np.asarray(made["city"]) >= 128, front, laid,
                   args.size, seed, fields, footprints, points, args.verges, args.village_spur, [t.points for t in approaches])

    problems = [f"{t.name} {v}" for t in approaches for v in t.problems]
    for t in approaches:
      print(f"terrainfu aerodromes: {t.name}: {t.length:.0f} units from the apron at {t.end[0]:.0f} {t.end[1]:.0f} to the road at "
            f"{t.join[0]:.0f} {t.join[1]:.0f}, steepest {t.steepest:.1f} degrees ({t.steep:.0f} units of it over {STEEP:g}), "
            f"{t.woods} cells through woods, "
            f"{t.shared:.0f} units along roads already laid" + (f", {t.wet:.0f} units of it in water" if t.wet else ""), file=sys.stderr)
    for problem in problems:
      print(f"terrainfu aerodromes: ERROR: {problem}", file=sys.stderr)
    if args.preview:
      over = np.clip(terrain * 255, 0, 255).astype(np.uint8)
      over[..., 0] = np.maximum(over[..., 0], (laid * 255).astype(np.uint8))
      over[..., 1] = np.where(laid > 0.5, 160, np.maximum(over[..., 1], (lined * 255).astype(np.uint8)))
      Image.fromarray(over, "RGB").save(args.preview, optimize=True)
    if problems:
      return 1
    if args.dry_run:
      return 0
    rgba(laid).tofile(os.path.join(work, "approaches.raw"))
    layers = [f"{LAYER}:approaches.raw"]
    if lined.any():
      rgba(lined, VERGES_COLOUR).tofile(os.path.join(work, "verges.raw"))
      layers.append(f"{VERGES_LAYER}:verges.raw")
    run_gimp(APPLY_SCRIPT, dict(AERODROMES_WORK=work, AERODROMES_OUT=os.path.abspath(args.output), AERODROMES_LAYERS=",".join(layers)),
             work, 1800)
    print(f"terrainfu aerodromes: wrote {args.output}, with the layer {LAYER}: {len(approaches)} roads of "
          f"{sum(t.length for t in approaches) / 1000:.1f} km" +
          (f", and {VERGES_LAYER}: trees along some {float(lined.sum()) / 3.0 * args.size / lined.shape[0] / 1000:.1f} km of their sides"
           if lined.any() else ""), file=sys.stderr)
  except (TerrainMapError, OSError, mapfile.MapError) as e:
    print(f"terrainfu aerodromes: {e}", file=sys.stderr)
    return 1
  finally:
    shutil.rmtree(work, ignore_errors=True)
  return 0
