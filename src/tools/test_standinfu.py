import dataclasses
import json
import math
import tempfile
import unittest
from pathlib import Path

import mapfile
import sceneryfu
from mapfile import CAULK, HULL, Entity, brush_planes, brush_vertices, prism_brush

try:
  import numpy as np
  import scipy  # noqa: F401
  from PIL import Image
  import standinfu
except ImportError:
  standinfu = None

# a house 6 deep along X and 4 wide along Y, its walls 3 high, under a roof pitched across X to a ridge 5 high
HOUSE = """\
usemtl test/walls
v -3 0 -2
v 3 0 -2
v 3 3 -2
v -3 3 -2
v -3 0 2
v 3 0 2
v 3 3 2
v -3 3 2
v 0 5 -2
v 0 5 2
f 1 2 3 4
f 5 8 7 6
f 1 4 8 5
f 2 6 7 3
f 4 3 9
f 8 10 7
usemtl test/roof
f 4 9 10 8
f 3 7 10 9
"""


def walls(*boxes, open_above=None):
  """An OBJ of walls, each a box, (x0, x1, y0, y1, height), from half a unit below the ground, its faces outward. The
  outer face of the first, at its y0, reaches only as high as `open_above`, if that is given: above that is a hole."""
  lines, n = ["usemtl test/walls"], 0
  for i, (x0, x1, y0, y1, top) in enumerate(boxes):
    front = open_above if i == 0 and open_above else top
    # in OBJ's axes, Y up and our Y its Z
    corners = [(x, z, y) for z in (-0.5, top) for x, y in ((x0, y0), (x1, y0), (x1, y1), (x0, y1))]
    corners += [(x0, front, y0), (x1, front, y0)]
    lines += ["v %g %g %g" % c for c in corners]
    for face in ((1, 2, 3, 4), (5, 8, 7, 6), (1, 9, 10, 2), (2, 6, 7, 3), (3, 7, 8, 4), (4, 8, 5, 1)):
      lines.append("f " + " ".join(str(n + k) for k in face))
    n += len(corners)
  return "\n".join(lines) + "\n"


# a ruin 6 by 4, its walls 0.4 thick and 3 high, but for a gap in the east
RUIN = ((-3, 3, -2, -1.6, 3), (-3, 3, 1.6, 2, 3), (-3, -2.6, -1.6, 1.6, 3), (2.6, 3, -1.6, 0, 3))


def write_png(path, colour):
  Image.fromarray(np.full((2, 2, 3), colour, np.uint8), "RGB").save(path)


