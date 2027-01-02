"""Build terrain from a heightmap as integer-exact Valve 220 brushwork, optionally boxed in sky.

A grid centered on the origin is laid over a grayscale heightmap. Each grid point takes the image's
height there, sampled bilinearly and rounded to an integer, and each cell is two triangular prisms: a
sloped top on the surface, vertical sides, and a flat bottom at a common base. Neighbouring cells share
their edges exactly. Every face but the top is caulk.

`--sky-box CEILING` encloses the terrain in sky: walls around it from the base to the ceiling, and a
ceiling above, and an info_null in the air inside, over the middle of the terrain, halfway from its highest
ground to the ceiling. quemap fills away every leaf that no point entity reaches, so that a map whose point
entities all stand in brushes, as an aces map's buildings stand in their stand-ins, would be filled away whole,
and compile to nothing; the info_null reaches the air, and the game frees it as it spawns. The map's
`block_size` is chosen so that quemap splits it into few enough blocks.
`Terrain.z` gives the surface's height at any point, on the same triangles as the brushes.

`--water IMAGE` makes rivers and ponds where an image's blue channel is high, as a terrain map's is. Each
body of water is planned relative to the ground (see water.py). The cells it touches, and one more all
round, are split into finer cells, stitched to their coarse neighbours so that no crack opens, and their
vertices nearest a river move onto its middle, so that it runs along their edges. Each vertex takes the
water's height there, and the water is one surface through those heights: over each triangle, a convex
brush between the plane of the water's heights at its corners and the triangle's own plane. The ground at
the vertices in the river, and the water at those on its banks, are set so that the shore falls on the
river's painted edge. The texture's material makes the brushes water; they are plain brushes here.
"""

import sys
from bisect import bisect_right
from dataclasses import dataclass, field
from fractions import Fraction
from math import floor

from mapfile import SCALE, SKY, Brush, Entity, Face, MapError, axial_axes, block_size, box_brush, brush_planes, \
  cross3, dot3, face_line, fmt, load_image, sub3, write_map
from toolcommon import UNITS_PER_METRE

# how far the terrain's base lies below the bottom of its height range, unless it is given
DEPTH = 64

# the thickness of the sky box's walls and ceiling
WALL = 64


# a unit is a metre here and about an inch in Quetoo, so a water texture of 256 pixels spans 6.5 m, as it
# does in Quetoo, and its material's stage scales keep their meaning
WATER_SCALE = 1 / UNITS_PER_METRE

# quemap warns of any brush under a volume of 0.125; a piece of water under twice that is a sliver at a
# shoreline, and is dropped
WATER_MIN_VOLUME = 0.25

# to put the shore on the painted edge of the river, a wet vertex's ground lies as much as this below the water,
# and a dry one's water as much as this above or below the water's height there
WATER_DEEPEST, WATER_TILT = 12, 4

# a vertex moved onto a river's middle goes back if it leaves a triangle with an angle under 15 degrees, whose
# cosine this is; and the middle is found between the painted edges as much as this either side of the skeleton
WATER_SLIVER, WATER_ACROSS = 0.966, 40

# a refined cell is this many finer cells across, and the water refines this many cells about its carve
WATER_REFINE = 4
WATER_MARGIN = 1

# a leaf on the map's edge, where there is `Terrain.straight`, halves while the edge strays from its chord by more than this, in units
STRAIGHT = 0.3

# a quadtree leaf's error is measured at this many points across each of the finest cells, each way
QUAD_SAMPLES = 4

# quemap's limits on a map's brushes and their sides, which src/collision/cm_bsp.h sets
MAX_BSP_BRUSHES, MAX_BSP_BRUSH_SIDES = 0x80000, 0x400000

# the defaults of a WaterSpec, which are here because water.py needs numpy and this module need not
WATER_RIVER_DEPTH, WATER_POND_DEPTH, WATER_FREEBOARD = 3.0, 10.0, 1.0

# how far under the lowest ground beside it a body's bed may lie, which is far more than any river's depth and a pond's
WATER_MAX_BELOW = 40.0


class TerrainError(ValueError):
  pass


@dataclass
class Terrain:
  """A surface on a grid of integer vertices, two triangles a cell.

  `xs` and `ys` are the grid lines, west to east and south to north, and `zs[j][i]` is the height at
  (xs[i], ys[j]). A cell's diagonal runs from its south-west corner to its north-east corner, or, where
  `flip[j][i]` is set, from its south-east corner to its north-west corner. Brushes reach down to `base`.

  A cell that water touches is refined: `children[(i, j)]` is a terrain of its own, of finer cells, that
  stands in its place. Where it borders a coarse cell, its vertices lie on that cell's edge, so its heights
  there are exact fractions; `seams` holds those vertices, and `plan` is the water that carved and will
  fill it. `water` is the water's height at each refined vertex, and `wet` the vertices it stands over.
  A refined vertex near a river may stand off its grid point, on the river's middle: `moved[(i, j)]` is
  where, still an integer point, and within the cells about its grid point.

  A terrain built to a tolerance (see `quadtree_terrain`) is a quadtree in each cell instead: `quads[(i, j)]`
  lists the leaves that stand in the cell's place, each a terrain of one cell, and `children` holds those of
  them that the water refines, by their south-west corner.

  `holes` are cells that hold no brushes, which another terrain stands in: the map's own, within the ring's grid.
  `fine` are rectangles, as (x0, y0, x1, y1), whose leaves all halve down to the finest, whatever the ground: where the ring
  meets the map's edge. With `straight`, a function of a leaf's (x0, y0, x1, y1) that gives how far the edge it stands on strays from
  the straight line between its corners, they halve instead as long as that is more than STRAIGHT units, down to the lattice's
  smallest leaf: a leaf that has the vertices of the map's own along the edge, and none between, meets it exactly.
  `zones` are rectangles, as (x0, y0, x1, y1, tolerance), where a leaf may stray no further than that from the ground, down to the
  lattice's smallest leaf, and not the finest: where the ring carries a river out of the map's edge, its bed is a few units deep.
  `grade`, if set, is the steepest step that a vertex on a larger leaf's edge may make, from that edge to the ground, across the finer leaf that
  stands beside it, as a fraction of that leaf's width: a larger leaf halves while its edge stands further than that from the ground at
  such a vertex, and further than the tolerance of a zone that the vertex is in. Without it a leaf of the zone's few units' tolerance beside
  a large one has the large one's edge, a hundred units from the ground over rugged land, for its side, and the land steps down a wall.
  """
  xs: list
  ys: list
  zs: list
  flip: list
  base: int
  children: dict = field(default_factory=dict)
  seams: set = field(default_factory=set)
  plan: object = None
  water: dict = field(default_factory=dict)
  wet: set = field(default_factory=set)
  moved: dict = field(default_factory=dict)
  quads: dict = field(default_factory=dict)
  pins: dict = field(default_factory=dict)
  holes: set = field(default_factory=set)
  fine: list = field(default_factory=list)
  zones: list = field(default_factory=list)
  straight: object = None
  grade: float = None

  def corner(self, i: int, j: int) -> tuple:
    x, y = self.moved.get((i, j), (self.xs[i], self.ys[j]))
    return (x, y, self.zs[j][i])

  def cell_triangles(self, i: int, j: int):
    """A cell's two surface triangles, as their corners counterclockwise seen from above."""
    sw, se, nw, ne = self.corner(i, j), self.corner(i + 1, j), self.corner(i, j + 1), self.corner(i + 1, j + 1)
    if self.flip[j][i]:
      return (sw, se, nw), (se, ne, nw)
    return (sw, se, ne), (sw, ne, nw)

  def triangles(self):
    """Every surface triangle, as its corners counterclockwise seen from above."""
    for j in range(len(self.ys) - 1):
      for i in range(len(self.xs) - 1):
        if (i, j) in self.holes:
          continue
        if (i, j) in self.quads:
          for leaf in self.quads[(i, j)]:
            yield from leaf.cell_triangles(0, 0)
          continue
        child = self.children.get((i, j))
        yield from child.triangles() if child else self.cell_triangles(i, j)

  def bounds(self) -> tuple:
    """The lowest and the highest vertex."""
    heights = [z for row in self.zs for z in row]
    for child in self.children.values():
      heights += [z for row in child.zs for z in row]
    for leaves in self.quads.values():
      heights += [z for leaf in leaves for row in leaf.zs for z in row]
    return min(heights), max(heights)

  def z(self, x: float, y: float) -> float:
    """The surface's height at (x, y), on the triangles that the brushes' tops lie on."""
    xs, ys = self.xs, self.ys
    if not (xs[0] <= x <= xs[-1] and ys[0] <= y <= ys[-1]) and not self.moved:
      raise TerrainError(f"({x}, {y}) is outside the terrain")
    i = min(bisect_right(xs, x) - 1, len(xs) - 2)
    j = min(bisect_right(ys, y) - 1, len(ys) - 2)
    if self.quads:
      # the leaves of the point's cell first, then of those about it, into which a moved vertex may bend an edge
      for jj in (j, j - 1, j + 1):
        for ii in (i, i - 1, i + 1):
          for leaf in self.quads.get((ii, jj), ()):
            if leaf.xs[0] - 1 <= x <= leaf.xs[1] + 1 and leaf.ys[0] - 1 <= y <= leaf.ys[1] + 1 or leaf.moved:
              try:
                return leaf.z(x, y)
              except TerrainError:
                pass
      raise TerrainError(f"({x}, {y}) lies in no leaf of its cell or those about it")
    if (i, j) in self.children:
      # a vertex shared with a neighbouring refined cell may have moved into this one, so that the point lies
      # in a triangle of that cell's
      for jj in (j, j - 1, j + 1):
        for ii in (i, i - 1, i + 1):
          if (ii, jj) in self.children:
            try:
              return self.children[(ii, jj)].z(x, y)
            except TerrainError:
              pass
      raise TerrainError(f"({x}, {y}) lies in no triangle of its refined cell or those about it")
    if self.moved:
      # a moved vertex bends the edges of the cells about it, so the point may lie in a neighbour's triangle
      for jj in (j, j - 1, j + 1):
        for ii in (i, i - 1, i + 1):
          if 0 <= ii < len(xs) - 1 and 0 <= jj < len(ys) - 1:
            for (ax, ay, az), (bx, by, bz), (cx, cy, cz) in self.cell_triangles(ii, jj):
              area = (bx - ax) * (cy - ay) - (cx - ax) * (by - ay)
              u = ((x - ax) * (cy - ay) - (cx - ax) * (y - ay)) / area
              v = ((bx - ax) * (y - ay) - (x - ax) * (by - ay)) / area
              if u >= -1e-9 and v >= -1e-9 and u + v <= 1 + 1e-9:
                return az + u * (bz - az) + v * (cz - az)
      raise TerrainError(f"({x}, {y}) lies in no triangle of its cell or those about it")
    u = (x - xs[i]) / (xs[i + 1] - xs[i])
    v = (y - ys[j]) / (ys[j + 1] - ys[j])
    sw, se = self.zs[j][i], self.zs[j][i + 1]
    nw, ne = self.zs[j + 1][i], self.zs[j + 1][i + 1]
    if self.flip[j][i]:
      if u + v <= 1:
        return sw + u * (se - sw) + v * (nw - sw)
      return ne + (1 - u) * (nw - ne) + (1 - v) * (se - ne)
    if u >= v:
      return sw + u * (se - sw) + v * (ne - se)
    return sw + v * (nw - sw) + u * (ne - nw)


