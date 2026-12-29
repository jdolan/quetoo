import math
import unittest

import mapfile

try:
  import numpy as np
  import scipy  # noqa: F401
  import skimage  # noqa: F401
  from skimage.draw import line as draw_line
  from terrainfu import aerodromes
except ImportError:
  np = aerodromes = None

SIZE = 6000.0  # the world's extent, in units
PIXELS = 768  # 7.8 units to a pixel


def part(*fields, box=(368.73, 184.36)):
  """A scenario part of aerodromes: each (name, team, x, y, heading), a box whose half extents along x and y are `box`'s (the
  box lies along the world's axes, whatever way the field faces), eight spawns along its rear and four hangars behind them."""
  text = []
  for name, team, x, y, heading in fields:
    text.append(f'{{\n"classname" "func_aerodrome_team{team}"\n"targetname" "{name}"\n"origin" "{x} {y} 10"\n'
                f'"mins" "{-box[0]} {-box[1]} -5"\n"maxs" "{box[0]} {box[1]} 25"\n}}\n')
    sign = 1 if heading == 0 else -1
    for k in range(8):
      text.append(f'{{\n"classname" "info_aircraft_spawn"\n"target" "{name}"\n'
                  f'"origin" "{x - sign * 300} {y - 165 + k * 47} 10"\n"angles" "0 {heading} 0"\n}}\n')
    for k in range(4):
      text.append(f'{{\n"classname" "func_hangar"\n"origin" "{x - sign * 355} {y - 105 + k * 70} 10"\n"angle" "{heading}"\n}}\n')
  return mapfile.parse_map("".join(text))


def world(roads=(), water=(), woods=()):
  """A terrain map of 1 for the roads, each a polyline of (x, y) in units, and the rectangles (x0, y0, x1, y1) of water and
  woods."""
  t = np.zeros((PIXELS, PIXELS, 3))
  unit = (PIXELS - 1) / SIZE

  def pixel(x, y):
    return int(round((SIZE / 2 - y) * unit)), int(round((x + SIZE / 2) * unit))

  for points in roads:
    for (xa, ya), (xb, yb) in zip(points[:-1], points[1:]):
      (ra, ca), (rb, cb) = pixel(xa, ya), pixel(xb, yb)
      rr, cc = draw_line(ra, ca, rb, cb)
      for d in (0, 1):
        t[np.clip(rr + d, 0, PIXELS - 1), cc, 0] = 1.0
        t[rr, np.clip(cc + d, 0, PIXELS - 1), 0] = 1.0
  for channel, rects in ((2, water), (1, woods)):
    for x0, y0, x1, y1 in rects:
      (r1, c0), (r0, c1) = pixel(x0, y0), pixel(x1, y1)
      t[r0:r1 + 1, c0:c1 + 1, channel] = 1.0
  return t


def lay(terrain, fields, heights=None, **kw):
  if heights is None:
    heights = np.zeros((64, 64))
  return aerodromes.lay(terrain, heights, SIZE, (0, 100), fields, **kw)


