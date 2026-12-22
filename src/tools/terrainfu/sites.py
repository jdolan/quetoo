"""Gun sites: the clearings beside the roads where a battery's pieces, or an anti-aircraft gun, stand.

A gun position showed from the air, and was found from it: the earth its crew trod bare about the pieces, the
track worn to it from the road, the spoil of the pits they were dug into, white on the Somme's chalk, and the ground
before the muzzles, fanned dark by their blast. Where a texel is a few units across, more shows: each pit's dark floor,
the gap in its spoil at the back, where the piece was run in, and the paths trodden between the pits. A sites file lists a map's gun sites, one to a line, as `X Y ANGLE GUNS`: the middle of the line
the pieces stand in, the way they face, in degrees with 0 to the east, as the game's `angle` is, and how many stand
there, `SPACING` units apart across that way. A `#` begins a comment.

`terrainfu ground --sites` paints each one into the ground: a clearing of bare, trampled earth about the pieces, a
rounded oblong; a track from it to the nearest road, if there is one within `REACH`; the pits, a ring of darker
spoil about each piece, open at its back; and the blast, a fan of scoured ground before each muzzle, fading out into
the fields. The clearing is flat, and shines as a road does. `details` adds the pits' floors and the paths. The pits' parapets rise about the pieces, in the normal map. `terrainfu mask --sites` keeps the grass out of the clearing and the
track, and `terrainfu front --clear-woods --sites` the trees.

It needs numpy and scipy.
"""

import math
from dataclasses import dataclass

import numpy as np

from toolcommon import smoothstep

# the distance between the pieces of a battery, across the way they face, in units
SPACING = 20.0

# the clearing: how far it reaches before and behind the pieces, and beyond the outer ones on either side, and how
# round its corners are
DEPTH = 18.0
SIDE = 16.0
CORNER = 12.0

# the track: its half-width, and the farthest road it runs to
TRACK = 3.5
REACH = 250.0

# a pit's ring of spoil, from its inner to its outer radius
PIT = (3.5, 6.5)

# the blast: how far before a muzzle it reaches, and its half-angle, in degrees
BLAST = (26.0, 32.0)

# the gap in a pit's spoil at its back, where the piece was run in: its half-angle, in degrees
OPENING = 22.0

# the paths trodden from the back of each pit to a path along behind the pieces: their half-width, and how far behind
# the pieces that path runs
PATH = (1.0, 11.0)


class SitesError(ValueError):
  pass


@dataclass
class Site:
  x: float
  y: float
  angle: float
  guns: int

  def pieces(self):
    """Where each piece stands, its middle, along the line across the way the site faces."""
    a = math.radians(self.angle)
    across = (-math.sin(a), math.cos(a))
    return [(self.x + across[0] * (k - (self.guns - 1) / 2) * SPACING,
             self.y + across[1] * (k - (self.guns - 1) / 2) * SPACING) for k in range(self.guns)]


def load(path: str) -> list:
  """The sites in a sites file."""
  sites = []
  try:
    with open(path) as f:
      lines = f.read().splitlines()
  except OSError as e:
    raise SitesError(f"cannot read the sites {path}: {e}") from e
  for n, line in enumerate(lines, 1):
    words = line.split("#", 1)[0].split()
    if not words:
      continue
    try:
      x, y, angle, guns = float(words[0]), float(words[1]), float(words[2]), int(words[3])
      if len(words) != 4 or guns < 1:
        raise ValueError
    except (ValueError, IndexError):
      raise SitesError(f"{path}:{n}: a site is X Y ANGLE GUNS, GUNS 1 or more, not {line.strip()!r}") from None
    sites.append(Site(x, y, angle, guns))
  return sites


