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

  def test_the_list_reads_back_as_written(self):
    names, records = londonfu.read_list(str(self.list))
    self.assertEqual(names, self.names)
    self.assertEqual(len(records), self.count)
    self.assertEqual(tuple(records[0]), self.records[0])
    with self.assertRaises(londonfu.LondonError):
      londonfu.read_list(str(self.models / "far0.obj"))

  def test_the_list_holds_every_terrace_and_shed(self):
    stood, houses, sheds, _ = self.built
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

  def test_no_terrace_or_shed_stands_within_a_railways_bed(self):
    ent = Path(self.directory.name) / "_rails.ent"
    ent.write_text("""{
"classname" "path_corner"
"targetname" "w0"
"target" "w1"
"origin" "60 -100 5"
}
{
"classname" "path_corner"
"targetname" "w1"
"origin" "60 100 5"
}
""")

    def footprints(records):
      for x, y, z, turn, far, near in records:
        long, deep = ((2 + far // 2) * londonfu.HOUSE, londonfu.DEPTH) if far < len(londonfu.DESIGNS) else londonfu.SHED[:2]
        way = turn / 65536 * 2 * math.pi
        ax, ay = math.cos(way), math.sin(way)
        yield [(x + ax * u * long / 2 - ay * v * deep / 2, y + ay * u * long / 2 + ax * v * deep / 2) for u, v in ((-1, -1), (1, -1), (1, 1), (-1, 1))]

    def depth_into(records, bed):
      """How far the nearest terrace's corner is inside the bed of the line x = 60 over |y| < 100, 0 for none."""
      worst = 0.0
      for corners in footprints(records):
        xs = [c[0] for c in corners]
        ys = [c[1] for c in corners]
        if max(ys) < -100 or min(ys) > 100:
          continue
        if min(xs) < 60 + bed and max(xs) > 60 - bed:
          worst = max(worst, min(60 + bed - min(xs), max(xs) - (60 - bed)))
      return worst

    self.assertGreater(depth_into(self.records, 7.0), 0.0, "without the railway, terraces stand there")
    terrain, city = town()
    out = Path(self.directory.name) / "railed"
    londonfu.build(ground_map(), terrain, city, str(out / "charts" / "london" / "terraces.dat"), str(out / "models" / "mapobjects" / "london"),
                   (0, -150, 150, 150), rails=str(ent))
    data = (out / "charts" / "london" / "terraces.dat").read_bytes()
    _, _, names, count = struct.unpack_from(londonfu.HEADER, data)
    head = struct.calcsize(londonfu.HEADER)
    railed = list(struct.iter_unpack(londonfu.RECORD, data[head + names * londonfu.NAME:]))
    self.assertGreater(len(railed), 10)
    self.assertLess(depth_into(railed, 7.0), 0.05)
    with self.assertRaises(londonfu.LondonError):
      londonfu.build(ground_map(), terrain, city, str(out / "charts" / "london" / "x.dat"), str(out / "models"), (0, -150, 150, 150),
                     rails=str(Path(self.directory.name) / "none.ent"))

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


@unittest.skipUnless(londonfu, "londonfu needs numpy, Pillow, scipy and scikit-image")
class LondonGroundTest(unittest.TestCase):
  """`terrainfu ground --preset london`, over the town: a park in its north-east, and its east and west street a main
  road."""

  @classmethod
  def setUpClass(cls):
    from terrainfu import ground, london
    terrain, city = town()
    city[30:70, 120:165] = False  # the park
    with tempfile.TemporaryDirectory() as directory:
      path = Path(directory) / "charts" / "london" / "terraces.dat"
      londonfu.build(ground_map(), terrain, city, str(path), str(Path(directory) / "models" / "london"))
      survey = np.zeros((400, 400), np.uint8)
      survey[60:140, 240:330] = london.PARK
      survey[192:208, :] = london.ROAD
      cls.records = londonfu.read_list(str(path))[1]
      cls.colour, cls.crops, _ = ground.ground(
          np.zeros((16, 16)), terrain.astype(np.float32) / 255.0, (400, 400), (0, 100), 400, ground.PRESETS["london"], 1,
          city=city.astype(np.float32), survey=survey, houses=str(path))

  def at(self, x, y):
    """The colour and the crops' height at a point, at a texel a unit, the mean of the nine about it."""
    row, col = int(200 - y), int(x + 200)
    part = slice(row - 1, row + 2), slice(col - 1, col + 2)
    return self.colour[part].mean(axis=(0, 1)), float(self.crops[part].max())

  def test_a_roof_lies_where_each_terrace_stands(self):
    for record in self.records[:40]:
      if record["near"] != londonfu.NONE:
        (red, green, blue), crops = self.at(float(record["x"]), float(record["y"]))
        self.assertLess(max(red, green, blue), 0.65)
        self.assertLess(green, red + 0.05)  # no grass or crop
        self.assertLess(crops, 0.05)

  def test_a_park_is_grass(self):
    (red, green, blue), crops = self.at(85.0, 100.0)
    self.assertGreater(green, blue)
    self.assertLess(crops, 0.05)

  def test_a_main_road_is_darker_than_a_side_street(self):
    main, _ = self.at(-60.0, 0.0)
    side, _ = self.at(0.0, 60.0)
    self.assertLess(float(main.sum()), float(side.sum()) - 0.1)

if __name__ == "__main__":
  unittest.main()
