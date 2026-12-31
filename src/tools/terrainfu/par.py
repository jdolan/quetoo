"""Threads for the painter's heavy passes.

scipy.ndimage and numpy let go of Python's lock inside their loops, so a big image, cut into bands of rows, is filtered,
sampled and measured on every core at once. Where a pass looks no farther than a halo of rows, a band's rows are what the
whole image's would be there, to the last bit: a filter looks `truncate` sigmas either side, a spline sampler the same
coordinates, a maximum filter half its size. These take the same arguments as scipy's and give what it gives, on
more cores; an image of under a million texels, or a call made from inside a band's own work, is done on the thread
that asks, as scipy would do it.

`THREADS` is `TERRAINFU_THREADS`, or the cores up to 8: set it to 1 for the painter as it was.
"""

import os
import threading
from concurrent.futures import ThreadPoolExecutor

import numpy as np
from scipy import ndimage

THREADS = max(1, int(os.environ.get("TERRAINFU_THREADS", min(8, os.cpu_count() or 1))))
SMALL = 1 << 20  # an image of fewer texels than this is done on the thread that asks

_pool = None
_lock = threading.Lock()
_local = threading.local()


def _executor():
  global _pool
  with _lock:
    if _pool is None:
      _pool = ThreadPoolExecutor(THREADS, thread_name_prefix="terrainfu", initializer=_mark)
    return _pool


def _mark():
  _local.worker = True


def alone(texels: int = SMALL) -> bool:
  """Whether a pass over `texels` is done on the thread that asks: too few of them, one thread, or already in a band."""
  return THREADS < 2 or texels < SMALL or getattr(_local, "worker", False)


def together(*calls):
  """What each of `calls`, which take no arguments, gives, in order, the calls made at once, each on a thread of its own and the
  last on the thread that asks (scipy's distance transform does not cut into bands, as its filters do, but it lets go of
  Python's lock). One thread makes them in turn."""
  if THREADS < 2 or len(calls) < 2:
    return [call() for call in calls]
  with ThreadPoolExecutor(len(calls) - 1, thread_name_prefix="terrainfu-together") as pool:
    started = [pool.submit(call) for call in calls[:-1]]
    last = calls[-1]()
    return [f.result() for f in started] + [last]


