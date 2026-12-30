#!/usr/bin/env python3
"""Lays a skin on the ground: a strip of one texture along each line, as thin models just above the ground's facets.

  sceneryfu.py ... | terracefu.py ... | skinfu.py --lines _rails.ent --roads _roads.ent --models models/mapobjects/rails/cappy | standinfu.py ...
  skinfu.py --paint models/mapobjects/rails

A railway's track, a cobbled road: what is wider and finer than the ground's own texture can draw, and does not stand out of the ground
as a brush would. Thin brushes close over the ground would take the faces of the ground beside them and compile a map several times
the size, so the skin is models, as terracefu's cobbles are, and it takes their code: the strip is cut along the ground's own facets
(`terracefu.clip`, over `terracefu.Facets`) so that it lies flat on each, `LIFT` above them, so that the ground does not show through
from afar.

The strip is a quad to each straight of a line, mitred where two straights meet, so that nothing overlaps and nothing is left bare.
Its texture runs along it: u is across, from the strip's left to its right, and v is the distance from the line's start, so that the
pattern turns with each bend and has no seam at a corner. A texture of the skin's `span` metres tiles along the strip. A strip may
change its texture's region along its length: a railway's is the track's, and the crossing's where a road crosses it.

The models are one to a SQUARE of the map, as the cobbles are, under `--models`, a directory under the game data's models/, with
a `misc_model` for each that goes into the map (or `--entities FILE`). The models, the material and the textures are loose files:
what they look like may change with no bake, but where the strip lies is the ground's, and changes with the bake.

`--paint` draws the railway's texture, in a directory of its own that every map's models share.
"""

import argparse
import math
import os
import sys
from dataclasses import dataclass, field

import numpy as np

import terracefu
from mapfile import PLACES, Entity, add_pipe_arguments, fmt, read_piped_map, write_map
from terracefu import SQUARE, Facets, clip, ground_tops, lift


class SkinError(ValueError):
  pass


@dataclass
class Skin:
  """What is laid: its material (a name under models/), how wide a strip is and how many metres of it a repeat of the texture
  covers, how far over the ground it lies, how much further where the strip is of a kind that lies over another's (a crossing's deck over
  the cobbles of the street that it crosses), and the parts of the texture's width that it may take, by what the strip is there."""
  material: str
  width: float
  span: float
  lift: float = 0.1
  raised: dict = field(default_factory=dict)
  regions: dict = field(default_factory=lambda: {"": (0.0, 1.0)})


# the railway: a bed 5.12 m across, with the sleepers' ends and the rails among them, and, on the texture's other half, a level crossing's
# rails and boards, which lie on the road that crosses and let it show
RAILS = Skin("mapobjects/rails/rails", width=5.12, span=2.56, raised={"crossing": 0.15}, regions={"track": (0.0, 0.5), "crossing": (0.5, 1.0)})
# a road crossing a railway is this wide where the line has no sleepers, in metres either side of its middle line, and no more
CROSSING_MARGIN = 1.0
CROSSING_REACH = 12.0
ROAD_WIDTH = 8.0


class Quad:
  """The strip over one straight of a line: from `a` to `b`, `half` to either side of it, and its ends cut by the mitres that join it
  to the straights before and after. `s0` and `s1` are the distances along the line at its ends."""

  def __init__(self, a, b, normal, half, mitre_a, mitre_b, s0, s1, kind):
    self.a, self.b, self.normal, self.half, self.s0, self.s1, self.kind = a, b, normal, half, s0, s1, kind
    self.left_a, self.right_a = a + half * mitre_a, a - half * mitre_a
    self.left_b, self.right_b = b + half * mitre_b, b - half * mitre_b

  def polygon(self):
    """Counterclockwise, as seen from above."""
    return [tuple(self.right_a), tuple(self.right_b), tuple(self.left_b), tuple(self.left_a)]

  def at(self, p):
    """(across, along) of a point of the strip: across from 0 at its left edge to 1 at its right, along in metres from the line's
    start. Both are the strip's own, so that two quads that meet agree on a point of the mitre between them."""
    p = np.asarray(p, dtype=np.float64)
    across = 0.5 - float((p - self.a) @ self.normal) / (2 * self.half)
    start = self.left_a + across * (self.right_a - self.left_a)
    end = self.left_b + across * (self.right_b - self.left_b)
    along = end - start
    t = float((p - start) @ along) / float(along @ along)
    return across, self.s0 + t * (self.s1 - self.s0)


