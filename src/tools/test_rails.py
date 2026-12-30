import unittest

try:
  import numpy as np
  import scipy  # noqa: F401
  import skimage  # noqa: F401
  from terrainfu import chart, ground, rails
except ImportError:
  np = ground = rails = chart = None


def mask(pixels=257, rows=(), columns=()):
  """A railway's mask of `pixels` square, 2 pixels wide, along the given rows and columns (each a whole line across)."""
  m = np.zeros((pixels, pixels), dtype=np.float32)
  for r in rows:
    m[r:r + 2, 8:-8] = 1.0
  for c in columns:
    m[8:-8, c:c + 2] = 1.0
  return m


@unittest.skipUnless(np, "terrainfu rails needs numpy, scipy, scikit-image and Pillow")
class RailsTest(unittest.TestCase):
  SIZE = 1024.0
  PIXELS = 1024  # the ground's texels, a unit each

  def test_a_line_of_the_mask_is_a_line_through_its_middle(self):
    found = rails.lines(mask(rows=(128,)), self.SIZE)
    self.assertEqual(len(found), 1)
    pts = found[0]
    # 257 pixels over 1024 units: a pixel is 4 units, and the row 128-129 is on the middle of the extent
    self.assertLess(float(np.abs(pts[:, 1]).max()), 3.0)
    self.assertGreater(float(pts[:, 0].max() - pts[:, 0].min()), 900.0)

  def test_a_single_line_of_rails_is_a_bed_about_four_units_wide_with_darker_sleepers_down_it(self):
    r = rails.Rails(mask(rows=(128,)), self.SIZE, self.PIXELS)
    column = r.bed[:, 512]
    self.assertAlmostEqual(float(column.sum()), rails.BALLAST, delta=0.8)
    self.assertAlmostEqual(float(r.sleepers[:, 512].sum()), rails.SLEEPERS, delta=0.8)
    # the bed stands a little over the ground, at most what it is said to
    self.assertGreater(float(r.raised.max()), 0.5 * rails.BED)
    self.assertLessEqual(float(r.raised.max()), rails.BED + 1e-6)
    # nothing far from it
    self.assertEqual(float(r.bed[:300, :].max()), 0.0)
    colour = np.full((self.PIXELS, self.PIXELS, 3), 0.5, dtype=np.float32)
    rails.paint(r, colour)
    middle = colour[np.argmax(r.sleepers[:, 512]), 512]
    edge = colour[np.argmax(r.bed[:, 512] > 0.2), 512]
    self.assertLess(float(middle.mean()), float(edge.mean()) + 1e-6)
    self.assertLess(float(middle.mean()), 0.35)
    self.assertEqual(float(colour[0, 0].mean()), 0.5)

  def test_snow_whitens_the_bed(self):
    r = rails.Rails(mask(rows=(128,)), self.SIZE, self.PIXELS)
    plain = np.full((self.PIXELS, self.PIXELS, 3), 0.5, dtype=np.float32)
    snowy = plain.copy()
    rails.paint(r, plain)
    rails.paint(r, snowy, 1.0)
    row = np.argmax(r.bed[:, 512] > 0.9)
    self.assertGreater(float(snowy[row, 512].mean()), float(plain[row, 512].mean()))

  def test_a_road_that_crosses_it_is_painted_over_it(self):
    terrain = np.zeros((257, 257, 3), dtype=np.float32)
    terrain[8:-8, 188:192, 0] = 1.0  # a road, north and south, over the middle of the east
    preset = {**ground.PRESETS["farmland"]}
    heights = np.zeros((16, 16))
    m = mask(rows=(128,))
    r = rails.Rails(m, self.SIZE, self.PIXELS)
    with_rails, crops, _ = ground.ground(heights, terrain, (1024.0, 1024.0), (0, 100), self.PIXELS, preset, 3, rails=r)
    without, _, _ = ground.ground(heights, terrain, (1024.0, 1024.0), (0, 100), self.PIXELS, preset, 3)
    road = np.array(preset["road"]) / 255.0
    # in the field the bed is darker than the ground it lies on, at the crossing the road is the same as it is without the rails
    row = int(np.argmax(r.sleepers[:, 300]))
    self.assertLess(float(with_rails[row, 300].mean()), float(without[row, 300].mean()) - 0.05)
    cross = int(np.argmin(np.abs(without[row, 500:800] - road).sum(axis=1))) + 500
    self.assertLess(float(np.abs(with_rails[row, cross] - without[row, cross]).max()), 0.06)
    # the bed is flat, and raised
    self.assertGreater(float(crops[row, 300]), float(crops[row - 20, 300]) - 1e-6)

  def test_the_chart_draws_the_railway_as_a_heavy_line_with_ties(self):
    from terrainfu.chart import Canvas, INK
    pixels = 512
    cv = Canvas(self.SIZE, pixels, np.random.default_rng(1))
    paper = np.ones((pixels, pixels, 3), dtype=np.float32)
    grain = np.zeros((pixels, pixels), dtype=np.float32)
    drawn = rails.chart_lines(mask(rows=(128,)), cv, grain, paper.copy(), INK)
    dark = drawn.mean(axis=2) < 0.8
    self.assertGreater(int(dark.sum()), 200)
    # all of it within a few ties' reach of the line, which lies at the middle of the chart
    rows = np.flatnonzero(dark.any(axis=1))
    self.assertLess(int(rows.max() - rows.min()), 14)
    self.assertLess(abs(int((rows.max() + rows.min()) // 2) - pixels // 2), 3)
    # and the cross-ties are there: the line is thicker at its ties than between them
    thickness = dark.sum(axis=0)[40:-40]
    self.assertGreater(int(thickness.max()), int(thickness.min()) + 3)


def corners(*chains):
  """Corners of a railway's net, each chain a list of (x, y) points, named n<chain>_<i> and leading to the next of its chain."""
  from terrainfu.roadnet import Corner
  out = []
  for n, chain in enumerate(chains):
    for i, (x, y) in enumerate(chain):
      out.append(Corner(f"n{n}_{i}", float(x), float(y), 0.0, f"n{n}_{i + 1}" if i + 1 < len(chain) else "", [], "rail", "", 0.0))
  return out


@unittest.skipUnless(np, "terrainfu rails needs numpy, scipy, scikit-image and Pillow")
class PointsTest(unittest.TestCase):
  SIZE = 1024.0
  PIXELS = 512  # texels of two units

  def test_a_chain_of_corners_is_a_line_through_them_and_a_junction_is_a_point_of_two(self):
    found = rails.corner_lines(corners([(-400, 0), (0, 0), (400, 0)]))
    self.assertEqual(len(found), 1)
    self.assertEqual(found[0].tolist(), [[-400, 0], [0, 0], [400, 0]])
    # a branch that leads into the main line's middle ends there
    from terrainfu.roadnet import Corner
    net = corners([(-400, 0), (0, 0), (400, 0)])
    net.append(Corner("b0", 0.0, 300.0, 0.0, "n0_1", [], "rail", "", 0.0))
    found = rails.corner_lines(net)
    self.assertEqual(len(found), 2)
    self.assertEqual(sorted(len(f) for f in found), [2, 3])
    ends = [f[-1].tolist() for f in found if len(f) == 2]
    self.assertEqual(ends, [[0.0, 0.0]])

  def test_the_corners_that_share_a_name_are_a_junction_that_each_branch_goes_through_once(self):
    from terrainfu.roadnet import Corner

    def corner(name, x, y, target):
      return Corner(name, float(x), float(y), 0.0, target, [], "rail", "", 0.0)

    net = [corner("a0", -300, 0, "a1"), corner("a1", -150, 0, "j1"),
           corner("j1", 0, 0, "b0"), corner("b0", 150, 60, "b1"), corner("b1", 300, 120, ""),
           corner("j1", 0, 0, "c0"), corner("c0", 150, -60, "c1"), corner("c1", 300, -120, "")]
    found = rails.corner_lines(net)
    covered = {tuple(p) for line in found for p in line.tolist()}
    self.assertEqual(covered, {(-300, 0), (-150, 0), (0, 0), (150, 60), (300, 120), (150, -60), (300, -120)})
    # every straight of the net is in some line
    for a, b in [((-150, 0), (0, 0)), ((0, 0), (150, 60)), ((0, 0), (150, -60))]:
      self.assertTrue(any(any(tuple(l[k]) == a and tuple(l[k + 1]) == b for k in range(len(l) - 1)) for l in found), (a, b))

  def test_a_file_of_corners_is_read_from_its_path_corners(self):
    import tempfile
    from pathlib import Path
    text = "".join('{\n"classname" "path_corner"\n"targetname" "n%d"\n"target" "%s"\n"origin" "%d %d 0"\n}\n'
                    % (i, "n%d" % (i + 1) if i < 2 else "", x, y) for i, (x, y) in enumerate([(-300, 10), (0, 50), (300, 90)]))
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "_rails.ent"
      path.write_text(text)
      found = rails.read(str(path), self.SIZE)
      self.assertEqual(len(found), 1)
      self.assertEqual(found[0].tolist(), [[-300, 10], [0, 50], [300, 90]])
      path.write_text("{\n\"classname\" \"worldspawn\"\n}\n")
      with self.assertRaises(ValueError):
        rails.read(str(path), self.SIZE)

  def test_the_rails_painted_from_corners_is_as_straight_as_the_line_between_them(self):
    # a run of 700 units that the staircase of a mask would wander from by a few units
    r = rails.Rails(rails.corner_lines(corners([(-350, -120), (350, 120)])), self.SIZE, self.PIXELS)
    xs = np.arange(100, self.PIXELS - 100)
    worst = 0.0
    for col in xs:
      weights = r.bed[:, col]
      if weights.sum() < 1e-3:
        continue
      row = float((weights * np.arange(self.PIXELS)).sum() / weights.sum())
      x = -self.SIZE / 2 + (col + 0.5) * 2.0
      y = self.SIZE / 2 - (row + 0.5) * 2.0
      worst = max(worst, abs(y - 120.0 / 350.0 * x))
    self.assertLess(worst, 0.35)

  def test_the_core_is_as_dark_all_along_a_line_wherever_it_falls_among_the_texels(self):
    for width in (3.0, 1.2):
      sums = []
      for offset in (0.0, 0.25, 0.5, 0.75, 1.0, 1.4):
        pts = [(-400, offset), (400, offset)]
        r = rails.Rails(rails.corner_lines(corners(pts)), self.SIZE, self.PIXELS)
        sums.append(float(r.sleepers[:, 256].sum()) * 2.0)
      self.assertAlmostEqual(min(sums), max(sums), delta=0.2, msg=f"{width}: {sums}")
      self.assertAlmostEqual(sums[0], rails.SLEEPERS, delta=0.2)
    # and along a slant, its coverage down a column is its width over the cosine of its angle, all along
    r = rails.Rails(rails.corner_lines(corners([(-400, -170), (400, 170)])), self.SIZE, self.PIXELS)
    columns = np.array([float(r.sleepers[:, c].sum()) * 2.0 for c in range(80, 430)])
    expect = rails.SLEEPERS / np.cos(np.arctan(170.0 / 400.0))
    self.assertAlmostEqual(float(columns.mean()), expect, delta=0.1)
    self.assertLess(float(columns.std()), 0.12)

  def test_a_railway_is_drawn_into_pixels_as_wide_as_a_road_is(self):
    drawn = rails.raster(rails.corner_lines(corners([(-400, 3), (400, 3)])), self.SIZE, 256, 2.0)
    self.assertAlmostEqual(float(drawn[:, 128].sum()), 2.0, delta=0.15)
    self.assertEqual(float(drawn[:100, :].max()), 0.0)

  def test_no_grass_grows_on_a_railway_as_none_grows_on_a_road(self):
    from terrainfu import mask as grass
    terrain = np.zeros((256, 256, 3), dtype=np.float32)
    terrain[100:102, 20:-20, 0] = 1.0  # a road, two pixels wide
    drawn = rails.raster(rails.corner_lines(corners([(-400, -200), (400, -200)])), self.SIZE, 256, rails.GRASS_KEEP)
    plain = grass.fields(terrain, 1)
    with_rails = grass.fields(terrain, 1, rails=drawn)
    row = int(np.argmax(drawn[:, 128]))
    self.assertGreater(float(plain[row, 128]), 0.9)
    self.assertLess(float(with_rails[row, 128]), 0.05)
    self.assertLess(float(with_rails[100, 128]), 0.05)
    # it keeps clear of it as it keeps clear of the road: a pixel either side
    self.assertEqual(float(with_rails[row - 6, 128]), float(plain[row - 6, 128]))


if __name__ == "__main__":
  unittest.main()


@unittest.skipUnless(np, "terrainfu raillayer needs numpy, scipy, scikit-image and Pillow")
class RaillayerTest(unittest.TestCase):
  def test_the_layer_is_the_lines_two_pixels_wide_in_one_colour(self):
    from terrainfu import raillayer
    line = [np.array([[-300.0, 0.0], [300.0, 0.0]])]
    layer = raillayer.rgba(line, 1024.0, 256)
    self.assertEqual(layer.shape, (256, 256, 4))
    self.assertEqual(layer[0, 0, 3], 0)
    column = layer[:, 128, 3].astype(float) / 255.0
    self.assertAlmostEqual(float(column.sum()), raillayer.WIDTH, delta=0.3)
    row = int(np.argmax(column))
    self.assertEqual(tuple(layer[row, 128, :3]), raillayer.COLOUR)
    # it ends where the line does: 300 units of 4 to a pixel from the middle
    self.assertEqual(layer[row, 128 + 90, 3], 0)
    self.assertGreater(layer[row, 128 + 70, 3], 200)

  def test_the_layer_is_named_for_no_group_that_terrainfu_xcf_reads(self):
    from terrainfu import raillayer
    from terrainfu.xcf import GROUPS
    self.assertFalse(raillayer.LAYER.lower().startswith(GROUPS))
