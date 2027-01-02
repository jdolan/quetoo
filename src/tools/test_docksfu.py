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

  def test_only_the_dock_water_counts_and_the_landmarks_and_the_west_are_kept_clear(self):
    import numpy as np
    terrain = np.zeros((401, 401, 3), np.uint8)  # 4000 m square, 10 m a pixel
    terrain[190:210, :, 2] = 255  # a river across it, its middle at y = 0
    terrain[20:30, 300:330, 2] = 255  # a lake, far east and north of the river, that a park names
    terrain[300:320, 300:340, 2] = 255  # a basin, east of the bridge
    config = {"min_area": 1000, "near": 150, "east_of": -1500, "bridge": -1000, "park": 200, "margins": {"default": 100},
              "parks": [[1150.0, 1750.0]], "landmarks": [["Keep", [500.0, -400.0]]]}
    distance, _, _, works = docksfu.dock_class(terrain, 4000.0, config)
    self.assertLess(distance[200, 300], 1.0)  # the river
    self.assertLess(distance[310, 320], 1.0)  # the basin
    self.assertGreater(distance[25, 315], 500.0)  # the lake's water does not count: the river is the nearest
    self.assertGreater(distance[240, 250], 1e5)  # the landmark's ground, (500, -400)
    self.assertGreater(distance[100, 50], 1e5)  # west of the bridge, on the north bank: nothing
    self.assertLess(distance[260, 50], 1e5)  # on the south bank, single works
    self.assertEqual(works[260, 50], 1.0)
    self.assertEqual(works[100, 50], 0.0)
    self.assertEqual(works[260, 300], 0.0)  # east of the bridge, docks

if __name__ == "__main__":
  unittest.main()
