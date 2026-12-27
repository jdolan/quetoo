"""Tests for blockfu: a town's street blocks, one brush to a block."""

import math
import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  from PIL import Image
  import scipy  # noqa: F401
  import blockfu
except ImportError:
  blockfu = None

import mapfile


def ground_map():
  """A flat ground 400 across, its top at 10, under a worldspawn."""
  world = mapfile.Entity({"classname": "worldspawn"})
  world.brushes = [mapfile.box_brush((-200, -200, 0), (200, 200, 10), ["test/ground"] * 6, 1.0)]
  return [world]


def town():
  """A city 300 across, quartered by two streets that cross in its middle, painted at 2 units a pixel."""
  terrain = np.zeros((201, 201, 3), np.uint8)
  terrain[97:104, :, 0] = 255
  terrain[:, 97:104, 0] = 255
  city = np.zeros((201, 201), bool)
  city[25:176, 25:176] = True
  return terrain, city


@unittest.skipUnless(blockfu, "blockfu needs numpy, Pillow and scipy")
class BlockTest(unittest.TestCase):

  def stand(self):
    entities = ground_map()
    terrain, city = town()
    stood = blockfu.build(entities, terrain, city)
    brushes = [b for e in entities if e.classname == "func_wall" for b in e.brushes]
    return entities, stood, [mapfile.brush_vertices(mapfile.brush_planes(b)) for b in brushes]

  def test_each_quarter_between_the_streets_is_one_block(self):
    entities, stood, corners = self.stand()
    self.assertEqual(stood, 4)
    self.assertEqual(len(corners), 4)
    self.assertFalse(entities[0].brushes[1:], "none in the world")
    for c in corners:
      xs, ys, zs = ([p[k] for p in c] for k in range(3))
      self.assertFalse(min(xs) < 6 and max(xs) > -6, "off the street that runs north")
      self.assertFalse(min(ys) < 6 and max(ys) > -6, "off the street that runs east")
      self.assertAlmostEqual(min(zs), 9, places=3)
      self.assertTrue(18 <= max(zs) <= 23)

  def test_a_block_that_bends_is_cut_until_its_outlines_hold_little_else(self):
    rows, cols = np.nonzero(np.pad(np.ones((40, 8), bool), ((0, 0), (0, 32))) |
                            np.pad(np.ones((8, 40), bool), ((32, 0), (0, 0))))
    parts = blockfu.outlines(rows, cols)
    self.assertGreater(len(parts), 1)
    held = sum(abs(blockfu.area(p)) for p in parts)
    self.assertLess(held, len(rows) / blockfu.FILL)
    for p in parts:
      self.assertLessEqual(len(p), blockfu.CORNERS)

  def test_no_outline_holds_water_though_its_block_wraps_a_dock(self):
    wet = np.zeros((60, 60), bool)
    wet[0:40, 20:40] = True
    block = np.zeros((60, 60), bool)
    block[5:55, 5:55] = True
    rows, cols = np.nonzero(block & ~wet)
    self.assertTrue(any(blockfu.covers(wet, p) for p in blockfu.outlines(rows, cols)), "its outline alone holds the dock")
    parts = blockfu.outlines(rows, cols, wet=wet)
    self.assertFalse(any(blockfu.covers(wet, p) for p in parts))
    self.assertGreater(sum(abs(blockfu.area(p)) for p in parts), 0.7 * len(rows), "and the block is still there")

  def test_a_vault_is_one_solid_that_arches_from_its_sides_to_its_middle(self):
    entities = ground_map()
    terrain, city = town()
    mark = {"name": "shed", "at": [80, 80], "angle": 0, "parts": [{"vault": [30, 60], "z": [10, 25]}]}
    blockfu.build(entities, terrain, city, landmarks=[mark])
    shed = [c for c in (mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities
                        if e.classname == "func_wall" for b in e.brushes) if max(p[2] for p in c) > 30]
    self.assertEqual(len(shed), 1)
    corners = shed[0]
    self.assertAlmostEqual(max(p[2] for p in corners), 10 + 25, places=3)
    self.assertAlmostEqual(max(p[2] for p in corners if abs(p[0] - 80) > 14.9), 10 + 10, places=3, msg="its eaves")
    self.assertTrue(all(abs(p[0] - 80) < 1e-3 for p in corners if p[2] > 10 + 24.9), "its ridge is along the middle")

  def test_a_landmark_stands_on_the_ground_and_no_block_stands_on_it(self):
    entities = ground_map()
    terrain, city = town()
    mark = {"name": "tower", "at": [80, 80], "angle": 90, "parts": [
        {"box": [20, 10], "z": [0, 40]}, {"sides": 4, "radius": [8, 0], "z": [40, 60]}]}
    blockfu.build(entities, terrain, city, landmarks=[mark])
    solids = [mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities if e.classname == "func_wall"
              for b in e.brushes]
    tall = [c for c in solids if max(p[2] for p in c) > 30]
    self.assertEqual(len(tall), 2)
    box, spire = sorted(tall, key=lambda c: max(p[2] for p in c))
    self.assertEqual(len(box), 8)
    self.assertEqual(len({tuple(round(v, 3) for v in p) for p in spire}), 5, "a point")
    self.assertAlmostEqual(max(p[2] for p in box), 50, places=3)
    self.assertAlmostEqual(max(p[0] for p in box) - min(p[0] for p in box), 10, places=3, msg="turned")
    for c in solids:
      if c not in tall:
        self.assertFalse(min(p[0] for p in c) < 85 and max(p[0] for p in c) > 75 and
                         min(p[1] for p in c) < 90 and max(p[1] for p in c) > 70, "no block on it")

  def test_a_hidden_block_is_solid_wears_nothing_and_is_on_the_chart(self):
    from terrainfu.chart import block_building
    entities = ground_map()
    terrain, city = town()
    blockfu.build(entities, terrain, city, hide=[(0, 0, 200, 200)])
    brushes = [b for e in entities if e.classname == "func_wall" for b in e.brushes]
    hidden = [b for b in brushes if all(f" {mapfile.CAULK} " in line for line in b)]
    self.assertEqual((len(brushes), len(hidden)), (4, 1))
    self.assertEqual(block_building(hidden[0])[0], "block")

  def test_the_chart_reads_each_block_as_a_building(self):
    from terrainfu.chart import block_building
    brush = blockfu.block([(0, 0), (30, 40), (22, 46), (-8, 6)], 0, 12, __import__("random").Random(1))
    name, x, y, z, yaw, (length, depth) = block_building(brush)
    self.assertEqual(name, "block")
    self.assertAlmostEqual(x, 11, places=2)
    self.assertAlmostEqual(y, 23, places=2)
    self.assertAlmostEqual(length, 50, places=2)
    self.assertAlmostEqual(depth, 10, places=2)

  def test_the_chart_reads_a_round_landmark(self):
    from terrainfu.chart import terrace_building
    mark = {"name": "drum", "at": [0, 0], "parts": [{"sides": 16, "radius": [20, 20], "z": [0, 30]}]}
    brushes, _ = blockfu.landmark(mark, __import__("sceneryfu").Ground(ground_map()), __import__("random").Random(1))
    name, x, y, z, yaw, (length, depth) = terrace_building(brushes[0])
    self.assertEqual(name, "landmark")
    self.assertAlmostEqual(x, 0, places=1)
    self.assertAlmostEqual(length, 40, delta=2)

  def test_a_road_across_water_is_a_deck_above_it(self):
    entities = ground_map()
    terrain, city = town()
    city[:] = False
    terrain[:, 140:160, 2] = 255  # a river, which the street that runs east crosses
    blockfu.build(entities, terrain, city, bridges=True)
    decks = [mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities if e.classname == "func_wall"
             for b in e.brushes]
    self.assertEqual(len(decks), 1)
    xs, ys, zs = ([p[k] for p in decks[0]] for k in range(3))
    self.assertAlmostEqual(min(xs), 79, delta=2)
    self.assertAlmostEqual(max(xs), 119, delta=2)
    self.assertLess(max(ys) - min(ys), 20)
    self.assertAlmostEqual(max(zs), 10 + blockfu.DECK[0], places=3)

  def test_no_deck_is_laid_where_a_landmark_is_the_bridge(self):
    terrain, city = town()
    terrain[:, 60:81, 2] = 255  # a river that the road which runs east crosses, from x -80 to -40
    decks = {}
    for name, parts in (("a road alone", []), ("a landmark on it", [{"box": [60, 30], "z": [9, 12]}])):
      entities = ground_map()
      blockfu.build(entities, terrain, city, landmarks=[{"name": "bridge", "at": [-60, 0], "parts": parts}] if parts
                    else [], bridges=True)
      solids = [mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities if e.classname == "func_wall"
                for b in e.brushes]
      decks[name] = [c for c in solids if abs(max(p[2] for p in c) - (10 + blockfu.DECK[0])) < 1e-3]
    self.assertEqual(len(decks["a road alone"]), 1)
    self.assertEqual(len(decks["a landmark on it"]), 0)

  def test_the_chart_draws_a_towns_blocks_true_to_size(self):
    from terrainfu.chart import blocks_of
    canvas = type("Canvas", (), {"pixels": 100, "mpp": 1.0, "px": lambda self, x, y: (x + 50, 50 - y)})()
    built = [("block", 0, 0, 0, 0, (20, 10))]
    self.assertAlmostEqual(float(blocks_of(canvas, built, 1.0).sum()), 200, delta=20)
    self.assertAlmostEqual(float(blocks_of(canvas, built).sum()), 200 * 2.2 ** 2, delta=60)

  def test_cutting_corners_only_shrinks(self):
    ring = [(math.cos(a), math.sin(a)) for a in np.linspace(0, 2 * math.pi, 20, endpoint=False)]
    cut = blockfu.fewer(ring, 8, 0)
    self.assertEqual(len(cut), 8)
    self.assertTrue(set(cut) <= set(ring))
    self.assertLess(blockfu.area(cut), blockfu.area(ring))

  def test_the_roofs_are_painted_for_summer_and_winter_with_their_normal_maps(self):
    with tempfile.TemporaryDirectory() as directory:
      blockfu.paint(str(Path(directory) / "roofs.jpg"))
      for name in ("roofs", "roofs_norm", "roofs-winter", "roofs-winter_norm"):
        with Image.open(Path(directory) / f"{name}.jpg") as image:
          self.assertEqual(image.size, (blockfu.PIXELS,) * 2)


if __name__ == "__main__":
  unittest.main()
