"""Tests for terracefu: terraces down a painted city's streets."""

import math
import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  from PIL import Image
  import skimage  # noqa: F401
  import terracefu
except ImportError:
  terracefu = None

import mapfile
import sceneryfu
import toolcommon


def ground_map():
  """A flat ground 400 across, its top at 10, under a worldspawn."""
  world = mapfile.Entity({"classname": "worldspawn"})
  world.brushes = [mapfile.box_brush((-200, -200, 0), (200, 200, 10), ["test/ground"] * 6, 1.0)]
  return [world]


def town():
  """A city 300 across, and two streets 12 wide that cross in its middle, painted at 2 units a pixel."""
  terrain = np.zeros((200, 200, 3), np.uint8)
  terrain[97:103, 20:180, 0] = 255
  terrain[20:180, 97:103, 0] = 255
  city = np.zeros((200, 200), bool)
  city[25:175, 25:175] = True
  return terrain, city


HOUSE = sceneryfu.Building("house", "models/test/house.obj", "house", 6, 4, 5)
CHURCH = sceneryfu.Building("church", "models/test/church.obj", "church", 20, 12, 15)


def model(building, x, y):
  return mapfile.Entity({"classname": "misc_model", "model": building.model, "origin": f"{x} {y} 10", "angles": "0 0 0"})


def footprint(lines):
  corners = mapfile.brush_vertices(mapfile.brush_planes(lines))
  xs, ys, zs = ([c[k] for c in corners] for k in range(3))
  return min(xs), min(ys), max(xs), max(ys), min(zs), max(zs), len(corners)


