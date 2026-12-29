"""Tests for terrainfu railshift: a railway's line moved sideways to where its earthworks are least."""

import json
import math
import os
import tempfile
import unittest
from unittest import mock

try:
  import numpy as np
  import scipy  # noqa: F401
  from terrainfu import railnet, railshift
except ImportError:
  np = railnet = None

SIZE = 3000.0
CELL = 10.0
N = int(SIZE / CELL) + 1
RANGE = (0.0, 200.0)


def ground(height):
  """A ground of SIZE units square, `height(x, y)` in units, whose heights the track is read from exactly."""
  cols = np.arange(N) * CELL - SIZE / 2
  x, y = np.meshgrid(cols, -cols)
  heights = (np.vectorize(height)(x, y) / (RANGE[1] - RANGE[0])).astype(np.float32)
  terrain = np.zeros((N, N, 3), dtype=np.float32)
  g = railnet.Ground(terrain, heights, np.zeros((N, N), dtype=np.float32), SIZE, RANGE, CELL, exact=True)
  g.terrain = terrain
  g.keep_off()
  return g


def spur(x, y):
  """A ridge across x = 0, 100 up with a gap in it at y = 40: 17 high on a line along y = 0, and 4 on one along y = 40."""
  return 100.0 + 30.0 * math.exp(-(x / 120.0) ** 2) * (1.0 - 0.9 * math.exp(-((y - 40.0) / 35.0) ** 2))