def spans(n: int, minimum: int = 64, most: int = None):
  """`n` rows cut into bands, (lo, hi), about two to a thread, none under `minimum` rows and, if `most` is given, none over it:
  more of them, taken in turn, where a band's own arrays are large."""
  count = max(1, min(2 * THREADS, n // max(1, minimum)))
  if most:
    count = max(count, -(-n // most))
  step = -(-n // count)
  return [(lo, min(n, lo + step)) for lo in range(0, n, step)]


def each(n: int, work, texels: int, minimum: int = 64, most: int = None):
  """`work(lo, hi)` over bands of `n` rows, at once, and the results in order. `texels` is the size of the pass, to tell whether
  it is worth the threads."""
  bands = spans(n, minimum, most)
  if len(bands) < 2 or alone(texels):
    return [work(lo, hi) for lo, hi in bands]
  return list(_executor().map(lambda band: work(*band), bands))


def _plain(a) -> bool:
  return isinstance(a, np.ndarray) and a.ndim == 2 and a.dtype in (np.float32, np.float64)


def gaussian_filter(a, sigma, mode="reflect", truncate=4.0, **rest):
  """`scipy.ndimage.gaussian_filter`, in bands of rows with a halo of the filter's reach: for the modes whose border is the
  band's own where the band is the image's."""
  if rest or mode not in ("reflect", "nearest", "mirror") or not _plain(a) or alone(a.size):
    return ndimage.gaussian_filter(a, sigma, mode=mode, truncate=truncate, **rest)
  sigmas = tuple(sigma) if np.iterable(sigma) else (sigma, sigma)
  halo = int(truncate * sigmas[0] + 0.5) + 1
  out = np.empty_like(a)

  def work(lo, hi):
    a0, a1 = max(0, lo - halo), min(a.shape[0], hi + halo)
    out[lo:hi] = ndimage.gaussian_filter(a[a0:a1], sigmas, mode=mode, truncate=truncate)[lo - a0:hi - a0]

  each(a.shape[0], work, a.size, minimum=max(64, 4 * halo))
  return out


def maximum_filter(a, size, **rest):
  """`scipy.ndimage.maximum_filter` with a square window, in bands of rows with a halo of the window."""
  if rest or not isinstance(size, (int, np.integer)) or a.ndim != 2 or a.dtype not in (np.float32, np.float64, np.bool_) or alone(a.size):
    return ndimage.maximum_filter(a, size=size, **rest)
  halo = int(size) + 1
  out = np.empty_like(a)

  def work(lo, hi):
    a0, a1 = max(0, lo - halo), min(a.shape[0], hi + halo)
    out[lo:hi] = ndimage.maximum_filter(a[a0:a1], size=size)[lo - a0:hi - a0]

  each(a.shape[0], work, a.size, minimum=max(64, 4 * halo))
  return out


def _prefilter(image, order: int, mode: str):
  """The spline coefficients of `image` that `ndimage.map_coordinates` finds first, and how far, in texels, its coordinates are
  moved into them: scipy pads the border of `nearest` by 12 texels, and filters the padded image."""
  if order < 2:
    return image, 0
  pad = 12 if mode == "nearest" else 0
  if pad:
    image = np.pad(image, pad, mode="edge")
  return spline_filter(image, order, mode), pad


def spline_filter(image, order: int, mode: str):
  """`ndimage.spline_filter(image, order=order, output=np.float64, mode=mode)`: it filters along each axis in turn, each line by itself, so
  the first pass is cut into bands of columns and the second into bands of rows, which each give what the lines would, to the last bit."""
  if not _plain(image) or alone(image.size):
    return ndimage.spline_filter(image, order=order, output=np.float64, mode=mode)
  out = np.empty(image.shape, dtype=np.float64)

  def columns(lo, hi):
    ndimage.spline_filter1d(image[:, lo:hi], order, axis=0, output=out[:, lo:hi], mode=mode)

  def rows(lo, hi):
    ndimage.spline_filter1d(out[lo:hi], order, axis=1, output=out[lo:hi], mode=mode)

  # each pass needs `each`'s bands of its own axis: `each` cuts `n` rows, and for the columns that is the image's width
  each(image.shape[1], columns, image.size, minimum=16)
  each(image.shape[0], rows, image.size)
  return out


CROP_MARGIN = {0: 2, 1: 2, 3: 24}  # the texels about a window that its spline sampling reads, by order
SAMPLED = ("nearest", "grid-wrap", "reflect", "mirror")  # the borders whose padding `_prefilter` knows; scipy does any other


def map_grid(image, rows, cols, order: int = 1, mode: str = "nearest"):
  """`ndimage.map_coordinates(image, np.meshgrid(rows, cols, indexing="ij"), order=order, mode=mode)`, the coordinates of each
  band made as it is sampled: `rows` and `cols` are the coordinates of the rows and columns, in `image`'s texels."""
  image = np.asarray(image)
  rows, cols = np.asarray(rows), np.asarray(cols)
  if image.ndim == 2 and mode == "nearest" and len(rows) and len(cols):
    # a window of the picture reads a part of the image alone: the spline of a part, with a margin wider than the filter's memory, is the image's
    # to a millionth, and costs what the part does
    margin = CROP_MARGIN.get(order, 2 * order + 2)
    h, w = image.shape
    r0, r1 = max(0, int(np.floor(rows.min())) - margin), min(h, int(np.ceil(rows.max())) + margin + 1)
    c0, c1 = max(0, int(np.floor(cols.min())) - margin), min(w, int(np.ceil(cols.max())) + margin + 1)
    if 2 * (r1 - r0) * (c1 - c0) < h * w:
      image, rows, cols = image[r0:r1, c0:c1], rows - r0, cols - c0
  if image.ndim != 2 or image.dtype not in (np.float32, np.float64) or mode not in SAMPLED:
    r, c = np.meshgrid(rows, cols, indexing="ij")
    return ndimage.map_coordinates(image, (r, c), order=order, mode=mode)
  coefficients, pad = _prefilter(image, order, mode)
  out = np.empty((len(rows), len(cols)), dtype=image.dtype)
  # scipy moves the coordinates into the padding in double, and so does this: single precision would lose a texel's millionth
  rows, cols = rows.astype(np.float64) + pad, cols.astype(np.float64) + pad

  def work(lo, hi):
    r, c = np.meshgrid(rows[lo:hi], cols, indexing="ij")
    ndimage.map_coordinates(coefficients, (r, c), output=out[lo:hi], order=order, mode=mode, prefilter=False)

  each(len(rows), work, out.size)
  return out


def map_coordinates(image, coordinates, order: int = 1, mode: str = "nearest"):
  """`ndimage.map_coordinates(image, coordinates, order=order, mode=mode)` for coordinates of two arrays of one shape, in bands."""
  image = np.asarray(image)
  if (image.ndim != 2 or image.dtype not in (np.float32, np.float64) or mode not in SAMPLED or len(coordinates) != 2 or coordinates[0].ndim != 2
          or coordinates[0].shape != coordinates[1].shape or alone(coordinates[0].size)):
    return ndimage.map_coordinates(image, coordinates, order=order, mode=mode)
  coefficients, pad = _prefilter(image, order, mode)
  r, c = coordinates
  out = np.empty(r.shape, dtype=image.dtype)

  def work(lo, hi):
    ndimage.map_coordinates(coefficients, (r[lo:hi].astype(np.float64) + pad, c[lo:hi].astype(np.float64) + pad),
                            output=out[lo:hi], order=order, mode=mode, prefilter=False)

  each(r.shape[0], work, r.size)
  return out


def lattice(coarse, pixels: int):
  """`ndimage.zoom(coarse, pixels / n, order=3, grid_mode=True, mode="grid-wrap")` for a coarse square lattice `n` across, `pixels`
  square: smooth noise from a few random numbers, bicubic and wrapping, sampled in bands."""
  coarse = np.asarray(coarse)
  n = coarse.shape[0]
  if coarse.shape != (n, n) or coarse.dtype not in (np.float32, np.float64) or alone(pixels * pixels):
    return ndimage.zoom(coarse, pixels / n, order=3, grid_mode=True, mode="grid-wrap")[:pixels, :pixels]
  at = (np.arange(pixels) + 0.5) / (pixels / n) - 0.5
  return map_grid(coarse, at, at, order=3, mode="grid-wrap")


def lattice_window(coarse, pixels: int, rows, cols):
  """`lattice(coarse, pixels)` at the picture's rows `rows` and columns `cols` alone (their indices, in the picture of `pixels` square): the part of the
  wrapping bicubic noise that a window holds, from the part of the lattice that it reads, with a margin that the spline's memory fits in."""
  coarse = np.asarray(coarse)
  n = coarse.shape[0]
  rows, cols = np.asarray(rows), np.asarray(cols)
  scale = pixels / n
  at_r, at_c = (rows + 0.5) / scale - 0.5, (cols + 0.5) / scale - 0.5
  margin = 24
  r_lo, r_hi = int(np.floor(at_r.min())) - margin, int(np.ceil(at_r.max())) + margin + 1
  c_lo, c_hi = int(np.floor(at_c.min())) - margin, int(np.ceil(at_c.max())) + margin + 1
  if r_hi - r_lo >= n and c_hi - c_lo >= n:
    return map_grid(coarse, at_r, at_c, order=3, mode="grid-wrap")
  part = coarse.take(np.arange(r_lo, r_hi), axis=0, mode="wrap").take(np.arange(c_lo, c_hi), axis=1, mode="wrap")
  return map_grid(part, at_r - r_lo, at_c - c_lo, order=3, mode="nearest")
