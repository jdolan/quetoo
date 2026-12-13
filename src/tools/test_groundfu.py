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
    rgb, crops_height, masks = groundfu.ground(np.zeros((16, 16)), None, (4000, 4000), (0, 100), 128, self.preset, 1)
    self.assertEqual(rgb.shape, (128, 128, 3))
    self.assertEqual(crops_height.shape, (128, 128))
    self.assertIsNone(masks)
    heights = [h for _, _, h in self.preset["crops"]]
    self.assertTrue(np.all((crops_height >= min(heights)) & (crops_height <= max(heights))))
    crops = np.array([c for c, _, _ in self.preset["crops"]]) / 255.0
    lo, hi = crops.min(axis=0) * 0.8, crops.max(axis=0) * 1.2
    self.assertTrue(np.all((rgb >= lo) & (rgb <= hi)))
    # many fields and strips, not one colour
    self.assertGreater(len(np.unique(np.round(rgb.reshape(-1, 3) * 64), axis=0)), 20)
    self.assertTrue(np.array_equal(rgb, groundfu.ground(np.zeros((16, 16)), None, (4000, 4000), (0, 100), 128,
                                                        self.preset, 1)[0]))

  def test_scenery_paints_woods_water_and_roads_where_its_texels_lie(self):
    scenery = np.zeros((65, 65, 3))
    scenery[:, :20, 1] = 1.0  # woods in the west
    scenery[:, 40:45, 2] = 1.0  # a river running north and south
    scenery[50:55, :, 0] = 1.0  # a road running east and west, in the south
    rgb, _, _ = groundfu.ground(np.zeros((16, 16)), scenery, (6400, 6400), (0, 100), 128, self.preset, 2)
    # a texel's center at column c samples the scenery map at (c + 0.5) / 128 * 64
    np.testing.assert_allclose(rgb[10:40, 5:30].mean(axis=(0, 1)), self.colour("forest_floor"), atol=0.05)
    np.testing.assert_allclose(rgb[10:40, 84:86].mean(axis=(0, 1)), self.colour("water"), atol=0.01)
    np.testing.assert_allclose(rgb[102:108, 50:70].mean(axis=(0, 1)), self.colour("road"), atol=0.01)

  def test_the_steepest_slopes_are_bare(self):
    ramp = np.tile(np.linspace(0, 1, 16), (16, 1))
    steep, _, _ = groundfu.ground(ramp, None, (1000, 1000), (0, 2000), 64, self.preset, 3)
    flat, _, _ = groundfu.ground(ramp, None, (1000, 1000), (0, 10), 64, self.preset, 3)
    chalk = self.colour("chalk")
    self.assertLess(np.abs(steep - chalk).mean(), np.abs(flat - chalk).mean() * 0.5)

  def test_relief_raises_the_woods_and_shines_the_water(self):
    scenery = np.zeros((65, 65, 3))
    scenery[:, :20, 1] = 1.0  # woods in the west
    scenery[:, 40:45, 2] = 1.0  # a river running north and south
    _, crops, masks = groundfu.ground(np.zeros((16, 16)), scenery, (6400, 6400), (0, 100), 128, self.preset, 4)
    normal, specular = groundfu.relief(np.zeros((16, 16)), crops, masks, (6400, 6400), (0, 100), 184.0, 128,
                                       self.preset, 4)
    self.assertEqual((normal.shape, specular.shape), ((128, 128, 3), (128, 128, 3)))
    n = normal * 2 - 1
    np.testing.assert_allclose(np.linalg.norm(n, axis=2), 1.0, atol=1e-5)
    self.assertTrue(np.all(n[..., 2] > 0))
    # the woods' east edge, at column 40, falls away eastward, so its normals lean east there, red above
    # the middle, and nowhere else
    lean = n[20:100, 30:48, 0].mean(axis=0)
    self.assertIn(int(np.argmax(lean)) + 30, range(37, 41))
    self.assertGreater(lean.max(), 0.03)
    self.assertLess(np.abs(lean[:4]).max(), 0.005)
    shine = self.preset["shine"]
    self.assertAlmostEqual(float(specular[10:100, 84:86, 0].mean()), shine["water"], delta=0.05)
    self.assertAlmostEqual(float(specular[10:100, 10:30, 0].mean()), shine["woods"], delta=0.02)
    self.assertLess(specular[10:100, 60:70, 0].mean(), shine["roads"])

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

      maps = [str(Path(d) / n) for n in ("ground_norm.jpg", "ground_spec.jpg")]
      self.assertEqual(groundfu.main(args + ["--pixels", "64", "--normalmap", maps[0], "--specularmap", maps[1]]), 0)
      for path in maps:
        self.assertEqual(Image.open(path).size, (64, 64))


if __name__ == "__main__":
  unittest.main()
