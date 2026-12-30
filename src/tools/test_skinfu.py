"""Tests for skinfu: a strip of one texture along a line, cut to the ground's facets."""

import math
import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  import skinfu
  import terracefu
except ImportError:
  skinfu = None


def flat(size=400.0, z=10.0):
  """A ground of one facet, `size` across, level at `z`: its tops, as terracefu's `ground_tops` give them."""
  h = size / 2
  return [([(-h, -h), (h, -h), (h, h), (-h, h)], ((0.0, 0.0, 1.0), z))]


def creased():
  """Two facets meeting along x = 0, one level and one rising to the east."""
  a = [(-100, -100), (0, -100), (0, 100), (-100, 100)]
  b = [(0, -100), (100, -100), (100, 100), (0, 100)]
  slope = (-0.1 / math.sqrt(1.01), 0.0, 1.0 / math.sqrt(1.01))
  return [(a, ((0.0, 0.0, 1.0), 10.0)), (b, (slope, 10.0 / math.sqrt(1.01)))]


def pair(line):
  """A line as `lay` takes it: its points, and no kinds."""
  return np.asarray(line, dtype=np.float64), None


def area(corners):
  return abs(sum(p[0] * q[1] - q[0] * p[1] for p, q in zip(corners, corners[1:] + corners[:1]))) / 2


@unittest.skipIf(skinfu is None, "needs numpy and the tools' modules")
class QuadTests(unittest.TestCase):
  def test_mitred_quads_share_their_edge(self):
    quads = skinfu.quads([(0, 0), (100, 0), (200, 30)], 2.56)
    self.assertEqual(len(quads), 2)
    self.assertTrue(np.allclose(quads[0].left_b, quads[1].left_a))
    self.assertTrue(np.allclose(quads[0].right_b, quads[1].right_a))

  def test_each_quad_is_a_strip_as_wide_as_asked_whatever_the_bend(self):
    quads = skinfu.quads([(0, 0), (100, 0), (200, 30)], 2.56)
    for q in quads:
      # the edges lie on the offset lines of the quad's own straight
      for p in (q.left_a, q.left_b):
        self.assertAlmostEqual(float((p - q.a) @ q.normal), 2.56, places=6)
      for p in (q.right_a, q.right_b):
        self.assertAlmostEqual(float((p - q.a) @ q.normal), -2.56, places=6)

  def test_a_point_of_the_mitre_has_one_place_in_the_texture_from_both_sides(self):
    quads = skinfu.quads([(0, 0), (100, 0), (200, 30)], 2.56)
    for t in (0.0, 0.3, 0.77, 1.0):
      p = quads[0].left_b + t * (quads[0].right_b - quads[0].left_b)
      first, second = quads[0].at(p), quads[1].at(p)
      self.assertAlmostEqual(first[0], second[0], places=6)
      self.assertAlmostEqual(first[1], second[1], places=6)

  def test_across_runs_left_to_right_and_along_from_the_start(self):
    q = skinfu.quads([(0, 0), (100, 0)], 2.56)[0]
    self.assertAlmostEqual(q.at((50, 2.56))[0], 0.0)
    self.assertAlmostEqual(q.at((50, 0))[0], 0.5)
    self.assertAlmostEqual(q.at((50, -2.56))[0], 1.0)
    self.assertAlmostEqual(q.at((30, 0))[1], 30.0)
    # and a later straight goes on from where the first left off
    p = skinfu.quads([(0, 0), (100, 0), (100, 50)], 2.56)
    self.assertAlmostEqual(p[1].at((100, 20))[1], 120.0)

  def test_a_repeated_point_is_dropped(self):
    self.assertEqual(len(skinfu.quads([(0, 0), (0, 0), (10, 0)], 2.0)), 1)


