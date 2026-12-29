"""Tests for terrainfu.par: threads give what scipy gives, to the last bit, wherever it is the same pass in bands."""

import unittest
from unittest import mock

import numpy as np
from scipy import ndimage

from terrainfu import par


def image(h=1500, w=1100, dtype=np.float32, seed=1):
  return np.random.default_rng(seed).standard_normal((h, w)).astype(dtype)


class Bands(unittest.TestCase):
  def test_spans_cover_every_row_once_and_none_is_short(self):
    for n in (1, 63, 64, 100, 1000, 8192):
      bands = par.spans(n, 64)
      self.assertEqual(bands[0][0], 0)
      self.assertEqual(bands[-1][1], n)
      for (a, b), (c, d) in zip(bands, bands[1:]):
        self.assertEqual(b, c)
      self.assertTrue(all(hi > lo for lo, hi in bands))
      if len(bands) > 1:
        self.assertTrue(all(hi - lo >= 32 for lo, hi in bands[:-1]))

  def test_each_returns_results_in_order(self):
    got = par.each(1000, lambda lo, hi: (lo, hi), 1 << 22)
    self.assertEqual(got, par.spans(1000, 64))

  def test_a_small_pass_or_one_thread_is_done_here(self):
    here = []
    par.each(1000, lambda lo, hi: here.append(par._local.__dict__.get("worker", False)), 1000)
    self.assertEqual(here, [False] * len(par.spans(1000, 64)))
    with mock.patch.object(par, "THREADS", 1):
      self.assertTrue(par.alone(1 << 30))

  def test_a_pass_inside_a_band_does_not_wait_on_the_pool(self):
    """Every thread of the pool busy in a band that asks the pool for more would wait for ever: inside a band it is done there."""
    def outer(lo, hi):
      return par.gaussian_filter(image(1200, 1000), 2.0).shape
    self.assertEqual(par.each(64 * 16, outer, 1 << 22, minimum=64)[0], (1200, 1000))


class Filters(unittest.TestCase):
  def test_gaussian_filter_is_scipys_to_the_last_bit(self):
    a = image()
    for sigma in (0.5, 1.5, 6.0, (3.0, 7.0)):
      for mode in ("reflect", "nearest", "mirror"):
        np.testing.assert_array_equal(par.gaussian_filter(a, sigma, mode=mode), ndimage.gaussian_filter(a, sigma, mode=mode), f"{sigma} {mode}")

  def test_gaussian_filter_of_float64_and_a_wide_sigma(self):
    a = image(dtype=np.float64)
    np.testing.assert_array_equal(par.gaussian_filter(a, 40.0), ndimage.gaussian_filter(a, 40.0))

  def test_gaussian_filter_wrapping_or_small_is_scipys_whole(self):
    a = image()
    np.testing.assert_array_equal(par.gaussian_filter(a, 2.0, mode="wrap"), ndimage.gaussian_filter(a, 2.0, mode="wrap"))
    s = image(64, 64)
    np.testing.assert_array_equal(par.gaussian_filter(s, 2.0), ndimage.gaussian_filter(s, 2.0))

  def test_maximum_filter_is_scipys(self):
    a = image() > 1.5
    for size in (3, 7, 25):
      np.testing.assert_array_equal(par.maximum_filter(a, size), ndimage.maximum_filter(a, size=size))
    f = image()
    np.testing.assert_array_equal(par.maximum_filter(f, 9), ndimage.maximum_filter(f, size=9))


class Samplers(unittest.TestCase):
  def grid(self, src, order, mode, shape=(1400, 1300), dtype=np.float32):
    h, w = src.shape
    rows = ((np.arange(shape[0]) + 0.5) / shape[0] * (h - 1)).astype(dtype)
    cols = ((np.arange(shape[1]) + 0.5) / shape[1] * (w - 1)).astype(dtype)
    r, c = np.meshgrid(rows, cols, indexing="ij")
    return rows, cols, ndimage.map_coordinates(src, (r, c), order=order, mode=mode)

  def test_map_grid_is_map_coordinates_at_every_order_and_mode(self):
    for dtype in (np.float32, np.float64):
      src = image(300, 280, dtype)
      for order in (0, 1, 3):
        for mode in ("nearest", "grid-wrap", "reflect", "constant"):
          rows, cols, want = self.grid(src, order, mode)
          np.testing.assert_array_equal(par.map_grid(src, rows, cols, order, mode), want, f"{dtype.__name__} {order} {mode}")

  def test_map_coordinates_is_scipys(self):
    src = image(300, 280)
    rows, cols, want = self.grid(src, 1, "nearest")
    r, c = np.meshgrid(rows, cols, indexing="ij")
    np.testing.assert_array_equal(par.map_coordinates(src, (r, c), 1, "nearest"), want)
    rows, cols, want = self.grid(src, 3, "nearest")
    np.testing.assert_array_equal(par.map_coordinates(src, (r, c), 3, "nearest"), want)

  def test_the_lattice_is_zoom(self):
    rng = np.random.default_rng(5)
    for n, pixels in ((1500, 1100), (97, 1024), (40, 1536)):
      for dtype in (np.float64, np.float32):
        coarse = rng.standard_normal((n, n)).astype(dtype)
        want = ndimage.zoom(coarse, pixels / n, order=3, grid_mode=True, mode="grid-wrap")[:pixels, :pixels]
        # the same bicubic spline, its coordinates found as scipy finds them: to a part in 10^12 of the lattice's own scale
        np.testing.assert_allclose(par.lattice(coarse, pixels), want, rtol=0, atol=1e-9 if dtype == np.float64 else 2e-7, err_msg=f"{n} {pixels} {dtype.__name__}")

  def test_one_thread_is_the_same_numbers(self):
    a = image()
    with mock.patch.object(par, "THREADS", 1):
      np.testing.assert_array_equal(par.gaussian_filter(a, 3.0), ndimage.gaussian_filter(a, 3.0))


class Together(unittest.TestCase):
  def test_the_calls_give_their_results_in_order_each_on_its_own_thread_but_the_last(self):
    import threading
    seen = {}
    here = threading.get_ident()

    def make(k):
      def call():
        seen[k] = threading.get_ident()
        return k
      return call

    self.assertEqual(par.together(make(0), make(1), make(2)), [0, 1, 2])
    self.assertEqual(seen[2], here, "the last is made on the thread that asked")
    self.assertNotIn(here, [seen[0], seen[1]], "the others are made off it")
    with mock.patch.object(par, "THREADS", 1):
      seen.clear()
      self.assertEqual(par.together(make(0), make(1)), [0, 1])
      self.assertEqual(set(seen.values()), {here})

  def test_a_call_that_fails_is_raised(self):
    def fail():
      raise ValueError("no")
    with self.assertRaises(ValueError):
      par.together(fail, lambda: 1)

  def test_the_edge_distance_is_the_same_to_the_last_bit_on_threads_or_one(self):
    from terrainfu import ground
    rng = np.random.default_rng(5)
    density = ndimage.gaussian_filter(rng.random((1200, 1000)).astype(np.float32), 6.0)
    density = (density - density.min()) / (density.max() - density.min())
    got = ground.edge_distance(density, 2.5, float(np.median(density)))
    with mock.patch.object(par, "THREADS", 1):
      want = ground.edge_distance(density, 2.5, float(np.median(density)))
    np.testing.assert_array_equal(got, want)


if __name__ == "__main__":
  unittest.main()