def footprint_zones(footprint, size: float, margin: float, tolerance: float) -> list:
  """The zones that keep a railway's graded ground, from the mask of what grading moved (`terrainfu xcf --grade-rails`' NAME-grade.png, true where
  a pixel of the heightmap is in it, whose corner pixels lie on the terrain's corners): each run of its pixels along a row, a pixel high, and
  `margin` units more all round, each (x0, y0, x1, y1, tolerance), as `build_terrain` takes them."""
  import numpy as np
  rows, cols = footprint.shape
  px, py = size / (cols - 1), size / (rows - 1)
  zones = []
  for r in range(rows):
    on = np.concatenate(([False], footprint[r], [False]))
    edges = np.flatnonzero(on[1:] != on[:-1])
    for c0, c1 in zip(edges[::2], edges[1::2]):
      y = size / 2 - r * py
      zones.append((-size / 2 + (c0 - 0.5) * px - margin, y - py / 2 - margin, -size / 2 + (c1 - 0.5) * px + margin, y + py / 2 + margin, tolerance))
  return zones


def grid_lines(size: int, cell: int) -> list:
  """Integer grid lines across `size`, centered on zero, as near `cell` apart as divide it evenly."""
  count = max(1, round(size / cell))
  return [-size // 2 + (2 * k * size + count) // (2 * count) for k in range(count + 1)]


def build_terrain(sample, size, cell: int, z_range, base: int = None, water=None, refine: int = WATER_REFINE,
                  margin: int = WATER_MARGIN, tolerance: float = None, finest: int = None, shore: int = None,
                  shore_width: float = None, lines=None, holes=None, fine=None, straight=None, zones=None, zone_finest: int = None, grade: float = None) -> Terrain:
  """Lays a grid of `cell` over `size` (x, y), centered on the origin, onto the heights from `sample`.

  `sample(fx, fy)` gives a height from 0 to 1 at a fraction of the way across the terrain, as
  `load_image` does, and `z_range` maps it to z. Each grid point's height is rounded to an integer.
  Each cell is folded along the diagonal whose midpoint is nearer the sampled height at its center, so
  that the folds follow the ridges and valleys instead of notching across them; where both are as near,
  the diagonals alternate, so that flat ground has no grain.

  `water`, a `WaterSpec`, carves its bodies into the ground and refines the cells they touch into `refine`
  by `refine` finer ones, and `margin` cells more all round, so that the brushes carry the channels.

  With a `tolerance`, each cell is a quadtree instead, whose leaves halve, down to `finest` across, until the
  ground they lay is within `tolerance` of the heightmap's, carved, and down to `shore` across within
  `shore_width` of the water's painted edge (see `quadtree_terrain`); `margin` is then in the finest leaves, and
  `refine` is not used. `tolerance` may be a function of a point, for leaves that may stray further from the heightmap where
  they are far from the eye. `zones` (see `Terrain`) are halved down to the least leaf of the lattice, which is `shore` across, or
  `zone_finest` if that is smaller: a railway's bed, whose graded ground a leaf of the shore's size cannot carry. `grade` is `Terrain.grade`.

  With `lines`, the grid lines of x and of y, which are not `cell` apart but wherever they are, the grid is those, and
  `size` is only the extent that `sample` covers; the cells in `holes` (their column and row) are left out of the terrain.
  """
  sx, sy = size
  lo, hi = z_range
  if sx <= 0 or sy <= 0 or sx % 2 or sy % 2:
    raise TerrainError("the terrain size must be positive and even")
  if cell <= 0:
    raise TerrainError("the cell size must be positive")
  if hi < lo:
    raise TerrainError("the top of the height range must not be below its bottom")
  base = lo - DEPTH if base is None else base
  if base >= lo:
    raise TerrainError("the base must be below the bottom of the height range")

  xs, ys = (list(lines[0]), list(lines[1])) if lines else (grid_lines(sx, cell), grid_lines(sy, cell))
  height = lambda x, y: lo + (hi - lo) * sample((x - xs[0]) / sx, (y - ys[0]) / sy)
  if hasattr(sample, "image"):
    def grid(px, py):
      """The heights at every (x, y) of the lines `px` and `py`, as an array of a row to each y: the same as `height` at each, bilinear, all at once."""
      import numpy as np
      from scipy.ndimage import map_coordinates
      image = np.asarray(sample.image, dtype=np.float64) / sample.peak
      h, w = image.shape
      cols = (np.asarray(px, dtype=np.float64) - xs[0]) / sx * (w - 1)
      rows = (1.0 - (np.asarray(py, dtype=np.float64) - ys[0]) / sy) * (h - 1)
      rr, cc = np.meshgrid(rows, cols, indexing="ij")
      return lo + (hi - lo) * map_coordinates(image, [rr, cc], order=1, mode="nearest")
    height.grid = grid
  zs = [[floor(height(x, y) + 0.5) for x in xs] for y in ys]

  flip = []
  for j in range(len(ys) - 1):
    row = []
    for i in range(len(xs) - 1):
      center = height((xs[i] + xs[i + 1]) / 2, (ys[j] + ys[j + 1]) / 2)
      rising = abs((zs[j][i] + zs[j + 1][i + 1]) / 2 - center)
      falling = abs((zs[j][i + 1] + zs[j + 1][i]) / 2 - center)
      row.append(falling < rising or (falling == rising and (i + j) % 2 == 1))
    flip.append(row)
  terrain = Terrain(xs, ys, zs, flip, base)
  terrain.holes = set(holes or ())
  terrain.fine = list(fine or ())
  terrain.zones = list(zones or ())
  terrain.grade = grade
  terrain.straight = straight
  if tolerance is not None:
    grid = lambda gx, gy: lo + (hi - lo) * sample_grid(sample, (gx - xs[0]) / sx, (gy - ys[0]) / sy)
    quadtree_terrain(terrain, height, grid, water, tolerance, finest, margin, shore, shore_width, zone_finest)
  elif water is not None:
    refine_terrain(terrain, height, water, refine, margin)
  return terrain


def sample_grid(sample, fx, fy):
  """`sample` at every pair of the arrays `fx` and `fy`, as an array: from its image at once, when `load_image`
  made it, or else a point at a time."""
  import numpy as np
  grid = getattr(sample, "grid", None)
  if grid is not None:
    return grid(fx, fy)
  image = getattr(sample, "image", None)
  if image is None:
    return np.vectorize(sample, otypes=[float])(fx, fy)
  pixels = getattr(sample, "pixels_array", None)
  if pixels is None:
    pixels = sample.pixels_array = np.asarray(image, dtype=np.float64) / sample.peak
  h, w = pixels.shape
  px, py = np.asarray(fx) * (w - 1), (1.0 - np.asarray(fy)) * (h - 1)
  x0, y0 = np.minimum(px.astype(int), w - 1), np.minimum(py.astype(int), h - 1)
  x1, y1 = np.minimum(x0 + 1, w - 1), np.minimum(y0 + 1, h - 1)
  tx, ty = px - x0, py - y0
  top = pixels[y0, x0] * (1 - tx) + pixels[y0, x1] * tx
  bottom = pixels[y1, x0] * (1 - tx) + pixels[y1, x1] * tx
  return top * (1 - ty) + bottom * ty


def quadtree_terrain(terrain: Terrain, height, grid, water, tolerance: float, finest: int, margin: int,
                     shore: int = None, shore_width: float = None, zone_finest: int = None) -> None:
  """Lays each cell of `terrain` as a quadtree of leaves, each two triangles as a cell is, that halve where the
  ground changes fast, so that the brushes go where the heightmap needs them.

  The leaves lie on one lattice, each cell's grid lines halved again and again in whole units, to the sizes
  nearest `finest` and `shore`. A leaf halves,
  into four, while it is larger than `finest` and the ground departs from its triangles by more than `tolerance`
  anywhere over it, as measured at QUAD_SAMPLES points across each leaf of the finest size; `grid(xs, ys)` gives
  the heightmap's heights over arrays of points, as `height(x, y)` does at one.

  A vertex inside the edge of a larger leaf cannot take its own height, since the larger leaf has only its two
  corners there: it takes the height on the line between them, exactly, so that no crack opens between leaves of
  different sizes. The larger leaves are laid first, so that a corner on the edge of a larger leaf still is.

  `water`, a `WaterSpec`, carves its bodies, and the ground that the leaves follow is the carved ground. The
  leaves within `shore_width` of the water's painted edge, either side, halve on down to `shore`, so that the
  shoreline, which is straight across a triangle, follows the painted edge closely. The leaves that hold the
  carve, and `margin` leaves of the finest size more all round, are the `children` that the water's vertices
  move on and are laid over, as a refined cell's are (see `refine_terrain`). Their vertices on a leaf the water
  does not refine are seams, which stay where they are and keep the land's height; those on the edge of a
  larger one of them are its `pins`, whose ground and water lie on that edge, after the water is laid.
  """
  import numpy as np
  from bisect import bisect_left
  from collections import defaultdict

  xs, ys = terrain.xs, terrain.ys
  if not callable(tolerance) and tolerance <= 0:
    raise TerrainError("the tolerance must be positive")
  smallest = min(min(b - a for a, b in zip(xs, xs[1:])), min(b - a for a, b in zip(ys, ys[1:])))
  finest = smallest / 8 if finest is None else finest
  if not 2 <= finest <= smallest:
    raise TerrainError(f"the finest leaf must be from 2 units across to a cell's {smallest}")
  shore = finest if shore is None else shore
  if not 2 <= shore <= finest:
    raise TerrainError(f"the shore's leaf must be from 2 units across to the finest leaf's {finest}")
  shore_width = 2 * shore if shore_width is None else shore_width
  if shore_width < 0:
    raise TerrainError("the shore's width cannot be negative")
  if zone_finest is not None and not 2 <= zone_finest <= shore:
    raise TerrainError(f"the zones' leaf must be from 2 units across to the shore's {shore}")

  def halvings(size):
    """How many times a cell halves to the size nearest `size`, by their ratio."""
    depth = 0
    while smallest / 2 ** (depth + 1) >= size / 2 ** 0.5:
      depth += 1
    return depth

  depth = halvings(shore if zone_finest is None else zone_finest)
  n, f = 2 ** depth, 2 ** (depth - halvings(finest))
  least = 2 ** (depth - halvings(shore))  # the shore's leaf, in the lattice's smallest, which a zone may halve to

  def lattice(lines):
    out = [lines[0]]
    for a, b in zip(lines, lines[1:]):
      out += [a + (m * (b - a)) // n for m in range(1, n + 1)]
    return out

  gx, gy = lattice(xs), lattice(ys)
  nx, ny = len(gx) - 1, len(gy) - 1
  unit = smallest / n

  # the water's carve, the leaves that must hold it, and the band along its painted edge
  forced = np.zeros((ny, nx), dtype=bool)
  band = np.zeros((ny, nx), dtype=bool)
  plan = None
  if water is not None:
    from scipy import ndimage
    from terrainfu.water import plan_water
    plan = terrain.plan = plan_water(water, height, (xs[0], xs[-1]), (ys[0], ys[-1]), unit * f)
    h, w = plan.bed.shape
    middles = lambda lines: (np.asarray(lines[:-1], dtype=float) + np.asarray(lines[1:], dtype=float)) / 2
    mid_rows = np.clip(np.floor((plan.y1 - middles(gy)) / plan.sy + 0.5).astype(int), 0, h - 1)
    mid_cols = np.clip(np.floor((middles(gx) - plan.x0) / plan.sx + 0.5).astype(int), 0, w - 1)

    def mark(mask):
      """The lattice cells that hold a pixel of `mask`, or whose middle's pixel is one."""
      out = mask[mid_rows[:, None], mid_cols[None, :]].copy()
      rows, cols = np.nonzero(mask)
      if len(rows):
        out[np.clip(np.searchsorted(gy, plan.y1 - rows * plan.sy, side="right") - 1, 0, ny - 1),
            np.clip(np.searchsorted(gx, plan.x0 + cols * plan.sx, side="right") - 1, 0, nx - 1)] = True
      return out

    forced = mark(np.isfinite(plan.bed))
    if margin and forced.any():
      forced = ndimage.binary_dilation(forced, structure=np.ones((3, 3)), iterations=margin * f)
    body = plan.blue > plan.threshold
    if body.any() and not body.all():
      sampling = (plan.sy, plan.sx)
      edge = np.where(body, ndimage.distance_transform_edt(body, sampling=sampling),
                      ndimage.distance_transform_edt(~body, sampling=sampling)) - min(plan.sx, plan.sy) / 2
      band = mark(edge <= shore_width)

  # the leaves in `fine` halve down to the finest, wherever the ground is
  edge = np.zeros((ny, nx), dtype=bool)
  for x0, y0, x1, y1 in terrain.fine:
    rows = (np.asarray(gy[1:]) > y0) & (np.asarray(gy[:-1]) < y1)
    cols = (np.asarray(gx[1:]) > x0) & (np.asarray(gx[:-1]) < x1)
    edge[np.ix_(rows, cols)] = True

  # the leaves in `zones` halve for as long as they stray from the ground by more than the zone's tolerance, down to the lattice's smallest
  deep = np.zeros((ny, nx), dtype=bool)
  deep_tolerance = np.full((ny, nx), np.inf)
  for x0, y0, x1, y1, tol in terrain.zones:
    rows = (np.asarray(gy[1:]) > y0) & (np.asarray(gy[:-1]) < y1)
    cols = (np.asarray(gx[1:]) > x0) & (np.asarray(gx[:-1]) < x1)
    deep[np.ix_(rows, cols)] = True
    block = deep_tolerance[np.ix_(rows, cols)]
    deep_tolerance[np.ix_(rows, cols)] = np.minimum(block, tol)

  # the ground, carved, at QUAD_SAMPLES points across each leaf of the finest size, at the middles of as many
  # equal parts of it
  k = max(1, QUAD_SAMPLES // f)
  part = (np.arange(k) + 0.5) / k
  lx = np.concatenate([a + (b - a) * part for a, b in zip(gx, gx[1:])])
  ly = np.concatenate([a + (b - a) * part for a, b in zip(gy, gy[1:])])
  sampled = grid(lx[None, :], ly[:, None])
  if plan is not None:
    h, w = plan.bed.shape
    rows = np.clip(np.floor((plan.y1 - ly) / plan.sy + 0.5).astype(int), 0, h - 1)
    cols = np.clip(np.floor((lx - plan.x0) / plan.sx + 0.5).astype(int), 0, w - 1)
    sampled = np.minimum(sampled, plan.bed[rows[:, None], cols[None, :]])

  def carved(x, y):
    return height(x, y) if plan is None else min(height(x, y), plan.bed_at(x, y))

  natural, cut = {}, {}

  def land(I, J):
    if (I, J) not in natural:
      natural[(I, J)] = floor(height(gx[I], gy[J]) + 0.5)
    return natural[(I, J)]

  def ground(I, J):
    if (I, J) not in cut:
      cut[(I, J)] = floor(carved(gx[I], gy[J]) + 0.5)
    return cut[(I, J)]

  def folds(I0, J0, I1, J1, sw, se, nw, ne, centre):
    """Whether the leaf folds from its south-east corner to its north-west, as a cell does (see build_terrain)."""
    rising, falling = abs((sw + ne) / 2 - centre), abs((se + nw) / 2 - centre)
    return bool(falling < rising or (falling == rising and (I0 // (I1 - I0) + J0 // (J1 - J0)) % 2 == 1))

  def error(I0, J0, I1, J1):
    x0, x1, y0, y1 = gx[I0], gx[I1], gy[J0], gy[J1]
    sw, se, nw, ne = ground(I0, J0), ground(I1, J0), ground(I0, J1), ground(I1, J1)
    flip = folds(I0, J0, I1, J1, sw, se, nw, ne, carved((x0 + x1) / 2, (y0 + y1) / 2))
    u = ((lx[I0 * k:I1 * k] - x0) / (x1 - x0))[None, :]
    v = ((ly[J0 * k:J1 * k] - y0) / (y1 - y0))[:, None]
    if flip:
      surface = np.where(u + v <= 1, sw + u * (se - sw) + v * (nw - sw), ne + (1 - u) * (nw - ne) + (1 - v) * (se - ne))
    else:
      surface = np.where(u >= v, sw + u * (se - sw) + v * (ne - se), sw + v * (nw - sw) + u * (ne - nw))
    return float(np.abs(sampled[J0 * k:J1 * k, I0 * k:I1 * k] - surface).max())

  def allowed(I0, J0, I1, J1):
    """How far a leaf may stray from the ground: the tolerance, or its value at the leaf's middle."""
    if callable(tolerance):
      return tolerance((gx[I0] + gx[I1]) / 2, (gy[J0] + gy[J1]) / 2)
    return tolerance

  def shape(I0, J0, I1, J1):
    """A leaf's shorter side in the lattice's units (the finest leaf is held to it), whether the longer is more than twice the shorter in units, and
    the longer side's size in the lattice's units."""
    sx, sy, wx, wy = I1 - I0, J1 - J0, gx[I1] - gx[I0], gy[J1] - gy[J0]
    lo = sy if wy < wx else sx if wx < wy else min(sx, sy)
    wide = wx >= wy
    return lo, max(wx, wy) > 2 * min(wx, wy), (sx if wide else sy)

  def halve(must):
    """Each cell halved into its leaves: as far as the ground asks, and the leaves in `must` once more.

    A leaf halves in four, as it always did, unless its longer side is more than twice its shorter, in units: it halves across its longer side
    alone then, into two, so that a cell that lies along a ring's edge, 4096 long and 189 across, is cut along its length and not into four as thin as
    itself. It goes on to as long as the ground asks, and until it is no longer thin, and then in four. A thin leaf whose longer side cannot
    halve any more, at the lattice's smallest, halves across the shorter. A leaf that is not thin halves as it did."""
    leaves = []
    for j in range(len(ys) - 1):
      for i in range(len(xs) - 1):
        if (i, j) in terrain.holes:
          continue
        stack = [(i * n, j * n, (i + 1) * n, (j + 1) * n)]
        while stack:
          I0, J0, I1, J1 = stack.pop()
          sx, sy = I1 - I0, J1 - J0
          lo, thin, hi = shape(I0, J0, I1, J1)
          split = (I0, J0, I1, J1) in must or bool(lo > least and band[J0:J1, I0:I1].any()) or \
            (lo > f and error(I0, J0, I1, J1) > allowed(I0, J0, I1, J1))
          if not split and max(sx, sy) > 1 and deep[J0:J1, I0:I1].any():
            split = error(I0, J0, I1, J1) > min(allowed(I0, J0, I1, J1), float(deep_tolerance[J0:J1, I0:I1].min()))
          if not split and edge[J0:J1, I0:I1].any():
            split = lo > f if terrain.straight is None else terrain.straight(gx[I0], gy[J0], gx[I1], gy[J1]) > STRAIGHT
          if split and max(sx, sy) > 1:
            if thin:
              wide = gx[I1] - gx[I0] >= gy[J1] - gy[J0]
              across_x = (sx > 1) if wide else (sy == 1)
              across_y = (sy > 1) if not wide else (sx == 1)
            else:
              across_x, across_y = sx > 1, sy > 1
            xr = [(I0, I0 + sx // 2), (I0 + sx // 2, I1)] if across_x else [(I0, I1)]
            yr = [(J0, J0 + sy // 2), (J0 + sy // 2, J1)] if across_y else [(J0, J1)]
            stack += [(a0, b0, a1, b1) for b0, b1 in yr for a0, a1 in xr]
          else:
            leaves.append((I0, J0, I1, J1))
    return leaves

  corners_of = lambda I0, J0, I1, J1: ((I0, J0), (I1, J0), (I0, J1), (I1, J1))

  def connect(leaves):
    """Each vertex inside a larger leaf's edge, the larger leaves first, as (vertex, the edge's ends, how far along it); the ends of every edge
    that has one, which must stay where they are; the leaf whose edge each is inside; and the grid lines' vertices that the leaves have."""
    rows, cols = defaultdict(list), defaultdict(list)
    for leaf in leaves:
      for corner in corners_of(*leaf):
        rows[corner[1]].append(corner[0])
        cols[corner[0]].append(corner[1])
    for line in list(rows.values()) + list(cols.values()):
      line[:] = sorted(set(line))
    pins, anchored, pinned = [], set(), {}
    for leaf in sorted(leaves, key=lambda leaf: -max(leaf[2] - leaf[0], leaf[3] - leaf[1])):
      I0, J0, I1, J1 = leaf
      if I1 - I0 == 1 and J1 - J0 == 1:
        break
      for J in (J0, J1):
        line = rows[J]
        inside = line[bisect_left(line, I0 + 1):bisect_left(line, I1)]
        if inside:
          anchored |= {(I0, J), (I1, J)}
        for I in inside:
          if (I, J) not in pinned:
            pinned[(I, J)] = leaf
            pins.append(((I, J), (I0, J), (I1, J), Fraction(gx[I] - gx[I0], gx[I1] - gx[I0])))
      for I in (I0, I1):
        line = cols[I]
        inside = line[bisect_left(line, J0 + 1):bisect_left(line, J1)]
        if inside:
          anchored |= {(I, J0), (I, J1)}
        for J in inside:
          if (I, J) not in pinned:
            pinned[(I, J)] = leaf
            pins.append(((I, J), (I, J0), (I, J1), Fraction(gy[J] - gy[J0], gy[J1] - gy[J0])))
    # an edge's ends are settled before the vertices inside it: a leaf may be wide and short, so that its longer edge lies beside a larger leaf's
    # shorter one and the leaves' sizes do not say which edge is first. The pins stay in the order they were found, where that holds already
    by_vertex, ordered, seen = {pin[0]: pin for pin in pins}, [], set()

    def settle(pin):
      seen.add(pin[0])
      for end in (pin[1], pin[2]):
        if end in by_vertex and end not in seen:
          settle(by_vertex[end])
      ordered.append(pin)

    for pin in pins:
      if pin[0] not in seen:
        settle(pin)
    return ordered, anchored, pinned

  def along(z0, z1, t):
    v = z0 + (z1 - z0) * t
    return int(v) if Fraction(v).denominator == 1 else Fraction(v)

  def pin(heights):
    for v, a, b, t in pins:
      if a in heights and b in heights:
        heights[v] = along(heights[a], heights[b], t)

  def strays(leaves, pinned):
    """The leaves whose edge stands too far from the ground at a vertex of a finer leaf beside them (see `Terrain.grade`)."""
    across, down = {}, {}
    for leaf in leaves:
      for corner in corners_of(*leaf):
        across[corner] = min(across.get(corner, np.inf), gx[leaf[2]] - gx[leaf[0]])
        down[corner] = min(down.get(corner, np.inf), gy[leaf[3]] - gy[leaf[1]])
    heights = {corner: land(*corner) for corner in across}
    pin(heights)
    out = set()
    for (I, J), leaf in pinned.items():
      zone_tolerance = deep_tolerance[max(J - 1, 0):J + 1, max(I - 1, 0):I + 1].min()
      # the step is the wall's height, over the finer leaf's size away from the edge that it is pinned on
      width = (down if J in (leaf[1], leaf[3]) else across)[(I, J)]
      if abs(land(I, J) - heights[(I, J)]) > max(zone_tolerance if np.isfinite(zone_tolerance) else 0.0, terrain.grade * width):
        out.add(leaf)
    return out

  must = set()
  while True:
    leaves = halve(must)
    pins, anchored, pinned = connect(leaves)
    bad = strays(leaves, pinned) if terrain.grade else set()
    if not bad:
      break
    must |= bad

  zone = [leaf for leaf in leaves if forced[leaf[1]:leaf[3], leaf[0]:leaf[2]].any()]
  zoned = set(zone)
  dry = {corner for leaf in leaves if leaf not in zoned for corner in corners_of(*leaf)}

  # the heights the leaves lay first: the land's, and those inside a larger leaf's edge on that edge
  z = {corner: land(*corner) for leaf in leaves for corner in corners_of(*leaf)}
  pin(z)

  # the water's vertices: those of the leaves it refines, of which the seams stay, and the pins lie on the edges
  # of larger ones
  edges = ((xs[0], xs[-1]), (ys[0], ys[-1]))
  wet_vertices = {corner for leaf in zone for corner in corners_of(*leaf)}
  seams = {c for c in wet_vertices if c in dry or (c in pinned and pinned[c] not in zoned)}
  floating = {c for c in wet_vertices if c in pinned and pinned[c] in zoned}
  terrain.seams = {(gx[I], gy[J]) for I, J in seams}
  terrain.pins = {(gx[v[0]], gy[v[1]]): ((gx[a[0]], gy[a[1]]), (gx[b[0]], gy[b[1]]), t)
                  for v, a, b, t in pins if v in floating}
  moved, middle = {}, set()
  if plan is not None and zone:
    stay = seams | floating | anchored
    kinds = {(gx[I], gy[J]): edge_kind(gx[I], gy[J], edges, (I, J) in stay) for I, J in wet_vertices}
    moved, middle = snap_to_rivers(plan, kinds, unit)

  def lay(I0, J0, I1, J1, water_leaf):
    x0, x1, y0, y1 = gx[I0], gx[I1], gy[J0], gy[J1]
    sw, se, nw, ne = z[(I0, J0)], z[(I1, J0)], z[(I0, J1)], z[(I1, J1)]
    there = {}
    if water_leaf:
      corners = {(0, 0): (x0, y0), (1, 0): (x1, y0), (0, 1): (x0, y1), (1, 1): (x1, y1)}
      there = {mn: moved[p] for mn, p in corners.items() if p in moved}
      if (x0, y0) in middle and (x1, y1) in middle and not ((x1, y0) in middle and (x0, y1) in middle):
        flip = False
      elif (x1, y0) in middle and (x0, y1) in middle:
        flip = True
      else:
        flip = folds(I0, J0, I1, J1, sw, se, nw, ne, carved((x0 + x1) / 2, (y0 + y1) / 2))
    else:
      flip = folds(I0, J0, I1, J1, sw, se, nw, ne, height((x0 + x1) / 2, (y0 + y1) / 2))
    return Terrain([x0, x1], [y0, y1], [[sw, se], [nw, ne]], [[flip]], terrain.base, moved=there)

  def lay_zone():
    # a vertex the water may move takes the ground's height where it went, carved
    for I, J in wet_vertices - seams - floating:
      x, y = moved.get((gx[I], gy[J]), (gx[I], gy[J]))
      z[(I, J)] = floor(carved(x, y) + 0.5)
    pin(z)
    terrain.children = {(gx[leaf[0]], gy[leaf[1]]): lay(*leaf, True) for leaf in zone}

  # where a triangle is thin, or turned over, the corner of it that moved furthest goes back to its grid point
  while zone:
    lay_zone()
    back = set()
    for child in terrain.children.values():
      grid_points = {(child.xs[m], child.ys[n]) for m in (0, 1) for n in (0, 1)} & set(moved)
      if grid_points and any(sliver(t) for t in child.cell_triangles(0, 0)):
        back.add(max(grid_points, key=lambda p: (moved[p][0] - p[0]) ** 2 + (moved[p][1] - p[1]) ** 2))
    if not back:
      break
    for p in back:
      del moved[p]
      middle.discard(p)

  terrain.quads, laid = {}, {}
  for leaf in leaves:
    child = terrain.children.get((gx[leaf[0]], gy[leaf[1]])) if leaf in zoned else None
    laid[leaf] = child or lay(*leaf, False)
    terrain.quads.setdefault((leaf[0] // n, leaf[1] // n), []).append(laid[leaf])
  if plan is not None:
    lay_water(terrain, height)
    if terrain.children:
      # the water moved the ground at its vertices, so the pins go back on their edges, and the water over
      # them on the water's edge over those
      for leaf in zone:
        child = laid[leaf]
        for m, I in ((0, leaf[0]), (1, leaf[2])):
          for nn, J in ((0, leaf[1]), (1, leaf[3])):
            z[(I, J)] = child.zs[nn][m]
      pin(z)
      for leaf, child in laid.items():
        I0, J0, I1, J1 = leaf
        child.zs = [[z[(I0, J0)], z[(I1, J0)]], [z[(I0, J1)], z[(I1, J1)]]]
      for v, (a, b, t) in terrain.pins.items():
        terrain.water[v] = along(Fraction(terrain.water[a]), Fraction(terrain.water[b]), t)
      if min(z[c] for c in wet_vertices) <= terrain.base:
        raise TerrainError("the water carves the ground down to the base; the base must be lower")


def refine_terrain(terrain: Terrain, height, water, refine: int, margin: int) -> None:
  """Plans `water` and splits the cells it touches, and `margin` more, into `refine` finer cells across,
  whose vertices nearest a river move onto its middle (see `snap_to_rivers`), and lays the water over them
  (see `lay_water`).

  A vertex of a refined cell takes the land's height, rounded to an integer, until the water is laid. Where a
  refined cell borders a coarse one, the vertices on their shared edge cannot be sampled, since the coarse
  cell has only its two corners there: they take the heights along the line between the corners, exactly,
  so that the coarse triangle and the fine ones beside it meet with no crack. Their heights are fractions,
  which the brushes print as decimals. T-junctions on the faces are left to quemap.
  """
  from terrainfu.water import plan_water, refined_cells

  if refine < 1 or margin < 0:
    raise TerrainError("a cell refines into at least one, and the margin cannot be negative")
  xs, ys = terrain.xs, terrain.ys
  fine = min(min(b - a for a, b in zip(xs, xs[1:])), min(b - a for a, b in zip(ys, ys[1:]))) / refine
  plan = plan_water(water, height, (xs[0], xs[-1]), (ys[0], ys[-1]), fine)
  terrain.plan = plan
  cells = refined_cells(plan, xs, ys, margin)
  nx, ny = len(xs) - 1, len(ys) - 1

  def lines(a, b):
    if b - a < refine:
      raise TerrainError(f"a cell {b - a} units across cannot refine into {refine}")
    return [a + (2 * m * (b - a) + refine) // (2 * refine) for m in range(refine + 1)]

  def carved(x, y):
    return min(height(x, y), plan.bed_at(x, y))

  # each refined cell's grid lines, and which of its sides border a coarse cell, which it must stitch to
  grids = {}
  for i, j in sorted(cells):
    grids[(i, j)] = (lines(xs[i], xs[i + 1]), lines(ys[j], ys[j + 1]),
                     (i > 0 and (i - 1, j) not in cells, i < nx - 1 and (i + 1, j) not in cells,
                      j > 0 and (i, j - 1) not in cells, j < ny - 1 and (i, j + 1) not in cells))
  moved, middle = snap_to_rivers(plan, grid_kinds(grids, refine, ((xs[0], xs[-1]), (ys[0], ys[-1]))), fine)

  def build(i, j):
    fx, fy, (west, east, south, north) = grids[(i, j)]
    sw, se, nw, ne = terrain.zs[j][i], terrain.zs[j][i + 1], terrain.zs[j + 1][i], terrain.zs[j + 1][i + 1]

    def along(z0, z1, t):
      z = z0 + Fraction((z1 - z0) * t[0], t[1])
      return int(z) if z.denominator == 1 else z

    def vertex(m, n):
      x, y = fx[m], fy[n]
      u, v = (x - xs[i], xs[i + 1] - xs[i]), (y - ys[j], ys[j + 1] - ys[j])
      if (m == 0 and west) or (m == refine and east):
        terrain.seams.add((x, y))
        return along(sw if m == 0 else se, nw if m == 0 else ne, v)
      if (n == 0 and south) or (n == refine and north):
        terrain.seams.add((x, y))
        return along(sw if n == 0 else nw, se if n == 0 else ne, u)
      x, y = moved.get((x, y), (x, y))
      if plan.bed_at(x, y) == float("inf"):
        return floor(height(x, y) + 0.5)
      return floor(carved(x, y) + 0.5)

    zs = [[vertex(m, n) for m in range(refine + 1)] for n in range(refine + 1)]
    flip = []
    for n in range(refine):
      row = []
      for m in range(refine):
        sw_, se_, nw_, ne_ = (fx[m], fy[n]), (fx[m + 1], fy[n]), (fx[m], fy[n + 1]), (fx[m + 1], fy[n + 1])
        # a cell that a river crosses corner to corner folds along it, so that the river runs on an edge
        if sw_ in middle and ne_ in middle and not (se_ in middle and nw_ in middle):
          row.append(False)
          continue
        if se_ in middle and nw_ in middle:
          row.append(True)
          continue
        center = carved((fx[m] + fx[m + 1]) / 2, (fy[n] + fy[n + 1]) / 2)
        rising = abs((zs[n][m] + zs[n + 1][m + 1]) / 2 - center)
        falling = abs((zs[n][m + 1] + zs[n + 1][m]) / 2 - center)
        row.append(bool(falling < rising or (falling == rising and (m + n) % 2 == 1)))
      flip.append(row)
    there = {(m, n): moved[(fx[m], fy[n])] for n in range(refine + 1) for m in range(refine + 1)
             if (fx[m], fy[n]) in moved}
    return Terrain(fx, fy, zs, flip, terrain.base, moved=there)

  # where a triangle is thin, or turned over, the corner of it that moved furthest goes back to its grid point
  while True:
    for key in grids:
      terrain.children[key] = build(*key)
    back = set()
    for (i, j), child in terrain.children.items():
      fx, fy, _ = grids[(i, j)]
      for n in range(refine):
        for m in range(refine):
          corners = {(fx[m], fy[n]), (fx[m + 1], fy[n]), (fx[m], fy[n + 1]), (fx[m + 1], fy[n + 1])} & set(moved)
          if corners and any(sliver(t) for t in child.cell_triangles(m, n)):
            back.add(max(corners, key=lambda p: (moved[p][0] - p[0]) ** 2 + (moved[p][1] - p[1]) ** 2))
    if not back:
      break
    for p in back:
      del moved[p]
      middle.discard(p)
  lay_water(terrain, height)


def sliver(triangle) -> bool:
  """Whether a triangle, counterclockwise from above, is turned over or has an angle under 15 degrees."""
  (ax, ay, _), (bx, by, _), (cx, cy, _) = triangle
  if (bx - ax) * (cy - ay) - (cx - ax) * (by - ay) <= 0:
    return True
  for (px, py), (qx, qy), (rx, ry) in (((ax, ay), (bx, by), (cx, cy)), ((bx, by), (cx, cy), (ax, ay)),
                                       ((cx, cy), (ax, ay), (bx, by))):
    u, v = (qx - px, qy - py), (rx - px, ry - py)
    cosine = (u[0] * v[0] + u[1] * v[1]) / ((u[0] ** 2 + u[1] ** 2) * (v[0] ** 2 + v[1] ** 2)) ** 0.5
    if cosine > WATER_SLIVER:
      return True
  return False


def grid_kinds(grids, refine: int, edges) -> dict:
  """How each vertex of the refined cells' `grids` may move onto a river: "fixed" on a seam with a coarse cell or
  a corner of the terrain, along the terrain's edge, "x" or "y", or "free"."""
  kinds = {}
  for fx, fy, (west, east, south, north) in grids.values():
    for n, y in enumerate(fy):
      for m, x in enumerate(fx):
        seam = (m == 0 and west) or (m == refine and east) or (n == 0 and south) or (n == refine and north)
        kind = edge_kind(x, y, edges, seam)
        kinds[(x, y)] = "fixed" if kinds.get((x, y), kind) != kind else kind
  return kinds


def edge_kind(x, y, edges, fixed: bool) -> str:
  """A vertex's kind (see `grid_kinds`): "fixed" if it must stay, or stands on a corner of the terrain, whose
  `edges` are (x0, x1) and (y0, y1); "y" on a west or east edge, which it slides along; "x" on a south or north
  one; or "free"."""
  on_x, on_y = x in edges[0], y in edges[1]
  return "fixed" if fixed or (on_x and on_y) else "y" if on_x else "x" if on_y else "free"


def snap_to_rivers(plan, kinds: dict, fine: float):
  """Moves refined vertices onto the middles of the rivers, so that a river runs through vertices and along
  edges between them: water is linear over a triangle, so a river that crossed a triangle between two dry
  corners would leave the river beyond the shore dry, and one that ran between vertices could not be wet at
  all without water on the land about it.

  `kinds` gives each vertex that may move, and how (see `grid_kinds`). Returns where each moved vertex goes, by
  its grid point, an integer point a little over half a finest cell away at most, and the grid points that
  stand on a river's middle, moved or not. A vertex goes to the nearest point of the middle, and every refined
  cell that shares it moves it the same. One on the terrain's edge slides along that edge to where the middle
  crosses it. A fixed vertex stays, and counts as on the middle only if it nearly is. The vertices nearest the middle go first,
  and none goes within 0.8 of a finest cell of another on it, so that the river's vertices stand about a cell
  apart along it, and the cells between them keep their shape.
  """
  import numpy as np
  from scipy.spatial import cKDTree
  from skimage.morphology import skeletonize

  rows, cols = np.nonzero(skeletonize(plan.blue > plan.threshold))
  # a skeleton bends as it meets the image's border, where a river runs off the terrain, so the line of the
  # middle there is carried on from within
  h, w = plan.blue.shape
  inner = (rows >= 2) & (rows < h - 2) & (cols >= 2) & (cols < w - 2)
  rows, cols = rows[inner], cols[inner]
  if not len(rows):
    return {}, set()
  skeleton = np.column_stack([plan.x0 + cols * plan.sx, plan.y1 - rows * plan.sy])
  # the skeleton lies on whole pixels; the middle is halfway between the painted edges, across the river's
  # course where the skeleton runs, out to WATER_ACROSS each way
  near = cKDTree(skeleton).query_ball_point(skeleton, 3 * max(plan.sx, plan.sy))
  course = np.zeros_like(skeleton)
  for k, ks in enumerate(near):
    spread = skeleton[ks] - skeleton[ks].mean(axis=0)
    course[k] = np.linalg.eigh(spread.T @ spread)[1][:, -1]
  normal = np.column_stack([-course[:, 1], course[:, 0]])
  offsets = np.arange(-WATER_ACROSS, WATER_ACROSS + 1, 1.0)
  across = skeleton[:, None, :] + offsets[None, :, None] * normal[:, None, :]
  wet = (plan.blue_along(across.reshape(-1, 2)) > plan.threshold).reshape(len(skeleton), len(offsets))
  centre = len(offsets) // 2
  middle = skeleton.copy()
  for k, row in enumerate(wet):
    dry = np.nonzero(~row)[0]
    left, right = dry[dry < centre], dry[dry > centre]
    if row[centre] and len(left) and len(right):
      middle[k] += (offsets[left[-1]] + offsets[right[0]]) / 2 * normal[k]
  tree = cKDTree(middle)
  reach = 0.55 * fine

  # each vertex's place on the middle: the nearest point of the line through the nearest middle point, along
  # the course there
  candidates = []
  for (x, y), kind in kinds.items():
    near = tree.query_ball_point((x, y), reach)
    if not near:
      continue
    best = None
    for k in near:
      (cx, cy), (tx, ty) = middle[k], course[k]
      if kind == "y" and abs(tx) > 0.25:
        target = (x, cy + (x - cx) / tx * ty)
      elif kind == "x" and abs(ty) > 0.25:
        target = (cx + (y - cy) / ty * tx, y)
      elif kind in ("free", "fixed"):
        s = (x - cx) * tx + (y - cy) * ty
        target = (cx + s * tx, cy + s * ty)
      else:
        continue
      distance = ((target[0] - x) ** 2 + (target[1] - y) ** 2) ** 0.5
      if best is None or distance < best[0]:
        best = (distance, target)
    if best is None or best[0] > reach or (kind == "fixed" and best[0] > 0.15 * fine):
      continue
    target = (x, y) if kind == "fixed" else (int(round(best[1][0])), int(round(best[1][1])))
    candidates.append((best[0], (x, y), target))
  candidates.sort()

  moved, standing, taken = {}, set(), {}
  spacing = 0.8 * fine
  for _, p, target in candidates:
    bucket = (int(target[0] // spacing), int(target[1] // spacing))
    near = [t for dx in (-1, 0, 1) for dy in (-1, 0, 1) for t in taken.get((bucket[0] + dx, bucket[1] + dy), ())]
    if any((t[0] - target[0]) ** 2 + (t[1] - target[1]) ** 2 < spacing ** 2 for t in near):
      continue
    taken.setdefault(bucket, []).append(target)
    standing.add(p)
    if target != p:
      moved[p] = target
  return moved, standing


def lay_water(terrain: Terrain, height) -> None:
  """Chooses the refined vertices that the water stands over, and the water's height and the ground's at
  each, so that the shoreline falls on the edges of the rivers as the terrain map paints them.

  The water is linear over a triangle, so it stands only where a corner of the triangle is wet. A vertex
  inside a painted river is wet, and so is the nearer end of any edge that crosses a river between two dry
  ends, so that the water runs on unbroken from triangle to triangle: that end lies outside the river, by up
  to half the edge less the river's half-width, and the water reaches it. The shore crosses an edge from a
  wet vertex to a dry one at the fraction depth / (depth + the dry end's ground above its water), so each wet
  vertex's ground, and each dry neighbour's water, lie as puts the shore nearest the painted edge on all
  their edges: a wet vertex's ground may so lie above the land, under the water, and a dry vertex's water
  lies within WATER_TILT of the water's height there, so that the surface tilts but a little toward a bank.
  A wet vertex with no dry neighbour lies on the bed. A dry vertex keeps the land's height, and its water lies
  below its ground.

  The water's height and the ground's at a wet vertex are in whole quarters, so that, as with the water, two
  planes either side of a vertex never come within quemap's NORMAL_EPSILON of each other.
  """
  from terrainfu.water import RESOLUTION
  import numpy as np

  plan, q = terrain.plan, Fraction(RESOLUTION)
  places, links = {}, {}
  for child in terrain.children.values():
    for n in range(len(child.ys)):
      for m in range(len(child.xs)):
        places.setdefault(child.corner(m, n)[:2], []).append((child, n, m))
    for triangle in child.triangles():
      for a, b in zip(triangle, triangle[1:] + triangle[:1]):
        links.setdefault(a[:2], set()).add(b[:2])
        links.setdefault(b[:2], set()).add(a[:2])
  if not places:
    return

  # the blue along every edge, a metre or so apart, and where it crosses the painted edge, as fractions of
  # the way from the edge's first end
  edges = sorted({tuple(sorted((a, b))) for a, ends in links.items() for b in ends})
  steps = np.linspace(0.0, 1.0, 65)
  first, last = np.array([e[0] for e in edges], dtype=float), np.array([e[1] for e in edges], dtype=float)
  points = first[:, None, :] + (last - first)[:, None, :] * steps[None, :, None]
  blue = plan.blue_along(points.reshape(-1, 2)).reshape(len(edges), len(steps))
  above = blue > plan.threshold
  crossings = {}
  for e, (row, wet) in enumerate(zip(blue, above)):
    k = np.nonzero(wet[1:] != wet[:-1])[0]
    if len(k):
      crossings[edges[e]] = steps[k] + (plan.threshold - row[k]) / (row[k + 1] - row[k]) * steps[1]

  def along(a, b):
    """Where the painted edge crosses the edge from a to b, as fractions of the way from a."""
    if a <= b:
      return list(crossings.get((a, b), ()))
    return [1.0 - t for t in reversed(crossings.get((b, a), ()))]

  vertices = sorted(places)
  painted = plan.blue_along(np.array(vertices, dtype=float)) > plan.threshold
  # a seam keeps its height, and a pin lies on a larger edge, so neither is wet, nor a shore
  fixed = terrain.seams | set(terrain.pins)
  inside = {p for p, i in zip(vertices, painted) if i and p not in fixed}
  wet = set(inside)
  for a, b in edges:
    if a in inside or b in inside or a in fixed or b in fixed or (a, b) not in crossings:
      continue
    cuts = crossings[(a, b)]
    wet.add(a if cuts[0] <= 1.0 - cuts[-1] else b)

  natural = {p: (floor(height(*p) + 0.5) if p not in fixed else places[p][0][0].zs[places[p][0][1]]
                 [places[p][0][2]]) for p in places}
  level = {p: Fraction(plan.level_at(*p)) for p in places}
  quarter = lambda v: Fraction(floor(Fraction(v) / q)) * q
  ground = {p: natural[p] for p in places if p not in wet}
  water = {p: min(level[p], quarter(ground[p])) for p in ground}

  # each edge from a wet vertex to a dry one, and where on it the shore belongs: from inside the river, where
  # the river's edge first crosses it; from outside, where the river that it crosses ends, or at the vertex
  shores = {}
  for p in wet:
    water[p] = level[p]
    for c in links[p]:
      if c not in wet and c not in terrain.pins:
        cuts = along(p, c)
        target = (cuts[0] if p in inside else cuts[-1]) if cuts else 0.0
        shores[(p, c)] = (target, ((c[0] - p[0]) ** 2 + (c[1] - p[1]) ** 2) ** 0.5)
  for p in wet:
    if not any((p, c) in shores for c in links[p]):
      bed = plan.bed_at(*p)
      ground[p] = min(natural[p], quarter(min(bed, float(level[p] - q)) if bed < float("inf") else level[p] - q))

  # the shore crosses an edge at depth / (depth + the dry end's height above its water), so it is placed by
  # the wet end's depth, from a quarter to WATER_DEEPEST, and by the dry end's water, within WATER_TILT of
  # the water's height there and a quarter below its ground; each is chosen in turn for the other, a few times
  wet_ends, dry_ends = {}, {}
  for (p, c), shore in shores.items():
    wet_ends.setdefault(p, []).append((c, shore))
    dry_ends.setdefault(c, []).append((p, shore))
  depth = {p: float(q) * 4 for p in wet_ends}
  rise = {c: float(ground[c] - water[c]) for c in dry_ends}
  choices = {}
  for p in wet_ends:
    choices[p] = np.arange(1, max(1, int(min(level[p] - terrain.base - 1, WATER_DEEPEST) / q)) + 1) * float(q)
  for c in dry_ends:
    low, high = level[c] - WATER_TILT, min(level[c] + WATER_TILT, ground[c] - q)
    heights = np.arange(-floor(-low / q), floor(high / q) + 1) * float(q) if low <= high else \
      np.array([float(ground[c] - q)])
    choices[c] = float(ground[c]) - heights

  def error(reach, target, length):
    return (length * (reach - target)) ** 2

  for _ in range(4):
    for p, ends in wet_ends.items():
      d = choices[p]
      depth[p] = float(d[np.argmin(sum(error(d / (d + rise[c]), *shore) for c, shore in ends))])
    for c, ends in dry_ends.items():
      r = choices[c]
      rise[c] = float(r[np.argmin(sum(error(depth[p] / (depth[p] + r), *shore) for p, shore in ends))])
  for p in wet_ends:
    ground[p] = level[p] - Fraction(depth[p])
  for c in dry_ends:
    water[c] = ground[c] - Fraction(rise[c])

  for p, z in ground.items():
    z = int(z) if Fraction(z).denominator == 1 else Fraction(z)
    for child, n, m in places[p]:
      child.zs[n][m] = z
  if min(ground.values()) <= terrain.base:
    raise TerrainError("the water carves the ground down to the base; the base must be lower")
  terrain.water, terrain.wet = water, wet


def coord(v) -> str:
  """A coordinate as the map writes it: a whole number plain, a fraction as the nearest decimal."""
  if isinstance(v, Fraction) and v.denominator != 1:
    return repr(float(v))
  return str(int(v)) if isinstance(v, Fraction) else str(v)


def prism(top, base: int, texture: str, axes: str) -> Brush:
  """The brush under a surface triangle, counterclockwise from above: vertical sides down to a flat base.

  The top takes `texture`, projected straight down along `axes`, so that it runs on unbroken from cell to
  cell.
  """
  a, b, c = top
  under = [(p[0], p[1], base) for p in top]
  normal = cross3(sub3(b, a), sub3(c, a))
  faces = [Face(normal, dot3(normal, a), list(top), (a, c, b)),
           Face((0, 0, -1), -base, under, tuple(under))]
  for k in range(3):
    p, q = top[k], top[(k + 1) % 3]
    n = (q[1] - p[1], p[0] - q[0], 0)
    # a fractional corner is not written, since the vertical face stands on the integer line below it
    triple = (p, q, under[k]) if all(isinstance(z, int) for z in (p[2], q[2])) else \
      (under[k], under[(k + 1) % 3], (p[0], p[1], base - 1))
    faces.append(Face(n, dot3(n, p), [p, q, under[(k + 1) % 3], under[k]], triple))

  lines = [face_line(f) for f in faces]
  pts = " ".join("( " + " ".join(coord(v) for v in p) + " )" for p in faces[0].triple)
  lines[0] = f"{pts} {texture} {axes}"
  return Brush(lines, list(top) + under, faces)


def texture_axes(terrain: Terrain, scale: float = SCALE, span=None) -> str:
  """The Valve 220 axes, shifts and scales that project the top's texture straight down.

  With `span`, the texture's size in pixels, one copy of it is stretched over the whole terrain: its
  first texel's corner lies at the terrain's north-west corner, where a heightmap's first pixel lies, and
  its last at the south-east corner. Otherwise it tiles at `scale`, from the origin.
  """
  if span is None:
    if scale <= 0:
      raise TerrainError("texture scale must be positive")
    return f"[ 1 0 0 0 ] [ 0 -1 0 0 ] 0 {scale:g} {scale:g}"
  if span[0] <= 0 or span[1] <= 0:
    raise TerrainError("the texture's span must be a positive size in pixels")
  x0, x1, y0, y1 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1]
  sx, sy = (x1 - x0) / span[0], (y1 - y0) / span[1]
  g = lambda v: format(v, ".10g")
  return f"[ 1 0 0 {g(-x0 / sx)} ] [ 0 -1 0 {g(y1 / sy)} ] 0 {g(sx)} {g(sy)}"


def terrain_brushes(terrain: Terrain, texture: str, scale: float = SCALE, span=None) -> list:
  if not texture:
    raise TerrainError("the terrain needs a texture for its top")
  axes = texture_axes(terrain, scale, span)
  return [prism(t, terrain.base, texture, axes) for t in terrain.triangles()]


def water_brush(triangle, heights, texture: str, scale: float):
  """The brush of the water over a terrain triangle, or None if there is none to speak of.

  `heights` is the water's height over each of the triangle's corners. The water is what lies below the plane
  through those three heights and above the triangle's plane, within the triangle's vertical prism, and so
  is convex. Where the ground rises through the water, the two planes meet in the shoreline, which needs no
  face. The vertical faces stand on the triangle's own edges, and only where water stands on them, so that
  none is a sliver that quemap would clip away, and the top's corners stand over the triangle's: columns
  that share an edge share the water's edge over it exactly.
  """
  depth = [Fraction(w) - Fraction(p[2]) for w, p in zip(heights, triangle)]
  if max(depth) <= 0:
    return None

  # the wet part of the triangle, by Sutherland-Hodgman against a depth of zero, and its depth at each corner
  polygon = []
  for e in range(3):
    (sx, sy, _), (tx, ty, _) = triangle[e], triangle[(e + 1) % 3]
    ds, dt = depth[e], depth[(e + 1) % 3]
    if ds >= 0:
      polygon.append(((Fraction(sx), Fraction(sy)), ds))
    if (ds < 0 < dt) or (dt < 0 < ds):
      u = ds / (ds - dt)
      polygon.append(((sx + u * (tx - sx), sy + u * (ty - sy)), Fraction(0)))

  # the depth is linear over the triangle, so each triangle of a fan over the wet part holds its area times
  # the mean of its corners' depths
  (v0, d0), volume = polygon[0], 0
  for (v1, d1), (v2, d2) in zip(polygon[1:], polygon[2:]):
    volume += ((v1[0] - v0[0]) * (v2[1] - v0[1]) - (v2[0] - v0[0]) * (v1[1] - v0[1])) * (d0 + d1 + d2) / 6
  if volume < WATER_MIN_VOLUME:
    return None

  def face(points, axes):
    triple = " ".join("( " + " ".join(coord(v) for v in p) + " )" for p in points)
    return f"{triple} {texture} {axes} 0 {fmt(scale)} {fmt(scale)}"

  a, b, c = triangle
  top = [(p[0], p[1], w) for p, w in zip(triangle, heights)]
  flat = "[ 1 0 0 0 ] [ 0 -1 0 0 ]"
  lines = [face((top[0], top[2], top[1]), flat), face((a, b, c), flat)]
  for e in range(3):
    if max(depth[e], depth[(e + 1) % 3]) > 0:
      (px, py, _), (qx, qy, _) = triangle[e], triangle[(e + 1) % 3]
      u, v = axial_axes((qy - py, px - qx, 0))
      lines.append(face(((px, py, 0), (qx, qy, 0), (px, py, -1)), f"[ {u} 0 ] [ {v} 0 ]"))

  n = cross3(sub3(b, a), sub3(c, a))
  ground = lambda x, y: (dot3(n, a) - n[0] * x - n[1] * y) / n[2]
  points = []
  for (x, y), d in polygon:
    z = ground(x, y)
    points += [(x, y, z), (x, y, z + d)] if d else [(x, y, z)]
  return Brush(lines, points, [])


def water_brushes(terrain: Terrain, texture: str, scale: float = WATER_SCALE) -> list:
  """The brushes of the terrain's water: a column over each refined triangle where the water's height at a
  corner, as `lay_water` laid it, is above the ground.

  A corner takes the water's height at its vertex, the same for every triangle that shares it, so that their
  tops meet edge to edge in one surface.
  """
  if not texture:
    raise TerrainError("the water needs a texture")
  if scale <= 0:
    raise TerrainError("the water's texture scale must be positive")
  if terrain.plan is None:
    raise TerrainError("the terrain has no water to fill")

  brushes = []
  for _, child in sorted(terrain.children.items()):
    for triangle in child.triangles():
      brush = water_brush(triangle, [terrain.water[p[:2]] for p in triangle], texture, scale)
      if brush:
        brushes.append(brush)
  return brushes


def bevels(lines) -> int:
  """How many axial planes quemap adds to a brush of these face lines, one for each axis direction that no
  face of it faces."""
  axial = set()
  for plane in brush_planes(lines):
    for k in range(3):
      if abs(plane.normal[k]) == 1:
        axial.add((k, plane.normal[k] > 0))
  return 6 - len(axial)


def brush_budget(brushes) -> None:
  """Fails if the brushes, each a list of face lines, are more than quemap can hold, or have too many sides."""
  sides = sum(len(lines) + bevels(lines) for lines in brushes)
  if len(brushes) > MAX_BSP_BRUSHES or sides > MAX_BSP_BRUSH_SIDES:
    raise TerrainError(f"{len(brushes)} brushes of {sides} sides are more than quemap holds, {MAX_BSP_BRUSHES} brushes "
                       f"of {MAX_BSP_BRUSH_SIDES} sides, and the map's other brushes count too: refine fewer cells "
                       "(--water-refine, --water-margin) or use bigger ones (--cell), or with --tolerance, raise it, "
                       "or --finest, --shore, or narrow --shore-width")


def sky_box(terrain: Terrain, ceiling: int, wall: int = WALL) -> list:
  """The lines of the sky brushes around the terrain: four walls from its base, and a ceiling over them."""
  x0, x1, y0, y1, z0 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1], terrain.base
  if ceiling <= terrain.bounds()[1]:
    raise TerrainError("the sky box's ceiling must be above the terrain")
  if wall <= 0:
    raise TerrainError("the sky box's walls must be thicker than nothing")
  sky = (SKY,) * 6
  return [
    box_brush((x0 - wall, y0 - wall, ceiling), (x1 + wall, y1 + wall, ceiling + wall), sky, 1),
    box_brush((x0 - wall, y0 - wall, z0), (x0, y1 + wall, ceiling), sky, 1),
    box_brush((x1, y0 - wall, z0), (x1 + wall, y1 + wall, ceiling), sky, 1),
    box_brush((x0 - wall, y0 - wall, z0), (x1 + wall, y0, ceiling), sky, 1),
    box_brush((x0 - wall, y1, z0), (x1 + wall, y1 + wall, ceiling), sky, 1),
  ]


def terrain_map(terrain: Terrain, texture: str, scale: float, ceiling: int = None, wall: int = WALL,
                keys=(), span=None, water=()) -> list:
  """The map: a worldspawn with `keys`, the terrain's brushes, the sky box if there is a ceiling, then
  the `water` brushes, and a `block_size` for its bounds, unless `keys` gives one; and with the sky box, an
  info_null in its air, for quemap's flood to start from.

  The water comes last so that it leaves the others as they are."""
  brushes = [brush.lines for brush in terrain_brushes(terrain, texture, scale, span)]
  x0, x1, y0, y1 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1]
  mins = (x0, y0, terrain.base)
  maxs = (x1, y1, terrain.bounds()[1])
  if ceiling is not None:
    brushes += sky_box(terrain, ceiling, wall)
    mins, maxs = (x0 - wall, y0 - wall, terrain.base), (x1 + wall, y1 + wall, ceiling + wall)
  brushes += [brush.lines for brush in water]

  worldspawn = Entity({"classname": "worldspawn"}, brushes)
  for key, value in keys:
    if key == "classname":
      raise TerrainError("the worldspawn's classname is not a key to set")
    worldspawn.keys[key] = value
  worldspawn.keys.setdefault("block_size", str(block_size(mins, maxs)))
  if ceiling is None:
    return [worldspawn]
  air = (round((x0 + x1) / 2), round((y0 + y1) / 2), (terrain.bounds()[1] + ceiling) // 2)
  return [worldspawn, Entity({"classname": "info_null", "origin": " ".join(str(c) for c in air)})]


EPILOG = ("The heightmap covers --size, with its top row to +Y. Each grid cell is two triangular prisms; every "
          "face but the top is caulk. --water carves rivers and ponds into the terrain and fills them with water. Reading the heightmap needs Pillow; --water needs numpy, scipy and scikit-image too.")


def add_arguments(p):
  p.add_argument("heightmap", help="a grayscale image, 16 or 8 bit")
  p.add_argument("--size", type=int, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent, even")
  p.add_argument("--cell", type=int, default=128, help="the grid's spacing, adjusted to divide --size evenly (default 128)")
  p.add_argument("--z-range", type=int, nargs=2, default=(0, 128), metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white (default 0 128)")
  p.add_argument("--base", type=int, help=f"the z of the brushes' flat bottoms (default {DEPTH} below the --z-range MIN)")
  p.add_argument("--texture", required=True, help="the texture of the terrain's top, projected straight down")
  p.add_argument("--texture-scale", type=float, help=f"the texture's scale, tiling it (default {SCALE})")
  p.add_argument("--texture-span", type=int, nargs=2, metavar=("WIDTH", "HEIGHT"),
                 help="stretch one copy of the texture, of this size in pixels, over the whole terrain, its first "
                      "texel at the north-west corner, where the heightmap's first pixel lies")
  p.add_argument("--sky-box", type=int, metavar="CEILING",
                 help="enclose the terrain in sky walls from its base, under a sky ceiling at this z")
  p.add_argument("--wall", type=int, default=WALL, help=f"the sky box's thickness (default {WALL})")
  p.add_argument("--water", metavar="IMAGE",
                 help="carve rivers and ponds into the terrain wherever this image's blue channel exceeds "
                      "--water-threshold, as a terrain map's does for rivers, and fill them with water; it "
                      "covers --size as the heightmap does")
  p.add_argument("--water-texture", help="the texture of every face of the water, a material that makes it water")
  p.add_argument("--water-texture-scale", type=float, default=WATER_SCALE,
                 help=f"the water texture's scale (default {WATER_SCALE:.4f}, so that 256 pixels span 6.5 m)")
  p.add_argument("--water-threshold", type=float, default=0.5, help="the blue, from 0 to 1, above which there is water (default 0.5)")
  p.add_argument("--water-streams", action="store_true",
                 help="hold a river narrower than 40 m on a fall of 0.12 or more to the ground that touches it, where its water would lie a dozen "
                      "metres under the hillside (default: plan it as every river is)")
  p.add_argument("--water-depth", type=float, default=None, metavar="UNITS",
                 help="takes the water from the painting's layers, with nothing planned: its surface is the heightmap's where the terrain map is blue, in whole "
                      "quarters of a unit, and its bed lies this deep under it where the water is densest, less where its opacity is lower")
  p.add_argument("--water-depth-map", metavar="FILE", help="with --water-depth, the picture of the water's depth (`terrainfu xcf --water-depth` makes it), where --water's blue is the coverage "
                                                           "(default: the depth is --water's blue above its threshold)")
  p.add_argument("--water-river-depth", type=float, default=WATER_RIVER_DEPTH,
                 help=f"how far a river's bed lies below its water where the blue is densest, away from its shores "
                      f"(default {WATER_RIVER_DEPTH:g})")
  p.add_argument("--water-pond-depth", type=float, default=WATER_POND_DEPTH,
                 help=f"the same for a pond, a body of water not much longer than it is wide (default {WATER_POND_DEPTH:g})")
  p.add_argument("--water-freeboard", type=float, default=WATER_FREEBOARD,
                 help=f"how far the water lies below the lowest bank beside it (default {WATER_FREEBOARD:g})")
  p.add_argument("--water-max-below", type=float, default=WATER_MAX_BELOW,
                 help=f"how far a bed may lie under the lowest ground beside it before it is an error, as a canyon is "
                      f"(default {WATER_MAX_BELOW:g})")
  p.add_argument("--water-refine", type=int, default=WATER_REFINE,
                 help=f"how many finer cells across each cell the water touches is split into (default {WATER_REFINE})")
  p.add_argument("--water-margin", type=int, default=WATER_MARGIN,
                 help=f"how many cells more, all round the water's, are refined (default {WATER_MARGIN})")
  p.add_argument("--tolerance", type=float, metavar="UNITS",
                 help="lay each --cell as a quadtree whose leaves halve until the ground is within this of the "
                      "heightmap's everywhere, so that the brushes go where the ground changes fast; the water "
                      "refines to the finest leaves, and --water-refine is not used")
  p.add_argument("--finest", type=int, metavar="UNITS",
                 help="with --tolerance, the least a leaf halves to, a little more as the cell halves (default an "
                      "eighth of the cell); --water-margin counts leaves this size")
  p.add_argument("--shore", type=int, metavar="UNITS",
                 help="with --tolerance and --water, the least a leaf halves to along the water's painted edge, so "
                      "that the shoreline follows it (default --finest)")
  p.add_argument("--shore-width", type=float, metavar="UNITS",
                 help="how far either side of the painted edge the leaves halve to --shore (default twice --shore)")
  p.add_argument("--rail-footprint", metavar="PNG", help="with --tolerance, the mask of what grading moved (`terrainfu xcf --grade-rails` writes NAME-grade.png): "
                                                         "its pixels, and --rail-margin more all round, are the railway's zone, whose leaves halve until the ground is "
                                                         "within --rail-tolerance of the heightmap's, down to --rail-finest, so that the brushes carry a graded bed, "
                                                         "which the --tolerance would not (`terrainfu railgrade`)")
  p.add_argument("--quay", metavar="PNG", help="with --tolerance, the quay's mask (`terrainfu xcf` writes NAME-quay.png): the ground of it that a street's is painted over "
                                               "(three quarters opaque or more) is a zone, as a railway's footprint is, down to --rail-finest and within --rail-tolerance, "
                                               "so that the leaves lie fine along a basin's edge and it stands as a wall")
  p.add_argument("--quay-margin", type=float, default=2.0, metavar="UNITS", help="how far beyond the quay's ground the leaves are fine (default 2)")
  p.add_argument("--rail-margin", type=float, default=6.0, metavar="UNITS", help="how far beyond the grading's footprint the leaves are fine (default 6, a leaf)")
  p.add_argument("--rail-tolerance", type=float, default=0.5, metavar="UNITS", help="how far the ground may stray from the heightmap's along a railway (default 0.5)")
  p.add_argument("--rail-finest", type=int, default=6, metavar="UNITS", help="the least a leaf halves to along a railway (default 6, about half a bed)")
  p.add_argument("--key", nargs=2, action="append", default=[], metavar=("KEY", "VALUE"),
                 help="a worldspawn key, such as message, sky or fog_far; repeatable")
  p.add_argument("-o", "--output", help="output .map file; standard output if omitted")


def run(args) -> int:
  try:
    if args.texture_scale is not None and args.texture_span:
      raise TerrainError("a texture either tiles at a --texture-scale or spans the terrain, not both")
    if args.water_texture and not args.water:
      raise TerrainError("--water-texture needs --water, the image that says where the water lies")
    if args.water and not args.water_texture:
      raise TerrainError("--water needs a --water-texture")
    if args.tolerance is None and (args.finest, args.shore, args.shore_width) != (None, None, None):
      raise TerrainError("--finest, --shore and --shore-width shape a quadtree, which --tolerance lays")
    if args.rail_footprint and args.tolerance is None:
      raise TerrainError("--rail-footprint is a zone of the quadtree, which --tolerance lays")
    zones, zone_finest = None, None
    if args.rail_footprint:
      import numpy as np
      from PIL import Image
      Image.MAX_IMAGE_PIXELS = None
      try:
        mask = np.asarray(Image.open(args.rail_footprint).convert("L")) > 127
      except OSError as e:
        raise TerrainError(f"{args.rail_footprint}: {e}") from e
      zones = footprint_zones(mask, float(args.size[0]), args.rail_margin, args.rail_tolerance)
      zone_finest = args.rail_finest
    if args.quay:
      import numpy as np
      from PIL import Image
      Image.MAX_IMAGE_PIXELS = None
      if args.tolerance is None:
        raise TerrainError("--quay is a zone of the quadtree, which --tolerance lays")
      try:
        paved = np.asarray(Image.open(args.quay).convert("L")) >= 191
      except OSError as e:
        raise TerrainError(f"{args.quay}: {e}") from e
      zones = (zones or []) + footprint_zones(paved, float(args.size[0]), args.quay_margin, args.rail_tolerance)
      zone_finest = args.rail_finest if zone_finest is None else zone_finest
    spec = None
    if args.water:
      try:
        from terrainfu.water import WaterSpec, read_blue
      except ImportError as e:
        raise MapError(f"--water needs numpy, scipy and scikit-image: {e}") from e
      spec = WaterSpec(read_blue(args.water), args.water_threshold, args.water_depth or args.water_river_depth, args.water_pond_depth,
                       args.water_freeboard, args.water_max_below, getattr(args, "water_streams", False), layered=bool(args.water_depth),
                       depth_map=read_blue(args.water_depth_map) if args.water_depth_map else None)
    terrain = build_terrain(load_image(args.heightmap), args.size, args.cell, args.z_range, args.base, spec,
                            args.water_refine, args.water_margin, args.tolerance, args.finest, args.shore,
                            args.shore_width, zones=zones, zone_finest=zone_finest)
    scale = SCALE if args.texture_scale is None else args.texture_scale
    water = water_brushes(terrain, args.water_texture, args.water_texture_scale) if args.water else []
    entities = terrain_map(terrain, args.texture, scale, args.sky_box, args.wall, args.key, args.texture_span, water)
    if args.water:
      brush_budget(entities[0].brushes)
    write_map(entities, args.output)
  except (TerrainError, MapError, OSError) as e:
    print(f"terrainfu brushes: {e}", file=sys.stderr)
    return 1

  low, high = terrain.bounds()
  print(f"terrainfu brushes: {len(terrain.xs) - 1} x {len(terrain.ys) - 1} cells of about "
        f"{args.size[0] / (len(terrain.xs) - 1):g} x {args.size[1] / (len(terrain.ys) - 1):g} units, "
        f"{len(entities[0].brushes)} brushes{f' ({len(water)} of them water)' if water else ''}, "
        f"z {float(low):g} to {float(high):g} over a base at {terrain.base}, "
        f"block_size {entities[0].keys['block_size']}", file=sys.stderr)
  if terrain.quads:
    sizes = {}
    for leaves in terrain.quads.values():
      for leaf in leaves:
        sizes[leaf.xs[1] - leaf.xs[0]] = sizes.get(leaf.xs[1] - leaf.xs[0], 0) + 1
    print(f"terrainfu brushes: {sum(sizes.values())} leaves within {args.tolerance:g} of the heightmap, by their size: "
          + ", ".join(f"{count} of {size}" for size, count in sorted(sizes.items(), reverse=True)), file=sys.stderr)
  if terrain.plan and terrain.quads:
    print(f"terrainfu brushes: {len(terrain.children)} leaves for {len(terrain.plan.bodies)} bodies of water, "
          f"{len(terrain.pins)} of their vertices on larger leaves' edges", file=sys.stderr)
  elif terrain.plan:
    print(f"terrainfu brushes: {len(terrain.children)} cells refined {args.water_refine} ways for "
          f"{len(terrain.plan.bodies)} bodies of water", file=sys.stderr)
    for n, body in enumerate(terrain.plan.bodies, 1):
      print(f"terrainfu brushes: water {n}: {'river' if body.river else 'pond'}, {body.area:.0f} square units, "
            f"{body.length:.0f} long, {body.depth:g} deep, its water from {body.low:g} to {body.high:g}",
            file=sys.stderr)
  return 0

