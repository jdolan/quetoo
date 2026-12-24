#!/usr/bin/env python3
"""Stand each building of a map in a brush of its own shape, in place of its hull of clip, so that the BSP draws it.

sceneryfu stands a map's buildings as misc_models, each in a hull of clip that aircraft strike and nothing draws, and
the client game draws each model only to a distance (cg_buildingDistance). Past it the town would vanish. This makes
each building's stand-in: one convex brush fitted inside its mesh, its walls a little inside the mesh's walls and its
roof below the mesh's roof, coloured as the mesh's walls and roof are, on average. The BSP draws the stand-ins at every
distance, in the shadow pass with the terrain, and up close the model stands about its stand-in, which it hides. A
stand-in is solid, so aircraft strike it as they struck the hull.

Each model is fitted once, from its .obj, in its own axes (its front faces +X):
  - its walls, the planes of the most wall at ground level, facing each way along X and Y;
  - its roof, the highest of the mesh over a grid inside the walls, which the stand-in's roof stays below: flat;
    pitched across X or across Y, each side its own slope; or hipped, its ends alike; whichever holds the most of
    the roof, or a shape of fewer sides that holds nearly as much;
  - its colours, the mean of its textures over its walls' triangles and over its roof's.
Each building of the map is then that brush, turned and placed as the building stands, from below the lowest ground
under it, as its hull was, to its roof. Its sides map into the atlas, a patch of one colour for each model's walls and
one for its roof, so that one texture draws them all.

A ruin has no roof, and stands open to the sky and to the ground between its walls, so it is no one brush: it is a box in
each stretch of wall that it has left, and in what is left of its floors, up to WALLS of them, found from how high it
is solid from the ground (`solid`), and never where it is open. Aircraft and shots pass between them.

A mill, which stands on its post, keeps a hull of clip of its own, as sceneryfu stands it.

It reads a .map and writes it, so that it is the last pass of a map's pipe, after the passes that find the ground, which
would take a stand-in for ground:

  terrainfu brushes ... | sceneryfu --buildings MANIFEST ... | standinfu.py --buildings MANIFEST --atlas PNG -o MAP

It needs numpy, scipy and Pillow.
"""

import argparse
import math
import os
import sys

from mapfile import HULL, read_map, write_map
import sceneryfu
from toolcommon import open_image

INSET = 0.25  # the stand-in lies this far inside the mesh's walls and below its roof
CELL = 0.1  # the grid on which the roof is sampled
NO_STANDIN = ("mill",)  # it stands on its post, and keeps its hull of clip
RUINS = ("ruin",)  # these are a box to each of their walls
# no map stands an aerodrome's building, for the scenarios stand the hangars. Its patches keep their place, so that
# the others keep theirs, at the colours that the maps' atlases have: a new hangar then changes no atlas
HELD = {"aerodrome": ((84, 86, 58), (86, 90, 56))}
WALL_CELL = 0.05  # the grid on which a ruin's walls are sought; a box lies a cell inside its wall's faces
WALLS = 6  # the most boxes to a ruin
WALL_WORTH = 0.3  # the least that one must hold of the ruin that the others do not, in cubic metres
WALL_LEAST = (0.2, 0.6, 0.75)  # the thinnest, shortest and lowest of them
WALL_STEP = 0.5  # the heights that are tried for one are this far apart
WALL_TURNS = (0, -2.5, 2.5, -5, 5)  # how far off square a wall may stand, in degrees
TURN_WORTH = 0.8  # a turned box counts for this much of what it holds, so that a square one is taken if it nearly does
TEXTURE = "aces/buildings-standin"
PATCH, COLUMNS = 32, 8  # each colour's patch of the atlas, and the patches in a row
SCALE = 1.0e4  # each side maps into its patch's middle, so finely that the patch's one colour fills it
SLOPES = [math.tan(math.radians(a)) for a in range(10, 70, 5)]
SIMPLER = 0.9  # a shape with fewer sides wins if it holds this much of the best roof's volume


class StandinError(ValueError):
  pass


def game_directory(manifest_path: str, model: str) -> str:
  """The game directory a manifest's model paths are relative to: the nearest of the manifest's ancestors that holds
  the model."""
  directory = os.path.dirname(os.path.abspath(manifest_path))
  while True:
    if os.path.exists(os.path.join(directory, model)):
      return directory
    parent = os.path.dirname(directory)
    if parent == directory:
      raise StandinError(f"no directory above {manifest_path} holds {model}")
    directory = parent


