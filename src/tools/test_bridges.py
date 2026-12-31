"""Tests for the bridges: the file, the deck's heights, which crossings are bridged, and the brushes bridgefu makes."""

import json
import math
import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  import scipy  # noqa: F401
  import skimage  # noqa: F401
  import bridgefu
  from terrainfu import bridges, roadnet
except ImportError:
  np = bridgefu = bridges = roadnet = None

import mapfile


def river_map(bank=10.0, water=8.0, half=20.0, bed=2.0):
  """A ground 400 across, its banks at `bank`, a river down its middle `2 * half` wide, its bed at `bed` and its water's top at `water`."""
  world = mapfile.Entity({"classname": "worldspawn"})
  world.brushes = [
    mapfile.box_brush((-200, -200, 0), (-half, 200, bank), ["test/ground"] * 6, 1.0),
    mapfile.box_brush((half, -200, 0), (200, 200, bank), ["test/ground"] * 6, 1.0),
    mapfile.box_brush((-half, -200, 0), (half, 200, bed), ["test/ground"] * 6, 1.0),
    mapfile.box_brush((-half, -200, bed), (half, 200, water), ["aces/water"] * 6, 1.0),
  ]
  return [world]


class FlatGround:
  """What `sceneryfu.Ground.at` tells, for a test: `top(x, y)` is the height, and the normal is up."""

  def __init__(self, top):
    self.top = top

  def at(self, x, y):
    return (self.top(x, y), (0.0, 0.0, 1.0))


def river_fields(blue, size):
  """The roadnet fields of a picture of water: the road is everywhere, and the water's signed distance is real, negative within it."""
  from scipy import ndimage
  texel = size / blue.shape[0]
  water = (ndimage.distance_transform_edt(~blue) - ndimage.distance_transform_edt(blue)) * texel
  return roadnet.Distances(np.full(blue.shape, 50.0, np.float32), size, blue.shape[0], water.astype(np.float32))


def bridge(**kw):
  return bridges.Bridge(**{"name": "b1", "kind": "road", "x": 0.0, "y": 0.0, "heading": 0.0, "length": 56.0, "width": 8.0, **kw})


@unittest.skipUnless(bridges, "bridges needs numpy, scipy and scikit-image")
class FileTest(unittest.TestCase):

  def test_a_file_is_read_with_its_comments_and_written_again_the_same(self):
    b = bridge(x=-3700.4, y=-5012.3, heading=242.3, length=64.2)
    text = bridges.format_file([b], "Left cut: none")
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "x-bridges.json"
      path.write_text(text)
      (back,) = bridges.read(str(path))
    self.assertEqual((back.name, back.kind, back.x, back.y, back.heading, back.length, back.width),
                     ("b1", "road", -3700.4, -5012.3, 242.3, 64.2, 8.0))
    self.assertEqual(json.loads("\n".join(l for l in text.splitlines() if not l.startswith("//")))["bridges"][0]["at"], [-3700.4, -5012.3])

  def test_a_rail_has_the_rails_width_where_the_file_names_none(self):
    (rail,) = bridges.parse({"bridges": [{"kind": "rail", "at": [0, 0], "heading": 90, "length": 60}]})
    self.assertEqual((rail.kind, rail.width), ("rail", 4.0))

  def test_a_bad_file_is_refused_and_says_why(self):
    bad = ({"bridges": [{"kind": "ferry", "at": [0, 0], "heading": 0, "length": 60}]},
           {"bridges": [{"at": [0, 0], "heading": 0, "length": 10}]},
           {"bridges": [{"name": "a", "at": [0, 0], "heading": 0, "length": 60}, {"name": "a", "at": [9, 9], "heading": 0, "length": 60}]},
           {"bridges": [{"at": [0], "heading": 0, "length": 60}]},
           [])
    for spec in bad:
      with self.assertRaises(bridges.BridgeError, msg=str(spec)):
        bridges.parse(spec)

  def test_a_point_is_along_and_across_the_deck_by_its_heading(self):
    b = bridge(x=100.0, y=50.0, heading=90.0)
    u, v = b.local(100.0, 80.0)
    self.assertAlmostEqual(u, 30.0)
    self.assertAlmostEqual(v, 0.0)
    x, y = b.world(10.0, 3.0)
    self.assertAlmostEqual(x, 97.0)
    self.assertAlmostEqual(y, 60.0)
    self.assertTrue(b.covers(100.0, 60.0))
    self.assertFalse(b.covers(100.0, 90.0))
    self.assertFalse(b.covers(110.0, 60.0))


