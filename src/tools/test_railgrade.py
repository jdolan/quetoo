"""Tests for terrainfu railgrade: a heightmap graded along a railway's track."""

import math
import os
import tempfile
import unittest

try:
  import numpy as np
  from PIL import Image
  import scipy  # noqa: F401
  from terrainfu import railgrade, railnet, rails
except ImportError:
  np = railgrade = None

SIZE = 2000.0  # the ground's extent, in units
N = 401  # its pixels: 5 units each
LOW, HIGH = 0.0, 400.0


def pixel(x, y):
  return (SIZE / 2 - y) * (N - 1) / SIZE, (x + SIZE / 2) * (N - 1) / SIZE


def ground(height):
  """A ground of N pixels square, `height(x, y)` in units at each pixel's middle, whose corner pixels lie on the corners of the terrain."""
  cols = np.arange(N) * SIZE / (N - 1) - SIZE / 2
  x, y = np.meshgrid(cols, -cols)
  return np.vectorize(height)(x, y).astype(np.float64)


def ridge(x, y):
  """A ridge across the line, 30 units high at x = 0, from ground that is 100 up."""
  return 100.0 + 30.0 * math.exp(-(x / 150.0) ** 2)


def straight(a=-900.0, b=900.0):
  return [np.array([[a, 0.0], [b, 0.0]])]


@unittest.skipIf(railgrade is None, "needs numpy, scipy and Pillow")
class ProfileTest(unittest.TestCase):

  def test_a_level_ground_is_its_own_profile(self):
    g = np.full(60, 100.0)
    self.assertTrue(np.allclose(railgrade.profile(g, 10.0), g, atol=1e-6))

  def test_a_profile_never_climbs_more_than_the_rule_over_a_step_nor_holds_a_mean_over_it(self):
    g = np.array([100.0 + 30.0 * math.exp(-((i - 90) * 10.0 / 150.0) ** 2) for i in range(181)])
    z = railgrade.profile(g, 10.0)
    aim = railnet.RULE_PEAK / 100.0 * railgrade.AIM
    self.assertLessEqual(float(np.abs(np.diff(z)).max()) / 10.0, aim + 1e-6)
    grades = railnet.window_grades(z, 10.0)
    self.assertLessEqual(float(np.abs(grades).mean()) * 100.0, railnet.RULE_MEAN * railgrade.AIM + 1e-6)
    self.assertLessEqual(float(np.abs(grades).max()) * 100.0, railnet.RULE_PEAK)
    # it begins and ends on the ground, and is cut through the ridge, which it cannot climb
    self.assertAlmostEqual(float(z[0]), 100.0, places=4)
    self.assertAlmostEqual(float(z[-1]), 100.0, places=4)
    self.assertLess(float(z[90]), float(g[90]) - 5.0)

  def test_the_profile_bends_no_faster_than_a_vertical_curve(self):
    g = np.array([100.0 + 30.0 * math.exp(-((i - 90) * 10.0 / 150.0) ** 2) for i in range(181)])
    z = railgrade.profile(g, 10.0)
    self.assertLessEqual(float(np.abs(np.diff(z, 2)).max()), 100.0 / railgrade.VERTICAL + 1e-6)

  def test_a_crossing_that_is_pinned_lies_on_the_ground(self):
    g = np.array([100.0 + 3.0 * math.sin(i / 8.0) for i in range(120)])
    free = railgrade.profile(g, 10.0)
    pinned = railgrade.profile(g, 10.0, (60,))
    self.assertAlmostEqual(float(pinned[60]), float(g[60]), places=5)
    self.assertGreater(abs(float(free[60]) - float(g[60])), 1e-4)

  def test_ends_that_are_too_far_apart_in_height_for_the_mean_are_an_error(self):
    g = np.linspace(100.0, 200.0, 120)  # 100 units up over 1.2 km, which is 8%
    with self.assertRaises(railgrade.GradeError):
      railgrade.profile(g, 10.0)


