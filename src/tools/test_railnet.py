import argparse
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
  def test_a_graded_map_is_read_at_the_heightmaps_own_height_and_not_smoothed_over_the_work_grid(self):
    # a cutting 12 units wide and 8 deep across the line, which a work grid of 25 and its smoothing of 30 fill in to a dip of a few
    def height(x, y):
      return 100.0 - (8.0 if abs(y) <= 6.0 else 0.0)
    cols = np.arange(N) * CELL - SIZE / 2
    x, y = np.meshgrid(cols, -cols)
    heights = (np.vectorize(height)(x, y) / (RANGE[1] - RANGE[0])).astype(np.float32)
    terrain = np.zeros((N, N, 3), dtype=np.float32)
    pts = [(-500.0, 0.0), (0.0, 0.0), (700.0, 0.0)]
    smooth = railnet.Ground(terrain, heights, np.zeros((N, N), dtype=np.float32), SIZE, RANGE, CELL)
    exact = railnet.Ground(terrain, heights, np.zeros((N, N), dtype=np.float32), SIZE, RANGE, CELL, exact=True)
    self.assertTrue(np.allclose(exact.height(pts), 100.0 - 8.0, atol=0.01), exact.height(pts))
    self.assertGreater(float(smooth.height(pts)[1]), 100.0 - 5.0)
    self.assertTrue(np.array_equal(smooth.height(pts), railnet.height_at(smooth.z, smooth, np.asarray(pts))))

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

  def test_the_straights_and_strips_of_a_track_are_those_between_its_corners(self):
    from terrainfu import rails as track
    g = ground()
    route = railnet.lay_line(g, line([(-2200, 0), (1500, 0)], edge=0))
    with tempfile.TemporaryDirectory() as folder:
      path = os.path.join(folder, "_rails.ent")
      with open(path, "w", encoding="utf-8") as f:
        f.write(railnet.ent_text(g, [route], "test", "test --points p.json"))
      straights = track.straights(path)
      strips = track.strips(path)
      wide = track.strips(path, 9.0)
      with self.assertRaises(ValueError):
        track.straights(os.path.join(folder, "none.ent"))
    self.assertEqual(len(straights), len(railnet.corners(g, route)) - 1)
    # each straight begins where the last ended, and the line's length is theirs
    self.assertEqual([a for a, _ in straights[1:]], [b for _, b in straights[:-1]])
    self.assertAlmostEqual(sum(math.dist(a, b) for a, b in straights), route.length, delta=60)
    self.assertEqual({half for _, _, half in strips}, {track.KEEP_OFF})
    self.assertEqual({half for _, _, half in wide}, {9.0})

  def test_a_drawing_given_as_points_is_read_with_its_comments(self):
    from terrainfu import rails as track
    with tempfile.TemporaryDirectory() as folder:
      path = os.path.join(folder, "m-rails.json")
      for text in ('// a survey\n{"lines": [[[0, 0], [100, 0]], [[0, 50], [100, 60], [200, 70]]]} // its ends',
                   '[[[0, 0], [100, 0]], [[0, 50], [100, 60], [200, 70]]]'):
        with open(path, "w", encoding="utf-8") as f:
          f.write(text)
        found = track.read(path, SIZE)
        self.assertEqual([len(line) for line in found], [2, 3])
        self.assertEqual(float(found[1][2][1]), 70.0)
      for bad in ("[]", "[[[0, 0]]]", '{"lines": [[[0, 0], [1]]]}', "not json"):
        with open(path, "w", encoding="utf-8") as f:
          f.write(bad)
        with self.assertRaises(ValueError):
          track.read(path, SIZE)

  def test_a_drawn_line_through_a_village_is_warned_of_and_a_searched_line_is_kept_off(self):
    houses = [(x, 0.0) for x in range(-300, 301, 100)]
    g = ground()
    g.keep_off(villages=houses)
    drawn = np.array([[-2000.0, 0.0], [2000.0, 0.0]])
    route = railnet.lay_drawn(g, line([(-2000, 0), (2000, 0)], edge=0), drawn)
    self.assertEqual(route.problems, [])
    self.assertEqual(len(route.warnings), 1)
    self.assertIn("village", route.warnings[0])
    self.assertTrue(route.drawn)
    # the same line, laid as if it were searched for, is an error: the village is a wall
    free = railnet.Route(line([(-2000, 0), (2000, 0)], edge=0))
    free.points = route.points
    railnet.analyse(g, free, railnet.radii(np.asarray(route.points)))
    self.assertTrue([p for p in free.problems if "keep off" in p])
    self.assertEqual(free.warnings, [])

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

  def test_a_drawn_line_is_laid_along_its_drawing_and_not_where_the_ground_is_flatter(self):
    # a hill across the middle makes the flattest way go round; the drawing goes over it, and the track follows the drawing
    def height(x, y):
      return 60.0 * math.exp(-(x / 400.0) ** 2) * math.exp(-(y / 1500.0) ** 2)
    g = ground(height)
    drawn = np.array([[-2200.0, 0.0], [2200.0, 0.0]])
    route = railnet.lay_drawn(g, line([(-2200, 0), (2200, 0)], edge=0), drawn)
    self.assertLess(max(abs(y) for _, y in route.points), 1.0)
    self.assertAlmostEqual(route.length, 4400, delta=5)
    free = railnet.lay_line(g, line([(-2200, 0), (2200, 0)], edge=0))
    self.assertGreater(max(abs(y) for _, y in free.points), 100, "the search goes round")

  def test_a_drawn_curve_is_eased_to_the_radius_and_stays_near_the_drawing(self):
    g = ground()
    # a right angle at the origin, which no railway takes
    drawn = np.array([[-2000.0, 0.0], [0.0, 0.0], [0.0, 2000.0]])
    route = railnet.lay_drawn(g, line([(-2000, 0), (0, 2000)], edge=0), drawn)
    self.assertGreaterEqual(route.radius, railnet.MIN_RADIUS * 0.95)
    self.assertEqual([t for t in route.problems if "curves" in t], [])
    away = railnet.apart([np.asarray(route.points)], [drawn])
    self.assertLess(max(away[0], away[2]), railnet.DRAWN_APART * 2)

  def test_drawings_are_paired_with_the_lines_that_start_nearest_them_whichever_way_they_are_drawn(self):
    west = railnet.Line("west", 1, [(-2000.0, 0.0), (0.0, 0.0)])
    east = railnet.Line("east", 2, [(2000.0, 500.0), (500.0, 500.0)])
    drawn = [np.array([[500.0, 500.0], [2000.0, 520.0]]), np.array([[-1900.0, 30.0], [0.0, 0.0]])]
    pairs = railnet.pair_drawn([west, east], drawn)
    self.assertEqual([line.name for line, _ in pairs], ["west", "east"])
    self.assertAlmostEqual(float(pairs[1][1][0][0]), 2000.0, delta=1)  # turned to start at the line's first point
    self.assertAlmostEqual(float(pairs[0][1][0][0]), -1900.0, delta=1)

  def test_a_drawing_that_no_line_is_at_and_a_line_that_is_not_drawn_are_errors(self):
    west = railnet.Line("west", 1, [(-2000.0, 0.0), (0.0, 0.0)])
    stray = np.array([[1000.0, 3000.0], [2000.0, 3000.0]])
    drawn = [np.array([[-2000.0, 0.0], [0.0, 0.0]]), stray]
    with self.assertRaises(railnet.RailnetError) as e:
      railnet.pair_drawn([west], drawn)
    self.assertIn("no line of the file is at", str(e.exception))
    with self.assertRaises(railnet.RailnetError) as e:
      railnet.pair_drawn([west, railnet.Line("east", 2, [(2000.0, 2500.0), (0.0, 2500.0)])], drawn[:1])
    self.assertIn("nothing is drawn within", str(e.exception))
    self.assertIn("east", str(e.exception))

  def test_lay_with_drawings_reports_the_unpaired_as_errors(self):
    g = ground()
    west = railnet.Line("west", 1, [(-2000.0, 0.0), (0.0, 0.0)], edge=0.0)
    routes, errors = railnet.lay(g, [west], [np.array([[-2000.0, 0.0], [0.0, 0.0]]), np.array([[1000.0, 3000.0], [2000.0, 3000.0]])])
    self.assertEqual(routes, [])
    self.assertEqual(len(errors), 1)
    routes, errors = railnet.lay(g, [west], [np.array([[-2000.0, 0.0], [0.0, 0.0]])])
    self.assertEqual((len(routes), errors), (1, []))

  def test_an_ent_is_checked_against_its_drawing(self):
    from PIL import Image
    g = ground()
    route = railnet.lay_line(g, line([(-2200, 0), (1500, 0)], edge=0))
    pixels = 500
    mask = np.zeros((pixels, pixels), np.uint8)
    row = pixels // 2  # y = 0: a line two pixels wide, along x from -2200 to 1500
    per = SIZE / pixels
    mask[row - 1:row + 1, int((-2200 + SIZE / 2) / per):int((1500 + SIZE / 2) / per)] = 255
    with tempfile.TemporaryDirectory() as folder:
      ent = os.path.join(folder, "_rails.ent")
      png = os.path.join(folder, "m-rails.png")
      with open(ent, "w", encoding="utf-8") as f:
        f.write(railnet.ent_text(g, [route], "m", "m"))
      Image.fromarray(mask, "L").save(png)
      args = argparse.Namespace(name="m", size=SIZE, drawn=png, check_only=ent)
      self.assertEqual(railnet.check_only(args), 0)
      # the layer is changed: the line is drawn 600 units north of the track
      moved = np.zeros_like(mask)
      moved[row - 61:row - 59, int((-2200 + SIZE / 2) / per):int((1500 + SIZE / 2) / per)] = 255
      Image.fromarray(moved, "L").save(png)
      self.assertEqual(railnet.check_only(args), 1)

  def run_on_images(self, water, folder):
    """`railnet.run` on a map `m` of 201 pixels square whose one line, from (-2000, 0) to (2000, 0), crosses a strip of water if `water`: its exit, and
    the paths of the --ent and --json it was given."""
    import contextlib
    import io
    from PIL import Image
    n = int(SIZE / CELL) + 1
    terrain = np.zeros((n, n, 3), np.uint8)
    if water:
      terrain[:, n // 2 - 4:n // 2 + 5, 2] = 255
    Image.fromarray(terrain).save(os.path.join(folder, "m-terrain.png"))
    Image.fromarray(np.zeros((n, n), np.uint16)).save(os.path.join(folder, "m-heightmap.png"))
    Image.fromarray(np.zeros((n, n), np.uint8)).save(os.path.join(folder, "m-front.png"))
    points = os.path.join(folder, "m-rails.json")
    with open(points, "w", encoding="utf-8") as f:
      f.write('{"lines": [{"name": "a", "team": 1, "points": [[-2000, 0], [2000, 0]], "edge": 0}]}')
    ent, out = os.path.join(folder, "_rails.ent"), os.path.join(folder, "rails.json")
    args = argparse.Namespace(name="m", points=points, images=folder, size=SIZE, z_range=RANGE, drawn=None, check_only=None, aerodromes=None, map=None,
                              buildings=None, keep_off=[], village_spur=300.0, chart=None, picture=None, json=out, ent=ent, cell=CELL, graded=False)
    with contextlib.redirect_stderr(io.StringIO()):
      return railnet.run(args), ent, out

  def test_a_line_that_cannot_be_laid_leaves_the_ent_and_the_json_as_they_were(self):
    with tempfile.TemporaryDirectory() as folder:
      code, ent, out = self.run_on_images(True, folder)
      self.assertEqual(code, 1)
      self.assertFalse(os.path.exists(ent))
      self.assertFalse(os.path.exists(out))
      # a track that was there stays whole: a failed run does not leave the map with none
      with open(ent, "w", encoding="utf-8") as f:
        f.write("// the last good track\n")
      code, _, _ = self.run_on_images(True, folder)
      self.assertEqual(code, 1)
      with open(ent, encoding="utf-8") as f:
        self.assertEqual(f.read(), "// the last good track\n")

  def test_a_line_that_can_be_laid_writes_the_ent_and_the_json(self):
    with tempfile.TemporaryDirectory() as folder:
      code, ent, out = self.run_on_images(False, folder)
      self.assertEqual(code, 0)
      with open(ent, encoding="utf-8") as f:
        self.assertIn("path_corner", f.read())
      with open(out, encoding="utf-8") as f:
        self.assertEqual(json.load(f)["lines"][0]["name"], "a")
      self.assertEqual([n for n in os.listdir(folder) if n.endswith(".tmp")], [])

  def test_two_lines_whose_corners_would_share_a_name_are_refused(self):
    # `west` has a corner 21 and `west2` a corner 1, and both are `west21` to the game, which reads a path_corner by its name
    g = ground()
    long = railnet.lay_line(g, railnet.Line("west", 1, [(-2200, -1000), (1500, -1000)], edge=0))
    short = railnet.lay_line(g, railnet.Line("west2", 1, [(-2200, 1000), (-1500, 1000)], edge=0))
    self.assertGreater(len(railnet.corners(g, long)), 21)
    with self.assertRaises(railnet.RailnetError) as caught:
      railnet.ent_text(g, [long, short], "test", "test")
    self.assertIn("west21", str(caught.exception))
    self.assertIn("west2", str(caught.exception))
    # lines whose names are not one another's beginning make no clash
    other = railnet.lay_line(g, railnet.Line("east", 1, [(-2200, 1000), (-1500, 1000)], edge=0))
    self.assertTrue(railnet.ent_text(g, [long, other], "test", "test"))


if __name__ == "__main__":
  unittest.main()
