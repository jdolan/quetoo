import math
import tempfile
import unittest
from pathlib import Path

import mapfile
import sceneryfu
from terrainfu import brushes as terrain_brushes
from mapfile import CAULK, HULL, SKY, Entity, box_brush, brush_planes, brush_vertices, parse_map
from sceneryfu import Ground, Scatter, SceneryError, include, scatter

try:
  from PIL import Image
except ImportError:
  Image = None

try:
  import numpy as np
  import scipy  # noqa: F401
  import skimage  # noqa: F401
except ImportError:
  np = None

GRASS = "aces/grass"


def ramp(x0, x1, y0, y1, z0, z1, base=-16):
  """A brush over [x0, x1] by [y0, y1], whose top rises from z0 at x0 to z1 at x1."""
  return [
    f"( {x0} {y0} {z0} ) ( {x0} {y1} {z0} ) ( {x1} {y0} {z1} ) {GRASS} [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 1 1",
    f"( {x0} {y0} {base} ) ( {x1} {y0} {base} ) ( {x0} {y1} {base} ) {CAULK} [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 1 1",
    f"( {x0} {y0} {base} ) ( {x0} {y1} {base} ) ( {x0} {y0} {base + 1} ) {CAULK} [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 1 1",
    f"( {x1} {y0} {base} ) ( {x1} {y0} {base + 1} ) ( {x1} {y1} {base} ) {CAULK} [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 1 1",
    f"( {x0} {y0} {base} ) ( {x0} {y0} {base + 1} ) ( {x1} {y0} {base} ) {CAULK} [ 1 0 0 0 ] [ 0 0 -1 0 ] 0 1 1",
    f"( {x0} {y1} {base} ) ( {x1} {y1} {base} ) ( {x0} {y1} {base + 1} ) {CAULK} [ 1 0 0 0 ] [ 0 0 -1 0 ] 0 1 1",
  ]


def flat(x0, y0, x1, y1, z=0, texture=GRASS):
  return box_brush((x0, y0, z - 16), (x1, y1, z), (CAULK, CAULK, CAULK, texture, CAULK, CAULK), 1)


def world(*brushes, keys=None):
  return [Entity(dict({"classname": "worldspawn"}, **(keys or {})), list(brushes))]


def models(entities):
  out = []
  for e in entities:
    if e.classname == "misc_model":
      x, y, z = (float(v) for v in e.keys["origin"].split())
      out.append((x, y, z))
  return out


class GroundTest(unittest.TestCase):
  def test_height_on_a_sloped_brush(self):
    ground = Ground(world(ramp(0, 100, 0, 50, 10, 60)))
    self.assertEqual([round(v, 6) for v in ground.bounds], [0, 0, 100, 50])
    z, normal = ground.at(40, 25)
    self.assertAlmostEqual(z, 30)
    self.assertAlmostEqual(math.degrees(math.acos(normal[2])), math.degrees(math.atan(0.5)))
    self.assertAlmostEqual(ground.at(100, 50)[0], 60)
    self.assertIsNone(ground.at(101, 25))
    self.assertIsNone(ground.at(50, -1))

  def test_the_highest_top_wins_and_tool_brushes_are_not_ground(self):
    sky = box_brush((-1000, -1000, 500), (1000, 1000, 600), (SKY,) * 6, 1)
    clip = box_brush((0, 0, 0), (10, 10, 200), ("common/clip",) * 6, 1)
    ground = Ground(world(flat(-100, -100, 100, 100), flat(-10, -10, 10, 10, 40), sky, clip,
                          keys={"message": "x"}))
    self.assertEqual([round(v, 6) for v in ground.bounds], [-100, -100, 100, 100])
    self.assertAlmostEqual(ground.at(0, 0)[0], 40)
    self.assertAlmostEqual(ground.at(50, 50)[0], 0)
    self.assertEqual(ground.at(5, 5)[1], (0.0, 0.0, 1.0))

  def test_func_groups_are_ground_and_other_entities_are_not(self):
    entities = world(flat(0, 0, 10, 10)) + [Entity({"classname": "func_group"}, [flat(0, 0, 10, 10, 20)]),
                                           Entity({"classname": "func_door"}, [flat(0, 0, 10, 10, 90)])]
    self.assertAlmostEqual(Ground(entities).at(5, 5)[0], 20)

  def test_the_lowest_ground_may_lie_inside_an_outline(self):
    # a valley's floor crosses the outline, and is lower than its corners
    ground = Ground(world(ramp(0, 50, 0, 50, 20, 0), ramp(50, 100, 0, 50, 0, 20)))
    self.assertAlmostEqual(ground.lowest([(40, 10), (60, 10), (60, 30), (40, 30)]), 0)
    self.assertAlmostEqual(ground.lowest([(52, 10), (60, 10), (60, 30), (52, 30)]), 0.8)
    # a pit's bottom, a corner of the terrain's brushes, lies inside it
    pit = terrain_brushes.build_terrain(lambda fx, fy: 2 * math.hypot(fx - 0.5, fy - 0.5), (200, 200), 100, (0, 100))
    ground = Ground(terrain_brushes.terrain_map(pit, GRASS, 1))
    outline = [(-20, -20), (20, -20), (20, 20), (-20, 20)]
    self.assertGreater(min(ground.at(x, y)[0] for x, y in outline), 10)
    self.assertAlmostEqual(ground.lowest(outline), 0)
    self.assertIsNone(ground.lowest([(500, 500), (510, 500), (510, 510)]))

  def test_a_map_without_ground_is_refused(self):
    with self.assertRaises(SceneryError):
      Ground(world(box_brush((0, 0, 0), (10, 10, 10), (SKY,) * 6, 1)))


