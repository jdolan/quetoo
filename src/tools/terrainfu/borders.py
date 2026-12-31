"""The borders between the parcels of land, as line segments with a kind: hedge or wall.

The painter cuts the country into parcels (`ground.Parcels`, whose points come first from a generator seeded with the map's seed), and hedges every border of
them where its noise, `standing`, is a half or more: a hedge with gaps. The models of a hedge's bushes and of a wall are placed along the same lines, from
the same noise, which the painter keeps in its plan, and the detail map's distance to them (`detailmap`) is of the same segments.

Kinds: 1 hedge, where the painter's hedge stands; 2 wall, a share of the borders, the painter's hedge being replaced by a stone wall along the whole of each. A stretch is cut where it crosses a road, water, a
village or the front. A segment's ends are clipped to the map. Hedges and walls also stand about the villages, on the edges of their paddocks that the painter hedges (`country.girdle_lines`), cut
where a yard, a garden, a building or a road lies and by a gate's gap now and then; and 3 is a row of an orchard's trees, one segment a run of the painter's trees in a row, from the first to the last,
each end a tree's middle, the trees `spacing` units apart along it. The file is little-endian: a version (uint32, 2), a count (uint32), the orchards' tree spacing (float32, 0 if no segment is
kind 3), and for each segment float32 x1, y1, x2, y2 and a uint8 kind, in the world's units with y to the north, as the painter's. Version 1, which a reader may still take, has no spacing.
"""

import struct

import numpy as np

NONE, HEDGE, WALL, ORCHARD = 0, 1, 2, 3
VERSION = 2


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


def hedge_standing(hedge, pixels: int, n: int):
  """Where the painter's hedges stand, as an array of `n` across: its `standing`, from 0 to 1, which the painter multiplies into the parcels' edges, so that
  a hedge has gaps. `hedge` is the plan's: the lattice that the painter's noise is drawn on, and its measure (see `ground.ground`)."""
  from toolcommon import smoothstep
  from . import par
  lattice, measure = hedge
  at = ((np.arange(n) + 0.5) * pixels / n).astype(np.int64)
  field = par.lattice_window(lattice, pixels, at, at) / np.float32(2.5 * measure)
  return smoothstep(-0.6, 0.0, field).astype(np.float32)


def parcel_borders(size: float, seed: int, spacing: float, standing, wall: float = 0.0, gate=None):
  """The parcels' borders over a map `size` units across, as arrays: x1, y1, x2, y2 (float32), kind (uint8) and the two parcels' cells (int64).

  The parcels are `Parcels(default_rng(seed), (size, size), spacing)`, which `terrainfu ground` cuts its fields from. The painter hedges every border, and a
  hedge stands where `standing` (see `hedge_standing`) is a half or more: a border is a hedge along those stretches of it. A share `wall` of the borders,
  by what the painter decides them by (`ground.pair_hash`, which it paints a wall by), are a wall in place of the hedge, along the whole border. `gate`, an array of the map's pixels,
  is true where a hedge or a wall may stand (open land, off the roads and the water): each stretch is cut where it is false."""
  from scipy.spatial import Voronoi
  from .ground import Parcels, pair_hash

  parcels = Parcels(np.random.default_rng(seed), (size, size), spacing)
  n = standing.shape[0]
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
  out = [[], [], [], [], [], [], []]
  for (i, j), verts in zip(vor.ridge_points, vor.ridge_vertices):
    if -1 in verts:
      continue
    clipped = _clip(vor.vertices[verts[0]], vor.vertices[verts[1]], half)
    if clipped is None:
      continue
    p, q = clipped
    a, b = int(cells[i]), int(cells[j])
    walled = bool(pair_hash(a, b, 1) < wall)
    length = float(np.hypot(*(q - p)))
    steps = max(2, int(np.ceil(length / texel)) + 1)
    t = np.linspace(0.0, 1.0, steps)
    x, y = p[0] + (q[0] - p[0]) * t, p[1] + (q[1] - p[1]) * t
    c = np.clip(((x + half) / texel).astype(np.int64), 0, n - 1)
    r = np.clip(((half - y) / texel).astype(np.int64), 0, n - 1)
    open_ = np.ones(steps, bool) if gate is None else gate[r, c]
    stands = standing[r, c] >= 0.5
    # a wall replaces its border's hedge whole; the others are hedged where the painter's noise stands
    for kind, on in ((HEDGE, stands & open_ & (not walled)), (WALL, open_ if walled else np.zeros(steps, bool))):
      if not on.any():
        continue
      edges = np.flatnonzero(np.diff(np.concatenate(([0], on.astype(np.int8), [0]))))
      for s, e in zip(edges[::2], edges[1::2]):
        if e - 1 <= s:
          continue
        for lst, v in zip(out, (x[s], y[s], x[e - 1], y[e - 1], kind, a, b)):
          lst.append(v)
  dtypes = (np.float32, np.float32, np.float32, np.float32, np.uint8, np.int64, np.int64)
  return tuple(np.array(lst, dtype=dt) for lst, dt in zip(out, dtypes))