def load_obj(path: str):
  """The mesh's triangles, in Quetoo's axes (the OBJ is Y-up), their texture coordinates and materials."""
  import numpy as np
  vs, vts, tris, mats, mat = [], [], [], [], None
  with open(path) as f:
    for line in f:
      if line.startswith("v "):
        x, y, z = map(float, line.split()[1:4])
        vs.append((x, z, y))
      elif line.startswith("vt "):
        u, v = map(float, line.split()[1:3])
        vts.append((u, v))
      elif line.startswith("usemtl "):
        mat = line.split(None, 1)[1].strip()
      elif line.startswith("f "):
        refs = [r.split("/") for r in line.split()[1:]]
        idx = [(int(r[0]) - 1, int(r[1]) - 1 if len(r) > 1 and r[1] else 0) for r in refs]
        for k in range(1, len(idx) - 1):
          tris.append((idx[0], idx[k], idx[k + 1]))
          mats.append(mat)
  if not tris:
    raise StandinError(f"{path} holds no faces")
  vs = np.array(vs)
  vts = np.array(vts) if vts else np.zeros((1, 2))
  points = np.array([[vs[i] for i, _ in t] for t in tris])
  uvs = np.array([[vts[j] for _, j in t] for t in tris])
  return points, uvs, mats


class Textures:
  """The models' textures, as RGB arrays, by material: models/<material>.png, .jpg or .tga in the game."""

  def __init__(self, game: str):
    self.game, self.cache = game, {}

  def __call__(self, material):
    import numpy as np
    if material not in self.cache:
      image = None
      for ext in ("png", "jpg", "tga"):
        path = os.path.join(self.game, "models", f"{material}.{ext}")
        if os.path.exists(path):
          image = np.asarray(open_image(path, StandinError, "texture").convert("RGB"), dtype=np.float64)
          break
      self.cache[material] = image
    return self.cache[material]


def mean_colour(uvs, mats, areas, mask, textures):
  """The area-weighted mean colour of the masked triangles, sampled at their centroids; grey if none is textured."""
  import numpy as np
  total, weight = np.zeros(3), 0.0
  for k in np.nonzero(mask)[0]:
    image = textures(mats[k])
    if image is None:
      continue
    u, v = uvs[k].mean(axis=0)
    h, w = image.shape[:2]
    total += image[int((-v % 1.0) * h) % h, int((u % 1.0) * w) % w] * areas[k]
    weight += areas[k]
  return tuple(int(c) for c in (total / weight if weight else np.array([128, 128, 128])))


def wall(points, normals, areas, axis, sign, fallback):
  """The position of the outer wall facing `sign` along `axis`: the plane of the most wall at ground level."""
  import numpy as np
  zmin = points[:, :, 2].min(axis=1)
  d = points[:, :, axis].mean(axis=1)
  mask = (np.abs(normals[:, 2]) < 0.2) & (np.abs(normals[:, axis]) > 0.9) & (zmin < 1.0) & (d * sign > 0)
  if not mask.any():
    return fallback
  keys = np.round(d[mask] / 0.05)
  best, best_area = None, 0.0
  for key in np.unique(keys):
    group = keys == key
    area = areas[mask][group].sum()
    if area > best_area:
      best, best_area = np.average(d[mask][group], weights=areas[mask][group]), area
  return best


def roof(points, normals, xs, ys):
  """The highest surface over each cell of the grid, or -inf where none is."""
  import numpy as np
  heights = np.full((len(xs), len(ys)), -np.inf)
  for k in np.nonzero(np.abs(normals[:, 2]) > 0.05)[0]:
    a, b, c = points[k]
    lo = np.minimum(np.minimum(a, b), c)
    hi = np.maximum(np.maximum(a, b), c)
    i0, i1 = np.searchsorted(xs, lo[0]), np.searchsorted(xs, hi[0], side="right")
    j0, j1 = np.searchsorted(ys, lo[1]), np.searchsorted(ys, hi[1], side="right")
    if i0 >= i1 or j0 >= j1:
      continue
    x, y = np.meshgrid(xs[i0:i1], ys[j0:j1], indexing="ij")
    det = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(det) < 1e-12:
      continue
    l1 = ((b[1] - c[1]) * (x - c[0]) + (c[0] - b[0]) * (y - c[1])) / det
    l2 = ((c[1] - a[1]) * (x - c[0]) + (a[0] - c[0]) * (y - c[1])) / det
    l3 = 1.0 - l1 - l2
    inside = (l1 >= -1e-6) & (l2 >= -1e-6) & (l3 >= -1e-6)
    z = l1 * a[2] + l2 * b[2] + l3 * c[2]
    sub = heights[i0:i1, j0:j1]
    sub[inside] = np.maximum(sub[inside], z[inside])
  return heights


