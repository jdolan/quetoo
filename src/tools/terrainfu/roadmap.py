"""The roads of a terrain map, as `sceneryfu` stands buildings along them and `terrainfu detail` finds the villages:
the edges of its roads, and the villages, where a road widens into a square or roads meet.

Reading it needs numpy, scipy, scikit-image and Pillow.
"""

import math

import numpy as np

from toolcommon import Extent, load_rgb, open_image

from .terrainmap import TerrainMapError


class RoadMap:
  """A terrain map over the ground's extent: its roads (R), woods (G) and rivers (B), the edges of its roads,
  where buildings front them, and its villages, where its roads widen into squares or meet. It is the terrain map
  as `sceneryfu` and `terrainfu detail` read it, and not as `terrainfu map` makes it."""

  def __init__(self, rgb, bounds, city=None, spur: float = 0.0):
    from scipy.ndimage import binary_dilation, convolve, distance_transform_edt, gaussian_filter, maximum_filter
    from skimage.morphology import skeletonize

    self.rgb = np.asarray(rgb, dtype=np.float64)
    self.bounds = bounds
    self.h, self.w = self.rgb.shape[:2]
    self.extent = Extent(bounds, self.rgb.shape)
    self.unit = self.extent.dx
    # the city, where the roads are built as villages' are, and the unbuilt ground is filled: a mask the size of the map
    self.city = None if city is None else np.asarray(city, dtype=bool)

    # a thin road, drawn smooth, may dip below one half between the cells of a diagonal: a quarter takes
    # in all of it, so that the cells just off it lie off it
    roads = self.rgb[..., 0]
    road = roads > 0.25
    if not road.any():
      raise TerrainMapError("the terrain map has no roads")

    # the edges of the roads: from each cell just off a road, the way out from it, and the road's edge, where
    # its density is a half, found by stepping back toward the road. A cell whose way out does not lead away
    # from the road, as where two roads nearly meet, is passed over
    smooth = gaussian_filter(roads, 1.0)
    gy, gx = np.gradient(smooth)
    ring = binary_dilation(road, structure=np.ones((3, 3))) & ~road
    self.edges = []
    for row, col in zip(*np.nonzero(ring)):
      g = math.hypot(gx[row, col], gy[row, col])
      if g < 1e-6:
        continue
      nx, ny = -gx[row, col] / g, gy[row, col] / g
      x, y = self.world(col, row)
      if self.sample(x - nx * self.unit, y - ny * self.unit)[0] <= self.sample(x + nx * self.unit, y + ny * self.unit)[0]:
        continue
      for step in range(1, 9):
        back = step * self.unit / 4
        if self.sample(x - nx * back, y - ny * back)[0] >= 0.5:
          self.edges.append((x - nx * back, y - ny * back, nx, ny))
          break

    # villages: where a road widens into a square, and where roads meet
    inside = distance_transform_edt(road)
    self.inside = inside
    typical = float(np.median(inside[road]))
    squares = (inside == maximum_filter(inside, size=5)) & (inside >= max(3.0, 2.5 * typical))
    skeleton = skeletonize(road)
    if spur > 0:
      # a short dead end makes no village, where it meets a road or where it widens at its end
      skeleton = prune_spurs(skeleton, spur / self.unit)
      squares &= binary_dilation(skeleton, iterations=2)
    degree = convolve(skeleton.astype(np.int32), np.ones((3, 3), dtype=np.int32), mode="constant") - 1
    junctions = skeleton & (degree >= 3)
    self.squares = [self.world(c, r) + (float(inside[r, c]),) for r, c in zip(*np.nonzero(squares))]
    self.junctions = [self.world(c, r) for r, c in zip(*np.nonzero(junctions))]

  def yards(self, least: float = 2.5, apart: float = 60.0, most: float = 4.5):
    """The roads' round gravel yards, where a lane ends in a blob wider than a road: (x, y, radius) in units, widest first, one to a blob.

    A yard is the middle of a blob of road from `least` to `most` cells in radius (a wider one is a square or an apron), no nearer than `apart` units to a wider one. Where the blob is a village's square, the caller
    leaves it to the village."""
    from scipy.ndimage import maximum_filter
    peak = (self.inside == maximum_filter(self.inside, size=5)) & (self.inside >= least) & (self.inside <= most)
    found = []
    for r, c in sorted(zip(*np.nonzero(peak)), key=lambda rc: -self.inside[rc]):
      x, y = self.world(c, r)
      if all(math.hypot(x - fx, y - fy) >= apart for fx, fy, _ in found):
        found.append((x, y, float(self.inside[r, c]) * self.unit))
    return found

  def in_city(self, x, y):
    """True if (x, y) lies inside the city, whose roads are built up as villages' are."""
    if self.city is None:
        return False
    at = self.extent.nearest(x, y)
    return bool(at and self.city[at])

  def world(self, col, row):
    return self.extent.world(col, row)

  def sample(self, x, y):
    """The channels at (x, y), bilinearly; zero off the map."""
    px, py = self.extent.pixel(x, y)
    if not (0 <= px <= self.w - 1 and 0 <= py <= self.h - 1):
      return (0.0, 0.0, 0.0)
    c0, r0 = min(int(px), self.w - 2), min(int(py), self.h - 2)
    tx, ty = px - c0, py - r0
    q = self.rgb[r0:r0 + 2, c0:c0 + 2]
    top = q[0, 0] * (1 - tx) + q[0, 1] * tx
    bottom = q[1, 0] * (1 - tx) + q[1, 1] * tx
    return tuple(top * (1 - ty) + bottom * ty)

  def villages(self, radius: float) -> list:
    """The villages' centers: its squares first, the widest first, then the meetings of its roads, each
    farther than `radius` from those already taken."""
    out = []
    for x, y, *_ in sorted(self.squares, key=lambda s: -s[2]) + [(x, y) for x, y in self.junctions]:
      if all(math.hypot(x - vx, y - vy) > radius for vx, vy in out):
        out.append((x, y))
    return out

  @classmethod
  def read(cls, path: str, bounds, city: str = None, spur: float = 0.0):
    """The terrain map at `path` over `bounds`, and the city mask beside it, white inside the city, resized to it."""
    from PIL import Image
    mask = None
    if city:
      mask = open_image(city, TerrainMapError, "the city mask").convert("L")
      size = open_image(path, TerrainMapError, "the terrain map").size
      if mask.size != size:
        mask = mask.resize(size, Image.NEAREST)
      mask = np.asarray(mask) > 127
    return cls(load_rgb(path, TerrainMapError, "the terrain map"), bounds, city=mask, spur=spur)


