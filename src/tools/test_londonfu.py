"""Tests for londonfu: London's terraces placed, listed and designed."""

import math
import struct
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


@unittest.skipUnless(londonfu, "londonfu needs numpy, Pillow, scipy and scikit-image")
class LondonTest(unittest.TestCase):

  @classmethod
  def setUpClass(cls):
    cls.directory = tempfile.TemporaryDirectory()
    cls.models = Path(cls.directory.name) / "models" / "mapobjects" / "london"
    cls.list = Path(cls.directory.name) / "charts" / "london" / "terraces.dat"
    terrain, city = town()
    cls.entities = ground_map()
    cls.built = londonfu.build(cls.entities, terrain, city, str(cls.list), str(cls.models), (0, -150, 150, 150))
    data = cls.list.read_bytes()
    magic, version, names, count = struct.unpack_from(londonfu.HEADER, data)
    head = struct.calcsize(londonfu.HEADER)
    cls.header = magic, version
    cls.names = [data[head + i * londonfu.NAME:head + (i + 1) * londonfu.NAME].rstrip(b"\0").decode()
                 for i in range(names)]
    cls.records = list(struct.iter_unpack(londonfu.RECORD, data[head + names * londonfu.NAME:]))
    cls.count = count

  @classmethod
  def tearDownClass(cls):
    cls.directory.cleanup()

  def test_the_list_holds_every_terrace_and_shed(self):
    stood, houses, sheds = self.built
    self.assertEqual(self.header, (londonfu.MAGIC, londonfu.VERSION))
    self.assertEqual(self.count, stood + sheds)
    self.assertEqual(len(self.records), self.count)
    self.assertGreater(stood, 10)
    self.assertGreaterEqual(houses, stood * londonfu.HOUSES[0])

  def test_every_model_it_names_is_written_with_its_texture(self):
    for name in self.names:
      self.assertTrue((Path(self.directory.name) / name).exists(), name)
    for texture in ("terraces", "details"):
      for suffix in (".jpg", "_norm.jpg", "-winter.jpg", "-winter_norm.jpg", ".mat"):
        self.assertTrue((self.models / f"{texture}{suffix}").exists(), texture + suffix)
    self.assertIn("usemtl mapobjects/london/terraces\n", (self.models / "far0.obj").read_text())
    self.assertIn("usemtl mapobjects/london/details\n", (self.models / "near0.obj").read_text())

  def test_the_map_names_the_list_and_gains_no_brush(self):
    entity = self.entities[-1]
    self.assertEqual((entity.classname, entity.keys["list"]), ("misc_terraces", "charts/london/terraces.dat"))
    self.assertEqual(sum(len(e.brushes) for e in self.entities), 1)

  def test_terraces_stand_in_the_rectangle_and_off_the_streets(self):
    for x, y, z, turn, far, near in self.records:
      self.assertTrue(-2 <= x <= 152 and -152 <= y <= 152, (x, y))
      self.assertFalse(abs(x) < 6 or abs(y) < 6, ("on a street", x, y))
      self.assertAlmostEqual(z, 10, places=3)
      self.assertLess(far, len(self.names))
      self.assertTrue(near == londonfu.NONE or near < len(self.names))

  def test_terraces_are_built_behind_those_along_the_streets(self):
    self.assertTrue([r for r in self.records if min(abs(r[0]), abs(r[1])) > 40], "in the quarters' insides")

  def test_a_terraces_turn_lays_its_design_along_its_row(self):
    for side in (1, -1):
      along = (0.6, 0.8)
      away = (-along[1] * side, along[0] * side)
      turn = londonfu.turn_of(along, away) / 65536 * 2 * math.pi
      self.assertAlmostEqual(abs(math.cos(turn) * along[0] + math.sin(turn) * along[1]), 1, places=3, msg="along")
      self.assertAlmostEqual(-math.sin(turn) * away[0] + math.cos(turn) * away[1], 1, places=3, msg="its back")

  def test_a_design_stands_on_its_foot_about_its_middle(self):
    for name in ("far0", "far7", "shed"):
      vertexes = [line.split()[1:4] for line in (self.models / f"{name}.obj").read_text().splitlines()
                  if line.startswith("v ")]
      xs, zs, ys = ([float(v[k]) for v in vertexes] for k in range(3))
      self.assertAlmostEqual(min(xs), -max(xs), places=1)
      self.assertAlmostEqual(min(ys), -max(ys), places=1)
      self.assertEqual(min(zs), -1)


if __name__ == "__main__":
  unittest.main()
