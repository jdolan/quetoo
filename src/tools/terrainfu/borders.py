"""The borders between the parcels of land, as line segments with a kind: hedge, wall or none.

The painter cuts the country into parcels (`ground.Parcels`, whose points come first from a generator seeded with the map's seed), and `detail` hedges a share
of their borders, each whole or not at all, by a hash of the two parcels it parts. This is the same decision, as segments, for whoever places something along
them: the models of a hedge's bushes and a wall, and the detail map's distance to them (`detailmap`).

Kinds: 0 none, 1 hedge, 2 wall. A border is one kind, whole, and where it crosses a road, water, a village or the front it is cut, so a kind's segments leave a gap
there. A segment's ends are clipped to the map. The file is little-endian: a version (uint32, 1), a count (uint32), and for each segment float32 x1, y1, x2, y2 and
a uint8 kind, in the world's units with y to the north, as the painter's.
"""

import struct

import numpy as np

NONE, HEDGE, WALL = 0, 1, 2
VERSION = 1


def _hash(a, b, key: int):
  from .detail import hash_keys
  return hash_keys(np.minimum(a, b), np.maximum(a, b), np.full(np.shape(a), key))


def _clip(p, q, half: float):
  """The part of segment p-q inside the square of half-size `half` about the origin (Liang-Barsky), as (p, q), or None."""
  t0, t1 = 0.0, 1.0
  d = q - p
  for k in (0, 1):
    for sign in (-1.0, 1.0):
      # sign * (p + t d) <= half
      den, num = sign * d[k], half - sign * p[k]
      if abs(den) < 1e-12:
        if num < 0:
          return None
        continue
      t = num / den
      if den > 0:
        t1 = min(t1, t)
      else:
        t0 = max(t0, t)
      if t0 > t1:
        return None
  return p + d * t0, p + d * t1


def parcel_borders(size: float, seed: int, spacing: float, share, wall: float = 0.0, gate=None):
  """The parcels' borders over a map `size` units across, as arrays: x1, y1, x2, y2 (float32), kind (uint8) and the two parcels' cells (int64, a < b).

  The parcels are `Parcels(default_rng(seed), (size, size), spacing)`, those of `detail`, and a border is hedged if its hash is below `share`, an array of
  the map's pixels (see `detail.hedge_share`) read at the border's middle. Of the borders that are not, a share `wall` are walls, by a hash of its own.
  `gate`, an array of the map's pixels that is true where a hedge or a wall may stand (open land, off the roads and the water), cuts each border where it is false."""
  from scipy.spatial import Voronoi
  from .ground import Parcels

  parcels = Parcels(np.random.default_rng(seed), (size, size), spacing)
  n = share.shape[0]
  texel = size / n
  lo, span = parcels.lo, parcels.span
  reach = int(np.ceil(size / 2 / spacing)) + 2
  cells, points = [], []
  for j in range(-reach, reach + 1):
    for i in range(-reach, reach + 1):
      cx, cy = (i - lo[0]) % span[0], (j - lo[1]) % span[1]
      points.append(((i + parcels.jitter[0, cy, cx]) * spacing, (j + parcels.jitter[1, cy, cx]) * spacing))
      cells.append(cy * span[0] + cx)
  points = np.array(points, dtype=np.float64)
  cells = np.array(cells, dtype=np.int64)
  vor = Voronoi(points)
  half = size / 2
  out = []
  for (i, j), verts in zip(vor.ridge_points, vor.ridge_vertices):
    if -1 in verts:
      continue
    p, q = vor.vertices[verts[0]], vor.vertices[verts[1]]
    clipped = _clip(p, q, half)
    if clipped is None:
      continue
    a, b = int(cells[i]), int(cells[j])
    out.append((clipped[0], clipped[1], a, b))
  count = len(out)
  x1 = np.array([o[0][0] for o in out], dtype=np.float32)
  y1 = np.array([o[0][1] for o in out], dtype=np.float32)
  x2 = np.array([o[1][0] for o in out], dtype=np.float32)
  y2 = np.array([o[1][1] for o in out], dtype=np.float32)
  a = np.array([o[2] for o in out], dtype=np.int64)
  b = np.array([o[3] for o in out], dtype=np.int64)
  mx, my = (x1 + x2) / 2, (y1 + y2) / 2
  col = np.clip(((mx + half) / texel).astype(np.int64), 0, n - 1)
  row = np.clip(((half - my) / texel).astype(np.int64), 0, n - 1)
  kind = np.zeros(count, dtype=np.uint8)
  hedged = _hash(a, b, seed) < share[row, col]
  walled = ~hedged & (_hash(a, b, seed + 7) < wall)
  kind[hedged], kind[walled] = HEDGE, WALL
  kept = (kind != NONE)
  x1, y1, x2, y2, kind, a, b = x1[kept], y1[kept], x2[kept], y2[kept], kind[kept], a[kept], b[kept]
  if gate is not None:
    x1, y1, x2, y2, kind, a, b = cut(x1, y1, x2, y2, kind, a, b, gate, size)
  return x1, y1, x2, y2, kind, a, b


