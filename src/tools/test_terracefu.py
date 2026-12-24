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

  def stand(self, *models, **kw):
    entities = ground_map() + list(models)
    terrain, city = town()
    result = terracefu.build(entities, terrain, city, [HOUSE, CHURCH], **kw)
    return entities, result

  def terraces(self, entities):
    return [footprint(b) for b in entities[0].brushes if any(terracefu.TEXTURE in line for line in b)]

  def test_the_streets_are_the_middles_of_the_painted_roads(self):
    terrain, city = town()
    segments = terracefu.streets((terrain[..., 0] > 127) & city, (-200, -200, 200, 200))
    self.assertAlmostEqual(sum(math.dist(*s) for s in segments), 600, delta=40)
    for p, q in segments:
      self.assertTrue(min(abs(p[0]), abs(p[1])) < 8 and min(abs(q[0]), abs(q[1])) < 8, (p, q))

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
    self.assertEqual([e.keys["origin"] for e in entities[1:]], ["-40 40 10", "180 180 10"])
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

  def test_detail_terraces_say_so_on_every_side(self):
    entities, _ = self.stand(detail=True)
    brush = next(b for b in entities[0].brushes if any(terracefu.TEXTURE in line for line in b))
    self.assertTrue(all(line.endswith(f" {terracefu.DETAIL} 0 0") for line in brush))

  def test_the_texture_is_painted_for_summer_and_winter_with_their_normal_maps(self):
    with tempfile.TemporaryDirectory() as directory:
      terracefu.paint(str(Path(directory) / "terraces.jpg"))
      for name in ("terraces", "terraces_norm", "terraces-winter", "terraces-winter_norm"):
        with Image.open(Path(directory) / f"{name}.jpg") as image:
          self.assertEqual(image.size, (terracefu.PIXELS,) * 2)
    self.assertAlmostEqual(sum(height for _, height in terracefu.BANDS), terracefu.SPAN)


if __name__ == "__main__":
  unittest.main()