@unittest.skipUnless(bridges, "bridges needs numpy, scipy and scikit-image")
class LevelsTest(unittest.TestCase):

  def over(self, bank, water, half=20.0):
    """A river `half` either side of the middle, banks at `bank`, the water at `water`."""
    return FlatGround(lambda x, y: water if abs(x) < half else bank)

  def test_a_deck_over_high_banks_is_level_with_both_and_needs_no_ramp(self):
    deck = bridges.levels(bridge(), self.over(10.0, 5.0))
    self.assertAlmostEqual(deck.za, 10.0)
    self.assertAlmostEqual(deck.zb, 10.0)
    self.assertAlmostEqual(deck.water, 5.0)
    self.assertEqual((deck.ramp_a, deck.ramp_b), (0.0, 0.0))

  def test_a_deck_slopes_where_the_banks_differ(self):
    ground = FlatGround(lambda x, y: 5.0 if abs(x) < 20 else (10.0 if x < 0 else 14.0))
    deck = bridges.levels(bridge(), ground)
    self.assertAlmostEqual(deck.top(-28.0), 10.0)
    self.assertAlmostEqual(deck.top(28.0), 14.0)
    self.assertAlmostEqual(deck.top(0.0), 12.0)

  def test_banks_too_near_the_water_lift_the_deck_and_a_ramp_meets_the_ground_at_each_end(self):
    deck = bridges.levels(bridge(), self.over(8.5, 8.0))
    self.assertGreaterEqual(deck.top(-20.0), 8.0 + bridges.CLEAR - 1e-6)
    self.assertGreaterEqual(deck.top(20.0), 8.0 + bridges.CLEAR - 1e-6)
    lift = deck.za - 8.5
    self.assertGreater(lift, 0.0)
    self.assertAlmostEqual(deck.ramp_a, lift / bridges.GRADE)
    self.assertEqual(deck.ground_a, 8.5)
    profile = deck.profile()
    self.assertEqual(profile[0], (-28.0 - deck.ramp_a, 8.5))
    self.assertEqual(profile[-1], (28.0 + deck.ramp_b, 8.5))

  def test_a_long_deck_has_a_corner_every_so_far_for_the_roads_straights(self):
    deck = bridges.levels(bridge(length=216.0), self.over(10.0, 5.0, half=100.0))
    profile = deck.profile()
    self.assertGreaterEqual(len(profile), 3)
    gaps = [b[0] - a[0] for a, b in zip(profile, profile[1:])]
    self.assertLessEqual(max(gaps), bridges.CORNER_SPACING + 1e-6)
    self.assertEqual((profile[0][0], profile[-1][0]), (-108.0, 108.0))

  def test_no_ground_under_an_end_is_an_error(self):
    with self.assertRaises(bridges.BridgeError):
      bridges.levels(bridge(), type("Nothing", (), {"at": lambda self, x, y: None})())


