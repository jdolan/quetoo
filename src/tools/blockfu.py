#!/usr/bin/env python3
"""Stands a town's street blocks as solid blocks, one brush to a block: for a town too large to build house by house,
which is seen from high above.

  sceneryfu.py ... | blockfu.py --terrain IMAGE --city MASK | standinfu.py ... -o map.map
  blockfu.py --paint textures/aces/roofs.jpg

A block is what the city mask holds between the terrain map's roads, rivers and woods. Its brush stands on its
convex outline, which reaches no water, its flat top painted with the roofs of rows of houses as they are seen from above, along its length,
and its walls with the fronts of terracefu's texture. A block that bends is cut in two, and in two again, until each
part's outline holds little but the block and no water. The blocks of each square of the town are a func_wall, whose tree is its
own: the ground is not cut along every block that stands on it.

With --along or --streets, no block comes within a lane of a street's middle: 4 units either side of a main road's, 3 of a
side road's. A block's outline is the hull of its pixels, which holds a street that bends round it, so that a lorry drove through
a solid, and a pilot struck a wall in the street's middle that nothing drew. --along ROADS clears the roads that vehicles drive
(the path_corner chains of `terrainfu roadnet`, its straights as they are), and --streets WIDTH those of the terrain map's painted
streets that are painted WIDTH units or more from their middle to their edges (`terrainfu roadnet`'s centre-lines of the same
map). Each outline is cut from the strips into convex pieces that stand at its height. A painted street is not cleared by being
painted: London has 4,100 km of them in 324 km squared, and a block is a convex solid, so that to clear them all would stand
four hundred thousand where there were twenty-eight thousand, past what quemap's planes, and a pk3's hundred megabytes, hold.

--rails RAILS keeps the blocks off a railway as --along does off a road: no block stands within 7 units (the half width of the survey's bed, which is 13
across: terrainfu's rails.KEEP_OFF) of a straight of the path_corner chains of a map's `_rails.ent`, whether or not the railway is painted in the terrain map,
which a street that a lorry drives on is, and a track is not.

A landmark is a few convex solids, listed in a JSON file that --landmarks takes, and no block stands where one does:

  [{"name": "Big Ben", "at": [-4230, -370], "angle": 0, "parts": [
      {"box": [12, 12], "z": [0, 70]},
      {"at": [0, 0], "sides": 4, "radius": [8.5, 0], "z": [70, 96]}]}]

A landmark's walls are the bridges' stone and its roofs slate, and a bridge's deck is the bridges' road and stone: the textures that the
game has, each face laid within its own band of the terraces' atlas or tile of the stone, so that no band of another shows.

A part stands about its own "at", within the landmark's, turned with it, its heights from the ground at the
landmark's middle: a box of a width and depth; a prism of "sides" whose "radius" runs from that at its foot to that
at its head, 0 for a point; or a "vault" of a width and length, as a station's shed, whose roof arches from the
lower of its "z" at its sides to the higher along the middle of its length.
"""

import argparse
import json
import math
import os
import random
import re
import sys

import sceneryfu
import terracefu
from mapfile import CAULK, Entity, add_pipe_arguments, caulked, read_piped_map, textured_face, write_map
from toolcommon import Extent, add_city_arguments, load_city_images, normal_map, save_picture, tiling_noise

TEXTURE = "aces/roofs"
STONE = "aces/bridge-stone"  # a landmark's walls and a bridge's sides, as bridgefu's: 4 units across a 1024 texels' tile
ROAD = "aces/bridge-road"  # a bridge's deck
MASONRY = 4.0 / 1024  # units to a texel of those
PIXELS = 2048  # the roofs' texture's width and height
SPAN = 96.0  # the metres that they cover
SQUARE = 1500.0  # the width of the town's squares, each a func_wall
HEIGHTS = (8.0, 13.0)  # a block's, above the highest of its ground
CORNERS = 8  # the most that a block's outline has
ARCH = 6  # the flats of a vault's roof
FILL = 0.75  # the least of an outline that its block may fill, before it is cut in two
DECK = (5.0, 1.5)  # a bridge's deck: how far its top stands above the water, and its thickness
SMALLEST = 8  # pixels: less is no block
LANE = (4.0, 3.0)  # how far from the middle of a main road, and of a side road, no block comes: a lane and a lorry's width
MAIN = 3.5  # a street painted this far or more from its middle to its edge, 7 units across, is a main road: the half width of the drawn terrain map at
            # a street's middle, read at roadnet's own texels. It is not roadwidths' ROAD_MAIN_OVER, 12, the width at which the roads of a map drawn at
            # two widths are told apart, nor bridges' 8, the width of a main road's deck, as `--road-width` paints it: London's streets are drawn alike
            # and narrow, and this only says which of them a lorry's lane (LANE) is kept clear for
