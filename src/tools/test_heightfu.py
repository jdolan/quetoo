import tempfile
import unittest
from pathlib import Path

import heightfu

try:
  from PIL import Image
except ImportError:
  Image = None


class HeightfuTest(unittest.TestCase):
  def test_heights_span_0_to_1_and_follow_the_seed(self):
    preset = heightfu.PRESETS["farmland"]
    a = heightfu.heightmap(preset, 16224, 48, 1)
    self.assertEqual((len(a), len(a[0])), (48, 48))
    values = [h for row in a for h in row]
    self.assertEqual((min(values), max(values)), (0.0, 1.0))
    self.assertEqual(a, heightfu.heightmap(preset, 16224, 48, 1))
    self.assertNotEqual(a, heightfu.heightmap(preset, 16224, 48, 2))

  def test_flatten_levels_a_field_and_eases_back_to_the_land(self):
    preset = heightfu.PRESETS["farmland"]
    size, pixels = 4000.0, 81
    land = heightfu.heightmap(preset, size, pixels, 3)
    heights = [row[:] for row in land]
    # a field 1000 by 500 units, centred 500 east and 1000 north of the middle, easing back over 200
    heightfu.flatten(heights, size, (500.0, 1000.0, 1000.0, 500.0), 200.0)

    unit = (pixels - 1) / size

    def at(x, y):
      return heights[int(round((size / 2 - y) * unit))][int(round((x + size / 2) * unit))]

    level = at(500, 1000)
    for x in (0, 250, 750, 1000):
      for y in (750, 1000, 1250):
        self.assertAlmostEqual(at(x, y), level, places=9)
    # beyond the falloff the land is as it was; within it, between the two
    r, c = int(round((size / 2 - 1000) * unit)), int(round((1300 + size / 2) * unit))
    self.assertEqual(heights[r][c], land[r][c])
    self.assertNotEqual(land[r][c], level)
    with self.assertRaises(ValueError):
      heightfu.flatten(heights, size, (9000.0, 0.0, 10.0, 10.0), 200.0)

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_main_writes_a_16_bit_png(self):
    with tempfile.TemporaryDirectory() as d:
      path = str(Path(d) / "heights.png")
      self.assertEqual(heightfu.main([path, "--size", "4000", "--pixels", "32"]), 0)
      image = Image.open(path)
      self.assertEqual((image.mode, image.size), ("I;16", (32, 32)))
      self.assertEqual(image.getextrema(), (0, 65535))
      self.assertEqual(heightfu.main([path, "--size", "4000", "--pixels", "1"]), 1)


if __name__ == "__main__":
  unittest.main()