def mitre(before, after):
  """The vector from the line's point to the corner of the strip's left edge there, for a half width of one: the sum of the two straights'
  normals, scaled so that it is one wide of each. Past a turn of 150 degrees it is the later normal's, which no mitre could keep."""
  total = 1.0 + float(before @ after)
  return (before + after) / total if total > 0.25 else after


def quads(points, half, kinds=None):
  """The strip along a line, as a list of Quads. `kinds` is the kind of each straight, or none for all one."""
  pts = [np.asarray(p, dtype=np.float64) for p in points]
  keep = [pts[0]]
  kept_kinds = []
  for i in range(1, len(pts)):
    if math.dist(pts[i], keep[-1]) > 1e-6:
      keep.append(pts[i])
      kept_kinds.append(kinds[i - 1] if kinds else "")
  pts = keep
  if len(pts) < 2:
    return []
  along = np.array([0.0] + [math.dist(a, b) for a, b in zip(pts, pts[1:])]).cumsum()
  unit = [(b - a) / math.dist(a, b) for a, b in zip(pts, pts[1:])]
  normals = [np.array((-u[1], u[0])) for u in unit]
  mitres = [normals[0]] + [mitre(normals[i - 1], normals[i]) for i in range(1, len(normals))] + [normals[-1]]
  return [Quad(pts[i], pts[i + 1], normals[i], half, mitres[i], mitres[i + 1], float(along[i]), float(along[i + 1]), kept_kinds[i])
          for i in range(len(normals))]


def lay(lines, facets: Facets, skin: Skin = RAILS, kinds=None):
  """Lays the skin along each of the `lines` (arrays of points in units, or (points, kinds) pairs, a kind to each straight), on the
  ground's facets. Returns the pieces, each a convex polygon cut to one facet: its corners (x, y, z), each corner's texture coordinates
  (u, v) with v in repeats along the strip, and the facet's normal."""
  pieces = []
  for line in lines:
    points, line_kinds = line if isinstance(line, tuple) else (line, kinds)
    for quad in quads(points, skin.width / 2, line_kinds):
      kind = quad.kind or next(iter(skin.regions))
      u0, u1 = skin.regions[kind]
      height = skin.lift + skin.raised.get(kind, 0.0)
      polygon = quad.polygon()
      for outline, plane in facets.under(polygon):
        piece = clip(polygon, outline, least=0.02)
        if not piece:
          continue
        coordinates = []
        for c in piece:
          across, along = quad.at(c)
          coordinates.append((u0 + min(max(across, 0.0), 1.0) * (u1 - u0), along / skin.span))
        (nx, ny, nz), _ = plane
        length = math.sqrt(nx * nx + ny * ny + nz * nz)
        pieces.append(([lift(c, plane, height) for c in piece], coordinates, (nx / length, ny / length, nz / length)))
  return pieces


