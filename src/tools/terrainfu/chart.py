"""Paint a map's terrain as a hand-drawn trench map of the First World War, one image over the whole extent.

The chart is cartography only, from the heightmap, the terrain map, and the generated map's buildings: paper,
the relief washed in sepia and lit from the north-west, wobbling contours every 10 units and heavier ones every 50,
woods as a green wash stippled with trees, rivers in blue, roads as two inked lines over a tan fill, buildings as
black blocks with a faint red tint over the villages, and a grid of 1000 unit squares.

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
from .ground import GroundError, load_gray, load_rgb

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

BUILDINGS_MODELS = "models/mapobjects/buildings/"
DEFAULT_FOOTPRINT = (10.0, 8.0)

VILLAGE_LINK = 150.0  # units between a village's buildings, at most
VILLAGE_SIZE = 30  # buildings in a village, at least

SEED = 1916


class ChartError(ValueError):
  pass


def noise(rng, h, w, scale, octaves=1):
  """Smooth noise in [0, 1], of features about `scale` pixels across."""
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
    return tuple((noise(self.rng, self.pixels, self.pixels, scale) - 0.5) * 4 * amplitude for _ in range(2))


def read_buildings(map_path, manifest_path):
  """The buildings in a generated map, as (name, x, y, z, yaw, (length, width)): the misc_models of the buildings
  manifest's directory, with the footprints the manifest gives them."""
  import sceneryfu

  out = []
  try:
    sizes = {b.name: (b.depth, b.width) for b in sceneryfu.load_manifest(manifest_path)}
    for entity in mapfile.read_map(map_path):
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
  rgb *= (0.96 + 0.07 * noise(rng, h, w, 40, 3))[..., None]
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


def woods(cv, rgb, terrain, grain):
  """The woods: a wash of green, darker at its edges as watercolour dries, inked round, and stippled with trees."""
  from PIL import Image, ImageDraw
  from scipy import ndimage
  rng, h, w = cv.rng, cv.pixels, cv.pixels

  wob = cv.wobble(1.1, 18 / cv.mpp * 4)
  mask = cv.sample(terrain[..., 1], 1, wob) > 0.5
  soft = ndimage.gaussian_filter(mask.astype(np.float32), 0.8)
  dist = ndimage.distance_transform_edt(mask)
  edge = np.exp(-dist / 2.5) * mask
  wash = soft * (0.55 + 0.25 * noise(rng, h, w, 10, 2)) + 0.3 * edge
  rgb = mix(rgb, WOOD_WASH, np.clip(wash, 0, 1))
  rgb = ink(rgb, WOOD_INK, lines_of(mask) * 0.7, grain)

  trees = Image.new("L", (w, h), 0)
  draw = ImageDraw.Draw(trees)
  spacing = max(4.0, 30 / cv.mpp)
  r = max(1.2, 6 / cv.mpp)
  for y in np.arange(spacing / 2, h, spacing):
    for x in np.arange(spacing / 2 + (spacing / 2 if int(y / spacing) % 2 else 0), w, spacing):
      jx, jy = x + rng.uniform(-0.3, 0.3) * spacing, y + rng.uniform(-0.3, 0.3) * spacing
      if 0 <= int(jy) < h and 0 <= int(jx) < w and dist[int(jy), int(jx)] > r + 1:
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


def blocks_of(cv, built):
  """A mask of buildings' footprints, a little larger than life so that a village reads, drawn at twice the chart's size."""
  from PIL import Image, ImageDraw
  w = h = cv.pixels
  blocks = Image.new("L", (w * 2, h * 2), 0)
  draw = ImageDraw.Draw(blocks)
  s = 2.2 / cv.mpp * 2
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
  along a road is not shaded."""
  from scipy import ndimage
  blocks = blocks_of(cv, built)
  clustered = [built[i] for cluster in villages([(b[1], b[2]) for b in built]) for i in cluster]
  inside = blocks_of(cv, clustered)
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


def chart(heights, terrain, built, size, z_range, pixels, seed, spacing=1000.0):
  """The chart of a terrain, as an array of `pixels` square of RGB bytes."""
  lo, hi = z_range
  heights = (lo + heights * (hi - lo)).astype(np.float32)
  terrain = terrain.astype(np.float32)

  rng = np.random.default_rng(seed)
  cv = Canvas(size, pixels, rng)
  grain = noise(rng, pixels, pixels, 1.2, 2)

  rgb = paper(cv, grain)
  rgb = relief(cv, rgb, heights)
  rgb = woods(cv, rgb, terrain, grain)
  rgb, water = rivers(cv, rgb, terrain, grain)
  rgb = contours(cv, rgb, heights, water, grain)
  rgb = roads(cv, rgb, terrain, grain)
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
    heights = load_gray(args.heightmap)
    terrain = load_rgb(args.terrain)
    built = read_buildings(args.map, args.buildings)
    rgb = chart(heights, terrain, built, args.size[0], args.z_range, args.pixels, args.seed, args.grid)
    Image.fromarray(rgb, "RGB").save(args.output, quality=args.quality, optimize=True)
  except (ChartError, GroundError, OSError) as e:
    print(f"terrainfu chart: {e}", file=sys.stderr)
    return 1
  half = args.size[0] / 2
  print(f"terrainfu chart: wrote {args.output}, {args.pixels} x {args.pixels}, {len(built)} buildings, "
        f"from {-half:g} {-half:g} to {half:g} {half:g}", file=sys.stderr)
  return 0
