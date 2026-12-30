"""Paint a map's terrain as a hand-drawn trench map of the First World War, one image over the whole extent.

The chart is cartography only, from the heightmap, the terrain map, and the generated map's buildings: paper,
the relief washed in sepia and lit from the north-west, wobbling contours every 10 units and heavier ones every 50,
woods as a green wash stippled with trees, rivers in blue, roads as two inked lines over a tan fill, buildings as
black blocks with a faint red tint over the villages, and a grid of 1000 unit squares. With the map's bridges, each
is its deck between two heavy parapets, splayed at their ends, and a viaduct has its piers besides.

With a front's mask, as `terrainfu front` draws, it draws the front as the trench maps of 1916 to 1918 did, where
`terrainfu ground` paints it: the front-line trenches along both edges of no man's land, heavy, in the teeth of their
fire bays and traverses, larger than life so that they read; the support trenches behind them and the communication
trenches running back, lighter; the wire, a row of crosses in front of each front line; and the shelled ground, a
wash of churned earth stippled with shell holes, thinning out into each team's rear. The woods are cleared from it as
the trees are, and those that stood there drawn shattered, an outline of dashes and a scatter of stumps. Trenches
and wire break at the rivers, and the rivers and roads are drawn over it all, so that both cross the front.

The British maps printed the German trenches in red and their own, where they showed them, in blue, until 1918, when
they turned the colours about to match the French maps. Either way the colour said whose map it was. The chart is one
image for both teams, over which the game draws each pilot's friends in blue and enemies in red, so both teams'
trenches are in the same black ink: in red and blue, one team's own lines would be drawn as the enemy's.

It draws no text and no icons: the game draws the names, marks and letters live over it. The image's left edge is
the terrain's west, its right edge the east, its top the north (+y) and its bottom the south, with the corner
pixels' edges on the terrain's corners, as `terrainfu ground`'s texture lies. So a world position (x, y) is at
((x - min x) / width, (max y - y) / height) of the image, where the terrain's extent is centered on the origin.

A village is a cluster of 30 or more buildings, each within 150 units of another. Only villages are tinted: a
farm along a road is a building, and not a place.

The ink and the paper are the same on every run, for a seed. It needs numpy, scipy, scikit-image and Pillow.
"""

import math
import sys

import numpy as np

import mapfile
from toolcommon import load_gray, load_rgb, smoothstep
from .front import FRONT, LEVEL, lines, standing, trenches

PAPER = np.array([236, 227, 202], np.float32) / 255
SEPIA = np.array([168, 128, 86], np.float32) / 255
CONTOUR = np.array([150, 92, 52], np.float32) / 255
INDEX = np.array([118, 70, 40], np.float32) / 255
WOOD_WASH = np.array([170, 196, 132], np.float32) / 255
WOOD_INK = np.array([62, 98, 52], np.float32) / 255
WATER_WASH = np.array([150, 186, 206], np.float32) / 255
WATER_INK = np.array([48, 92, 140], np.float32) / 255
ROAD_FILL = np.array([226, 160, 92], np.float32) / 255
INK = np.array([38, 32, 28], np.float32) / 255
GRID = np.array([70, 78, 96], np.float32) / 255
BUILT = np.array([196, 120, 98], np.float32) / 255
EARTH = np.array([150, 128, 102], np.float32) / 255
SHELL = np.array([92, 70, 52], np.float32) / 255
STUMP = np.array([70, 64, 40], np.float32) / 255

# the front's trenches lie where the ground digs them, but are drawn as a trench map's symbol, larger than life so
# that they read at its scale: the front line 8 units wide, its fire bays and traverses a tooth every 48 units, 7
# either way; and its wire a row of crosses, 32 units in front of it, one every 30
TRENCH = {"trench": 4.0, "zigzag": (7.0, 48.0)}
WIRE = (32.0, 30.0)

# a bridge as a map's symbol, in the chart's pixels at 4 units to a pixel, larger than life so that it reads: half its deck,
# its parapets' distance from its middle and their thickness, and how far their ends splay
BRIDGE = {"deck": 4.2, "parapet": 5.4, "line": 1.7, "splay": 3.6}
VIADUCT = 150.0  # units: a bridge as long as this or longer is drawn with its piers
PIERS = (36.0, 2.8)  # units between a viaduct's piers, and how far each stands out from the parapet, in pixels

BUILDINGS_MODELS = "models/mapobjects/buildings/"
DEFAULT_FOOTPRINT = (10.0, 8.0)

VILLAGE_LINK = 150.0  # units between a village's buildings, at most
VILLAGE_SIZE = 30  # buildings in a village, at least

