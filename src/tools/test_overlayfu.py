import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  import scipy  # noqa: F401
  import skimage  # noqa: F401
  from PIL import Image
  import overlayfu
except ImportError:
  overlayfu = None


def valley(n=128):
  """Heights of a valley running west to east, its floor falling to the east edge, its sides gentle."""
  y, x = np.mgrid[0:n, 0:n] / (n - 1)
  return np.clip(0.6 * np.abs(y - 0.5) * 2 + 0.3 * (1 - x), 0, 1)


@unittest.skipUnless(overlayfu, "overlayfu needs numpy, scipy, scikit-image and Pillow")
class OverlayfuTest(unittest.TestCase):
  @classmethod
  def setUpClass(cls):
    cls.preset = overlayfu.PRESETS["farmland"]
    cls.rgb, cls.villages, cls.woods = overlayfu.overlay(valley(), (8000, 8000), (0, 200), 256, cls.preset, 7,
                                                         [(2000, 2500, 300)])

  def test_densities_fill_the_extent(self):
    self.assertEqual(self.rgb.shape, (256, 256, 3))
    self.assertGreaterEqual(self.rgb.min(), 0.0)
    self.assertLessEqual(self.rgb.max(), 1.0)

  def test_a_river_runs_down_the_valley_floor_to_the_edge(self):
    blue = self.rgb[..., 2]
    floor = blue[118:138, :]
    self.assertGreater(floor[:, -8:].max(), 0.5, "the river reaches the east edge")
    self.assertGreater((floor.max(axis=0) > 0.5).mean(), 0.4, "the river runs much of the way along the floor")
    self.assertLess(blue[:60].max(), 0.5, "no river runs high on the valley's side")

  def test_woods_stand_off_the_water_and_the_roads(self):
    green, wet, roads = self.rgb[..., 1], self.rgb[..., 2], self.rgb[..., 0]
    self.assertTrue(np.all(green[(wet > 0.5) | (roads > 0.5)] == 0))
    self.assertGreater((green > 0.5).mean(), 0.0)
    self.assertAlmostEqual(np.median(green[green < 0.5]), self.preset["lone_trees"], places=6)

  def test_a_wood_is_where_it_is_asked_for(self):
    self.assertEqual(self.woods[0], (2000, 2500, 300))
    # (2000, 2500) lies a quarter of the way from the east edge, and less than that from the north
    px, py = round((2000 + 4000) / 8000 * 255), round((4000 - 2500) / 8000 * 255)
    self.assertGreater(self.rgb[py, px, 1], 0.5)
    self.assertEqual(len(self.woods), self.preset["woods"] + 1)

  def test_roads_join_the_villages(self):
    self.assertGreaterEqual(len(self.villages), 2)
    roads = self.rgb[..., 0]
    for x, y in self.villages:
      px, py = round(x * 255 / 511), round(y * 255 / 511)
      self.assertGreater(roads[max(0, py - 2):py + 3, max(0, px - 2):px + 3].max(), 0.5)

  def test_main_writes_an_rgb_png(self):
    with tempfile.TemporaryDirectory() as d:
      heights, out = str(Path(d) / "heights.png"), str(Path(d) / "scenery.png")
      Image.fromarray(np.round(valley() * 65535).astype("<u2"), "I;16").save(heights)
      self.assertEqual(overlayfu.main([heights, out, "--size", "8000", "8000", "--z-range", "0", "200",
                                       "--pixels", "128", "--seed", "3"]), 0)
      self.assertEqual(Image.open(out).mode, "RGB")
      self.assertEqual(Image.open(out).size, (128, 128))
      self.assertEqual(overlayfu.main([str(Path(d) / "missing.png"), out, "--size", "8000", "8000",
                                       "--z-range", "0", "200"]), 1)


if __name__ == "__main__":
  unittest.main()