LANE_PIXELS = 8192  # the texels that the streets' centre-lines are read at, as `terrainfu roadnet` does
LANE_SIMPLE = 0.4  # how far a centre-line may lie from the straights that stand for it, in units
ALONG_PAD = 0.2  # what a vehicle's lane has to spare beyond the lane, in units
DRIVEN = 4.0  # how far from the middle of a road that vehicles drive no block comes, if the lane says less: the 2.5 that a vehicle drives to the right of the
              # middle (g_aces_vehicle.c's G_VEHICLE_LANE), its wheels' half track of up to 0.9, and room: on a side road the lane's 3.2 left a lorry's wheels in a wall
CORNER = 8.0  # how far from a corner of the roads that vehicles drive no block comes, if the road turns at it by CORNER_TURN or more: a vehicle drives to the
              # right of the corner by the lane over the cosine of half the turn, to twice the lane at most, 5, and the leg that leads to it runs out to that, so that a half track and room more than that are cleared
CORNER_TURN = 25.0  # degrees: below it the lane's shift is under the lane's 2.57, and DRIVEN holds
LEAST = 6.0  # the area, in units squared, under which a piece of a block is no block
THIN = 1.5  # nor is one that is no wider than this, which is a sliver that quemap calls a microvolume


class BlockError(ValueError):
  pass


def area(polygon):
  return sum(p[0] * q[1] - q[0] * p[1] for p, q in zip(polygon, polygon[1:] + polygon[:1])) / 2


def fewer(polygon, corners=CORNERS, spare=1.0):
  """A convex polygon with its corners cut off, the least first, until it has no more than `corners` and none that
  would lose less than `spare`; it only ever shrinks."""
  polygon = list(polygon)
  while len(polygon) > 3:
    losses = [abs(area([polygon[i - 1], polygon[i], polygon[(i + 1) % len(polygon)]])) for i in range(len(polygon))]
    least = min(range(len(polygon)), key=losses.__getitem__)
    if len(polygon) <= corners and losses[least] >= spare:
      break
    del polygon[least]
  return polygon


def reaches(polygon, other):
  """True if two convex polygons overlap: no side of either parts them."""
  for one, two in ((polygon, other), (other, polygon)):
    for (ax, ay), (bx, by) in zip(one, one[1:] + one[:1]):
      side = lambda p: (bx - ax) * (p[1] - ay) - (by - ay) * (p[0] - ax)
      mine = [side(p) for p in one]
      theirs = [side(p) for p in two]
      if min(mine) >= -1e-9 and max(theirs) <= 1e-9 or max(mine) <= 1e-9 and min(theirs) >= -1e-9:
        return False
  return True


def convex(points):
  """The convex outline of the points, turning from the first axis to the second."""
  from scipy.spatial import ConvexHull
  return [(float(points[i][0]), float(points[i][1])) for i in ConvexHull(points).vertices]


def grown(polygon, by):
  """A convex polygon with each corner moved `by` further from its middle."""
  cx, cy = (sum(p[k] for p in polygon) / len(polygon) for k in (0, 1))
  out = []
  for x, y in polygon:
    d = math.hypot(x - cx, y - cy) or 1.0
    out.append((x + by * (x - cx) / d, y + by * (y - cy) / d))
  return out


def covers(wet, outline):
  """True if a convex outline in pixels, its corners turning from the column's axis to the row's, holds the middle of a
  pixel that `wet` marks."""
  import numpy as np
  xs, ys = [p[0] for p in outline], [p[1] for p in outline]
  c0, r0 = max(math.ceil(min(xs)), 0), max(math.ceil(min(ys)), 0)
  rows, cols = np.nonzero(wet[r0:math.floor(max(ys)) + 1, c0:math.floor(max(xs)) + 1])
  inside = np.ones(len(rows), bool)
  for (ax, ay), (bx, by) in zip(outline, outline[1:] + outline[:1]):
    inside &= (bx - ax) * (rows + r0 - ay) - (by - ay) * (cols + c0 - ax) >= 0
  return bool(inside.any())


def clear(mask, outline):
  """Unmarks every pixel of `mask` whose middle a convex outline holds."""
  import numpy as np
  xs, ys = [p[0] for p in outline], [p[1] for p in outline]
  c0, r0 = max(math.ceil(min(xs)), 0), max(math.ceil(min(ys)), 0)
  part = mask[r0:math.floor(max(ys)) + 1, c0:math.floor(max(xs)) + 1]
  rows, cols = np.indices(part.shape)
  inside = np.ones(part.shape, bool)
  for (ax, ay), (bx, by) in zip(outline, outline[1:] + outline[:1]):
    inside &= (bx - ax) * (rows + r0 - ay) - (by - ay) * (cols + c0 - ax) >= 0
  part[inside] = False