SEED = 1916


class ChartError(ValueError):
  pass


def pixel_noise(rng, h, w, scale, octaves=1):
  """Smooth noise in [0, 1], of features about `scale` pixels across, where `ground.noise` is from -1 to 1 and sized in
  units."""
  from scipy import ndimage
  out = np.zeros((h, w), np.float32)
  amp, total = 1.0, 0.0
  for o in range(octaves):
    s = max(scale / (2 ** o), 0.7)
    n = ndimage.gaussian_filter(rng.standard_normal((h, w)).astype(np.float32), s)
    n /= n.std() + 1e-6
    out += amp * n
    total += amp
    amp *= 0.5
  out /= total
  return np.clip(out * 0.25 + 0.5, 0, 1)


def mix(a, b, t):
  t = t[..., None] if np.ndim(t) == 2 else t
  return a * (1 - t) + b * t


def ink(rgb, color, alpha, grain):
  """Lays ink of the color over the paper, unevenly, as a press prints it."""
  return mix(rgb, color, np.clip(alpha, 0, 1) * (0.82 + 0.18 * grain))


def lines_of(mask):
  """The edge pixels of a mask, as a soft line."""
  from scipy import ndimage
  edge = mask ^ ndimage.binary_erosion(mask)
  return ndimage.gaussian_filter(edge.astype(np.float32), 0.55) * 1.6


class Canvas:
  """The terrain's extent, `pixels` square, north up, `mpp` units to a pixel."""

  def __init__(self, size, pixels, rng):
    self.size, self.pixels, self.rng = size, pixels, rng
    self.mpp = size / pixels
    self.min = -size / 2.0
    self.max = size / 2.0
    c, r = np.meshgrid(np.arange(pixels, dtype=np.float32), np.arange(pixels, dtype=np.float32))
    self.wx = self.min + (c + 0.5) * self.mpp
    self.wy = self.max - (r + 0.5) * self.mpp

  def px(self, x, y):
    return (x - self.min) / self.mpp, (self.max - y) / self.mpp

  def sample(self, image, order, wobble=None):
    """Samples an image of the whole terrain, whose corner pixels' centers lie on its corners."""
    from scipy import ndimage
    h, w = image.shape[:2]
    col = (self.wx - self.min) / self.size * (w - 1)
    row = (self.max - self.wy) / self.size * (h - 1)
    if wobble is not None:
      col = col + wobble[0] * (w - 1) / self.size * self.mpp
      row = row + wobble[1] * (h - 1) / self.size * self.mpp
    return ndimage.map_coordinates(image, [row, col], order=order, mode="nearest").astype(np.float32)

  def wobble(self, amplitude, scale):
    """A displacement field, in pixels, that makes a line drawn through it waver as a pen's does."""
    return tuple((pixel_noise(self.rng, self.pixels, self.pixels, scale) - 0.5) * 4 * amplitude for _ in range(2))


def terrace_building(lines):
  """A terrace's brush as a building, ("terrace", x, y, z, yaw, (length, depth)): the rectangle of its base."""
  corners = mapfile.brush_vertices(mapfile.brush_planes(lines))
  low = min(c[2] for c in corners)
  base = [c for c in corners if c[2] < low + 1e-2]
  if len(base) != 4:
    return ("landmark",) + block_building(lines)[1:]  # one of blockfu's, round or many-sided
  x, y = (sum(c[k] for c in base) / len(base) for k in (0, 1))
  first = base[0]
  # of the three other corners, the farthest lies across it, and the longer of the rest down its length
  _, side, end = sorted(base[1:], key=lambda c: -math.dist(c[:2], first[:2]))
  length, depth = math.dist(side[:2], first[:2]), math.dist(end[:2], first[:2])
  yaw = math.degrees(math.atan2(side[1] - first[1], side[0] - first[0]))
  return "terrace", x, y, low, yaw, (length, depth)


def block_building(lines):
  """A block's brush as a building, ("block", x, y, z, yaw, (length, depth)): the rectangle about its outline that
  lies along its longest side."""
  corners = mapfile.brush_vertices(mapfile.brush_planes(lines))
  low = min(c[2] for c in corners)
  base = sorted({(round(c[0], 3), round(c[1], 3)) for c in corners if c[2] < low + 1e-2})
  cx, cy = (sum(p[k] for p in base) / len(base) for k in (0, 1))
  ring = sorted(base, key=lambda p: math.atan2(p[1] - cy, p[0] - cx))
  a, b = max(zip(ring, ring[1:] + ring[:1]), key=lambda e: math.dist(*e))
  yaw = math.atan2(b[1] - a[1], b[0] - a[0])
  u = [(p[0] - cx) * math.cos(yaw) + (p[1] - cy) * math.sin(yaw) for p in base]
  v = [(p[1] - cy) * math.cos(yaw) - (p[0] - cx) * math.sin(yaw) for p in base]
  mu, mv = (max(u) + min(u)) / 2, (max(v) + min(v)) / 2
  x, y = cx + mu * math.cos(yaw) - mv * math.sin(yaw), cy + mu * math.sin(yaw) + mv * math.cos(yaw)
  return "block", x, y, low, math.degrees(yaw), (max(u) - min(u), max(v) - min(v))