@unittest.skipIf(railgrade is None, "needs numpy, scipy and Pillow")
class GradeTest(unittest.TestCase):

  def graded(self, height=ridge, lines=None, roads=None):
    z = ground(height)
    out, footprint, report = railgrade.apply(z, SIZE, lines or straight(), roads)
    return z, out, footprint, report

  def test_a_ground_that_holds_the_rule_is_left_as_it_was(self):
    z, out, footprint, report = self.graded(lambda x, y: 100.0 + 0.01 * x)
    self.assertTrue(np.array_equal(out, z))
    self.assertFalse(footprint.any())
    self.assertEqual(report["lines"][0]["cut"], 0.0)

  def test_the_track_holds_the_rule_after_grading_and_the_report_says_what_it_did(self):
    z, out, footprint, report = self.graded()
    line = report["lines"][0]
    self.assertGreater(line["worst_before"], 10.0)
    self.assertLessEqual(line["worst_after"], railnet.RULE_PEAK)
    self.assertLessEqual(line["mean_after"], railnet.RULE_MEAN)
    self.assertGreater(line["cut"], 5.0)
    self.assertAlmostEqual(line["cut_at"][0], 0.0, delta=60.0)
    after = railgrade.verify(out, SIZE, straight())[0]
    self.assertLessEqual(after[0], railnet.RULE_PEAK)
    self.assertGreater(report["volume"][0], 0.0)

  def test_the_track_ends_on_the_ground_and_nothing_beyond_the_footprint_is_touched(self):
    z, out, footprint, report = self.graded()
    for x in (-900.0, 900.0):
      r, c = pixel(x, 0.0)
      self.assertAlmostEqual(float(out[int(round(r)), int(round(c))]), float(z[int(round(r)), int(round(c))]), places=4)
    self.assertTrue(np.array_equal(out[~footprint], z[~footprint]), "bit for bit")
    # the footprint is the pixels that changed, and the ring about them
    self.assertTrue(footprint[out != z].all())
    self.assertGreater(int(footprint.sum()), int((out != z).sum()))

  def test_the_bed_is_level_across_and_as_wide_as_the_texels_ask(self):
    z, out, footprint, report = self.graded()
    r, c = pixel(0.0, 0.0)
    r, c = int(round(r)), int(round(c))
    reach = max(railgrade.BED, SIZE / (N - 1))
    across = int(reach // (SIZE / (N - 1)))
    bed = out[r - across:r + across + 1, c]
    self.assertTrue(np.allclose(bed, bed[0], atol=1e-6), bed)
    self.assertAlmostEqual(report["bed"], reach)
    # and it is the track's height, as the profile says
    line = report["lines"][0]
    mid = len(line["levels"]) // 2
    self.assertAlmostEqual(float(bed[0]), float(line["levels"][mid]), delta=0.1)

  def test_the_slopes_are_no_steeper_than_earth_stands_and_there_are_no_walls(self):
    z, out, footprint, report = self.graded()
    texel = SIZE / (N - 1)
    run = np.abs(np.diff(out, axis=0)) / texel
    along = np.abs(np.diff(out, axis=1)) / texel
    # along the cutting's walls: 1 in 1.5, and a pixel's slope on the diagonal or between pixels a little more, never a wall
    self.assertLessEqual(float(run.max()), railgrade.SIDE * 1.05)
    self.assertLessEqual(float(along.max()), railgrade.SIDE * 1.05)

  def test_a_bank_is_laid_across_a_dip(self):
    def dip(x, y):
      return 100.0 - 20.0 * math.exp(-(x / 120.0) ** 2)
    z, out, footprint, report = self.graded(dip)
    line = report["lines"][0]
    self.assertGreater(line["bank"], 3.0)
    self.assertGreater(float((out - z).max()), 3.0, "a dip is filled")
    self.assertGreater(report["volume"][1], 5000.0)
    self.assertLessEqual(line["worst_after"], railnet.RULE_PEAK)

  def test_a_road_that_crosses_in_a_cutting_is_brought_to_the_track_over_a_ramp_that_a_lorry_can_climb(self):
    roads = np.zeros((N, N), dtype=bool)
    roads[:, N // 2 - 1:N // 2 + 2] = True  # a road along x = 0, across the line at its deepest cutting
    z, out, footprint, report = self.graded(roads=roads)
    line = report["lines"][0]
    self.assertEqual((line["crossings"], line["ramped"]), (1, 1))
    texel = SIZE / (N - 1)
    centre = int(N // 2)
    # the road's own ground, from the track outward: no step, and no grade over the ramp's which a lorry cannot climb
    road = out[:, centre]
    steepest = float(np.abs(np.diff(road[centre:centre + 90])).max()) / texel
    self.assertLessEqual(steepest, railgrade.ROAD_GRADE * 1.8 + 0.02, steepest)
    # and without the ramp it would have climbed the cutting's wall
    plain = railgrade.grade(ground(ridge), SIZE, straight(), None)[0][:, centre]
    self.assertGreater(float(np.abs(np.diff(plain[centre:centre + 90])).max()) / texel, 0.3)

  def test_a_road_that_runs_by_the_track_is_no_crossing(self):
    roads = np.zeros((N, N), dtype=bool)
    roads[N // 2 - 1:N // 2 + 2, :] = True  # along the line itself
    z, out, footprint, report = self.graded(roads=roads)
    self.assertEqual(report["lines"][0]["crossings"], 0)

  def test_the_track_may_not_break_the_rule_after_grading(self):
    with self.assertRaises(railgrade.GradeError):
      railgrade.apply(ground(lambda x, y: 100.0 + 0.1 * x), SIZE, straight(), None)

  def test_blocks_of_roads_cover_any_pixel_they_touch(self):
    mask = np.zeros((8, 8), dtype=bool)
    mask[3, 5] = True
    small = railgrade.blocks(mask, 4)
    self.assertTrue(small[1, 2])
    self.assertEqual(int(small.sum()), 1)


@unittest.skipIf(railgrade is None, "needs numpy, scipy and Pillow")
class CommandTest(unittest.TestCase):

  def make(self, folder):
    z = ground(ridge)
    out = np.round((z - LOW) / (HIGH - LOW) * 65535).astype(np.uint16)
    Image.frombytes("I;16", (N, N), out.tobytes()).save(os.path.join(folder, "m-heightmap.png"))
    with open(os.path.join(folder, "_rails.ent"), "w", encoding="utf-8") as f:
      for k, (x, y) in enumerate(((-900.0, 0.0), (0.0, 0.0), (900.0, 0.0))):
        f.write('{\n"classname" "path_corner"\n"targetname" "a%d"\n%s"origin" "%g %g 100"\n}\n' % (k, '"target" "a%d"\n' % (k + 1) if k < 2 else "", x, y))
    return out

  def test_the_command_writes_the_graded_heightmap_and_its_footprint(self):
    import terrainfu
    with tempfile.TemporaryDirectory() as folder:
      before = self.make(folder)
      args = ["railgrade", os.path.join(folder, "m-heightmap.png"), os.path.join(folder, "_rails.ent"), os.path.join(folder, "out.png"),
              "--size", str(SIZE), "--z-range", str(LOW), str(HIGH), "--footprint", os.path.join(folder, "fp.png")]
      self.assertEqual(terrainfu.main(args), 0)
      after = np.asarray(Image.open(os.path.join(folder, "out.png")).convert("I"))
      footprint = np.asarray(Image.open(os.path.join(folder, "fp.png"))) > 0
      self.assertEqual(after.shape, before.shape)
      self.assertTrue(np.array_equal(after[~footprint], before[~footprint]))
      self.assertTrue((after != before).any())

  def test_a_track_that_cannot_be_graded_is_an_error_and_writes_nothing(self):
    import terrainfu
    with tempfile.TemporaryDirectory() as folder:
      self.make(folder)
      steep = np.round((ground(lambda x, y: 100.0 + 0.1 * x) - LOW) / (HIGH - LOW) * 65535).astype(np.uint16)
      Image.frombytes("I;16", (N, N), steep.tobytes()).save(os.path.join(folder, "m-heightmap.png"))
      args = ["railgrade", os.path.join(folder, "m-heightmap.png"), os.path.join(folder, "_rails.ent"), os.path.join(folder, "out.png"),
              "--size", str(SIZE), "--z-range", str(LOW), str(HIGH)]
      self.assertEqual(terrainfu.main(args), 1)
      self.assertFalse(os.path.exists(os.path.join(folder, "out.png")))


if __name__ == "__main__":
  unittest.main()