class ScatterTest(unittest.TestCase):
  def test_models_stand_on_the_ground_inside_the_margin(self):
    entities = world(ramp(0, 1000, 0, 1000, 0, 100))
    placed, _ = scatter(entities, Ground(entities), Scatter("models/tree.obj", 200, (10, 20), 2.0, margin=50))
    self.assertEqual(len(placed), 200)
    for e in placed:
      x, y, z = (float(v) for v in e.keys["origin"].split())
      self.assertTrue(50 <= x <= 950 and 50 <= y <= 950)
      self.assertAlmostEqual(z, x / 10, places=2)
      self.assertEqual(e.keys["model"], "models/tree.obj")
      self.assertTrue(5.0 <= float(e.keys["scale"]) <= 10.0)
      self.assertRegex(e.keys["angles"], r"^0 \d+ 0$")
    self.assertEqual(list(placed[0].keys), ["classname", "model", "origin", "angles", "scale"])

  def test_slopes_steeper_than_the_limit_stay_bare(self):
    entities = world(flat(0, 0, 500, 500), ramp(500, 1000, 0, 500, 0, 500))
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, max_slope=30))
    self.assertTrue(all(x <= 500 for x, _, _ in models(placed)))
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, max_slope=50))
    self.assertTrue(any(x > 500 for x, _, _ in models(placed)))

  def test_spacing_keeps_models_apart_from_each_other_and_from_the_map_s(self):
    existing = Entity({"classname": "misc_model", "model": "m.obj", "origin": "500 500 0"})
    entities = world(flat(0, 0, 1000, 1000)) + [existing]
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 150, spacing=40, seed=3))
    points = [(x, y) for x, y, _ in models(placed)] + [(500, 500)]
    self.assertGreaterEqual(min(math.dist(a, b) for i, a in enumerate(points) for b in points[i + 1:]), 40)

  def test_keep_outs_and_impossible_requests(self):
    entities = world(flat(0, 0, 1000, 1000))
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, keep_out=[(500, 500, 200)]))
    self.assertTrue(all(math.dist((x, y), (500, 500)) > 200 for x, y, _ in models(placed)))
    with self.assertRaises(SceneryError):
      scatter(entities, Ground(entities), Scatter("m.obj", 100, spacing=200))
    with self.assertRaises(SceneryError):
      scatter(entities, Ground(entities), Scatter("m.obj", 10, margin=600))

  def test_clusters_gather_their_share(self):
    entities = world(flat(-2000, -2000, 2000, 2000))
    s = Scatter("m.obj", 400, clusters=0, cluster_at=[(1000, 1000, 100)], cluster_share=1.0, seed=5)
    placed, centers = scatter(entities, Ground(entities), s)
    self.assertEqual(centers, [(1000, 1000, 100)])
    self.assertTrue(all(math.dist((x, y), (1000, 1000)) < 300 for x, y, _ in models(placed)))

    s = Scatter("m.obj", 1000, clusters=4, cluster_radius=(50, 60), cluster_share=0.5, seed=6)
    placed, centers = scatter(entities, Ground(entities), s)
    self.assertEqual(len(centers), 4)
    near = sum(1 for x, y, _ in models(placed) if any(math.dist((x, y), c[:2]) < 3 * c[2] / 2 for c in centers))
    self.assertTrue(450 < near < 600, near)

  def test_the_mask_sets_the_density(self):
    entities = world(flat(0, 0, 1000, 1000))
    dense_east = lambda fx, fy: 1.0 if fx > 0.5 else 0.0
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, mask=dense_east, seed=7))
    self.assertTrue(all(x >= 500 for x, _, _ in models(placed)))

  def test_include_merges_keys_brushes_and_entities(self):
    base = world(flat(0, 0, 10, 10), keys={"message": "Base", "sky": "miramar"})
    hand = parse_map(mapfile.format_map(world(flat(0, 0, 1, 1, 5), keys={"message": "Hand"}) +
                                        [Entity({"classname": "info_player_start", "origin": "0 0 100"})]))
    self.assertEqual(include(base, hand), (1, 1))
    self.assertEqual(base[0].keys, {"classname": "worldspawn", "message": "Hand", "sky": "miramar"})
    self.assertEqual(len(base[0].brushes), 2)
    self.assertEqual([e.classname for e in base], ["worldspawn", "info_player_start"])
    with self.assertRaises(SceneryError):
      include([Entity({"classname": "light"})], hand)


class MainTest(unittest.TestCase):
  def test_passes_chain(self):
    with tempfile.TemporaryDirectory() as d:
      game = Path(d) / "game"
      (game / "models").mkdir(parents=True)
      (game / "models" / "tree.obj").write_text("v 0 0 0\nv 1 4 1\nf 1 2 2\n")
      terrain, first, second = (str(Path(d) / n) for n in ("terrain.map", "first.map", "second.map"))
      hand = str(Path(d) / "entities.map")
      mapfile.write_map(world(ramp(0, 1000, 0, 1000, 0, 100)), terrain)
      mapfile.write_map([Entity({"classname": "worldspawn", "fog_far": "4096"}),
                         Entity({"classname": "info_player_start", "origin": "500 500 300", "angle": "37"})], hand)

      args = ["--scatter", "models/tree.obj", "--game", str(game), "--count", "50", "--height", "8", "12"]
      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", first] + args + ["--seed", "1"]), 0)
      self.assertEqual(sceneryfu.main(["-i", first, "-o", second, "--include", hand, "--spacing", "5"] + args[:-3]
                                      + ["--seed", "2"]), 0)
      entities = mapfile.read_map(second)
      self.assertEqual(entities[0].keys["fog_far"], "4096")
      self.assertEqual(sum(1 for e in entities if e.classname == "misc_model"), 100)
      self.assertEqual(sum(1 for e in entities if e.classname == "info_player_start"), 1)
      scales = [float(e.keys["scale"]) for e in entities[1:51] if "scale" in e.keys]
      self.assertEqual(len(scales), 50)
      self.assertTrue(all(2.0 <= s <= 3.0 for s in scales))

      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", first, "--scatter", "models/missing.obj", "--game",
                                       str(game), "--count", "5", "--height", "1", "2"]), 1)
      with self.assertRaises(SystemExit):
        sceneryfu.parse_args(["--count", "5"])
      with self.assertRaises(SystemExit):
        sceneryfu.parse_args(["--scatter", "m.obj", "--count", "5", "--height", "1", "2"])

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_mask_channels_are_read_from_the_image(self):
    with tempfile.TemporaryDirectory() as d:
      terrain, out, mask = (str(Path(d) / n) for n in ("terrain.map", "out.map", "mask.png"))
      mapfile.write_map(world(flat(0, 0, 1000, 1000)), terrain)
      # trees (green) only in the west half, roads (red) only in the east
      Image.frombytes("RGB", (2, 1), bytes([0, 255, 0, 255, 0, 0])).resize((64, 1), Image.NEAREST).save(mask)
      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", out, "--scatter", "m.obj", "--count", "100",
                                       "--mask", mask, "--channel", "G"]), 0)
      # the mask blends across its middle pixels, a few units either side of x = 500
      self.assertTrue(all(x < 510 for x, _, _ in models(mapfile.read_map(out))))
      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", out, "--scatter", "m.obj", "--count", "100",
                                       "--mask", mask, "--channel", "R"]), 0)
      self.assertTrue(all(x > 490 for x, _, _ in models(mapfile.read_map(out))))