@unittest.skipUnless(terracefu, "terracefu needs numpy, Pillow and scikit-image")
class TerraceTest(unittest.TestCase):

  def stand(self, *models, models_dir=None, **kw):
    entities = ground_map() + list(models)
    terrain, city = town()
    result = terracefu.build(entities, terrain, city, [HOUSE, CHURCH], models=models_dir, **kw)
    return entities, result

  def terraces(self, entities):
    return [footprint(b) for e in entities if e.classname == "func_wall" for b in e.brushes]

  def test_the_streets_are_the_middles_of_the_painted_roads(self):
    terrain, city = town()
    segments = terracefu.streets((terrain[..., 0] > 127) & city, (-200, -200, 200, 200))
    self.assertAlmostEqual(sum(math.dist(*s) for s in segments), 600, delta=40)
    for p, q in segments:
      self.assertTrue(min(abs(p[0]), abs(p[1])) < 8 and min(abs(q[0]), abs(q[1])) < 8, (p, q))

  def test_a_painted_road_lies_where_the_ground_and_the_roads_tools_have_it(self):
    # the corner pixels' centres on the bounds, as the ground is painted: column 30 of 101 is 30 hundredths of the way
    roads = np.zeros((101, 101), bool)
    roads[10:91, 30] = True
    for (x0, y0), (x1, y1) in terracefu.streets(roads, (-200, -200, 200, 200)):
      self.assertAlmostEqual(x0, -80, places=6)
      self.assertAlmostEqual(x1, -80, places=6)
    extent = toolcommon.Extent((-200, -200, 200, 200), roads.shape)
    self.assertEqual(extent.world(0, 0), (-200, 200))
    self.assertEqual(extent.world(100, 100), (200, -200))
    self.assertEqual(extent.pixel(-80, 160), (30, 10))
    self.assertEqual(extent.nearest(-81.9, 160), (10, 30))
    self.assertIsNone(extent.nearest(203, 0))

  def test_a_mask_of_the_terrains_size_is_taken_pixel_for_pixel(self):
    mask = np.zeros((8, 8), np.float32)
    mask[3, 4] = 1
    self.assertTrue(np.array_equal(toolcommon.at_pixels(mask, (8, 8, 3)), mask))
    ramp = np.tile(np.linspace(0, 1, 5, dtype=np.float32), (5, 1))
    self.assertTrue(np.allclose(toolcommon.at_pixels(ramp, (9, 9))[0], np.linspace(0, 1, 9), atol=1e-6))

  def test_terraces_line_the_streets_inside_the_city_and_none_stands_on_them(self):
    entities, (removed, stood, length) = self.stand()
    found = self.terraces(entities)
    self.assertEqual(len(found), stood)
    self.assertGreater(stood, 20)
    for x0, y0, x1, y1, low, top, corners in found:
      self.assertEqual(corners, 10, "a gabled prism")
      self.assertTrue(-151 <= x0 and x1 <= 151 and -151 <= y0 and y1 <= 151, "in the city")
      self.assertFalse(x0 < -6 and x1 > 6 and y0 < 6 and y1 > -6 and min(y1 - y0, x1 - x0) > 12)
      self.assertFalse(y0 < 5 and y1 > -5, "off the street that runs east")
      self.assertFalse(x0 < 5 and x1 > -5, "off the street that runs north")
      self.assertLessEqual(low, 9)
      self.assertGreater(top, 10 + 6.2)
    for i, a in enumerate(found):
      for b in found[i + 1:]:
        across = min(a[2], b[2]) - max(a[0], b[0])
        along = min(a[3], b[3]) - max(a[1], b[1])
        self.assertFalse(across > 1.5 and along > 1.5, (a, b))

  def test_the_citys_houses_go_and_its_churches_and_the_houses_outside_stay(self):
    entities, (removed, stood, length) = self.stand(model(HOUSE, 30, 30), model(CHURCH, -40, 40), model(HOUSE, 180, 180))
    self.assertEqual(removed, 1)
    self.assertEqual([e.keys["origin"] for e in entities if e.classname == "misc_model"], ["-40 40 10", "180 180 10"])
    for x0, y0, x1, y1, *_ in self.terraces(entities):
      self.assertFalse(x0 < -34 and x1 > -46 and y0 < 46 and y1 > 34, "off the church")

  def test_a_landmark_is_stood_where_it_is_asked_for(self):
    entities, _ = self.stand(model(HOUSE, 42, 41), landmarks=[("church", "40", "40", "90")])
    models = [e for e in entities if e.classname == "misc_model"]
    self.assertEqual([(e.keys["model"], e.keys["origin"], e.keys["angles"]) for e in models],
                     [(CHURCH.model, "40 40 10", "0 90 0")])
    for x0, y0, x1, y1, *_ in self.terraces(entities):
      self.assertFalse(x0 < 46 and x1 > 34 and y0 < 46 and y1 > 34, "off the landmark")
    with self.assertRaises(terracefu.TerraceError):
      self.stand(landmarks=[("palace", "0", "0", "0")])

  def test_no_terrace_stands_on_or_about_a_field(self):
    entities, _ = self.stand(fields=[(40, -10, 300, 10)], margin=20)
    for x0, y0, x1, y1, *_ in self.terraces(entities):
      self.assertFalse(x1 > 21 and y0 < 29 and y1 > -29, (x0, y0, x1, y1))

  def test_no_terrace_stands_within_reach_of_a_keep_out(self):
    entities, _ = self.stand(keep_out=[(60, 0, 25)])
    stood = self.terraces(entities)
    self.assertTrue(stood)
    for x0, y0, x1, y1, *_ in stood:
      self.assertFalse(x0 < 84 and x1 > 36 and y0 < 24 and y1 > -24, (x0, y0, x1, y1))

  def test_the_chart_reads_each_terrace_as_a_building(self):
    from terrainfu.chart import terrace_building
    brush = terracefu.terrace((10, 20), (0.6, 0.8), (0.8, -0.6), 30, 9, 2, 12, ("front2", "rear", "tile", 2), 0)
    name, x, y, z, yaw, (length, depth) = terrace_building(brush)
    self.assertEqual(name, "terrace")
    self.assertAlmostEqual(x, 10 + 0.6 * 15, places=2)
    self.assertAlmostEqual(y, 20 + 0.8 * 15, places=2)
    self.assertAlmostEqual(z, 2, places=2)
    self.assertAlmostEqual(length, 30, places=2)
    self.assertAlmostEqual(depth, 9, places=2)
    self.assertAlmostEqual(math.tan(math.radians(yaw)), 0.8 / 0.6, places=3)

  def test_the_grass_keeps_out_of_a_city(self):
    from terrainfu.mask import mask
    with tempfile.TemporaryDirectory() as directory:
      terrain, city = town()
      Image.fromarray(terrain).save(Path(directory) / "terrain.png")
      Image.fromarray((city * 255).astype(np.uint8)).save(Path(directory) / "city.png")
      without = mask(str(Path(directory) / "terrain.png"), str(Path(directory) / "a.png"), 1)
      kept = mask(str(Path(directory) / "terrain.png"), str(Path(directory) / "b.png"), 1, city_path=str(Path(directory) / "city.png"))
    self.assertEqual(without[50, 50], 255)
    self.assertEqual(kept[50, 50], 0)
    self.assertEqual(kept[10, 10], without[10, 10])

  def test_the_terraces_of_each_square_are_a_func_wall(self):
    entities, (removed, stood, length) = self.stand()
    walls = [e for e in entities if e.classname == "func_wall"]
    self.assertEqual(len(walls), 4, "the town lies about the corner of four squares")
    self.assertEqual(sum(len(e.brushes) for e in walls), stood)
    self.assertFalse(any(terracefu.TEXTURE in line for b in entities[0].brushes for line in b), "none in the world")
    for e in walls:
      middles = [((x0 + x1) / 2, (y0 + y1) / 2) for x0, y0, x1, y1, *_ in map(footprint, e.brushes)]
      self.assertEqual(len({(x // terracefu.SQUARE, y // terracefu.SQUARE) for x, y in middles}), 1)

  def modelled(self, **kw):
    """Stands the town with its cobbles or walls, and reads the models back: each face's corners in the world, its
    normal and its texture coordinates, and the entities that stand them."""
    faces = []
    with tempfile.TemporaryDirectory() as directory:
      out = Path(directory) / "models" / "mapobjects" / "streets" / "test"
      entities, _ = self.stand(models_dir=str(out), **kw)
      stands = [e for e in entities if e.classname == "misc_model"]
      for e in stands:
        cx, cy, cz = (float(c) for c in e.keys["origin"].split())
        v, vt, vn = [], [], []
        for line in (out / Path(e.keys["model"]).name).read_text().splitlines():
          key, *values = line.split()
          if key == "usemtl":
            self.assertEqual(values, ["mapobjects/streets/test/cobbles"])
          elif key == "v":  # the loader takes y for up
            v.append((float(values[0]) + cx, float(values[2]) + cy, float(values[1]) + cz))
          elif key == "vt":
            vt.append((float(values[0]), float(values[1])))
          elif key == "vn":
            vn.append((float(values[0]), float(values[2]), float(values[1])))
          else:
            corners = [[int(k) - 1 for k in c.split("/")] for c in values]
            faces.append(([v[c[0]] for c in corners], vn[corners[0][2]], [vt[c[1]] for c in corners]))
      for name in ("cobbles.mat", "cobbles.jpg", "cobbles_norm.jpg", "cobbles-winter.jpg", "cobbles-winter_norm.jpg"):
        self.assertTrue((out / name).exists(), name)
    return entities, faces, stands

  def test_every_model_face_winds_clockwise_from_the_way_it_faces(self):
    _, faces, stands = self.modelled(cobbles=True, walls=True)
    self.assertTrue(stands)
    for (a, b, c), normal, _ in faces:
      turn = np.cross(np.subtract(b, a), np.subtract(c, a))
      self.assertLess(float(turn @ np.array(normal)), 0)

  def test_only_an_earlier_runs_own_models_are_removed(self):
    with tempfile.TemporaryDirectory() as directory:
      out = Path(directory) / "models" / "mapobjects" / "streets" / "test"
      out.mkdir(parents=True)
      stale = out / "7_m7.obj"
      stale.write_text("usemtl mapobjects/streets/test/cobbles\n")
      others = {"tris.obj": "usemtl mapobjects/streets/test/cobbles\n",  # not a square's name
                "1_2.obj": "usemtl models/objects/rock\n",  # not this tool's
                "3_4.obj": "usemtl mapobjects/streets/elsewhere/cobbles\n"}  # another town's
      for name, text in others.items():
        (out / name).write_text(text)
      entities, _ = self.stand(models_dir=str(out), cobbles=True)
      made = {Path(e.keys["model"]).name for e in entities if e.classname == "misc_model"}
      self.assertFalse(stale.exists())
      self.assertTrue(made)
      for name, text in others.items():
        if name not in made:
          self.assertEqual((out / name).read_text(), text, name)

  def test_the_streets_are_cobbled_just_above_the_ground(self):
    entities, faces, _ = self.modelled(cobbles=True)
    self.assertFalse(any("cobbles" in line for b in entities[0].brushes for line in b), "no brushes")
    for corners, normal, uv in faces:
      self.assertAlmostEqual(normal[2], 1, places=4)
      for (x, y, z), (u, v) in zip(corners, uv):
        self.assertAlmostEqual(z, 10 + terracefu.KERB, places=3)
        self.assertLess(min(abs(x), abs(y)), 8, "along a street")
        self.assertAlmostEqual(u, x / terracefu.COBBLE_SPAN, delta=.002)
        self.assertAlmostEqual(v, y / terracefu.COBBLE_SPAN, delta=.002)
    for axis in (0, 1):
      reach = [p[axis] for corners, _, _ in faces for p in corners]
      self.assertLess(min(reach), -140)
      self.assertGreater(max(reach), 140)

  def test_a_paving_stone_is_cut_to_the_facet_it_lies_on(self):
    square = [(0, 0), (10, 0), (10, 10), (0, 10)]
    self.assertEqual(len(terracefu.clip(square, [(0, 0), (20, 0), (0, 20)])), 4)
    self.assertEqual(terracefu.clip(square, [(10, 0), (20, 0), (20, 10)]), [])
    corner = terracefu.clip(square, [(9.99, 9.99), (30, 0), (30, 30)])
    self.assertEqual(corner, [], "a sliver is left out")

  def test_back_yards_are_walled_behind_the_terraces_and_off_the_streets(self):
    _, faces, _ = self.modelled(walls=True)
    self.assertTrue(faces)
    for corners, normal, _ in faces:
      self.assertEqual(len({c[2] for c in corners} - {10 + terracefu.WALL[0], 9.7}), 0, "from the ground to its height")
      for x, y, z in corners:
        self.assertGreater(abs(x), 3, "off the street that runs north")
        self.assertGreater(abs(y), 3, "off the street that runs east")

  def test_a_yard_is_walled_on_every_side_but_its_house(self):
    class Free:
      def clear(self, *rectangle):
        return True

      def take(self, *rectangle):
        pass

    class Flat:
      def at(self, x, y):
        return 10.0, None

    def walls(*starts):
      houses = [((x, 0.0), (1.0, 0.0), (0.0, 1.0), 10.0, 8.0) for x in starts]
      faces = terracefu.wall_in(Free(), houses, Flat())
      tops = [corners for corners, normal in faces if normal[2] > 0.5]
      return sorted(tuple(sorted((round(sum(p[0] for p in pair) / 2, 1), round(sum(p[1] for p in pair) / 2, 1))
                                 for pair in (c[::3], c[1:3]))) for c in tops)

    far = 8 + terracefu.YARDS[0]
    self.assertEqual(walls(0.0), [((0.0, 8.0), (0.0, far)), ((0.0, far), (10.0, far)), ((10.0, 8.0), (10.0, far))])
    self.assertEqual(len(walls(0.0, 30.0)), 6, "each its own")
    self.assertEqual(len(walls(0.0, 10.0)), 5, "and the wall between neighbours once")

  def test_clumps_of_trees_keep_off_the_streets_and_houses(self):
    with tempfile.TemporaryDirectory() as directory:
      target = str(Path(directory) / "trees.png")
      entities, _ = self.stand(trees=target)
      mask = np.asarray(Image.open(target))
    self.assertEqual(mask.shape, (terracefu.TREE_PIXELS,) * 2)
    self.assertTrue(mask.any())
    at = lambda x, y: mask[int((200 - y) / 400 * terracefu.TREE_PIXELS), int((x + 200) / 400 * terracefu.TREE_PIXELS)]
    for x0, y0, x1, y1, *_ in self.terraces(entities):
      self.assertEqual(at((x0 + x1) / 2, (y0 + y1) / 2), 0, "not in a house")
    for s in range(-140, 141, 7):
      self.assertEqual(at(s, 0), 0)
      self.assertEqual(at(0, s), 0)
    self.assertEqual(at(180, 180), 0, "only in the city")

  def test_the_texture_is_painted_for_summer_and_winter_with_their_normal_maps(self):
    with tempfile.TemporaryDirectory() as directory:
      terracefu.paint(str(Path(directory) / "terraces.jpg"))
      for name in ("terraces", "terraces_norm", "terraces-winter", "terraces-winter_norm"):
        with Image.open(Path(directory) / f"{name}.jpg") as image:
          self.assertEqual(image.size, (terracefu.PIXELS,) * 2)
    self.assertAlmostEqual(sum(height for _, height in terracefu.BANDS), terracefu.SPAN)


if __name__ == "__main__":
  unittest.main()