def read_buildings(map_path, manifest_path):
  """The buildings in a generated map, as (name, x, y, z, yaw, (length, width)): the misc_models of the buildings
  manifest's directory, with the footprints the manifest gives them, the terraces that terracefu stood and the blocks
  that blockfu did."""
  import blockfu
  import sceneryfu
  import terracefu

  out = []
  try:
    sizes = {b.name: (b.depth, b.width) for b in sceneryfu.load_manifest(manifest_path)}
    for entity in mapfile.read_map(map_path):
      out += [terrace_building(b) for b in entity.brushes if any(f" {terracefu.TEXTURE} " in line for line in b)
              and not any(f" {blockfu.TEXTURE} " in line for line in b)]
      out += [block_building(b) for b in entity.brushes if any(f" {blockfu.TEXTURE} " in line for line in b)]
      if entity.classname == "func_wall":  # blocks that blockfu did not draw, which londonfu built over
        out += [block_building(b) for b in entity.brushes if all(f" {mapfile.CAULK} " in line for line in b)]
      model = entity.keys.get("model", "")
      if entity.classname != "misc_model" or not model.startswith(BUILDINGS_MODELS):
        continue
      x, y, z = (float(v) for v in entity.keys["origin"].split())
      yaw = float(entity.keys.get("angles", "0 0 0").split()[1])
      name = model[len(BUILDINGS_MODELS):].split("/")[0]
      out.append((name, x, y, z, yaw, sizes.get(name, DEFAULT_FOOTPRINT)))
  except (OSError, ValueError, KeyError, IndexError) as e:
    raise ChartError(f"cannot read {map_path} or {manifest_path}: {e}") from e
  return out


def villages(points):
  """The villages among buildings' (x, y): the lists of indices of each cluster of VILLAGE_SIZE or more, in which each
  building is within VILLAGE_LINK of another (single linkage)."""
  from scipy.sparse import coo_matrix
  from scipy.sparse.csgraph import connected_components
  from scipy.spatial import cKDTree

  points = np.asarray(points, dtype=np.float64).reshape(-1, 2)
  if len(points) == 0:
    return []
  pairs = cKDTree(points).query_pairs(VILLAGE_LINK, output_type="ndarray")
  n = len(points)
  graph = coo_matrix((np.ones(len(pairs)), (pairs[:, 0], pairs[:, 1])), shape=(n, n))
  _, label = connected_components(graph, directed=False)
  # the buildings of each cluster, found by sorting them by label once, not by a pass over them for each cluster
  order = np.argsort(label, kind="stable")
  counts = np.bincount(label)
  ends = np.cumsum(counts)
  return [order[end - count:end] for count, end in zip(counts, ends) if count >= VILLAGE_SIZE]


def paper(cv, grain):
  """The paper: laid, a little uneven, with fibres along it, and yellowing in patches."""
  from scipy import ndimage
  rng, h, w = cv.rng, cv.pixels, cv.pixels
  rgb = np.ones((h, w, 3), np.float32) * PAPER
  rgb *= (0.96 + 0.07 * pixel_noise(rng, h, w, 40, 3))[..., None]
  fibres = ndimage.gaussian_filter(rng.standard_normal((h, w)).astype(np.float32), (0.5, 2.5))
  rgb *= (1 + 0.012 * np.clip(fibres / (fibres.std() + 1e-6), -2, 2))[..., None]
  yy, xx = np.ogrid[:h, :w]
  for _ in range(int(w * h / 600000) + 2):
    cx, cy, r = rng.uniform(0, w), rng.uniform(0, h), rng.uniform(6, 30)
    d = np.hypot(xx - cx, yy - cy) / r
    rgb = mix(rgb, rgb * np.array([0.93, 0.88, 0.8], np.float32), 0.35 * np.clip(1 - d, 0, 1) ** 2)
  return rgb