@unittest.skipIf(railnet is None, "numpy and scipy are needed")
class RailshiftTest(unittest.TestCase):

  line = np.array([[-700.0, 0.0], [700.0, 0.0]])

  def moved(self, height=spur, **kwargs):
    g = ground(height)
    with mock.patch.object(railshift, "PENALTIES", (0.1,)), mock.patch.object(railshift, "ROUNDS", 3), mock.patch.object(railshift, "SWEEPS", 4), \
         mock.patch.object(railshift, "PEAKS", 2), mock.patch.object(railshift, "WIDTHS", (150.0, 300.0)):
      return g, railshift.shift_line(g, self.line, **kwargs)

  def test_a_line_over_a_spur_moves_to_its_gap_and_its_earthworks_are_less(self):
    g, (path, before, after) = self.moved()
    self.assertLess(after[0], before[0] - 3.0, (before, after))
    self.assertLess(after[1], before[1])
    # it passed 40 units from where it was drawn, at the ridge
    near = path[np.abs(path[:, 0]) < 40.0]
    self.assertGreater(float(near[:, 1].mean()), 15.0)
    self.assertLessEqual(float(np.abs(path[:, 1]).max()), railshift.REACH + 1e-6)

  def test_the_ends_move_no_farther_than_the_reach_and_no_curve_is_tighter_than_the_radius(self):
    g, (path, before, after) = self.moved()
    self.assertLessEqual(float(np.hypot(*(path[0] - (-700.0, 0.0)))), railshift.REACH + 1e-6)
    self.assertLessEqual(float(np.hypot(*(path[-1] - (700.0, 0.0)))), railshift.REACH + 1e-6)
    self.assertAlmostEqual(float(path[0][0]), -700.0, delta=0.5)  # across the line, along its normal
    self.assertGreaterEqual(float(railnet.radii(path).min()), railnet.MIN_RADIUS * 0.95)

  def test_with_an_end_taper_the_ends_stay_where_they_are(self):
    with mock.patch.object(railshift, "END_TAPER", 200.0):
      g, (path, before, after) = self.moved()
    self.assertEqual(tuple(np.round(path[0], 3)), (-700.0, 0.0))
    self.assertEqual(tuple(np.round(path[-1], 3)), (700.0, 0.0))

  def test_on_built_ground_a_line_moves_only_a_little(self):
    g, (path, before, after) = self.moved(built=lambda pts: np.ones(len(pts), dtype=bool), built_reach=10.0)
    self.assertLessEqual(float(np.abs(path[:, 1]).max()), 12.0)

  def test_where_the_ground_is_open_the_line_moves_the_full_reach_and_where_it_is_built_it_does_not(self):
    # built beyond 300 units either side of the ridge, open about it
    g, (path, before, after) = self.moved(built=lambda pts: np.abs(np.asarray(pts)[:, 0]) > 300.0, built_reach=10.0)
    near = path[np.abs(path[:, 0]) < 40.0]
    self.assertGreater(float(near[:, 1].mean()), 15.0, "it reached the gap in the open")
    far = path[np.abs(path[:, 0]) > 320.0]
    self.assertLessEqual(float(np.abs(far[:, 1]).max()), 12.0, "and stayed within a little of where it was on the built ground")

  def test_a_mask_of_the_built_ground_is_read_from_a_png(self):
    from PIL import Image
    with tempfile.TemporaryDirectory() as folder:
      mask = np.zeros((11, 11), np.uint8)
      mask[5, 5] = 255  # the middle pixel, at the middle of the map
      Image.fromarray(mask, "L").save(os.path.join(folder, "city.png"))
      built = railshift.built_ground(os.path.join(folder, "city.png"), 100.0)  # 10 units a pixel
      self.assertEqual(built([[0.0, 0.0], [4.0, -4.0], [30.0, 0.0], [-100.0, 100.0]]).tolist(), [True, True, False, False])
      with self.assertRaises(railshift.ShiftError):
        railshift.built_ground(os.path.join(folder, "missing.png"), 100.0)

  def test_a_line_over_ground_that_serves_it_stays_put(self):
    g, (path, before, after) = self.moved(lambda x, y: 100.0 + 0.01 * x)
    self.assertLessEqual(after[0], before[0] + 1e-6)
    self.assertLess(float(np.abs(path[:, 1]).max()), 1.0)

  def test_a_line_keeps_off_the_ground_that_a_line_is_kept_off(self):
    g = ground(spur)
    g.forbidden[:, :] = False
    # a wall of water along the gap: the line cannot move to it
    cols = np.arange(N) * CELL - SIZE / 2
    rows_gap = np.flatnonzero(np.abs((SIZE / 2 - np.arange(N) * CELL) - 40.0) < 80.0)
    g.water[rows_gap, :] = True
    g.water[np.abs(SIZE / 2 - np.arange(N) * CELL) < 10.0, :] = False
    g.forbidden |= g.water
    with mock.patch.object(railshift, "PENALTIES", (0.1,)), mock.patch.object(railshift, "ROUNDS", 2), mock.patch.object(railshift, "SWEEPS", 2), \
         mock.patch.object(railshift, "PEAKS", 1), mock.patch.object(railshift, "WIDTHS", (150.0,)):
      path, before, after = railshift.shift_line(g, self.line)
    r = np.clip(np.round((SIZE / 2 - path[:, 1]) / CELL).astype(int), 0, N - 1)
    c = np.clip(np.round((path[:, 0] + SIZE / 2) / CELL).astype(int), 0, N - 1)
    self.assertFalse(g.water[r, c].any())

  def test_the_command_writes_the_lines_as_points(self):
    import argparse
    from PIL import Image
    with tempfile.TemporaryDirectory() as folder:
      z = np.vectorize(spur)(*np.meshgrid(np.arange(N) * CELL - SIZE / 2, -(np.arange(N) * CELL - SIZE / 2)))
      Image.fromarray(np.round(z / (RANGE[1] - RANGE[0]) * 65535).astype(np.uint16)).save(os.path.join(folder, "m-heightmap.png"))
      Image.fromarray(np.zeros((N, N, 3), np.uint8)).save(os.path.join(folder, "m-terrain.png"))
      Image.fromarray(np.zeros((N, N), np.uint8)).save(os.path.join(folder, "m-front.png"))
      lines, out = os.path.join(folder, "lines.json"), os.path.join(folder, "out.json")
      with open(lines, "w", encoding="utf-8") as f:
        f.write('// a line\n{"lines": [[[-700, 0], [700, 0]]]}\n')
      args = argparse.Namespace(name="m", lines=lines, images=folder, size=SIZE, z_range=RANGE, aerodromes=None, keep_off=[], village_spur=300.0,
                                cell=25.0, reach=railshift.REACH, radius=railnet.MIN_RADIUS, end_taper=0.0, city=None, built_reach=10.0, output=out)
      import contextlib
      import io
      with contextlib.redirect_stderr(io.StringIO()) as err, mock.patch.object(railshift, "PENALTIES", (0.1,)), mock.patch.object(railshift, "ROUNDS", 2), \
           mock.patch.object(railshift, "SWEEPS", 2), mock.patch.object(railshift, "PEAKS", 1), mock.patch.object(railshift, "WIDTHS", (150.0,)):
        self.assertEqual(railshift.run(args), 0, err.getvalue())
      with open(out, encoding="utf-8") as f:
        text = f.read()
      data = json.loads("".join(l for l in text.splitlines(True) if not l.startswith("//")))
      self.assertEqual(len(data["lines"]), 1)
      self.assertGreater(len(data["lines"][0]), 100)
      self.assertAlmostEqual(data["lines"][0][0][0], -700.0, delta=0.5)
      self.assertIn("railshift", text.splitlines()[0])
      # and the file is one that railnet --drawn reads
      from terrainfu import rails
      self.assertEqual(len(rails.read(out, SIZE)), 1)


if __name__ == "__main__":
  unittest.main()
