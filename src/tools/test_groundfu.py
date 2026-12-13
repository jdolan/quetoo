import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  import scipy  # noqa: F401
  from PIL import Image
  import groundfu
except ImportError:
  groundfu = None


@unittest.skipUnless(groundfu, "groundfu needs numpy, scipy and Pillow")
class GroundfuTest(unittest.TestCase):
  @classmethod
  def setUpClass(cls):
    cls.preset = groundfu.PRESETS["farmland"]

  def colour(self, name):
    return np.array(self.preset[name]) / 255.0

  def test_fields_are_painted_from_the_crops(self):
    rgb = groundfu.ground(np.zeros((16, 16)), None, (4000, 4000), (0, 100), 128, self.preset, 1)
    self.assertEqual(rgb.shape, (128, 128, 3))
    crops = np.array([c for c, _ in self.preset["crops"]]) / 255.0
    lo, hi = crops.min(axis=0) * 0.8, crops.max(axis=0) * 1.2
    self.assertTrue(np.all((rgb >= lo) & (rgb <= hi)))
    # many fields and strips, not one colour
    self.assertGreater(len(np.unique(np.round(rgb.reshape(-1, 3) * 64), axis=0)), 20)
    self.assertTrue(np.array_equal(rgb, groundfu.ground(np.zeros((16, 16)), None, (4000, 4000), (0, 100), 128,
                                                        self.preset, 1)))

  def test_scenery_paints_woods_water_and_roads_where_its_texels_lie(self):
    scenery = np.zeros((65, 65, 3))
    scenery[:, :20, 1] = 1.0  # woods in the west
    scenery[:, 40:45, 2] = 1.0  # a river running north and south
    scenery[50:55, :, 0] = 1.0  # a road running east and west, in the south
    rgb = groundfu.ground(np.zeros((16, 16)), scenery, (6400, 6400), (0, 100), 128, self.preset, 2)
    # a texel's center at column c samples the scenery map at (c + 0.5) / 128 * 64
    np.testing.assert_allclose(rgb[10:40, 5:30].mean(axis=(0, 1)), self.colour("forest_floor"), atol=0.05)
    np.testing.assert_allclose(rgb[10:40, 84:86].mean(axis=(0, 1)), self.colour("water"), atol=0.01)
    np.testing.assert_allclose(rgb[102:108, 50:70].mean(axis=(0, 1)), self.colour("road"), atol=0.01)

  def test_the_steepest_slopes_are_bare(self):
    ramp = np.tile(np.linspace(0, 1, 16), (16, 1))
    steep = groundfu.ground(ramp, None, (1000, 1000), (0, 2000), 64, self.preset, 3)
    flat = groundfu.ground(ramp, None, (1000, 1000), (0, 10), 64, self.preset, 3)
    chalk = self.colour("chalk")
    self.assertLess(np.abs(steep - chalk).mean(), np.abs(flat - chalk).mean() * 0.5)

  def test_main_writes_a_jpeg(self):
    with tempfile.TemporaryDirectory() as d:
      heights, scenery, out = (str(Path(d) / n) for n in ("heights.png", "scenery.png", "ground.jpg"))
      Image.fromarray(np.zeros((8, 8), dtype=np.uint8), "L").save(heights)
      Image.fromarray(np.zeros((8, 8, 3), dtype=np.uint8), "RGB").save(scenery)
      args = [heights, out, "--size", "2000", "2000", "--z-range", "0", "50", "--scenery", scenery]
      self.assertEqual(groundfu.main(args + ["--pixels", "64"]), 0)
      image = Image.open(out)
      self.assertEqual((image.format, image.size), ("JPEG", (64, 64)))
      self.assertEqual(groundfu.main(args + ["--pixels", "8"]), 1)


if __name__ == "__main__":
  unittest.main()