@unittest.skipIf(aerodromes is None, "needs numpy, scipy and scikit-image")
class FieldsTest(unittest.TestCase):

  def test_a_field_is_read_with_its_heading_its_spawns_and_the_hangars_nearest_it(self):
    fields = {f.name: f for f in aerodromes.read_fields(part(("a", 1, -1500, 0, 0), ("b", 2, 1500, 400, 180)))}
    self.assertEqual(set(fields), {"a", "b"})
    self.assertEqual(fields["a"].heading, 0.0)
    self.assertEqual(fields["b"].heading, 180.0)
    self.assertEqual(len(fields["a"].spawns), 8)
    self.assertEqual(len(fields["a"].hangars), 4)
    self.assertAlmostEqual(fields["a"].half_length, 368.73)
    self.assertAlmostEqual(fields["a"].half_width, 184.36)

  def test_a_box_that_lies_across_the_heading_is_read_by_its_extent_along_it(self):
    # the entity's box lies along the world's axes, so a field that faces north on a box 187.5 wide and 375 long, as Argonne's do, is 375 long
    f = aerodromes.read_fields(part(("a", 1, 0, 0, 90), box=(187.5, 375.0)))[0]
    self.assertAlmostEqual(f.half_length, 375.0)
    self.assertAlmostEqual(f.half_width, 187.5)
    f = aerodromes.read_fields(part(("a", 1, 0, 0, 270), box=(187.5, 375.0)))[0]
    self.assertAlmostEqual(f.half_length, 375.0)
    self.assertAlmostEqual(f.half_width, 187.5)

  def test_the_zone_holds_the_whole_box_whatever_way_the_field_faces(self):
    # a field that faces a little off the axes, as most do, has a box that no rectangle along its heading of the box's own size holds
    for box in ((375.0, 187.5), (187.5, 375.0)):
      for heading in (0, 8, 15, 20, 90, 110, 200, 340):
        f = aerodromes.read_fields(part(("a", 1, 100, 200, heading), box=box))[0]
        zone = f.zone()
        for sx, sy in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
          x, y = 100 + sx * box[0], 200 + sy * box[1]
          sides = [(bx - ax) * (y - ay) - (by - ay) * (x - ax) for (ax, ay), (bx, by) in zip(zone, zone[1:] + zone[:1])]
          self.assertTrue(all(c >= -1e-6 for c in sides) or all(c <= 1e-6 for c in sides), (box, heading, sx, sy))

  def test_the_road_ends_beyond_the_zone_where_the_box_reaches_farther_back_than_the_hangars(self):
    for heading in (0.0, 90.0, 180.0, 270.0):
      f = aerodromes.Field("a", "1", 100.0, 200.0, 400.0, 100.0, heading)
      # two hangars whose back wall is 215 along the heading behind the origin, and the box 400
      f.hangars = [f.world(-200.0, -50.0), f.world(-200.0, 50.0)]
      for end in f.ends():
        u, _ = f.local(*end)
        self.assertLess(u, -400.0 - aerodromes.REAR, heading)
        self.assertAlmostEqual(u, -400.0 - aerodromes.APRON, places=6)
      # and where the hangars stand behind the box's rear, as they have, the road ends behind them as it did
      g = aerodromes.Field("b", "1", 0.0, 0.0, 100.0, 50.0, heading)
      g.hangars = [g.world(-200.0, -20.0), g.world(-200.0, 20.0)]
      for end in g.ends():
        self.assertAlmostEqual(g.local(*end)[0], -200.0 - aerodromes.HANGAR_DEPTH - aerodromes.APRON, places=6)

  def test_the_road_ends_behind_the_end_hangars_whichever_way_the_field_faces(self):
    for heading, sign in ((0, 1), (180, -1)):
      f = aerodromes.read_fields(part(("a", 1, 100, 200, heading)))[0]
      ends = f.ends()
      self.assertEqual(len(ends), 2)
      for x, y in ends:
        u, v = f.local(x, y)
        # the back wall is 355 + the hangar's depth behind the origin, and the apron 22 beyond it
        self.assertAlmostEqual(u, -(355 + aerodromes.HANGAR_DEPTH + aerodromes.APRON), places=3)
        self.assertAlmostEqual(abs(v), 105.0, places=3)
      self.assertAlmostEqual(ends[0][0], 100 - sign * (355 + aerodromes.HANGAR_DEPTH + aerodromes.APRON), places=3)

  def test_the_zone_and_the_line_hold_the_landing_ground_and_the_axis_beyond_it(self):
    f = aerodromes.read_fields(part(("a", 1, 0, 0, 0)))[0]
    xs = [p[0] for p in f.zone()]
    ys = [p[1] for p in f.zone()]
    self.assertAlmostEqual(max(xs), 368.73 + aerodromes.FRONT)
    self.assertAlmostEqual(max(ys), 184.36 + aerodromes.SIDE)
    self.assertLess(min(xs), -368.73 - aerodromes.REAR + 1e-6)
    line = f.line()
    self.assertAlmostEqual(max(p[0] for p in line), 368.73 + aerodromes.FRONT + aerodromes.LINE)
    self.assertAlmostEqual(max(p[1] for p in line), aerodromes.LINE_WIDTH)

  def test_an_air_start_with_no_box_has_no_ground_and_is_left_out(self):
    sky = ('{\n"classname" "func_aerodrome_team2"\n"targetname" "air"\n"origin" "8500 4500 3500"\n}\n'
           '{\n"classname" "info_aircraft_spawn"\n"target" "air"\n"origin" "8500 4500 3500"\n"angles" "0 180 0"\n}\n')
    fields = aerodromes.read_fields(list(mapfile.parse_map(sky)) + list(part(("a", 1, -1500, 0, 0))))
    self.assertEqual([f.name for f in fields], ["a"])
    # and a part with air starts alone has no field to lay a road to
    with self.assertRaisesRegex(aerodromes.AerodromesError, "no func_aerodrome"):
      aerodromes.read_fields(mapfile.parse_map(sky))

  def test_no_aerodrome_is_an_error(self):
    with self.assertRaisesRegex(aerodromes.AerodromesError, "no func_aerodrome"):
      aerodromes.read_fields(mapfile.parse_map('{\n"classname" "info_null"\n"origin" "0 0 0"\n}\n'))