def outlines(rows, cols, keep_out=(), wet=None, depth=0):
  """The convex outlines, in pixels as (column, row), of the block whose pixels these are: one, or those of its halves
  along its length where one would hold too much besides, reach a polygon of `keep_out`, in pixels, or hold any of
  `wet`."""
  import numpy as np
  from scipy.spatial import ConvexHull
  if len(rows) < SMALLEST:
    return []
  # a little inside each pixel's corners, so that a block one pixel wide has an outline, and none reaches a street
  offsets = ((-0.4, -0.4), (0.4, -0.4), (0.4, 0.4), (-0.4, 0.4))
  points = np.concatenate([np.stack((cols + a, rows + b), -1) for a, b in offsets])
  hull = ConvexHull(points)
  outline = [(float(x), float(y)) for x, y in points[hull.vertices]]
  barred = any(reaches(outline, other) for other in keep_out) or (wet is not None and covers(wet, outline))
  if (len(rows) >= FILL * hull.volume and not barred) or depth >= 8:
    if len(rows) < 0.4 * hull.volume or barred:
      return []
    return [fewer(outline)]
  centred = np.stack((cols - cols.mean(), rows - rows.mean()))
  axis = np.linalg.eigh(centred @ centred.T)[1][:, -1]
  along = axis @ centred
  half = along > np.median(along)
  return (outlines(rows[half], cols[half], keep_out, wet, depth + 1) +
          outlines(rows[~half], cols[~half], keep_out, wet, depth + 1))


def length_of(polygon):
  """The unit vector down a polygon's longest side."""
  a, b = max(zip(polygon, polygon[1:] + polygon[:1]), key=lambda e: math.dist(*e))
  d = math.dist(a, b)
  return (b[0] - a[0]) / d, (b[1] - a[1]) / d


def simplified(points, tolerance):
  """The points of a polyline that stand for it to within `tolerance`, the first and the last among them (Douglas and Peucker)."""
  import numpy as np
  points = np.asarray(points, float)
  keep = [0, len(points) - 1]
  stack = [(0, len(points) - 1)]
  while stack:
    a, b = stack.pop()
    if b - a < 2:
      continue
    d = points[b] - points[a]
    length = float(np.hypot(*d))
    rest = points[a + 1:b] - points[a]
    away = np.hypot(*rest.T) if length < 1e-9 else np.abs(d[0] * rest[:, 1] - d[1] * rest[:, 0]) / length
    k = int(np.argmax(away))
    if away[k] > tolerance:
      keep.append(a + 1 + k)
      stack += [(a, a + 1 + k), (a + 1 + k, b)]
  return points[sorted(keep)]


def lane_fields(terrain, size, pixels=None):
  """The painted road and water of the terrain map, as `terrainfu roadnet` reads them, over `size` units."""
  import numpy as np
  from terrainfu import roadnet
  return roadnet.read_distances(terrain.astype(np.float32) / 255.0, size, pixels or LANE_PIXELS)


def lane_of(fields, a, b, lane, main, pad):
  """How far from the straight from `a` to `b` no block comes: `lane[0]` where the street is painted `main` or more from its middle
  to its edge, else `lane[1]`, and `pad` more."""
  return (lane[0] if fields.road((a[0] + b[0]) / 2, (a[1] + b[1]) / 2) >= main else lane[1]) + pad


def lanes(fields, lane=LANE, main=MAIN, least=0.0):
  """The strips that no block may stand in, one to each straight of the centre-line of each painted street, as `terrainfu roadnet`
  draws them over the terrain map that `fields` read, that is painted `least` or more from its middle to its edges:
  ((px, py), (qx, qy), clear), `clear` as `lane_of` gives it, with what the straights may stray from the line."""
  import numpy as np
  from terrainfu import roadnet
  g = roadnet.mask_graph(fields.inside > 0.0, fields)
  roadnet.smooth_edges(g)
  roadnet.centre_edges(g, fields)
  out = []
  for edge in g.edges.values():
    if len(edge.pts) < 2:
      continue
    pts = simplified(edge.pts, LANE_SIMPLE)
    for a, b in zip(pts, pts[1:]):
      if fields.road((a[0] + b[0]) / 2, (a[1] + b[1]) / 2) >= least:
        out.append(((float(a[0]), float(a[1])), (float(b[0]), float(b[1])), lane_of(fields, a, b, lane, main, LANE_SIMPLE)))
  return out


def along(path, fields, lane=LANE, main=MAIN):
  """The strips of the roads that vehicles drive, a .ent of path_corner as `terrainfu roadnet` writes: one to each straight between
  two corners, the straights being what a vehicle drives."""
  import mapfile
  from terrainfu import roadnet
  try:
    with open(path) as f:
      corners = roadnet.parse_corners(mapfile.parse_map(f.read()))
  except (OSError, mapfile.MapError, roadnet.RoadnetError) as e:
    raise BlockError(f"{path}: {e}")
  where = {c.name: (c.x, c.y) for c in corners if c.name}
  out = []
  ways = {}
  for c in corners:
    if c.target in where:
      a, b = (c.x, c.y), where[c.target]
      if a != b:
        out.append((a, b, max(lane_of(fields, a, b, lane, main, ALONG_PAD), DRIVEN)))
        ways.setdefault(a, []).append(b)
        ways.setdefault(b, []).append(a)
  # a corner where the road turns is cleared round, a square of CORNER: a strip that has no length, and reaches as far past its ends
  for a, around in ways.items():
    headings = [math.atan2(b[1] - a[1], b[0] - a[0]) for b in around]
    # the sharpest turn a vehicle makes at it, in by one way and out by another: a straight road is 0, a road that doubles back 180
    apart = [abs((y - x + math.pi) % (2 * math.pi) - math.pi) for i, x in enumerate(headings) for y in headings[i + 1:]]
    if apart and math.pi - min(apart) >= math.radians(CORNER_TURN):
      out.append((a, (a[0] + 0.01, a[1]), CORNER))
  return out