def land_of_inputs(inp, size: float, n: int):
  """The land layers (`detail.land_layers`) of a ground's inputs at `n` pixels across: where the roads, water, woods, villages and front are, or None if
  the map has no terrain."""
  from .detail import land_layers, villages
  from .ground import at_texels
  if inp.terrain is None:
    return None
  terrain = inp.terrain
  n = n or terrain.shape[0]
  shape = (n, n)
  if terrain.shape[0] != n:
    terrain = np.stack([at_texels(terrain[..., k], n) for k in range(3)], axis=-1)
  city = np.zeros(shape, bool) if inp.city is None else at_texels(np.asarray(inp.city, dtype=np.float32), n) >= 0.5
  front = np.zeros(shape, np.float32) if inp.front is None else at_texels(np.asarray(inp.front, dtype=np.float32), n)
  return land_layers(terrain, city, front, size, villages(terrain, size, 0.0))


def borders_of_plan(plan, inp, size: float, pixels: int, seed: int, spacing: float, wall: float = 0.25, n: int = 0, preset=None):
  """The borders of a painted ground, from its plan (which holds where its hedges stand) and its inputs (whose roads, water, woods, village and front keep
  hedges and walls off): the segments of `parcel_borders`, then those of the villages' paddocks and orchards (`country.girdle_lines`) if the preset has a girdle,
  and, last, the orchards' tree spacing; or None if the plan has no hedges or the map no terrain."""
  if plan.hedge is None or inp.terrain is None:
    return None
  n = n or inp.terrain.shape[0]
  land = land_of_inputs(inp, size, n)
  standing = hedge_standing(plan.hedge, pixels, n)
  x1, y1, x2, y2, kind, a, b = parcel_borders(size, seed, spacing, standing, wall, land.hedge_gate)
  tree_spacing = 0.0
  if preset is not None and "girdle" in preset and getattr(plan, "girdle", None) and inp.built:
    from . import country
    lines = country.girdle_lines(plan.girdle, inp.built, (size, size), preset, seed, (land.road_d > 4.0) & (land.water_d > 4.0) & (land.woods_d > 0.0), wall)
    if lines is not None:
      lx1, ly1, lx2, ly2, lkind, tree_spacing = lines
      none = np.full(len(lx1), -1, np.int64)
      x1, y1, x2, y2 = (np.concatenate((u, w)) for u, w in ((x1, lx1), (y1, ly1), (x2, lx2), (y2, ly2)))
      kind, a, b = np.concatenate((kind, lkind)), np.concatenate((a, none)), np.concatenate((b, none))
  return x1, y1, x2, y2, kind, a, b, tree_spacing


def write_borders_dat(path: str, x1, y1, x2, y2, kind, spacing: float = 0.0):
  """Writes the segments as the file that the client reads (see the module's description), renamed into place. `spacing` is the orchards' trees' (0 for none)."""
  import os
  data = bytearray(struct.pack("<IIf", VERSION, len(x1), spacing if (np.asarray(kind) == ORCHARD).any() else 0.0))
  for k in range(len(x1)):
    data += struct.pack("<ffffB", float(x1[k]), float(y1[k]), float(x2[k]), float(y2[k]), int(kind[k]))
  part = path + ".part"
  with open(part, "wb") as f:
    f.write(data)
  os.replace(part, path)


def distance_to_borders(x1, y1, x2, y2, size: float, pixels: int, reach: float = 63.0):
  """For each pixel of a map `pixels` across, the distance in units to the nearest of the segments, or `reach` where none is within it (the detail map's A).
  It is measured to points laid along the segments, a quarter of a unit apart at most, so that it is smooth and not stepped by the texels."""
  from scipy.spatial import cKDTree
  if len(x1) == 0:
    return np.full((pixels, pixels), reach, dtype=np.float32)
  texel = size / pixels
  half = size / 2
  points = []
  for k in range(len(x1)):
    n = max(2, int(np.ceil(np.hypot(x2[k] - x1[k], y2[k] - y1[k]) / 0.25)) + 1)
    t = np.linspace(0.0, 1.0, n)
    points.append(np.stack((x1[k] + (x2[k] - x1[k]) * t, y1[k] + (y2[k] - y1[k]) * t), axis=-1))
  tree = cKDTree(np.concatenate(points))
  out = np.empty((pixels, pixels), dtype=np.float32)
  xs = -half + (np.arange(pixels) + 0.5) * texel
  for row in range(0, pixels, 256):
    ys = half - (np.arange(row, min(row + 256, pixels)) + 0.5) * texel
    gx, gy = np.meshgrid(xs, ys)
    d, _ = tree.query(np.stack((gx.ravel(), gy.ravel()), axis=-1), distance_upper_bound=reach)
    out[row:row + len(ys)] = np.minimum(d, reach).reshape(len(ys), pixels)
  return out