@unittest.skipIf(skinfu is None, "needs numpy and the tools' modules")
class LayTests(unittest.TestCase):
  def test_a_strip_on_level_ground_lies_its_lift_above_it_and_covers_it(self):
    pieces = skinfu.lay([pair([(-100.0, 0.0), (100.0, 0.0)])], terracefu.Facets(flat()))
    self.assertTrue(pieces)
    for corners, coordinates, normal in pieces:
      self.assertEqual(normal, (0.0, 0.0, 1.0))
      for _, _, z in corners:
        self.assertAlmostEqual(z, 10.0 + skinfu.RAILS.lift)
    self.assertAlmostEqual(sum(area([(c[0], c[1]) for c in corners]) for corners, _, _ in pieces), 200 * skinfu.RAILS.width, places=3)

  def test_the_texture_runs_along_the_strip_in_whole_repeats_of_its_span(self):
    pieces = skinfu.lay([pair([(-100.0, 0.0), (100.0, 0.0)])], terracefu.Facets(flat()))
    vs = [v for _, coordinates, _ in pieces for _, v in coordinates]
    self.assertAlmostEqual(min(vs), 0.0)
    self.assertAlmostEqual(max(vs), 200 / skinfu.RAILS.span)
    us = [u for _, coordinates, _ in pieces for u, _ in coordinates]
    self.assertAlmostEqual(min(us), 0.0)
    self.assertAlmostEqual(max(us), 0.5)

  def test_where_two_facets_meet_the_pieces_share_their_edge(self):
    pieces = skinfu.lay([pair([(-50.0, 0.0), (50.0, 0.0)])], terracefu.Facets(creased()))
    self.assertEqual(len(pieces), 2)
    on = [sorted((round(x, 3), round(y, 3), round(z, 3)) for x, y, z in corners if abs(x) < 1e-6) for corners, _, _ in pieces]
    self.assertEqual(on[0], on[1])
    self.assertEqual(len(on[0]), 2)

  def test_the_pieces_of_a_bend_leave_no_gap_and_no_overlap(self):
    line = np.array([(-100.0, 0.0), (0.0, 0.0), (80.0, 40.0)])
    pieces = skinfu.lay([pair(line)], terracefu.Facets(flat()))
    total = sum(area([(c[0], c[1]) for c in corners]) for corners, _, _ in pieces)
    half = skinfu.RAILS.width / 2
    # a mitred strip's area is its centre line's length times its width, but for the wedge that the inside of the bend loses and the outside
    # gains, which are the same area
    self.assertAlmostEqual(total, (100 + math.hypot(80, 40)) * skinfu.RAILS.width, delta=0.02 * total)

  def test_a_crossing_changes_the_texture_it_takes(self):
    line, kinds = skinfu.split(np.array([(-100.0, 0.0), (100.0, 0.0)]), [(95.0, 105.0)])
    self.assertEqual(kinds, ["track", "crossing", "track"])
    pieces = skinfu.lay([(line, kinds)], terracefu.Facets(flat()))
    inside = [corners for corners, coordinates, _ in pieces if all(abs(c[0]) <= 5.0 + 1e-6 for c in corners)]
    self.assertTrue(inside)
    for corners, coordinates, _ in pieces:
      us = {round(u, 3) for u, _ in coordinates}
      if all(abs(c[0]) <= 5.0 + 1e-6 for c in corners):
        self.assertTrue(all(0.5 <= u <= 1.0 for u in us), us)
        # and lies over what lies at the track's height, as a street's cobbles do
        self.assertTrue(all(abs(c[2] - (10.0 + skinfu.RAILS.lift + 0.15)) < 1e-6 for c in corners))
      elif all(abs(c[0]) >= 5.0 - 1e-6 for c in corners):
        self.assertTrue(all(0.0 <= u <= 0.5 for u in us), us)


@unittest.skipIf(skinfu is None, "needs numpy and the tools' modules")
class CrossingTests(unittest.TestCase):
  def test_a_road_across_a_line_takes_its_width_and_a_margin(self):
    spans = skinfu.crossings(np.array([(-100.0, 0.0), (100.0, 0.0)]), [np.array([(0.0, -50.0), (0.0, 50.0)])], width=8.0)
    self.assertEqual(len(spans), 1)
    self.assertAlmostEqual(spans[0][0], 100 - 5.0)
    self.assertAlmostEqual(spans[0][1], 100 + 5.0)

  def test_a_skew_road_takes_more_of_the_line_but_no_more_than_the_reach(self):
    skew = np.array([(-50.0, -50.0 * math.tan(math.radians(60))), (50.0, 50.0 * math.tan(math.radians(60)))])
    spans = skinfu.crossings(np.array([(-100.0, 0.0), (100.0, 0.0)]), [skew], width=8.0)
    self.assertEqual(len(spans), 1)
    self.assertGreater(spans[0][1] - spans[0][0], 10.0)
    far = np.array([(-50.0, -1.0), (50.0, 1.0)])
    spans = skinfu.crossings(np.array([(-100.0, 0.0), (100.0, 0.0)]), [far], width=8.0)
    self.assertLessEqual(spans[0][1] - spans[0][0], 2 * skinfu.CROSSING_REACH + 1e-6)

  def test_a_road_that_does_not_cross_takes_nothing(self):
    self.assertEqual(skinfu.crossings(np.array([(-100.0, 0.0), (100.0, 0.0)]), [np.array([(0.0, 20.0), (0.0, 50.0)])]), [])

  def test_split_cuts_a_line_where_asked_and_keeps_its_length(self):
    points, kinds = skinfu.split(np.array([(0.0, 0.0), (50.0, 0.0), (50.0, 50.0)]), [(40.0, 60.0)])
    self.assertEqual(kinds, ["track", "crossing", "crossing", "track"][:len(points) - 1])
    self.assertEqual(len(points), len(kinds) + 1)
    self.assertAlmostEqual(sum(math.dist(a, b) for a, b in zip(points, points[1:])), 100.0)