def crossings(line, roads, width=ROAD_WIDTH):
  """Where a road crosses a line, the lengths along the line, (start, end), of what the road takes of it, its width and a margin, at most
  CROSSING_REACH to either side of where the middles meet. `roads` are lines too, and `width` how wide a road is."""
  line = np.asarray(line, dtype=np.float64)
  along = np.array([0.0] + [math.dist(a, b) for a, b in zip(line, line[1:])]).cumsum()
  found = []
  for road in roads:
    road = np.asarray(road, dtype=np.float64)
    if len(road) < 2:
      continue
    lo, hi = np.minimum(road.min(0), road.max(0)), np.maximum(road.min(0), road.max(0))
    if line[:, 0].max() < lo[0] - width or line[:, 0].min() > hi[0] + width or line[:, 1].max() < lo[1] - width or line[:, 1].min() > hi[1] + width:
      continue
    ra, rb = road[:-1], road[1:]
    for i in range(len(line) - 1):
      p, q = line[i], line[i + 1]
      d = q - p
      e = rb - ra
      denominator = d[0] * e[:, 1] - d[1] * e[:, 0]
      with np.errstate(divide="ignore", invalid="ignore"):
        t = ((ra[:, 0] - p[0]) * e[:, 1] - (ra[:, 1] - p[1]) * e[:, 0]) / denominator
        k = ((ra[:, 0] - p[0]) * d[1] - (ra[:, 1] - p[1]) * d[0]) / denominator
      for j in np.nonzero((np.abs(denominator) > 1e-9) & (t >= 0) & (t <= 1) & (k >= 0) & (k <= 1))[0]:
        sine = abs(denominator[j]) / (np.hypot(*d) * np.hypot(*e[j]))
        reach = min((width / 2 + CROSSING_MARGIN) / max(sine, 0.2), CROSSING_REACH)
        at = along[i] + t[j] * math.hypot(*d)
        found.append((at - reach, at + reach))
  found.sort()
  merged = []
  for a, b in found:
    if merged and a <= merged[-1][1]:
      merged[-1] = (merged[-1][0], max(merged[-1][1], b))
    else:
      merged.append((a, b))
  return merged


def split(line, spans):
  """A line cut at the ends of each of `spans`, (start, end) lengths along it: the points, and the kind, "crossing" or "track", of each
  straight."""
  line = [np.asarray(p, dtype=np.float64) for p in line]
  along = [0.0]
  for a, b in zip(line, line[1:]):
    along.append(along[-1] + math.dist(a, b))
  cuts = sorted({s for span in spans for s in span if 0.0 < s < along[-1]})
  points, lengths = [], []
  j = 0
  for i in range(len(line) - 1):
    points.append(line[i])
    lengths.append(along[i])
    while j < len(cuts) and cuts[j] < along[i + 1]:
      if cuts[j] > along[i]:
        t = (cuts[j] - along[i]) / (along[i + 1] - along[i])
        points.append(line[i] + t * (line[i + 1] - line[i]))
        lengths.append(cuts[j])
      j += 1
  points.append(line[-1])
  lengths.append(along[-1])
  kinds = ["crossing" if any(a <= (lengths[i] + lengths[i + 1]) / 2 <= b for a, b in spans) else "track" for i in range(len(points) - 1)]
  return points, kinds


def write_models(directory: str, skin: Skin, pieces):
  """Writes the pieces as models under `directory`, a game data's models/... directory, one to each SQUARE of the map that has any,
  and returns the `misc_model`s that stand them, each at its square's middle. A model of an earlier run that this one does not
  write is removed, and nothing else is."""
  at = os.path.abspath(directory).replace(os.sep, "/")
  if "/models/" not in at:
    raise SkinError(f"{directory} is not under a game data's models/")
  name = at[at.index("/models/") + len("/models/"):]
  os.makedirs(directory, exist_ok=True)
  first = f"usemtl {skin.material}"
  for old in os.listdir(directory):
    if terracefu.SQUARE_MODEL.fullmatch(old):
      with open(os.path.join(directory, old), errors="replace") as f:
        ours = f.readline().rstrip("\n") == first
      if ours:
        os.remove(os.path.join(directory, old))

  squares = {}
  for piece in pieces:
    x, y, _ = piece[0][0]
    squares.setdefault((int(math.floor(x / SQUARE)), int(math.floor(y / SQUARE))), []).append(piece)

  entities = []
  for (i, j), held in sorted(squares.items()):
    cx, cy = (i + 0.5) * SQUARE, (j + 0.5) * SQUARE
    # a texture that tiles reads as well from any whole repeat: the first of the square's keeps the coordinates small
    turn_back = math.floor(min(v for _, coordinates, _ in held for _, v in coordinates))
    lines = [first]
    index = normals = 0
    for corners, coordinates, (nx, ny, nz) in held:
      # aces's models wind clockwise, seen from the way they face
      a, b, c = corners[0], corners[1], corners[2]
      u, v = [b[k] - a[k] for k in range(3)], [c[k] - a[k] for k in range(3)]
      winding = (u[1] * v[2] - u[2] * v[1]) * nx + (u[2] * v[0] - u[0] * v[2]) * ny + (u[0] * v[1] - u[1] * v[0]) * nz
      order = range(len(corners)) if winding < 0 else range(len(corners) - 1, -1, -1)
      for k in order:
        x, y, z = corners[k]
        lines.append(f"v {x - cx:.2f} {z:.2f} {y - cy:.2f}")
        lines.append(f"vt {coordinates[k][0]:.4f} {coordinates[k][1] - turn_back:.4f}")
      lines.append(f"vn {fmt(nx, PLACES)} {fmt(nz, PLACES)} {fmt(ny, PLACES)}")
      normals += 1
      for k in range(1, len(corners) - 1):
        lines.append("f " + " ".join(f"{index + m + 1}/{index + m + 1}/{normals}" for m in (0, k, k + 1)))
      index += len(corners)
    model = f"{i}_{j}".replace("-", "m")
    with open(os.path.join(directory, f"{model}.obj"), "w") as f:
      f.write("\n".join(lines) + "\n")
    entities.append(Entity({"classname": "misc_model", "model": f"models/{name}/{model}.obj",
                            "origin": f"{fmt(cx, PLACES)} {fmt(cy, PLACES)} 0", "angles": "0 0 0"}))
  return entities


