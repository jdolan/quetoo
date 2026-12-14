#!/usr/bin/env python3
"""Make a terrain map for a heightmap: an RGB overlay of roads (R), woods (G) and rivers (B).

The terrain map covers the same extent as the heightmap, with its top row to the north and the centers
of its corner pixels on the terrain's corners, so that groundfu colours the ground by it and sceneryfu
plants trees by its green.

- Rivers run where water gathers. The heightmap is filled so that every point drains to its edge, and
  the cells that drain enough of the land are the rivers, wider as they gather more.
- Roads join a few villages on gentle ground, by the paths of least effort: they climb as little as
  they can, cross rivers rarely and skirt woods.
- Woods are patches of irregular outline, kept off the roads and rivers. Elsewhere green holds a low
  density, for trees standing alone in the fields.

Each channel's value is a density from 0 to 1. Reading and writing the images needs Pillow, and the
rest numpy, scipy and scikit-image, as quetoo's other image tools do.
"""

import argparse
import heapq
import math
import sys

import numpy as np

PRESETS = {
  # the rolling, wooded farmland of the Western Front, as in cappy
  "farmland": {
    "seed": 1916,
    "rivers_area": 20e6,  # the land a river drains, in square units, before it shows
    "river_width": (8, 30),  # its width, in units, where it shows and at its widest
    "villages": 6,
    "village_spacing": 3000,
    "village_slope": 6,  # degrees
    "village_radius": 40,
    "road_width": 9,
    "roads_off_map": 3,
    "woods": 30,
    "wood_radius": (100, 400),
    "wood_ruggedness": 0.5,
    "lone_trees": 3 / 255,  # the green between the woods
  },
}

WORK = 512  # the cells across which rivers and roads are found


class OverlayError(ValueError):
  pass


def load_heights(path: str):
  """Reads a grayscale heightmap as an array of heights from 0 to 1, its first row to the north."""
  try:
    from PIL import Image
  except ImportError:
    raise OverlayError("reading the heightmap needs Pillow, which is not installed: pip install pillow") from None
  try:
    image = Image.open(path)
    image.load()
  except OSError as e:
    raise OverlayError(f"cannot read heightmap {path}: {e}") from e
  if image.mode in ("I;16", "I;16L", "I;16B", "I;16N", "I"):
    return np.asarray(image, dtype=np.float64) / 65535.0
  return np.asarray(image.convert("L"), dtype=np.float64) / 255.0


def resample(heights, pixels: int):
  """The heights at `pixels` across, keeping the corner pixels' centers on the corners."""
  from scipy.ndimage import zoom
  h, w = heights.shape
  return zoom(heights, (pixels / h, pixels / w), order=1, grid_mode=False, mode="nearest")


def slopes(z, cell):
  """The slope of the ground at each cell, in degrees."""
  gy, gx = np.gradient(z, cell[1], cell[0])
  return np.degrees(np.arctan(np.hypot(gx, gy)))


def drainage(z):
  """Fills the ground's hollows so that it drains to its edges, and returns, for each cell, the cell it
  drains into (-1 at the edges) and how many cells drain through it."""
  n, m = z.shape
  flat = z.ravel()
  receiver = np.full(n * m, -1, dtype=np.int64)
  visited = np.zeros(n * m, dtype=bool)
  heap = []
  for idx in range(n * m):
    i, j = divmod(idx, m)
    if i in (0, n - 1) or j in (0, m - 1):
      heapq.heappush(heap, (flat[idx], idx))
      visited[idx] = True
  order = []
  neighbours = [(-1, -1), (-1, 0), (-1, 1), (0, -1), (0, 1), (1, -1), (1, 0), (1, 1)]
  while heap:
    h, idx = heapq.heappop(heap)
    order.append(idx)
    i, j = divmod(idx, m)
    for di, dj in neighbours:
      a, b = i + di, j + dj
      if 0 <= a < n and 0 <= b < m:
        k = a * m + b
        if not visited[k]:
          visited[k] = True
          receiver[k] = idx
          # a filled hollow keeps a little slope toward its outlet, so that its water finds the way
          heapq.heappush(heap, (max(flat[k], h + 1e-9), k))
  area = np.ones(n * m)
  for idx in reversed(order):
    if receiver[idx] >= 0:
      area[receiver[idx]] += area[idx]
  return receiver, area


def chaikin(points, rounds: int = 2):
  """Smooths a polyline of grid cells, keeping its ends: a running mean takes out the cells' steps, and
  Chaikin's corner cutting rounds what is left."""
  if len(points) > 4:
    xs, ys = np.array(points, dtype=float).T
    kernel = np.ones(5) / 5
    xs = np.concatenate([xs[:2], np.convolve(xs, kernel, "valid"), xs[-2:]])
    ys = np.concatenate([ys[:2], np.convolve(ys, kernel, "valid"), ys[-2:]])
    points = list(zip(xs, ys))
  for _ in range(rounds):
    if len(points) < 3:
      return points
    out = [points[0]]
    for (x0, y0), (x1, y1) in zip(points, points[1:]):
      out += [(0.75 * x0 + 0.25 * x1, 0.75 * y0 + 0.25 * y1), (0.25 * x0 + 0.75 * x1, 0.25 * y0 + 0.75 * y1)]
    out.append(points[-1])
    points = out
  return points


