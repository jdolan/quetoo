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
  return roadnet.read_fields(t, SIZE, PIXELS)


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

  def test_a_straight_road_is_two_lanes_whose_corners_are_never_more_than_the_gap_apart(self):
    result = self.whole(terrain([[(-450, 0), (450, 0)]]))
    corners = result["corners"]
    self.assertEqual(result["report"].errors, [])
    self.assertGreaterEqual(len(corners), 18)
    by = named(corners)
    for c in corners:
      if c.target:
        t = by[c.target][0]
        self.assertLessEqual(math.hypot(t.x - c.x, t.y - c.y), roadnet.GAP + 1e-6)
    self.assertGreater(result["report"].kilometres, 0.8)

  def test_lanes_keep_to_the_right_of_their_travel_and_to_the_left_where_the_country_drives_on_it(self):
    for drive, sign in (("right", -1), ("left", 1)):
      result = roadnet.build(fields_of(terrain([[(-450, 0), (450, 0)]])), spec(drive=drive), whole=True)
      corners = result["corners"]
      by = named(corners)
      east = [c for c in corners if c.target and by[c.target][0].x > c.x]
      west = [c for c in corners if c.target and by[c.target][0].x < c.x]
      self.assertTrue(east and west)
      # heading east, the right is south
      self.assertTrue(all(sign * (c.y - Y0) > 0.5 for c in east), drive)
      self.assertTrue(all(-sign * (c.y - Y0) > 0.5 for c in west), drive)
      self.assertAlmostEqual(abs(np.mean([c.y - Y0 for c in east])), roadnet.LANE, delta=0.3)

  def test_the_corners_beside_one_another_are_each_others_reverse_where_it_is_unambiguous(self):
    result = self.whole(terrain([[(-450, 0), (450, 0)]]))
    by = named(result["corners"])
    for c in result["corners"]:
      self.assertEqual(len(by[c.reverse]), 1, c.name)
      beside = by[c.reverse][0]
      self.assertLess(math.hypot(beside.x - c.x, beside.y - c.y), 4.0)
    # a road with two dead ends is a chain of two lanes, whose ends turn round and go no further
    self.assertEqual(sum(1 for c in result["corners"] if not c.target), 2)

  def test_a_crossroads_is_one_junction_whose_outgoing_lanes_share_a_name(self):
    t = terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 450)]])
    result = self.whole(t)
    self.assertEqual(result["report"].errors, [])
    self.assertEqual(result["junctions"], 1)
    by = named(result["corners"])
    shared = [n for n, group in by.items() if len(group) > 1]
    self.assertEqual(len(shared), 1)
    out = by[shared[0]]
    self.assertEqual(len(out), 4)
    # each lane that comes to the junction ends by naming it
    coming = [c for c in result["corners"] if c.target == shared[0]]
    self.assertEqual(len(coming), 4)
    for last in coming:
      # exactly one of the lanes that leave is the one back the way it came: the one whose reverse is the corner it is leaving
      back = [c for c in out if c.reverse == last.name]
      self.assertEqual(len(back), 1)
      self.assertLess(math.hypot(back[0].x - last.x, back[0].y - last.y), 12.0)
      # and the reverse of the last corner is a corner of its own, one that no other shares
      self.assertEqual(len(by[last.reverse]), 1)

  def test_every_straight_lies_inside_the_painted_road_round_a_bend(self):
    t = terrain([[(-450, -300), (-100, -300), (100, -100), (100, 300), (450, 300)]])
    result = self.whole(t)
    self.assertEqual(result["report"].errors, [])
    self.assertGreater(len(result["corners"]), 20)
    f = fields_of(t)
    by = named(result["corners"])
    for c in result["corners"]:
      for target in by.get(c.target, []):
        self.assertTrue(roadnet.chord_inside(f, (c.x, c.y), (target.x, target.y)), c.name)

  def test_a_corner_is_dropped_where_the_straight_between_its_neighbours_does_without_it(self):
    f = fields_of(terrain([[(-450, 0), (450, 0)]]))
    D = np.column_stack((np.linspace(-400.0, 400.0, 801), np.zeros(801)))
    idx = roadnet.place_corners(D, f, 1.5)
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
    # no corner is within the bank of the water, and each side's lanes end there
    f = fields_of(t)
    for c in result["corners"]:
      self.assertGreater(f.wet(c.x, c.y), roadnet.BANK - 3.0)
    self.assertEqual(sum(1 for c in result["corners"] if not c.target), 4)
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
    # each hub's corner is beside another, in the other lane, that carries it too
    by = named(result["corners"])
    for c in result["corners"]:
      if c.hub:
        partner = by[c.reverse][0]
        self.assertTrue(set(c.hub) & set(partner.hub))

  def test_a_hub_beyond_its_reach_stops_the_tool_unless_it_is_optional(self):
    t = terrain([[(-450, 0), (450, 0)]])
    far = hub("far", 0, 400)
    with self.assertRaisesRegex(roadnet.RoadnetError, "far at 0 400"):
      roadnet.build(fields_of(t), spec(hub("a", -400, 0), far))
    result = roadnet.build(fields_of(t), spec(hub("a", -400, 0), hub("b", 400, 0), hub("far", 0, 400, optional=True)))
    self.assertEqual(set(result["skipped"]), {"far"})
    self.assertTrue(any("far" in w for w in result["report"].warnings))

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

  def test_a_dead_end_is_trimmed_back_to_where_the_road_holds_two_lanes(self):
    # the road ends in a taper: it is 2 units across and no more
    t = terrain([[(-450, 0), (200, 0)]], width=1)
    result = self.whole(t)
    self.assertEqual(result["report"].errors, [])
    self.assertTrue(all(c.name for c in result["corners"]))
    self.assertEqual(sum(1 for c in result["corners"] if not c.target), 2)

  def test_the_file_reads_back_as_the_corners_that_were_written(self):
    t = terrain([[(-450, 0), (450, 0)], [(0, -450), (0, 450)]])
    result = self.whole(t)
    text = roadnet.format_file(result, spec(), "a map", "")
    self.assertTrue(text.startswith("// a map's roads"))
    back = roadnet.parse_corners(mapfile.parse_map(text))
    self.assertEqual([(c.name, c.target, c.reverse) for c in back],
                     [(c.name, c.target, c.reverse) for c in result["corners"]])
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

  def test_lanes_lie_the_offset_from_the_centre_whichever_way_the_road_turns(self):
    centre = np.array([[0.0, 0.0], [50.0, 0.0], [100.0, 50.0], [100.0, 120.0]])
    for side in (-1, 1):
      lane = roadnet.lane_points(centre, 1.5, side)
      d = np.array([np.hypot(*(lane[k] - centre[k])) for k in range(4)])
      self.assertAlmostEqual(d[0], 1.5, places=6)
      self.assertAlmostEqual(d[-1], 1.5, places=6)
      self.assertGreaterEqual(d[1], 1.5)
      self.assertLessEqual(d[1], 3.0)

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
                               "pixels": PIXELS, "drive": None, "whole": False, "lane": roadnet.LANE, "bank": roadnet.BANK,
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


if __name__ == "__main__":
  unittest.main()