MANIFEST = [
  {"name": "house", "model": "models/house.obj", "category": "house", "footprint": [8, 10], "height": 7},
  {"name": "barn", "model": "models/barn.obj", "category": "barn", "footprint": {"x": 12, "y": 18}, "height": 9},
  {"name": "church", "model": "models/church.obj", "category": "church", "footprint": [30, 14], "height": 20},
]


def road_map(pixels=401, extent=2000):
  """A terrain map of a road running east and west through the middle, 12 units wide, with a square 50
  units across at its center, at 5 units a pixel."""
  half = extent / 2
  rgb = np.zeros((pixels, pixels, 3))
  ys = half - np.arange(pixels) / (pixels - 1) * extent
  xs = -half + np.arange(pixels) / (pixels - 1) * extent
  x, y = np.meshgrid(xs, ys)
  rgb[..., 0] = ((np.abs(y) <= 6) | (np.hypot(x, y) <= 50)).astype(float)
  return rgb


def lots(placed, manifest):
  out = []
  by_model = {b.model: b for b in manifest}
  for e in placed:
    b = by_model[e.keys["model"]]
    x, y, _ = (float(v) for v in e.keys["origin"].split())
    yaw = math.radians(float(e.keys["angles"].split()[1]))
    out.append((sceneryfu.Lot(x, y, yaw, b.depth / 2, b.width / 2), b))
  return out


class ManifestTest(unittest.TestCase):
  def test_entries_give_their_model_kind_and_footprint(self):
    with tempfile.TemporaryDirectory() as d:
      path = str(Path(d) / "buildings.json")
      import json
      Path(path).write_text(json.dumps({"buildings": MANIFEST}))
      manifest = sceneryfu.load_manifest(path)
      self.assertEqual([(b.name, b.category, b.depth, b.width) for b in manifest],
                       [("house", "house", 8, 10), ("barn", "barn", 12, 18), ("church", "church", 30, 14)])
      Path(path).write_text(json.dumps(MANIFEST[:1]))
      self.assertEqual(len(sceneryfu.load_manifest(path)), 1)
      for bad in ([], [{"model": "m.obj", "category": "house"}], [{"model": "m.obj", "footprint": [1, 1]}],
                  [{"model": "m.obj", "category": "house", "footprint": [0, 4]}],
                  [{"model": "m.obj", "category": "house", "footprint": [4, 4]}],
                  [{"model": "models/mapobjects/buildings/farmhouse4_stone/farmhouse4_stone.obj",
                    "category": "house", "footprint": [4, 4], "height": 5}]):
        Path(path).write_text(json.dumps(bad))
        with self.assertRaises(SceneryError):
          sceneryfu.load_manifest(path)

  def test_entries_may_give_a_hull_and_the_manifest_a_foundation(self):
    import json
    mill = {"name": "mill", "model": "models/mill.obj", "category": "mill", "footprint": [15, 20], "height": 20,
            "hull": {"x": [-4.7, 0.9], "y": [-2.8, 2.8], "height": 11.9}}
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "buildings.json"
      path.write_text(json.dumps({"foundation": 0.75, "buildings": [MANIFEST[0], mill]}))
      house, windmill = sceneryfu.load_manifest(str(path))
      self.assertEqual((house.hull, house.foundation), (None, 0.75))
      self.assertEqual((windmill.hull, windmill.foundation), ((-4.7, -2.8, 0.9, 2.8, 11.9), 0.75))
      for hull in ({"x": [-4.7, 0.9], "y": [-2.8, 2.8]}, {"x": [1, 1], "y": [-1, 1], "height": 3}, [1, 2]):
        path.write_text(json.dumps([dict(mill, hull=hull)]))
        with self.assertRaises(SceneryError):
          sceneryfu.load_manifest(str(path))

  def test_lots_overlap_by_their_separating_axes(self):
    a = sceneryfu.Lot(0, 0, 0, 5, 3)
    self.assertTrue(a.overlaps(sceneryfu.Lot(9, 0, 0, 5, 3)))
    self.assertFalse(a.overlaps(sceneryfu.Lot(11, 0, 0, 5, 3)))
    self.assertTrue(a.overlaps(sceneryfu.Lot(11, 0, 0, 5, 3), gap=2))
    # turned a quarter, the second reaches only 3 toward the first
    self.assertFalse(a.overlaps(sceneryfu.Lot(8.5, 0, math.pi / 2, 5, 3)))
    self.assertTrue(a.contains(4.9, 2.9))
    self.assertFalse(a.contains(5.1, 0))


def standing(model, x, y, z=0, yaw=0):
  return Entity({"classname": "misc_model", "model": model, "origin": f"{x} {y} {z}", "angles": f"0 {yaw} 0"})


def inside_hull(planes, x, y, z, epsilon=0.01):
  return all(p.normal[0] * x + p.normal[1] * y + p.normal[2] * z - p.dist <= epsilon for p in planes)