def relief(cv, rgb, heights):
  """The relief: a sepia shading, lit from the north-west, as the hills were washed in."""
  z = cv.sample(heights, 3)
  gy, gx = np.gradient(z, cv.mpp)
  nx, ny, nz = -gx, gy, np.ones_like(z)
  norm = np.sqrt(nx * nx + ny * ny + nz * nz)
  light = np.array([-1, 1, 1.4], np.float32)
  light /= np.linalg.norm(light)
  shade = (nx * light[0] + ny * light[1] + nz * light[2]) / norm
  shaded = np.clip((light[2] - shade) * 2.2, -0.4, 1)
  rgb = mix(rgb, SEPIA, np.clip(shaded, 0, 1) * 0.5)
  return mix(rgb, np.ones(3, np.float32), np.clip(-shaded, 0, 1) * 0.25)


def specks(cv, points, radii, rings, frng):
  """A layer of dots, or of rings `rings` wide, one about each pixel of `points`, flat indices into the chart, of
  the radii, in pixels: drawn at twice the chart's size, a little off each pixel's middle, as a pen dots them."""
  from PIL import Image, ImageDraw
  n = cv.pixels
  layer = Image.new("L", (n * 2, n * 2), 0)
  draw = ImageDraw.Draw(layer)
  row, col = np.divmod(points, n)
  x = (col + 0.5 + frng.uniform(-0.5, 0.5, len(points))) * 2
  y = (row + 0.5 + frng.uniform(-0.5, 0.5, len(points))) * 2
  for cx, cy, r in zip(x, y, radii * 2):
    if rings:
      draw.ellipse((cx - r, cy - r, cx + r, cy + r), outline=255, width=rings)
    else:
      draw.ellipse((cx - r, cy - r, cx + r, cy + r), fill=255)
  return np.array(layer.resize((n, n), Image.LANCZOS), np.float32) / 255