@unittest.skipIf(aerodromes is None, "needs numpy, scipy and scikit-image")
class LayTest(unittest.TestCase):
  FIELD = ("a", 1, -1500, 0, 0)

  def road(self, **kw):
    """A road from north to south, 2500 units east of the field's origin."""
    return world(roads=[[(1000, -2800), (1000, 2800)]], **kw)

  def test_a_road_goes_from_behind_the_hangars_to_the_nearest_road_and_ends_there(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    laid, made = lay(self.road(), fields)
    (t,) = made
    self.assertEqual(t.problems, [])
    self.assertLess(min(math.dist(t.end, e) for e in fields[0].ends()), 1.0)
    self.assertLess(abs(t.join[0] - 1000), 8.0)
    self.assertGreater(t.length, 2500.0)
    self.assertGreater(float(laid.max()), 0.9)

  def band(self, gap=None):
    """The front: a band of mask 1 from x -500 to -300, between the field and the road, the whole height of the map, or but for
    a gap between y = `gap`'s two ends."""
    front = np.zeros((PIXELS, PIXELS))
    col = lambda x: int((x + SIZE / 2) / SIZE * PIXELS)
    row = lambda y: int((SIZE / 2 - y) / SIZE * PIXELS)
    front[:, col(-500):col(-300)] = 1.0
    if gap:
      front[row(gap[1]):row(gap[0]), col(-500):col(-300)] = 0.0
    return front

  def test_the_front_is_a_wall_that_the_road_goes_round_as_it_goes_round_a_river(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    _, (straight,) = lay(self.road(), fields)
    front = self.band(gap=(2300, 2900))
    _, (round_it,) = lay(self.road(), fields, front=front)
    self.assertEqual(round_it.problems, [])
    grid = aerodromes.Grid(PIXELS, SIZE)
    for c, r in round_it.points:
      x, y = grid.world(c, r)
      self.assertLess(front[int(round(r)), int(round(c))], aerodromes.FRONT_WALL, (x, y))
    self.assertTrue(any(grid.world(*p)[1] > 2300 for p in round_it.points))
    self.assertGreater(round_it.length, straight.length + 1000.0)

  def test_a_field_that_the_front_shuts_in_is_left_without_a_road_and_said(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    shut = self.band()
    with self.assertRaisesRegex(aerodromes.Unreachable, "^a: no road that it could join is within reach"):
      lay(self.road(), fields, front=shut)
    left = []
    laid, made = lay(self.road(), fields, front=shut, left=left)
    self.assertEqual(made, [])
    self.assertEqual([name for name, _ in left], ["a"])
    self.assertIn("front", left[0][1])
    self.assertEqual(float(laid.max()), 0.0)
    # one field on each side of it: the one that the road is beside has its road, the other none
    both = aerodromes.read_fields(part(self.FIELD, ("b", 2, 1500, 600, 180)))
    left = []
    _, made = lay(self.road(), both, front=shut, left=left)
    self.assertEqual([(t.name) for t in made], ["b"])
    self.assertEqual([name for name, _ in left], ["a"])

  def test_ground_steeper_than_fifteen_degrees_costs_a_road_a_good_deal_more(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    grid = aerodromes.Grid(PIXELS, SIZE)
    cell = SIZE / (PIXELS - 1)
    terrain = np.zeros((PIXELS, PIXELS, 3))

    def cost(degrees):
      # a ramp up from west to east at this slope
      z = np.tile(np.arange(PIXELS) * cell * math.tan(math.radians(degrees)), (PIXELS, 1))
      free, _ = aerodromes.cost_grid(terrain, z, grid, fields)
      return float(free[PIXELS // 2, PIXELS // 2 + 100])

    self.assertGreater(cost(aerodromes.STEEP + 1.0) - cost(aerodromes.STEEP - 1.0), aerodromes.STEEP_COST)
    # and steepness is no more than the quadratic cost's below it
    self.assertLess(cost(aerodromes.STEEP - 1.0) - cost(aerodromes.STEEP - 2.0), 10.0)

  def test_ground_steeper_than_the_wall_is_one_to_a_road_that_an_old_road_on_it_is_not(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    grid = aerodromes.Grid(PIXELS, SIZE)
    cell = SIZE / (PIXELS - 1)
    terrain = np.zeros((PIXELS, PIXELS, 3))
    terrain[:, PIXELS // 2 + 100, 0] = 1.0  # an old road up the ramp
    for degrees, wall in ((aerodromes.STEEP_WALL - 1.0, False), (aerodromes.STEEP_WALL + 1.0, True)):
      z = np.tile(np.arange(PIXELS) * cell * math.tan(math.radians(degrees)), (PIXELS, 1))
      _, forbidden = aerodromes.cost_grid(terrain, z, grid, fields)
      self.assertEqual(bool(forbidden[PIXELS // 2, PIXELS // 2 - 100]), wall)
      _, lower = aerodromes.cost_grid(terrain, z, grid, fields, steep_wall=aerodromes.STEEP_WALL - 5.0)
      self.assertEqual(bool(lower[PIXELS // 2, PIXELS // 2 - 100]), degrees > aerodromes.STEEP_WALL - 5.0)
      # an old road is where it is, and a road that joins it may end on it
      self.assertFalse(forbidden[PIXELS // 2, PIXELS // 2 + 100])

  def test_it_keeps_out_of_the_landing_ground_and_does_not_cross_its_line(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    _, (t,) = lay(self.road(), fields)
    grid = aerodromes.Grid(PIXELS, SIZE)
    f = fields[0]
    sides = set()
    for c, r in t.points:
      x, y = grid.world(c, r)
      u, v = f.local(x, y)
      self.assertFalse(-f.half_length < u < f.half_length and abs(v) < f.half_width, (x, y))
      if abs(u) < f.half_length + aerodromes.FRONT + aerodromes.LINE:
        sides.add(v > 0)
    # all of it, where it runs beside the line, is on one side of it
    self.assertEqual(len(sides), 1)

  def test_it_is_drawn_two_texels_wide_by_the_width_it_is_given(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    narrow, _ = lay(self.road(), fields, width=8.0)
    wide, _ = lay(self.road(), fields, width=24.0)
    self.assertGreater(float((wide > 0.5).sum()), 1.8 * float((narrow > 0.5).sum()))

  def test_it_will_not_cross_a_river_and_says_which_field_has_no_road_to_join(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    river = world(roads=[[(1000, -2800), (1000, 2800)]], water=[(-400, -3000, -300, 3000)])
    with self.assertRaisesRegex(aerodromes.AerodromesError, "^a: no road that it could join"):
      lay(river, fields)

  def test_a_field_named_to_wade_has_its_road_through_the_river_that_cuts_it_off(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    river = world(roads=[[(1000, -2800), (1000, 2800)]], water=[(-400, -3000, -300, 3000)])
    left = []
    _, none = lay(river, fields, left=left)
    self.assertEqual(none, [])
    laid, (t,) = lay(river, fields, wade={"a"})
    self.assertEqual(t.problems, [])
    self.assertGreater(t.wet, 60.0)
    self.assertLess(t.wet, 200.0)
    self.assertGreater(float(laid.max()), 0.9)

  def test_it_goes_round_a_building_on_its_way(self):
    fields = aerodromes.read_fields(part(("a", 1, -1500, 0, 0)))
    _, (free,) = lay(self.road(), fields)
    # a building on the way, just where the free road passes
    x, y = grid_point(free, 0.55)
    _, (round_it,) = lay(self.road(), fields, buildings=[(x, y, 80.0)])
    grid = aerodromes.Grid(PIXELS, SIZE)
    for c, r in round_it.points:
      self.assertGreaterEqual(math.dist(grid.world(c, r), (x, y)), 80.0 - 1.0)
    self.assertEqual(round_it.problems, [])

  def test_a_second_field_joins_the_first_ones_road_where_that_is_nearer(self):
    fields = aerodromes.read_fields(part(("a", 1, -1500, 0, 0), ("b", 1, -1500, -900, 0)))
    _, (a, b) = lay(self.road(), fields)
    self.assertEqual(a.problems + b.problems, [])
    self.assertGreater(b.shared, 0.0)

  def test_only_the_fields_asked_for_are_laid(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    _, (t,) = lay(self.road(), fields, only={"a"})
    _, none = lay(self.road(), fields, only={"zzz"})
    self.assertEqual(none, [])
    self.assertEqual(t.name, "a")

  def test_buildings_all_about_the_apron_leave_no_place_to_end_a_road(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    # buildings all about the apron: no road may end there
    ends = fields[0].ends()
    around = [(x + dx, y + dy, 40.0) for x, y in ends for dx in (-30, 0, 30) for dy in (-30, 0, 30)]
    with self.assertRaises(aerodromes.AerodromesError):
      lay(self.road(), fields, buildings=around)

  def test_smoothing_keeps_the_ends_and_rounds_a_corner_by_a_few_cells(self):
    corner = [(float(i), 0.0) for i in range(30)] + [(29.0, float(j)) for j in range(1, 30)]
    out = np.array(aerodromes.smooth_path(corner))
    np.testing.assert_allclose(out[0], corner[0])
    np.testing.assert_allclose(out[-1], corner[-1])
    self.assertEqual(len(out), len(corner))
    # the corner's tip is cut, by less than the smoothing's own few cells
    cut = math.dist(out[29], (29.0, 0.0))
    self.assertGreater(cut, 0.5)
    self.assertLess(cut, 3.0 * aerodromes.SMOOTH)

  def test_a_line_in_the_landing_ground_across_the_line_or_in_the_water_is_reported(self):
    fields = aerodromes.read_fields(part(self.FIELD))
    grid = aerodromes.Grid(PIXELS, SIZE)
    water = world(water=[(0, -100, 200, 100)])
    f = fields[0]

    def through(points):
      return aerodromes.Approach("a", points[0], points[-1], [grid.pixel(*p) for p in points], 0.0, 0.0, 0, 0.0)

    inside = through([(f.x - 100, f.y), (f.x + 100, f.y)])
    self.assertTrue(any("landing ground" in v for v in aerodromes.violations(inside, f, fields, grid, np.zeros_like(water))))
    across = through([(f.x - 600, f.y - 100), (f.x - 600, f.y + 100)])
    self.assertTrue(any("line" in v for v in aerodromes.violations(across, f, fields, grid, np.zeros_like(water))))
    wet = through([(-100, 0), (300, 0)])
    self.assertTrue(any("water" in v for v in aerodromes.violations(wet, f, fields, grid, water)))
    clean = through([(f.x - 900, f.y + 400), (f.x + 900, f.y + 400)])
    self.assertEqual(aerodromes.violations(clean, f, fields, grid, np.zeros_like(water)), [])
    # round the wall's end, a road comes back on the far side without crossing it
    tip = f.half_length + aerodromes.FRONT + aerodromes.LINE + 100
    around = through([(f.x - tip, f.y - 100), (f.x - tip, f.y + 100)])
    self.assertEqual(aerodromes.violations(around, f, fields, grid, np.zeros_like(water)), [])


@unittest.skipIf(aerodromes is None, "needs numpy, scipy and scikit-image")
class LinkTest(unittest.TestCase):
  """A road that joins a piece that the painting leaves apart from the net."""
  FIELD = ("a", 1, -2400, 1500, 0)

  def apart(self, **kw):
    """The net, a road from north to south at x = 1500, and a piece, a road from west to east at y = -1500, from x = -2000 to -800."""
    return world(roads=[[(1500, -2800), (1500, 2800)], [(-2000, -1500), (-800, -1500)]], **kw)

  def link(self, terrain, a=(-800, -1500), b=(1500, 0), **kw):
    return lay(terrain, [], links=[(a, b)], **kw)

  def test_a_link_runs_from_the_piece_to_the_net_and_ends_on_each(self):
    laid, (t,) = self.link(self.apart())
    self.assertEqual(t.problems, [])
    self.assertLess(abs(t.join[0] - 1500), 10.0)
    self.assertLess(abs(t.end[1] + 1500), 10.0)
    self.assertGreater(t.length, 2200.0)
    self.assertGreater(float(laid.max()), 0.9)

  def test_it_starts_from_the_whole_of_the_piece_and_so_from_the_nearest_end_of_it(self):
    # the point is at the piece's far, western end; the link leaves its eastern, near one
    _, (t,) = self.link(self.apart(), a=(-2000, -1500))
    self.assertGreater(t.end[0], -900.0)

  def test_it_goes_round_a_river_and_does_not_cross_it(self):
    river = self.apart(water=[(-500, -2000, -400, 600)])
    _, (t,) = self.link(river)
    grid = aerodromes.Grid(PIXELS, SIZE)
    self.assertEqual(t.problems, [])
    for c, r in t.points:
      x, y = grid.world(c, r)
      self.assertFalse(-500 <= x <= -400 and -2000 <= y <= 600, (x, y))

  def test_a_river_that_leaves_no_way_is_said_and_the_link_left_off(self):
    wall = self.apart(water=[(-500, -3000, -400, 3000)])
    left = []
    laid, none = self.link(wall, left=left)
    self.assertEqual(none, [])
    self.assertEqual(float(laid.max()), 0.0)
    self.assertRegex(left[0][1], "no road that it could join")
    with self.assertRaisesRegex(aerodromes.AerodromesError, "no road that it could join"):
      self.link(wall)

  def test_it_meets_the_road_and_not_the_tip_of_a_stub_the_roadnet_cuts_back_as_a_spur(self):
    # a stub of 30 units branches from the net's road, east, at y = 0, and a piece lies further east: nearest the piece is the stub's tip
    terrain = world(roads=[[(1500, -2800), (1500, 2800)], [(1500, 0), (1530, 0)], [(2300, 0), (2800, 0)]])
    _, (t,) = self.link(terrain, a=(2800, 0), b=(1500, 1500))
    self.assertLess(t.join[0], 1500 + 12.0)

  def test_a_crossing_goes_through_the_water_where_a_link_will_not(self):
    # a river 100 units wide across the whole map, but for a ford 40 wide at y = -1000
    river = self.apart(water=[(-500, -3000, -400, -1050), (-500, -950, -400, 3000), (-500, -1050, -400, -950)])
    left = []
    _, none = self.link(river, left=left)
    self.assertEqual(none, [])
    laid, (t,) = lay(river, [], links=[((-800, -1500), (1500, 0), True)])
    self.assertEqual(t.problems, [])
    self.assertTrue(t.name.startswith("cross"))
    grid = aerodromes.Grid(PIXELS, SIZE)
    wet = [grid.world(c, r) for c, r in t.points if -500 <= grid.world(c, r)[0] <= -400]
    self.assertTrue(wet)
    self.assertGreater(float(laid.max()), 0.9)

  def test_two_points_on_one_road_are_a_road_laid_over_it_that_heals_a_pinch(self):
    left = []
    laid, (t,) = self.link(self.apart(), a=(1500, -1000), b=(1500, 1000), left=left)
    self.assertEqual(left, [])
    self.assertLess(abs(t.length - 2000.0), 60.0)
    self.assertGreater(float(laid.max()), 0.9)

  def test_two_points_too_near_on_one_road_are_no_road(self):
    left = []
    _, none = self.link(self.apart(), a=(1500, -10), b=(1500, 10), left=left)
    self.assertEqual(none, [])
    self.assertRegex(left[0][1], "one already")

  def test_a_point_far_from_any_road_is_no_link(self):
    left = []
    _, none = self.link(self.apart(), a=(-1500, 2500), left=left)
    self.assertEqual(none, [])
    self.assertRegex(left[0][1], "no road within")

  def test_a_road_that_a_river_cuts_is_two_pieces_and_is_linked_round_the_water(self):
    # one painted road, but for its crossing of the water: the two halves are not one road, as the roadnet cuts them
    cut = world(roads=[[(-2000, -1500), (2000, -1500)]], water=[(-100, -1700, 0, -1300)])
    left = []
    _, (t,) = self.link(cut, a=(-1000, -1500), b=(1000, -1500), left=left)
    self.assertEqual(left, [])
    self.assertEqual(t.problems, [])


@unittest.skipIf(aerodromes is None, "needs numpy, scipy and scikit-image")
class VergesTest(unittest.TestCase):
  FIELD = ("a", 1, -1500, 0, 0)

  def setUp(self):
    self.fields = aerodromes.read_fields(part(self.FIELD))
    self.texel = SIZE / PIXELS
    self.xs = -SIZE / 2 + (np.arange(PIXELS) + 0.5) * self.texel
    self.ys = SIZE / 2 - (np.arange(PIXELS) + 0.5) * self.texel

  def verges(self, laid_roads, old_roads=(), **kw):
    terrain = world(roads=old_roads, woods=kw.pop("woods", ()), water=kw.pop("water", ()))
    laid = world(roads=laid_roads)[..., 0]
    zero = np.zeros((PIXELS, PIXELS))
    return aerodromes.verges(terrain, zero > 0, zero, laid, SIZE, 1918, self.fields, kw.pop("footprints", ()),
                         kw.pop("points", ()), **kw)

  def test_beside_the_lines_middle_trees_stand_as_far_as_the_landing_ground_allows(self):
    f = self.fields[0]
    # 350 units from the box's side and past its end, where the line runs on for 300: beyond the 300 that the box is kept
    # clear by, and 400 from the line's ends
    y = f.half_width + 25 + 350
    layer = self.verges([[(f.x - 200, y), (f.x + 200, y)]], share=1.0)
    self.assertTrue(self.where(layer, f.x - 300, y - 40, f.x + 300, y + 40).any())

  def where(self, layer, x0, y0, x1, y1):
    """The layer's pixels inside a rectangle of the world."""
    cols = (self.xs >= x0) & (self.xs <= x1)
    rows = (self.ys >= y0) & (self.ys <= y1)
    return layer[np.ix_(rows, cols)]

  def test_trees_line_the_new_roads_sides_a_little_off_the_road_and_nowhere_else(self):
    layer = self.verges([[(-2800, 2000), (2800, 2000)]])
    self.assertGreater(float((layer >= 0.5).sum()), 100)
    yy, xx = np.nonzero(layer >= 0.5)
    ys = self.ys[yy]
    # the road's two rows of pixels are drawn at 1996 and 1988, its middle at 1992: the trees stand from the pixels beside
    # it to a dozen units beyond, and none on it
    along = np.abs(self.xs[xx]) < 2780
    self.assertTrue(np.all(np.abs(ys - 1992.2)[along] > 7.0))
    self.assertTrue(np.all(np.abs(ys - 1992.2) < 28.0))
    # the road's end is rounded by the row, and nothing goes on beyond it
    self.assertTrue(np.all(np.abs(self.xs[xx]) < 2850))

  def test_a_share_of_the_road_is_lined_in_long_stretches(self):
    layer = self.verges([[(-2800, 2000), (2800, 2000)]], share=0.55)
    strip = self.where(layer, -2800, 1960, 2800, 2040)
    # the share of the columns along the road, with a tree beside it on either side
    column = (strip >= 0.5).any(axis=0)
    self.assertGreater(float(column.mean()), 0.35)
    self.assertLess(float(column.mean()), 0.75)
    # in stretches, and not at random: the changes between lined and bare are few
    self.assertLess(int(np.count_nonzero(np.diff(column.astype(int)))), 16)
    none = self.verges([[(-2800, 2000), (2800, 2000)]], share=0.0)
    self.assertFalse(none.any())

  def test_none_is_laid_beside_an_old_road_or_where_no_road_is_new(self):
    layer = self.verges([[(1000, -2800), (1000, 2800)]], old_roads=[[(1000, -2800), (1000, 2800)]])
    self.assertFalse(layer.any())
    self.assertFalse(self.verges([]).any())

  def test_none_within_300_of_the_landing_ground_nor_of_the_ends_of_the_line(self):
    f = self.fields[0]
    near_box = [(f.x - 300, 420), (f.x + 300, 420)]
    layer = self.verges([near_box, [(-2600, 150), (-2300, 150)], [(-2450, 700), (-2050, 700)]])
    self.assertFalse(self.where(layer, -2700, 100, -2200, 200).any())
    self.assertFalse(self.where(layer, f.x - 320, 380, f.x + 320, 460).any())
    # a road farther than that from the line is lined, as it would be anywhere
    self.assertTrue(self.where(layer, -2500, 650, -2000, 750).any())

  def test_none_in_the_woods_the_water_or_by_a_building_a_gun_or_a_nest(self):
    road = [[(-2800, 2000), (2800, 2000)]]
    full = self.verges(road, share=1.0)
    self.assertGreater(float(self.where(full, 300, 1960, 500, 2040).sum()), 10.0)
    woods = self.verges(road, share=1.0, woods=[(300, 1900, 500, 2100)])
    self.assertFalse(self.where(woods, 300, 1900, 500, 2100).any())
    wet = self.verges(road, share=1.0, water=[(300, 1900, 500, 2100)])
    self.assertFalse(self.where(wet, 300, 1900, 500, 2100).any())
    # a building's footprint, 30 across by its radius, with a tree's reach about it
    built = self.verges(road, share=1.0, footprints=[(400, 2020, 30.0)])
    self.assertFalse(self.where(built, 400 - 38, 2020 - 38, 400 + 38, 2020 + 38).any())
    self.assertTrue(self.where(built, 600, 1960, 800, 2040).any())
    gun = self.verges(road, share=1.0, points=[(400, 2020)])
    self.assertFalse(self.where(gun, 400 - 38, 2020 - 38, 400 + 38, 2020 + 38).any())

  def test_each_road_is_lined_by_its_own_share_when_the_lines_are_given(self):
    grid = aerodromes.Grid(PIXELS, SIZE)
    roads = [[(-2800, 2000), (-1700, 2000)], [(200, 2000), (1300, 2000)], [(1700, -2000), (2800, -2000)]]
    lines = [[grid.pixel(*p) for p in road] for road in roads]
    layer = self.verges(roads, share=0.55, lines=lines)
    for (x0, y), (x1, _) in roads:
      strip = self.where(layer, x0 + 40, y - 40, x1 - 40, y + 40)
      lined = float((strip >= 0.5).any(axis=0).mean())
      self.assertGreater(lined, 0.3, (x0, y))
      self.assertLess(lined, 0.8, (x0, y))

  def test_the_level_is_found_from_the_new_roads_alone(self):
    # a short road, lined by the same share as a long one, as its own length
    a = self.verges([[(-2800, 2000), (2800, 2000)]], share=0.55)
    b = self.verges([[(-2800, 2000), (-1800, 2000)]], share=0.55)
    ca = (self.where(a, -2800, 1960, -1800, 2040) >= 0.5).any(axis=0).mean()
    cb = (self.where(b, -2800, 1960, -1800, 2040) >= 0.5).any(axis=0).mean()
    self.assertGreater(cb, 0.3)
    self.assertNotEqual(round(float(ca), 3), round(float(cb), 3))


def grid_point(approach, fraction):
  """The world point a fraction of the way along an approach's line."""
  grid = aerodromes.Grid(PIXELS, SIZE)
  k = int(len(approach.points) * fraction)
  return grid.world(*approach.points[k])


if __name__ == "__main__":
  unittest.main()