def strip(a, b, clear):
  """The half-planes of the strip about the straight from `a` to `b`, `clear` from it and as far past each end: each (nx, ny, d), the
  strip being where nx x + ny y <= d for all four."""
  length = math.dist(a, b)
  if length < 1e-9:
    return None
  ux, uy = (b[0] - a[0]) / length, (b[1] - a[1]) / length
  nx, ny = -uy, ux
  return ((nx, ny, nx * a[0] + ny * a[1] + clear), (-nx, -ny, -(nx * a[0] + ny * a[1]) + clear),
          (ux, uy, ux * b[0] + uy * b[1] + clear), (-ux, -uy, -(ux * a[0] + uy * a[1]) + clear))


def clipped(polygon, nx, ny, d):
  """A convex polygon cut to where nx x + ny y <= d."""
  out = []
  for p, q in zip(polygon, polygon[1:] + polygon[:1]):
    sp, sq = nx * p[0] + ny * p[1] - d, nx * q[0] + ny * q[1] - d
    if sp <= 0:
      out.append(p)
    if (sp < 0 < sq) or (sq < 0 < sp):
      t = sp / (sp - sq)
      out.append((p[0] + (q[0] - p[0]) * t, p[1] + (q[1] - p[1]) * t))
  return out


def perimeter(polygon):
  return sum(math.dist(p, q) for p, q in zip(polygon, polygon[1:] + polygon[:1]))


def without(polygon, planes, least=LEAST):
  """The convex pieces of a convex polygon outside the convex region where all of `planes` hold, those of at least `least` in area and
  more than `THIN` wide: the part beyond the first plane, then that within it and beyond the second, and so on."""
  pieces, rest = [], list(polygon)
  for nx, ny, d in planes:
    if len(rest) < 3:
      break
    beyond = clipped(rest, -nx, -ny, -d)
    if len(beyond) >= 3 and abs(area(beyond)) >= least and 2 * abs(area(beyond)) >= THIN * perimeter(beyond):
      pieces.append(beyond)
    rest = clipped(rest, nx, ny, d)
  return pieces


class StripIndex:
  """The strips of `street_strips` in a grid of cells, so that the few that lie near an outline are found without a look at them all."""

  CELL = 100.0

  def __init__(self, strips):
    self.cells = {}
    for k, (planes, (x0, y0, x1, y1)) in enumerate(strips):
      for i in range(math.floor(x0 / self.CELL), math.floor(x1 / self.CELL) + 1):
        for j in range(math.floor(y0 / self.CELL), math.floor(y1 / self.CELL) + 1):
          self.cells.setdefault((i, j), []).append(k)
    self.strips = list(strips)

  def near(self, x0, y0, x1, y1):
    """The strips whose boxes reach the box, once each, in the order they were given."""
    found = set()
    for i in range(math.floor(x0 / self.CELL), math.floor(x1 / self.CELL) + 1):
      for j in range(math.floor(y0 / self.CELL), math.floor(y1 / self.CELL) + 1):
        found.update(self.cells.get((i, j), ()))
    return [self.strips[k] for k in sorted(found)]

  def __bool__(self):
    return bool(self.strips)


def kept_off(polygon, strips, least=LEAST):
  """The convex pieces of a block's outline that no strip of the `StripIndex` `strips` reaches: the outline itself, where none does."""
  xs, ys = [p[0] for p in polygon], [p[1] for p in polygon]
  pieces = [list(polygon)]
  for planes, (x0, y0, x1, y1) in strips.near(min(xs), min(ys), max(xs), max(ys)):
    out = []
    for piece in pieces:
      xs, ys = [p[0] for p in piece], [p[1] for p in piece]
      if max(xs) < x0 or min(xs) > x1 or max(ys) < y0 or min(ys) > y1:
        out.append(piece)
        continue
      inside = piece
      for nx, ny, d in planes:
        inside = clipped(inside, nx, ny, d)
        if len(inside) < 3:
          break
      if len(inside) < 3 or abs(area(inside)) < 1e-6:
        out.append(piece)
      else:
        out += without(piece, planes, least)
    pieces = out
  return pieces