def fit(building, game: str, textures):
  """The stand-in of a building model, in its own axes: its box, its eaves, ridge and roof slopes, and colours."""
  import numpy as np
  points, uvs, mats = load_obj(os.path.join(game, building.model))
  n = np.cross(points[:, 1] - points[:, 0], points[:, 2] - points[:, 0])
  areas = np.linalg.norm(n, axis=1) / 2
  keep = areas > 1e-6
  points, uvs, n, areas = points[keep], uvs[keep], n[keep], areas[keep]
  mats = [m for m, k in zip(mats, keep) if k]
  normals = n / (2 * areas[:, None])

  x1 = wall(points, normals, areas, 0, 1, building.depth / 2) - INSET
  x0 = wall(points, normals, areas, 0, -1, -building.depth / 2) + INSET
  y1 = wall(points, normals, areas, 1, 1, building.width / 2) - INSET
  y0 = wall(points, normals, areas, 1, -1, -building.width / 2) + INSET
  xs = np.arange(x0 + CELL / 2, x1, CELL)
  ys = np.arange(y0 + CELL / 2, y1, CELL)
  if not len(xs) or not len(ys):
    raise StandinError(f"{building.name}'s walls leave no room inside them")
  heights = roof(points, normals, xs, ys)
  covered = np.isfinite(heights).mean()
  if not covered:
    raise StandinError(f"{building.name} has no roof over its floor")
  under = np.where(np.isfinite(heights), heights - INSET, np.inf)
  e = under[np.isfinite(under)].min()

  x, y = np.meshgrid(xs, ys, indexing="ij")
  finite = np.isfinite(under)
  inf = math.inf
  # the roofs tried: flat; pitched across x or across y, each side its own slope; hipped, its ends alike
  flat = dict(px=inf, mx=inf, py=inf, my=inf)
  tried = [flat]
  tried += [dict(px=a, mx=b, py=inf, my=inf) for a in SLOPES for b in SLOPES]
  tried += [dict(px=inf, mx=inf, py=a, my=b) for a in SLOPES for b in SLOPES]
  tried += [dict(px=a, mx=a, py=b, my=b) for a in SLOPES for b in SLOPES]
  shapes = []
  for s in tried:
    f = np.full(x.shape, np.inf)
    for key, distance in (("px", x1 - x), ("mx", x - x0), ("py", y1 - y), ("my", y - y0)):
      if math.isfinite(s[key]):
        f = np.minimum(f, s[key] * distance)
    pitched = np.isfinite(f).any()
    lowest = (under - f)[finite].min() if pitched else e
    for eaves in np.linspace(lowest, e, 6) if pitched else [e]:
      if eaves < 0.5:
        continue
      top = eaves + f
      over = finite & (top > under)
      r = under[over].min() if over.any() else top.max()
      if r < eaves + 1e-3:
        r = eaves
      volume = np.minimum(r, top).sum() * CELL * CELL
      roofed = pitched and r > eaves + 1e-3
      cap = (not roofed) or r < top.max() - 1e-3
      sides = sum(math.isfinite(v) for v in s.values()) if roofed else 0
      shapes.append((sides + cap, volume, dict(s) if roofed else dict(flat), eaves, r, cap))
  if not shapes:
    raise StandinError(f"{building.name}'s roof is too low for a stand-in")
  best = max(shape[1] for shape in shapes)
  simple = [shape for shape in shapes if shape[1] >= SIMPLER * best - 1e-9]
  sides, volume, slopes, e, r, cap = min(simple, key=lambda shape: (shape[0], -shape[1]))

  walls = np.abs(normals[:, 2]) < 0.5
  roofs = (np.abs(normals[:, 2]) >= 0.5) & (points[:, :, 2].mean(axis=1) > 1.0)
  return dict(name=building.name, x0=x0, x1=x1, y0=y0, y1=y1, e=e, r=r, slopes=slopes, cap=cap,
              covered=covered, volume=volume, sides=sides,
              wall=mean_colour(uvs, mats, areas, walls, textures), roof=mean_colour(uvs, mats, areas, roofs, textures),
              points=points)