class SharedHullTest(unittest.TestCase):
  HOUSE = sceneryfu.Building("house", "models/house.obj", "house", 8, 10, 7)
  TALL = sceneryfu.Building("tall", "models/tall.obj", "house", 8, 10, 12)
  MILL = sceneryfu.Building("mill", "models/mill.obj", "mill", 15, 20, 20, (-4.7, -2.8, 0.9, 2.8, 11.9), 0.75)

  def setUp(self):
    self.ground = Ground(world(flat(-500, -500, 500, 500, 10)))
    self.by_model = {b.model: b for b in (self.HOUSE, self.TALL, self.MILL)}

  def covered(self, placed, brushes):
    """Every building's hull, at mid height, lies inside one of the brushes."""
    hulls = [brush_planes(b) for b in brushes]
    for e in placed:
      outline, top = sceneryfu.footprint(e, self.by_model[e.keys["model"]])
      self.assertTrue(any(all(inside_hull(planes, x, y, top - 1) for x, y in outline) for planes in hulls), e.keys)

  def test_a_row_of_houses_shares_hulls_that_cover_each(self):
    # eight houses 8 deep and 10 wide, 2 apart along y, on a slight turn
    placed = [standing("models/house.obj", 0, k * 12, 10, 3 * (k % 2)) for k in range(8)]
    brushes = sceneryfu.hulls(placed, self.by_model, self.ground)
    self.assertLess(len(brushes), 4)
    self.covered(placed, brushes)
    for b in brushes:
      planes = brush_planes(b)
      self.assertEqual({p.texture for p in planes}, {HULL})
      zs = [round(v[2], 6) for v in brush_vertices(planes)]
      self.assertEqual((min(zs), max(zs)), (10, 17))
      xs, ys = zip(*{(round(v[0], 2), round(v[1], 2)) for v in brush_vertices(planes)})
      self.assertLessEqual(max(ys) - min(ys), sceneryfu.HULL_SPAN + 1e-6)

  def test_houses_a_hull_would_overreach_keep_their_own(self):
    # across 30 of open ground, and one far taller than its neighbour
    placed = [standing("models/house.obj", 0, 0, 10), standing("models/house.obj", 30, 0, 10),
              standing("models/house.obj", 0, 200, 10), standing("models/tall.obj", 0, 212, 10)]
    brushes = sceneryfu.hulls(placed, self.by_model, self.ground)
    self.assertEqual(len(brushes), 4)
    self.covered(placed, brushes)

  def test_a_hull_never_reaches_over_a_road(self):
    # two houses 4 apart either side of a road 3 wide that runs along x = 0
    pixels, extent = 401, 1000
    xs = -extent / 2 + np.arange(pixels) / (pixels - 1) * extent
    road = np.zeros((pixels, pixels, 3))
    road[:, np.abs(xs) <= 1.5, 0] = 1.0
    terrain = sceneryfu.TerrainMap(road, self.ground.bounds)
    placed = [standing("models/house.obj", -6, 0, 10, 0), standing("models/house.obj", 6, 0, 10, 0)]
    self.assertEqual(len(sceneryfu.hulls(placed, self.by_model, self.ground)), 1)
    self.assertEqual(len(sceneryfu.hulls(placed, self.by_model, self.ground, terrain=terrain)), 2)

  def test_a_building_with_a_hull_of_its_own_keeps_it_and_span_0_gives_each_its_own(self):
    placed = [standing("models/mill.obj", 0, 0, 10), standing("models/house.obj", 0, 12, 10),
              standing("models/house.obj", 0, 24, 10)]
    brushes = sceneryfu.hulls(placed, self.by_model, self.ground)
    self.assertEqual(len(brushes), 2)
    self.assertEqual(brushes[0], sceneryfu.hull(placed[0], self.MILL, self.ground))
    self.assertEqual(len(sceneryfu.hulls(placed, self.by_model, self.ground, span=0)), 3)

  def test_open_ground_is_the_widest_gap_between_the_outlines_and_the_box(self):
    box = [(0, 0), (25, 0), (25, 10), (0, 10)]
    a, b = [(0, 0), (10, 0), (10, 10), (0, 10)], [(15, 0), (25, 0), (25, 10), (15, 10)]
    self.assertAlmostEqual(sceneryfu.open_ground(box, [a, b]), 5.0, delta=1.0)
    self.assertEqual(sceneryfu.open_ground(box, [box]), 0.0)
    # an L of two houses leaves a square 15 wide in the corner of their box
    c = [(0, 10), (10, 10), (10, 25), (0, 25)]
    self.assertAlmostEqual(sceneryfu.open_ground([(0, 0), (25, 0), (25, 25), (0, 25)], [b, c]), 15.0, delta=1.0)

  def test_the_oriented_box_lies_along_the_points(self):
    corners, area, length = sceneryfu.oriented_box([(0, 0), (10, 10), (9, 11), (-1, 1)])
    self.assertAlmostEqual(area, math.hypot(10, 10) * math.hypot(1, 1))
    self.assertAlmostEqual(length, math.hypot(10, 10))
    self.assertEqual(len(corners), 4)


class HullTest(unittest.TestCase):
  def test_the_hull_turns_with_the_building_and_reaches_below_the_lowest_ground(self):
    ground = Ground(world(ramp(-100, 100, -100, 100, 0, 20)))
    mill = sceneryfu.Building("mill", "models/mill.obj", "mill", 15, 20, 20, (-4.7, -2.8, 0.9, 2.8, 11.9), 0.75)
    entity = Entity({"classname": "misc_model", "model": mill.model, "origin": "10 20 11", "angles": "0 90 0"})
    planes = brush_planes(sceneryfu.hull(entity, mill, ground))
    self.assertEqual({p.texture for p in planes}, {HULL})
    # turned a quarter, the hull's x runs north and its y west; the ground is lowest on its west side, at
    # 10.72, and the hull reaches its foundation below that, to the unit
    corners = {tuple(round(c, 3) for c in v) for v in brush_vertices(planes)}
    self.assertEqual(corners, {(x, y, z) for x in (7.2, 12.8) for y in (15.3, 20.9) for z in (9, 22.9)})
    # with no hull of its own, it is its footprint, to its height
    house = sceneryfu.Building("house", "models/house.obj", "house", 8, 10, 7)
    entity = Entity({"classname": "misc_model", "model": house.model, "origin": "0 0 10", "angles": "0 0 0"})
    planes = brush_planes(sceneryfu.hull(entity, house, ground))
    corners = {tuple(round(c, 3) for c in v) for v in brush_vertices(planes)}
    self.assertEqual(corners, {(x, y, z) for x in (-4, 4) for y in (-5, 5) for z in (9, 17)})
    entity.keys["origin"] = "500 500 0"
    with self.assertRaises(SceneryError):
      sceneryfu.hull(entity, house, ground)


