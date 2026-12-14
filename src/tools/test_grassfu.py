import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  import scipy  # noqa: F401
  from PIL import Image
  import grassfu
except ImportError:
  grassfu = None


@unittest.skipUnless(grassfu, "grassfu needs numpy, scipy and Pillow")
class GrassfuTest(unittest.TestCase):
  def test_fields_are_what_roads_woods_and_rivers_leave(self):
    scenery = np.zeros((64, 64, 3))
    scenery[:, 10, 0] = 1.0  # a road
    scenery[30:40, 30:40, 1] = 1.0  # a wood
    scenery[:, 55, 2] = 1.0  # a river
    scenery[..., 1] = np.maximum(scenery[..., 1], 3 / 255)  # lone trees between the woods

    density = grassfu.fields(scenery, 1)

    self.assertGreater(density[5, 30], 0.99, "open field is grass")
    self.assertLess(density[20, 10], 0.1, "a road is not")
    self.assertLess(density[35, 35], 0.1, "a wood is not")
    self.assertLess(density[20, 55], 0.1, "a river is not")
    self.assertLess(density[20, 11], 0.5, "its margin is kept clear")
    self.assertGreater(density[20, 20], 0.99, "lone trees are not woods")

  def test_grey_is_neutral_averages_the_brightness_and_keeps_the_alpha(self):
    yellow = np.zeros((4, 4, 4))
    yellow[..., :3] = (0.4, 0.4, 0.2)
    yellow[..., 3] = 1.0
    yellow[0, 0, 3] = 0.0

    out = grassfu.grey(yellow, 0.5)

    self.assertTrue(np.array_equal(out[..., 3], yellow[..., 3]))
    self.assertTrue(np.array_equal(out[..., 0], out[..., 1]) and np.array_equal(out[..., 1], out[..., 2]), "neutral")
    self.assertAlmostEqual(out[2, 2, 0], 0.5, places=6)
    self.assertEqual(out[0, 0, 0], out[1, 1, 0], "the grey is spread under a transparent pixel")

  def test_card_is_two_crossed_quads_with_both_windings(self):
    obj = grassfu.card_obj("mapobjects/grass/grass1/grass1", 0.4)
    self.assertEqual(sum(1 for line in obj.splitlines() if line.startswith("f ")), 8)
    self.assertEqual(sum(1 for line in obj.splitlines() if line.startswith("v ")), 8)
    self.assertIn("v 0.200000 0.400000 0.000000", obj)
    self.assertIn("usemtl mapobjects/grass/grass1/grass1", obj)

  def test_pack_writes_three_models(self):
    with tempfile.TemporaryDirectory() as tmp:
      source, output = Path(tmp) / "pack", Path(tmp) / "out"
      for name in grassfu.SETS:
        (source / name).mkdir(parents=True)
        Image.fromarray(np.full((8, 8, 4), 128, np.uint8), "RGBA").save(source / name / "diffus.tga")

      written = grassfu.pack(source, output, 0.4, 1.1, 0.4)

      self.assertEqual(len(written), 3)
      for n in (1, 2, 3):
        for ext in ("obj", "mat", "png"):
          self.assertTrue((output / f"grass{n}" / f"grass{n}.{ext}").is_file())

  def test_pack_names_what_is_missing(self):
    with tempfile.TemporaryDirectory() as tmp:
      with self.assertRaises(grassfu.GrassError):
        grassfu.pack(tmp, Path(tmp) / "out", 0.4, 1.1, 0.4)


if __name__ == "__main__":
  unittest.main()
