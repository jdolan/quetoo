import tempfile
import unittest
from pathlib import Path

import mapfile
from mapfile import Entity, MapError, block_size, box_brush, brush_planes, brush_vertices, format_map, parse_map, \
  prism_brush

try:
  from PIL import Image
except ImportError:
  Image = None

MAP = """// Game: Quetoo
// Format: Quake3 (Valve)
// entity 0
{
"classname" "worldspawn"
"message" "A \\"quoted\\" name"
// brush 0
{
( 0 0 0 ) ( 0 1 0 ) ( 0 0 1 ) common/caulk [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 0.25 0.25
( 0 0 0 ) ( 0 0 1 ) ( 1 0 0 ) common/caulk [ 1 0 0 0 ] [ 0 0 -1 0 ] 0 0.25 0.25
( 0 0 0 ) ( 1 0 0 ) ( 0 1 0 ) common/caulk [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 0.25 0.25
( 64 64 16 ) ( 64 65 16 ) ( 65 64 16 ) quake/floor [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 0.25 0.25
( 64 64 16 ) ( 65 64 16 ) ( 64 64 17 ) common/caulk [ 1 0 0 0 ] [ 0 0 -1 0 ] 0 0.25 0.25
( 64 64 16 ) ( 64 64 17 ) ( 64 65 16 ) common/caulk [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 0.25 0.25
}
// brush 1
{
patchDef2
{
quake/floor
( 3 3 0 0 0 )
(
( ( 0 0 0 0 0 ) ( 0 32 0 0 0.5 ) ( 0 64 0 0 1 ) )
( ( 32 0 0 0.5 0 ) ( 32 32 8 0.5 0.5 ) ( 32 64 0 0.5 1 ) )
( ( 64 0 0 1 0 ) ( 64 32 0 1 0.5 ) ( 64 64 0 1 1 ) )
)
}
}
}
// entity 1
{
"classname" "info_player_start"
"origin" "32 32 48"
}
"""