@unittest.skipUnless(np is not None, "buildings need numpy, scipy and scikit-image")
class BuildingsTest(unittest.TestCase):
  @classmethod
  def setUpClass(cls):
    cls.manifest = [sceneryfu.Building(e["name"], e["model"], e["category"],
                                       *(e["footprint"] if isinstance(e["footprint"], list)
                                         else (e["footprint"]["x"], e["footprint"]["y"])), e["height"])
                    for e in MANIFEST]
    cls.entities = world(flat(-1000, -1000, 1000, 1000))
    cls.ground = Ground(cls.entities)
    cls.terrain = sceneryfu.TerrainMap(road_map(), cls.ground.bounds)
    cls.placed, cls.counts = sceneryfu.build(cls.entities, cls.ground, cls.terrain,
                                             sceneryfu.Buildings(cls.manifest, farm_density=4.0, seed=3))
    cls.lots = lots(cls.placed, cls.manifest)

  def test_on_a_slope_buildings_neither_sink_nor_float(self):
    # a hillside rising 30 in 100 to the east, across the road
    entities = world(ramp(-1000, 1000, -1000, 1000, 0, 600))
    ground = Ground(entities)
    manifest = [sceneryfu.Building(b.name, b.model, b.category, b.depth, b.width, b.height, foundation=0.75)
                for b in self.manifest]
    placed, _ = sceneryfu.build(entities, ground, sceneryfu.TerrainMap(road_map(), ground.bounds),
                                sceneryfu.Buildings(manifest, farm_density=4.0, seed=3))
    self.assertGreater(len(placed), 20)
    capped = 0
    for (lot, b), e in zip(lots(placed, manifest), placed):
      z = float(e.keys["origin"].split()[2])
      corners = [(lot.x + a * lot.hx * u[0] + c * lot.hy * v[0], lot.y + a * lot.hx * u[1] + c * lot.hy * v[1])
                 for u, v in [lot.axes()] for a in (-1, 1) for c in (-1, 1)]
      middle, lowest = ground.at(lot.x, lot.y)[0], min(ground.at(x, y)[0] for x, y in corners)
      # it stands on the ground at its middle, but no higher than its foundation above the lowest ground
      # under it, so that its walls reach the ground all round, and never buries its origin
      self.assertAlmostEqual(z, min(middle, lowest + 0.75), delta=0.06)
      self.assertLessEqual(middle - z, sceneryfu.BURIED + 0.06)
      capped += middle - z > 0.06
    self.assertGreater(capped, 0)
    # the barns and the church front the road, which climbs the slope, too broadly to stand beside it
    self.assertEqual({e.keys["model"] for e in placed}, {"models/house.obj"})

  def test_the_square_is_a_village(self):
    self.assertEqual(self.counts["villages"], 1)
    (vx, vy), = self.terrain.villages(220)
    self.assertLess(math.hypot(vx, vy), 10)

  def test_buildings_face_the_road(self):
    self.assertGreater(len(self.lots), 30)
    for lot, b in self.lots:
      (ux, uy), _ = lot.axes()
      ahead = self.terrain.sample(lot.x + ux * (lot.hx + 6), lot.y + uy * (lot.hx + 6))[0]
      behind = self.terrain.sample(lot.x - ux * lot.hx, lot.y - uy * lot.hx)[0]
      if b.category != "barn":
        self.assertGreater(ahead, 0.5, (lot, b.name))
      self.assertLess(behind, 0.35)
    # along the straight road, they face due north or south
    for lot, _ in self.lots:
      if abs(lot.x) > 300:
        self.assertAlmostEqual(abs(math.sin(lot.yaw)), 1.0, places=2)

  def test_buildings_keep_off_the_road_and_apart(self):
    for lot, _ in self.lots:
      for x, y in lot.points():
        self.assertLessEqual(self.terrain.sample(x, y)[0], 0.35)
        if abs(lot.x) > 300:
          self.assertGreaterEqual(abs(y), 6 + 4 - 1)
    for k, (a, _) in enumerate(self.lots):
      for b, _ in self.lots[k + 1:]:
        self.assertFalse(a.overlaps(b, 2.0 - 1e-6), (a, b))

  def test_yard_density_is_the_share_of_village_houses_with_a_yard_behind(self):
    def yards(density):
      placed, _ = sceneryfu.build(self.entities, self.ground, self.terrain,
                                  sceneryfu.Buildings(self.manifest, yard_density=density, farm_density=0.0, seed=3))
      behind = 0
      for lot, b in lots(placed, self.manifest):
        (ux, uy), _ = lot.axes()
        # a yard's barn faces its house, across the yard, not the road
        behind += self.terrain.sample(lot.x + ux * (lot.hx + 6), lot.y + uy * (lot.hx + 6))[0] <= 0.5
      return behind, len(placed)
    none, some, every = yards(0.0), yards(0.5), yards(1.0)
    self.assertEqual(none[0], 0)
    self.assertGreater(some[0], 0)
    self.assertGreater(every[0], some[0])
    self.assertGreater(every[1], none[1])

  def city_mask(self):
    """The map's city: 800 units square about the middle, whose blocks lie north and south of the road."""
    pixels, extent = 401, 2000
    xs = -extent / 2 + np.arange(pixels) / (pixels - 1) * extent
    x, y = np.meshgrid(xs, extent / 2 - np.arange(pixels) / (pixels - 1) * extent)
    return (np.abs(x) <= 400) & (np.abs(y) <= 400)

  def build_city(self, density, with_city=True):
    entities = world(flat(-1000, -1000, 1000, 1000))
    ground = Ground(entities)
    terrain = sceneryfu.TerrainMap(road_map(), ground.bounds, city=self.city_mask() if with_city else None)
    placed, counts = sceneryfu.build(entities, ground, terrain,
                                     sceneryfu.Buildings(self.manifest, farm_density=0.0, city_density=density, seed=3))
    return terrain, placed, counts

  def test_the_city_fills_its_blocks_with_houses_facing_the_nearest_road(self):
    terrain, placed, counts = self.build_city(0.3)
    self.assertGreater(counts["city"], 100)
    # a block's houses stand 40 or more units from the road, beyond the frontage the road's own houses line
    blocks = [(lot, b) for lot, b in lots(placed, self.manifest) if abs(lot.y) > 40 and abs(lot.x) > 120]
    self.assertGreater(len(blocks), 100)
    for lot, b in blocks:
      self.assertLessEqual(abs(lot.x), 400 + lot.hx + lot.hy)
      self.assertLessEqual(abs(lot.y), 400 + lot.hx + lot.hy)
      (ux, uy), _ = lot.axes()
      ahead = lot.y + uy * lot.hx
      behind = lot.y - uy * lot.hx
      # the front is the nearer to the road, which runs along y = 0
      self.assertLess(abs(ahead), abs(behind), (lot, b.name))

  def test_the_city_fill_keeps_off_the_roads_and_apart(self):
    terrain, placed, counts = self.build_city(0.4)
    found = lots(placed, self.manifest)
    for lot, _ in found:
      for x, y in lot.points():
        self.assertLessEqual(terrain.sample(x, y)[0], 0.35)
    # placed 2 apart as exactly as the building's angle allows, and then written to a tenth of a unit and of a degree
    for k, (a, _) in enumerate(found):
      for c, _ in found[k + 1:]:
        self.assertFalse(a.overlaps(c, 2.0 - 0.5), (a, c))

  def test_the_city_density_is_the_share_of_its_ground_built_on(self):
    sparse, dense = self.build_city(0.1)[2]["city"], self.build_city(0.4)[2]["city"]
    self.assertGreater(sparse, 0)
    self.assertGreater(dense, 2 * sparse)
    self.assertEqual(self.build_city(0.0)[2]["city"], 0)

  def test_with_no_city_nothing_fills_the_blocks(self):
    terrain, placed, counts = self.build_city(0.3, with_city=False)
    self.assertEqual(counts["city"], 0)
    self.assertFalse([lot for lot, _ in lots(placed, self.manifest) if abs(lot.y) > 40 and abs(lot.x) > 120])

  def test_one_landmark_stands_near_the_village_center(self):
    churches = [lot for lot, b in self.lots if b.category == "church"]
    self.assertEqual(len(churches), 1)
    self.assertLess(math.hypot(churches[0].x, churches[0].y), 110)

  def test_the_village_is_dense_and_the_countryside_thin(self):
    village = sum(1 for lot, _ in self.lots if math.hypot(lot.x, lot.y) <= 220)
    country = sum(1 for lot, _ in self.lots if math.hypot(lot.x, lot.y) > 260)
    road = 2 * (1000 - 50 - 260)  # units of road on either side of the village, on the map
    self.assertGreater(village / (2 * 2 * 220), 2 * country / (2 * road))
    self.assertLess(country, 4.0 * 2 * road / 1000 * 2)
    self.assertGreater(country, 0)

  def test_trees_where_buildings_stand_are_cleared_and_buildings_already_there_kept_clear_of(self):
    entities = world(flat(-1000, -1000, 1000, 1000))
    trees = [Entity({"classname": "misc_model", "model": "tree.obj", "origin": f"{x} {y} 0"})
             for x in range(-900, 901, 6) for y in (14, 18, -14, -18)]
    first, _ = sceneryfu.build(entities, self.ground, self.terrain, sceneryfu.Buildings(self.manifest, seed=4))
    entities += trees + first
    placed, counts = sceneryfu.build(entities, self.ground, self.terrain,
                                     sceneryfu.Buildings(self.manifest, village_density=1.0, seed=5))
    self.assertGreater(counts["cleared"], 0)
    standing = [e for e in entities if e.keys.get("model") == "tree.obj"]
    self.assertEqual(len(standing), len(trees) - counts["cleared"])
    new = [lot for lot, _ in lots(placed, self.manifest)]
    old = [lot for lot, _ in lots(first, self.manifest)]
    for lot in new:
      self.assertFalse(any(lot.overlaps(o, 2.0 - 1e-6) for o in old))
      for t in standing:
        x, y, _ = (float(v) for v in t.keys["origin"].split())
        self.assertFalse(lot.contains(x, y))

  def test_buildings_wider_than_the_search_cell_still_keep_apart_and_clear_their_corners(self):
    hall = sceneryfu.Building("hall", "models/hall.obj", "house", 200, 200, 20)
    entities = world(flat(-1000, -1000, 1000, 1000))
    options = dict(village_density=1.0, farm_density=4.0, seed=6)
    placed, _ = sceneryfu.build(entities, self.ground, self.terrain, sceneryfu.Buildings([hall], **options))
    halls = [lot for lot, _ in lots(placed, [hall])]
    self.assertGreater(len(halls), 2)
    for i, lot in enumerate(halls):
      for other in halls[i + 1:]:
        self.assertFalse(lot.overlaps(other, 2.0 - 1e-6))

    # the trees at the corners of the lots lie more than a cell from their centers
    corners = [(lot.x + a * 95 * lot.axes()[0][0] + b * 95 * lot.axes()[1][0],
                lot.y + a * 95 * lot.axes()[0][1] + b * 95 * lot.axes()[1][1])
               for lot in halls for a in (-1, 1) for b in (-1, 1)]
    trees = [Entity({"classname": "misc_model", "model": "tree.obj", "origin": f"{x} {y} 0"}) for x, y in corners]
    entities += trees
    sceneryfu.build(entities, self.ground, self.terrain, sceneryfu.Buildings([hall], **options))
    self.assertEqual([e for e in entities if e.keys.get("model") == "tree.obj"], [])

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_main_stands_buildings(self):
    import json
    with tempfile.TemporaryDirectory() as d:
      ground, out, manifest, terrain = (str(Path(d) / n) for n in ("g.map", "o.map", "b.json", "t.png"))
      mapfile.write_map(world(flat(-1000, -1000, 1000, 1000)), ground)
      Path(manifest).write_text(json.dumps(MANIFEST))
      Image.fromarray(np.round(road_map() * 255).astype(np.uint8), "RGB").save(terrain)
      args = ["-i", ground, "-o", out, "--buildings", manifest, "--terrain", terrain, "--setback", "6"]
      self.assertEqual(sceneryfu.main(args + ["--weight", "barn", "0", "0"]), 0)
      entities = mapfile.read_map(out)
      placed = [e for e in entities if e.classname == "misc_model"]
      self.assertGreater(len(placed), 20)
      hulls = [b for b in entities[0].brushes if {p.texture for p in brush_planes(b)} == {HULL}]
      self.assertLess(len(hulls), len(placed))
      self.assertEqual(sceneryfu.main(args + ["--weight", "barn", "0", "0", "--hull-span", "0"]), 0)
      entities = mapfile.read_map(out)
      hulls = [b for b in entities[0].brushes if {p.texture for p in brush_planes(b)} == {HULL}]
      self.assertEqual(len(hulls), len([e for e in entities if e.classname == "misc_model"]))
      self.assertNotIn("models/barn.obj", {e.keys["model"] for e in placed})
      with self.assertRaises(SystemExit):
        sceneryfu.parse_args(["--buildings", manifest])
      with self.assertRaises(SystemExit):
        sceneryfu.parse_args(["--setback", "4"])
      with self.assertRaises(SystemExit):
        sceneryfu.parse_args(["--buildings", manifest, "--terrain", terrain, "--scatter", "m.obj", "--count", "1"])


