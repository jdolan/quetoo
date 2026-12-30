"""Where water runs on a ring's land, so that a river that leaves the map goes on along its valley floor and never climbs a hill.

A river that leaves the map by a border is carried on, in `ringlines`, along the heading that it leaves by. That is right over flat
land, and wrong over a survey's mountains, where the valley turns and the river must turn with it. `Valleys` reads the ring's heights, a
survey's, and finds the way the water goes over it: every cell's lower neighbour, and how much land drains through it. A river's valley floor
is then the way down from where it leaves the map, if the map is above it, and the way up the main stem, the branch that drains the most, if
the map is below it. Either never climbs the land that it runs through: it is the bed of its own valley.

The way down is the priority flood's (Barnes, Lehman and Mulla, 2014): the land is flooded from the world's border, the lowest cell first, and
each cell takes as its lower neighbour the cell that the flood came to it from. A basin that a survey holds (a lake's flat, a gap in a dam, a
bridge that the survey took for a wall) is filled, by a hundred thousandth of a unit a cell so that no flat is left whose water has no way to
turn, and the water runs out over its lowest rim. The land is read at `CELL` units, not at the survey's: the way of a river is a few hundred
units wide, and the survey's own noise is more than that.
"""

import heapq

CELL = 64.0
STEP = 25.0
SMOOTH = 160.0
SNAP = 240.0
RELAX = 700.0
EPSILON = 1e-5
NEIGHBOURS = ((-1, -1), (-1, 0), (-1, 1), (0, -1), (0, 1), (1, -1), (1, 0), (1, 1))