class MapfileTest(unittest.TestCase):
  def test_a_value_runs_over_lines_as_the_engine_reads_it(self):
    text = ('{\n"classname" "worldspawn"\n"brief" "Hold the line.\n// not a comment\n\nTo the last."\n'
            '"season" "autumn"\n}\n')
    entities = parse_map(text)
    self.assertEqual(entities[0].keys["brief"], "Hold the line.\n// not a comment\n\nTo the last.")
    self.assertEqual(entities[0].keys["season"], "autumn")
    self.assertEqual(parse_map(format_map(entities))[0].keys, entities[0].keys)
    with self.assertRaises(MapError):
      parse_map('{\n"classname" "worldspawn"\n"brief" "Never closed.\n}\n')

  def test_parse_keeps_keys_brushes_and_patches(self):
    entities = parse_map(MAP)
    self.assertEqual([e.classname for e in entities], ["worldspawn", "info_player_start"])
    self.assertEqual(entities[0].keys["message"], 'A \\"quoted\\" name')
    self.assertEqual(len(entities[0].brushes), 2)
    self.assertEqual(len(entities[0].brushes[0]), 6)
    self.assertEqual(entities[0].brushes[1][0], "patchDef2")
    self.assertEqual(entities[1].keys["origin"], "32 32 48")

  def test_format_round_trips_and_numbers_as_trenchbroom_does(self):
    entities = parse_map(MAP)
    self.assertEqual(format_map(entities), MAP)
    self.assertEqual(parse_map(format_map(entities)), entities)

  def test_parse_rejects_what_is_not_a_map(self):
    for text in ("}", '{\n"classname" "worldspawn"\n', "{\nclassname worldspawn\n}\n", '{\n{\n( 0 0 0 )\n}\n'):
      with self.assertRaises(MapError):
        parse_map(text)

  def test_planes_face_outward_and_meet_at_the_corners(self):
    planes = brush_planes(parse_map(MAP)[0].brushes[0])
    self.assertEqual(len(planes), 6)
    self.assertEqual(planes[3].texture, "quake/floor")
    self.assertEqual(planes[3].normal, (0.0, 0.0, 1.0))
    self.assertEqual(planes[3].dist, 16.0)
    self.assertEqual(planes[0].normal, (-1.0, 0.0, 0.0))
    corners = {tuple(round(c, 6) for c in v) for v in brush_vertices(planes)}
    self.assertEqual(corners, {(x, y, z) for x in (0, 64) for y in (0, 64) for z in (0, 16)})
    self.assertEqual(brush_planes(parse_map(MAP)[0].brushes[1]), [])

  def test_box_brush_is_the_box(self):
    lines = box_brush((-8, -4.5, 0), (8, 4.5, 2.6), ("a", "b", "c", "d", "e", "f"), 1 / 32)
    planes = brush_planes(lines)
    self.assertEqual([p.texture for p in planes], ["a", "b", "c", "d", "e", "f"])
    self.assertEqual([tuple(round(n) for n in p.normal) for p in planes],
                     [(-1, 0, 0), (0, -1, 0), (0, 0, -1), (0, 0, 1), (0, 1, 0), (1, 0, 0)])
    corners = {tuple(round(c, 6) for c in v) for v in brush_vertices(planes)}
    self.assertEqual(corners, {(x, y, z) for x in (-8, 8) for y in (-4.5, 4.5) for z in (0, 2.6)})
    self.assertIn("0.03125 0.03125 0 0 0", lines[0])

  def test_prism_brush_stands_over_its_outline(self):
    outline = [(10, 0), (17.071, 7.071), (10, 14.142), (2.929, 7.071)]
    planes = brush_planes(prism_brush(outline, -3, 9.5, "common/clip"))
    self.assertEqual({p.texture for p in planes}, {"common/clip"})
    self.assertEqual(planes[0].normal, (0.0, 0.0, 1.0))
    self.assertEqual(planes[1].normal, (0.0, 0.0, -1.0))
    # each side faces out, away from the outline's middle
    for p in planes[2:]:
      self.assertLess(p.normal[0] * 10 + p.normal[1] * 7.071, p.dist)
    corners = {tuple(round(c, 3) for c in v) for v in brush_vertices(planes)}
    self.assertEqual(corners, {(x, y, z) for x, y in outline for z in (-3, 9.5)})

  def test_block_size_keeps_the_blocks_few(self):
    self.assertEqual(block_size((-8176, -8176, -64), (8176, 8176, 6064)), 2048)
    self.assertEqual(block_size((0, 0, 0), (1024, 1024, 256)), 512)
    with self.assertRaises(MapError):
      block_size((0, 0, 0), (1 << 30, 1 << 30, 1 << 30))

  def test_read_and_write_files(self):
    with tempfile.TemporaryDirectory() as d:
      path = str(Path(d) / "out.map")
      mapfile.write_map([Entity({"classname": "worldspawn"}, [["( 0 0 0 ) ( 0 1 0 ) ( 1 0 0 ) a"]])], path)
      self.assertEqual(Path(path).read_text(), '// Game: Quetoo\n// Format: Quake3 (Valve)\n// entity 0\n{\n'
                                               '"classname" "worldspawn"\n// brush 0\n{\n( 0 0 0 ) ( 0 1 0 ) ( 1 0 0 ) a'
                                               '\n}\n}\n')
      self.assertEqual(mapfile.read_map(path)[0].brushes, [["( 0 0 0 ) ( 0 1 0 ) ( 1 0 0 ) a"]])

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_images_sample_bilinearly_with_north_at_the_top(self):
    with tempfile.TemporaryDirectory() as d:
      wide = str(Path(d) / "wide.png")
      Image.frombytes("I;16", (3, 2), bytes([0, 0, 0, 128, 255, 255, 255, 255, 0, 64, 0, 0])).save(wide)
      sample = mapfile.load_image(wide)
      self.assertAlmostEqual(sample(0, 1), 0)
      self.assertAlmostEqual(sample(1, 1), 1)
      self.assertAlmostEqual(sample(0, 0), 1)
      self.assertAlmostEqual(sample(0.5, 1), 0x8000 / 65535)
      self.assertAlmostEqual(sample(0.25, 0.5), (0 + 0x8000 + 0xffff + 0x4000) / 4 / 65535)

      narrow = str(Path(d) / "narrow.png")
      Image.frombytes("L", (2, 1), bytes([51, 255])).save(narrow)
      sample = mapfile.load_image(narrow)
      self.assertAlmostEqual(sample(0, 0), 0.2)
      self.assertAlmostEqual(sample(0.5, 0.7), 0.6)

      color = str(Path(d) / "color.png")
      Image.frombytes("RGB", (1, 1), bytes([255, 102, 0])).save(color)
      self.assertEqual([mapfile.load_image(color, c)(0.5, 0.5) for c in "RGB"], [1.0, 0.4, 0.0])

      with self.assertRaises(MapError):
        mapfile.load_image(color, "A")
      with self.assertRaises(MapError):
        mapfile.load_image(str(Path(d) / "missing.png"))