HANGAR = sceneryfu.Building("hangar", "models/hangar.obj", "aerodrome", 29.94, 22.71, 11.7, foundation=0.75)


def aerodrome(facing=0.0, x=0.0, y=0.0):
  """A level map with a field 737 by 369 whose eight spawn points, which target it, stand 40 from its back, 35
  apart, facing down it at `facing` degrees; the field is rotated about (x, y) with them."""
  c, s = math.cos(math.radians(facing)), math.sin(math.radians(facing))

  def at(u, v):
    return x + u * c - v * s, y + u * s + v * c

  corners = [at(u, v) for u, v in ((-368.7, -184.3), (368.7, -184.3), (368.7, 184.3), (-368.7, 184.3))]
  field = Entity({"classname": "func_aerodrome", "name": "Test", "targetname": "test"},
                 [mapfile.prism_brush(corners, 0, 30, "common/trigger", 1)])
  entities = world(flat(-2000, -2000, 2000, 2000))
  entities.append(field)
  for k in range(8):
    px, py = at(-328.7, (k - 3.5) * 35)
    entities.append(Entity({"classname": "info_aircraft_spawn", "target": "test", "origin": f"{px} {py} 10",
                            "angles": f"0 {facing} 0"}))
  return entities, at


class AerodromeTest(unittest.TestCase):
  def hangars(self, facing=0.0, **options):
    entities, at = aerodrome(facing, 100, -50)
    placed, reports = sceneryfu.aerodrome_hangars(entities, Ground(entities), [HANGAR],
                                                  sceneryfu.Aerodromes(**dict({"count": 4}, **options)))
    return entities, at, placed, reports, [lot for lot, _ in lots(placed, [HANGAR])]

  def test_a_team_field_is_a_field_too(self):
    for classname in ("func_aerodrome", "func_aerodrome_team1", "func_aerodrome_team2"):
      entities, at = aerodrome(0, 100, -50)
      for e in entities:
        if e.classname == "func_aerodrome":
          e.keys["classname"] = classname
      placed, reports = sceneryfu.aerodrome_hangars(entities, Ground(entities), [HANGAR],
                                                    sceneryfu.Aerodromes(count=4))
      self.assertEqual(len(placed), 4, classname)
      self.assertEqual(reports[0]["name"], "Test")

  def test_an_aerodrome_aloft_has_no_buildings_and_its_spawn_points_are_its_own(self):
    entities, at = aerodrome(0, 100, -50)
    corners = [at(u, v) for u, v in ((-90, -90), (90, -90), (90, 90), (-90, 90))]
    entities.append(Entity({"classname": "func_aerodrome_team1", "name": "Aloft", "targetname": "aloft"},
                           [mapfile.prism_brush(corners, 1380, 1450, "common/trigger", 1)]))
    entities.append(Entity({"classname": "info_aircraft_spawn", "target": "aloft", "origin": "100 -50 1400",
                            "angles": "0 90 0"}))
    ground = Ground(entities)
    aloft = [e for e in entities if e.keys.get("name") == "Aloft"][0]
    field = [e for e in entities if e.keys.get("name") == "Test"][0]
    self.assertTrue(sceneryfu.aerodrome_aloft(aloft, ground))
    self.assertFalse(sceneryfu.aerodrome_aloft(field, ground))
    self.assertEqual(sceneryfu.aerodrome_fields(entities, ground), [field])
    self.assertEqual(len(sceneryfu.aerodrome_spawns(field, entities)), 8)
    self.assertEqual(len(sceneryfu.aerodrome_spawns(aloft, entities)), 1)
    placed, reports = sceneryfu.aerodrome_hangars(entities, ground, [HANGAR], sceneryfu.Aerodromes(count=4))
    self.assertEqual([r["name"] for r in reports], ["Test"])
    self.assertEqual(len(placed), 4)

  def test_the_arc_stands_behind_the_spawn_points_clear_of_each_other_and_of_the_strip(self):
    for facing in (0, 90, 215):
      entities, at, placed, reports, found = self.hangars(facing)
      self.assertEqual(len(placed), 4)
      self.assertEqual(reports[0]["name"], "Test")
      for k, a in enumerate(found):
        for b in found[k + 1:]:
          self.assertFalse(a.overlaps(b, 8.0 - 1e-6))
        for e in entities:
          if e.classname == "info_aircraft_spawn":
            x, y, _ = (float(v) for v in e.keys["origin"].split())
            self.assertFalse(sceneryfu.Lot(x, y, 0, 0, 0).overlaps(a, 15.0 - 1e-6))
      # in the field's frame, none stands on the strip from the spawn points down the field
      c, s = math.cos(math.radians(facing)), math.sin(math.radians(facing))
      for lot in found:
        for px, py in lot.points():
          dx, dy = px - 100, py + 50
          u, v = dx * c + dy * s, -dx * s + dy * c
          self.assertFalse(u > -328.7 - 15 + 1e-6 and abs(v) < 122.5 + 15 - 1e-6, (facing, u, v))

  def test_the_doors_face_the_center_of_the_arc_which_opens_toward_the_field(self):
    _, at, _, _, found = self.hangars(0.0, radius=150.0, span=120.0)
    # every door points at one point, a radius off along it
    centers = [(lot.x + math.cos(lot.yaw) * 150, lot.y + math.sin(lot.yaw) * 150) for lot in found]
    for cx, cy in centers:
      self.assertAlmostEqual(cx, centers[0][0], delta=0.5)
      self.assertAlmostEqual(cy, centers[0][1], delta=0.5)
    # the center is on the field's middle line, in front of every hangar, which the arc is behind
    self.assertAlmostEqual(centers[0][1], -50, delta=0.5)
    self.assertTrue(all(lot.x < centers[0][0] for lot in found))
    self.assertAlmostEqual(math.cos(found[0].yaw - found[-1].yaw), math.cos(math.radians(120)), delta=0.01)

  def test_the_arc_sits_as_far_forward_as_the_spawn_points_allow(self):
    _, _, _, _, found = self.hangars(0.0)
    _, _, _, _, tighter = self.hangars(0.0, clearance=30.0)
    self.assertGreater(min(lot.x for lot in found), min(lot.x for lot in tighter))

  def test_each_stands_on_the_ground_in_a_hull_like_the_other_buildings(self):
    entities, _, placed, _, _ = self.hangars(0.0)
    for e in placed:
      self.assertEqual(e.keys["model"], HANGAR.model)
      self.assertEqual(float(e.keys["origin"].split()[2]), 0.0)
      self.assertEqual({p.texture for p in brush_planes(sceneryfu.hull(e, HANGAR, Ground(entities)))}, {HULL})

  def test_a_field_with_no_room_or_spawn_points_is_an_error(self):
    entities, _ = aerodrome()
    with self.assertRaises(SceneryError):
      sceneryfu.aerodrome_hangars(entities, Ground(entities), [HANGAR], sceneryfu.Aerodromes(40, radius=20.0))
    with self.assertRaises(SceneryError):
      sceneryfu.aerodrome_hangars(entities, Ground(entities), [sceneryfu.Building("a", "a.obj", "house", 5, 5, 5)],
                                  sceneryfu.Aerodromes(4))
    bare = [e for e in entities if e.classname != "info_aircraft_spawn"]
    with self.assertRaises(SceneryError):
      sceneryfu.aerodrome_hangars(bare, Ground(bare), [HANGAR], sceneryfu.Aerodromes(4))

  def test_the_options_need_the_count_and_the_buildings(self):
    args = sceneryfu.parse_args(["--buildings", "b.json", "--terrain", "t.png", "--aerodrome-buildings", "5",
                                 "--aerodrome-radius", "200"])
    self.assertEqual((args.aerodrome_buildings, args.aerodrome_radius, args.aerodrome_span), (5, 200.0, None))
    with self.assertRaises(SystemExit):
      sceneryfu.parse_args(["--buildings", "b.json", "--terrain", "t.png", "--aerodrome-radius", "200"])
    with self.assertRaises(SystemExit):
      sceneryfu.parse_args(["--aerodrome-buildings", "4"])


