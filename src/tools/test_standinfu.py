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
    (models / "ruin.obj").write_text(HOUSE)
    write_png(models / "walls.png", (200, 30, 30))
    write_png(models / "roof.png", (30, 30, 200))
    self.manifest_path = models / "buildings.json"
    self.manifest_path.write_text(json.dumps({"buildings": [
      {"model": "models/test/house.obj", "category": "house", "footprint": [6, 4], "height": 5},
      {"model": "models/test/ruin.obj", "category": "ruin", "footprint": [6, 4], "height": 3}]}))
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
    return [world, house, ruin]

  def test_a_building_stands_in_its_stand_in_and_a_ruin_in_a_hull(self):
    entities = self.stood()
    standins, index = standinfu.fit_all(self.manifest, str(self.game))
    self.assertEqual(list(index), ["models/test/house.obj"])
    self.assertEqual(standinfu.stand(entities, self.manifest, standins, index), (1, 1, 1))
    world = entities[0]
    self.assertEqual(len(world.brushes), 3)
    brush, hull = world.brushes[1], world.brushes[2]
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
    self.assertEqual(sum(any(standinfu.TEXTURE in line for line in b) for b in world.brushes), 1)
    image = Image.open(atlas)
    self.assertEqual(image.size, (standinfu.COLUMNS * standinfu.PATCH,) * 2)
    self.assertEqual(image.getpixel(tuple(int(c) for c in standinfu.patch_centre(0))), (200, 30, 30))
    self.assertEqual(image.getpixel(tuple(int(c) for c in standinfu.patch_centre(1))), (30, 30, 200))


if __name__ == "__main__":
  unittest.main()
