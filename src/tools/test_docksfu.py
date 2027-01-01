import math
import unittest

import docksfu


class DocksTest(unittest.TestCase):
  def test_a_building_faces_the_water(self):
    # the model's front is toward its y's minus: turned by `way`, its front points to (wx, wy)
    for wx, wy in ((0.0, 1.0), (1.0, 0.0), (-1.0, 0.0), (0.0, -1.0), (0.6, 0.8)):
      way, _ = docksfu.turn_of(wx, wy)
      front = (math.sin(way), -math.cos(way))  # the model's -y, turned
      self.assertAlmostEqual(front[0], wx, places=6)
      self.assertAlmostEqual(front[1], wy, places=6)

  def test_the_set_is_named_in_pairs_and_fits_the_list(self):
    names = docksfu.model_names()
    self.assertEqual(len(names), len(set(names)))
    self.assertEqual(len(names), 2 * len(docksfu.models()))
    self.assertTrue(all(len(n) < 64 for n in names))


if __name__ == "__main__":
  unittest.main()
