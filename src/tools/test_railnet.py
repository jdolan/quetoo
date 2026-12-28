import json
import math
import os
import tempfile
import unittest

import mapfile

try:
  import numpy as np
  import scipy  # noqa: F401
  from terrainfu import railnet
except ImportError:
  np = railnet = None

SIZE = 5000.0  # the terrain's extent, in units
CELL = 25.0
N = int(SIZE / CELL) + 1
RANGE = (0.0, 200.0)  # the heights that the heightmap's black and white stand for


def ground(height=None, water=None, front=None):
  """A ground of SIZE units square. `height(x, y)` is in units, `water(x, y)` and `front(x, y)` are true where there is some."""
  cols = np.arange(N) * CELL - SIZE / 2
  x, y = np.meshgrid(cols, -cols)
  heights = np.zeros((N, N), dtype=np.float32) if height is None else np.vectorize(height)(x, y) / (RANGE[1] - RANGE[0])
  terrain = np.zeros((N, N, 3), dtype=np.float32)
  if water is not None:
    terrain[..., 2] = np.vectorize(water)(x, y)
  mask = np.zeros((N, N), dtype=np.float32) if front is None else np.vectorize(front)(x, y).astype(np.float32)
  g = railnet.Ground(terrain, np.asarray(heights, dtype=np.float32), mask, SIZE, RANGE, CELL)
  g.terrain = terrain
  g.keep_off()
  return g


def line(points, **keys):
  return railnet.Line("a", 1, [tuple(p) for p in points], **keys)


