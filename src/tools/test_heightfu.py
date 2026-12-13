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