def rivers(receiver, area, cell_area, threshold, m):
  """The rivers as polylines of work cells, from their sources to the edge or to a bigger river, each with
  the area it drains at its mouth."""
  big = area * cell_area >= threshold
  # a source is a river cell that no other river cell drains into
  fed = np.zeros(len(area), dtype=bool)
  for idx in np.nonzero(big)[0]:
    r = receiver[idx]
    if r >= 0 and big[r]:
      fed[r] = True
  out, drawn = [], np.zeros(len(area), dtype=bool)
  sources = [idx for idx in np.nonzero(big & ~fed)[0]]
  sources.sort(key=lambda idx: -area[idx])
  for idx in sources:
    path = []
    while idx >= 0:
      path.append(idx)
      if drawn[idx]:
        break
      drawn[idx] = True
      idx = receiver[idx]
    if len(path) > 1:
      out.append(([(p % m, p // m) for p in path], [area[p] for p in path]))
  return out


def disk_spaced(rng, candidates, count, spacing):
  """Up to `count` of the candidates, picked at random, no two nearer than `spacing`."""
  picked = []
  for k in rng.permutation(len(candidates)):
    p = candidates[k]
    if all(math.dist(p, q) >= spacing for q in picked):
      picked.append(p)
      if len(picked) == count:
        break
  return picked


def roads(cost, villages, rng, off_map):
  """Polylines of work cells joining the villages, as a spanning tree of least-cost paths, with a few
  roads on to the edges of the map."""
  from skimage.graph import MCP_Geometric
  n, m = cost.shape
  paths, links = {}, []
  for a, va in enumerate(villages):
    mcp = MCP_Geometric(cost)
    costs, _ = mcp.find_costs([va[::-1]])
    for b in range(a + 1, len(villages)):
      vb = villages[b]
      links.append((costs[vb[1], vb[0]], a, b))
      paths[(a, b)] = [(c, r) for r, c in mcp.traceback(vb[::-1])]

  # Kruskal's spanning tree, joining the cheapest links that join two unjoined groups
  group = list(range(len(villages)))

  def root(k):
    while group[k] != k:
      k = group[k]
    return k

  out = []
  for _, a, b in sorted(links):
    if root(a) != root(b):
      group[root(a)] = root(b)
      out.append(paths[(a, b)])

  # a road off the map heads for the nearest edge, rather than wandering along one
  for v in rng.choice(len(villages), size=min(off_map, len(villages)), replace=False):
    x, y = villages[v]
    end = min(((y, 0), (y, m - 1), (0, x), (n - 1, x)), key=lambda e: abs(e[0] - y) + abs(e[1] - x))
    mcp = MCP_Geometric(cost)
    mcp.find_costs([(y, x)])
    out.append([(c, r) for r, c in mcp.traceback(end)])
  return out


def smooth_noise(rng, shape, sigma):
  """Gaussian-filtered noise from about -1 to 1, with features about `sigma` cells across."""
  from scipy.ndimage import gaussian_filter
  field = gaussian_filter(rng.standard_normal(shape), sigma, mode="wrap")
  return field / (3 * field.std())


def overlay(heights, size, z_range, pixels, preset, seed, woods_at=()):
  """The terrain map, an array of `pixels` square by 3 channels of densities from 0 to 1."""
  from PIL import Image, ImageDraw
  rng = np.random.default_rng(seed)
  sx, sy = size
  lo, hi = z_range

  z = lo + (hi - lo) * resample(heights, WORK)
  cell = (sx / (WORK - 1), sy / (WORK - 1))
  slope = slopes(z, cell)
  to_pixels = (pixels - 1) / (WORK - 1)
  unit = (pixels - 1) / sx  # pixels per unit

  def pixel(x, y):
    return (x + sx / 2) / sx * (pixels - 1), (sy / 2 - y) / sy * (pixels - 1)

  # lines are drawn at twice the size and reduced, which smooths their edges
  def canvas():
    return Image.new("F", (2 * pixels, 2 * pixels), 0.0)

  def reduce(image):
    return np.asarray(image.reduce(2))

  # rivers, wider as they drain more. The ground is roughened by a few units first, so that water
  # finds its way across a filled hollow in a meander rather than a straight line
  receiver, area = drainage(z + 2.0 * smooth_noise(rng, z.shape, 3))
  blue = canvas()
  draw = ImageDraw.Draw(blue)
  w0, w1 = preset["river_width"]
  largest = area.max() * cell[0] * cell[1]
  river_cells = np.zeros(WORK * WORK, dtype=bool)
  for path, drained in rivers(receiver, area, cell[0] * cell[1], preset["rivers_area"], WORK):
    points = chaikin([(2 * x * to_pixels, 2 * y * to_pixels) for x, y in path])
    share = math.sqrt((drained[-1] * cell[0] * cell[1] - preset["rivers_area"]) /
                      max(largest - preset["rivers_area"], 1.0))
    draw.line(points, fill=1.0, width=max(1, round(2 * (w0 + (w1 - w0) * share) * unit)), joint="curve")
    for x, y in path:
      river_cells[y * WORK + x] = True
  river_cells = river_cells.reshape(WORK, WORK)

  # villages on gentle ground, away from the rivers and the edges, joined by roads
  from scipy.ndimage import distance_transform_edt
  near_river = distance_transform_edt(~river_cells) * cell[0]
  margin = int(1000 / cell[0])
  gentle = (slope < preset["village_slope"]) & (near_river > 150)
  gentle[:margin, :] = gentle[-margin:, :] = gentle[:, :margin] = gentle[:, -margin:] = False
  candidates = [(int(c), int(r)) for r, c in zip(*np.nonzero(gentle))]
  villages = disk_spaced(rng, candidates, preset["villages"], preset["village_spacing"] / cell[0])

  red = canvas()
  draw = ImageDraw.Draw(red)
  if len(villages) >= 2:
    cost = 1.0 + 4.0 * (slope / 10.0) ** 2 + 40.0 * river_cells
    for path in roads(cost, villages, rng, preset["roads_off_map"]):
      points = chaikin([(2 * x * to_pixels, 2 * y * to_pixels) for x, y in path], 3)
      draw.line(points, fill=1.0, width=max(1, round(2 * preset["road_width"] * unit)), joint="curve")
  radius = 2 * preset["village_radius"] * unit
  for x, y in villages:
    px, py = 2 * x * to_pixels, 2 * y * to_pixels
    draw.ellipse((px - radius, py - radius, px + radius, py + radius), fill=1.0)

  # woods of ragged outline, kept off the roads and rivers
  ragged = smooth_noise(rng, (pixels, pixels), 90 * unit)
  green = np.zeros((pixels, pixels))
  r0, r1 = preset["wood_radius"]
  red, blue = reduce(red), reduce(blue)
  roads_rivers = np.maximum(red, blue)
  spots = [(x, y, r) for x, y, r in woods_at]
  while len(spots) < preset["woods"] + len(woods_at):
    x, y = rng.uniform(-sx / 2 + r1, sx / 2 - r1), rng.uniform(-sy / 2 + r1, sy / 2 - r1)
    px, py = pixel(x, y)
    if roads_rivers[int(py), int(px)] < 0.5:
      spots.append((x, y, rng.uniform(r0, r1)))
  edge = 15 * unit
  for x, y, r in spots:
    px, py = pixel(x, y)
    reach = r * unit * (1 + 2 * preset["wood_ruggedness"]) + edge
    i0, i1 = max(0, int(py - reach)), min(pixels, int(py + reach) + 1)
    j0, j1 = max(0, int(px - reach)), min(pixels, int(px + reach) + 1)
    jj, ii = np.meshgrid(np.arange(j0, j1), np.arange(i0, i1))
    d = np.hypot(jj - px, ii - py) - r * unit * (1 + preset["wood_ruggedness"] * ragged[i0:i1, j0:j1])
    green[i0:i1, j0:j1] = np.maximum(green[i0:i1, j0:j1], np.clip(0.5 - d / edge, 0.0, 1.0))
  green = np.maximum(green, preset["lone_trees"]) * (1.0 - np.clip(roads_rivers * 2.0, 0.0, 1.0))

  return np.dstack([red, green, blue]).clip(0.0, 1.0), villages, spots


def parse_args(argv=None):
  p = argparse.ArgumentParser(
    description="Make a terrain map for a heightmap: an RGB overlay of roads (R), woods (G) and rivers (B).",
    epilog="The map covers the heightmap's extent, top row to +Y. Each channel is a density from 0 to 1.")
  p.add_argument("heightmap", help="a grayscale heightmap, 16 or 8 bit")
  p.add_argument("output", help="the PNG to write")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--pixels", type=int, default=2048, help="the terrain map's width and height (default 2048)")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland", help="the terrain map's kind (default farmland)")
  p.add_argument("--seed", type=int, help="the random seed (default: the preset's)")
  p.add_argument("--wood", type=float, nargs=3, action="append", default=[], metavar=("X", "Y", "R"),
                 help="a wood centered here, of this radius, besides the random ones; repeatable")
  return p.parse_args(argv)


def main(argv=None) -> int:
  args = parse_args(argv)
  preset = PRESETS[args.preset]
  seed = preset["seed"] if args.seed is None else args.seed
  try:
    if args.pixels < 64:
      raise OverlayError("the terrain map needs at least 64 pixels across")
    heights = load_heights(args.heightmap)
    rgb, villages, woods = overlay(heights, args.size, args.z_range, args.pixels, preset, seed, args.wood)
    from PIL import Image
    Image.fromarray(np.round(rgb * 255).astype(np.uint8), "RGB").save(args.output, optimize=True)
  except (OverlayError, OSError) as e:
    print(f"overlayfu: {e}", file=sys.stderr)
    return 1
  print(f"overlayfu: wrote {args.output}, {args.pixels} x {args.pixels}, {len(villages)} villages, {len(woods)} woods",
        file=sys.stderr)
  return 0


if __name__ == "__main__":
  sys.exit(main())