def stream_tops(path: str, lines, margin: float = 12.0):
  """The ground's tops that lie near `lines`, read from the .map at `path` without holding the rest of it: the brushes of its
  entities that have a face textured `<map>/ground`, whose cells (as `Facets`' are) touch the cells within `margin` of a line.
  What `terracefu.ground_tops` makes of a map's brushes, for a map too big to hold."""
  cell = Facets.CELL
  near = set()
  for line in lines:
    line = np.asarray(line, dtype=np.float64)
    for a, b in zip(line, line[1:]):
      steps = max(int(math.dist(a, b) / (cell / 4)), 1)
      for t in np.linspace(0.0, 1.0, steps + 1):
        x, y = a + t * (b - a)
        for i in range(int((x - margin) // cell), int((x + margin) // cell) + 1):
          for j in range(int((y - margin) // cell), int((y + margin) // cell) + 1):
            near.add((i, j))

  class World:
    brushes = None

  def brushes():
    depth, held = 0, None
    with open(path, errors="replace") as f:
      for line in f:
        text = line.strip()
        if text == "{":
          depth += 1
          if depth == 2:
            held = []
        elif text == "}":
          if depth == 2 and held is not None:
            ground = [l for l in held if "/ground " in l]
            if ground and touches(ground):
              yield held
            held = None
          depth -= 1
        elif held is not None and text and not text.startswith("//"):
          held.append(text)

  def touches(ground):
    for text in ground:
      try:
        numbers = [float(w) for w in text.replace("(", " ").replace(")", " ").split()[:9]]
      except ValueError:
        return True
      xs, ys = numbers[0::3], numbers[1::3]
      for i in range(int(min(xs) // cell), int(max(xs) // cell) + 1):
        for j in range(int(min(ys) // cell), int(max(ys) // cell) + 1):
          if (i, j) in near:
            return True
    return False

  world = World()
  world.brushes = brushes()
  return list(ground_tops(world))


def read_lines(path: str):
  """The lines of a railway or a road net's file: corners of a `_rails.ent` or `_roads.ent`, or a survey's JSON."""
  from terrainfu.rails import read
  try:
    return read(path, 0.0, SkinError)
  except (ValueError, OSError) as e:
    raise SkinError(str(e)) from e


def skin_lines(rail_paths, road_paths, skin: Skin = RAILS):
  """The lines to lay, each cut at the roads that cross it."""
  roads = [line for path in road_paths for line in read_lines(path)]
  out, crossed = [], 0
  for path in rail_paths:
    for line in read_lines(path):
      spans = crossings(line, roads) if roads and "crossing" in skin.regions else []
      crossed += len(spans)
      out.append(split(line, spans) if spans else (line, ["track"] * (len(line) - 1)))
  return out, crossed


# the texture, its normal and specular maps and winter's: what `paint` writes, and its material
PAINTED = ("rails.png", "rails_norm.jpg", "rails_spec.png", "rails-winter.png", "rails-winter_norm.jpg", "rails-winter_spec.png", "rails.mat")
HEIGHT, HALF = 256, 512  # texels, of a centimetre each, of the texture's height, which tiles along the track, and of each half's width
SLEEPER_STEP, SLEEPER_THICK, SLEEPER_LONG = 64, 24, 260  # sleepers, 0.64 m apart, 0.24 thick and 2.6 m long
GAUGE, HEAD, FOOT = 143.5, 7.0, 13.0  # the rails' gauge between their heads' inner faces, and a head's width and a foot's
BED = 222  # how far a side the ballast reaches from the middle, before its ragged edge
SNOW = np.array((222, 228, 236), np.float32)


def cells(rng, cell: float):
  """A tile of stones: the index of the nearest of a jittered grid of seeds to each texel, which tiles along its height, its distance and
  the second nearest's, and the seeds' places."""
  from scipy.spatial import cKDTree
  rows, columns = int(HEIGHT / cell), int(HALF / cell)
  step = np.array((HEIGHT / rows, HALF / columns))
  seeds = np.array([((j + rng.random()) * step[0], (i + rng.random()) * step[1]) for j in range(rows) for i in range(columns)])
  wrapped = np.concatenate((seeds, seeds - (HEIGHT, 0), seeds + (HEIGHT, 0)))
  yy, xx = np.mgrid[0:HEIGHT, 0:HALF] + 0.5
  d, nearest = cKDTree(wrapped).query(np.column_stack((yy.ravel(), xx.ravel())), k=2)
  return (nearest[:, 0] % len(seeds)).reshape(HEIGHT, HALF), d[:, 0].reshape(HEIGHT, HALF), d[:, 1].reshape(HEIGHT, HALF), seeds


def smooth(edge0, edge1, x):
  t = np.clip((x - edge0) / (edge1 - edge0), 0.0, 1.0)
  return t * t * (3 - 2 * t)


def paint_half(rng, kind: str):
  """One half of the texture, HEIGHT by HALF texels: the colour (RGB), the alpha, the height in metres, and the shine, how brightly and
  how sharply it shines, and how much of it snow lies on in winter."""
  from scipy import ndimage
  yy, xx = np.mgrid[0:HEIGHT, 0:HALF].astype(np.float32) + 0.5
  across = xx - HALF / 2
  colour = np.zeros((HEIGHT, HALF, 3), np.float32)
  alpha = np.zeros((HEIGHT, HALF), np.float32)
  height = np.zeros((HEIGHT, HALF), np.float32)
  shine = np.zeros((HEIGHT, HALF, 2), np.float32)
  snow = np.zeros((HEIGHT, HALF), np.float32)
  rails = [HALF / 2 - GAUGE / 2 - HEAD / 2, HALF / 2 + GAUGE / 2 + HEAD / 2]
  sleepers = [SLEEPER_STEP / 2 + SLEEPER_STEP * k for k in range(HEIGHT // SLEEPER_STEP)]

  if kind == "track":
    # the ballast: stones of a few centimetres, each its own grey, darker where they meet, low and dark toward the edge, the edge ragged
    stone, near, next_near, seeds = cells(rng, 5.0)
    palette = np.array(((150, 145, 135), (138, 132, 122), (166, 160, 148), (122, 117, 112), (172, 160, 138), (112, 104, 96), (180, 178, 172)), np.float32)
    weights = np.array((0.30, 0.22, 0.16, 0.12, 0.08, 0.07, 0.05))
    tone = palette[rng.choice(len(palette), size=len(seeds), p=weights)] * rng.lognormal(0.0, 0.08, (len(seeds), 1)).astype(np.float32)
    crevice = np.clip(1.0 - (next_near - near) / 2.5, 0.0, 1.0)
    out = np.abs(seeds[:, 1] - HALF / 2)
    reach = BED + 22 * rng.random(len(seeds)) - 10
    kept = out < reach
    colour[:] = tone[stone] * (1.0 - 0.5 * crevice[..., None])
    colour *= (1.0 - 0.18 * smooth(130, 240, np.abs(across)))[..., None]
    alpha[:] = kept[stone]
    dome = np.clip(1.0 - (near / 4.2) ** 2, 0.0, 1.0)
    height[:] = 0.03 * dome * (1.0 - 0.6 * smooth(120, 240, np.abs(across)))
    shine[..., 0], shine[..., 1] = 0.12, 0.25
    snow[:] = np.clip(0.85 - 0.7 * crevice, 0.0, 1.0)
    for i, y in enumerate(sleepers):
      dy = (yy - y + HEIGHT / 2) % HEIGHT - HEIGHT / 2
      shift = rng.integers(-3, 4)
      thick = SLEEPER_THICK + rng.integers(-2, 3)
      long = SLEEPER_LONG + rng.integers(-6, 7)
      inside = (np.abs(dy) < thick / 2) & (np.abs(across - shift) < long / 2)
      # a sleeper's edges are a little rounded, its ends lighter where the grain shows
      edge = np.minimum(thick / 2 - np.abs(dy), long / 2 - np.abs(across - shift))
      grain = ndimage.gaussian_filter(rng.standard_normal((HEIGHT, HALF)).astype(np.float32), (0.7, 14.0))
      grain /= grain.std() + 1e-6
      wood = np.array((60, 52, 44), np.float32) * (0.82 + 0.3 * rng.random()) * (1.0 + 0.09 * grain[..., None])
      end = smooth(long / 2 - 14, long / 2 - 2, np.abs(across - shift))[..., None]
      wood = wood * (1 - 0.5 * end) + np.array((86, 72, 58), np.float32) * 0.5 * end
      colour[inside] = wood[inside]
      alpha[inside] = 1.0
      height[inside] = 0.045 * np.clip(edge[inside] / 3.0, 0.15, 1.0)
      shine[inside] = (0.10, 0.20)
      snow[inside] = 0.55
      for c in rails:
        plate = (np.abs(dy) < 8) & (np.abs(xx - c) < 9.5)
        colour[plate] = np.array((66, 62, 60), np.float32) * (0.9 + 0.2 * rng.random())
        height[plate] = 0.058
        shine[plate] = (0.40, 0.45)
        snow[plate] = 0.35
        for bx, by in ((-6, -4), (6, 4)):
          bolt = ((yy - y - by) ** 2 + (xx - c - bx) ** 2) < 3.5
          colour[bolt] = (120, 114, 108)
          height[bolt] = 0.066
          shine[bolt] = (0.6, 0.6)
    fill = np.array((140, 135, 126), np.float32)
  else:
    # a crossing: boards across the track, between the rails and a little way beyond them, the flangeways beside the rails dark, and the
    # rest clear, so that the road under shows
    fill = np.array((96, 86, 74), np.float32)
    board = 24
    inner = GAUGE / 2 - 5.5
    outer = GAUGE / 2 + HEAD + 13.0 / 2 + 45
    for i in range(HEIGHT // board + 1):
      y0 = i * board
      dy = yy - y0
      for lo, hi in ((-inner, inner), (-outer, -(GAUGE / 2 + HEAD + 3)), (GAUGE / 2 + HEAD + 3, outer)):
        left, right = lo + rng.integers(-4, 5), hi + rng.integers(-4, 5)
        inside = (dy >= 0) & (dy < board - 1.5) & (across >= left) & (across <= right)
        shade = 0.78 + 0.35 * rng.random()
        grain = ndimage.gaussian_filter(rng.standard_normal((HEIGHT, HALF)).astype(np.float32), (0.6, 10.0))
        grain /= grain.std() + 1e-6
        timber = np.array((98, 88, 76), np.float32) * shade * (1.0 + 0.08 * grain[..., None])
        colour[inside] = timber[inside]
        alpha[inside] = 1.0
        height[inside] = 0.05 * np.clip(np.minimum(dy[inside], board - 1.5 - dy[inside]) / 1.5, 0.2, 1.0)
        shine[inside] = (0.08, 0.2)
        snow[inside] = 0.6
    way = np.zeros((HEIGHT, HALF), bool)
    for c in rails:
      way |= (np.abs(xx - c) > HEAD / 2) & (np.abs(xx - c) < HEAD / 2 + 5.5) & (np.abs(across) < GAUGE / 2 + HEAD)
    colour[way & (alpha > 0)] = (34, 31, 28)
    height[way & (alpha > 0)] = 0.0

  # the rails: a worn steel head on a rusty foot, over both halves
  for c in rails:
    d = np.abs(xx - c)
    foot = np.clip(FOOT / 2 + 0.5 - d, 0.0, 1.0)
    head = np.clip(HEAD / 2 + 0.5 - d, 0.0, 1.0)
    wear = 1.0 + 0.10 * ndimage.gaussian_filter(rng.standard_normal((HEIGHT, 1)).astype(np.float32), (6.0, 0.0), mode="wrap")
    rust = np.array((88, 64, 50), np.float32) * (0.85 + 0.3 * rng.random((HEIGHT, HALF, 1)).astype(np.float32))
    steel = (np.array((158, 156, 154), np.float32) + 50 * smooth(2.4, 0.0, d)[..., None]) * wear[..., None]
    colour[:] = colour * (1 - foot[..., None]) + rust * foot[..., None]
    colour[:] = colour * (1 - head[..., None]) + steel * head[..., None]
    alpha[:] = np.maximum(alpha, foot)
    height[:] = np.maximum(height, foot * 0.065 + head * (0.115 - 0.02 * (d / (HEAD / 2)) ** 2 - 0.065))
    shine[:] = np.where((foot > 0.5)[..., None], np.array((0.35, 0.35), np.float32), shine)
    shine[:] = np.where((head > 0.5)[..., None], np.array((0.92, 0.88), np.float32), shine)
    snow[:] = np.where(foot > 0.5, 0.15, snow)
    snow[:] = np.where(head > 0.5, 0.08, snow)

  # the cavities are darker: what lies below its surroundings, the ground between sleepers and about the rails
  hollow = np.clip(ndimage.gaussian_filter(height, 3.5, mode=("wrap", "nearest")) - height, 0.0, 0.06) / 0.06
  colour *= (1.0 - 0.32 * hollow)[..., None]
  opaque = alpha > 0.5
  colour[~opaque] = fill
  return colour, (opaque | (alpha > 0.0)).astype(np.float32), height, shine, snow


def paint_rails(directory: str, seed: int = 1914):
  """Writes the railway's texture, its normal and specular maps and winter's, and its material, under `directory`."""
  from PIL import Image
  from toolcommon import normal_map
  rng = np.random.default_rng(seed)
  halves = [paint_half(rng, kind) for kind in ("track", "crossing")]
  colour, alpha, height, shine, snow = (np.concatenate([h[i] for h in halves], axis=1) for i in range(5))
  alpha = (alpha > 0.5).astype(np.float32)

  def save(path, rgb, a=None):
    pixels = np.clip(rgb, 0, 255).astype(np.uint8)
    if a is None:
      Image.fromarray(pixels).save(path, quality=92)
    else:
      Image.fromarray(np.dstack((pixels, (a * 255).astype(np.uint8))), "RGBA").save(path, optimize=True)

  def spec(path, share):
    layers = [Image.fromarray(np.round(np.clip(shine[..., i] * share, 0, 1) * 255).astype(np.uint8)) for i in (0, 1)]
    Image.merge("RGBA", (layers[0], layers[0], layers[0], layers[1])).save(path, optimize=True)

  join = lambda name: os.path.join(directory, name)
  save(join("rails.png"), colour, alpha)
  save(join("rails_norm.jpg"), normal_map(height, 100.0) * 255)
  spec(join("rails_spec.png"), 1.0)
  white = np.clip(snow, 0.0, 0.96)[..., None]
  save(join("rails-winter.png"), colour * 0.93 * (1 - white) + SNOW * white, alpha)
  save(join("rails-winter_norm.jpg"), normal_map(height * (1 - 0.6 * white[..., 0]), 100.0) * 255)
  spec(join("rails-winter_spec.png"), 1.0 - white[..., 0])
  with open(join("rails.mat"), "w") as f:
    f.write("{\n\tdiffusemap mapobjects/rails/rails\n\troughness 1\n\thardness 1\n\tspecularity 1.5\n\tsurface \"alpha_test\"\n\talpha_test 0.5\n}\n")


def paint(directory: str, seed: int = 1914):
  """Draws the railway's texture under `directory`: ballast, sleepers 0.64 m apart and the rails at the 1.435 m gauge, 1024 by 256 texels
  of a centimetre each, the left half the track, 512 wide, and the right half a level crossing's, all but its rails and boards clear
  so that the road shows. It tiles along. With its normal map and specular map, and all three for winter, and its material."""
  os.makedirs(directory, exist_ok=True)
  paint_rails(directory, seed)


def parse_args(argv=None):
  p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  add_pipe_arguments(p)
  p.add_argument("--lines", metavar="FILE", action="append", default=[],
                 help="a railway's corners, `_rails.ent`, or lines of a survey (.json); repeatable")
  p.add_argument("--roads", metavar="FILE", action="append", default=[],
                 help="a road net's corners, `_roads.ent`, where a road crosses a line it shows through; repeatable")
  p.add_argument("--models", metavar="DIR", help="where to write the models, a directory under the game data's models/")
  p.add_argument("--material", default=RAILS.material, help=f"the models' material, a name under models/ (default {RAILS.material})")
  p.add_argument("--width", type=float, default=RAILS.width, help=f"how wide a strip is, in metres (default {RAILS.width:g})")
  p.add_argument("--span", type=float, default=RAILS.span, help=f"the metres of a strip that a repeat of the texture covers (default {RAILS.span:g})")
  p.add_argument("--lift", type=float, default=RAILS.lift, help=f"how far over the ground a strip lies, in metres (default {RAILS.lift:g})")
  p.add_argument("--map", metavar="MAP", help="read the ground from this .map, not the piped one, which holds none then")
  p.add_argument("--entities", metavar="FILE", help="write the models' misc_models here, as a .ent, and do not write a map")
  p.add_argument("--paint", metavar="DIR", help="paint the railway's texture here, with its maps and winter's, and do nothing else")
  p.add_argument("--seed", type=int, default=1914)
  args = p.parse_args(argv)
  if not args.paint and not (args.lines and args.models):
    p.error("--lines and --models are needed, or --paint")
  return args


def main(argv=None) -> int:
  args = parse_args(argv)
  skin = Skin(args.material, args.width, args.span, args.lift, RAILS.raised, RAILS.regions)
  try:
    if args.paint:
      paint(args.paint, args.seed)
      print(f"skinfu: painted {args.paint}", file=sys.stderr)
      return 0
    lines, crossed = skin_lines(args.lines, args.roads, skin)
    if args.map:
      tops = stream_tops(args.map, [line[0] if isinstance(line, tuple) else line for line in lines])
      entities = None
    else:
      entities = read_piped_map(args.input, SkinError)
      tops = list(ground_tops(entities[0]))
    if not tops:
      raise SkinError("the map has no ground under the lines: brushes textured <map>/ground")
    pieces = lay(lines, Facets(tops), skin)
    made = write_models(args.models, skin, pieces)
    if args.entities:
      write_map(made, args.entities)
    elif entities is not None:
      entities += made
      write_map(entities, args.output)
  except (SkinError, terracefu.TerraceError, OSError) as e:
    print(f"skinfu: {e}", file=sys.stderr)
    return 1
  length = sum(math.dist(a, b) for line in lines for a, b in zip(*(lambda pts: (pts, pts[1:]))(line[0] if isinstance(line, tuple) else line)))
  triangles = sum(len(corners) - 2 for corners, _, _ in pieces)
  print(f"skinfu: laid {length / 1000:.1f} km of line, {crossed} crossings, as {len(pieces)} pieces and {triangles} triangles in "
        f"{len(made)} models", file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