def solid(points, cell=WALL_CELL, ground=0.05):
  """How high a mesh stands solid from the ground, over a grid: up to the first of its surfaces above each cell, if that
  faces up, as a wall's top does; and 0 where the first faces down, as a lintel's does, or there is none. Returns the
  grid's x, its y and the heights."""
  import numpy as np
  lo, hi = points.reshape(-1, 3).min(axis=0), points.reshape(-1, 3).max(axis=0)
  xs, ys = (np.arange(lo[a] + cell / 2, hi[a], cell) for a in (0, 1))
  first, top = np.full((len(xs), len(ys)), np.inf), np.zeros((len(xs), len(ys)), bool)
  for a, b, c in points:
    normal = np.cross(b - a, c - a)
    if abs(normal[2]) < 0.02 * np.linalg.norm(normal):
      continue
    i0, i1 = np.searchsorted(xs, min(a[0], b[0], c[0])), np.searchsorted(xs, max(a[0], b[0], c[0]), side="right")
    j0, j1 = np.searchsorted(ys, min(a[1], b[1], c[1])), np.searchsorted(ys, max(a[1], b[1], c[1]), side="right")
    if i0 >= i1 or j0 >= j1:
      continue
    x, y = np.meshgrid(xs[i0:i1], ys[j0:j1], indexing="ij")
    det = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    l1 = ((b[1] - c[1]) * (x - c[0]) + (c[0] - b[0]) * (y - c[1])) / det
    l2 = ((c[1] - a[1]) * (x - c[0]) + (a[0] - c[0]) * (y - c[1])) / det
    z = l1 * a[2] + l2 * b[2] + (1.0 - l1 - l2) * c[2]
    near = (l1 >= -1e-6) & (l2 >= -1e-6) & (l1 + l2 <= 1.0 + 1e-6) & (z > ground) & (z < first[i0:i1, j0:j1])
    first[i0:i1, j0:j1][near] = z[near]
    top[i0:i1, j0:j1][near] = normal[2] < 0  # load_obj swaps Y and Z, which turns the mesh's faces about
  return xs, ys, np.where(top & np.isfinite(first), first, 0.0)


def largest(gain, thin: int, short: int):
  """The rectangle of the grid that gains the most, (gain, i0, i1, j0, j1), over cells that are each -inf, where it may not
  lie, or 0 or more, and that is at least `thin` cells one way and `short` the other. The ends are past its last. None if
  there is none."""
  import numpy as np
  best = None
  barred = ~np.isfinite(gain)
  value = np.where(barred, 0.0, gain)
  rows, columns = gain.shape
  j = np.arange(columns)
  for i0 in range(rows):
    if barred[i0].all():
      continue
    # for each last row, and each column, the sum of the solid columns that end there, unbroken from the last that is not
    shut = np.logical_or.accumulate(barred[i0:], axis=0)
    count = int(np.argmax(shut.all(axis=1))) or (0 if shut[0].all() else len(shut))
    shut = shut[:count]
    total = np.cumsum(np.where(shut, 0.0, np.cumsum(value[i0:i0 + count], axis=0)), axis=1)
    last = np.maximum.accumulate(np.where(shut, j, -1), axis=1)
    run = total - np.where(last >= 0, np.take_along_axis(total, np.maximum(last, 0), axis=1), 0.0)
    high, wide = np.arange(1, count + 1)[:, None], j - last
    run[~((np.minimum(high, wide) >= thin) & (np.maximum(high, wide) >= short))] = 0.0
    k = int(np.argmax(run))
    r, c = divmod(k, columns)
    if run[r, c] > (best[0] if best else 0.0):
      best = (float(run[r, c]), i0, i0 + r + 1, int(last[r, c]) + 1, c + 1)
  return best


