"""Tests for the ring over a survey: its land, the valleys that its rivers run along, its woods, and the front that goes on along a river."""

import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  import scipy  # noqa: F401
  from PIL import Image
  from terrainfu import ringheights, ringlines, ringvalleys, ringworld
  from terrainfu.brushes import TerrainError
  HAVE = True
except ImportError:
  HAVE = False

HALF = 4000.0
PIXELS = 513          # 15.6 units a pixel, so that the valleys' cells of 64 are four of them


def valley_floor(x):
  """The valley that the test world's land is cut along: it winds."""
  return 600.0 * np.sin(np.asarray(x, dtype=np.float64) / 1500.0)


def world(falls_east: bool = True):
  """A square of land `HALF` either way, rows from the north, that falls to the east (or rises) as a plain, with a V-shaped valley cut along `valley_floor`."""
  axis = np.linspace(-HALF, HALF, PIXELS)
  x, y = np.meshgrid(axis, axis[::-1])
  plain = (-0.04 if falls_east else 0.04) * x + 300.0
  return plain + 0.25 * np.abs(y - valley_floor(x))


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class ValleysTest(unittest.TestCase):

  def test_a_river_that_leaves_down_a_valley_runs_down_its_floor_and_never_climbs(self):
    valleys = ringvalleys.Valleys(world(True), HALF)
    point = (1000.0, float(valley_floor(1000.0)))
    path, flows_out = valleys.follow(point, (1.0, 0.0), 2500.0)
    self.assertTrue(flows_out)
    self.assertEqual(tuple(path[0]), point)
    self.assertGreater(path[-1][0], 3000.0)
    z = valleys.height(path[:, 0], path[:, 1])
    self.assertLess(float(np.diff(z).max()), 4.0, "it never climbs a hill")
    keep = path[:, 0] > 1400.0
    self.assertLess(float(np.abs(path[keep, 1] - valley_floor(path[keep, 0])).max()), 150.0, "it keeps to the valley's floor")

  def y_world(self, main_head: int, trib_head: int, n: int = 64):
    """A grid of `n` cells, the valley's cells fifty units apart: a main stem along row 32 from its outlet in the west border to `main_head`, and a tributary
    that joins it at column 32 and runs north to row `trib_head`. A floor rises 1 a cell away from the outlet, and the land rises 5 a cell away from the floor."""
    from scipy import ndimage
    channel = np.zeros((n, n), bool)
    channel[32, :main_head + 1] = True
    channel[trib_head:33, 32] = True
    floor = np.zeros((n, n))
    cols = np.arange(n)[None, :].repeat(n, axis=0)
    rows = np.arange(n)[:, None].repeat(n, axis=1)
    floor[channel] = np.where(rows == 32, 20.0 + cols, 52.0 + (32 - rows))[channel]
    dist, (ri, ci) = ndimage.distance_transform_edt(~channel, return_indices=True)
    return floor[ri, ci] + 5.0 * dist, 50.0 * (n - 1) / 2.0

  def y_point(self, col, row=32, n=64, half=1575.0):
    return (-half + col * 50.0, half - row * 50.0)

  def test_a_river_that_leaves_up_a_valley_runs_up_the_main_stem_at_a_fork(self):
    z, half = self.y_world(main_head=62, trib_head=24)
    valleys = ringvalleys.Valleys(z, half, 50.0)
    path, flows_out = valleys.follow(self.y_point(20), (1.0, 0.0), 2500.0, smooth=1.0, relax=1.0)
    self.assertFalse(flows_out, "the land rises to the east: the river comes in")
    self.assertGreater(path[-1][0], self.y_point(55)[0], "it goes on east along the main stem")
    self.assertLess(float(np.abs(path[:, 1] - self.y_point(0)[1] + 32 * 50.0 - 32 * 50.0).max()), 120.0)

  def test_the_river_begins_where_the_map_has_it_though_the_valley_is_a_few_cells_off(self):
    valleys = ringvalleys.Valleys(world(True), HALF)
    point = (1000.0, float(valley_floor(1000.0)) + 120.0)
    path, _ = valleys.follow(point, (1.0, 0.0), 2500.0)
    self.assertEqual(tuple(path[0]), point)
    far = path[path[:, 0] > 2500.0]
    self.assertLess(float(np.abs(far[:, 1] - valley_floor(far[:, 0])).max()), 150.0, "and settles into the valley")

  def test_a_basin_is_filled_and_the_water_runs_out_over_its_rim(self):
    z = world(True)
    axis = np.linspace(-HALF, HALF, PIXELS)
    x, y = np.meshgrid(axis, axis[::-1])
    z = z - 80.0 * np.exp(-((x - 2000.0) ** 2 + (y - valley_floor(2000.0)) ** 2) / 300.0 ** 2)   # a pit in the valley
    valleys = ringvalleys.Valleys(z, HALF)
    path, _ = valleys.follow((1000.0, float(valley_floor(1000.0))), (1.0, 0.0), 3000.0)
    self.assertGreater(path[-1][0], 3500.0, "the river goes through the pit and on")


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class PathCourseTest(unittest.TestCase):

  EXIT = {"point": (0.0, 0.0), "out": (1.0, 0.0), "along": (0.0, 1.0), "slope": 0.0}

  def course(self, path, length=1000.0):
    straight = ringlines.Course(self.EXIT, 0, 40.0, length, 0.0, True)
    straight.shape = (np.array([-30.0, 0.0, 30.0]), np.array([0.0, 6.0, 0.0]))
    return ringlines.PathCourse(straight, path)

  def test_along_a_straight_path_it_is_the_straight_course(self):
    path = np.stack([np.arange(0.0, 1200.0, 25.0), np.zeros(48)], axis=1)
    mine = self.course(path)
    plain = ringlines.Course(self.EXIT, 0, 40.0, 1000.0, 0.0, True)
    plain.shape = mine.shape
    xs, ys = np.meshgrid(np.linspace(10.0, 900.0, 7), np.linspace(-50.0, 50.0, 5))
    for a, b in zip(mine.coords(xs, ys), plain.coords(xs, ys)):
      np.testing.assert_allclose(a, b, atol=1e-6)
    np.testing.assert_allclose(mine.carve(xs, ys), plain.carve(xs, ys), atol=1e-6)
    np.testing.assert_allclose(mine.cover(xs, ys, 8.0), plain.cover(xs, ys, 8.0), atol=1e-6)

  def test_across_is_positive_to_the_side_that_the_course_along_points_to_wherever_it_turns(self):
    t = np.arange(0.0, 1200.0, 25.0)
    path = np.stack([t, 300.0 * (1.0 - np.cos(t / 400.0))], axis=1)    # it bends away to the north
    mine = self.course(path)
    out, across = mine.coords(np.array([500.0]), np.array([300.0 * (1.0 - np.cos(500.0 / 400.0)) + 20.0]))
    slant = np.cos(np.arctan(300.0 / 400.0 * np.sin(500.0 / 400.0)))      # the perpendicular is shorter than the way up, on a slope
    self.assertAlmostEqual(float(across[0]), 20.0 * slant, delta=1.0)
    out, across = mine.coords(np.array([500.0]), np.array([300.0 * (1.0 - np.cos(500.0 / 400.0)) - 20.0]))
    self.assertAlmostEqual(float(across[0]), -20.0 * slant, delta=1.0)

  def test_the_axis_is_the_path_and_goes_straight_on_past_its_end(self):
    path = np.stack([np.arange(0.0, 500.0, 25.0), np.arange(0.0, 500.0, 25.0) * 0.5], axis=1)
    mine = self.course(path, 2000.0)
    x, y = mine.axis(np.array([100.0, 200.0]))
    np.testing.assert_allclose(y / x, [0.5, 0.5], atol=1e-6)
    self.assertLessEqual(mine.length, float(mine.arc[-1]), "its length is no more than its path's")
    x, y = mine.axis(np.array([mine.arc[-1] + 100.0]))
    self.assertGreater(float(x[0]), float(path[-1][0]))

  def test_windows_are_the_squares_of_the_world_that_it_runs_through_and_no_more(self):
    t = np.arange(-3500.0, 3500.0, 25.0)
    path = np.stack([t, t], axis=1)      # across the world's corners
    mine = self.course(path, 10000.0)
    windows = mine.windows(HALF, 512, 10000.0, block=32)
    texel = 2 * HALF / 512
    self.assertGreater(len(windows), 10)
    full = (max(r1 for r0, r1, c0, c1 in windows) - min(r0 for r0, r1, c0, c1 in windows)) * (max(c1 for r0, r1, c0, c1 in windows) - min(c0 for r0, r1, c0, c1 in windows))
    self.assertLess(sum((r1 - r0) * (c1 - c0) for r0, r1, c0, c1 in windows), 0.5 * full)
    for r0, r1, c0, c1 in windows[::5]:
      x, y = ((c0 + c1) / 2) * texel - HALF, HALF - ((r0 + r1) / 2) * texel
      self.assertLess(float(mine.tree.query([x, y])[0]), 32 * texel * 2 ** 0.5 / 2 + 300.0)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RiverCoursesOverValleysTest(unittest.TestCase):

  def terrain(self):
    """A map 4000 across, its river leaving by the east on the valley's floor, a road leaving by the west, and a lake that the border cuts."""
    t = np.zeros((64, 64, 3), np.uint8)
    row = int(round((2000.0 - float(valley_floor(2000.0))) / 4000.0 * 64))
    t[row - 1:row + 1, 56:, 2] = 255
    t[32, :8, 0] = 255
    return t

  def valleys(self):
    return ringvalleys.Valleys(world(True), HALF)

  def test_without_valleys_the_river_goes_straight_and_with_them_along_the_valley(self):
    straight, _ = ringlines.world_courses(self.terrain(), 4000.0)
    along, _ = ringlines.world_courses(self.terrain(), 4000.0, valleys=self.valleys())
    self.assertNotIsInstance(straight[0], ringlines.PathCourse)
    self.assertIsInstance(along[0], ringlines.PathCourse)
    self.assertAlmostEqual(along[0].width, straight[0].width)
    x, y = along[0].axis(np.array([3000.0]))
    self.assertLess(abs(float(y[0]) - float(valley_floor(x[0]))), 150.0)

  def test_a_lake_and_a_river_that_a_join_bends_are_left_as_they_were(self):
    t = np.zeros((64, 64, 3), np.uint8)
    t[20:22, 56:, 2] = 255
    t[40:44, 56:, 2] = 255
    rivers, _ = ringlines.world_courses(t, 4000.0, lakes=[0], valleys=self.valleys())
    self.assertFalse(isinstance(rivers[0], ringlines.PathCourse))
    self.assertTrue(isinstance(rivers[1], ringlines.PathCourse))
    joined, _ = ringlines.world_courses(t, 4000.0, keep=[0, 1], joins=[(0, 1, 1000.0)], reach=3000.0, valleys=self.valleys())
    self.assertFalse(any(isinstance(r, ringlines.PathCourse) for r in joined))

  def headed(self, steps: int):
    """A stand-in for the valleys, whose way from a river's exit ends after `steps` of 25 units: the head of its valley."""
    class Valleys:
      def follow(self, point, out, length, **rules):
        return np.array([[point[0] + 25.0 * i, point[1]] for i in range(steps)]), True

      def height(self, x, y):
        return np.zeros(np.shape(x))
    return Valleys()

  def test_a_river_that_is_kept_to_the_worlds_edge_and_whose_valley_ends_short_is_an_error_that_says_where(self):
    with self.assertRaises(TerrainError) as raised:
      ringlines.world_courses(self.terrain(), 4000.0, keep=[0], reach=3000.0, valleys=self.headed(10))
    message = str(raised.exception)
    self.assertIn("river 0", message)
    self.assertIn("ends 225 out", message)
    self.assertIn("(2225, ", message.replace("(2224.9", "(2225").replace("(2225.0", "(2225"))
    # one whose valley goes the whole way is none
    rivers, _ = ringlines.world_courses(self.terrain(), 4000.0, keep=[0], reach=1500.0, valleys=self.valleys())
    self.assertIsInstance(rivers[0], ringlines.PathCourse)
    self.assertGreaterEqual(rivers[0].length, 1500.0 - 1.0)

  def test_a_river_is_described_by_its_number_its_width_and_where_it_ends(self):
    rivers, _ = ringlines.world_courses(self.terrain(), 4000.0, keep=[0], reach=3000.0)
    text = ringlines.describe(rivers[0])
    self.assertIn("river 0", text)
    self.assertIn("3000 units out", text)
    x, y = rivers[0].axis(np.array([3000.0]))
    self.assertIn(f"ends at ({float(x[0]):.0f}, {float(y[0]):.0f})", text)

  def test_a_river_that_ends_at_the_head_of_its_valley_tapers_to_nothing_and_does_not_stop_at_a_share_of_its_width(self):
    rivers, _ = ringlines.world_courses(self.terrain(), 4000.0, valleys=self.headed(10))
    river = rivers[0]
    self.assertIsInstance(river, ringlines.PathCourse)
    self.assertLess(river.length, ringlines.RIVER_LENGTH)
    self.assertEqual(float(river.scale(0.0)), 1.0)
    self.assertEqual(float(river.scale(river.length)), 0.0)
    self.assertEqual(float(river.half_width(river.length)), 0.0)
    self.assertLess(float(river.scale(0.95 * river.length)), ringlines.RIVER_LEAST)
    # a river that dies in a field, where there is no valley to end, keeps its share of its width to its end, as it did
    plain, _ = ringlines.world_courses(self.terrain(), 4000.0)
    self.assertEqual(float(plain[0].scale(plain[0].length)), ringlines.RIVER_LEAST)
    # and one whose valley goes on past where it would die is as it was
    long, _ = ringlines.world_courses(self.terrain(), 4000.0, valleys=self.headed(300))
    self.assertEqual(long[0].length, ringlines.RIVER_LENGTH)
    self.assertEqual(float(long[0].scale(long[0].length)), ringlines.RIVER_LEAST)

  def test_a_road_goes_no_farther_than_the_land_lets_it_climb_and_none_is_shorter_than_the_belt(self):
    level = ringvalleys.Valleys(np.full((PIXELS, PIXELS), 100.0), HALF)
    steep = ringvalleys.Valleys(np.tile(np.linspace(0.0, 4000.0, PIXELS), (PIXELS, 1)), HALF)    # a rise of 1 in 2 to the east
    road = lambda: ringlines.Course({"point": (0.0, 0.0), "out": (1.0, 0.0), "along": (0.0, 1.0), "slope": 0.0}, 100, 8.0, 3000.0, 0.0, False)
    self.assertEqual(ringlines.grade_roads([road()], level)[0].length, 3000.0)
    self.assertEqual(ringlines.grade_roads([road()], steep)[0].length, ringlines.ROAD_BELT)
    gentle = ringvalleys.Valleys(np.tile(np.linspace(0.0, 800.0, PIXELS), (PIXELS, 1)), HALF)      # 1 in 10 to the east
    self.assertEqual(ringlines.grade_roads([road()], gentle)[0].length, 3000.0)
    mixed = np.tile(np.linspace(0.0, 800.0, PIXELS), (PIXELS, 1))
    mixed[:, 300:] += (np.arange(PIXELS - 300) * 20.0)[None, :]     # a wall from x = 700 on
    cut = ringlines.grade_roads([road()], ringvalleys.Valleys(mixed, HALF))[0].length
    self.assertGreater(cut, ringlines.ROAD_BELT)
    self.assertLess(cut, 1500.0)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RingHeightsSurveyTest(unittest.TestCase):

  def heights(self, survey):
    size = 1000.0
    n = 33
    axis = np.linspace(-size / 2, size / 2, n)
    x, y = np.meshgrid(axis, axis[::-1])
    own = 200.0 + 0.05 * x
    inside = lambda px, py: 200.0 + 0.05 * np.asarray(px)
    return ringheights.ring_heights(inside, size, (0.0, 400.0), HALF, PIXELS, (0.0, 400.0), 200.0, 50.0, 300.0, 100.0, 300.0, survey=survey)

  def test_with_a_survey_the_coarse_land_is_the_surveys_and_the_ring_is_the_survey_but_for_an_offset_that_dies_away(self):
    axis = np.linspace(-HALF, HALF, PIXELS)
    x, y = np.meshgrid(axis, axis[::-1])
    survey = 200.0 + 0.05 * x + 30.0 * np.sin(y / 500.0)
    ring = self.heights(survey)
    np.testing.assert_allclose(ring[:, 0], survey[:, 0], atol=0.2)       # far from the map
    far = np.abs(x) > 2500.0
    np.testing.assert_allclose(ring[far], survey[far], atol=0.2)
    self.assertFalse(np.allclose(ring, 200.0 + 0.05 * x), "it is not the map's plane")

  def test_the_offset_between_the_survey_and_the_maps_edge_is_gone_at_the_edge(self):
    axis = np.linspace(-HALF, HALF, PIXELS)
    x, y = np.meshgrid(axis, axis[::-1])
    survey = 200.0 + 0.05 * x + 30.0
    ring = self.heights(survey)
    col = int(round((500.0 + HALF) / (2 * HALF) * (PIXELS - 1)))
    row = PIXELS // 2
    self.assertAlmostEqual(float(ring[row, col]), 200.0 + 0.05 * 500.0, delta=2.0)
    self.assertAlmostEqual(float(ring[row, PIXELS - 1]), float(survey[row, PIXELS - 1]), delta=0.5)

  def test_read_survey_gives_heights_in_units_at_the_pixels_asked_smoothed(self):
    with tempfile.TemporaryDirectory() as d:
      path = Path(d, "survey.png")
      raw = np.zeros((65, 65), np.uint16)
      raw[32, 32] = 65535
      Image.fromarray(raw).save(path)
      sharp = ringheights.read_survey(path, (100.0, 300.0), 65, 0.0, 6400.0)
      soft = ringheights.read_survey(path, (100.0, 300.0), 65, 400.0, 6400.0)
      resized = ringheights.read_survey(path, (100.0, 300.0), 129, 0.0, 6400.0)
    self.assertAlmostEqual(float(sharp.max()), 300.0, delta=0.01)
    self.assertAlmostEqual(float(sharp.min()), 100.0, delta=0.01)
    self.assertLess(float(soft.max()), 300.0)
    self.assertEqual(resized.shape, (129, 129))
    self.assertAlmostEqual(float(resized[64, 64]), 300.0, delta=0.5)

  def test_main_with_a_survey_writes_the_ring(self):
    axis = np.linspace(-HALF, HALF, PIXELS)
    x, y = np.meshgrid(axis, axis[::-1])
    with tempfile.TemporaryDirectory() as d:
      d = Path(d)
      Image.fromarray(np.round((200.0 + 0.05 * x) / 400.0 * 65535).astype(np.uint16)).save(d / "survey.png")
      Image.fromarray(np.full((33, 33), 32768, np.uint16)).save(d / "own.png")
      import terrainfu
      code = terrainfu.main(["ring-heights", str(d / "out.png"), "--heightmap", str(d / "own.png"), "--size", "1000", "--z-range", "0", "400", "--ring-size", "8000",
                             "--ring-z-range", "0", "400", "--pixels", str(PIXELS), "--survey", str(d / "survey.png"), "--survey-z-range", "0", "400", "--reach", "300"])
      self.assertEqual(code, 0)
      out = np.asarray(Image.open(d / "out.png"), dtype=np.float64) / 65535.0 * 400.0
    self.assertEqual(out.shape, (PIXELS, PIXELS))
    np.testing.assert_allclose(out[:, 0], (200.0 + 0.05 * x)[:, 0], atol=0.2)
    code = terrainfu.main(["ring-heights", "/nonexistent-dir/out.png", "--heightmap", "x", "--size", "1000", "--z-range", "0", "400", "--ring-z-range", "0", "400", "--survey", "s.png"])
    self.assertEqual(code, 1, "a survey without its z range is refused")


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class WoodsFromAMapTest(unittest.TestCase):

  def test_the_woods_are_the_masks_thinned_by_height_and_eased_in_from_the_edge(self):
    pixels = 128
    heights = np.tile(np.linspace(0.0, 2000.0, pixels), (pixels, 1))       # rising to the east
    with tempfile.TemporaryDirectory() as d:
      path = Path(d, "trees.png")
      Image.fromarray(np.full((64, 64), 255, np.uint8)).save(path)
      woods = ringworld.mapped_woods(path, heights, (1200.0, 1550.0), 100.0, 3200.0, 0.0)
      self.assertEqual(woods.shape, (pixels, pixels))
      low, mid, high = float(woods[0, 10]), float(woods[0, int(1375 / 2000 * 127)]), float(woods[0, 120])
      self.assertAlmostEqual(low, 1.0, delta=0.01)
      self.assertTrue(0.2 < mid < 0.8)
      self.assertAlmostEqual(high, 0.0, delta=0.01)
      unthinned = ringworld.mapped_woods(path, heights, None, 100.0, 3200.0, 0.0)
      self.assertAlmostEqual(float(unthinned.min()), 1.0, delta=0.01)
      eased = ringworld.mapped_woods(path, heights, None, 1600.0, 3200.0, 400.0)
      self.assertEqual(float(eased[pixels // 2, pixels // 2]), 0.0, "none inside the map")
      self.assertAlmostEqual(float(eased[0, 0]), 1.0, delta=0.01)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class FrontAlongARiverTest(unittest.TestCase):

  def test_a_front_that_leaves_near_a_river_that_runs_along_a_valley_goes_on_along_it(self):
    size, pixels = 4000.0, 256
    front = np.zeros((128, 128), np.float32)
    front[52:60, 96:] = 1.0                      # leaves by the east a few hundred units south of the river
    terrain = np.zeros((64, 64, 3), np.uint8)
    row = int(round((2000.0 - float(valley_floor(2000.0))) / 4000.0 * 64))
    terrain[row - 1:row + 1, 56:, 2] = 255
    valleys = ringvalleys.Valleys(world(True), HALF)
    rivers, _ = ringlines.world_courses(terrain, size, valleys=valleys)
    along = ringworld.carry_front(front, size, HALF, pixels, rivers=rivers)
    straight = ringworld.carry_front(front, size, HALF, pixels)
    texel = 2 * HALF / pixels
    # 1000 units out of the map, the straight front is where it left (south of the axis) and the other has come most of the way to the valley's floor
    x = 3000.0
    col = int((x + HALF) / texel)
    rows_along = np.flatnonzero(along[:, col] > 0.5)
    rows_straight = np.flatnonzero(straight[:, col] > 0.5)
    self.assertGreater(len(rows_along), 0)
    y_along = HALF - (rows_along.mean() + 0.5) * texel
    y_straight = HALF - (rows_straight.mean() + 0.5) * texel
    self.assertLess(abs(y_along - float(valley_floor(x))), abs(y_straight - float(valley_floor(x))))
    self.assertLess(abs(y_along - float(valley_floor(x))), 0.75 * abs(y_straight - float(valley_floor(x))))


if __name__ == "__main__":
  unittest.main()