def nearest_roads(terrain, size):
  """A function from a point to the nearest point of road on the terrain map, where its red is a half or more, and
  its distance; or None, if the map has no road. The map's corner pixels' centres lie on the terrain's corners."""
  from scipy.ndimage import distance_transform_edt
  red = np.asarray(terrain)[..., 0]
  road = red >= 0.5
  if not road.any():
    return None
  n, m = road.shape
  sx, sy = size
  _, (rows, cols) = distance_transform_edt(~road, return_indices=True)

  def find(x, y):
    c = int(round(min(max((x + sx / 2) / sx * (m - 1), 0), m - 1)))
    r = int(round(min(max((sy / 2 - y) / sy * (n - 1), 0), n - 1)))
    rx = -sx / 2 + cols[r, c] / (m - 1) * sx
    ry = sy / 2 - rows[r, c] / (n - 1) * sy
    return rx, ry, math.hypot(rx - x, ry - y)

  return find


def grid(size, pixels: int, texels: bool):
  """The x of each column and the y of each row of an image over the terrain's extent: at the centres of a texture's
  texels, whose edges lie on the terrain's corners, or of a map's pixels, whose corner pixels' centres do."""
  sx, sy = size
  k = (np.arange(pixels) + 0.5) / pixels if texels else np.arange(pixels) / (pixels - 1)
  return (-sx / 2 + k * sx).astype(np.float64), (sy / 2 - k * sy).astype(np.float64)


def softness(step: float) -> float:
  """How far either side of a site's edges, in units, they fade, for texels `step` units across: over a texel, and
  over one and a half units at least."""
  return max(0.75, 0.5 * step)


def segment_distance(px, py, ax, ay, bx, by):
  """The distance of each point from the segment between two points."""
  dx, dy = bx - ax, by - ay
  length = dx * dx + dy * dy
  t = np.clip(((px - ax) * dx + (py - ay) * dy) / length, 0.0, 1.0) if length > 0 else 0.0
  return np.hypot(px - (ax + t * dx), py - (ay + t * dy))


def layers(sites, xs, ys, terrain=None, size=None):
  """The sites' layers over an image whose columns lie at `xs` and rows at `ys`, each from 0 to 1: the clearing, with
  its track to the road where the terrain map has one; the pits' spoil; and the blast before the muzzles."""
  h, w = len(ys), len(xs)
  clearing = np.zeros((h, w), dtype=np.float32)
  pits = np.zeros((h, w), dtype=np.float32)
  blast = np.zeros((h, w), dtype=np.float32)
  if not sites:
    return clearing, pits, blast
  step = max(abs(xs[1] - xs[0]) if w > 1 else 1.0, abs(ys[1] - ys[0]) if h > 1 else 1.0)
  soft = softness(step)
  find = nearest_roads(terrain, size) if terrain is not None else None

  for s in sites:
    road = find(s.x, s.y) if find else None
    if road and road[2] > REACH:
      road = None
    extent = max(DEPTH, BLAST[0]) + (s.guns - 1) * SPACING / 2 + SIDE + 2 * soft + (road[2] if road else 0.0)
    c0, c1 = np.searchsorted(xs, s.x - extent), np.searchsorted(xs, s.x + extent)
    r0, r1 = np.searchsorted(-ys, -(s.y + extent)), np.searchsorted(-ys, -(s.y - extent))
    if c1 <= c0 or r1 <= r0:
      continue
    X, Y = np.meshgrid(xs[c0:c1], ys[r0:r1])
    a = math.radians(s.angle)
    fx, fy = math.cos(a), math.sin(a)
    u = (X - s.x) * fx + (Y - s.y) * fy
    v = -(X - s.x) * fy + (Y - s.y) * fx

    # the clearing, a rounded oblong about the line of pieces
    half = (DEPTH, (s.guns - 1) * SPACING / 2 + SIDE)
    qx, qy = np.abs(u) - half[0] + CORNER, np.abs(v) - half[1] + CORNER
    sdf = np.hypot(np.maximum(qx, 0), np.maximum(qy, 0)) + np.minimum(np.maximum(qx, qy), 0) - CORNER
    clear = smoothstep(soft, -soft, sdf)
    if road:
      track = segment_distance(X, Y, s.x, s.y, road[0], road[1])
      clear = np.maximum(clear, smoothstep(TRACK + soft, TRACK - soft, track))

    spoil = np.zeros_like(clear)
    fan = np.zeros_like(clear)
    for px, py in s.pieces():
      du, dv = (X - px) * fx + (Y - py) * fy, -(X - px) * fy + (Y - py) * fx
      r = np.hypot(du, dv)
      behind = np.degrees(np.abs(np.arctan2(dv, -du)))
      spoil = np.maximum(spoil, smoothstep(PIT[0] - soft, PIT[0], r) * smoothstep(PIT[1] + soft, PIT[1], r) *
                         smoothstep(OPENING - 8.0, OPENING + 8.0, behind))
      off = np.degrees(np.abs(np.arctan2(dv, np.maximum(du, 1e-6))))
      fan = np.maximum(fan, (du > 0) * smoothstep(PIT[1], PIT[1] + 2 * soft, r) * smoothstep(BLAST[0], PIT[1], r) *
                       smoothstep(BLAST[1], BLAST[1] * 0.5, off))

    np.maximum(clearing[r0:r1, c0:c1], clear.astype(np.float32), out=clearing[r0:r1, c0:c1])
    np.maximum(pits[r0:r1, c0:c1], spoil.astype(np.float32), out=pits[r0:r1, c0:c1])
    np.maximum(blast[r0:r1, c0:c1], fan.astype(np.float32), out=blast[r0:r1, c0:c1])
  return clearing, pits, blast