def shown(points, box, step=0.1):
  """The lowest height at which a box is seen from outside through a hole in the mesh, along a level line from its sides
  that face away from the model's middle, or infinity if it is hidden all over. A side that faces in is not looked at:
  where a ruin's wall has no inner face, its box stands in for one."""
  import numpy as np
  c, sn = math.cos(box["turn"]), math.sin(box["turn"])
  local = np.stack([c * points[..., 0] + sn * points[..., 1], c * points[..., 1] - sn * points[..., 0], points[..., 2]], axis=-1)
  # a face that is turned away is not drawn. load_obj swaps Y and Z, which turns them all about
  facing = -np.cross(local[:, 1] - local[:, 0], local[:, 2] - local[:, 0])
  lowest = math.inf
  for axis, end, sign in ((0, "x1", 1), (0, "x0", -1), (1, "y1", 1), (1, "y0", -1)):
    if box[end] * sign <= 0:
      continue
    across = 1 - axis
    lo, hi = (box["y0"], box["y1"]) if axis == 0 else (box["x0"], box["x1"])
    us, zs = np.arange(lo + step / 2, hi, step), np.arange(step / 2, box["e"], step)
    hidden = np.zeros((len(us), len(zs)), bool)
    u, z = np.meshgrid(us, zs, indexing="ij")
    for t in local[((local[..., axis] * sign).max(axis=1) > box[end] * sign) & (facing[:, axis] * sign > 0)]:
      a, b, d = t[:, [across, 2]]
      det = (b[1] - d[1]) * (a[0] - d[0]) + (d[0] - b[0]) * (a[1] - d[1])
      if abs(det) < 1e-9:
        continue
      l1 = ((b[1] - d[1]) * (u - d[0]) + (d[0] - b[0]) * (z - d[1])) / det
      l2 = ((d[1] - a[1]) * (u - d[0]) + (a[0] - d[0]) * (z - d[1])) / det
      far = (l1 * t[0, axis] + l2 * t[1, axis] + (1.0 - l1 - l2) * t[2, axis]) * sign > box[end] * sign
      hidden |= (l1 >= -1e-6) & (l2 >= -1e-6) & (l1 + l2 <= 1.0 + 1e-6) & far
    if not hidden.all():
      lowest = min(lowest, float(z[~hidden].min()) - step / 2)
  return lowest


def fit_ruin(building, game: str, textures):
  """The stand-in of a ruin: a box to each stretch of wall that it has left, in its own axes, and its colours. The boxes
  are taken one by one, each the one that holds the most of the ruin that the others do not."""
  import numpy as np
  from scipy import ndimage
  points, uvs, mats = load_obj(os.path.join(game, building.model))
  n = np.cross(points[:, 1] - points[:, 0], points[:, 2] - points[:, 0])
  areas = np.linalg.norm(n, axis=1) / 2
  normals = n / np.maximum(2 * areas, 1e-12)[:, None]
  xs, ys, heights = solid(points)
  # the boxes keep a cell within the walls' faces, and INSET below their tops
  heights = np.maximum(ndimage.minimum_filter(heights, size=3, mode="constant") - INSET, 0.0)

  # the grid turned each way about the model's origin
  u, v = np.meshgrid(xs, ys, indexing="ij")
  turned = []
  for degrees in WALL_TURNS:
    turn = math.radians(degrees)
    x, y = math.cos(turn) * u - math.sin(turn) * v, math.sin(turn) * u + math.cos(turn) * v
    at = ((x - xs[0]) / WALL_CELL, (y - ys[0]) / WALL_CELL)
    h = heights if not turn else ndimage.map_coordinates(ndimage.minimum_filter(heights, size=2), at, order=0, cval=0.0)
    turned.append((turn, x, y, h))

  def gain(k, z, sought):
    """What a box z high would hold over each cell of the k'th grid that those sought before did not."""
    _, x, y, h = turned[k]
    held = np.zeros(h.shape)
    for b in sought:
      c, sn = math.cos(b["turn"]), math.sin(b["turn"])
      bu, bv = c * x + sn * y, c * y - sn * x
      inside = (bu > b["x0"]) & (bu < b["x1"]) & (bv > b["y0"]) & (bv < b["y1"])
      held[inside] = np.maximum(held[inside], b["e"])
    return np.where(h >= z, np.maximum(z - held, 0.0), -np.inf)

  # each turn and height, and the most that a box of them held when it was last sought, which only falls as others are
  # stood: so the first whose own is sought again and still leads is the best
  thin, short = (max(1, round(w / WALL_CELL)) for w in WALL_LEAST[:2])
  tried = [[math.inf, k, z, None] for k in range(len(turned)) for z in np.arange(WALL_LEAST[2], heights.max() + WALL_STEP, WALL_STEP)]
  boxes, sought = [], []
  while len(boxes) < WALLS:
    fresh = set()
    while True:
      tried.sort(key=lambda t: -t[0])
      lead = tried[0]
      if id(lead) in fresh:
        break
      lead[3] = largest(gain(lead[1], lead[2], sought), thin, short)
      lead[0] = lead[3][0] * WALL_CELL ** 2 * (TURN_WORTH if turned[lead[1]][0] else 1.0) if lead[3] else 0.0
      fresh.add(id(lead))
    held, k, z, found = tried[0]
    if held < WALL_WORTH:
      break
    _, i0, i1, j0, j1 = found
    turn, _, _, h = turned[k]
    box = dict(name=building.name, turn=turn, x0=float(xs[i0] - WALL_CELL / 2), x1=float(xs[i1 - 1] + WALL_CELL / 2),
               y0=float(ys[j0] - WALL_CELL / 2), y1=float(ys[j1 - 1] + WALL_CELL / 2), e=float(h[i0:i1, j0:j1].min()),
               slopes=dict(px=math.inf, mx=math.inf, py=math.inf, my=math.inf), cap=True)
    sought.append(dict(box))
    # it stops below any hole that it would be seen through, and what is above that is not sought again
    box["e"] = box["r"] = min(box["e"], shown(points, box) - WALL_CELL)
    if box["e"] >= WALL_LEAST[2]:
      boxes.append(box)
  if not boxes:
    raise StandinError(f"{building.name} has no wall to stand")
  walls = np.abs(normals[:, 2]) < 0.5
  return dict(name=building.name, boxes=boxes, sides=len(boxes), points=points,
              wall=mean_colour(uvs, mats, areas, walls, textures), roof=mean_colour(uvs, mats, areas, ~walls, textures))