@unittest.skipIf(railnet is None, "numpy and scipy are needed")
class RailnetTest(unittest.TestCase):
  def test_a_flat_line_is_straight_and_holds_the_rule(self):
    g = ground()
    route = railnet.lay_line(g, line([(-2200, 0), (1500, 0)], edge=0))
    self.assertAlmostEqual(route.length, 3700, delta=60)
    self.assertLess(route.worst, 0.01)
    self.assertEqual(railnet.breaks_rule(route), [])
    self.assertEqual(route.problems, [])

  def test_a_ridge_is_crossed_at_its_saddle(self):
    # a wall of 100 units across x = 0, but for a gap at y = 1500: the line goes through the gap, for the wall is steeper than any grade
    def height(x, y):
      return 100.0 * math.exp(-(x / 150.0) ** 2) * (1.0 - math.exp(-((y - 1500.0) / 500.0) ** 2))
    g = ground(height)
    route = railnet.lay_line(g, line([(-2200, 0), (2200, 0)], edge=0))
    near = [p for p in route.points if abs(p[0]) < 100]
    self.assertTrue(near)
    self.assertGreater(min(p[1] for p in near), 800)
    self.assertLess(route.worst, railnet.RULE_PEAK)

  def test_water_is_a_wall_and_the_line_goes_round(self):
    g = ground(water=lambda x, y: -1500 < y < 2500 and abs(x) < 100)
    route = railnet.lay_line(g, line([(-2200, 0), (2200, 0)], edge=0))
    # the nearer way round is south, past the water's end at y = -1500
    self.assertLess(min(p[1] for p in route.points), -1500)
    self.assertEqual(route.problems, [])

  def test_a_line_that_cannot_be_laid_says_how_far_it_got(self):
    g = ground(water=lambda x, y: abs(x) < 100)
    with self.assertRaises(railnet.RailnetError) as caught:
      railnet.lay_line(g, line([(-2200, 0), (2200, 0)], edge=0))
    self.assertIn("gets as far as", str(caught.exception))

  def test_an_end_outside_its_band_is_said(self):
    g = ground(front=lambda x, y: abs(x - 1800) < 100)
    with self.assertRaises(railnet.RailnetError) as caught:
      railnet.lay_line(g, line([(-2200, 0), (1000, 0)], edge=0, band=(1500.0, 20000.0)))
    self.assertIn("from the front", str(caught.exception))

  def test_a_line_keeps_off_the_edge_but_where_it_runs_off(self):
    g = ground()
    route = railnet.lay_line(g, line([(-2400, 0), (2400, 0)], edge=1500.0))
    self.assertEqual(route.problems, [])
    middle = [p for p in route.points if abs(p[0]) < 1000]
    self.assertTrue(middle)
    self.assertGreater(route.edge, 0.0)
    with self.assertRaises(railnet.RailnetError):
      railnet.lay_line(g, line([(-2000, 2000), (2000, 2000)], edge=1500.0))

  def test_the_rule(self):
    route = railnet.Route(line([(0, 0), (1, 1)]), length=5000.0, worst=3.9, mean=1.9, front_near=1600.0)
    self.assertEqual(railnet.breaks_rule(route), [])
    for change, words in (dict(worst=4.1), "worst grade"), (dict(mean=2.1), "mean grade"), (dict(length=2900.0), "km long"), \
            (dict(front_near=1000.0), "of the front"):
      broken = railnet.Route(line([(0, 0), (1, 1)]), **{**dict(length=5000.0, worst=3.9, mean=1.9, front_near=1600.0), **change})
      said = railnet.breaks_rule(broken)
      self.assertEqual(len(said), 1)
      self.assertIn(words, said[0])

  def test_corners_follow_the_line_a_chain_to_its_end(self):
    g = ground()
    route = railnet.lay_line(g, line([(-2200, -1200), (0, 1000), (2200, -1200)], edge=0, corridor=250.0))
    chain = railnet.corners(g, route)
    self.assertGreater(len(chain), 20)
    self.assertEqual([c.target for c in chain[:-1]], [c.name for c in chain[1:]])
    self.assertEqual(chain[-1].target, "")
    self.assertTrue(all(c.net == "rail" for c in chain))
    gaps = [math.dist((a.x, a.y), (b.x, b.y)) for a, b in zip(chain, chain[1:])]
    self.assertLessEqual(max(gaps), railnet.CORNER_GAP + 1.0)
    # a curve takes the corners closer than a straight does
    self.assertLess(min(gaps), railnet.CORNER_GAP / 2)

  def test_the_ent_is_a_map_of_path_corners(self):
    g = ground()
    route = railnet.lay_line(g, line([(-2200, 0), (1500, 0)], edge=0))
    text = railnet.ent_text(g, [route], "test", "test --points p.json")
    self.assertTrue(text.startswith("//"))
    entities = [e for e in mapfile.parse_map(text) if e.keys.get("classname") == "path_corner"]
    self.assertEqual(len(entities), len(railnet.corners(g, route)))
    self.assertTrue(all(e.keys["net"] == "rail" for e in entities))
    self.assertEqual(sum(1 for e in entities if "target" not in e.keys), 1)

  def test_the_track_reads_the_ent_as_one_line(self):
    # the ground, the chart and the grass paint the track from this file, by `terrainfu/rails.py`
    from terrainfu import rails as track
    g = ground()
    route = railnet.lay_line(g, line([(-2200, 0), (1500, 0)], edge=0))
    with tempfile.TemporaryDirectory() as folder:
      path = os.path.join(folder, "_rails.ent")
      with open(path, "w", encoding="utf-8") as f:
        f.write(railnet.ent_text(g, [route], "test", "test --points p.json"))
      found = track.read(path, SIZE)
    self.assertEqual(len(found), 1)
    self.assertAlmostEqual(float(np.hypot(*np.diff(found[0], axis=0).T).sum()), route.length, delta=60)

  def test_the_file_of_points(self):
    text = '// a comment\n{"lines": [{"name": "west", "team": 1, "points": [[0, 0], [10, 10]], "band": [1500, 7000], "corridor": 300}]}'
    with tempfile.TemporaryDirectory() as folder:
      path = os.path.join(folder, "m-railnet.json")
      with open(path, "w", encoding="utf-8") as f:
        f.write(text)
      lines, data = railnet.read_lines(path)
      self.assertEqual(lines[0].name, "west")
      self.assertEqual(lines[0].band, (1500.0, 7000.0))
      self.assertEqual(lines[0].corridor, 300.0)
      self.assertEqual(lines[0].edge, railnet.RULE_EDGE)
      for bad in ('{"lines": []}', '{"lines": [{"name": "a", "points": [[0, 0]]}]}', '{"lines": [{"points": [[0, 0], [1, 1]]}]}'):
        with open(path, "w", encoding="utf-8") as f:
          f.write(bad)
        with self.assertRaises(railnet.RailnetError):
          railnet.read_lines(path)

  def test_the_json_carries_each_line(self):
    g = ground()
    route = railnet.lay_line(g, line([(-2200, 0), (1500, 0)], edge=0))
    out = railnet.lines_json([route])
    self.assertEqual(out[0]["name"], "a")
    self.assertAlmostEqual(out[0]["length"], route.length, delta=1.0)
    json.dumps(out)


if __name__ == "__main__":
  unittest.main()