def street_strips(streets):
  """The `StripIndex` of the strips of `lanes`, each the half-planes of a street's straight with its box."""
  out = []
  for a, b, clear in streets:
    planes = strip(a, b, clear)
    if planes:
      reach = clear * 1.5
      out.append((planes, (min(a[0], b[0]) - reach, min(a[1], b[1]) - reach, max(a[0], b[0]) + reach, max(a[1], b[1]) + reach)))
  return StripIndex(out)


def block(outline, bottom, top, rng, hidden=False):
  """A block's brush: `outline` counterclockwise in the world, from the level `bottom` to the flat `top`. With `hidden`,
  none of it is drawn: aircraft strike it, and the chart shows it."""
  import numpy as np
  lines = []
  z = np.array([0.0, 0.0, 1.0])
  points = [np.array([x, y, top]) for x, y in outline]

  ux, uy = length_of(outline)
  lines.append(textured_face(z, points[0], TEXTURE, (ux, uy, 0), (uy, -ux, 0), rng.randrange(PIXELS),
                             rng.randrange(PIXELS), SPAN / PIXELS))
  texel = terracefu.SPAN / terracefu.PIXELS
  for a, b in zip(points, points[1:] + points[:1]):
    edge = b[:2] - a[:2]
    edge = np.array([edge[0], edge[1], 0.0]) / np.linalg.norm(edge)
    normal = np.array([edge[1], -edge[0], 0.0])
    # its eaves lie at the top of a band of fronts, as a terrace's do
    band, rows = terracefu.band(rng.choice(("front3", "rear")))
    spare = rows * texel - terracefu.PLINTH - terracefu.STOREYS[3]
    lines.append(textured_face(normal, a, terracefu.TEXTURE, edge, -z, rng.randrange(terracefu.PIXELS),
                               band + (spare + top) / texel, texel))
  lines.append(caulked(-z, np.array([outline[0][0], outline[0][1], bottom])))
  if hidden:
    lines = [re.sub(rf" ({TEXTURE}|{terracefu.TEXTURE}) ", f" {CAULK} ", line) for line in lines]
  return lines


def corners(part):
  """The corners of a part's solid, about its landmark's middle."""
  px, py = part.get("at", (0, 0))
  z0, z1 = part["z"]
  if "vault" in part:
    w, d = part["vault"]
    arch = [(-w / 2 * math.cos(math.pi * i / ARCH), z0 + (z1 - z0) * math.sin(math.pi * i / ARCH)) for i in range(ARCH + 1)]
    return [(px + x, py + y, z) for y in (-d / 2, d / 2) for x, z in arch + [(-w / 2, -2.0), (w / 2, -2.0)]]
  if "box" in part:
    w, d = part["box"]
    ring = [(-w / 2, -d / 2), (w / 2, -d / 2), (w / 2, d / 2), (-w / 2, d / 2)]
    return [(px + x, py + y, z) for z in (z0, z1) for x, y in ring]
  n = part["sides"]
  foot, head = part["radius"]
  out = []
  for radius, z in ((foot, z0), (head, z1)):
    if radius > 0:
      out += [(px + radius * math.cos(2 * math.pi * (i + .5) / n), py + radius * math.sin(2 * math.pi * (i + .5) / n), z)
              for i in range(n)]
    else:
      out.append((px, py, z))
  return out