class Valleys:
  """The way water runs over a square of land `half` either way, from a heightmap of its heights in units, `pixels` square, rows from the north,
  with its corner pixels' centres on the square's corners, as the ring's PNG has them."""

  def __init__(self, heights, half: float, cell: float = CELL):
    import numpy as np
    pixels = heights.shape[0]
    self.half = half
    self.scale = 2.0 * half / (pixels - 1)          # units a pixel
    factor = max(1, int(round(cell / self.scale)))
    n = pixels // factor
    block = np.asarray(heights[:n * factor, :n * factor]).reshape(n, factor, n, factor).mean(axis=(1, 3), dtype=np.float64)
    self.n, self.factor = n, factor
    # the middle of cell k lies at the pixel k * factor + (factor - 1) / 2
    self.first = (factor - 1) / 2.0
    self.step = factor * self.scale                  # units a cell
    self.heights = block
    self.receiver, self.order = self.flood(block)
    self.drains = self.accumulate(self.receiver, self.order)

  @staticmethod
  def flood(z):
    """For each cell of `z` (an n by n array), the cell that it drains to (-1 for the border's, which drain out of the world), and the order that
    the flood visited them in, which is down the water's way: every cell after the one it drains to."""
    import numpy as np
    n = z.shape[0]
    flat = z.ravel().tolist()
    receiver = [-2] * (n * n)
    heap = []
    for k in range(n):
      for c in (k, (n - 1) * n + k, k * n, k * n + n - 1):
        if receiver[c] == -2:
          receiver[c] = -1
          heap.append((flat[c], c))
    heapq.heapify(heap)
    order = []
    pop, push = heapq.heappop, heapq.heappush
    while heap:
      level, c = pop(heap)
      order.append(c)
      r, col = divmod(c, n)
      for dr, dc in NEIGHBOURS:
        rr, cc = r + dr, col + dc
        if 0 <= rr < n and 0 <= cc < n:
          d = rr * n + cc
          if receiver[d] == -2:
            receiver[d] = c
            height = flat[d]
            push(heap, (height if height > level else level + EPSILON, d))
    return np.array(receiver, dtype=np.int64), np.array(order, dtype=np.int64)

  @staticmethod
  def accumulate(receiver, order):
    """How many cells drain through each, itself counted."""
    import numpy as np
    drains = np.ones(len(receiver), dtype=np.float64).tolist()
    r = receiver.tolist()
    for c in reversed(order.tolist()):
      if r[c] >= 0:
        drains[r[c]] += drains[c]
    return np.array(drains, dtype=np.float64)

  def height(self, x, y):
    """The land's height at points (arrays x, y), bilinear over the cells."""
    import numpy as np
    from scipy import ndimage
    col = ((np.asarray(x, dtype=np.float64) + self.half) / self.scale - self.first) / self.factor
    row = ((self.half - np.asarray(y, dtype=np.float64)) / self.scale - self.first) / self.factor
    return ndimage.map_coordinates(self.heights, [row, col], order=1, mode="nearest")

  def cell_of(self, x: float, y: float) -> int:
    """The cell that the point (x, y) lies in, clipped to the world's."""
    col = int(round(((x + self.half) / self.scale - self.first) / self.factor))
    row = int(round(((self.half - y) / self.scale - self.first) / self.factor))
    return min(max(row, 0), self.n - 1) * self.n + min(max(col, 0), self.n - 1)

  def centre(self, cells):
    """The points (x, y) that the cells' middles lie at."""
    import numpy as np
    cells = np.asarray(cells)
    row, col = cells // self.n, cells % self.n
    x = -self.half + (col * self.factor + self.first) * self.scale
    y = self.half - (row * self.factor + self.first) * self.scale
    return np.stack([x, y], axis=-1)

  def snap(self, x: float, y: float, radius: float = SNAP) -> int:
    """The cell of most drainage within `radius` units of the point: the river's own, not a bank's."""
    import numpy as np
    c = self.cell_of(x, y)
    r, col = divmod(c, self.n)
    k = int(radius / self.step) + 1
    r0, r1, c0, c1 = max(r - k, 0), min(r + k + 1, self.n), max(col - k, 0), min(col + k + 1, self.n)
    window = self.drains.reshape(self.n, self.n)[r0:r1, c0:c1]
    rows, cols = np.mgrid[r0:r1, c0:c1]
    near = np.hypot((rows - r) * self.step, (cols - col) * self.step) <= radius + 0.5 * self.step
    best = np.where(near, window, -1.0)
    i = int(np.argmax(best))
    return int(rows.ravel()[i]) * self.n + int(cols.ravel()[i])

  def down(self, cell: int, limit: int) -> list:
    """The way down from `cell`: up to `limit` cells, to the world's border."""
    way = [cell]
    while len(way) < limit:
      r = int(self.receiver[way[-1]])
      if r < 0:
        break
      way.append(r)
    return way

  def up(self, cell: int, limit: int) -> list:
    """The way up from `cell` along the main stem: at each cell the neighbour that drains into it and drains the most, until none does."""
    way = [cell]
    n = self.n
    while len(way) < limit:
      r, col = divmod(way[-1], n)
      best, drain = -1, 0.0
      for dr, dc in NEIGHBOURS:
        rr, cc = r + dr, col + dc
        if 0 <= rr < n and 0 <= cc < n:
          d = rr * n + cc
          if self.receiver[d] == way[-1] and self.drains[d] > drain:
            best, drain = d, self.drains[d]
      if best < 0:
        break
      way.append(best)
    return way

  def follow(self, point, out, length: float, snap: float = SNAP, step: float = STEP, smooth: float = SMOOTH, relax: float = RELAX):
    """The valley floor of a river that leaves the map at `point`, going `out` (a unit vector) over the border: a path of points (x, y) `step` units
    apart that begins at `point` and goes on `length` units or as far as the valley goes, and whether the river flows out of the map along it.

    The path goes down from the cell of most drainage near `point` if that takes it out of the map, and up its main stem if it does not. It is
    smoothed over `smooth` units, and the river's own place at the border, which may be a few cells from the valley's, is laid over its first
    `relax` units, so that the river begins at `point` and settles into the valley."""
    import numpy as np
    from scipy import ndimage

    start = self.snap(point[0], point[1], snap)
    reach = int(length / self.step * 1.5) + 8
    trial = self.down(start, int(1500.0 / self.step) + 2)
    where = self.centre(trial)
    flows_out = len(trial) > 1 and float(np.dot(where[-1] - where[0], out)) > 0.0
    way = self.down(start, reach) if flows_out else self.up(start, reach)
    cells = self.centre(way)
    # resample at `step`, by the arc length along the cells' own path
    arc = np.concatenate([[0.0], np.cumsum(np.hypot(*np.diff(cells, axis=0).T))])
    if arc[-1] < step:
      cells = np.vstack([cells, cells[-1] + np.asarray(out) * step * 2.0])
      arc = np.concatenate([[0.0], np.cumsum(np.hypot(*np.diff(cells, axis=0).T))])
    s = np.arange(0.0, arc[-1], step)
    path = np.stack([np.interp(s, arc, cells[:, 0]), np.interp(s, arc, cells[:, 1])], axis=1)
    # the river begins at `point`: the offset from the valley's cell dies away
    shift = np.asarray(point, dtype=np.float64) - path[0]
    path = path + shift[None, :] * np.exp(-s / relax)[:, None]
    # smoothed, with the first point kept where it is: the path is mirrored through it
    lead = min(len(path) - 1, int(3.0 * smooth / step) + 1)
    pad = 2.0 * path[0][None, :] - path[lead:0:-1]
    wide = np.vstack([pad, path])
    wide = ndimage.gaussian_filter1d(wide, smooth / step, axis=0, mode="nearest")
    path = wide[len(pad):]
    path[0] = point
    return path, flows_out