class ModelBoundsTest(unittest.TestCase):
  """Every misc_model carries its model's box, as the renderer reads the .obj (x, z, y)."""

  def setUp(self):
    self._dir = tempfile.TemporaryDirectory()
    self.root = Path(self._dir.name)
    for sub in ("models/mapobjects/buildings/hut", "models/mapobjects/streets/town", "models/mapobjects/rails/cappy"):
      (self.root / sub).mkdir(parents=True)
    (self.root / "models/mapobjects/buildings/hut/hut.obj").write_text(
      "# a hut\nv -2 0 -3 0.5 0.5 0.5\nv 4 6 5 0.2 0.2 0.2\nv 1 1 1\nvn 0 1 0\nf 1//1 2//1 3//1\n")
    (self.root / "models/mapobjects/streets/town/lamp.obj").write_text("v 0 0 0\nv 1 1 1\n")
    (self.root / "models/mapobjects/rails/cappy/rail.obj").write_text("v 0 0 0\nv 1 1 1\n")
    mapfile._model_bounds.clear()

  def tearDown(self):
    self._dir.cleanup()
    mapfile._model_bounds.clear()

  def entities(self):
    return [Entity({"classname": "worldspawn"}),
            Entity({"classname": "misc_model", "model": "models/mapobjects/buildings/hut/hut.obj", "origin": "0 0 0"}),
            Entity({"classname": "misc_model", "model": "models/mapobjects/streets/town/lamp.obj", "origin": "0 0 0"}),
            Entity({"classname": "misc_model", "model": "models/mapobjects/rails/cappy/rail.obj", "origin": "0 0 0"}),
            Entity({"classname": "misc_model", "model": "models/mapobjects/buildings/none/none.obj", "origin": "0 0 0"})]

  def test_a_buildings_keys_are_its_objs_bounds_in_the_renderers_axes(self):
    entities = self.entities()
    mapfile.add_model_bounds(entities, str(self.root))
    self.assertEqual(entities[1].keys["mins"], "-2 -3 0")   # x, z, y of the .obj
    self.assertEqual(entities[1].keys["maxs"], "4 5 6")

  def test_the_streets_and_the_rails_and_a_model_that_is_not_there_have_none(self):
    entities = self.entities()
    mapfile.add_model_bounds(entities, str(self.root))
    for e in (entities[0], entities[2], entities[3], entities[4]):
      self.assertNotIn("mins", e.keys)
      self.assertNotIn("maxs", e.keys)

  def test_a_box_that_is_there_is_kept_and_each_model_is_read_once(self):
    entities = self.entities()
    entities[1].keys["mins"], entities[1].keys["maxs"] = "0 0 0", "1 1 1"
    mapfile.add_model_bounds(entities, str(self.root))
    self.assertEqual(entities[1].keys["maxs"], "1 1 1")
    twin = Entity(dict(self.entities()[1].keys))
    mapfile.add_model_bounds([twin], str(self.root))
    (self.root / "models/mapobjects/buildings/hut/hut.obj").unlink()
    again = Entity(dict(self.entities()[1].keys))
    mapfile.add_model_bounds([again], str(self.root))
    self.assertEqual(again.keys["maxs"], twin.keys["maxs"])

  def test_the_map_is_written_with_them_where_the_folder_is_named(self):
    import os
    path = self.root / "out.map"
    os.environ["MAP_MODEL_ROOT"] = str(self.root)
    try:
      mapfile.write_map(self.entities(), str(path))
    finally:
      del os.environ["MAP_MODEL_ROOT"]
    self.assertIn('"mins" "-2 -3 0"', path.read_text())
    path.unlink()
    mapfile.write_map(self.entities(), str(path))
    self.assertNotIn('"mins"', path.read_text())


if __name__ == "__main__":
  unittest.main()
