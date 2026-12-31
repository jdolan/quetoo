import contextlib
import io
import json
import math
import os
import tempfile
import unittest

import mapfile

try:
  import numpy as np
  import scipy  # noqa: F401
  import skimage  # noqa: F401
  from PIL import Image
  from skimage.draw import line as draw_line
  from terrainfu import roadnet
except ImportError:
  np = Image = roadnet = None

SIZE = 1000.0  # the terrain's extent, in units
IMAGE = 256  # the terrain map's pixels: 3.9 units each
PIXELS = 1024  # the texels that the roads are read at
# a road drawn through (0, 0) lies on the pixel row 128 and column 128, whose centres are this far from the origin
Y0 = SIZE / 2 - 128 * SIZE / (IMAGE - 1)


def terrain(roads=(), water=(), width=3):
  """A terrain map of red roads, each a polyline of points in units from a corner of the image, and blue water, each a
  rectangle of (x0, y0, x1, y1) in units, over black."""
  t = np.zeros((IMAGE, IMAGE, 3), dtype=np.float32)
  per = (IMAGE - 1) / SIZE

  def pixel(x, y):
    return int(round((x + SIZE / 2) * per)), int(round((SIZE / 2 - y) * per))

  for points in roads:
    for (xa, ya), (xb, yb) in zip(points[:-1], points[1:]):
      (ca, ra), (cb, rb) = pixel(xa, ya), pixel(xb, yb)
      rr, cc = draw_line(ra, ca, rb, cb)
      for dr in range(-(width // 2), width // 2 + 1):
        for dc in range(-(width // 2), width // 2 + 1):
          t[np.clip(rr + dr, 0, IMAGE - 1), np.clip(cc + dc, 0, IMAGE - 1), 0] = 1.0
  for x0, y0, x1, y1 in water:
    (c0, r1), (c1, r0) = pixel(x0, y0), pixel(x1, y1)
    t[r0:r1 + 1, c0:c1 + 1, 2] = 1.0
  return t


def fields_of(t):
  return roadnet.read_distances(t, SIZE, PIXELS)


def hub(name, x, y, **keys):
  return roadnet.Hub(name, keys.pop("kind", "village"), float(x), float(y), **keys)


def spec(*hubs, drive="right", links=(), near=roadnet.NEAR, district=0.0):
  return {"drive": drive, "hubs": list(hubs), "links": list(links), "near": near, "district": district}


def named(corners):
  by = {}
  for c in corners:
    by.setdefault(c.name, []).append(c)
  return by


@unittest.skipIf(roadnet is None, "needs numpy, scipy, scikit-image and Pillow")
class RoadnetTest(unittest.TestCase):

  def whole(self, t, **kw):
    return roadnet.build(fields_of(t), spec(), whole=True, **kw)

  def test_a_straight_road_is_one_chain_on_its_centre_that_is_never_more_than_the_gap_apart(self):
    result = self.whole(terrain([[(-450, 0), (450, 0)]]))
    corners = result["corners"]
    self.assertEqual(result["report"].errors, [])
    # nine straights of 100 units cover the road's 880, and a corner is dropped that the straight between its neighbours does without
    self.assertGreaterEqual(len(corners), 9)
    self.assertLessEqual(len(corners), 12)
    by = named(corners)
    for c in corners:
      self.assertLess(abs(c.y - Y0), 1.0)
      if c.target:
        t = by[c.target][0]
        self.assertLessEqual(math.hypot(t.x - c.x, t.y - c.y), roadnet.GAP + 1e-6)
    self.assertGreater(result["report"].kilometres, 0.8)
    self.assertLess(result["report"].kilometres, 0.95)

  def test_a_road_has_no_lane_and_no_reverse_and_two_ends_that_nothing_goes_beyond(self):
    result = self.whole(terrain([[(-450, 0), (450, 0)]]))
    by = named(result["corners"])
    self.assertFalse(any(c.reverse for c in result["corners"]))
    self.assertNotIn("reverse", roadnet.format_file(result, spec(), "m", ""))
    self.assertTrue(all(len(group) == 1 for group in by.values()))
    # the chain is read in one direction only: one corner has no target, and one is targeted by none
    targeted = {c.target for c in result["corners"]}
    self.assertEqual(sum(1 for c in result["corners"] if not c.target), 1)
    self.assertEqual(sum(1 for c in result["corners"] if c.name not in targeted), 1)
    self.assertEqual(result["report"].dead_ends, 2)
    self.assertEqual(len(result["report"].pieces), 1)

  def test_the_side_a_country_drives_on_is_the_headers_to_tell_and_changes_no_corner(self):
    t = terrain([[(-450, 0), (450, 0)]])
    right = roadnet.build(fields_of(t), spec(drive="right"), whole=True)
    left = roadnet.build(fields_of(t), spec(drive="left"), whole=True)
    self.assertEqual([(c.name, c.x, c.y) for c in right["corners"]], [(c.name, c.x, c.y) for c in left["corners"]])
    self.assertIn("on the left of its travel", roadnet.format_file(left, spec(drive="left"), "m", ""))
    self.assertIn("on the right of its travel", roadnet.format_file(right, spec(drive="right"), "m", ""))

  def test_a_crossroads_is_one_place_whose_roads_come_to_it_by_name(self):
    t = terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 450)]])
    result = self.whole(t)
    self.assertEqual(result["report"].errors, [])
    self.assertEqual(result["junctions"], 1)
    self.assertEqual(result["report"].junctions, 1)
    by = named(result["corners"])
    junction = [n for n in by if n.startswith("j")]
    self.assertEqual(len(junction), 1)
    name = junction[0]
    # each road that begins there begins with a corner of that name, all at one origin, and each that ends there targets it
    begin, end = by[name], [c for c in result["corners"] if c.target == name]
    self.assertEqual(len(begin) + len(end), 4)
    self.assertTrue(len(begin) >= 1 or len(end) == 4)
    for c in begin[1:]:
      self.assertEqual((c.x, c.y), (begin[0].x, begin[0].y))
    # and every corner of the junction's name stands at the roads' crossing
    for c in begin:
      self.assertLess(math.hypot(c.x, c.y - Y0), 3.0)
    # the roads come to it from the four ways
    near = {c.name for c in result["corners"] if c.target == name} | {c.target for c in begin}
    self.assertEqual(len(near - {name}), 4)
    text = roadnet.format_file(result, spec(), "m", "")
    self.assertEqual(text.count(f'"targetname" "{name}"'), len(begin))

  def test_a_junction_that_no_road_begins_at_has_a_corner_of_its_own(self):
    t = terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 0)]])
    f = fields_of(t)
    g = roadnet.mask_graph(f.inside > 0.0, f)
    roadnet.prune_spurs(g)
    roadnet.contract(g)
    roadnet.smooth_edges(g)
    roadnet.centre_edges(g, f)
    inc = g.incident()
    node = next(n for n, ends in inc.items() if len(ends) == 3)
    # turn every edge that begins at the junction round, so that all three end there
    for e, edge in list(g.edges.items()):
      if edge.a == node:
        g.edges[e] = roadnet.Edge(edge.b, edge.a, edge.pts[::-1].copy(), [])
    corners, off, _ = roadnet.chains(g, f)
    by = named(corners)
    self.assertEqual(len(by[f"j{node}"]), 1)
    self.assertEqual(by[f"j{node}"][0].target, "")
    self.assertEqual(len([c for c in corners if c.target == f"j{node}"]), 3)
    self.assertEqual(roadnet.verify(corners, f).errors, [])

  def test_every_straight_lies_inside_the_painted_road_round_a_bend(self):
    t = terrain([[(-450, -300), (-100, -300), (100, -100), (100, 300), (450, 300)]])
    result = self.whole(t)
    self.assertEqual(result["report"].errors, [])
    self.assertGreater(len(result["corners"]), 12)
    f = fields_of(t)
    by = named(result["corners"])
    for c in result["corners"]:
      for target in by.get(c.target, []):
        self.assertTrue(roadnet.chord_inside(f, (c.x, c.y), (target.x, target.y)), c.name)

  def test_a_corner_is_dropped_where_the_straight_between_its_neighbours_does_without_it(self):
    f = fields_of(terrain([[(-450, 0), (450, 0)]]))
    D = np.column_stack((np.linspace(-400.0, 400.0, 801), np.zeros(801)))
    idx = roadnet.place_corners(D, f)
    self.assertEqual(idx[0], 0)
    self.assertEqual(idx[-1], 800)
    # eight straights of 100 units, as long as one may be, cover 800
    self.assertEqual(len(idx), 9)

  def test_a_road_is_cut_where_it_enters_water_and_the_crossing_is_listed(self):
    t = terrain([[(-450, 0), (450, 0)]], water=[(-30, -450, 30, 450)])
    result = self.whole(t)
    self.assertEqual(len(result["crossings"]), 1)
    crossing = result["crossings"][0]
    self.assertLess(crossing["in"][0], -30)
    self.assertGreater(crossing["out"][0], 30)
    self.assertGreater(crossing["wet"], 40)
    # no corner is within the bank of the water, and each side's road ends there
    f = fields_of(t)
    for c in result["corners"]:
      self.assertGreater(f.wet(c.x, c.y), roadnet.BANK - 3.0)
    self.assertEqual(result["report"].dead_ends, 4)
    self.assertEqual(len(result["report"].pieces), 2)

  def test_with_fords_the_road_runs_on_through_the_water(self):
    t = terrain([[(-450, 0), (450, 0)]], water=[(-30, -450, 30, 450)])
    result = roadnet.build(fields_of(t), spec(), whole=True, fords=True)
    self.assertEqual(result["crossings"], [])
    self.assertEqual(len(result["report"].pieces), 1)

  def test_a_road_that_only_runs_by_the_water_is_not_cut(self):
    t = terrain([[(-450, 0), (450, 0)]], water=[(-450, 12, 450, 60)])
    result = self.whole(t)
    self.assertEqual(result["crossings"], [])
    self.assertEqual(len(result["report"].pieces), 1)

  def test_only_the_roads_between_hubs_are_written(self):
    # a road from west to east with a branch to the north that no hub is on, and a branch to the south with one
    t = terrain([[(-450, 0), (450, 0)], [(-100, 0), (-100, 400)], [(250, 0), (250, -400)]])
    hubs = [hub("west", -400, 0), hub("east", 400, 0), hub("south", 250, -380)]
    result = roadnet.build(fields_of(t), spec(*hubs), whole=False)
    self.assertEqual(result["report"].errors, [])
    ys = [c.y for c in result["corners"]]
    self.assertGreater(min(ys), -400)
    self.assertLess(min(ys), -300)
    self.assertLess(max(ys), 20)  # the branch to the north is left out
    labelled = {h for c in result["corners"] for h in c.hub}
    self.assertEqual(labelled, {"west", "east", "south"})
    # each hub is on one corner alone
    self.assertEqual(sorted(h for c in result["corners"] for h in c.hub), ["east", "south", "west"])

  def test_a_hub_beyond_its_reach_stops_the_tool_unless_it_is_optional(self):
    t = terrain([[(-450, 0), (450, 0)]])
    far = hub("far", 0, 400)
    with self.assertRaisesRegex(roadnet.RoadnetError, "far at 0 400"):
      roadnet.build(fields_of(t), spec(hub("a", -400, 0), far))
    result = roadnet.build(fields_of(t), spec(hub("a", -400, 0), hub("b", 400, 0), hub("far", 0, 400, optional=True)))
    self.assertEqual(set(result["skipped"]), {"far"})
    self.assertTrue(any("far" in w for w in result["report"].warnings))

  def test_distances_made_without_the_water_say_so_when_asked_for_it(self):
    d = roadnet.Distances(np.full((4, 4), -2.0, np.float32), 100.0, 4)
    self.assertAlmostEqual(d.road(0.0, 0.0), -2.0)
    with self.assertRaises(ValueError):
      d.wet(0.0, 0.0)
    self.assertAlmostEqual(roadnet.Distances(d.inside, 100.0, 4, np.full((4, 4), 7.0, np.float32)).wet(0.0, 0.0), 7.0, places=5)

  def test_a_link_to_an_optional_hub_that_is_out_of_reach_is_left_out_with_the_hub(self):
    t = terrain([[(-450, 0), (450, 0)]])
    hubs = [hub("a", -400, 0), hub("b", 400, 0), hub("far", 0, 400, optional=True)]
    result = roadnet.build(fields_of(t), spec(*hubs, links=[("a", "far"), ("far", "b"), ("a", "b")]))
    self.assertEqual(set(result["skipped"]), {"far"})
    self.assertEqual(result["report"].errors, [])
    self.assertEqual({h for c in result["corners"] for h in c.hub}, {"a", "b"})

  def test_two_roads_between_the_same_junctions_are_one_hop_by_the_shorter_whichever_way_each_is_stored(self):
    g = roadnet.Graph()
    a, b = g.add_node((0, 0)), g.add_node((1000, 0))
    short = g.add_edge(a, b, [(0, 0), (1000, 0)])
    g.add_edge(b, a, [(1000, 0), (500, 800), (0, 0)])  # the longer, stored the other way
    keep, lonely = roadnet.routes(g, [hub("a", 0, 0), hub("b", 1000, 0)], {"a": a, "b": b}, [("a", "b")], near=1)
    self.assertEqual(keep, {short})
    self.assertEqual(lonely, [])
    # and the same with the longer stored first, and no link: the nearest hub is by the shorter road
    h = roadnet.Graph()
    a, b, c = h.add_node((0, 0)), h.add_node((1000, 0)), h.add_node((0, 1500))
    h.add_edge(b, a, [(1000, 0), (500, 800), (0, 0)])
    short = h.add_edge(a, b, [(0, 0), (1000, 0)])
    other = h.add_edge(a, c, [(0, 0), (0, 1500)])
    keep, _ = roadnet.routes(h, [hub("a", 0, 0), hub("b", 1000, 0), hub("c", 0, 1500)], {"a": a, "b": b, "c": c}, [], near=1)
    self.assertEqual(keep, {short, other})

  def test_a_hub_that_no_other_is_joined_to_takes_the_roads_about_it(self):
    # two roads that water divides, a hub on each: neither can reach the other
    t = terrain([[(-450, 0), (-50, 0), (-50, 300)], [(50, 0), (450, 0)]], water=[(-20, -450, 20, 450)])
    hubs = [hub("w", -400, 0), hub("e", 400, 0)]
    none = roadnet.build(fields_of(t), spec(*hubs, district=0.0))
    self.assertEqual(none["corners"], [])
    near = roadnet.build(fields_of(t), spec(*hubs, district=150.0))
    self.assertEqual(set(near["lonely"]), {"w", "e"})
    self.assertTrue(near["corners"])
    xs = [c.x for c in near["corners"]]
    self.assertLess(min(xs), -350)
    self.assertGreater(max(xs), 350)
    # the district reaches 150 units, to the next junction or end of the road, and no farther
    self.assertEqual({h for c in near["corners"] for h in c.hub}, {"w", "e"})

  def test_a_dead_end_stops_short_of_the_roads_tip_so_that_no_corner_is_off_the_road(self):
    # the road ends in a taper: it is 2 units across and no more
    t = terrain([[(-450, 0), (200, 0)]], width=1)
    result = self.whole(t)
    self.assertEqual(result["report"].errors, [])
    self.assertTrue(all(c.name for c in result["corners"]))
    self.assertEqual(result["report"].dead_ends, 2)
    self.assertEqual(sum(1 for c in result["corners"] if not c.target), 1)

  def test_the_file_reads_back_as_the_corners_that_were_written(self):
    t = terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 450)]])
    result = self.whole(t)
    text = roadnet.format_file(result, spec(), "a map", "")
    self.assertTrue(text.startswith("// a map's roads"))
    back = roadnet.parse_corners(mapfile.parse_map(text))
    self.assertEqual([(c.name, c.target, c.reverse) for c in back],
                     [(c.name, c.target, "") for c in result["corners"]])
    for a, b in zip(back, result["corners"]):
      self.assertAlmostEqual(a.x, b.x, places=1)
      self.assertAlmostEqual(a.y, b.y, places=1)

  def test_verify_finds_a_corner_off_the_road_a_name_nothing_has_and_a_long_straight(self):
    t = terrain([[(-450, 0), (450, 0)]])
    f = fields_of(t)
    corners = self.whole(t)["corners"]
    self.assertEqual(roadnet.verify(corners, f).errors, [])
    moved = roadnet.parse_corners(mapfile.parse_map(roadnet.format_file(self.whole(t), spec(), "m", "")))
    moved[3].y += 80.0
    errors = roadnet.verify(moved, f).errors
    self.assertTrue(any("off the painted road" in e for e in errors), errors)
    moved[5].target = "nobody"
    self.assertTrue(any("nobody" in e for e in roadnet.verify(moved, f).errors))
    longer = roadnet.parse_corners(mapfile.parse_map(roadnet.format_file(self.whole(t), spec(), "m", "")))
    by = named(longer)
    first = next(c for c in longer if c.target)
    by[first.target][0].x += 150.0
    self.assertTrue(any("longer than" in e for e in roadnet.verify(longer, f).errors))

  def test_the_corners_carry_the_ground_height_when_given_a_heightmap(self):
    t = terrain([[(-450, 0), (450, 0)]])
    heights = np.tile(np.linspace(0.0, 1.0, 64, dtype=np.float32), (64, 1))  # rises from west to east
    result = roadnet.build(fields_of(t), spec(), heights=heights, z_range=(0.0, 100.0), whole=True)
    low = min(result["corners"], key=lambda c: c.x)
    high = max(result["corners"], key=lambda c: c.x)
    self.assertAlmostEqual(low.z, 5.0, delta=2.0)
    self.assertAlmostEqual(high.z, 95.0, delta=2.0)

  def hill(self, height):
    """A heightmap, 0 to 100 m, of a plain at 50 m and, over the road's middle, a hill `height` high, 60 units wide."""
    xs = np.linspace(-SIZE / 2, SIZE / 2, 129)
    row = (50.0 + height * np.exp(-(xs / 60.0) ** 2)) / 100.0
    return np.tile(row.astype(np.float32), (129, 1))

  def test_a_crest_takes_corners_that_even_ground_does_without(self):
    t = terrain([[(-450, 0), (450, 0)]])
    f = fields_of(t)
    flat = roadnet.build(f, spec(), heights=self.hill(0.0), z_range=(0.0, 100.0), whole=True)["corners"]
    ridge = roadnet.build(f, spec(), heights=self.hill(30.0), z_range=(0.0, 100.0), whole=True)["corners"]
    near = lambda corners: sum(1 for c in corners if abs(c.x) < 150)
    # on even ground a corner stands every 100 units, and over the hill more
    self.assertEqual(len(flat), 10)
    self.assertGreater(len(ridge), len(flat) + 2)
    self.assertGreater(near(ridge), near(flat) + 2)
    # every straight lies within a unit of the ground, tested on its own sampling of the ground and not the tool's
    ground = roadnet.Heights(self.hill(30.0), (0.0, 100.0), SIZE)
    by = named(ridge)
    for c in ridge:
      if c.target:
        t = by[c.target][0]
        self.assertLessEqual(roadnet.ground_deviation(ground, (c.x, c.y), (t.x, t.y), c.z, t.z), roadnet.ZEPS + 0.05, c.name)
    # the corners of even ground, with the hill's heights, are a fault that verify finds, and the tool's own are none
    self.assertEqual(roadnet.verify(ridge, f, ground=ground).errors, [])
    roadnet.heights_at(flat, ground)
    errors = roadnet.verify(flat, f, ground=ground).errors
    self.assertTrue(any("from the ground" in e for e in errors), errors)

  def test_a_straight_is_tested_against_the_ground_under_it_and_not_under_the_road_it_stands_for(self):
    f = fields_of(terrain([[(-450, 0), (450, 0)]]))
    # a road on a bank, the bank's crest bowing 1.8 units to one side, as much as a straight may stray from the road: the
    # ground under the road is level, and the ground under the straight, which leaves the bank, is three units lower
    x = np.linspace(-50.0, 50.0, 101)
    D = np.column_stack((x, 1.8 * np.sin(np.pi * (x + 50.0) / 100.0)))
    n = 2049
    X, Y = np.meshgrid(np.linspace(-SIZE / 2, SIZE / 2, n), np.linspace(SIZE / 2, -SIZE / 2, n))
    crest = 1.8 * np.sin(np.pi * (X + 50.0) / 100.0)
    ground = roadnet.Heights((np.float32(50.0) + 3.0 * np.exp(-(((Y - crest) / 0.8) ** 2)).astype(np.float32)) / 100.0, (0.0, 100.0), SIZE)
    z = ground.at(D[:, 0], D[:, 1])
    self.assertLess(float(np.ptp(z)), 0.5)
    self.assertEqual(len(roadnet.place_corners(D, f, z=z)), 2)
    idx = roadnet.place_corners(D, f, z=z, ground=ground)
    self.assertGreater(len(idx), 2)
    for a, b in zip(idx, idx[1:]):
      self.assertLessEqual(roadnet.ground_deviation(ground, D[a], D[b], z[a], z[b]), roadnet.ZEPS + roadnet.ZSLACK)

  def test_each_corner_has_the_width_that_its_road_is_painted(self):
    from terrainfu.ground import road_edge_distance
    from terrainfu.roadwidths import RoadWidths, deep_fields
    # a road of 3 pixels and one of 5, and a third of 5 that the map of main roads lacks
    thin = terrain([[(-450, -300), (450, -300)]], width=3)
    thick = terrain([[(-450, 0), (450, 0)]], width=5)
    apart = terrain([[(-450, 300), (450, 300)]], width=5)
    t = np.maximum(np.maximum(thin, thick), apart)
    plain = fields_of(t)
    over = (2 * plain.road(0.0, -300.0) + 2 * plain.road(0.0, 0.0)) / 2
    widths = RoadWidths(4.0, 7.0, over, apart[..., 0])
    deep = deep_fields(road_edge_distance(t[..., 0], PIXELS, SIZE / PIXELS), SIZE)
    corners = roadnet.build(plain, spec(), whole=True, widths=widths, deep=deep)["corners"]
    around = lambda y: {c.width for c in corners if abs(c.y - y) < 20}
    self.assertEqual(around(-300), {4.0})
    self.assertEqual(around(0), {7.0})
    self.assertEqual(around(300), {4.0})
    # the lines are the painted road's, as when no width is asked
    plain_corners = roadnet.build(plain, spec(), whole=True)["corners"]
    self.assertEqual([(c.name, c.x, c.y) for c in corners], [(c.name, c.x, c.y) for c in plain_corners])
    # written and read back
    again = roadnet.parse_corners(mapfile.parse_map("".join(roadnet.corner_text(c) for c in corners)))
    self.assertEqual({c.width for c in again}, {4.0, 7.0})
    # without widths, no corner has one, and none is written
    self.assertEqual({c.width for c in plain_corners}, {0.0})
    self.assertNotIn('"width"', "".join(roadnet.corner_text(c) for c in plain_corners))

  def test_a_road_is_cut_where_it_comes_within_the_edge_margin_of_the_charts_edge(self):
    t = terrain([[(-498, 0), (498, 0)]])
    f = fields_of(t)
    kept = roadnet.build(f, spec(), whole=True, edge=0)
    self.assertGreater(max(abs(c.x) for c in kept["corners"]), 485)
    cut = roadnet.build(f, spec(), whole=True, edge=40.0)
    self.assertEqual(cut["report"].errors, [])
    self.assertLessEqual(max(abs(c.x) for c in cut["corners"]), SIZE / 2 - 40.0)
    self.assertEqual(cut["edged"], 2)
    self.assertIn("left off, where the sky box", roadnet.format_file(cut, spec(), "m", ""))
    # a road that runs along the edge is left out whole
    along = roadnet.build(fields_of(terrain([[(-300, -497), (300, -497)], [(-400, 0), (400, 0)]])), spec(), whole=True)
    self.assertTrue(all(abs(c.y) < 20 for c in along["corners"]))

  def test_a_road_that_runs_along_a_railways_bed_is_left_off_and_a_street_across_it_stays(self):
    # a street along y = 0 and a street across it at x = 0, with a railway beside the first, 2 units north of it, for 700 units of its length
    t = terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 450)]], width=5)
    f = fields_of(t)
    plain = roadnet.build(f, spec(), whole=True)
    rails = [((-350.0, Y0 + 2.0), (350.0, Y0 + 2.0), 7.0)]
    railed = roadnet.build(f, spec(), whole=True, rails=rails)
    self.assertEqual(railed["report"].errors, [])
    self.assertGreaterEqual(railed["railed"], 1)
    self.assertEqual(plain["railed"], 0)
    # nothing of the street along the bed stays within it, and what is beyond its ends does
    inside = [c for c in railed["corners"] if abs(c.x) < 340 and abs(c.y - Y0) < 12]
    self.assertEqual(inside, [])
    self.assertTrue([c for c in railed["corners"] if c.x > 380 and abs(c.y - Y0) < 5])
    # the street across stays whole, over the bed: a level crossing
    self.assertTrue([c for c in railed["corners"] if abs(c.x) < 5 and c.y > 100])
    self.assertTrue([c for c in railed["corners"] if abs(c.x) < 5 and c.y < -100])
    # a bed that is short of a run does not cut the street that it lies along
    short = roadnet.build(f, spec(), whole=True, rails=[((-30.0, Y0 + 2.0), (30.0, Y0 + 2.0), 7.0)])
    self.assertEqual(short["railed"], 0)
    self.assertEqual(len(short["corners"]), len(plain["corners"]))

  def test_the_line_moves_from_a_building_within_a_few_units_of_it_where_the_road_has_room(self):
    t = terrain([[(-450, 0), (450, 0)]], width=5)
    f = fields_of(t)
    plain = roadnet.build(f, spec(), whole=True)
    self.assertEqual(plain["shifted"], 0)
    base = min(abs(c.y - Y0) for c in plain["corners"])
    # a house just north of the line, whose near wall is 3 units from it
    house = roadnet.Footprint(0.0, Y0 + 3.0 + 2.0, 0.0, 6.0, 2.0)
    moved = roadnet.build(f, spec(), whole=True, footprints=[house])
    self.assertEqual(moved["report"].errors, [])
    self.assertEqual(moved["shifted"], 1)
    # every straight past the house keeps farther from it than the road's own line did, and the corners follow the move
    by = named(moved["corners"])
    for c in moved["corners"]:
      if c.target and abs(c.x) < 60:
        q = by[c.target][0]
        along = np.linspace(0.0, 1.0, 50)
        points = np.column_stack((c.x + (q.x - c.x) * along, c.y + (q.y - c.y) * along))
        self.assertGreater(float(house.clearance(points)[0].min()), 3.0 + 0.4, (c.x, q.x))
    self.assertTrue(any(abs(c.x) < 30 and c.y < Y0 - 0.5 for c in moved["corners"]))
    # and it comes back to the road's own line away from the house
    far = [c for c in moved["corners"] if abs(c.x) > 100]
    self.assertTrue(all(abs(c.y - Y0) < 0.6 for c in far))
    # no more than the road has room for: on a narrow road the line stays well inside the painting
    fn = fields_of(terrain([[(-450, 0), (450, 0)]], width=1))
    squeezed = roadnet.build(fn, spec(), whole=True, footprints=[house])
    self.assertEqual(squeezed["report"].errors, [])
    self.assertTrue(all(fn.road(c.x, c.y) > 0.9 for c in squeezed["corners"]))

  def test_a_stretch_that_buildings_shut_is_left_off_and_the_roads_either_side_end_short_of_it(self):
    f = fields_of(terrain([[(-450, 0), (450, 0)]], width=3))
    # two houses that stand across the road, with no more than a unit between their walls and the line
    wall = [roadnet.Footprint(0.0, Y0 + 5.5, 0.0, 6.0, 5.0), roadnet.Footprint(0.0, Y0 - 5.5, 0.0, 6.0, 5.0)]
    open_road = roadnet.build(f, spec(), whole=True)
    self.assertEqual(open_road["shut"], 0)
    got = roadnet.build(f, spec(), whole=True, footprints=wall)
    self.assertEqual(got["report"].errors, [])
    self.assertEqual(got["shut"], 1)
    self.assertIn("buildings shut", roadnet.format_file(got, spec(), "m", ""))
    # no corner stands in them, and no straight crosses them; the road is two pieces, ending short of the houses
    by = named(got["corners"])
    for c in got["corners"]:
      self.assertGreaterEqual(min(float(h.clearance(np.array([[c.x, c.y]]))[0][0]) for h in wall), roadnet.BLOCKED, (c.x, c.y))
      if c.target:
        q = by[c.target][0]
        along = np.linspace(0.0, 1.0, 100)
        points = np.column_stack((c.x + (q.x - c.x) * along, c.y + (q.y - c.y) * along))
        for h in wall:
          self.assertGreaterEqual(float(h.clearance(points)[0].min()), roadnet.BLOCKED * 0.5, (c.x, q.x))
    self.assertEqual(len(got["report"].pieces), 2)
    self.assertTrue(all(abs(c.x) > 5.0 for c in got["corners"]))

  def test_a_footprints_clearance_is_the_distance_to_its_wall_and_points_away_from_it(self):
    house = roadnet.Footprint(10.0, 20.0, math.radians(90.0), 6.0, 2.0)  # 12 long along y, 4 wide along x
    dist, away = house.clearance(np.array([[10.0 + 5.0, 20.0], [10.0, 20.0 + 9.0], [10.0, 20.0]]))
    self.assertAlmostEqual(float(dist[0]), 3.0, places=6)
    np.testing.assert_allclose(away[0], (1.0, 0.0), atol=1e-9)
    self.assertAlmostEqual(float(dist[1]), 3.0, places=6)
    np.testing.assert_allclose(away[1], (0.0, 1.0), atol=1e-9)
    self.assertEqual(float(dist[2]), 0.0)

  def test_the_landmarks_of_blockfu_are_footprints_that_turn_with_them(self):
    with tempfile.TemporaryDirectory() as d:
      path = os.path.join(d, "landmarks.json")
      with open(path, "w") as f:
        json.dump([{"name": "Hall", "at": [100, 200], "angle": 90, "parts": [
            {"box": [20, 10], "z": [0, 30]}, {"at": [30, 0], "vault": [8, 40], "z": [5, 12]},
            {"at": [0, 20], "sides": 8, "radius": [6, 3], "z": [0, 50]}]}], f)
      got = roadnet.landmark_footprints(path)
      self.assertEqual(len(got), 3)
      box, vault, round_ = got
      # turned a quarter: the box's 20 runs along y, and the vault's part at (30, 0) stands at (100, 230), the round one at (80, 200)
      self.assertAlmostEqual(box.x, 100.0)
      self.assertAlmostEqual(box.y, 200.0)
      self.assertAlmostEqual(float(box.clearance(np.array([[100.0, 215.0]]))[0][0]), 5.0, places=6)
      self.assertAlmostEqual(float(box.clearance(np.array([[107.0, 200.0]]))[0][0]), 2.0, places=6)
      self.assertAlmostEqual(vault.x, 100.0)
      self.assertAlmostEqual(vault.y, 230.0)
      self.assertAlmostEqual(round_.x, 80.0)
      self.assertAlmostEqual(round_.y, 200.0)
      self.assertEqual(round_.r, 6.0)
      dist, away = round_.clearance(np.array([[80.0, 210.0], [80.0, 200.0]]))
      self.assertAlmostEqual(float(dist[0]), 4.0, places=6)
      np.testing.assert_allclose(away[0], (0.0, 1.0), atol=1e-9)
      self.assertEqual(float(dist[1]), 0.0)
      with open(path, "w") as f:
        f.write("[{}]")
      with self.assertRaises(roadnet.RoadnetError):
        roadnet.landmark_footprints(path)

  def test_a_road_that_runs_into_a_landmark_goes_round_it_or_is_cut(self):
    f = fields_of(terrain([[(-450, 0), (450, 0)]], width=3))
    tower = [roadnet.Disc(0.0, Y0 + 2.0, 6.0)]
    got = roadnet.build(f, spec(), whole=True, footprints=tower)
    self.assertEqual(got["report"].errors, [])
    for c in got["corners"]:
      self.assertGreaterEqual(float(tower[0].clearance(np.array([[c.x, c.y]]))[0][0]), roadnet.BLOCKED, (c.x, c.y))

  def test_a_landmark_that_shuts_the_road_before_the_routes_are_chosen_sends_them_by_another_street(self):
    # a short road straight between the hubs and a longer one round by the north, and a wall that stands across the short one
    t = terrain([[(-400, 0), (400, 0)], [(-400, 0), (-300, 250), (300, 250), (400, 0)]], width=3)
    hubs = spec(hub("a", -400, Y0), hub("b", 400, Y0))
    wall = [roadnet.Footprint(0.0, Y0, 0.0, 8.0, 40.0)]
    got = roadnet.build(fields_of(t), hubs, landmarks=wall)
    self.assertEqual(got["report"].errors, [])
    self.assertEqual(len(got["report"].pieces), 1)
    self.assertGreater(max(c.y for c in got["corners"]), 150.0)
    for c in got["corners"]:
      self.assertGreaterEqual(float(wall[0].clearance(np.array([[c.x, c.y]]))[0][0]), roadnet.BLOCKED, (c.x, c.y))
    # cut after the routes, as the buildings' footprints are, the short road is the route and is left in two pieces
    after = roadnet.build(fields_of(t), hubs, footprints=wall)
    self.assertEqual(len(after["report"].pieces), 2)
    self.assertLess(max(c.y for c in after["corners"]), 20.0)

  def test_a_branch_that_a_landmark_cuts_off_is_dropped_and_a_hub_by_it_stands_on_the_road_that_is_left(self):
    # a road across the map, a branch off it to the north, and a wall across the branch, which leaves its far end a bit of road that joins none
    t = terrain([[(-400, 0), (400, 0)], [(0, 0), (0, 150)]], width=3)
    hubs = spec(hub("a", -400, Y0), hub("b", 400, Y0), hub("c", 0, 140, kind="depot"), district=250.0)
    wall = [roadnet.Footprint(0.0, Y0 + 40.0, 0.0, 12.0, 12.0)]
    kept = roadnet.build(fields_of(t), hubs, landmarks=wall)
    self.assertEqual(kept["lonely"], [])
    self.assertGreater(kept["hubs"]["c"][0], 100.0)  # on the main road, a hundred units and more from where it is
    self.assertLess(max(c.y for c in kept["corners"]), Y0 + 45.0)
    # as it is, the branch's far end is a hub's nearest road
    islands = roadnet.build(fields_of(t), hubs, landmarks=[])
    self.assertLess(islands["hubs"]["c"][0], 20.0)

  def test_a_hubs_file_is_json_with_comments_and_says_what_is_wrong(self):
    with tempfile.TemporaryDirectory() as d:
      path = os.path.join(d, "hubs.json")
      with open(path, "w") as f:
        f.write('// a comment\n{"drive": "left", "hubs": [{"name": "a", "at": [1, 2]},\n // another\n'
                '{"name": "b", "kind": "town", "at": [3, 4], "reach": 50, "optional": true}], "links": [["a", "b"]]}\n')
      got = roadnet.read_spec(path)
      self.assertEqual(got["drive"], "left")
      self.assertEqual([h.name for h in got["hubs"]], ["a", "b"])
      self.assertEqual(got["hubs"][1].reach, 50.0)
      self.assertTrue(got["hubs"][1].optional)
      self.assertEqual(got["links"], [("a", "b")])
    for bad, message in (({"hubs": 3}, "list"), ({"hubs": [{"name": "Big", "at": [0, 0]}]}, "lower case"),
                         ({"hubs": [{"name": "a", "at": [0, 0]}, {"name": "a", "at": [1, 1]}]}, "twice"),
                         ({"hubs": [{"name": "a"}]}, "wants"), ({"drive": "up", "hubs": []}, "right"),
                         ({"hubs": [{"name": "a", "at": [0, 0]}], "links": [["a", "z"]]}, "link")):
      with self.assertRaisesRegex(roadnet.RoadnetError, message):
        roadnet.parse_spec(bad)

  def test_smoothing_keeps_the_ends_and_resampling_a_unit_apart(self):
    pts = np.array([[0.0, 0.0], [10.0, 3.0], [20.0, -3.0], [30.0, 0.0]])
    out = roadnet.smooth(pts, sigma=4.0)
    np.testing.assert_allclose(out[0], pts[0])
    np.testing.assert_allclose(out[-1], pts[-1])
    steps = np.hypot(*np.diff(out, axis=0).T)
    self.assertLess(steps.max(), 1.2)
    self.assertLess(np.abs(out[:, 1]).max(), 3.0)

  def test_a_file_of_the_old_format_is_an_error_to_make_again(self):
    t = terrain([[(-450, 0), (450, 0)]])
    f = fields_of(t)
    corners = self.whole(t)["corners"]
    corners[2].reverse = corners[3].name
    errors = roadnet.verify(corners, f).errors
    self.assertTrue(any("old format" in e for e in errors), errors)

  def test_the_corners_of_a_junctions_name_that_stand_apart_are_an_error(self):
    t = terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 450)]])
    f = fields_of(t)
    corners = self.whole(t)["corners"]
    begin = [c for c in corners if c.name.startswith("j")]
    if len(begin) < 2:
      self.skipTest("this net's roads all come to its junction, and none begins there")
    begin[1].x += 1.0
    self.assertTrue(any("one place" in e for e in roadnet.verify(corners, f).errors))

  def test_a_net_that_the_tool_writes_is_one_that_check_roads_passes(self):
    import check_roads
    with tempfile.TemporaryDirectory() as d:
      png = os.path.join(d, "terrain.png")
      ent = os.path.join(d, "_roads.ent")
      hubs = os.path.join(d, "hubs.json")
      Image.fromarray((terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 450)]]) * 255).astype(np.uint8)).save(png)
      with open(hubs, "w") as f:
        json.dump({"hubs": [{"name": "a", "at": [-400, 0]}, {"name": "b", "at": [400, 0]}, {"name": "c", "at": [0, 400]}],
                   "links": [["a", "b"]]}, f)
      args = type("Args", (), {"terrain": png, "output": ent, "hubs": hubs, "size": SIZE, "heights": None, "z_range": (0, 0),
                               "pixels": PIXELS, "drive": None, "whole": False, "bank": roadnet.BANK, "edge": roadnet.EDGE,
                               "map": None, "buildings": None,
                               "fords": False, "reach": roadnet.REACH})()
      err = io.StringIO()
      with contextlib.redirect_stderr(err):
        self.assertEqual(roadnet.run(args), 0, err.getvalue())
      out = io.StringIO()
      self.assertEqual(check_roads.check(ent, png, SIZE, PIXELS, hubs, out), 0, out.getvalue())
      # a damaged file is an error
      with open(ent) as f:
        text = f.read()
      with open(ent, "w") as f:
        f.write(text.replace('"target" "r1f1"', '"target" "r1f99"', 1))
      out = io.StringIO()
      self.assertGreater(check_roads.check(ent, png, SIZE, PIXELS, hubs, out), 0)
      self.assertIn("r1f99", out.getvalue())

  def test_buildings_without_a_map_are_an_error_and_a_map_alone_leaves_the_buildings_out(self):
    with tempfile.TemporaryDirectory() as d:
      png = os.path.join(d, "terrain.png")
      hubs = os.path.join(d, "hubs.json")
      Image.fromarray((terrain([[(-450, 0), (450, 0)]]) * 255).astype(np.uint8)).save(png)
      with open(hubs, "w") as f:
        json.dump({"hubs": [{"name": "a", "at": [-400, 0]}, {"name": "b", "at": [400, 0]}]}, f)
      args = type("Args", (), {"terrain": png, "output": os.path.join(d, "_roads.ent"), "hubs": hubs, "size": SIZE, "heights": None,
                               "z_range": (0, 0), "pixels": PIXELS, "drive": None, "whole": False, "bank": roadnet.BANK,
                               "edge": roadnet.EDGE, "map": None, "buildings": "buildings.json", "fords": False,
                               "reach": roadnet.REACH})()
      err = io.StringIO()
      with contextlib.redirect_stderr(err):
        self.assertEqual(roadnet.run(args), 1)
      self.assertIn("name the --map too", err.getvalue())


if __name__ == "__main__":
  unittest.main()
