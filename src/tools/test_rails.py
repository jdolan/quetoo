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

  def test_a_single_track_is_a_bed_about_four_units_wide_with_darker_sleepers_down_it(self):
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
    with_track, crops, _ = ground.ground(heights, terrain, (1024.0, 1024.0), (0, 100), self.PIXELS, preset, 3, rails=r)
    without, _, _ = ground.ground(heights, terrain, (1024.0, 1024.0), (0, 100), self.PIXELS, preset, 3)
    road = np.array(preset["road"]) / 255.0
    # in the field the bed is darker than the ground it lies on, at the crossing the road is the same as it is without the track
    row = int(np.argmax(r.sleepers[:, 300]))
    self.assertLess(float(with_track[row, 300].mean()), float(without[row, 300].mean()) - 0.05)
    cross = int(np.argmin(np.abs(without[row, 500:800] - road).sum(axis=1))) + 500
    self.assertLess(float(np.abs(with_track[row, cross] - without[row, cross]).max()), 0.06)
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


if __name__ == "__main__":
  unittest.main()