def no_mans_land(cv, rgb, mask, terrain, frng, grain):
  """No man's land and the shelled ground on either side: a wash of churned earth, deepest between the trenches
  and thinning out with the mask, and stippled with shell holes, a dot for each, the larger ringed, and a few
  mine craters, larger still. The shelling comes in barrages, so some ground is more torn than the rest. There
  are none in the rivers, nor on the roads, which cross it."""
  from scipy import ndimage
  n = cv.pixels
  # the barrages' extent, of a few hundred units, from coarse noise
  coarse = max(8, n // 8)
  barrage = ndimage.zoom(pixel_noise(frng, coarse, coarse, 260 / cv.mpp / (n / coarse)), n / coarse, order=1)[:n, :n]
  barrage = 0.55 + 0.9 * barrage
  wash = smoothstep(0.02, 0.5, mask) * (0.18 + 0.14 * mask) * (0.8 + 0.4 * barrage)
  rgb = mix(rgb, EARTH, np.clip(wash, 0, 1))

  crossed = np.maximum(cv.sample(terrain[..., 2], 1), cv.sample(terrain[..., 0], 1))
  crossed = ndimage.maximum_filter(crossed, size=3) > 0.3
  weight = (mask ** 1.5) * barrage * ~crossed
  where = np.flatnonzero(weight > 0.01)
  if not len(where):
    return rgb
  chance = weight.ravel()[where]
  total = float(chance.sum())
  chance /= total
  shelled = np.zeros((n, n), np.float32)
  for share, radii, rings, strength in ((0.05, (0.35, 0.65), 0, 0.85), (0.004, (1.1, 2.4), 1, 0.9),
                                         (0.00005, (3.5, 6.0), 2, 1.0)):
    count = int(round(share * total))
    if count:
      points = frng.choice(where, count, p=chance)
      layer = specks(cv, points, frng.uniform(*radii, count), rings, frng)
      shelled = np.maximum(shelled, layer * strength)
  # a crater at the band's very edge is cut by it, so that the chart beyond the front is untouched
  return ink(rgb, SHELL, shelled * (mask > 0), grain)


def shattered(cv, rgb, gone, left, frng, grain):
  """The woods the front has cleared, `gone`, where they stood: their edge in dashes, but where what is `left` of
  them is inked, and their stumps, a short, leaning stroke for each, scattered more thinly than the trees were."""
  from PIL import Image, ImageDraw
  from scipy import ndimage
  n = cv.pixels
  if not gone.any():
    return rgb
  edge = lines_of(gone) * ~ndimage.binary_dilation(left, iterations=2)
  dashes = pixel_noise(frng, n, n, 1.6) > 0.5
  rgb = ink(rgb, WOOD_INK, edge * dashes * 1.2, grain)

  stumps = Image.new("L", (n * 2, n * 2), 0)
  draw = ImageDraw.Draw(stumps)
  dist = ndimage.distance_transform_edt(gone)
  spacing = max(6.0, 40 / cv.mpp)
  reach = max(1.5, 8 / cv.mpp)
  rows, cols = np.nonzero(gone[int(spacing / 2)::int(spacing), int(spacing / 2)::int(spacing)])
  for r, c in zip(rows, cols):
    y = (r + 0.5) * int(spacing) + frng.uniform(-0.35, 0.35) * spacing
    x = (c + 0.5) * int(spacing) + frng.uniform(-0.35, 0.35) * spacing
    lean = frng.uniform(-0.5, 0.5)
    if 0 <= int(y) < n and 0 <= int(x) < n and dist[int(y), int(x)] > 1.5:
      draw.line(((x - lean * reach) * 2, (y + reach) * 2, (x + lean * reach) * 2, (y - reach) * 2), fill=255, width=2)
  stumps = np.array(stumps.resize((n, n), Image.LANCZOS), np.float32) / 255
  return ink(rgb, STUMP, stumps * 1.1, grain)


def trenchworks(cv, rgb, mask, terrain, frng, grain):
  """The trenches, where `terrainfu ground` digs them, along both edges of no man's land: the front line in
  heavy ink, in the zig-zag of its fire bays and traverses; the support line behind it, lighter; and the
  communication trenches running back from them. In front of the front line, the wire, a row of crosses. Both
  teams' are in the same ink, as the chart is the same for both. They break at the rivers."""
  from PIL import Image, ImageDraw
  from skimage.measure import find_contours
  from .ground import at_texels
  n = cv.pixels
  rivers = at_texels(terrain, n)[..., 2]
  d, u, reach = lines(mask, (cv.size, cv.size), LEVEL, rivers)
  front_line, support, comm = trenches(d, u, {**FRONT, **TRENCH}, cv.mpp)
  rgb = ink(rgb, INK, np.maximum(support * 0.6, comm * 0.55) * reach, grain)
  rgb = ink(rgb, INK, front_line * reach * 1.1, grain)

  wire = Image.new("L", (n * 2, n * 2), 0)
  draw = ImageDraw.Draw(wire)
  at, every = WIRE
  arm = max(1.2, 6.4 / cv.mpp) * 2
  step = max(5.0, every / cv.mpp)
  for line in find_contours(d, -at):
    run = np.concatenate(([0.0], np.cumsum(np.hypot(*np.diff(line, axis=0).T))))
    if run[-1] < step:
      continue
    along = np.arange(frng.uniform(0, step), run[-1], step)
    ys, xs = np.interp(along, run, line[:, 0]), np.interp(along, run, line[:, 1])
    for y, x in zip(ys, xs):
      if reach[min(int(round(y)), n - 1), min(int(round(x)), n - 1)] < 0.6:
        continue
      x, y = (x + 0.5) * 2 + frng.uniform(-0.6, 0.6), (y + 0.5) * 2 + frng.uniform(-0.6, 0.6)
      draw.line((x - arm, y - arm, x + arm, y + arm), fill=255, width=2)
      draw.line((x - arm, y + arm, x + arm, y - arm), fill=255, width=2)
  wire = np.array(wire.resize((n, n), Image.LANCZOS), np.float32) / 255
  return ink(rgb, INK, wire * 0.85, grain)


def woods(cv, rgb, terrain, grain, front=None, frng=None):
  """The woods: a wash of green, darker at its edges as watercolour dries, inked round, and stippled with trees.

  `front`, if given, is a front's mask at the chart's pixels, which clears the woods as it clears the trees, which
  are planted by the terrain map cleared so (`terrainfu front --clear-woods`). The woods it has taken are drawn
  shattered, from `frng`, and what is left of a wood is cut off clean: the watercolour darkens at its own edges, as
  it did, and not along the cut, so that the wood is drawn as it was but for where the front has taken it."""
  from PIL import Image, ImageDraw
  from scipy import ndimage
  rng, h, w = cv.rng, cv.pixels, cv.pixels

  wob = cv.wobble(1.1, 18 / cv.mpp * 4)
  green = cv.sample(terrain[..., 1], 1, wob)
  mask = was = green > 0.5
  cut = None
  if front is not None:
    mask = green * standing(front) > 0.5
    cut = ndimage.distance_transform_edt(mask)
    rgb = shattered(cv, rgb, was & ~mask, mask, frng, grain)
  soft = ndimage.gaussian_filter(mask.astype(np.float32), 0.8)
  dist = ndimage.distance_transform_edt(was)
  edge = np.exp(-dist / 2.5) * mask
  wash = soft * (0.55 + 0.25 * pixel_noise(rng, h, w, 10, 2)) + 0.3 * edge
  rgb = mix(rgb, WOOD_WASH, np.clip(wash, 0, 1))
  rgb = ink(rgb, WOOD_INK, lines_of(mask) * 0.7, grain)

  trees = Image.new("L", (w, h), 0)
  draw = ImageDraw.Draw(trees)
  spacing = max(4.0, 30 / cv.mpp)
  r = max(1.2, 6 / cv.mpp)
  for y in np.arange(spacing / 2, h, spacing):
    for x in np.arange(spacing / 2 + (spacing / 2 if int(y / spacing) % 2 else 0), w, spacing):
      jx, jy = x + rng.uniform(-0.3, 0.3) * spacing, y + rng.uniform(-0.3, 0.3) * spacing
      if 0 <= int(jy) < h and 0 <= int(jx) < w and dist[int(jy), int(jx)] > r + 1 and \
          (cut is None or cut[int(jy), int(jx)] > r + 1):
        draw.ellipse((jx - r, jy - r, jx + r, jy + r), outline=255, width=1)
  trees = ndimage.gaussian_filter(np.array(trees, np.float32) / 255, 0.4)
  return ink(rgb, WOOD_INK, trees * 0.75, grain)


def rivers(cv, rgb, terrain, grain):
  """The rivers: a wash of blue, inked along both banks. Returns the picture and the rivers' mask."""
  from scipy import ndimage
  wob = cv.wobble(0.8, 18 / cv.mpp * 4)
  mask = cv.sample(terrain[..., 2], 1, wob) > 0.45
  rgb = mix(rgb, WATER_WASH, ndimage.gaussian_filter(mask.astype(np.float32), 0.7) * 0.9)
  return ink(rgb, WATER_INK, lines_of(mask) * 0.9, grain), mask


def contours(cv, rgb, heights, water, grain):
  """The contours, every ten units, and every fifty heavier, as a draughtsman wobbles along them."""
  from scipy import ndimage
  wob = cv.wobble(0.9, 30 / cv.mpp * 4)
  z = cv.sample(heights, 3, wob)
  for interval, color, blur, strength in ((10, CONTOUR, 0.5, 0.42), (50, INDEX, 0.75, 0.8)):
    q = np.floor(z / interval)
    edges = np.zeros(q.shape, bool)
    edges[:, 1:] |= q[:, 1:] != q[:, :-1]
    edges[1:, :] |= q[1:, :] != q[:-1, :]
    line = ndimage.gaussian_filter(edges.astype(np.float32), blur) * (1.4 + blur)
    rgb = ink(rgb, color, line * strength * ~water, grain)
  return rgb


def roads(cv, rgb, terrain, grain):
  """The roads: inked as two lines, with the road between them washed ochre."""
  from scipy import ndimage
  from skimage.morphology import skeletonize
  spine = skeletonize(cv.sample(terrain[..., 0], 1) > 0.45)
  spread = ndimage.distance_transform_edt(~spine)
  width = 4 / max(cv.mpp, 1)
  outer = ndimage.gaussian_filter((spread <= 4.6 * width).astype(np.float32), 0.5)
  inner = ndimage.gaussian_filter((spread <= 3.0 * width).astype(np.float32), 0.5)
  rgb = ink(rgb, INK, np.clip(outer - inner, 0, 1) * 1.1, grain)
  return mix(rgb, ROAD_FILL, inner * 0.8)


def bridges(cv, rgb, decks, grain):
  """The bridges, as terrainfu.bridges reads them: a deck laid over the water and whatever else it crosses, washed as a road or
  left as paper for the rails, between two heavy parapets with splayed ends. A viaduct's road is not in the terrain map, so
  its deck is all that carries the road across the valley on the chart."""
  from PIL import Image, ImageDraw
  scale = 4
  px = 4 / max(cv.mpp, 1) * cv.mpp  # units to a pixel of the symbol
  layers = {kind: Image.new("L", (cv.pixels * scale, cv.pixels * scale), 0) for kind in ("road", "rail", "ink")}
  draws = {kind: ImageDraw.Draw(layer) for kind, layer in layers.items()}
  for b in decks:
    def at(u, v, b=b):
      x, y = cv.px(*b.world(u, v))
      return x * scale, y * scale

    def line(*points, at=at):
      draws["ink"].line([at(u, v) for u, v in points], fill=255, width=max(1, round(BRIDGE["line"] * px / cv.mpp * scale)), joint="curve")

    deck, parapet, splay = (BRIDGE[k] * px for k in ("deck", "parapet", "splay"))
    end = b.half + 1.5 * px  # over the round end of a road that stops at its bridge
    draws["rail" if b.kind == "rail" else "road"].polygon([at(-end, -deck), at(end, -deck), at(end, deck), at(-end, deck)], fill=255)
    for side in (-1, 1):
      line((-b.half - splay, side * (parapet + splay)), (-b.half, side * parapet), (b.half, side * parapet), (b.half + splay, side * (parapet + splay)))
      if b.length >= VIADUCT:
        piers = max(int(b.length / PIERS[0]), 2)
        for i in range(1, piers):
          u = -b.half + b.length * i / piers
          line((u, side * parapet), (u, side * (parapet + PIERS[1] * px)))
  soft = {kind: np.asarray(layer.resize((cv.pixels, cv.pixels), Image.LANCZOS), np.float32) / 255 for kind, layer in layers.items()}
  rgb = mix(rgb, PAPER, np.maximum(soft["road"], soft["rail"]))
  rgb = mix(rgb, ROAD_FILL, soft["road"] * 0.8)
  return ink(rgb, INK, soft["ink"] * 1.1, grain)


def blocks_of(cv, built, larger=2.2):
  """A mask of buildings' footprints, `larger` than life, drawn at twice the chart's size: a house a little larger
  than it is, so that a village reads."""
  from PIL import Image, ImageDraw
  w = h = cv.pixels
  blocks = Image.new("L", (w * 2, h * 2), 0)
  draw = ImageDraw.Draw(blocks)
  s = larger / cv.mpp * 2
  for _, x, y, _, yaw, (length, width) in built:
    px, py = cv.px(x, y)
    a = math.radians(yaw)
    corners = []
    for cx, cy in ((-length / 2, -width / 2), (length / 2, -width / 2), (length / 2, width / 2), (-length / 2, width / 2)):
      rx = cx * math.cos(a) - cy * math.sin(a)
      ry = cx * math.sin(a) + cy * math.cos(a)
      corners.append((px * 2 + rx * s, py * 2 - ry * s))
    draw.polygon(corners, fill=255)
  return np.array(blocks.resize((w, h), Image.LANCZOS), np.float32) / 255


def buildings(cv, rgb, built, grain):
  """The buildings, in black, and a faint red over the villages, which are the dense clusters among them. A farm
  along a road is not shaded. A town's blocks, which stand too thick for either, are drawn true to size in a thinner
  ink, so that its streets and its river show."""
  from scipy import ndimage
  town = [b for b in built if b[0] == "block"]
  if town:
    rgb = ink(rgb, INK, blocks_of(cv, town, 1.0) * 0.45, grain)
    built = [b for b in built if b[0] != "block"]
  # what else a town of blocks holds are its landmarks, which are true to size too
  larger = 1.0 if town else 2.2
  blocks = blocks_of(cv, built, larger)
  clustered = [built[i] for cluster in villages([(b[1], b[2]) for b in built]) for i in cluster]
  inside = blocks_of(cv, clustered, larger)
  tint = ndimage.gaussian_filter(ndimage.maximum_filter(inside, size=int(12 * 4 / cv.mpp)), 3 * 4 / cv.mpp)
  rgb = mix(rgb, BUILT, np.clip(tint * 1.6, 0, 1) * 0.3)
  return ink(rgb, INK, blocks * 1.05, grain)


def grid(cv, rgb, spacing, grain):
  """The grid, of squares `spacing` across from the origin, faint."""
  from scipy import ndimage
  lines = np.zeros((cv.pixels, cv.pixels), np.float32)
  for g in np.arange(math.ceil(cv.min / spacing) * spacing, cv.max, spacing):
    c = int(round((g - cv.min) / cv.mpp))
    r = int(round((cv.max - g) / cv.mpp))
    if 0 <= c < cv.pixels:
      lines[:, c] = 1
    if 0 <= r < cv.pixels:
      lines[r, :] = 1
  return ink(rgb, GRID, ndimage.gaussian_filter(lines, 0.45) * 0.55, grain)


def chart(heights, terrain, built, size, z_range, pixels, seed, spacing=1000.0, front=None, rails=None, decks=None):
  """The chart of a terrain, as an array of `pixels` square of RGB bytes.

  `rails`, if given, is the railway's lines, or its mask over the terrain's extent, `<map>-rails.png`: a heavy line with cross-ties,
  over the roads. `decks`, if given, are the map's bridges, drawn over the roads and under the rails.
  `front`, if given, is a mask of no man's land over the terrain's extent, as `terrainfu front` draws, and the
  chart draws the front by it. Its ink comes from a random stream of its own, so that the chart beyond the front
  is the chart without it, pixel for pixel: it changes only where the mask is above 0, and the few pixels that a
  tree it fells there reached beyond."""
  from .ground import at_texels
  lo, hi = z_range
  heights = (lo + heights * (hi - lo)).astype(np.float32)
  terrain = terrain.astype(np.float32)

  rng = np.random.default_rng(seed)
  cv = Canvas(size, pixels, rng)
  grain = pixel_noise(rng, pixels, pixels, 1.2, 2)

  rgb = paper(cv, grain)
  rgb = relief(cv, rgb, heights)
  mask = frng = None
  if front is not None:
    frng = np.random.default_rng(seed + 7)
    mask = np.clip(at_texels(np.asarray(front, dtype=np.float32), pixels), 0.0, 1.0)
    rgb = no_mans_land(cv, rgb, mask, terrain, frng, grain)
  rgb = woods(cv, rgb, terrain, grain, mask, frng)
  rgb, water = rivers(cv, rgb, terrain, grain)
  rgb = contours(cv, rgb, heights, water, grain)
  if mask is not None:
    rgb = trenchworks(cv, rgb, mask, terrain, frng, grain)
  rgb = roads(cv, rgb, terrain, grain)
  if decks:
    rgb = bridges(cv, rgb, decks, grain)
  if rails is not None:
    from .rails import chart_lines
    rgb = chart_lines(rails, cv, grain, rgb, INK)
  rgb = buildings(cv, rgb, built, grain)
  rgb = grid(cv, rgb, spacing, grain)
  return (np.clip(rgb, 0, 1) * 255).astype(np.uint8)


def add_arguments(p):
  p.add_argument("heightmap", help="a grayscale heightmap, 16 or 8 bit")
  p.add_argument("output", help="the chart to write, a JPEG or a PNG by its extension")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent, square")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--terrain", required=True, help="a terrain map over the same extent: roads (R), woods (G), rivers (B)")
  p.add_argument("--map", required=True, help="the generated .map, whose misc_models of buildings are drawn")
  p.add_argument("--buildings", required=True, help="the buildings' manifest, buildings.json, which gives their footprints")
  p.add_argument("--front", metavar="MASK", help="a front's mask over the same extent, as `terrainfu front` draws: its "
                                                 "trenches, wire and shelled ground are drawn, and its woods cleared")
  p.add_argument("--rails", metavar="FILE", help="the railway: the corners of its `_rails.ent`, or its mask over the same extent, white, "
                                                 "`<map>-rails.png`: it is drawn as a heavy line with cross-ties")
  p.add_argument("--bridges", metavar="FILE", help="the map's bridges, a JSON file as `terrainfu bridges` writes it: each is drawn as a bridge, "
                                                   "a viaduct with its piers")
  p.add_argument("--pixels", type=int, default=4096, help="the chart's width and height (default 4096)")
  p.add_argument("--seed", type=int, default=SEED, help=f"the random seed (default {SEED})")
  p.add_argument("--grid", type=float, default=1000.0, help="the grid's squares' sides, in units (default 1000)")
  p.add_argument("--quality", type=int, default=90, help="a JPEG's quality (default 90)")