class WindsockTest(unittest.TestCase):
  def windsocks(self, facing=0.0, entities=None, **options):
    if entities is None:
      entities, _ = aerodrome(facing, 100, -50)
    placed, reports = sceneryfu.aerodrome_windsocks(entities, Ground(entities), [HANGAR],
                                                    sceneryfu.Windsocks(**options))
    return entities, placed, reports

  def field_frame(self, facing, x, y):
    """(u, v) of a point in the test field's frame, about its middle at (100, -50)."""
    c, s = math.cos(math.radians(facing)), math.sin(math.radians(facing))
    dx, dy = x - 100, y + 50
    return dx * c + dy * s, -dx * s + dy * c

  def test_it_stands_at_the_left_edge_down_the_field_on_the_ground(self):
    for facing in (0, 90, 215):
      _, placed, reports = self.windsocks(facing)
      self.assertEqual(len(placed), 1)
      e = placed[0]
      self.assertEqual(e.classname, "misc_windsock")
      x, y, z = (float(v) for v in e.keys["origin"].split())
      self.assertEqual(z, 0.0)
      u, v = self.field_frame(facing, x, y)
      self.assertAlmostEqual(u, -328.7 + 200, delta=0.2)
      self.assertAlmostEqual(v, 184.3 + 12, delta=0.2)
      self.assertAlmostEqual(float(e.keys["angle"]), facing % 360, delta=0.1)
      self.assertEqual(reports[0]["name"], "Test")

  def test_it_keeps_clear_of_the_hangars_and_moves_on_down_the_field(self):
    entities, _ = aerodrome(0.0, 100, -50)
    hangars, _ = sceneryfu.aerodrome_hangars(entities, Ground(entities), [HANGAR], sceneryfu.Aerodromes(4))
    entities += hangars
    # a hangar where the windsock would stand
    entities.append(Entity({"classname": "misc_model", "model": HANGAR.model, "origin": "-28.7 146.3 0",
                            "angles": "0 0 0"}))
    _, placed, reports = self.windsocks(entities=entities)
    x, y, _ = (float(v) for v in placed[0].keys["origin"].split())
    u, v = self.field_frame(0.0, x, y)
    self.assertGreater(u, -328.7 + 200 + 30)
    sock = sceneryfu.Lot(x, y, 0, sceneryfu.WINDSOCK_REACH, sceneryfu.WINDSOCK_REACH)
    for lot, _ in lots(entities[-5:], [HANGAR]):
      self.assertFalse(sock.overlaps(lot, 25.0 - 1e-6))
    self.assertGreaterEqual(reports[0]["nearest"], 25.0)

  def test_it_keeps_off_the_strip_and_tries_the_right(self):
    # so far beyond the field that its left is off the ground, which its right, nearer the ground's middle, is not
    _, placed, _ = self.windsocks(180.0, out=1800.0)
    x, y, _ = (float(v) for v in placed[0].keys["origin"].split())
    self.assertLess(self.field_frame(180.0, x, y)[1], -184.3 - 1700)
    # never on the strip from the spawn points down the field, nor within its clearance of it
    with self.assertRaises(SceneryError):
      self.windsocks(0.0, out=-150.0)
    with self.assertRaises(SceneryError):
      self.windsocks(0.0, out=-40.0)
    _, placed, _ = self.windsocks(0.0, out=-30.0)
    x, y, _ = (float(v) for v in placed[0].keys["origin"].split())
    self.assertGreater(abs(self.field_frame(0.0, x, y)[1]), 122.5 + 25 + sceneryfu.WINDSOCK_REACH - 1e-6)

  def test_any_aerodrome_has_one_and_a_field_without_spawn_points_runs_along_its_length(self):
    entities, _ = aerodrome(90.0, 100, -50)
    for e in entities:
      if e.classname == "func_aerodrome":
        e.keys["classname"] = "func_aerodrome_team2"
    bare = [e for e in entities if e.classname != "info_aircraft_spawn"]
    _, placed, _ = self.windsocks(entities=bare)
    x, y, _ = (float(v) for v in placed[0].keys["origin"].split())
    # the field is 737 along y: the windsock stands beside it, 12 beyond its long side
    self.assertAlmostEqual(abs(x - 100), 184.3 + 12, delta=0.5)
    with self.assertRaises(SceneryError):
      self.windsocks(entities=world(flat(-2000, -2000, 2000, 2000)))

  def test_main_stands_them_and_the_options_need_the_flag(self):
    args = sceneryfu.parse_args(["--aerodrome-windsocks", "--windsock-down", "150"])
    self.assertEqual((args.aerodrome_windsocks, args.windsock_down, args.windsock_out), (True, 150.0, None))
    with self.assertRaises(SystemExit):
      sceneryfu.parse_args(["--windsock-out", "20"])
    entities, _ = aerodrome(0.0)
    with tempfile.TemporaryDirectory() as tmp:
      src, out = Path(tmp) / "in.map", Path(tmp) / "out.map"
      mapfile.write_map(entities, str(src))
      self.assertEqual(sceneryfu.main(["-i", str(src), "-o", str(out), "--aerodrome-windsocks"]), 0)
      socks = [e for e in mapfile.read_map(str(out)) if e.classname == "misc_windsock"]
      self.assertEqual(len(socks), 1)


if __name__ == "__main__":
  unittest.main()