def planes(s, bottom):
  """The stand-in's planes in its own axes, (normal, distance, kind), each the boundary of n.p <= d."""
  out = [((1, 0, 0), s["x1"], "wall"), ((-1, 0, 0), -s["x0"], "wall"), ((0, 1, 0), s["y1"], "wall"),
         ((0, -1, 0), -s["y0"], "wall"), ((0, 0, -1), -bottom, "bottom")]
  e, k = s["e"], s["slopes"]
  if math.isfinite(k["px"]):
    out.append(((k["px"], 0, 1), e + k["px"] * s["x1"], "roof"))
  if math.isfinite(k["mx"]):
    out.append(((-k["mx"], 0, 1), e - k["mx"] * s["x0"], "roof"))
  if math.isfinite(k["py"]):
    out.append(((0, k["py"], 1), e + k["py"] * s["y1"], "roof"))
  if math.isfinite(k["my"]):
    out.append(((0, -k["my"], 1), e - k["my"] * s["y0"], "roof"))
  if s["cap"]:
    out.append(((0, 0, 1), s["r"], "roof"))
  result = []
  for normal, d, kind in out:
    length = math.sqrt(sum(c * c for c in normal))
    result.append((tuple(c / length for c in normal), d / length, kind))
  return result


def num(v):
  return ("%.4f" % v).rstrip("0").rstrip(".") if abs(v) > 5e-5 else "0"