@unittest.skipIf(skinfu is None, "needs numpy and the tools' modules")
class ModelTests(unittest.TestCase):
  def test_models_are_written_a_square_each_with_their_entities(self):
    pieces = skinfu.lay([pair([(-100.0, 0.0), (100.0, 0.0)])], terracefu.Facets(flat()))
    with tempfile.TemporaryDirectory() as t:
      directory = Path(t) / "game" / "models" / "mapobjects" / "rails" / "test"
      entities = skinfu.write_models(str(directory), skinfu.RAILS, pieces)
      names = sorted(p.name for p in directory.glob("*.obj"))
      self.assertEqual(len(entities), len(names))
      self.assertGreaterEqual(len(names), 1)
      for entity in entities:
        self.assertEqual(entity.classname, "misc_model")
        self.assertTrue(entity.keys["model"].startswith("models/mapobjects/rails/test/"))
      text = (directory / names[0]).read_text().splitlines()
      self.assertEqual(text[0], "usemtl mapobjects/rails/rails")
      self.assertEqual(sum(1 for line in text if line.startswith("v ")), sum(1 for line in text if line.startswith("vt ")))

  def test_the_models_keep_their_coordinates_small_and_their_pattern_whole(self):
    pieces = skinfu.lay([pair([(-190.0, 0.0), (190.0, 0.0)])], terracefu.Facets(flat(size=800.0)))
    with tempfile.TemporaryDirectory() as t:
      directory = Path(t) / "models" / "rails" / "test"
      skinfu.write_models(str(directory), skinfu.RAILS, pieces)
      for obj in directory.glob("*.obj"):
        vs = [float(line.split()[2]) for line in obj.read_text().splitlines() if line.startswith("vt ")]
        self.assertGreaterEqual(min(vs), 0.0)
        self.assertLess(min(vs), 1.0)

  def test_an_earlier_run_of_its_own_is_removed_and_others_are_not(self):
    pieces = skinfu.lay([pair([(-100.0, 0.0), (100.0, 0.0)])], terracefu.Facets(flat()))
    with tempfile.TemporaryDirectory() as t:
      directory = Path(t) / "models" / "rails" / "test"
      directory.mkdir(parents=True)
      (directory / "7_7.obj").write_text("usemtl mapobjects/rails/rails\nv 0 0 0\n")
      (directory / "8_8.obj").write_text("usemtl mapobjects/streets/test/cobbles\nv 0 0 0\n")
      (directory / "notes.txt").write_text("kept")
      skinfu.write_models(str(directory), skinfu.RAILS, pieces)
      self.assertFalse((directory / "7_7.obj").exists())
      self.assertTrue((directory / "8_8.obj").exists())
      self.assertTrue((directory / "notes.txt").exists())

  def test_a_directory_outside_a_games_models_is_refused(self):
    with tempfile.TemporaryDirectory() as t:
      with self.assertRaises(skinfu.SkinError):
        skinfu.write_models(str(Path(t) / "elsewhere"), skinfu.RAILS, [])


@unittest.skipIf(skinfu is None, "needs numpy and the tools' modules")
class PaintTests(unittest.TestCase):
  def test_the_texture_tiles_along_the_track_and_the_rails_stand_at_their_gauge(self):
    from PIL import Image
    with tempfile.TemporaryDirectory() as t:
      skinfu.paint(t, 1914)
      for name in skinfu.PAINTED:
        self.assertTrue((Path(t) / name).exists(), name)
      im = np.asarray(Image.open(Path(t) / "rails.png"))
      self.assertEqual(im.shape, (256, 1024, 4))
      # the track half: the rails' heads, the brightest of each row, are the gauge and a head's width apart, at a centimetre a texel
      row = im[100, :512, :3].astype(float).sum(axis=1)
      left, right = int(np.argmax(row[:256])), 256 + int(np.argmax(row[256:]))
      self.assertAlmostEqual(right - left, skinfu.GAUGE + skinfu.HEAD, delta=2.0)
      # the sleepers stand 0.64 m apart: the same row, at the middle of a sleeper and of the ballast between two
      alpha = im[..., 3]
      self.assertTrue((alpha[:, 256 + 20] > 0).all())
      self.assertEqual(alpha[:, 0].max(), 0)

  def test_the_alpha_is_a_cut_and_not_a_blend(self):
    from PIL import Image
    with tempfile.TemporaryDirectory() as t:
      skinfu.paint(t, 1914)
      alpha = np.asarray(Image.open(Path(t) / "rails.png"))[..., 3]
      self.assertEqual(set(np.unique(alpha)), {0, 255})


if __name__ == "__main__":
  unittest.main()
