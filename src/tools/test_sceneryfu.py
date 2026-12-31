import contextlib
import io
import math
import tempfile
import unittest
from pathlib import Path

import mapfile
import sceneryfu
from terrainfu import brushes as terrain_brushes
from mapfile import CAULK, HULL, SKY, Entity, box_brush, brush_planes, brush_vertices
from sceneryfu import Ground, SceneryError

try:
  from PIL import Image
except ImportError:
  Image = None

try:
  import numpy as np
  import scipy  # noqa: F401
  import skimage  # noqa: F401
  from terrainfu.roadmap import RoadMap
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
    terrain = RoadMap(road, self.ground.bounds)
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
    cls.terrain = RoadMap(road_map(), cls.ground.bounds)
    cls.placed, cls.counts = sceneryfu.build(cls.entities, cls.ground, cls.terrain,
                                             sceneryfu.Buildings(cls.manifest, farm_density=4.0, seed=3))
    cls.lots = lots(cls.placed, cls.manifest)

  def test_on_a_slope_buildings_neither_sink_nor_float(self):
    # a hillside rising 30 in 100 to the east, across the road
    entities = world(ramp(-1000, 1000, -1000, 1000, 0, 600))
    ground = Ground(entities)
    manifest = [sceneryfu.Building(b.name, b.model, b.category, b.depth, b.width, b.height, foundation=0.75)
                for b in self.manifest]
    placed, _ = sceneryfu.build(entities, ground, RoadMap(road_map(), ground.bounds),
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

  def test_buildings_stay_put_when_a_pond_is_dug_in_one_village(self):
    # two villages, a square each at x -600 and 600, their centers given, as a pond's bite of the square would move a center that is found; a pond dug in the west one's frontage leaves every building beyond its reach where it was, to the bit
    rgb = road_map()
    half, pixels = 1000, rgb.shape[0]
    ys = half - np.arange(pixels) / (pixels - 1) * 2 * half
    xs = -half + np.arange(pixels) / (pixels - 1) * 2 * half
    x, y = np.meshgrid(xs, ys)
    rgb[..., 0] = ((np.abs(y) <= 6) | (np.hypot(x + 600, y) <= 50) | (np.hypot(x - 600, y) <= 50)).astype(float)
    pond = rgb.copy()
    pond[..., 2] = (np.hypot(x + 640, y - 40) <= 18).astype(float)
    pond[..., 0] = pond[..., 0] * (1 - pond[..., 2])

    def stand(image):
      entities = world(flat(-1000, -1000, 1000, 1000))
      ground = Ground(entities)
      placed, counts = sceneryfu.build(entities, ground, RoadMap(image, ground.bounds),
                                       sceneryfu.Buildings(self.manifest, farm_density=4.0, seed=3, village_radius=220.0,
                                                              villages=[(-600.0, 0.0), (600.0, 0.0)]))
      return {(e.keys["origin"], e.keys["angles"], e.keys["model"]) for e in placed}

    before, after = stand(rgb), stand(pond)
    self.assertGreater(len(before), 40)
    self.assertNotEqual(before, after)
    reach = 150

    def far(entries):
      return {e for e in entries if math.hypot(float(e[0].split()[0]) + 640, float(e[0].split()[1]) - 40) > reach}

    self.assertEqual(far(before), far(after))

  YARD_MANIFEST = MANIFEST + [
    {"name": "farmhouse", "model": "models/farm.obj", "category": "farm", "footprint": [14, 10], "height": 8},
    {"name": "farmshed", "model": "models/shed.obj", "category": "shed", "footprint": [10, 6], "height": 5},
  ]

  def yard_world(self, water=False):
    """The road, a lane north from it at x 600, and at the lane's end, 150 up, a round yard 15 units in radius, with the village at the origin given."""
    rgb = road_map()
    half, pixels = 1000, rgb.shape[0]
    ys = half - np.arange(pixels) / (pixels - 1) * 2 * half
    xs = -half + np.arange(pixels) / (pixels - 1) * 2 * half
    x, y = np.meshgrid(xs, ys)
    rgb[..., 0] = np.maximum(rgb[..., 0], ((np.abs(x - 600) <= 3) & (y >= 0) & (y <= 150)) | (np.hypot(x - 600, y - 150) <= 15))
    if water:
      rgb[..., 2] = ((np.hypot(x - 600, y - 150) <= 90) & (rgb[..., 0] == 0)).astype(float)
    manifest = [sceneryfu.Building(e["name"], e["model"], e["category"], *(e["footprint"] if isinstance(e["footprint"], list)
                                   else (e["footprint"]["x"], e["footprint"]["y"])), e["height"]) for e in self.YARD_MANIFEST]
    entities = world(flat(-1000, -1000, 1000, 1000))
    ground = Ground(entities)
    terrain = RoadMap(rgb, ground.bounds)
    b = sceneryfu.Buildings(manifest, villages=[(0.0, 0.0)], farm_density=0.0, seed=3)
    placed, counts = sceneryfu.build(entities, ground, terrain, b)
    return placed, counts, manifest

  def test_a_yard_at_a_lanes_end_gets_a_farmhouse_and_two_to_four_outbuildings_facing_it(self):
    placed, counts, manifest = self.yard_world()
    self.assertEqual((counts["yards"], counts["steads"], counts["bare"]), (1, 1, 0))
    near = [(lot, b) for lot, b in lots(placed, manifest) if math.hypot(lot.x - 600, lot.y - 150) < 60]
    self.assertEqual([b.name for _, b in near].count("farmhouse"), 1)
    self.assertTrue(3 <= len(near) <= 5, len(near))
    for lot, _ in near:
      toward = (600 - lot.x, 150 - lot.y)
      d = math.hypot(*toward)
      self.assertGreater((math.cos(lot.yaw) * toward[0] + math.sin(lot.yaw) * toward[1]) / d, 0.5, "it faces the yard")

  def test_a_yard_with_no_room_is_bare_and_named(self):
    placed, counts, manifest = self.yard_world(water=True)
    self.assertEqual((counts["yards"], counts["steads"], counts["bare"]), (1, 0, 1))
    self.assertEqual(counts["bare_yards"], [(600, 150)])
    self.assertEqual([lot for lot, _ in lots(placed, manifest) if math.hypot(lot.x - 600, lot.y - 150) < 60], [])

  def test_a_short_dead_end_makes_no_village_with_a_spur_given(self):
    # a lane 150 long north from the road at x 600, widening at its end as a gun's position does, and a road on
    # through from it at x -600, both 6 wide
    rgb = road_map()
    half, pixels = 1000, rgb.shape[0]
    ys = half - np.arange(pixels) / (pixels - 1) * 2 * half
    xs = -half + np.arange(pixels) / (pixels - 1) * 2 * half
    x, y = np.meshgrid(xs, ys)
    rgb[..., 0] = np.maximum(rgb[..., 0], ((np.abs(x - 600) <= 3) & (y >= 0) & (y <= 150)) |
                             (np.hypot(x - 600, y - 170) <= 30) | ((np.abs(x + 600) <= 3) & (y >= 0)))
    bounds = (-half, -half, half, half)

    def near(villages, px):
      return [v for v in villages if math.hypot(v[0] - px, v[1]) < 30]

    every = RoadMap(rgb, bounds)
    self.assertTrue([q for q in every.squares if math.hypot(q[0] - 600, q[1] - 170) < 10])
    every = every.villages(220)
    self.assertTrue([v for v in every if math.hypot(v[0] - 600, v[1] - 170) < 10])
    self.assertTrue(near(every, -600))
    pruned = RoadMap(rgb, bounds, spur=200.0).villages(220)
    self.assertFalse(near(pruned, 600))
    self.assertFalse([v for v in pruned if math.hypot(v[0] - 600, v[1] - 170) < 60])
    self.assertTrue(near(pruned, -600))
    self.assertTrue(near(pruned, 0))

  def test_villages_given_are_the_villages_alone(self):
    # a real map knows its villages: one given at x 600, along the road, and the square in the middle is none
    placed, counts = sceneryfu.build(self.entities, self.ground, self.terrain,
                                     sceneryfu.Buildings(self.manifest, farm_density=0.0, villages=[(600.0, 0.0)], seed=3))
    self.assertEqual(counts["villages"], 1)
    found = lots(placed, self.manifest)
    churches = [lot for lot, b in found if b.category == "church"]
    self.assertEqual(len(churches), 1)
    self.assertLess(math.hypot(churches[0].x - 600, churches[0].y), 110)
    self.assertGreater(sum(1 for lot, _ in found if math.hypot(lot.x - 600, lot.y) <= 220), 10)
    self.assertFalse([lot for lot, _ in found if math.hypot(lot.x, lot.y) <= 220])

  def test_a_village_needs_buildings(self):
    with self.assertRaises(SystemExit), contextlib.redirect_stderr(io.StringIO()):
      sceneryfu.parse_args(["--village", "600", "0"])
    args = sceneryfu.parse_args(["--buildings", "b.json", "--terrain", "t.png", "--village", "600", "0", "--village", "-5", "7"])
    self.assertEqual(args.village, [[600.0, 0.0], [-5.0, 7.0]])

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
    terrain = RoadMap(road_map(), ground.bounds, city=self.city_mask() if with_city else None)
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
  def test_nothing_stands_on_a_field_or_close_about_it_and_all_else_stays_where_it_was(self):
    field, margin = (200.0, -150.0, 700.0, 150.0), 20.0  # across the road, east of the village
    placed, counts = sceneryfu.build(self.entities, self.ground, self.terrain,
                                     sceneryfu.Buildings(self.manifest, farm_density=4.0, seed=3, fields=[field], field_margin=margin))

    def clear(lot):
      corners = [(lot.x + a * lot.hx * math.cos(lot.yaw) - c * lot.hy * math.sin(lot.yaw),
                  lot.y + a * lot.hx * math.sin(lot.yaw) + c * lot.hy * math.cos(lot.yaw)) for a in (-1, 1) for c in (-1, 1)]
      xs, ys = zip(*corners)
      return min(xs) >= field[2] + margin or max(xs) <= field[0] - margin or \
        min(ys) >= field[3] + margin or max(ys) <= field[1] - margin

    kept = [e.keys for e, (lot, _) in zip(self.placed, self.lots) if clear(lot)]
    self.assertGreater(len(self.placed) - len(kept), 0, "some stood there")
    self.assertGreater(len(kept), 20, "and most did not")
    self.assertEqual([e.keys for e in placed], kept)
    self.assertEqual(counts["fields"], len(self.placed) - len(kept))

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_nothing_stands_on_a_railway_or_beside_its_bed_and_all_else_stays_where_it_was(self):
    # a line across the road, east of the village's middle: its corners as `_rails.ent` gives them
    line = [(100.0, -300.0), (110.0, 0.0), (140.0, 300.0)]
    placed, counts = sceneryfu.build(self.entities, self.ground, self.terrain,
                                     sceneryfu.Buildings(self.manifest, farm_density=4.0, seed=3, rails=[line]))
    by_model = {b.model: b for b in self.manifest}
    reach = sceneryfu.RAIL_MARGIN + 2.5

    def clear(entity):
      outline, _ = sceneryfu.footprint(entity, by_model[entity.keys["model"]])
      # measured by sampling the line every unit, which is finer than the margin
      for a, b in zip(line, line[1:]):
        n = int(math.hypot(b[0] - a[0], b[1] - a[1]))
        for i in range(n + 1):
          x, y = a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n
          if all((q[0] - p[0]) * (y - p[1]) - (q[1] - p[1]) * (x - p[0]) >= -reach * math.hypot(q[0] - p[0], q[1] - p[1])
                 for p, q in zip(outline, outline[1:] + outline[:1])):
            return False
      return True

    kept = [e.keys for e in self.placed if clear(e)]
    self.assertGreater(len(self.placed) - len(kept), 0, "some stood there")
    self.assertGreater(len(kept), 20, "and most did not")
    self.assertEqual([e.keys for e in placed], kept)
    self.assertEqual(counts["rails"], len(self.placed) - len(kept))

  def test_nothing_stands_where_a_graded_railways_earthworks_are_nor_beside_them_and_all_else_stays_where_it_was(self):
    import numpy as np
    bx0, _, bx1, _ = self.ground.bounds
    cols = 65  # a heightmap's pixels, the corner pixels' centres on the bounds' corners
    mask = np.zeros((cols, cols), dtype=bool)
    mask[:, 40:43] = True  # a strip running north and south, a little east of the middle
    margin = 3.0
    placed, counts = sceneryfu.build(self.entities, self.ground, self.terrain,
                                     sceneryfu.Buildings(self.manifest, farm_density=4.0, seed=3, graded=mask, rail_margin=margin))
    by_model = {b.model: b for b in self.manifest}

    def over(entity):
      # a building's box and the margin, in pixels across: it takes in the strip's pixels, 40 to 42, if it comes within a pixel of their centres
      outline, _ = sceneryfu.footprint(entity, by_model[entity.keys["model"]])
      xs = [(p[0] - bx0) / (bx1 - bx0) * (cols - 1) for p in outline]
      scale = (cols - 1) / (bx1 - bx0)
      return max(xs) + margin * scale > 39 and min(xs) - margin * scale < 43

    kept = [e.keys for e in self.placed if not over(e)]
    self.assertGreater(len(self.placed) - len(kept), 0, "some stood there")
    self.assertGreater(len(kept), 20, "and most did not")
    self.assertEqual([e.keys for e in placed], kept)
    self.assertEqual(counts["rails"], len(self.placed) - len(kept))

  def test_a_footprint_mask_is_read_from_a_png_and_a_box_touches_it_by_the_pixels_that_it_covers(self):
    import numpy as np
    mask = np.zeros((11, 11), dtype=bool)
    mask[5, 5] = True  # the middle pixel, at the bounds' middle
    bounds = (-100.0, -100.0, 100.0, 100.0)  # 20 units a pixel
    self.assertTrue(sceneryfu.mask_touches(mask, bounds, -1.0, -1.0, 1.0, 1.0))
    self.assertTrue(sceneryfu.mask_touches(mask, bounds, 15.0, -5.0, 30.0, 5.0), "within a pixel of its centre")
    self.assertFalse(sceneryfu.mask_touches(mask, bounds, 30.0, -5.0, 60.0, 5.0))
    self.assertFalse(sceneryfu.mask_touches(mask, bounds, -500.0, -500.0, -300.0, -300.0), "wholly off the ground")
    with tempfile.TemporaryDirectory() as folder:
      Image.fromarray(np.where(mask, 255, 0).astype(np.uint8), "L").save(Path(folder) / "g.png")
      self.assertEqual(sceneryfu.graded_footprint(str(Path(folder) / "g.png")).tolist(), mask.tolist())
      with self.assertRaisesRegex(SceneryError, "missing.png"):
        sceneryfu.graded_footprint(str(Path(folder) / "missing.png"))

  def test_a_railway_is_read_from_the_corners_of_an_ent_and_from_nothing_else(self):
    with tempfile.TemporaryDirectory() as folder:
      ent = Path(folder) / "_rails.ent"
      ent.write_text("".join(
        f'{{\n"classname" "path_corner"\n"targetname" "r{i}"\n"target" "r{i + 1}"\n"origin" "{x} {y} 0"\n"net" "rail"\n}}\n'
        for i, (x, y) in enumerate(((0, 0), (100, 0), (200, 50)))))
      self.assertEqual(sceneryfu.railway_lines([str(ent)]), [[(0.0, 0.0), (100.0, 0.0), (200.0, 50.0)]])
      # a mask is read over an extent, which is not told here: not read as lines of no extent
      with self.assertRaisesRegex(SceneryError, "takes a map's `_rails.ent`"):
        sceneryfu.railway_lines([str(Path(folder) / "cappy-rails.png")])
      with self.assertRaisesRegex(SceneryError, "missing.ent"):
        sceneryfu.railway_lines([str(Path(folder) / "missing.ent")])

  def test_a_footprint_is_near_a_line_that_crosses_it_or_passes_within_reach(self):
    outline = [(0.0, 0.0), (10.0, 0.0), (10.0, 6.0), (0.0, 6.0)]
    self.assertTrue(sceneryfu.near_line(outline, [(-5.0, 3.0), (15.0, 3.0)], 0.0), "through it")
    self.assertTrue(sceneryfu.near_line(outline, [(4.0, 2.0), (6.0, 4.0)], 0.0), "wholly inside it")
    self.assertTrue(sceneryfu.near_line(outline, [(-5.0, 8.0), (15.0, 8.0)], 2.5), "beside its side, in reach")
    self.assertFalse(sceneryfu.near_line(outline, [(-5.0, 8.0), (15.0, 8.0)], 1.5), "beside it, out of reach")
    self.assertTrue(sceneryfu.near_line(outline, [(12.0, 8.0), (20.0, 20.0)], 3.0), "past a corner, in reach")
    self.assertFalse(sceneryfu.near_line(outline, [(40.0, 40.0), (50.0, 50.0)], 3.0), "far away")

  def test_a_scenario_gives_its_fields_and_not_its_air_starts(self):
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "sortie-template.ent"
      path.write_text('// a scenario\n\n{\n\t"classname" "worldspawn"\n}\n\n'
                      '{\n\t"classname" "func_aerodrome_team1"\n\t"origin" "100 -200 30"\n\t"mins" "-50 -90 -5"\n\t"maxs" "50 90 25"\n}\n\n'
                      '{\n\t"classname" "func_aerodrome_team2"\n\t"origin" "0 0 1400"\n}\n')
      self.assertEqual(sceneryfu.aerodrome_fields([str(path)]), [(50.0, -290.0, 150.0, -110.0)])
      path.write_text('{\n\t"classname" "worldspawn"\n}\n')
      with self.assertRaisesRegex(sceneryfu.SceneryError, "no aerodrome's field"):
        sceneryfu.aerodrome_fields([str(path)])
    self.assertEqual(sceneryfu.aerodrome_fields([]), [])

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


if __name__ == "__main__":
  unittest.main()