def patch_centre(index):
  return (index % COLUMNS) * PATCH + PATCH / 2, (index // COLUMNS) * PATCH + PATCH / 2


def brush(entity, s, index, ground, foundation, texture=TEXTURE):
  """The stand-in's brush, turned and placed as the building stands, its sides mapped into the model's patches."""
  import numpy as np
  x, y, z = (float(v) for v in entity.keys["origin"].split())
  yaw = math.radians(float(entity.keys["angles"].split()[1])) + s.get("turn", 0.0)
  c, sn = math.cos(yaw), math.sin(yaw)
  corners = [(x + c * u - sn * v, y + sn * u + c * v)
             for u, v in ((s["x0"], s["y0"]), (s["x1"], s["y0"]), (s["x1"], s["y1"]), (s["x0"], s["y1"]))]
  low = ground.lowest([(round(a, 3), round(b, 3)) for a, b in corners])
  if low is None:
    raise StandinError(f"no ground under the {s['name']} at {x:g} {y:g}")
  bottom = math.floor(low - foundation) - z
  centre = np.array([x, y, z + (bottom + s["e"]) / 2])
  lines = []
  for normal, d, kind in planes(s, bottom):
    nw = np.array([c * normal[0] - sn * normal[1], sn * normal[0] + c * normal[1], normal[2]])
    dw = d + nw @ np.array([x, y, z])
    p = centre - (nw @ centre - dw) * nw
    u = np.cross(nw, (0.0, 0.0, 1.0))
    u = np.array([1.0, 0.0, 0.0]) if np.linalg.norm(u) < 1e-6 else u / np.linalg.norm(u)
    v = np.cross(nw, u)
    a, b, cc = p + 64 * u, p, p + 64 * v
    points = " ".join("( %s )" % " ".join(num(t) for t in q) for q in (a, b, cc))
    if kind == "bottom":
      lines.append(f"{points} common/caulk [ {num(u[0])} {num(u[1])} {num(u[2])} 0 ] "
                   f"[ {num(v[0])} {num(v[1])} {num(v[2])} 0 ] 0 0.25 0.25")
      continue
    px, py = patch_centre(2 * index + (kind == "roof"))
    su = px - (centre @ u) / SCALE
    sv = py - (centre @ v) / SCALE
    lines.append(f"{points} {texture} [ {num(u[0])} {num(u[1])} {num(u[2])} {num(su)} ] "
                 f"[ {num(v[0])} {num(v[1])} {num(v[2])} {num(sv)} ] 0 {SCALE:g} {SCALE:g}")
  return lines


def profile(s):
  """The stand-in's cross-sections: along its depth at its middle, and across its width."""
  import numpy as np
  xc, yc = (s["x0"] + s["x1"]) / 2, (s["y0"] + s["y1"]) / 2
  e, r, k = s["e"], s["r"], s["slopes"]

  def top(x, y):
    t = r
    for key, distance in (("px", s["x1"] - x), ("mx", x - s["x0"]), ("py", s["y1"] - y), ("my", y - s["y0"])):
      if math.isfinite(k[key]):
        t = min(t, e + k[key] * distance)
    return t

  along = [(x, top(x, yc)) for x in np.linspace(s["x0"], s["x1"], 41)]
  across = [(y, top(xc, y)) for y in np.linspace(s["y0"], s["y1"], 41)]
  return along, across


def sheet(standins, path):
  """Each model's side and end elevations, the mesh in grey and its stand-in in red, to check the fits by eye."""
  from PIL import Image, ImageDraw
  w, h = 320, 200
  image = Image.new("RGB", (2 * w, h * len(standins)), "white")
  draw = ImageDraw.Draw(image)
  for row, s in enumerate(standins):
    points = s["points"]
    extent = max(abs(points[:, :, :2]).max(), points[:, :, 2].max()) * 1.1
    k = min(w, h) / (2 * extent) * 1.6
    for col, axis in enumerate((0, 1)):
      ox, oy = col * w + w / 2, row * h + h - 20

      def to(a, z):
        return ox + a * k, oy - z * k
      for t in points:
        draw.polygon([to(q[axis], q[2]) for q in t], outline=(170, 170, 170))
      for b in s.get("boxes", ()):
        c, sn = math.cos(b["turn"]), math.sin(b["turn"])
        ends = [(c * u - sn * v, sn * u + c * v)[axis] for u in (b["x0"], b["x1"]) for v in (b["y0"], b["y1"])]
        draw.line([to(a, z) for a, z in ((min(ends), 0), (min(ends), b["e"]), (max(ends), b["e"]), (max(ends), 0), (min(ends), 0))],
                  fill=(220, 0, 0), width=2)
      if "boxes" in s:
        continue
      along, across = profile(s)
      lo, hi = (s["x0"], s["x1"]) if axis == 0 else (s["y0"], s["y1"])
      outline = [(lo, 0)] + (along if axis == 0 else across) + [(hi, 0)]
      draw.line([to(a, z) for a, z in outline] + [to(lo, 0)], fill=(220, 0, 0), width=2)
    label = f"{s['name']}  {len(s['boxes'])} walls" if "boxes" in s else \
      (f"{s['name']}  eaves {s['e']:.2f}  ridge {s['r']:.2f}  sides {s['sides']}  "
       f"roof covers {100 * s['covered']:.0f}%")
    draw.text((4, row * h + 2), label, fill=(0, 0, 0))
    draw.rectangle([2 * w - 40, row * h + 4, 2 * w - 24, row * h + 20], fill=s["wall"])
    draw.rectangle([2 * w - 20, row * h + 4, 2 * w - 4, row * h + 20], fill=s["roof"])
  image.save(path)


def atlas(standins):
  """The atlas: each stand-in's walls' colour and its roof's, a patch each, in rows of COLUMNS, square at least."""
  from PIL import Image, ImageDraw
  rows = math.ceil(2 * len(standins) / COLUMNS)
  image = Image.new("RGB", (COLUMNS * PATCH, max(rows, COLUMNS) * PATCH), (128, 128, 128))
  draw = ImageDraw.Draw(image)
  for index, s in enumerate(standins):
    for k, colour in enumerate((s["wall"], s["roof"])):
      px, py = patch_centre(2 * index + k)
      draw.rectangle([px - PATCH / 2, py - PATCH / 2, px + PATCH / 2 - 1, py + PATCH / 2 - 1], fill=colour)
  return image


def fit_all(manifest, game: str):
  """Each model's stand-in, in the manifest's order, the ruins last, but for those that keep a hull: (stand-ins, index
  by model). The index is of the atlas's patches, so that a map made before the ruins had any still reads its own."""
  textures = Textures(game)
  standins, index = [], {}
  for ruins in (False, True):
    for building in manifest:
      if building.category in NO_STANDIN or (building.category in RUINS) != ruins:
        continue
      index[building.model] = len(standins)
      standin = (fit_ruin if ruins else fit)(building, game, textures)
      if building.category in HELD:
        standin["wall"], standin["roof"] = HELD[building.category]
      standins.append(standin)
  return standins, index


def stand(entities, manifest, standins, index, texture=TEXTURE):
  """Replaces the map's hulls of clip with each building's stand-in, in the worldspawn, or a hull of its own for a
  building that keeps one. Returns (hulls removed, stand-ins, hulls)."""
  ground = sceneryfu.Ground(entities)
  world = entities[0]
  if world.classname != "worldspawn":
    raise StandinError("the map does not begin with its worldspawn, which holds the stand-ins")
  by_model = {b.model: b for b in manifest}
  before = len(world.brushes)
  world.brushes = [b for b in world.brushes if not any(f" {HULL} " in line for line in b)]
  removed = before - len(world.brushes)
  made, hulled = 0, 0
  for e in entities:
    if e.classname != "misc_model" or e.keys.get("model") not in by_model:
      continue
    building = by_model[e.keys["model"]]
    if building.model in index:
      k = index[building.model]
      for s in standins[k].get("boxes", [standins[k]]):
        world.brushes.append(brush(e, s, k, ground, building.foundation, texture))
      made += 1
    else:
      world.brushes.append(sceneryfu.hull(e, building, ground))
      hulled += 1
  return removed, made, hulled


def parse_args(argv=None):
  p = argparse.ArgumentParser(description="Stand each building of a map in a brush of its own shape, in place of its "
                                          "hull of clip, so that the BSP draws it. Reads a .map and writes it.")
  p.add_argument("-i", "--input", help="input .map file; standard input if omitted")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")
  p.add_argument("--buildings", required=True, metavar="MANIFEST",
                 help="the buildings' manifest, as sceneryfu's --buildings, whose models are fitted")
  p.add_argument("--atlas", required=True, metavar="PNG", help="where to write the atlas of the stand-ins' colours")
  p.add_argument("--texture", default=TEXTURE, help=f"the atlas's name as the map's brushes name it (default {TEXTURE})")
  p.add_argument("--game", help="the game directory the manifest's models are in (default: the nearest above the "
                                "manifest that holds them)")
  p.add_argument("--sheet", metavar="PNG", help="draws each model and its stand-in, side and end, to check the fits")
  return p.parse_args(argv)


def main(argv=None) -> int:
  args = parse_args(argv)
  try:
    manifest = sceneryfu.load_manifest(args.buildings)
    game = args.game or game_directory(args.buildings, manifest[0].model)
    standins, index = fit_all(manifest, game)
    entities = read_map(args.input)
    if not entities:
      raise StandinError(f"{args.input or 'the input'} holds no map")
    removed, made, hulled = stand(entities, manifest, standins, index, args.texture)
    atlas(standins).save(args.atlas)
    if args.sheet:
      sheet(standins, args.sheet)
    write_map(entities, args.output)
  except (StandinError, sceneryfu.SceneryError, OSError) as e:
    print(f"standinfu: {e}", file=sys.stderr)
    return 1
  print(f"standinfu: fitted {len(standins)} models; removed {removed} hulls of clip; stood {made} stand-ins and "
        f"{hulled} hulls", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