def cut(x1, y1, x2, y2, kind, a, b, gate, size: float):
  """The segments with the stretches where `gate` (an array of the map's pixels) is false taken out: each becomes the runs of it that stand, sampled a texel apart."""
  n = gate.shape[0]
  texel = size / n
  half = size / 2
  out = [[], [], [], [], [], [], []]
  for k in range(len(x1)):
    length = float(np.hypot(x2[k] - x1[k], y2[k] - y1[k]))
    steps = max(2, int(np.ceil(length / texel)) + 1)
    t = np.linspace(0.0, 1.0, steps)
    x, y = x1[k] + (x2[k] - x1[k]) * t, y1[k] + (y2[k] - y1[k]) * t
    c = np.clip(((x + half) / texel).astype(np.int64), 0, n - 1)
    r = np.clip(((half - y) / texel).astype(np.int64), 0, n - 1)
    on = gate[r, c]
    if not on.any():
      continue
    edges = np.flatnonzero(np.diff(np.concatenate(([0], on.astype(np.int8), [0]))))
    for s, e in zip(edges[::2], edges[1::2]):
      if e - 1 <= s:
        continue
      for lst, v in zip(out, (x[s], y[s], x[e - 1], y[e - 1], kind[k], a[k], b[k])):
        lst.append(v)
  dtypes = (np.float32, np.float32, np.float32, np.float32, np.uint8, np.int64, np.int64)
  return tuple(np.array(lst, dtype=dt) for lst, dt in zip(out, dtypes))


def write_borders_dat(path: str, x1, y1, x2, y2, kind):
  """Writes the segments as the file that the client reads (see the module's description), renamed into place."""
  import os
  data = bytearray(struct.pack("<II", VERSION, len(x1)))
  for k in range(len(x1)):
    data += struct.pack("<ffffB", float(x1[k]), float(y1[k]), float(x2[k]), float(y2[k]), int(kind[k]))
  part = path + ".part"
  with open(part, "wb") as f:
    f.write(data)
  os.replace(part, path)


def distance_to_borders(x1, y1, x2, y2, size: float, pixels: int, reach: float = 63.0):
  """For each pixel of a map `pixels` across, the distance in units to the nearest of the segments, or `reach` where none is within it (the detail map's A)."""
  from scipy.ndimage import distance_transform_edt
  from PIL import Image, ImageDraw
  texel = size / pixels
  image = Image.new("L", (pixels, pixels), 0)
  draw = ImageDraw.Draw(image)
  half = size / 2
  for k in range(len(x1)):
    draw.line([((x1[k] + half) / texel, (half - y1[k]) / texel), ((x2[k] + half) / texel, (half - y2[k]) / texel)], fill=255, width=1)
  line = np.asarray(image) > 0
  if not line.any():
    return np.full((pixels, pixels), reach, dtype=np.float32)
  return np.minimum(distance_transform_edt(~line).astype(np.float32) * texel, reach)
