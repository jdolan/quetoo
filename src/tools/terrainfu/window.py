"""A window of a picture: the rectangle of texels that one worker paints, a tile and the halo about it that its filters reach into.

The painter's formulas are written for a picture `pixels` square, from the terrain's north-west corner. A `Window` says which rows and columns of
that picture an array holds, so that the same formulas run on a part of it and give there what they would give on the whole, to the last texel
that no filter's border reaches: a tile's halo is wider than the chain of filters that lead to a texel.

Random detail has two kinds. A coarse lattice is drawn from a generator, in order, and is small: it is the same wherever it is sampled. A detail that
is a texel's own (grain, the finest crowns) is drawn from the texel's place alone, `keyed_normal`, so that no tile and no number of workers moves it.
"""

import weakref

import numpy as np

KEY_BLOCK = 64  # the texels of a keyed detail are drawn in blocks this wide, each from a stream of its own


class Window:
  """Rows `r0` to `r1` and columns `c0` to `c1` of a picture `pixels` square. `inner` is the part of it that is the tile's own: the window's rows
  and columns less the halo, as slices of the window's arrays."""

  def __init__(self, pixels: int, rows=None, cols=None, halo: int = 0):
    self.pixels = pixels
    self.r0, self.r1 = (0, pixels) if rows is None else rows
    self.c0, self.c1 = (0, pixels) if cols is None else cols
    self.halo = halo
    self.whole = (self.r0, self.r1, self.c0, self.c1) == (0, pixels, 0, pixels)

  @staticmethod
  def around(pixels: int, rows, cols, halo: int):
    """The window of the tile `rows` by `cols` and `halo` texels about it, cut off at the picture's edges, and where the tile lies in it."""
    win = Window(pixels, (max(0, rows[0] - halo), min(pixels, rows[1] + halo)), (max(0, cols[0] - halo), min(pixels, cols[1] + halo)), halo)
    win.tile = (rows, cols)
    return win

  @property
  def shape(self):
    return (self.r1 - self.r0, self.c1 - self.c0)

  @property
  def inner(self):
    if self.whole:
      return slice(None), slice(None)
    (a, b), (c, d) = self.tile
    return slice(a - self.r0, b - self.r0), slice(c - self.c0, d - self.c0)

  def rows(self):
    return np.arange(self.r0, self.r1)

  def cols(self):
    return np.arange(self.c0, self.c1)

  def xs(self, size: float):
    """The world's x at the centres of the window's columns, as float32."""
    return (-size / 2 + (self.cols() + 0.5) / self.pixels * size).astype(np.float32)

  def ys(self, size: float):
    """The world's y at the centres of the window's rows, as float32: rows run from the north."""
    return (size / 2 - (self.rows() + 0.5) / self.pixels * size).astype(np.float32)

  def of(self, array):
    """The window's part of an array of the whole picture."""
    return array[self.r0:self.r1, self.c0:self.c1]

  def key(self):
    return (self.pixels, self.r0, self.r1, self.c0, self.c1)


class Wrapped:
  """The rows `rows` and columns `cols` of a picture `pixels` square, which may run past its edges: they wrap, as a field that is drawn to wrap does. It stands where
  a `Window` does, for a lattice's samples."""

  whole = False

  def __init__(self, pixels: int, r0: int, r1: int, c0: int, c1: int):
    self.pixels, self.r0, self.r1, self.c0, self.c1 = pixels, r0, r1, c0, c1

  @property
  def shape(self):
    return (self.r1 - self.r0, self.c1 - self.c0)

  def rows(self):
    return np.arange(self.r0, self.r1) % self.pixels

  def cols(self):
    return np.arange(self.c0, self.c1) % self.pixels

  def key(self):
    return ("wrapped", self.pixels, self.r0, self.r1, self.c0, self.c1)


def keyed_normal(words, win: Window, dtype=np.float32):
  """Standard normal numbers at the window's texels, each from its place in the picture and the `words` that name the detail, alone: the same
  texel has the same number in any window. They are drawn in blocks of `KEY_BLOCK` texels square, each block from a stream of its own."""
  if isinstance(win, Wrapped):
    return _keyed_wrapped(words, win, dtype)
  out = np.empty(win.shape, dtype=dtype)
  b = KEY_BLOCK
  for br in range(win.r0 // b, -(-win.r1 // b)):
    for bc in range(win.c0 // b, -(-win.c1 // b)):
      block = np.random.Generator(np.random.PCG64(np.random.SeedSequence(list(words), spawn_key=(br, bc)))).standard_normal((b, b), dtype=np.float32)
      r0, r1 = max(win.r0, br * b), min(win.r1, br * b + b)
      c0, c1 = max(win.c0, bc * b), min(win.c1, bc * b + b)
      out[r0 - win.r0:r1 - win.r0, c0 - win.c0:c1 - win.c0] = block[r0 - br * b:r1 - br * b, c0 - bc * b:c1 - bc * b]
  return out


def _runs(index):
  """The runs of consecutive numbers in `index`, as (position in it, first, last+1)."""
  cuts = np.flatnonzero(np.diff(index) != 1) + 1
  starts = np.concatenate(([0], cuts))
  stops = np.concatenate((cuts, [len(index)]))
  return [(int(a), int(index[a]), int(index[b - 1]) + 1) for a, b in zip(starts, stops)]


def _keyed_wrapped(words, win, dtype):
  """`keyed_normal` at the rows and columns of a `Wrapped` window: each run of them that lies in the picture's own, a window of its own."""
  out = np.empty(win.shape, dtype=dtype)
  for i, r0, r1 in _runs(win.rows()):
    for j, c0, c1 in _runs(win.cols()):
      out[i:i + r1 - r0, j:j + c1 - c0] = keyed_normal(words, Window(win.pixels, (r0, r1), (c0, c1)), dtype)
  return out


MEMO = {}  # what the seasons of one tile share: geometry made once for the four, and let go with the tile


def remembered(key, make):
  """`make()`, once for `key` while the memo stands (the worker clears it between tiles), and a copy of it for each who asks: the caller changes what it has."""
  hit = MEMO.get(key)
  if hit is None:
    hit = MEMO[key] = make()
  return _copy(hit)


def remembered_of(image, key, make):
  """`remembered`, for what is made of `image`, by `key` and the array itself. An address is not enough to name an array by: that of a temporary one is
  another's as soon as it is freed, so the memo holds a weak reference, and what it made counts only while that is still `image`."""
  key = ("of", id(image)) + key
  hit = MEMO.get(key)
  if hit is None or hit[0]() is not image:
    hit = MEMO[key] = (weakref.ref(image), make())
  return _copy(hit[1])


def _copy(value):
  if isinstance(value, tuple):
    return tuple(_copy(v) for v in value)
  return value.copy() if isinstance(value, np.ndarray) else value