def details(sites, xs, ys):
  """The sites' finer layers over an image whose columns lie at `xs` and rows at `ys`, each from 0 to 1, which a texel
  a few units across shows, and a coarser one shows faintly or not at all: each pit's floor, dug below its parapet;
  and the paths trodden from the gap at the back of each pit to a path along behind the pieces."""
  h, w = len(ys), len(xs)
  floors = np.zeros((h, w), dtype=np.float32)
  paths = np.zeros((h, w), dtype=np.float32)
  if not sites:
    return floors, paths
  step = max(abs(xs[1] - xs[0]) if w > 1 else 1.0, abs(ys[1] - ys[0]) if h > 1 else 1.0)
  soft = softness(step)
  # a path narrower than a texel is trodden into it only in part
  faint = min(1.0, 2.0 * PATH[0] / step)
  for s in sites:
    extent = max(DEPTH, PATH[1]) + (s.guns - 1) * SPACING / 2 + SIDE + 2 * soft
    c0, c1 = np.searchsorted(xs, s.x - extent), np.searchsorted(xs, s.x + extent)
    r0, r1 = np.searchsorted(-ys, -(s.y + extent)), np.searchsorted(-ys, -(s.y - extent))
    if c1 <= c0 or r1 <= r0:
      continue
    X, Y = np.meshgrid(xs[c0:c1], ys[r0:r1])
    a = math.radians(s.angle)
    fx, fy = math.cos(a), math.sin(a)
    pieces = s.pieces()
    floor = np.zeros(X.shape)
    trodden = np.zeros(X.shape)
    for px, py in pieces:
      floor = np.maximum(floor, smoothstep(PIT[0] + soft, PIT[0] - soft, np.hypot(X - px, Y - py)))
      trodden = np.maximum(trodden, smoothstep(PATH[0] + soft, PATH[0] - soft,
                                               segment_distance(X, Y, px - fx * PIT[0], py - fy * PIT[0],
                                                                px - fx * PATH[1], py - fy * PATH[1])))
    (ax, ay), (bx, by) = pieces[0], pieces[-1]
    trodden = np.maximum(trodden, smoothstep(PATH[0] + soft, PATH[0] - soft,
                                             segment_distance(X, Y, ax - fx * PATH[1], ay - fy * PATH[1],
                                                              bx - fx * PATH[1], by - fy * PATH[1])))
    np.maximum(floors[r0:r1, c0:c1], floor.astype(np.float32), out=floors[r0:r1, c0:c1])
    np.maximum(paths[r0:r1, c0:c1], (trodden * faint * (1.0 - floor)).astype(np.float32), out=paths[r0:r1, c0:c1])
  return floors, paths