@unittest.skipUnless(standinfu, "standinfu needs numpy and Pillow")
class StandinTest(unittest.TestCase):
  """A house's stand-in, fitted inside its mesh, and stood in a map in place of its hull."""

  def setUp(self):
    self.directory = tempfile.TemporaryDirectory()
    self.game = Path(self.directory.name)
    models = self.game / "models" / "test"
    models.mkdir(parents=True)
    (models / "house.obj").write_text(HOUSE)
    (models / "ruin.obj").write_text(walls(*RUIN))
    (models / "mill.obj").write_text(HOUSE)
    write_png(models / "walls.png", (200, 30, 30))
    write_png(models / "roof.png", (30, 30, 200))
    self.manifest_path = models / "buildings.json"
    self.manifest_path.write_text(json.dumps({"buildings": [
      {"model": "models/test/house.obj", "category": "house", "footprint": [6, 4], "height": 5},
      {"model": "models/test/ruin.obj", "category": "ruin", "footprint": [6, 4], "height": 3},
      {"model": "models/test/mill.obj", "category": "mill", "footprint": [6, 4], "height": 5}]}))
    self.manifest = sceneryfu.load_manifest(str(self.manifest_path))
    self.house = standinfu.fit(self.manifest[0], str(self.game), standinfu.Textures(str(self.game)))

  def tearDown(self):
    self.directory.cleanup()

  def test_the_game_is_found_above_the_manifest(self):
    self.assertEqual(Path(standinfu.game_directory(str(self.manifest_path), "models/test/house.obj")), self.game)
    with self.assertRaises(standinfu.StandinError):
      standinfu.game_directory(str(self.manifest_path), "models/none.obj")

  def test_its_walls_lie_inside_the_meshs(self):
    s = self.house
    for key, wall in (("x0", -3), ("x1", 3), ("y0", -2), ("y1", 2)):
      self.assertAlmostEqual(s[key], wall - math.copysign(standinfu.INSET, wall), places=6)

  def test_its_roof_is_pitched_under_the_meshs(self):
    s = self.house
    self.assertTrue(math.isfinite(s["slopes"]["px"]) and math.isfinite(s["slopes"]["mx"]))
    self.assertFalse(math.isfinite(s["slopes"]["py"]) or math.isfinite(s["slopes"]["my"]))
    along, _ = standinfu.profile(s)
    for x, top in along:
      self.assertLessEqual(top, 5 - 2 / 3 * abs(x) - standinfu.INSET + 1e-6)
    # it holds most of the room under the roof
    room = sum(5 - 2 / 3 * abs(x) - standinfu.INSET for x, _ in along) / len(along)
    held = sum(top for _, top in along) / len(along)
    self.assertGreater(held / room, 0.9)

  def test_its_colours_are_its_textures(self):
    self.assertEqual(self.house["wall"], (200, 30, 30))
    self.assertEqual(self.house["roof"], (30, 30, 200))

  def stood(self):
    world = Entity(keys={"classname": "worldspawn"}, brushes=[
      prism_brush([(-200, -200), (200, -200), (200, 200), (-200, 200)], -64, 0, "aces/ground"),
      prism_brush([(7, 17), (13, 17), (13, 23), (7, 23)], -1, 5, HULL)])
    house = Entity(keys={"classname": "misc_model", "model": "models/test/house.obj", "origin": "10 20 0",
                         "angles": "0 90 0"})
    ruin = Entity(keys={"classname": "misc_model", "model": "models/test/ruin.obj", "origin": "-50 0 0",
                        "angles": "0 0 0"})
    mill = Entity(keys={"classname": "misc_model", "model": "models/test/mill.obj", "origin": "0 -60 0",
                        "angles": "0 0 0"})
    return [world, house, ruin, mill]

  def ruin(self, text):
    (self.game / "models" / "test" / "ruin.obj").write_text(text)
    return standinfu.fit_ruin(self.manifest[1], str(self.game), standinfu.Textures(str(self.game)))["boxes"]

  def test_an_aerodromes_patches_are_held_whatever_its_model(self):
    hangar = dataclasses.replace(self.manifest[0], model="models/test/hangar.obj", category="aerodrome")
    (self.game / hangar.model).write_text(HOUSE)
    standins, index = standinfu.fit_all([hangar] + self.manifest, str(self.game))
    atlas = standinfu.atlas(standins)
    for k, held in enumerate(standinfu.HELD["aerodrome"]):
      x, y = standinfu.patch_centre(2 * index[hangar.model] + k)
      self.assertEqual(atlas.getpixel((int(x), int(y))), held)
    self.assertEqual(index["models/test/house.obj"], 1, "the others follow its patches")

  def test_a_ruin_is_its_walls_and_open_between_them(self):
    boxes = self.ruin(walls(*RUIN))
    self.assertLessEqual(len(boxes), standinfu.WALLS)

    def held(x, y):
      return max((b["e"] for b in boxes if b["x0"] < x < b["x1"] and b["y0"] < y < b["y1"]), default=0.0)

    for x, y in ((0, -1.8), (0, 1.8), (-2.8, 0), (2.8, -0.8)):
      self.assertGreater(held(x, y), 2.5, f"the wall at {x} {y}")
    for x, y in ((0, 0), (2.8, 0.8), (-2, 1), (4, 0)):
      self.assertEqual(held(x, y), 0.0, f"the open at {x} {y}")
    for b in boxes:
      self.assertLessEqual(b["e"], 3 - standinfu.INSET + 1e-6, "below the walls' tops")
      self.assertTrue(b["x0"] > -3 and b["x1"] < 3 and b["y0"] > -2 and b["y1"] < 2, "and inside their faces")

  def test_a_ruins_wall_may_stand_off_square(self):
    c, s = math.cos(math.radians(5)), math.sin(math.radians(5))
    lines = []
    for line in walls((-3, 3, -0.2, 0.2, 3)).splitlines():
      if line.startswith("v "):
        x, z, y = map(float, line.split()[1:])
        line = "v %g %g %g" % (c * x - s * y, z, s * x + c * y)
      lines.append(line)
    boxes = self.ruin("\n".join(lines))
    longest = max(boxes, key=lambda b: b["x1"] - b["x0"])
    self.assertAlmostEqual(math.degrees(longest["turn"]), 5)
    self.assertGreater(longest["x1"] - longest["x0"], 5)

  def test_a_ruins_box_stops_below_a_hole_that_it_would_be_seen_through(self):
    self.assertGreater(self.ruin(walls(RUIN[0]))[0]["e"], 2.5)
    self.assertLess(self.ruin(walls(RUIN[0], open_above=1.5))[0]["e"], 1.5)

  def test_under_a_lintel_a_ruin_is_open(self):
    points, _, _ = standinfu.load_obj(str(self.game / "models" / "test" / "ruin.obj"))
    raised = points + (0.0, 0.0, 2.0)  # its walls hang in the air
    self.assertEqual(standinfu.solid(raised)[2].max(), 0.0)
    self.assertAlmostEqual(standinfu.solid(points)[2].max(), 3.0)

  def test_the_largest_rectangle_keeps_off_what_is_barred_and_to_its_least_sides(self):
    gain = np.ones((6, 8))
    gain[1, 3] = -np.inf
    self.assertEqual(standinfu.largest(gain, 1, 1), (32.0, 2, 6, 0, 8), "the rows below it")
    gain[0] = 10.0
    self.assertEqual(standinfu.largest(gain, 1, 1), (80.0, 0, 1, 0, 8), "the one row that is worth the most")
    self.assertEqual(standinfu.largest(gain, 3, 3), (60.0, 0, 6, 4, 8), "at least three each way")
    self.assertIsNone(standinfu.largest(np.full((3, 3), -np.inf), 1, 1))

  def test_a_building_stands_in_its_stand_in_a_ruin_in_its_walls_and_a_mill_in_a_hull(self):
    entities = self.stood()
    standins, index = standinfu.fit_all(self.manifest, str(self.game))
    self.assertEqual(list(index), ["models/test/house.obj", "models/test/ruin.obj"])
    self.assertEqual(standinfu.stand(entities, self.manifest, standins, index), (1, 2, 1))
    world = entities[0]
    boxes = len(standins[1]["boxes"])
    self.assertEqual(len(world.brushes), 3 + boxes)
    for wall in world.brushes[2:2 + boxes]:
      xs, ys, zs = ([c[k] for c in brush_vertices(brush_planes(wall))] for k in range(3))
      self.assertTrue(min(xs) > -53 and max(xs) < -47 and min(ys) > -2 and max(ys) < 2 and max(zs) < 3 and min(zs) <= 0)
      self.assertFalse(min(xs) < -50 < max(xs) and min(ys) < 0 < max(ys), "nothing stands in its middle")
    brush, hull = world.brushes[1], world.brushes[-1]
    self.assertTrue(all(f" {HULL} " in line for line in hull))
    textures = [line.split(") ")[-1].split()[0] for line in brush]
    self.assertEqual(textures.count(CAULK), 1)
    self.assertEqual(textures.count(standinfu.TEXTURE), len(brush) - 1)
    # turned a quarter about its origin, it is 4 deep along X and 6 wide along Y there, from below the ground
    corners = brush_vertices(brush_planes(brush))
    xs, ys, zs = ([c[k] for c in corners] for k in range(3))
    self.assertAlmostEqual(min(xs), 10 - 1.75, places=3)
    self.assertAlmostEqual(max(ys), 20 + 2.75, places=3)
    self.assertLessEqual(min(zs), 0)
    self.assertLess(max(zs), 5 - standinfu.INSET + 1e-3)

  def test_main_writes_the_map_and_the_atlas(self):
    source, output, atlas = (str(self.game / n) for n in ("in.map", "out.map", "atlas.png"))
    mapfile.write_map(self.stood(), source)
    self.assertEqual(standinfu.main(["--buildings", str(self.manifest_path), "--atlas", atlas, "-i", source,
                                     "-o", output]), 0)
    world = mapfile.read_map(output)[0]
    self.assertGreater(sum(any(standinfu.TEXTURE in line for line in b) for b in world.brushes), 3)
    image = Image.open(atlas)
    self.assertEqual(image.size, (standinfu.COLUMNS * standinfu.PATCH,) * 2)
    self.assertEqual(image.getpixel(tuple(int(c) for c in standinfu.patch_centre(0))), (200, 30, 30))
    self.assertEqual(image.getpixel(tuple(int(c) for c in standinfu.patch_centre(1))), (30, 30, 200))


if __name__ == "__main__":
  unittest.main()