def prune_spurs(skeleton, length: float):
  """The skeleton of the roads without its spurs: each branch from an end to where it meets another, no longer than
  `length` cells, as a lane to a farm or to a gun's position is, again and again, until none is left. A piece that
  meets nothing is kept, and so is a road that leaves the map."""
  from scipy.ndimage import convolve, label

  out = np.array(skeleton, dtype=bool)
  h, w = out.shape
  near = [(dr, dc) for dr in (-1, 0, 1) for dc in (-1, 0, 1) if dr or dc]

  def neighbours(cell):
    return [(cell[0] + dr, cell[1] + dc) for dr, dc in near
            if 0 <= cell[0] + dr < h and 0 <= cell[1] + dc < w and out[cell[0] + dr, cell[1] + dc]]

  def joins(cell):
    """True if the cell's neighbours on the skeleton fall apart without it."""
    patch = out[max(cell[0] - 1, 0):cell[0] + 2, max(cell[1] - 1, 0):cell[1] + 2].copy()
    patch[cell[0] - max(cell[0] - 1, 0), cell[1] - max(cell[1] - 1, 0)] = False
    return label(patch, structure=np.ones((3, 3)))[1] > 1

  for _ in range(16):
    degree = convolve(out.astype(np.int32), np.ones((3, 3), dtype=np.int32), mode="constant") - 1
    pruned = False
    for r, c in zip(*np.nonzero(out & (degree == 1))):
      if not out[r, c] or min(r, c, h - 1 - r, w - 1 - c) < 2:
        continue
      path, cur = [(r, c)], (r, c)
      while len(path) <= length:
        ahead = [p for p in neighbours(cur) if p not in path]
        if not ahead:
          break
        if len(ahead) > 1 or len(neighbours(ahead[0])) > 2:
          for p in path:
            out[p] = False
          # the cells it met by, where the road runs on past them without them
          work = list(ahead)
          while work:
            p = work.pop()
            if out[p] and len(neighbours(p)) > 1 and not joins(p):
              out[p] = False
              work.extend(neighbours(p))
          pruned = True
          break
        cur = ahead[0]
        path.append(cur)
    if not pruned:
      break
  return out
