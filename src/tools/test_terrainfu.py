import math
import tempfile
import unittest
from fractions import Fraction
from pathlib import Path

import mapfile
import terrainfu
from terrainfu import TerrainError, build_terrain, sky_box, terrain_brushes, terrain_map
from test_brushfu import brush_vertices, cross, dot, parse_planes, sub, volume

try:
  from PIL import Image
except ImportError:
  Image = None

TEXTURE = "quake/city2_6"


def hills(fx, fy):
  """A smooth surface from 0 to 1, with ridges and valleys running every which way."""
  return 0.5 + 0.25 * math.sin(7 * fx + 2 * fy) + 0.25 * math.cos(3 * fx - 5 * fy)


def plane_z(triangle, x, y):
  """The height of the plane through a triangle's corners at (x, y), exactly."""
  a, b, c = triangle
  n = cross(sub(b, a), sub(c, a))
  return Fraction(dot(n, a) - n[0] * x - n[1] * y, n[2])


def contains(triangle, x, y):
  (ax, ay, _), (bx, by, _), (cx, cy, _) = triangle
  edges = ((ax, ay, bx, by), (bx, by, cx, cy), (cx, cy, ax, ay))
  return all((x1 - x0) * (y - y0) - (y1 - y0) * (x - x0) >= 0 for x0, y0, x1, y1 in edges)


