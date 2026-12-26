"""Tests for londonfu: a rectangle of London built house by house."""

import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  import skimage  # noqa: F401
  import londonfu
  import terracefu
except ImportError:
  londonfu = None

import mapfile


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


def footprint(lines):
  corners = mapfile.brush_vertices(mapfile.brush_planes(lines))
  xs, ys, zs = ([c[k] for c in corners] for k in range(3))
  return min(xs), min(ys), max(xs), max(ys), min(zs), max(zs)


@unittest.skipUnless(londonfu, "londonfu needs numpy, Pillow, scipy and scikit-image")
class LondonTest(unittest.TestCase):

  @classmethod
  def setUpClass(cls):
    cls.directory = tempfile.TemporaryDirectory()
    cls.models = Path(cls.directory.name) / "models" / "mapobjects" / "streets" / "london"
    terrain, city = town()
    cls.entities = ground_map()
    cls.built = londonfu.build(cls.entities, terrain, city, (0, -150, 150, 150), models=str(cls.models))

  @classmethod
  def tearDownClass(cls):
    cls.directory.cleanup()

  def test_it_builds_inside_its_rectangle_alone_and_off_the_streets(self):
    found = [footprint(b) for e in self.entities if e.classname == "func_wall" for b in e.brushes]
    stood, houses, length = self.built
    self.assertEqual(len(found), stood)
    self.assertGreater(stood, 10)
    self.assertGreaterEqual(houses, stood * londonfu.FEWEST)
    for x0, y0, x1, y1, low, top in found:
      self.assertTrue(x0 >= -2 and x1 <= 152 and y0 >= -152 and y1 <= 152, (x0, y0, x1, y1))
      self.assertFalse(x0 < 5 and x1 > -5, "off the street that runs north")
      self.assertFalse(y0 < 5 and y1 > -5, "off the street that runs east")

  def test_terraces_are_built_behind_those_along_the_streets(self):
    found = [footprint(b) for e in self.entities if e.classname == "func_wall" for b in e.brushes]
    deep = [f for f in found if min(abs(f[0]), abs(f[1]), abs(f[3])) > 35]
    self.assertTrue(deep, "in the quarters' insides")

  def test_the_chimneys_and_yards_are_models_with_their_materials(self):
    text = "".join(p.read_text() for p in self.models.glob("*.obj"))
    for material in ("cobbles", "brick", "slate", "pot", "garden", "flags", "yard"):
      self.assertIn(f"usemtl mapobjects/streets/london/{material}\n", text)
    for material in londonfu.MATERIALS:
      for name in (f"{material}.jpg", f"{material}_norm.jpg", f"{material}-winter.jpg", f"{material}.mat"):
        self.assertTrue((self.models / name).exists(), name)

  def test_a_houses_front_lies_between_its_party_walls(self):
    row = {"start": (13.0, 7.0), "along": (0.6, 0.8), "away": (-0.8, 0.6), "houses": 4, "depth": 8.0, "low": 10.0,
           "eave": 16.0, "pitch": 0.6, "roof": "slate", "storeys": 2}
    lines = londonfu.brush(row, __import__("random").Random(1))
    face = next(l for l in lines if londonfu.TEXTURE in l)
    shift = float(face.split("[")[1].split("]")[0].split()[3])
    texel = terracefu.SPAN / terracefu.PIXELS
    start = londonfu.at(row, 0, row["depth"] / 2)
    s = (start[0] * 0.6 + start[1] * 0.8) / texel + shift
    self.assertAlmostEqual(s / (londonfu.HOUSE / texel), round(s / (londonfu.HOUSE / texel)), places=2)


if __name__ == "__main__":
  unittest.main()