def run(args) -> int:
  from PIL import Image
  try:
    if args.pixels < 64:
      raise ChartError("the chart needs at least 64 pixels across")
    if args.size[0] != args.size[1] or args.size[0] <= 0:
      raise ChartError("the terrain's extent must be square, to lie on a square chart")
    if args.grid <= 0:
      raise ChartError("the grid must be larger than 0")
    heights = load_gray(args.heightmap, ChartError)
    terrain = load_rgb(args.terrain, ChartError, dtype=np.float32)
    front = load_gray(args.front, ChartError) if args.front else None
    from .rails import read as read_rails
    rails = read_rails(args.rails, args.size[0], ChartError) if args.rails else None
    from .bridges import BridgeError, read as read_bridges
    try:
      decks = read_bridges(args.bridges) if args.bridges else None
    except BridgeError as e:
      raise ChartError(str(e)) from e
    built = read_buildings(args.map, args.buildings)
    rgb = chart(heights, terrain, built, args.size[0], args.z_range, args.pixels, args.seed, args.grid, front, rails, decks)
    Image.fromarray(rgb, "RGB").save(args.output, quality=args.quality, optimize=True)
  except (ChartError, OSError) as e:
    print(f"terrainfu chart: {e}", file=sys.stderr)
    return 1
  half = args.size[0] / 2
  print(f"terrainfu chart: wrote {args.output}, {args.pixels} x {args.pixels}, {len(built)} buildings, "
        f"from {-half:g} {-half:g} to {half:g} {half:g}", file=sys.stderr)
  return 0
