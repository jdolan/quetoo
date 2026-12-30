"""Tests for blockfu: a town's street blocks, one brush to a block."""

import math
import tempfile
import os
import unittest
from pathlib import Path

try:
  import numpy as np
  from PIL import Image
  import scipy  # noqa: F401
  import blockfu
except ImportError:
  blockfu = None

import mapfile


def mapfile_area(polygon):
  return sum(p[0] * q[1] - q[0] * p[1] for p, q in zip(polygon, polygon[1:] + polygon[:1])) / 2


def ground_map():
  """A flat ground 400 across, its top at 10, under a worldspawn."""
  world = mapfile.Entity({"classname": "worldspawn"})
  world.brushes = [mapfile.box_brush((-200, -200, 0), (200, 200, 10), ["test/ground"] * 6, 1.0)]
  return [world]


def town():
  """A city 300 across, quartered by two streets that cross in its middle, painted at 2 units a pixel."""
  terrain = np.zeros((201, 201, 3), np.uint8)
  terrain[97:104, :, 0] = 255
  terrain[:, 97:104, 0] = 255
  city = np.zeros((201, 201), bool)
  city[25:176, 25:176] = True
  return terrain, city


@unittest.skipUnless(blockfu, "blockfu needs numpy, Pillow and scipy")
class BlockTest(unittest.TestCase):

  def stand(self):
    entities = ground_map()
    terrain, city = town()
    stood = blockfu.build(entities, terrain, city)
    brushes = [b for e in entities if e.classname == "func_wall" for b in e.brushes]
    return entities, stood, [mapfile.brush_vertices(mapfile.brush_planes(b)) for b in brushes]

  def test_each_quarter_between_the_streets_is_one_block(self):
    entities, stood, corners = self.stand()
    self.assertEqual(stood, 4)
    self.assertEqual(len(corners), 4)
    self.assertFalse(entities[0].brushes[1:], "none in the world")
    for c in corners:
      xs, ys, zs = ([p[k] for p in c] for k in range(3))
      self.assertFalse(min(xs) < 6 and max(xs) > -6, "off the street that runs north")
      self.assertFalse(min(ys) < 6 and max(ys) > -6, "off the street that runs east")
      self.assertAlmostEqual(min(zs), 9, places=3)
      self.assertTrue(18 <= max(zs) <= 23)

  def test_a_block_that_bends_is_cut_until_its_outlines_hold_little_else(self):
    rows, cols = np.nonzero(np.pad(np.ones((40, 8), bool), ((0, 0), (0, 32))) |
                            np.pad(np.ones((8, 40), bool), ((32, 0), (0, 0))))
    parts = blockfu.outlines(rows, cols)
    self.assertGreater(len(parts), 1)
    held = sum(abs(blockfu.area(p)) for p in parts)
    self.assertLess(held, len(rows) / blockfu.FILL)
    for p in parts:
      self.assertLessEqual(len(p), blockfu.CORNERS)

  def test_no_outline_holds_water_though_its_block_wraps_a_dock(self):
    wet = np.zeros((60, 60), bool)
    wet[0:40, 20:40] = True
    block = np.zeros((60, 60), bool)
    block[5:55, 5:55] = True
    rows, cols = np.nonzero(block & ~wet)
    self.assertTrue(any(blockfu.covers(wet, p) for p in blockfu.outlines(rows, cols)), "its outline alone holds the dock")
    parts = blockfu.outlines(rows, cols, wet=wet)
    self.assertFalse(any(blockfu.covers(wet, p) for p in parts))
    self.assertGreater(sum(abs(blockfu.area(p)) for p in parts), 0.7 * len(rows), "and the block is still there")

  def test_no_block_stands_in_a_streets_lane_where_its_outline_holds_the_street(self):
    from unittest import mock
    # a street across the city and a lane that runs off it a third of the way up: the block north of the street is a square with a slit,
    # whose hull holds the lane
    terrain = np.zeros((201, 201, 3), np.uint8)
    terrain[98:103, 25:176, 0] = 255
    terrain[55:99, 59:62, 0] = 255
    city = np.zeros((201, 201), bool)
    city[25:176, 25:176] = True

    def stand(**more):
      entities = ground_map()
      stood = blockfu.build(entities, terrain, city, **more)
      brushes = [b for e in entities if e.classname == "func_wall" for b in e.brushes]
      return stood, [mapfile.brush_vertices(mapfile.brush_planes(b)) for b in brushes]

    def reaches_lane(corners, middle_x, y0, y1, clear):
      # the least distance of a block's outline, a convex polygon, from the lane's middle line x = middle_x between y0 and y1
      xs = [p[0] for p in corners]
      ys = [p[1] for p in corners]
      return min(xs) < middle_x + clear - 0.8 and max(xs) > middle_x - clear + 0.8 and min(ys) < y1 and max(ys) > y0

    before, held = stand()
    # the lane's middle line: pixel columns 59 to 61 of 201 over 400 units, x = -200 + 2 c = -82 to -78, its middle -80, running north to y = 90
    self.assertTrue(any(reaches_lane(c, -80.0, 10.0, 80.0, 3.0) for c in held), "the hull stands in the lane")
    with mock.patch.object(blockfu, "LANE_PIXELS", 804):
      after, cut = stand(least=0.0)
    self.assertGreater(after, before)
    self.assertFalse(any(reaches_lane(c, -80.0, 10.0, 80.0, 3.0) for c in cut), "no block reaches the lane")
    # the pieces stand at the one height, and the street across the city is as clear as it was
    tops = {round(max(p[2] for p in c), 3) for c in cut if min(p[1] for p in c) > 4}
    self.assertEqual(len(tops), 1, tops)
    self.assertFalse(any(min(p[1] for p in c) < 4 < max(p[1] for p in c) for c in cut), "none crosses the street")
    # the rest of the block is kept: the pieces hold most of what the hull did
    north = lambda cs: sum(mapfile_area([(p[0], p[1]) for p in c]) for c in cs if min(p[1] for p in c) > 4)
    self.assertGreater(north(cut), 0.9 * north(held))

  def test_the_lane_of_a_main_road_is_wider_than_a_side_roads_and_a_dead_straight_street_is_one_strip(self):
    from unittest import mock
    terrain = np.zeros((201, 201, 3), np.uint8)
    terrain[98:103, :, 0] = 255   # 5 pixels: 10 units wide, 5 from the middle to its edge: a main road
    terrain[:, 59:61, 0] = 255    # 2 pixels, 4 units wide: a side road
    with mock.patch.object(blockfu, "LANE_PIXELS", 804):
      fields = blockfu.lane_fields(terrain, 400.0)
      strips = blockfu.lanes(fields)
      wide = blockfu.lanes(fields, least=4.5)
    clears = {c for _, _, c in strips}
    self.assertEqual(clears, {4.0 + blockfu.LANE_SIMPLE, 3.0 + blockfu.LANE_SIMPLE})
    along = [(a, b) for a, b, c in strips if c > 4.0]
    self.assertTrue(all(abs(a[1] - b[1]) < 1.0 for a, b in along), "the main road runs east")
    self.assertLessEqual(len(along), 3, "a straight street is a few strips, not one to a point of its line")
    self.assertEqual({c for _, _, c in wide}, {4.0 + blockfu.LANE_SIMPLE}, "the side road is too narrow to be cleared")

  def test_the_roads_that_vehicles_drive_are_cleared_as_they_are(self):
    from unittest import mock
    terrain = np.zeros((201, 201, 3), np.uint8)
    terrain[98:103, :, 0] = 255
    ent = Path(tempfile.mkdtemp()) / "_roads.ent"
    ent.write_text("""{
"classname" "path_corner"
"targetname" "r0f0"
"target" "r0f1"
"origin" "-100 0 5"
}
{
"classname" "path_corner"
"targetname" "r0f1"
"target" "r0f2"
"origin" "0 0 5"
}
{
"classname" "path_corner"
"targetname" "r0f2"
"origin" "100 0 5"
}
""")
    with mock.patch.object(blockfu, "LANE_PIXELS", 804):
      strips = blockfu.along(str(ent), blockfu.lane_fields(terrain, 400.0))
    self.assertEqual([(a, b) for a, b, _ in strips], [((-100.0, 0.0), (0.0, 0.0)), ((0.0, 0.0), (100.0, 0.0))])
    self.assertEqual({c for _, _, c in strips}, {4.0 + blockfu.ALONG_PAD})
    with self.assertRaises(blockfu.BlockError):
      blockfu.along(str(ent.parent / "none.ent"), None)

  def test_no_block_stands_within_a_railways_bed_though_no_street_is_painted_there(self):
    terrain = np.zeros((201, 201, 3), np.uint8)
    city = np.zeros((201, 201), bool)
    city[25:176, 25:176] = True
    ent = Path(tempfile.mkdtemp()) / "_rails.ent"
    ent.write_text("""{
"classname" "path_corner"
"targetname" "w0"
"target" "w1"
"origin" "-100 0 5"
}
{
"classname" "path_corner"
"targetname" "w1"
"origin" "100 0 5"
}
""")

    def hulls(entities):
      brushes = [b for e in entities if e.classname == "func_wall" for b in e.brushes]
      return [blockfu.convex([(x, y) for x, y, _ in mapfile.brush_vertices(mapfile.brush_planes(b))]) for b in brushes]

    def holds(hull, point):
      sides = [(q[0] - p[0]) * (point[1] - p[1]) - (q[1] - p[1]) * (point[0] - p[0]) for p, q in zip(hull, hull[1:] + hull[:1])]
      return all(v > 1e-9 for v in sides) or all(v < -1e-9 for v in sides)

    entities = ground_map()
    self.assertEqual(blockfu.build(entities, terrain, city), 1)
    entities = ground_map()
    stood = blockfu.build(entities, terrain, city, rails=str(ent))
    self.assertGreater(stood, 1)
    held = hulls(entities)
    for point in ((0.0, 0.0), (60.0, 6.0), (-60.0, -6.0), (100.0, 0.0), (-100.0, 5.0)):
      self.assertFalse(any(holds(h, point) for h in held), point)
    # the bed is 7 either side, and no more
    self.assertTrue(any(holds(h, (0.0, 8.0)) for h in held))
    with self.assertRaises(blockfu.BlockError):
      blockfu.build(ground_map(), terrain, city, rails=str(ent.parent / "none.ent"))

  def test_the_pieces_of_an_outline_are_convex_outside_the_strip_and_keep_to_the_hull(self):
    square = [(0.0, 0.0), (20.0, 0.0), (20.0, 20.0), (0.0, 20.0)]
    planes = blockfu.strip((10.0, -5.0), (10.0, 10.0), 3.0)
    pieces = blockfu.kept_off(square, blockfu.StripIndex([(planes, (0.0, -10.0, 20.0, 15.0))]))
    self.assertGreaterEqual(len(pieces), 2)
    for piece in pieces:
      self.assertGreater(blockfu.area(piece), 0.0, "counterclockwise")
      for nx, ny, d in planes:
        pass
      self.assertFalse(all(nx * x + ny * y < d - 1e-6 for x, y in piece for nx, ny, d in planes[:1]) and
                       all(all(nx * x + ny * y < d - 1e-6 for nx, ny, d in planes) for x, y in piece))
    # none of their corners lies inside the strip, and together they cover the square but for it
    for piece in pieces:
      for x, y in piece:
        self.assertFalse(all(nx * x + ny * y < d - 1e-6 for nx, ny, d in planes), (x, y))
    total = sum(blockfu.area(p) for p in pieces)
    self.assertAlmostEqual(total, 400.0 - 6.0 * 13.0, delta=0.5)
    # a strip that does not reach it leaves it whole
    far = blockfu.strip((100.0, 0.0), (100.0, 10.0), 3.0)
    self.assertEqual(blockfu.kept_off(square, blockfu.StripIndex([(far, (90.0, -10.0, 110.0, 20.0))])), [square])

  def test_a_landmarks_walls_are_stone_and_its_roof_a_slate_that_stays_in_its_band(self):
    import random
    top = [(x, y, 80.0) for x, y in ((-10, -10), (10, -10), (10, 10), (-10, 10))]
    foot = [(x, y, 0.0) for x, y in ((-10, -10), (10, -10), (10, 10), (-10, 10))]
    ridge = [(x, 0.0, 95.0) for x in (-10.0, 10.0)]
    rng = random.Random(3)
    lines = blockfu.solid(foot + top + ridge, rng)
    stone = [l for l in lines if f" {blockfu.STONE} " in l]
    slate = [l for l in lines if f" {blockfu.terracefu.TEXTURE} " in l]
    self.assertEqual(len(stone) + len(slate), len(lines))
    self.assertEqual(len(stone), 5, "the two ends, the two long walls and the floor, which looks down")
    self.assertEqual(len(slate), 2, "the two faces of the gabled roof")
    # each roof face's texture rows, over the corners that lie in its plane, are within the slate band
    top_row, high = blockfu.terracefu.band("slate")
    corners = np.array(foot + top + ridge)
    for line in slate:
      plane = np.array([[float(c) for c in group.split()] for group in line.split(")")[:3] for group in [group.split("(")[-1]]])
      normal = np.cross(plane[1] - plane[0], plane[2] - plane[0])
      normal /= np.linalg.norm(normal)
      axis = [float(c) for c in line.split("[")[2].split("]")[0].split()]
      scale = float(line.split()[-1])
      on = corners[np.abs((corners - plane[0]) @ normal) < 1e-6]
      rows = on @ np.array(axis[:3]) / scale + axis[3]
      self.assertGreaterEqual(rows.min(), top_row)
      self.assertLessEqual(rows.max(), top_row + high)
    # the draws are as they were: one number of the stream a face
    again = random.Random(3)
    for _ in range(len(lines)):
      again.randrange(blockfu.terracefu.PIXELS)
    self.assertEqual(rng.random(), again.random())

  def test_a_bridges_deck_is_road_above_and_stone_about(self):
    import random
    pts = [(x, y, z) for z in (3.5, 5.0) for x, y in ((-40, -6), (40, -6), (40, 6), (-40, 6))]
    lines = blockfu.solid(pts, random.Random(1), deck=True)
    self.assertEqual([l for l in lines if f" {blockfu.ROAD} " in l].__len__(), 1)
    self.assertEqual([l for l in lines if f" {blockfu.STONE} " in l].__len__(), 5)

  def test_a_sliver_of_an_outline_is_no_piece(self):
    square = [(0.0, 0.0), (20.0, 0.0), (20.0, 20.0), (0.0, 20.0)]
    # a strip whose edge leaves a sliver 1 unit wide, and 20 long, beside the square's side
    planes = blockfu.strip((-10.0, 11.0), (30.0, 11.0), 10.0)
    pieces = blockfu.kept_off(square, blockfu.StripIndex([(planes, (-20.0, -5.0, 40.0, 30.0))]), least=1.0)
    self.assertEqual(len(pieces), 0, "the strip leaves a sliver 1 wide, which is none")

  def test_a_vault_is_one_solid_that_arches_from_its_sides_to_its_middle(self):
    entities = ground_map()
    terrain, city = town()
    mark = {"name": "shed", "at": [80, 80], "angle": 0, "parts": [{"vault": [30, 60], "z": [10, 25]}]}
    blockfu.build(entities, terrain, city, landmarks=[mark])
    shed = [c for c in (mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities
                        if e.classname == "func_wall" for b in e.brushes) if max(p[2] for p in c) > 30]
    self.assertEqual(len(shed), 1)
    corners = shed[0]
    self.assertAlmostEqual(max(p[2] for p in corners), 10 + 25, places=3)
    self.assertAlmostEqual(max(p[2] for p in corners if abs(p[0] - 80) > 14.9), 10 + 10, places=3, msg="its eaves")
    self.assertTrue(all(abs(p[0] - 80) < 1e-3 for p in corners if p[2] > 10 + 24.9), "its ridge is along the middle")

  def test_a_landmark_stands_on_the_ground_and_no_block_stands_on_it(self):
    entities = ground_map()
    terrain, city = town()
    mark = {"name": "tower", "at": [80, 80], "angle": 90, "parts": [
        {"box": [20, 10], "z": [0, 40]}, {"sides": 4, "radius": [8, 0], "z": [40, 60]}]}
    blockfu.build(entities, terrain, city, landmarks=[mark])
    solids = [mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities if e.classname == "func_wall"
              for b in e.brushes]
    tall = [c for c in solids if max(p[2] for p in c) > 30]
    self.assertEqual(len(tall), 2)
    box, spire = sorted(tall, key=lambda c: max(p[2] for p in c))
    self.assertEqual(len(box), 8)
    self.assertEqual(len({tuple(round(v, 3) for v in p) for p in spire}), 5, "a point")
    self.assertAlmostEqual(max(p[2] for p in box), 50, places=3)
    self.assertAlmostEqual(max(p[0] for p in box) - min(p[0] for p in box), 10, places=3, msg="turned")
    for c in solids:
      if c not in tall:
        self.assertFalse(min(p[0] for p in c) < 85 and max(p[0] for p in c) > 75 and
                         min(p[1] for p in c) < 90 and max(p[1] for p in c) > 70, "no block on it")

  def test_a_hidden_block_is_solid_wears_nothing_and_is_on_the_chart(self):
    from terrainfu.chart import block_building
    entities = ground_map()
    terrain, city = town()
    blockfu.build(entities, terrain, city, hide=[(0, 0, 200, 200)])
    brushes = [b for e in entities if e.classname == "func_wall" for b in e.brushes]
    hidden = [b for b in brushes if all(f" {mapfile.CAULK} " in line for line in b)]
    self.assertEqual((len(brushes), len(hidden)), (4, 1))
    self.assertEqual(block_building(hidden[0])[0], "block")

  def test_the_chart_reads_each_block_as_a_building(self):
    from terrainfu.chart import block_building
    brush = blockfu.block([(0, 0), (30, 40), (22, 46), (-8, 6)], 0, 12, __import__("random").Random(1))
    name, x, y, z, yaw, (length, depth) = block_building(brush)
    self.assertEqual(name, "block")
    self.assertAlmostEqual(x, 11, places=2)
    self.assertAlmostEqual(y, 23, places=2)
    self.assertAlmostEqual(length, 50, places=2)
    self.assertAlmostEqual(depth, 10, places=2)

  def test_the_chart_reads_a_round_landmark(self):
    from terrainfu.chart import terrace_building
    mark = {"name": "drum", "at": [0, 0], "parts": [{"sides": 16, "radius": [20, 20], "z": [0, 30]}]}
    brushes, _ = blockfu.landmark(mark, __import__("sceneryfu").Ground(ground_map()), __import__("random").Random(1))
    name, x, y, z, yaw, (length, depth) = terrace_building(brushes[0])
    self.assertEqual(name, "landmark")
    self.assertAlmostEqual(x, 0, places=1)
    self.assertAlmostEqual(length, 40, delta=2)

  def test_a_road_across_water_is_a_deck_above_it(self):
    entities = ground_map()
    terrain, city = town()
    city[:] = False
    terrain[:, 140:160, 2] = 255  # a river, which the street that runs east crosses
    blockfu.build(entities, terrain, city, bridges=True)
    decks = [mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities if e.classname == "func_wall"
             for b in e.brushes]
    self.assertEqual(len(decks), 1)
    xs, ys, zs = ([p[k] for p in decks[0]] for k in range(3))
    self.assertAlmostEqual(min(xs), 79, delta=2)
    self.assertAlmostEqual(max(xs), 119, delta=2)
    self.assertLess(max(ys) - min(ys), 20)
    self.assertAlmostEqual(max(zs), 10 + blockfu.DECK[0], places=3)

  def test_no_block_comes_within_a_vehicles_line_of_a_road_or_the_corner_it_turns_at(self):
    import tempfile
    d = tempfile.TemporaryDirectory()
    self.addCleanup(d.cleanup)
    path = os.path.join(d.name, "roads.ent")
    with open(path, "w") as f:
      f.write('{\n"classname" "path_corner"\n"targetname" "a"\n"target" "b"\n"origin" "-60 0 10"\n}\n'
              '{\n"classname" "path_corner"\n"targetname" "b"\n"target" "c"\n"origin" "0 0 10"\n}\n'
              '{\n"classname" "path_corner"\n"targetname" "c"\n"target" ""\n"origin" "0 60 10"\n}\n')
    fields = type("Fields", (), {"road": lambda self, x, y: 0.0})()
    found = blockfu.along(path, fields)
    sides = [clear for a, b, clear in found if abs(b[0] - a[0]) > 1 or abs(b[1] - a[1]) > 1]
    self.assertEqual(len(sides), 2)
    self.assertTrue(all(clear >= blockfu.DRIVEN for clear in sides))
    squares = [(a, clear) for a, b, clear in found if clear == blockfu.CORNER]
    self.assertEqual(squares, [((0.0, 0.0), blockfu.CORNER)])  # the right angle at b, and neither end of the road

  def test_a_road_that_stops_in_the_water_is_no_bridge(self):
    entities = ground_map()
    terrain, city = town()
    city[:] = False
    terrain[:, 140:160, 2] = 255  # a river that the street east crosses...
    terrain[97:104, 150:, 0] = 0  # ... but which it runs into and ends, as a jetty or a quay the painter drew
    blockfu.build(entities, terrain, city, bridges=True)
    decks = [b for e in entities if e.classname == "func_wall" for b in e.brushes]
    self.assertEqual(len(decks), 0)

  def test_no_deck_is_laid_where_a_landmark_is_the_bridge(self):
    terrain, city = town()
    terrain[:, 60:81, 2] = 255  # a river that the road which runs east crosses, from x -80 to -40
    decks = {}
    for name, parts in (("a road alone", []), ("a landmark on it", [{"box": [60, 30], "z": [9, 12]}])):
      entities = ground_map()
      blockfu.build(entities, terrain, city, landmarks=[{"name": "bridge", "at": [-60, 0], "parts": parts}] if parts
                    else [], bridges=True)
      solids = [mapfile.brush_vertices(mapfile.brush_planes(b)) for e in entities if e.classname == "func_wall"
                for b in e.brushes]
      decks[name] = [c for c in solids if abs(max(p[2] for p in c) - (10 + blockfu.DECK[0])) < 1e-3]
    self.assertEqual(len(decks["a road alone"]), 1)
    self.assertEqual(len(decks["a landmark on it"]), 0)

  def test_the_chart_draws_a_towns_blocks_true_to_size(self):
    from terrainfu.chart import blocks_of
    canvas = type("Canvas", (), {"pixels": 100, "mpp": 1.0, "px": lambda self, x, y: (x + 50, 50 - y)})()
    built = [("block", 0, 0, 0, 0, (20, 10))]
    self.assertAlmostEqual(float(blocks_of(canvas, built, 1.0).sum()), 200, delta=20)
    self.assertAlmostEqual(float(blocks_of(canvas, built).sum()), 200 * 2.2 ** 2, delta=60)

  def test_cutting_corners_only_shrinks(self):
    ring = [(math.cos(a), math.sin(a)) for a in np.linspace(0, 2 * math.pi, 20, endpoint=False)]
    cut = blockfu.fewer(ring, 8, 0)
    self.assertEqual(len(cut), 8)
    self.assertTrue(set(cut) <= set(ring))
    self.assertLess(blockfu.area(cut), blockfu.area(ring))

  def test_the_roofs_are_painted_for_summer_and_winter_with_their_normal_maps(self):
    with tempfile.TemporaryDirectory() as directory:
      blockfu.paint(str(Path(directory) / "roofs.jpg"))
      for name in ("roofs", "roofs_norm", "roofs-winter", "roofs-winter_norm"):
        with Image.open(Path(directory) / f"{name}.jpg") as image:
          self.assertEqual(image.size, (blockfu.PIXELS,) * 2)


if __name__ == "__main__":
  unittest.main()