class TerrainTest(unittest.TestCase):
  @classmethod
  def setUpClass(cls):
    cls.terrain = build_terrain(hills, (1000, 600), 96, (-40, 200))
    cls.brushes = terrain_brushes(cls.terrain, TEXTURE, 0.5)

  def test_grid_divides_the_size_evenly_about_the_origin(self):
    t = self.terrain
    self.assertEqual((t.xs[0], t.xs[-1], t.ys[0], t.ys[-1]), (-500, 500, -300, 300))
    self.assertEqual((len(t.xs), len(t.ys)), (11, 7))
    self.assertLessEqual(max(b - a for a, b in zip(t.xs, t.xs[1:])) - min(b - a for a, b in zip(t.xs, t.xs[1:])), 1)
    self.assertEqual(t.base, -104)

  def test_each_cell_is_two_integer_prisms(self):
    self.assertEqual(len(self.brushes), 2 * 10 * 6)
    for brush in self.brushes:
      self.assertEqual(len(brush.lines), 5)
      corners = brush_vertices(parse_planes(brush.lines))
      self.assertTrue(all(c.denominator == 1 for p in corners for c in p), brush.lines)
      self.assertEqual({tuple(int(c) for c in p) for p in corners}, set(brush.points))
      self.assertEqual(sorted(p[2] for p in brush.points)[:3], [self.terrain.base] * 3)
      self.assertGreater(volume(brush), 0)

  def test_tops_tile_the_terrain_exactly(self):
    edges, area = {}, 0
    for brush in self.brushes:
      top = brush.points[:3]
      area += cross(sub(top[1], top[0]), sub(top[2], top[0]))[2]
      for k in range(3):
        edge = tuple(sorted((top[k], top[(k + 1) % 3])))
        edges[edge] = edges.get(edge, 0) + 1
    self.assertEqual(area, 2 * 1000 * 600)
    self.assertEqual(sum(1 for n in edges.values() if n == 1), 2 * (10 + 6))
    self.assertEqual(set(edges.values()), {1, 2})

  def test_only_the_tops_are_textured_and_project_straight_down(self):
    for brush in self.brushes:
      self.assertIn(f"{TEXTURE} [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 0.5 0.5", brush.lines[0])
      self.assertTrue(all(mapfile.CAULK in line for line in brush.lines[1:]))

  def test_z_lies_on_the_brushes_tops(self):
    triangles = [brush.points[:3] for brush in self.brushes]
    for x, y in ((-500, -300), (500, 300), (0, 0), (-123, 77), (499, -299), (3.5, -250.25), (-404, 11)):
      top = next(t for t in triangles if contains(t, x, y))
      self.assertAlmostEqual(self.terrain.z(x, y), float(plane_z(top, Fraction(x), Fraction(y))), places=9)
    with self.assertRaises(TerrainError):
      self.terrain.z(501, 0)

  def test_heights_round_the_samples_into_the_range(self):
    t = build_terrain(lambda fx, fy: fx, (200, 100), 50, (10, 50))
    self.assertEqual(t.zs[0], [10, 20, 30, 40, 50])
    self.assertEqual(t.zs[0], t.zs[-1])

  def test_each_cell_folds_along_the_diagonal_nearer_the_surface(self):
    valley = lambda fx, fy: 0.0 if abs(fx - fy) < 1e-9 else 1.0
    self.assertEqual(build_terrain(valley, (100, 100), 100, (0, 100)).flip, [[False]])
    valley = lambda fx, fy: 0.0 if abs(fx + fy - 1) < 1e-9 else 1.0
    self.assertEqual(build_terrain(valley, (100, 100), 100, (0, 100)).flip, [[True]])
    flat = build_terrain(lambda fx, fy: 0.5, (300, 200), 100, (0, 100))
    self.assertEqual(flat.flip, [[False, True, False], [True, False, True]])

  def test_sky_box_encloses_the_terrain(self):
    entities = terrain_map(self.terrain, TEXTURE, 0.5, 1000, 32, [("message", "Hills"), ("fog_far", "4096")])
    self.assertEqual(len(entities), 1)
    world = entities[0]
    self.assertEqual(list(world.keys), ["classname", "message", "fog_far", "block_size"])
    self.assertEqual(world.keys["block_size"], "512")
    walls = world.brushes[len(self.brushes):]
    self.assertEqual(len(walls), 5)
    corners = []
    for lines in walls:
      self.assertTrue(all(mapfile.SKY in line for line in lines))
      corners += mapfile.brush_vertices(mapfile.brush_planes(lines))
    self.assertEqual((min(c[0] for c in corners), max(c[0] for c in corners)), (-532, 532))
    self.assertEqual((min(c[1] for c in corners), max(c[1] for c in corners)), (-332, 332))
    self.assertEqual((min(c[2] for c in corners), max(c[2] for c in corners)), (-104, 1032))
    # each wall stands from the base to the ceiling on its side of the terrain, flush against it
    inner = sorted((min(c[0] for c in cs), max(c[0] for c in cs), min(c[1] for c in cs), max(c[1] for c in cs))
                   for cs in (mapfile.brush_vertices(mapfile.brush_planes(lines)) for lines in walls[1:]))
    self.assertEqual(inner, sorted([(-532, -500, -332, 332), (500, 532, -332, 332),
                                    (-532, 532, -332, -300), (-532, 532, 300, 332)]))
    with self.assertRaises(TerrainError):
      sky_box(self.terrain, 150)

  def test_a_spanned_texture_lies_once_over_the_whole_terrain(self):
    brushes = terrain_brushes(self.terrain, TEXTURE, span=(256, 128))
    for brush in brushes:
      fields = brush.lines[0].split()
      self.assertEqual(fields[15], TEXTURE)
      axes = [float(v) for v in fields[17:21] + fields[23:27]]
      scale = (float(fields[29]), float(fields[30]))
      u = lambda p: (axes[0] * p[0] + axes[1] * p[1] + axes[2] * p[2]) / scale[0] + axes[3]
      v = lambda p: (axes[4] * p[0] + axes[5] * p[1] + axes[6] * p[2]) / scale[1] + axes[7]
      # texel (0, 0) is the north-west corner, and (256, 128) the south-east, as in a heightmap
      self.assertEqual((u((-500, 300, 0)), v((-500, 300, 0))), (0, 0))
      self.assertEqual((u((500, -300, 0)), v((500, -300, 0))), (256, 128))
    with self.assertRaises(TerrainError):
      terrain_brushes(self.terrain, TEXTURE, span=(0, 128))

  def test_a_given_block_size_wins(self):
    world = terrain_map(self.terrain, TEXTURE, 0.5, keys=[("block_size", "1024")])[0]
    self.assertEqual(world.keys["block_size"], "1024")
    self.assertEqual(len(world.brushes), len(self.brushes))

  def test_rejects_bad_parameters(self):
    for size, cell, z_range, base in (((101, 100), 10, (0, 1), None), ((100, 0), 10, (0, 1), None),
                                      ((100, 100), 0, (0, 1), None), ((100, 100), 10, (5, 4), None),
                                      ((100, 100), 10, (0, 1), 0)):
      with self.assertRaises(TerrainError):
        build_terrain(hills, size, cell, z_range, base)
    with self.assertRaises(TerrainError):
      terrain_brushes(self.terrain, TEXTURE, 0)
    with self.assertRaises(TerrainError):
      terrain_brushes(self.terrain, None)
    with self.assertRaises(TerrainError):
      terrain_map(self.terrain, TEXTURE, 0.5, keys=[("classname", "func_group")])

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_main_writes_terrain(self):
    with tempfile.TemporaryDirectory() as d:
      heightmap, path = str(Path(d) / "heights.png"), str(Path(d) / "terrain.map")
      Image.frombytes("L", (4, 4), bytes(range(0, 256, 16))).save(heightmap)
      args = [heightmap, "--size", "256", "256", "--cell", "64", "--z-range", "0", "64", "--texture", TEXTURE]
      self.assertEqual(terrainfu.main(args + ["--sky-box", "512", "--key", "sky", "miramar", "-o", path]), 0)
      entities = mapfile.read_map(path)
      self.assertEqual(len(entities), 1)
      self.assertEqual(entities[0].keys["sky"], "miramar")
      self.assertEqual(len(entities[0].brushes), 32 + 5)
      self.assertEqual(Path(path).read_text().count(TEXTURE), 32)
      self.assertEqual(terrainfu.main(args + ["--base", "0", "-o", path]), 1)
      self.assertEqual(terrainfu.main(args + ["--texture-span", "64", "64", "--texture-scale", "2", "-o", path]), 1)
      self.assertEqual(terrainfu.main(args + ["--texture-span", "64", "64", "-o", path]), 0)
      self.assertIn(f"{TEXTURE} [ 1 0 0 32 ] [ 0 -1 0 32 ] 0 4 4", Path(path).read_text())
      self.assertEqual(terrainfu.main(args + ["--sky-box", "10", "-o", path]), 1)
      self.assertEqual(terrainfu.main([str(Path(d) / "missing.png")] + args[1:] + ["-o", path]), 1)


if __name__ == "__main__":
  unittest.main()