@unittest.skipUnless(bridges, "bridges needs numpy, scipy and scikit-image")
class FindTest(unittest.TestCase):
  SIZE = 2048.0
  PIXELS = 512

  def fields(self, blue):
    return river_fields(blue, self.SIZE)

  def crossing(self, span=40.0, needed=False, goes_on=(True, True), y=0.0, wander=0.0):
    xs = np.arange(-span / 2 - 12, span / 2 + 12.5, 1.0)
    pts = np.column_stack((xs, y + wander * np.sin(np.pi * (xs + span / 2) / span) * (np.abs(xs) <= span / 2)))
    wet = pts[np.abs(xs) <= span / 2]
    return {"in": pts[0], "out": pts[-1], "length": span + 24, "wet": span, "wet_pts": wet, "pts": pts,
            "goes_on": goes_on, "needed": needed, "width": 8.0}

  def blue_river(self):
    """A river 8 pixels (32 units) wide, east and west across the whole picture, so a river by its shape."""
    blue = np.zeros((self.PIXELS, self.PIXELS), bool)
    blue[self.PIXELS // 2 - 4:self.PIXELS // 2 + 4, :] = True
    return blue

  def blue_lake(self):
    blue = np.zeros((self.PIXELS, self.PIXELS), bool)
    yy, xx = np.mgrid[:self.PIXELS, :self.PIXELS]
    blue[(yy - 256) ** 2 + (xx - 256) ** 2 < 120 ** 2] = True
    return blue

  def find(self, crossing, blue, **kw):
    return bridges.find({"crossings": [crossing]}, self.fields(blue), None, blue=blue, **kw)[0]

  def test_a_river_on_a_hubs_route_is_bridged_by_a_deck_that_reaches_beyond_its_banks(self):
    f = self.find(self.crossing(needed=True), self.blue_river())
    self.assertIsNotNone(f.bridge, f.why)
    self.assertAlmostEqual(f.bridge.length, 40.0 + 2 * bridges.EXTRA, delta=1.5)
    self.assertAlmostEqual(f.bridge.heading % 360.0, 0.0, delta=1.0)
    self.assertEqual(f.bridge.width, 8.0)

  def test_a_narrow_crossing_that_goes_on_at_the_far_bank_is_bridged_though_no_route_needs_it(self):
    self.assertIsNotNone(self.find(self.crossing(span=30.0), self.blue_river()).bridge)

  def test_a_crossing_that_no_route_needs_and_that_is_wide_or_ends_at_a_bank_is_left_cut(self):
    wide = self.find(self.crossing(span=80.0), self.blue_river())
    self.assertIsNone(wide.bridge)
    self.assertIn("wide", wide.why)
    dead = self.find(self.crossing(span=30.0, goes_on=(True, False)), self.blue_river())
    self.assertIsNone(dead.bridge)
    self.assertIn("far bank", dead.why)

  def test_a_crossing_named_by_a_point_is_bridged_as_if_a_route_needed_it(self):
    wide = self.crossing(span=80.0)
    self.assertIsNone(self.find(wide, self.blue_river()).bridge)
    named = bridges.find({"crossings": [wide]}, self.fields(self.blue_river()), None, blue=self.blue_river(), also=[(-38.0, 2.0)])[0]
    self.assertIsNotNone(named.bridge, named.why)
    elsewhere = bridges.find({"crossings": [wide]}, self.fields(self.blue_river()), None, blue=self.blue_river(), also=[(500.0, 0.0)])[0]
    self.assertIsNone(elsewhere.bridge)

  def test_a_lake_or_flooded_land_is_never_bridged_however_narrow_or_needed(self):
    f = self.find(self.crossing(span=30.0, needed=True), self.blue_lake())
    self.assertIsNone(f.bridge)
    self.assertIn("lake", f.why)

  def test_a_river_over_the_limit_is_left_cut_and_one_under_it_is_not(self):
    self.assertIsNone(self.find(self.crossing(span=230.0, needed=True), self.blue_river()).bridge)
    self.assertIsNotNone(self.find(self.crossing(span=200.0, needed=True), self.blue_river(), limit=210.0).bridge)

  def test_a_road_that_turns_a_corner_in_the_water_is_bridged_by_a_deck_that_cuts_it(self):
    f = self.find(self.crossing(span=60.0, needed=True, wander=12.0), self.blue_river())
    self.assertIsNotNone(f.bridge, f.why)

  def test_a_road_that_bends_over_the_water_by_more_than_a_third_of_the_deck_is_not_one_deck(self):
    f = self.find(self.crossing(span=60.0, needed=True, wander=40.0), self.blue_river())
    self.assertIsNone(f.bridge)
    self.assertIn("bends", f.why)

  def test_a_road_that_runs_along_the_bank_in_and_out_of_the_water_is_no_crossing(self):
    along = self.crossing(span=60.0, needed=True, wander=12.0)
    along["wet"] = 30.0  # wet for half of the way between its first wet point and its last
    f = self.find(along, self.blue_river())
    self.assertIsNone(f.bridge)
    self.assertIn("along the bank", f.why)

  def test_a_wide_river_s_road_may_bow_a_little_over_the_water_that_the_ground_does_not_paint(self):
    f = self.find(self.crossing(span=160.0, needed=True, wander=8.0), self.blue_river())
    self.assertIsNotNone(f.bridge, f.why)

  def test_the_kind_of_water_is_told_by_its_shape(self):
    texel = self.SIZE / self.PIXELS
    kind, mean, ratio = bridges.water_class(self.blue_river(), texel, (self.PIXELS // 2, self.PIXELS // 2))
    self.assertEqual(kind, "river")
    self.assertAlmostEqual(mean, 32.0, delta=8.0)
    kind, _, _ = bridges.water_class(self.blue_lake(), texel, (256, 256))
    self.assertEqual(kind, "lake")


@unittest.skipUnless(bridgefu, "bridgefu needs numpy, scipy and scikit-image")
class BuildTest(unittest.TestCase):

  def stand(self, **kw):
    entities = river_map(**kw)
    decks = bridgefu.build(entities, [bridge()])
    walls = [e for e in entities if e.classname == "func_wall"]
    return entities, decks, walls

  def solids(self, wall):
    return [mapfile.brush_vertices(mapfile.brush_planes(b)) for b in wall.brushes]

  def test_a_bridge_is_one_func_wall_of_a_slab_two_parapets_and_piers(self):
    entities, decks, walls = self.stand()
    self.assertEqual(len(walls), 1)
    self.assertEqual(len(decks), 1)
    # 40 of water: 4 spans of 10, none longer than 13, and so 3 piers, besides the slab and a parapet each side
    self.assertEqual(len(walls[0].brushes), 1 + 2 + 3)
    self.assertFalse(entities[0].brushes[4:], "none in the world")

  def test_the_deck_is_level_with_the_banks_and_as_wide_as_the_road_with_a_parapet_each_side(self):
    _, decks, walls = self.stand()
    slab = self.solids(walls[0])[0]
    xs, ys, zs = ([p[k] for p in slab] for k in range(3))
    self.assertAlmostEqual(max(zs), 10.0, places=3)
    self.assertAlmostEqual(min(zs), 10.0 - bridges.THICK, places=3)
    self.assertAlmostEqual(min(xs), -28.0, places=3)
    self.assertAlmostEqual(max(xs), 28.0, places=3)
    self.assertAlmostEqual(max(ys) - min(ys), 8.0 + 2 * bridges.PARAPET, places=3)
    parapet = self.solids(walls[0])[1]
    self.assertAlmostEqual(max(p[2] for p in parapet), 10.0 + bridges.PARAPET_HEIGHT, places=3)

  def test_the_piers_stand_on_the_river_bed_under_the_deck(self):
    _, decks, walls = self.stand()
    piers = self.solids(walls[0])[3:]
    self.assertEqual(len(piers), 3)
    for pier in piers:
      zs = [p[2] for p in pier]
      self.assertLess(min(zs), 2.0, "reaches the bed")
      self.assertLessEqual(max(zs), 10.0 - bridges.THICK + 0.2 + 1e-6)

  def test_banks_too_near_the_water_have_a_ramp_to_the_ground_at_each_end(self):
    _, decks, walls = self.stand(bank=8.5, water=8.0)
    self.assertGreater(decks[0].ramp_a, 0.0)
    solids = self.solids(walls[0])
    ramp = solids[-1]
    xs = [p[0] for p in ramp]
    self.assertAlmostEqual(max(xs), 28.0 + decks[0].ramp_b, places=2)
    self.assertAlmostEqual(min(p[2] for p in ramp), 8.5 - bridgefu.RAMP_SINK, places=3)

  def test_the_deck_is_stone_with_the_road_s_metal_on_top_and_each_texture_is_to_the_metre(self):
    _, _, walls = self.stand()
    text = "\n".join(line for b in walls[0].brushes for line in b)
    self.assertIn(" aces/bridge-road ", text)
    self.assertIn(" aces/bridge-stone ", text)
    scales = {line.split()[-1] for b in walls[0].brushes for line in b}
    self.assertEqual(scales, {mapfile.fmt(bridgefu.SPAN / bridgefu.PIXELS, mapfile.PLACES)})

  def test_the_textures_are_painted_with_their_normal_and_specular_maps(self):
    from PIL import Image
    with tempfile.TemporaryDirectory() as d:
      bridgefu.paint(d)
      for name in ("bridge-stone", "bridge-road"):
        for suffix in (".jpg", "_norm.jpg", "_spec.jpg", ".mat"):
          self.assertTrue((Path(d) / (name + suffix)).exists(), name + suffix)
        with Image.open(Path(d) / (name + ".jpg")) as picture:
          self.assertEqual(picture.size, (bridgefu.PIXELS, bridgefu.PIXELS))
      self.assertIn("diffusemap aces/bridge-stone", (Path(d) / "bridge-stone.mat").read_text())

  def test_the_road_is_painted_again_for_each_season_in_the_tone_of_the_painted_roads_and_the_same_pebbles(self):
    import numpy as np
    from PIL import Image
    with tempfile.TemporaryDirectory() as d:
      bridgefu.paint(d)
      summer = np.asarray(Image.open(Path(d) / "bridge-road.jpg").convert("RGB")).astype(np.float32)
      for season, tone in bridgefu.ROAD_SEASONS.items():
        got = np.asarray(Image.open(Path(d) / f"bridge-road-{season}.jpg").convert("RGB")).astype(np.float32)
        self.assertEqual(got.shape, summer.shape)
        np.testing.assert_allclose(got.reshape(-1, 3).mean(axis=0), tone, atol=1.5)
        # the same texture under another tone: the two are all but one picture
        self.assertGreater(np.corrcoef(got[..., 1].ravel(), summer[..., 1].ravel())[0, 1], 0.95)
      # no variant has its own normal or specular map, nor its own .mat: the game takes the summer's
      self.assertFalse(any(Path(d).glob("bridge-road-*_norm.jpg")) or any(Path(d).glob("bridge-road-*.mat")))


@unittest.skipUnless(roadnet, "roadnet needs numpy, scipy and scikit-image")
class DeckEdgeTest(unittest.TestCase):

  def graph(self, west=-300.0, east=300.0):
    g = roadnet.Graph()
    a, b = g.add_node((west, 0.0)), g.add_node((-150.0, 0.0))
    c, d = g.add_node((150.0, 0.0)), g.add_node((east, 0.0))
    g.add_edge(a, b, np.array([(x, 0.0) for x in np.arange(west, -149.9, 4.0)]))
    g.add_edge(c, d, np.array([(x, 0.0) for x in np.arange(150.0, east + 0.1, 4.0)]))
    return g

  def test_the_dead_ends_at_the_two_ends_of_a_long_deck_are_joined_along_it(self):
    g = self.graph()
    (b,) = [bridge(length=300.0, heading=0.0)]
    self.assertEqual(roadnet.join_decks(g, [b]), ["b1"])
    self.assertEqual(len(g.edges), 3)
    joined = g.edges[2].pts
    self.assertAlmostEqual(float(joined[0][0]), -150.0)
    self.assertAlmostEqual(float(joined[-1][0]), 150.0)
    self.assertLess(float(np.abs(joined[:, 1]).max()), 0.01)

  def test_a_deck_with_no_road_near_one_end_is_left_alone(self):
    g = self.graph(west=-300.0)
    far = bridge(length=300.0, heading=0.0, x=2000.0)
    self.assertEqual(roadnet.join_decks(g, [far]), [])
    self.assertEqual(len(g.edges), 2)


@unittest.skipUnless(roadnet, "roadnet needs numpy, scipy and scikit-image")
class DecksTest(unittest.TestCase):

  def corners(self, xs):
    out = [roadnet.Corner(f"r1f{k}", x, 0.0, 10.0, width=8.0) for k, x in enumerate(xs)]
    for a, b in zip(out, out[1:]):
      a.target = b.name
    return out

  def deck(self, **kw):
    return bridges.levels(bridge(**kw), FlatGround(lambda x, y: 5.0 if abs(x) < 20 else 10.0))

  def test_the_corners_on_a_deck_are_replaced_by_the_deck_s_own_at_its_heights(self):
    corners = self.corners([-150, -100, -50, 0, 50, 100, 150])
    carried, unused = roadnet.lay_decks(corners, [self.deck()])
    self.assertEqual(unused, [])
    names = [c.name for c in corners]
    self.assertEqual(names[:3], ["r1f0", "r1f1", "r1f2"])
    self.assertEqual(names[-3:], ["r1f4", "r1f5", "r1f6"])
    deck = [c for c in corners if c.name in carried]
    self.assertEqual([round(c.x, 1) for c in deck], [-28.0, 0.0, 28.0])
    self.assertEqual([c.z for c in deck], [10.0, 10.0, 10.0])
    by = {c.name: c for c in corners}
    for a in corners[:-1]:
      self.assertIn(a.target, by, "every straight is linked on")
    self.assertEqual(by["r1f2"].target, deck[0].name)
    self.assertEqual(deck[-1].target, by["r1f4"].name)

  def test_a_road_that_bows_from_the_deck_over_a_wide_river_is_still_carried_over_it(self):
    corners = self.corners([-150, -100, -50, 0, 50, 100, 150])
    corners[3].y = 6.0  # the painted road, which the ground leaves unpainted over water, a little off the deck's straight
    carried, unused = roadnet.lay_decks(corners, [self.deck()])
    self.assertEqual(unused, [])
    self.assertEqual(len(carried), 3)
    self.assertFalse(any(c.y == 6.0 for c in corners), "the bowed corner is the deck's now")
    self.assertTrue(bridge().covers(0.0, 6.0, 2.0))
    self.assertFalse(bridge().covers(0.0, 20.0, 2.0))

  def test_a_ramp_s_foot_lies_on_the_road_that_the_corners_made_where_it_bends_near_the_bank(self):
    # the road bends north-east from x = -60 on: the straight through the deck's ends, extended by its ramp, would leave it
    corners = [roadnet.Corner(f"r1f{k}", x, y, 10.0, width=8.0) for k, (x, y) in
               enumerate([(-150, 40), (-100, 40), (-60, 20), (-30, 0), (0, 0), (30, 0), (60, 0), (100, -20), (150, -20)])]
    for a, b in zip(corners, corners[1:]):
      a.target = b.name
    deck = bridges.levels(bridge(), FlatGround(lambda x, y: 8.0 if abs(x) < 20 else 8.5))
    self.assertGreater(deck.ramp_a, 5.0)
    roadnet.lay_decks(corners, [deck])
    foot = next(c for c in corners if c.name == "b1a")
    # the road from (-100, 40) to (-60, 20) to (-30, 0): the foot lies on one of its straights, not on the line y = 0
    on = lambda p, a, b: abs((b[0] - a[0]) * (p[1] - a[1]) - (b[1] - a[1]) * (p[0] - a[0])) / math.hypot(b[0] - a[0], b[1] - a[1]) < 0.01  # noqa: E731
    path = [(-100, 40), (-60, 20), (-30, 0)]
    self.assertTrue(any(on((foot.x, foot.y), a, b) for a, b in zip(path, path[1:])), (foot.x, foot.y))

  def test_a_road_never_turns_back_at_a_ramp_s_foot_whatever_the_corners_it_replaces(self):
    """The foot of a ramp is the road's own point as far from the deck's end as the ramp is long, found by the point of the road nearest the
    end, and not by the corner nearest it: with the corners far apart the nearest is one a long way off, and the foot lay on the deck or
    behind its end, where the chain went past the deck and came back to it."""
    deck = bridges.levels(bridge(), FlatGround(lambda x, y: 8.0 if abs(x) < 20 else 8.5))
    self.assertGreater(deck.ramp_a, 5.0)
    for xs in ([-200, -120, 0, 120, 200], [-200, -60, 10, 70, 200], [-150, -100, -50, 0, 50, 100, 150], [-90, 0, 40, 160]):
      for flip in (1, -1):
        corners = self.corners([flip * x for x in xs])
        roadnet.lay_decks(corners, [deck])
        run = [c for c in corners if c.name.startswith("b1")]
        along = [flip * c.x for c in run]
        self.assertEqual(along, sorted(along), f"{xs} {flip}: the chain goes on and does not return: {along}")
        self.assertLessEqual(along[0], -deck.bridge.half - 0.5, f"{xs} {flip}: the first foot lies behind the deck's start")
        self.assertGreaterEqual(along[-1], deck.bridge.half + 0.5, f"{xs} {flip}: the last foot lies behind the deck's end")

  def test_the_tip_of_a_hook_is_left_out_and_a_junction_or_a_long_turn_is_not(self):
    def chain(points, names=None):
      out = [roadnet.Corner(n or f"r1f{k}", x, y, 0.0) for k, ((x, y), n) in enumerate(zip(points, names or [None] * len(points)))]
      for a, b in zip(out, out[1:]):
        a.target = b.name
      return out
    # the road runs east, goes 6 past the join and comes back 5 to turn south
    hooked = chain([(0, 0), (30, 0), (36, 1), (31, -3), (30, -30)])
    self.assertEqual(roadnet.drop_hooks(hooked), 1)
    self.assertEqual([c.name for c in hooked], ["r1f0", "r1f1", "r1f3", "r1f4"])
    self.assertEqual(hooked[1].target, "r1f3")
    # a hairpin of long legs is a road's own turn, a right angle is not a hook, and a junction's corner is never left out
    self.assertEqual(roadnet.drop_hooks(chain([(0, 0), (60, 0), (0, 5), (-40, 30)])), 0)
    self.assertEqual(roadnet.drop_hooks(chain([(0, 0), (30, 0), (30, -6), (30, -40)])), 0)
    self.assertEqual(roadnet.drop_hooks(chain([(0, 0), (30, 0), (36, 1), (31, -3), (30, -30)], [None, None, "j4", None, None])), 0)
    # the ends of a chain stay
    ends = chain([(0, 0), (5, 1)])
    self.assertEqual(roadnet.drop_hooks(ends), 0)

  def test_a_hairpin_s_corner_is_eased_into_two_and_a_gentle_bend_is_left(self):
    def chain(points):
      out = [roadnet.Corner(f"r1f{k}", x, y, 0.0, width=8.0) for k, (x, y) in enumerate(points)]
      for a, b in zip(out, out[1:]):
        a.target = b.name
      return out
    # the road runs west 21 along y = 0, turns back 116 degrees and runs 21 on south-east
    pins = chain([(21, 0), (0, 0), (11.5, -17.6), (13, -30)])
    self.assertEqual(roadnet.ease_hairpins(pins), 1)
    self.assertEqual([c.name for c in pins], ["r1f0", "r1f1", "r1f1e", "r1f2", "r1f3"])
    self.assertEqual(pins[1].target, "r1f1e")
    self.assertEqual(pins[2].target, "r1f2")
    self.assertEqual(pins[2].width, 8.0)
    for a, b, c in zip(pins, pins[1:], pins[2:]):
      u, v = (a.x - b.x, a.y - b.y), (c.x - b.x, c.y - b.y)
      turn = 180.0 - math.degrees(math.acos((u[0] * v[0] + u[1] * v[1]) / math.hypot(*u) / math.hypot(*v)))
      self.assertLess(turn, 110.0, (a.name, b.name, c.name))
    # a right angle is a bend, short legs are a hook's, and nothing happens twice
    self.assertEqual(roadnet.ease_hairpins(chain([(0, 0), (30, 0), (30, -30)])), 0)
    self.assertEqual(roadnet.ease_hairpins(chain([(21, 0), (0, 0), (11.5, -17.6), (13, -30)])[:3]), 1)
    self.assertEqual(roadnet.ease_hairpins(pins), 0)
    # a street that turns back in a leg of 6 is eased by two fifths of it, as London's was (110.08 degrees, legs 5.7 and 14.8), and a leg under 5 is not
    narrow = chain([(29.2, -8.7), (5.7, 0.2), (0, 0), (4.6, 14.1), (2.0, 25.3)])
    self.assertEqual(roadnet.ease_hairpins(narrow), 1)
    self.assertEqual([c.name for c in narrow], ["r1f0", "r1f1", "r1f2", "r1f2e", "r1f3", "r1f4"])
    for a, b, c in zip(narrow, narrow[1:], narrow[2:]):
      u, v = (a.x - b.x, a.y - b.y), (c.x - b.x, c.y - b.y)
      turn = 180.0 - math.degrees(math.acos((u[0] * v[0] + u[1] * v[1]) / math.hypot(*u) / math.hypot(*v)))
      self.assertLess(turn, 110.0, (a.name, b.name, c.name))
    self.assertEqual(roadnet.ease_hairpins(chain([(29.2, -8.7), (4.0, 0.15), (0, 0), (4.6, 14.1), (2.0, 25.3)])), 0)
    # a turn of 109.5 degrees is eased too, for the file's tenths of a unit could make it 110.1, which the lines' check counts
    self.assertEqual(roadnet.ease_hairpins(chain([(0, 0), (30, 0), (30 - 6 * math.cos(math.radians(70.5)), 6 * math.sin(math.radians(70.5))),
                                                  (30 + 20, 20 * math.tan(math.radians(40)))])), 1)

  def test_the_surface_is_the_brushes_top_where_there_is_one_and_the_heightmaps_where_not(self):
    class Brushes:
      def at(self, x, y):
        return (7.0 + x / 100.0, (0, 0, 1)) if 0.0 <= x <= 100.0 else None
    class Heightmap:  # as roadnet.Heights.at: a number, or an array
      def at(self, x, y):
        return np.full(np.shape(x), 3.0) if np.ndim(x) else 3.0
    surface = roadnet.Surface(Brushes(), Heightmap())
    self.assertEqual(surface.at(50.0, 0.0), 7.5)
    self.assertEqual(surface.at(150.0, 0.0), 3.0)
    got = surface.at(np.array([-10.0, 0.0, 50.0, 120.0]), np.zeros(4))
    np.testing.assert_allclose(got, [3.0, 7.0, 7.5, 3.0])
    self.assertEqual(got.shape, (4,))
    self.assertEqual(surface.at(np.array([[10.0, 200.0]]), np.zeros((1, 2))).shape, (1, 2))

  def test_a_road_that_runs_the_other_way_is_carried_in_its_own_direction(self):
    corners = self.corners([150, 100, 50, 0, -50, -100, -150])
    roadnet.lay_decks(corners, [self.deck()])
    deck = [c for c in corners if c.name.startswith("b1")]
    self.assertEqual([round(c.x, 1) for c in deck], [28.0, 0.0, -28.0])

  def test_a_lifted_deck_is_a_ramp_up_and_a_ramp_down_and_the_road_follows_it(self):
    corners = self.corners([-150, -100, -50, 0, 50, 100, 150])
    deck = bridges.levels(bridge(), FlatGround(lambda x, y: 8.0 if abs(x) < 20 else 8.5))
    carried, _ = roadnet.lay_decks(corners, [deck])
    laid = [c for c in corners if c.name in carried]
    self.assertEqual(len(laid), len(deck.profile()))
    self.assertAlmostEqual(laid[0].z, 8.5)
    self.assertGreater(laid[1].z, 8.5)
    self.assertAlmostEqual(laid[-1].z, 8.5)

  def test_a_bridge_that_no_road_crosses_is_reported_unused(self):
    corners = self.corners([-150, -100, -50])
    corners = [roadnet.Corner(c.name, c.x, c.y + 400.0, c.z, c.target) for c in corners]
    _, unused = roadnet.lay_decks(corners, [self.deck()])
    self.assertEqual(unused, ["b1"])

  def test_a_road_whose_water_a_bridge_covers_is_not_cut_and_one_it_does_not_is(self):
    g = roadnet.Graph()
    a, b = g.add_node((-100.0, 0.0)), g.add_node((100.0, 0.0))
    g.add_edge(a, b, np.column_stack((np.arange(-100.0, 100.5, 1.0), np.zeros(201))))
    blue = np.zeros((512, 512), bool)
    blue[:, 252:260] = True  # a river, 32 units wide, at x = 0, in a ground 2048 across
    fields = river_fields(blue, 2048.0)
    # the water lies about x = 4 + 4 * 252 - 1024 = -12 to 20: a bridge there covers it
    covered = g.copy()
    crossings = roadnet.cut_water(covered, fields, bridges=[bridge(x=4.0, length=60.0)])
    self.assertEqual([x.get("bridge") for x in crossings], ["b1"])
    self.assertEqual(len(covered.edges), 1, "the road is whole")
    cut = g.copy()
    crossings = roadnet.cut_water(cut, fields, bridges=[bridge(x=300.0, length=60.0)])
    self.assertIsNone(crossings[0].get("bridge"))
    self.assertEqual(len(cut.edges), 2, "cut in two, the water between them left off")

@unittest.skipIf(bridges is None, "needs numpy, scipy and scikit-image")
class StrokesTest(unittest.TestCase):
  """A map's bridges painted as a layer, and read back."""

  def decks(self):
    return [bridges.Bridge("x", "road", -1619.4, 3326.3, 291.0, 125.6, 8.0), bridges.Bridge("x", "rail", 433.4, 1295.2, 183.1, 163.6, 4.0),
            bridges.Bridge("x", "road", -3844.1, 918.2, 232.7, 184.2, 6.0)]

  def test_a_painted_deck_is_read_back_within_a_unit(self):
    decks = self.decks()
    found, said = bridges.from_strokes(bridges.paint(decks, 12000.0, 4096), 12000.0)
    self.assertEqual(said, [])
    self.assertEqual([b.name for b in found], ["b1", "b2", "b3"], "numbered from the north")
    for want in sorted(decks, key=lambda b: -b.y):
      got = found[sorted(decks, key=lambda b: -b.y).index(want)]
      self.assertLess(math.hypot(got.x - want.x, got.y - want.y), 1.5)
      self.assertLess(abs((got.heading - want.heading + 90) % 180 - 90), 0.3)
      self.assertLess(abs(got.length - want.length), 1.5)

  def test_a_short_deck_on_a_coarse_layer_is_read_back_within_a_unit(self):
    """Cappy's layer is 2048 pixels of 7.9 units: a deck of 46 units is under six of them, whichever way it lies."""
    for heading, length in ((0.0, 46.0), (90.0, 49.0), (83.6, 49.1), (62.0, 64.1), (48.7, 71.6), (273.0, 600.8)):
      want = bridges.Bridge("x", "road", -3364.2, 2755.3, heading, length, 8.0)
      found, _ = bridges.from_strokes(bridges.paint([want], 16224.0, 2048), 16224.0)
      self.assertLess(math.hypot(found[0].x - want.x, found[0].y - want.y), 0.6, heading)
      self.assertLess(abs((found[0].heading - heading + 90) % 180 - 90), 0.3, heading)
      self.assertLess(abs(found[0].length - length), 1.0, heading)

  def test_widths_come_from_what_the_stroke_joins(self):
    found, _ = bridges.from_strokes(bridges.paint(self.decks()[:1], 12000.0, 4096), 12000.0, lambda *ends: ("rail", 4.0))
    self.assertEqual((found[0].kind, found[0].width), ("rail", 4.0))

  def test_a_stroke_too_short_for_a_bridge_is_said_and_left_out(self):
    short = bridges.Bridge("x", "road", 0.0, 0.0, 0.0, 12.0, 8.0)
    found, said = bridges.from_strokes(bridges.paint([short], 12000.0, 4096), 12000.0)
    self.assertEqual(found, [])
    self.assertEqual(len(said), 1)

  def test_a_road_through_water_without_a_deck_is_named_and_a_dip_is_not(self):
    wet = lambda x, y: -50 < x < 50
    line = [[(-200.0, 0.0), (200.0, 0.0)]]
    out = bridges.check([], [], wet, lambda x, y: False, 400.0, lines=line)
    self.assertEqual(len(out), 1)
    self.assertIn("100 units of water", out[0])
    dip = lambda x, y: -4 < x < 4
    self.assertEqual(bridges.check([], [], dip, lambda x, y: False, 400.0, lines=line), [])
    deck = bridges.Bridge("b1", "road", 0.0, 0.0, 0.0, 130.0, 8.0)
    self.assertEqual(bridges.check([deck], [], wet, lambda x, y: False, 400.0, lines=line), [])

  def test_a_railway_that_stops_at_water_and_goes_on_beyond_is_named(self):
    size, n = 2000.0, 200
    mask = np.zeros((n, n), dtype=bool)
    mask[99:101, 10:90] = True
    mask[99:101, 118:190] = True
    texel = size / n
    wet = lambda x, y: -size / 2 + 90 * texel < x < -size / 2 + 112 * texel
    there = lambda x, y: bool(mask[min(max(int((size / 2 - y) / texel), 0), n - 1), min(max(int((x + size / 2) / texel), 0), n - 1)])
    ends = bridges.path_ends(mask, size)
    self.assertGreaterEqual(len(ends), 4)
    out = bridges.check([], ends, wet, there, size)
    self.assertTrue(any("a path stops at the water" in line for line in out), out)
    # and with a deck over the gap it is quiet
    mid = -size / 2 + 101 * texel
    deck = bridges.Bridge("b1", "rail", mid, 0.0, 0.0, 26 * texel + 2 * bridges.EXTRA, 4.0)
    self.assertEqual([line for line in bridges.check([deck], ends, wet, there, size) if "stops at the water" in line], [])


if __name__ == "__main__":
  unittest.main()


class VValley:
  """Ground of a V-shaped valley, its floor at 0 along the line x = 0, rising `slope` to a unit either side: what `sceneryfu.Ground.at` gives."""

  def __init__(self, slope=0.4):
    self.slope = slope

  def at(self, x, y):
    return (self.slope * abs(x), None)


@unittest.skipUnless(bridgefu, "bridgefu needs numpy, scipy and scikit-image")
class ViaductTest(unittest.TestCase):

  def deck(self, length=600.0, slope=0.4):
    # heading 90: the deck runs along y... so make it cross the valley's floor, which lies along y: heading 0, along x
    b = bridges.Bridge("v", "road", 0.0, 0.0, 0.0, length, 6.0)
    ground = VValley(slope)
    return bridges.levels(b, ground), ground

  def test_a_deck_over_25_units_high_is_a_viaduct_and_a_low_one_is_not(self):
    deck, ground = self.deck()
    self.assertGreaterEqual(bridgefu.height_over(deck, ground), bridgefu.ARCH_FROM)
    low, ground = self.deck(length=100.0)
    self.assertLess(bridgefu.height_over(low, ground), bridgefu.ARCH_FROM)
    import random
    self.assertEqual(len(bridgefu.deck_brushes(low, random.Random(1), ground)), 1 + 2 + max(0, int(__import__("math").ceil((100 - 2 * bridges.EXTRA) / bridgefu.SPAN_LENGTH)) - 1))

  def test_one_arch_is_over_the_river_and_none_is_a_sliver_or_a_giant(self):
    for length in (400.0, 520.0, 600.0, 733.0):
      deck, ground = self.deck(length)
      piers = bridgefu.river_bays(deck, ground)
      spans = [b - a for a, b in zip(piers, piers[1:])]
      self.assertTrue(any(a <= -1.0 and b >= 1.0 for a, b in zip(piers, piers[1:])), f"{length}: an arch over x = 0")
      self.assertGreater(min(spans), 0.7 * bridgefu.ARCH_SPAN, f"{length}: {spans}")
      self.assertLess(max(spans), 1.5 * bridgefu.ARCH_SPAN, f"{length}: {spans}")
      self.assertTrue(bridges.EXTRA <= piers[0] + length / 2 <= bridgefu.ARCH_SPAN / 2 and bridges.EXTRA <= length / 2 - piers[-1] <= bridgefu.ARCH_SPAN / 2, f"{piers}")

  def test_the_arches_are_round_and_the_piers_widen_to_their_foot(self):
    deck, ground = self.deck()
    solids = bridgefu.viaduct_solids(deck, ground)
    piers = [pts for pts, kind in solids if kind == "stone" and max(p[0] for p in pts) - min(p[0] for p in pts) < 20 and max(p[2] for p in pts) - min(p[2] for p in pts) > 40
             and len({round(p[2], 3) for p in pts}) == 2]
    self.assertTrue(piers)
    for pts in piers:
      foot = [p for p in pts if p[2] == min(q[2] for q in pts)]
      top = [p for p in pts if p[2] == max(q[2] for q in pts)]
      self.assertGreater(max(p[0] for p in foot) - min(p[0] for p in foot), max(p[0] for p in top) - min(p[0] for p in top) + 1.0)
    # the river's arch is ARCH_CHORDS strips, side by side
    strips = [pts for pts, kind in solids if kind == "stone" and -30 < sum(p[0] for p in pts) / len(pts) < 30]
    self.assertGreaterEqual(len(strips), bridgefu.ARCH_CHORDS)

  def test_the_brushes_are_convex_stone_and_a_road_and_their_count_is_known(self):
    deck, ground = self.deck()
    import random
    lines = bridgefu.deck_brushes(deck, random.Random(1), ground)
    bays = len(bridgefu.river_bays(deck, ground)) - 1
    # a slab and two parapets, each bay's arch in ARCH_CHORDS strips, and each pier and abutment's stone: two for a pier (its body and its cap), one for an end
    self.assertEqual(len(lines), 3 + bays * bridgefu.ARCH_CHORDS + 2 + (bays - 1) * 2)

  def test_a_viaduct_is_8_wide_between_its_parapets_though_its_road_is_6(self):
    deck, ground = self.deck()
    self.assertEqual(deck.bridge.width, 6.0)
    ys = [p[1] for pts, kind in bridgefu.viaduct_solids(deck, ground) if kind == "deck" for p in pts]
    self.assertAlmostEqual(max(ys) - min(ys), 2 * (bridgefu.VIADUCT_WIDTH / 2 + bridges.PARAPET + bridgefu.CORNICE), places=3)
    self.assertAlmostEqual(bridgefu.viaduct_half_width(deck.bridge), 4.0 + bridges.PARAPET)

  def test_the_deck_meets_the_ground_at_both_ends_and_is_held_up_there_with_no_gap_or_tip(self):
    for slope in (0.4, 0.1):
      deck, ground = self.deck(slope=slope)
      b = deck.bridge
      solids = [pts for pts, kind in bridgefu.viaduct_solids(deck, ground) if kind == "stone"]
      for sign in (-1, 1):
        end = sign * b.half
        self.assertAlmostEqual(deck.top(end), ground.at(end, 0.0)[0], places=3, msg="level with the ground at the end")
        for k in range(0, 15):
          u = end - sign * k
          if deck.top(u) - ground.at(u, 0.0)[0] > bridgefu.ABUTMENT_HEIGHT:
            continue
          under = [pts for pts in solids if min(p[0] for p in pts) - 1e-6 <= u <= max(p[0] for p in pts) + 1e-6]
          self.assertTrue(under, f"stone under the deck at {u}")
          self.assertLessEqual(min(p[2] for pts in under for p in pts), ground.at(u, 0.0)[0] + 0.5, f"it reaches the ground at {u}")
          top = max(p[2] for pts in under for p in pts)
          self.assertAlmostEqual(top, deck.top(u) - bridgefu.VIADUCT_THICK, delta=0.05, msg=f"and meets the deck at {u}")

  def test_the_ground_that_climbs_on_past_an_end_is_told(self):
    deck, ground = self.deck(slope=0.4)
    rises = bridgefu.end_rises(deck, ground)
    self.assertAlmostEqual(rises[0], 4.0, delta=0.2)
    flat, ground = self.deck(length=600.0, slope=0.0)
    self.assertLess(max(bridgefu.end_rises(flat, ground)), 0.1)

  def test_a_pier_is_sunk_on_its_downhill_side_as_far_as_its_uphill_side(self):
    deck, ground = self.deck()
    for pts, kind in bridgefu.viaduct_solids(deck, ground):
      us = [p[0] for p in pts]
      zs = [p[2] for p in pts]
      if kind != "stone" or max(us) - min(us) > 20 or max(zs) - min(zs) < 40 or len({round(z, 3) for z in zs}) != 2:
        continue
      foot = min(zs)
      lo, hi = min(us), max(us)
      for x in (lo, hi):
        self.assertLessEqual(foot, ground.at(x, 0.0)[0] - bridgefu.SINK + 1e-6, f"the foot is {bridgefu.SINK} under the ground at its edge {x}")
      self.assertLess(foot, min(ground.at(x, 0.0)[0] for x in (lo, hi)) - bridgefu.SINK + 1e-6)