def solid(points, rng, roof=0.3, deck=False):
  """The brush about the points. A landmark's faces that look upward by more than `roof` are slate, the band of terracefu's
  atlas, which the face is stretched to fill and no more, so that no tile of another band shows; the rest are stone, as a
  bridge's. A `deck`'s top is the road and the rest stone, as bridgefu's. Each face draws one number of `rng`, as ever."""
  import numpy as np
  from scipy.spatial import ConvexHull
  points = np.array(points, float)
  hull = ConvexHull(points)
  planes = []
  for eq, face in zip(hull.equations, hull.simplices):
    if not any(np.allclose(eq, other, atol=1e-6) for other, _ in planes):
      planes.append((eq, points[face[0]]))
  texel = terracefu.SPAN / terracefu.PIXELS
  lines = []
  for eq, through in planes:
    normal = eq[:3]
    u = np.cross((0.0, 0.0, 1.0), normal)
    u = np.array((1.0, 0.0, 0.0)) if np.linalg.norm(u) < 1e-6 else u / np.linalg.norm(u)
    v = np.cross(u, normal)  # down the face
    draw = rng.randrange(terracefu.PIXELS)
    up = normal[2] > roof
    if deck or not up:
      lines.append(textured_face(normal, through, ROAD if deck and up else STONE, u, v, draw % 1024, (draw // 4) % 1024, MASONRY))
      continue
    top, high = terracefu.band("slate")
    on = points[np.abs(points @ normal + eq[3]) < 1e-6] @ v
    reach = float(on.max() - on.min())
    scale = max(texel, reach / (0.9 * high))
    lines.append(textured_face(normal, through, terracefu.TEXTURE, u, v, draw, top + 0.05 * high - float(on.min()) / scale, scale))
  return lines


def landmark(mark, ground, rng):
  """A landmark's brushes, and its footprint: the outline of each part, in the world."""
  import numpy as np
  x, y = mark["at"]
  turn = math.radians(mark.get("angle", 0))
  cos, sin = math.cos(turn), math.sin(turn)
  hit = ground.at(x, y)
  if not hit:
    raise BlockError(f"no ground under {mark.get('name')} at {x:g} {y:g}")
  brushes, plans = [], []
  for part in mark["parts"]:
    placed = [(x + a * cos - b * sin, y + a * sin + b * cos, hit[0] + z) for a, b, z in corners(part)]
    plans.append(convex([(a, b) for a, b, _ in placed]))
    brushes.append(solid(placed, rng, 0.05 if "vault" in part else 0.3))
  return brushes, plans


def step_to(extent, col, row):
  """`extent.world`, a step of a pixel at a time, which differs from it in the last bit or so: enough to turn a hull's
  faces about, and so to shift their textures on London."""
  return extent.x0 + col * extent.dx, extent.y1 - row * extent.dy


def crosses(over, land, box):
  """Whether the road over water in `over` (a mask, within `box`) meets road on dry land at two places at least: a deck joins the
  road's ends, and a road that stops in the water, as a quay or a jetty the painter drew, is not a bridge."""
  from scipy import ndimage
  import numpy as np
  rows = slice(max(box[0].start - 3, 0), box[0].stop + 3)
  cols = slice(max(box[1].start - 3, 0), box[1].stop + 3)
  here = over[rows, cols]
  ends, count = ndimage.label(ndimage.binary_dilation(here, iterations=2) & ~here & land[rows, cols], structure=np.ones((3, 3)))
  return count >= 2 and int(np.count_nonzero(np.bincount(ends.ravel())[1:] >= 2)) >= 2


def decks(terrain, ground, extent, rng, keep_out=()):
  """A deck over each stretch of road that crosses water, about its outline: (square, brush) pairs. None is laid where
  half of the stretch is within the polygons of `keep_out`, in pixels: a landmark that is a bridge has its own."""
  import numpy as np
  from scipy import ndimage
  from scipy.spatial import ConvexHull
  open_ = np.ones(terrain.shape[:2], bool)
  for outline in keep_out:
    clear(open_, outline)
  road, water = terrain[..., 0] > 127, terrain[..., 2] > 127
  labels, _ = ndimage.label(road & water, structure=np.ones((3, 3)))
  for label, box in enumerate(ndimage.find_objects(labels), 1):
    rows, cols = np.nonzero(labels[box] == label)
    rows, cols = rows + box[0].start, cols + box[1].start
    if len(rows) < SMALLEST or open_[rows, cols].mean() <= 0.5:
      continue
    if not crosses(labels == label, road & ~water, box):
      continue
    points = np.concatenate([np.stack((cols + a, rows + b), -1) for a in (-.5, .5) for b in (-.5, .5)])
    hull = ConvexHull(points)
    if len(rows) < 0.5 * hull.volume:  # a road that runs beside the water, not over it
      continue
    outline = fewer([step_to(extent, c, r) for c, r in points[hull.vertices]])
    cx, cy = (sum(p[k] for p in outline) / len(outline) for k in (0, 1))
    hit = ground.at(cx, cy)
    if not hit:
      continue
    top = hit[0] + DECK[0]
    yield ((math.floor(cx / SQUARE), math.floor(cy / SQUARE)),
           solid([(x, y, z) for z in (top - DECK[1], top) for x, y in outline], rng, deck=True))


def build(entities, terrain, city, seed=1916, heights=HEIGHTS, landmarks=(), bridges=False, hide=(), lane=LANE, roads=None, least=None, rails=None):
  """Stands the city's blocks, its landmarks and, if `bridges`, its bridges in the map as func_walls; a block whose
  middle lies within a rectangle of `hide`, each (x0, y0, x1, y1), is not drawn, for londonfu to build over. Given a `roads` file,
  or a `least` width of the painted streets, no block stands within `lane` of the roads' middles or of the streets', as the top of
  this says, nor, given a `rails` file, within KEEP_OFF of a railway's straights: an outline is cut, and each convex piece stands at its height (the draws
  that give heights and textures are as they were, so that no other block changes). Returns how many blocks."""
  import numpy as np
  from scipy import ndimage
  if entities[0].classname != "worldspawn":
    raise BlockError("the map does not begin with its worldspawn")
  if terrain.shape[:2] != city.shape:
    raise BlockError("the city mask and the terrain map differ in size")
  ground = sceneryfu.Ground(entities)
  extent = Extent(ground.bounds, city.shape)
  free = city & (terrain[..., 0] < 128) & (terrain[..., 1] < 128) & (terrain[..., 2] < 128)
  rng = random.Random(seed)
  strips = ()
  if roads or least is not None or rails:
    from terrainfu import rails as railways
    found = railways.strips(rails, BlockError) if rails else []
    if roads or least is not None:
      fields = lane_fields(terrain, extent.x1 - extent.x0)
      found += (along(roads, fields, lane) if roads else []) + (lanes(fields, lane, MAIN, least) if least is not None else [])
    strips = street_strips(found)
  squares = {}
  keep_out = []
  for mark in landmarks:
    brushes, plans = landmark(mark, ground, rng)
    # each part's outline in pixels, and a pixel about it; the rows run the other way, so the corners do too
    for plan in plans:
      outline = grown([((x - extent.x0) / extent.dx, (extent.y1 - y) / extent.dy) for x, y in reversed(plan)], 1.0)
      keep_out.append(outline)
      clear(free, outline)
    squares.setdefault((math.floor(mark["at"][0] / SQUARE), math.floor(mark["at"][1] / SQUARE)), []).extend(brushes)
  labels, _ = ndimage.label(free)
  stood = 0
  wet = terrain[..., 2] > 127
  for label, box in enumerate(ndimage.find_objects(labels), 1):
    rows, cols = np.nonzero(labels[box] == label)
    for polygon in outlines(rows + box[0].start, cols + box[1].start, keep_out, wet):
      outline = [step_to(extent, c, r) for c, r in polygon]
      if area(outline) < 0:
        outline.reverse()
      cx, cy = (sum(p[k] for p in outline) / len(outline) for k in (0, 1))
      under = [hit[0] for hit in (ground.at(x, y) for x, y in outline + [(cx, cy)]) if hit]
      if not under:
        continue
      hidden = any(x0 <= cx < x1 and y0 <= cy < y1 for x0, y0, x1, y1 in hide)
      bottom, top = math.floor(min(under) - 1), max(under) + rng.uniform(*heights)
      brushes = [block(outline, bottom, top, rng, hidden)]
      if strips:
        pieces = kept_off(outline, strips)
        if len(pieces) != 1 or abs(area(pieces[0]) - area(outline)) > 1e-6:
          # the outline's own draws are spent, as they would have been: the pieces wear the textures of a stream of their own
          own = random.Random(f"{seed} {cx:.2f} {cy:.2f}")
          brushes = [block(fewer(piece), bottom, top, own, hidden) for piece in pieces]
      squares.setdefault((math.floor(cx / SQUARE), math.floor(cy / SQUARE)), []).extend(brushes)
      stood += len(brushes)
  if bridges:
    for square, brush in decks(terrain, ground, extent, rng, keep_out):
      squares.setdefault(square, []).append(brush)
  for _, held in sorted(squares.items()):
    wall = Entity({"classname": "func_wall"})
    wall.brushes = held
    entities.append(wall)
  return stood


def paint(path: str, seed: int = 1916):
  """Draws the roofs' texture at `path`, rows of terraces seen from above, their ridges along it, with their back yards
  between, its normal map beside it as <name>_norm, and both again for winter, as <name>-winter."""
  import numpy as np
  from scipy import ndimage
  rng = random.Random(seed)
  noise_rng = np.random.default_rng(seed)
  k = PIXELS / SPAN
  colour = np.zeros((PIXELS, PIXELS, 3), np.float32)
  height = np.zeros((PIXELS, PIXELS), np.float32)
  roof = np.zeros((PIXELS, PIXELS), np.float32)

  def span(left, top, width, tall):
    r = np.arange(int(round(top * k)), int(round((top + tall) * k))) % PIXELS
    c = np.arange(int(round(left * k)), int(round((left + width) * k))) % PIXELS
    return np.ix_(r, c)

  colour[:] = (92, 88, 76)
  pitch = math.tan(math.radians(34))
  period = 32.0  # a row of houses, its yards, the row that backs on to them and the alley between
  for p in range(int(SPAN / period)):
    top = p * period
    for start, tall in ((top + 10, 7.0), (top + 27, 5.0)):  # yards, then the alley
      x = 0.0
      while x < SPAN - 0.01:
        width = min(rng.uniform(4, 7), SPAN - x)
        tone = rng.choice(((88, 92, 66), (112, 102, 84), (76, 84, 58), (124, 114, 100)))
        colour[span(x, start, width, tall)] = np.array(tone, np.float32) * rng.uniform(0.85, 1.1)
        if rng.random() < 0.4:  # a back addition or a shed
          colour[span(x + 0.5, start, width * 0.5, tall * 0.4)] = (78, 76, 80)
          height[span(x + 0.5, start, width * 0.5, tall * 0.4)] = 2.5
        colour[span(x, start, 0.25, tall)] = (64, 56, 50)
        height[span(x, start, 0.25, tall)] = 1.6
        x += width
    for start in (top, top + 17):  # the two rows
      x = 0.0
      while x < SPAN - 0.01:
        width = min(rng.uniform(5, 8), SPAN - x)
        slate = rng.random() < 0.65
        tone = np.array((90, 96, 110) if slate else (144, 92, 74), np.float32) * rng.uniform(0.86, 1.12)
        cells = span(x, start, width, 10)
        colour[cells] = tone
        roof[cells] = 1
        rise = (5 - np.abs((np.arange(int(round(start * k)), int(round((start + 10) * k))) + 0.5) / k - start - 5)) * pitch
        height[cells] = (4 + rise)[:, None]
        for course in np.arange(0.4, 10, 0.55):  # the courses of slates or tiles
          colour[span(x, start + course, width, 0.08)] *= 0.82
        colour[span(x, start + 4.9, width, 0.22)] = tone * 1.35  # the ridge
        for edge in (x, x + width - 0.3):  # party walls, and chimneys astride them
          colour[span(edge, start, 0.3, 10)] = tone * 0.6
        stack = span(x, start + rng.uniform(3.6, 5.4), 0.7, rng.uniform(1.0, 1.8))
        colour[stack] = (132, 92, 72)
        height[stack] = 4 + 5 * pitch + 1.2
        x += width

  fine, broad = (tiling_noise(noise_rng, PIXELS, scale) for scale in (4, 160))
  colour *= (1 + 0.07 * fine * roof + 0.09 * broad)[..., None]

  stem, extension = os.path.splitext(path)
  soft = ndimage.gaussian_filter(height, 1.0, mode="wrap")
  save_picture(colour, path)
  save_picture(normal_map(soft, k) * 255, f"{stem}_norm{extension}")
  white = np.clip(0.35 + 0.5 * roof + 0.08 * broad, 0, 0.92)[..., None]
  save_picture(colour * (1 - white) + np.array((214, 220, 230), np.float32) * white, f"{stem}-winter{extension}")
  save_picture(normal_map(soft, k) * 255, f"{stem}-winter_norm{extension}")


def add_arguments(p):
  """The options of the tool, on the parser `p`."""
  add_pipe_arguments(p)
  add_city_arguments(p, terrain_note=", which bound the blocks")
  p.add_argument("--heights", type=float, nargs=2, default=HEIGHTS, metavar=("LOW", "HIGH"),
                 help=f"a block's height above the highest of its ground (default {HEIGHTS[0]:g} {HEIGHTS[1]:g})")
  p.add_argument("--landmarks", metavar="JSON", help="a list of landmarks to stand, as the top of this says")
  p.add_argument("--bridges", action="store_true", help="lay a deck wherever a road crosses water, which the terrain "
                                                       "map paints both")
  p.add_argument("--hide", type=float, nargs=4, action="append", default=[], metavar=("X0", "Y0", "X1", "Y1"),
                 help="do not draw the blocks within this rectangle, which londonfu builds over; repeatable")
  p.add_argument("--along", metavar="ROADS", help="stand no block within a lane of the middle of the roads that vehicles drive: the "
                 "path_corner chains of this .ent, as `terrainfu roadnet` writes it")
  p.add_argument("--streets", type=float, metavar="WIDTH", help="and of the terrain map's painted streets that are painted WIDTH units or "
                 "more from their middle to their edges (0 for them all: that is many blocks, as the top of this says)")
  p.add_argument("--rails", metavar="RAILS", help="and of a railway: the path_corner chains of this .ent, as `terrainfu railnet` writes it, and the half width of a bed either side of them")
  p.add_argument("--lane", type=float, nargs=2, default=LANE, metavar=("MAIN", "SIDE"),
                 help=f"how far from the middle of a main road, and of a side road, no block stands (default {LANE[0]:g} {LANE[1]:g})")
  p.add_argument("--seed", type=int, default=1916)
  p.add_argument("--paint", metavar="IMAGE", help="paint the roofs' texture here, with its normal map and winter's, and "
                                                  "do nothing else")


def parse_args(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  add_arguments(p)
  args = p.parse_args(argv)
  if not args.paint and not (args.terrain and args.city):
    p.error("--terrain and --city are needed, or --paint")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    if args.paint:
      paint(args.paint, args.seed)
      print(f"blockfu: painted {args.paint}, {PIXELS} x {PIXELS}", file=sys.stderr)
      return 0
    terrain, city = load_city_images(args.terrain, args.city, BlockError)
    entities = read_piped_map(args.input, BlockError)
    landmarks = json.load(open(args.landmarks)) if args.landmarks else []
    if any(v <= 0 for v in args.lane) or (args.streets is not None and args.streets < 0):
      raise BlockError("--lane takes two widths of more than 0, and --streets one of 0 or more")
    stood = build(entities, terrain, city, args.seed, args.heights, landmarks, args.bridges, args.hide, tuple(args.lane),
                  args.along, args.streets, args.rails)
    write_map(entities, args.output)
  except (BlockError, sceneryfu.SceneryError, OSError, KeyError, json.JSONDecodeError) as e:
    print(f"blockfu: {e}", file=sys.stderr)
    return 1
  print(f"blockfu: stood {stood} blocks in {sum(e.classname == 'func_wall' for e in entities)} func_walls", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
