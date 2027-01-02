import contextlib
import io
import json
import math
import re
import tempfile
import argparse
import unittest
import unittest.mock
from fractions import Fraction
from pathlib import Path

import mapfile
import terrainfu
import terrainfu.heights
import terrainfu.xcf
from terrainfu.brushes import MAX_BSP_BRUSHES, MAX_BSP_BRUSH_SIDES, WATER_DEEPEST, WATER_TILT, TerrainError, bevels, \
  brush_budget, sliver, \
  build_terrain, sky_box, terrain_brushes, terrain_map, water_brushes
from test_brushfu import brush_vertices, cross, dot, parse_planes, sub, volume

try:
  from PIL import Image
except ImportError:
  Image = None

try:
  import numpy as np
  import scipy  # noqa: F401
  from terrainfu import front, ground, mask, teams, town
except ImportError:
  front = ground = mask = teams = town = None

try:
  import skimage  # noqa: F401
  from terrainfu import chart, grade, roads, streets, terrainmap, water
  from terrainfu.water import WaterSpec
except ImportError:
  chart = grade = roads = streets = terrainmap = water = None

TEXTURE = "quake/city2_6"

# a buildings manifest entry, as sceneryfu.load_manifest reads it
HOUSE = {"name": "house", "model": "models/mapobjects/buildings/house/house.obj", "category": "house",
         "footprint": [10, 8], "height": 6}


def read_image(path):
  """An image read and closed, so that no file is left open."""
  with Image.open(path) as image:
    image.load()
    return image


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


class BrushesTest(unittest.TestCase):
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
    self.assertEqual(len(entities), 2)
    world = entities[0]
    # the info_null that quemap's flood starts from, in the air over the middle, under the ceiling
    self.assertEqual(entities[1].keys, {"classname": "info_null",
                                        "origin": f"0 0 {(self.terrain.bounds()[1] + 1000) // 2}"})
    self.assertEqual(len(terrain_map(self.terrain, TEXTURE, 0.5)), 1)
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
      args = ["brushes", heightmap, "--size", "256", "256", "--cell", "64", "--z-range", "0", "64", "--texture", TEXTURE]
      self.assertEqual(terrainfu.main(args + ["--sky-box", "512", "--key", "sky", "miramar", "-o", path]), 0)
      entities = mapfile.read_map(path)
      self.assertEqual([e.classname for e in entities], ["worldspawn", "info_null"])
      self.assertEqual(entities[0].keys["sky"], "miramar")
      self.assertEqual(len(entities[0].brushes), 32 + 5)
      self.assertEqual(Path(path).read_text().count(TEXTURE), 32)
      self.assertEqual(terrainfu.main(args + ["--base", "0", "-o", path]), 1)
      self.assertEqual(terrainfu.main(args + ["--texture-span", "64", "64", "--texture-scale", "2", "-o", path]), 1)
      self.assertEqual(terrainfu.main(args + ["--texture-span", "64", "64", "-o", path]), 0)
      self.assertIn(f"{TEXTURE} [ 1 0 0 32 ] [ 0 -1 0 32 ] 0 4 4", Path(path).read_text())
      self.assertEqual(terrainfu.main(args + ["--sky-box", "10", "-o", path]), 1)
      self.assertEqual(terrainfu.main(["brushes", str(Path(d) / "missing.png")] + args[2:] + ["-o", path]), 1)


NUMBER = r"(-?\d+(?:\.\d+)?)"
POINT = r"\(\s*" + r"\s+".join([NUMBER] * 3) + r"\s*\)"
WATER_FACE = re.compile(r"\s*".join([POINT] * 3))


def water_planes(lines):
  """The exact planes of a water brush's face lines, whose points are decimals."""
  planes = []
  for line in lines:
    v = [Fraction(c) for c in WATER_FACE.match(line).groups()]
    a, b, c = tuple(v[0:3]), tuple(v[3:6]), tuple(v[6:9])
    n = cross(sub(c, a), sub(b, a))
    planes.append((n, dot(n, a)))
  return planes


def tilt(fx, fy):
  return 0.2 + 0.3 * fx


def ripple(fx, fy):
  return 0.2 + 0.5 * fx + 0.04 * math.sin(30 * fx)


def pond_at(c, r):
  return (c - 50) ** 2 + (r - 30) ** 2 <= 100


def river_at(c, r):
  return 27 <= r <= 31


def gentle(fx, fy):
  return 0.2 + 0.1 * fx


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class WaterTest(unittest.TestCase):
  """Rivers and ponds on a 1000 by 600 terrain, from terrain maps of 101 by 61 pixels, 10 m apart."""

  @classmethod
  def setUpClass(cls):
    cls.dir = tempfile.TemporaryDirectory()
    # a pond on a slope that rises 60 m across the terrain, and a river along it, west to east, over ground that
    # rises 100 m and ripples, so that its banks fall and rise
    cls.pond = cls.build(tilt, pond_at)
    cls.river = cls.build(ripple, river_at)
    # the same river on ground that falls gently west, so that its banks stand a little above its water
    cls.stream = cls.build(gentle, river_at)

  @classmethod
  def tearDownClass(cls):
    cls.dir.cleanup()

  @classmethod
  def blue(cls, wet):
    return np.array([[1.0 if wet(c, r) else 0.0 for c in range(101)] for r in range(61)])

  @classmethod
  def build(cls, height, wet, **kwargs):
    return build_terrain(height, (1000, 600), 96, (0, 200), None, WaterSpec(cls.blue(wet), **kwargs))

  def water(self, terrain):
    return water_brushes(terrain, "aces/water")

  def columns(self, terrain):
    """Each water brush, with its exact planes and corners."""
    columns = []
    for brush in self.water(terrain):
      planes = water_planes(brush.lines)
      columns.append((brush, planes, brush_vertices(planes)))
    return columns

  def test_a_pond_comes_out_flat(self):
    plan = self.pond.plan
    self.assertEqual(len(plan.bodies), 1)
    body = plan.bodies[0]
    self.assertFalse(body.river)
    self.assertEqual(body.low, body.high)
    # the water is below every bank, though the ground inside slopes 12 m across the pond
    for angle in range(0, 360, 15):
      x, y = 105 * math.cos(math.radians(angle)), 105 * math.sin(math.radians(angle))
      self.assertGreater(tilt((x + 500) / 1000, (y + 300) / 600) * 200, body.low, (x, y))
    self.assertGreater(tilt(0.6, 0.5) * 200 - tilt(0.4, 0.5) * 200, 11)
    # and every top whose corners are all wet is level at it, its banks being level; a top over a dry corner
    # tilts toward that bank, to put the shore on the painted edge, by no more than WATER_TILT
    columns, level = self.columns(self.pond), 0
    self.assertGreater(len(columns), 20)
    for brush, planes, _ in columns:
      (n, d), corners = planes[0], self.bottom(brush)
      heights = [(d - n[0] * x - n[1] * y) / n[2] for x, y, _ in corners]
      if all((x, y) in self.pond.wet for x, y, _ in corners):
        self.assertEqual((n[0], n[1], d / n[2]), (0, 0, body.low))
        level += 1
      self.assertTrue(all(abs(h - body.low) <= WATER_TILT for h in heights), heights)
    self.assertGreater(level, 20)

  def bottom(self, brush):
    groups = [Fraction(c) for c in WATER_FACE.match(brush.lines[1]).groups()]
    return [tuple(groups[k:k + 3]) for k in (0, 3, 6)]

  def test_a_ponds_water_is_as_deep_as_its_bed(self):
    body = self.pond.plan.bodies[0]
    # away from its shores, the bed lies a pond's depth below the water where the blue is densest, and the
    # water fills it; at a shore, the bed lies as deep as puts the shore on the painted edge, within reason
    self.assertEqual(body.depth, 10)
    self.assertEqual(self.pond.z(0, 0), body.low - 10)
    depths = []
    for brush in self.water(self.pond):
      columns = {}
      for x, y, z in brush.points:
        columns.setdefault((x, y), []).append(z)
      depths += [max(zs) - min(zs) for zs in columns.values()]
    self.assertLessEqual(max(depths), WATER_DEEPEST)
    self.assertEqual(min(depths), 0)

  def test_depths_are_set_by_the_options(self):
    deeper = self.build(tilt, pond_at, pond_depth=6)
    self.assertLessEqual(abs(deeper.z(0, 0) - (deeper.plan.bodies[0].low - 6)), 0.5)

  def test_a_slopes_river_never_rises_downstream(self):
    plan = self.river.plan
    body = plan.bodies[0]
    self.assertTrue(body.river)
    self.assertEqual(body.depth, 3)
    # the ground is lowest at the west end, where the mouth is, and everything east of a point is upstream of it
    self.assertLess(body.mouth[0], -400)
    levels = [plan.level_at(x, 0) for x in range(-495, 495, 10)]
    self.assertEqual(levels, sorted(levels))
    self.assertGreaterEqual(len(set(levels)), 20)
    self.assertEqual((body.low, body.high), (min(levels), max(levels)))
    # in whole quarters, which keep quemap from taking two water triangles' planes for one
    self.assertTrue(all(4 * v == int(4 * v) for v in levels))

  def test_the_water_stays_below_the_banks(self):
    plan = self.river.plan
    for x in range(-495, 495, 10):
      bank = min(ripple((x + 500) / 1000, (y + 300) / 600) * 200 for y in (-45, 45))
      self.assertLess(plan.level_at(x, 0), bank, x)

  def test_the_carve_leaves_the_land_where_there_is_no_water(self):
    plain = build_terrain(ripple, (1000, 600), 96, (0, 200))
    self.assertEqual(self.river.zs, plain.zs)
    self.assertEqual(self.river.flip, plain.flip)
    # inside a refined cell, a vertex away from the water is the land's height there, rounded
    uncarved = 0
    for child in self.river.children.values():
      for n, y in enumerate(child.ys[1:-1], 1):
        for m, x in enumerate(child.xs[1:-1], 1):
          if self.river.plan.bed_at(x, y) == math.inf:
            self.assertLessEqual(abs(child.zs[n][m] - ripple((x + 500) / 1000, (y + 300) / 600) * 200), 0.5)
            uncarved += 1
    self.assertGreater(uncarved, 0)
    self.assertEqual(self.river.bounds()[1], plain.bounds()[1])
    self.assertLess(self.river.bounds()[0], plain.bounds()[0])

  def test_refined_cells_stitch_to_the_coarse_ones_without_a_crack(self):
    for terrain in (self.pond, self.river):
      cells = set(terrain.children)
      self.assertGreater(len(cells), 0)
      self.assertLess(len(cells), (len(terrain.xs) - 1) * (len(terrain.ys) - 1))
      xs, ys = terrain.xs, terrain.ys
      checked = fractions = 0
      for (i, j), child in terrain.children.items():
        # each side that borders a coarse cell, as the coarse cell's triangles see it
        sides = []
        if i > 0 and (i - 1, j) not in cells:
          sides.append(((i - 1, j), [(xs[i], y) for y in child.ys]))
        if i < len(xs) - 2 and (i + 1, j) not in cells:
          sides.append(((i + 1, j), [(xs[i + 1], y) for y in child.ys]))
        if j > 0 and (i, j - 1) not in cells:
          sides.append(((i, j - 1), [(x, ys[j]) for x in child.xs]))
        if j < len(ys) - 2 and (i, j + 1) not in cells:
          sides.append(((i, j + 1), [(x, ys[j + 1]) for x in child.xs]))
        for neighbour, line in sides:
          for x, y in line:
            m, n = child.xs.index(x), child.ys.index(y)
            z = child.zs[n][m]
            triangle = next(t for t in terrain.cell_triangles(*neighbour) if contains(t, x, y))
            self.assertEqual(z, plane_z(triangle, Fraction(x), Fraction(y)), (i, j, x, y))
            checked += 1
            fractions += Fraction(z).denominator != 1
      self.assertGreater(checked, 0)
      self.assertGreater(fractions, 0)

  def test_the_tops_still_tile_the_terrain_exactly(self):
    for terrain in (self.pond, self.river):
      area = sum(cross(sub(b, a), sub(c, a))[2] for a, b, c in terrain.triangles())
      self.assertEqual(area, 2 * 1000 * 600)
      self.assertEqual(len(terrain_brushes(terrain, TEXTURE, 0.5)), len(list(terrain.triangles())))

  def test_z_lies_on_the_refined_triangles(self):
    triangles = list(self.river.triangles())
    for x, y in ((0, 0), (-123, 7), (211.5, -31.25), (-404, 11), (303, 45)):
      top = next(t for t in triangles if contains(t, x, y))
      self.assertAlmostEqual(self.river.z(x, y), float(plane_z(top, Fraction(x), Fraction(y))), places=6)

  def test_columns_are_convex_and_sit_on_their_triangles(self):
    for terrain in (self.pond, self.river):
      plan = terrain.plan
      # the terrain's triangles as its brushes write them, whose seam heights are decimals
      known = set()
      for brush in terrain_brushes(terrain, TEXTURE, 0.5):
        groups = [Fraction(c) for c in WATER_FACE.match(brush.lines[0]).groups()]
        known.add(frozenset(tuple(groups[k:k + 3]) for k in (0, 3, 6)))
      columns = self.columns(terrain)
      self.assertGreater(len(columns), 20)
      for brush, planes, corners in columns:
        self.assertTrue(all("aces/water " in line for line in brush.lines))
        self.assertEqual(corners, {tuple(Fraction(c) for c in p) for p in brush.points})
        # every face is a polygon, which quemap does not clip away as it would a sliver
        for n, d in planes:
          on = [c for c in corners if dot(n, c) == d]
          self.assertTrue(any(cross(sub(q, on[0]), sub(r, on[0])) != (0, 0, 0) for q in on for r in on), brush.lines)
        # the bottom is a terrain triangle, and the top faces up through the water's height over its corners
        groups = [Fraction(c) for c in WATER_FACE.match(brush.lines[1]).groups()]
        triangle = [tuple(groups[k:k + 3]) for k in (0, 3, 6)]
        self.assertIn(frozenset(triangle), known)
        top, bottom = planes[0], planes[1]
        self.assertGreater(top[0][2], 0)
        for x, y, z in triangle:
          w = (top[1] - top[0][0] * x - top[0][1] * y) / top[0][2]
          level = Fraction(plan.level_at(x, y))
          if (x, y) in terrain.pins:
            # a pin's water lies on the water's edge over the larger leaf, whose corners' heights it is between
            (a, b, t) = terrain.pins[(x, y)]
            self.assertEqual(w, terrain.water[a] + (terrain.water[b] - terrain.water[a]) * t)
          elif (x, y) in terrain.wet:
            self.assertEqual(w, level)
          else:
            # a dry corner's water lies no higher than its ground, and within WATER_TILT of the water's height,
            # unless its ground lies lower than that
            self.assertLessEqual(w, z)
            self.assertTrue(abs(w - level) <= WATER_TILT or w == Fraction(math.floor(4 * z), 4), (w, level, z))
        # every corner is on the top or the bottom, which meet at the shoreline, and the sides are vertical,
        # standing on the triangle's edges
        self.assertTrue(all(dot(top[0], c) == top[1] or dot(bottom[0], c) == bottom[1] for c in corners))
        self.assertTrue(all(dot(top[0], c) <= top[1] for c in corners))
        edges = {frozenset(((a[0], a[1]), (b[0], b[1]))) for a, b in zip(triangle, triangle[1:] + triangle[:1])}
        for line, (n, _) in zip(brush.lines[2:], planes[2:]):
          self.assertEqual(n[2], 0)
          groups = [Fraction(c) for c in WATER_FACE.match(line).groups()]
          self.assertIn(frozenset((tuple(groups[0:2]), tuple(groups[3:5]))), edges)
        self.assertLessEqual(len(planes), 5)

  def test_adjacent_columns_share_their_top_edges_exactly(self):
    for terrain in (self.pond, self.river):
      x0, x1, y0, y1 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1]
      # the edge of the water's surface over each triangle edge that a column stands on, from each side
      edges = {}
      for brush, planes, corners in self.columns(terrain):
        (tn, td) = planes[0]
        top = {c for c in corners if dot(tn, c) == td}
        for line, (n, d) in zip(brush.lines[2:], planes[2:]):
          groups = [Fraction(c) for c in WATER_FACE.match(line).groups()]
          edge = frozenset((tuple(groups[0:2]), tuple(groups[3:5])))
          edges.setdefault(edge, []).append(frozenset(c for c in top if dot(n, c) == d))
      self.assertGreater(len(edges), 20)
      for edge, sides in edges.items():
        border = any(all(p[0] == v for p in edge) for v in (x0, x1)) or \
          any(all(p[1] == v for p in edge) for v in (y0, y1))
        # no water stands against a cell without it, and the surface goes on unbroken over every inner edge
        self.assertEqual(len(sides), 1 if border else 2, edge)
        self.assertEqual(len(sides[0]), 2)
        self.assertEqual(sides[0], sides[-1])

  def test_the_shore_lands_on_the_painted_edge(self):
    # the stream is painted from row 27 to row 31, so its edges, where the blue is a half, lie at y = 35 and -15
    crossings = []
    for child in self.stream.children.values():
      for triangle in child.triangles():
        depth = [self.stream.water[p[:2]] - p[2] for p in triangle]
        for a, b, da, db in zip(triangle, triangle[1:] + triangle[:1], depth, depth[1:] + depth[:1]):
          if (da > 0) != (db > 0) and da != db:
            crossings.append(a[1] + da / (da - db) * (b[1] - a[1]))
    self.assertGreater(len(crossings), 40)
    self.assertLessEqual(max(min(abs(y - 35), abs(y + 15)) for y in crossings), 1)
    # and the water stands all along it, to within two metres of its edges
    triangles = list(self.stream.triangles())
    for x in range(-495, 496, 5):
      for y in (-13, 10, 33):
        self.assertGreater(self.depth_at(self.stream, triangles, x, y), 0, (x, y))

  def depth_at(self, terrain, triangles, x, y):
    """The water's depth at (x, y), over the triangle there."""
    for triangle in triangles:
      if contains(triangle, x, y):
        (ax, ay, _), (bx, by, _), (cx, cy, _) = triangle
        area = (bx - ax) * (cy - ay) - (cx - ax) * (by - ay)
        u = Fraction((x - ax) * (cy - ay) - (cx - ax) * (y - ay), area)
        v = Fraction((bx - ax) * (y - ay) - (x - ax) * (by - ay), area)
        d = [terrain.water[p[:2]] - p[2] for p in triangle]
        return d[0] + u * (d[1] - d[0]) + v * (d[2] - d[0])
    raise AssertionError((x, y))

  def test_vertices_move_onto_the_rivers_middle(self):
    moved = [(child, (m, n), p) for child in self.stream.children.values() for (m, n), p in child.moved.items()]
    self.assertGreater(len(moved), 20)
    edges = (self.stream.xs[0], self.stream.xs[-1])
    for child, (m, n), (x, y) in moved:
      grid = (child.xs[m], child.ys[n])
      # onto the middle, row 29, which the blue puts at y = 10, to a whole unit and a metre, and not so far that
      # the cells about it lose their shape
      self.assertLessEqual(abs(y - 10), 1)
      self.assertEqual((type(x), type(y)), (int, int))
      self.assertLess(math.hypot(x - grid[0], y - grid[1]), 0.55 * 25)
      self.assertNotIn(grid, self.stream.seams)
      if grid[0] in edges:
        self.assertEqual(x, grid[0])
    for child in self.stream.children.values():
      for triangle in child.triangles():
        self.assertFalse(sliver(triangle), triangle)

  def test_a_sloping_river_has_no_gaps(self):
    columns = self.columns(self.river)
    height = lambda plane, x, y: (plane[1] - plane[0][0] * x - plane[0][1] * y) / plane[0][2]
    for x in range(-495, 496, 5):
      for y in (-5, 10, 25):
        # each point along the river is under water, and where it lies on an edge, the columns either side of it
        # agree on the water's height there
        over = []
        for brush, planes, _ in columns:
          groups = [Fraction(c) for c in WATER_FACE.match(brush.lines[1]).groups()]
          if contains([tuple(groups[k:k + 3]) for k in (0, 3, 6)], x, y):
            over.append((height(planes[0], x, y), height(planes[0], x, y) - height(planes[1], x, y)))
        self.assertGreaterEqual(len(over), 1, (x, y))
        self.assertEqual(len(set(over)), 1, (x, y))
        self.assertGreater(over[0][1], 0, (x, y))
    self.assertGreater(sum(planes[0][0][:2] != (0, 0) for _, planes, _ in columns), 20)

  def test_the_limits_hold(self):
    for terrain in (self.pond, self.river):
      brushes = terrain_brushes(terrain, TEXTURE, 0.5) + self.water(terrain)
      self.assertLessEqual(len(brushes), 0x8000)
      self.assertLessEqual(sum(len(b.lines) + bevels(b.lines) for b in brushes), 0x40000)

  def test_bevels_are_the_axial_planes_a_brush_lacks(self):
    box = mapfile.box_brush((0, 0, 0), (8, 8, 8), (TEXTURE,) * 6, 1)
    self.assertEqual(bevels(box), 0)
    # a prism under a sloped triangle has its bottom, two axial sides and a diagonal one
    prism = terrain_brushes(build_terrain(lambda fx, fy: fx, (200, 100), 100, (0, 100)), TEXTURE, 0.5)[0]
    self.assertEqual(bevels(prism.lines), 3)
    # a column of a river has a sloped top and bottom, and stands on fewer sides where it is a wedge
    self.assertTrue(all(bevels(b.lines) >= 4 for b in self.water(self.river) if len(b.lines) == 5
                        and water_planes(b.lines)[0][0][:2] != (0, 0) and water_planes(b.lines)[1][0][:2] != (0, 0)))

  def test_too_many_brushes_are_refused(self):
    prism = terrain_brushes(build_terrain(lambda fx, fy: fx, (200, 100), 100, (0, 100)), TEXTURE, 0.5)[0].lines
    # each prism is five faces and three bevels, eight sides, so the sides hold a full set of brushes: the brush
    # limit is the one reached first
    self.assertGreaterEqual(MAX_BSP_BRUSH_SIDES, MAX_BSP_BRUSHES * 8)
    brush_budget([prism] * MAX_BSP_BRUSHES)
    with self.assertRaises(TerrainError):
      brush_budget([prism] * (MAX_BSP_BRUSHES + 1))
    # within the brush limit, but over the sides: about eighteen sides a brush, more than the limit holds
    tripled = prism * 3
    with self.assertRaises(TerrainError):
      brush_budget([tripled] * (MAX_BSP_BRUSHES - 1) + [prism])

  def test_rejects_bad_water(self):
    for kwargs in ({"river_depth": 0}, {"pond_depth": -1}, {"freeboard": 0}, {"threshold": 1}):
      with self.assertRaises(TerrainError, msg=kwargs):
        self.build(tilt, pond_at, **kwargs)
    for refine, margin in ((0, 1), (4, -1), (200, 1)):
      with self.assertRaises(TerrainError):
        build_terrain(tilt, (1000, 600), 96, (0, 200), None, WaterSpec(self.blue(pond_at)), refine, margin)
    with self.assertRaises(TerrainError):
      water_brushes(self.pond, "")
    with self.assertRaises(TerrainError):
      water_brushes(self.pond, "aces/water", 0)
    with self.assertRaises(TerrainError):
      water_brushes(build_terrain(tilt, (1000, 600), 96, (0, 200)), "aces/water")
    with self.assertRaises(TerrainError):
      build_terrain(tilt, (1000, 600), 96, (0, 200), None, WaterSpec(np.ones((61, 101))))

  def run_main(self, d, *extra, name="out.map"):
    heightmap, path = str(Path(d) / "heights.png"), str(Path(d) / name)
    Image.frombytes("L", (4, 4), bytes(range(0, 256, 16))).save(heightmap)
    args = ["brushes", heightmap, "--size", "256", "256", "--cell", "64", "--z-range", "0", "64", "--texture", TEXTURE,
            "--sky-box", "512", "-o", path]
    with contextlib.redirect_stderr(io.StringIO()):
      return terrainfu.main(args + list(extra)), path

  def stripe(self, d, name="water.png"):
    image = Image.new("RGB", (16, 16), (255, 255, 0))
    for row in range(6, 10):
      for column in range(16):
        image.putpixel((column, row), (255, 0, 255))
    path = str(Path(d) / name)
    image.save(path)
    return path

  def test_no_water_without_water(self):
    with tempfile.TemporaryDirectory() as d:
      code, path = self.run_main(d)
      self.assertEqual(code, 0)
      self.assertNotIn("aces/water", Path(path).read_text())

  def test_a_map_with_no_water_in_its_image_is_the_map_without_water(self):
    with tempfile.TemporaryDirectory() as d:
      code, without = self.run_main(d)
      image = str(Path(d) / "dry.png")
      Image.new("RGB", (16, 16), (255, 255, 0)).save(image)
      code, with_ = self.run_main(d, "--water", image, "--water-texture", "aces/water", name="dry.map")
      self.assertEqual(code, 0)
      self.assertEqual(Path(with_).read_text(), Path(without).read_text())

  def test_water_replaces_cells_and_follows_the_terrain(self):
    with tempfile.TemporaryDirectory() as d:
      code, without = self.run_main(d)
      code, with_ = self.run_main(d, "--water", self.stripe(d), "--water-texture", "aces/water", "--water-refine", "2",
                                  "--water-margin", "0", "--water-max-below", "100", name="water.map")
      self.assertEqual(code, 0)
      before, after = mapfile.read_map(without)[0], mapfile.read_map(with_)[0]
      self.assertEqual(after.keys, before.keys)
      water = [brush for brush in after.brushes if all("aces/water" in line for line in brush)]
      self.assertGreater(len(water), 0)
      # the water comes last, after the sky box, so that the sky box is where it was
      self.assertEqual(after.brushes[-len(water):], water)
      self.assertEqual(after.brushes[len(after.brushes) - len(water) - 5:len(after.brushes) - len(water)],
                       before.brushes[-5:])
      self.assertGreater(len(after.brushes) - len(water), len(before.brushes) - 5)

  def test_water_options_need_each_other_and_sense(self):
    with tempfile.TemporaryDirectory() as d:
      image = self.stripe(d)
      self.assertEqual(self.run_main(d, "--water", image)[0], 1)
      self.assertEqual(self.run_main(d, "--water-texture", "aces/water")[0], 1)
      for bad in (["--water-river-depth", "0"], ["--water-pond-depth", "0"], ["--water-freeboard", "0"],
                  ["--water-threshold", "1"], ["--water-refine", "0"], ["--water-margin", "-1"]):
        self.assertEqual(self.run_main(d, "--water", image, "--water-texture", "aces/water", *bad)[0], 1, bad)
      # the water is no longer stepped
      with self.assertRaises(SystemExit):
        self.run_main(d, "--water", image, "--water-texture", "aces/water", "--water-step", "4")
      self.assertEqual(self.run_main(d, "--water", str(Path(d) / "missing.png"), "--water-texture", "aces/water")[0], 1)
      self.assertEqual(self.run_main(d, "--water", image, "--water-texture", "aces/water", "--water-refine", "2",
                                     "--water-max-below", "100")[0], 0)
      # the stripe lies across a steep slope, which its bed cuts 51 under the bank on the high side
      self.assertEqual(self.run_main(d, "--water", image, "--water-texture", "aces/water", "--water-refine", "2")[0], 1)


def watertight(test, terrain):
  """Fails unless the terrain's tops meet with no crack: at the middle of every edge of every triangle, each
  triangle that holds the point lies on one height there, exactly."""
  triangles = list(terrain.triangles())
  cell = 64
  buckets = {}
  for k, t in enumerate(triangles):
    x0, x1 = min(p[0] for p in t), max(p[0] for p in t)
    y0, y1 = min(p[1] for p in t), max(p[1] for p in t)
    for i in range(math.floor(x0 / cell), math.floor(x1 / cell) + 1):
      for j in range(math.floor(y0 / cell), math.floor(y1 / cell) + 1):
        buckets.setdefault((i, j), []).append(k)
  checked = 0
  for t in triangles:
    for a, b in zip(t, t[1:] + t[:1]):
      x, y = Fraction(a[0] + b[0], 2), Fraction(a[1] + b[1], 2)
      near = buckets.get((math.floor(x / cell), math.floor(y / cell)), ())
      heights = {plane_z(triangles[k], x, y) for k in near if contains(triangles[k], x, y)}
      test.assertEqual(len(heights), 1, (x, y, heights))
      checked += 1
  test.assertGreater(checked, 0)


def bump(fx, fy):
  """Flat ground, with a round hill in the middle."""
  return 0.5 + 0.4 * math.exp(-((fx - 0.5) ** 2 + (fy - 0.5) ** 2) / 0.005)


class QuadtreeTest(unittest.TestCase):
  """A terrain laid as quadtrees to a tolerance: a bump in flat ground, and hills."""

  @classmethod
  def setUpClass(cls):
    cls.bumped = build_terrain(bump, (1024, 1024), 256, (0, 200), tolerance=2, finest=16)
    cls.hilly = build_terrain(hills, (1000, 600), 96, (-40, 200), tolerance=1, finest=12)

  def sizes(self, terrain):
    sizes = {}
    for leaves in terrain.quads.values():
      for leaf in leaves:
        sizes[leaf.xs[1] - leaf.xs[0]] = sizes.get(leaf.xs[1] - leaf.xs[0], 0) + 1
    return sizes

  def test_flat_ground_is_one_leaf_a_cell(self):
    flat = build_terrain(lambda fx, fy: 0.5, (1024, 1024), 256, (0, 200), tolerance=2, finest=16)
    self.assertEqual(self.sizes(flat), {256: 16})
    self.assertEqual(len(terrain_brushes(flat, TEXTURE, 0.5)), 2 * 16)

  def test_leaves_halve_only_where_the_ground_changes(self):
    sizes = self.sizes(self.bumped)
    self.assertEqual(max(sizes), 256)
    self.assertEqual(min(sizes), 16)
    # the bump is in the middle: the finest leaves are near it, and the cells at the corners are whole
    for leaves in self.bumped.quads.values():
      for leaf in leaves:
        middle = ((leaf.xs[0] + leaf.xs[1]) / 2, (leaf.ys[0] + leaf.ys[1]) / 2)
        if leaf.xs[1] - leaf.xs[0] == 16:
          self.assertLess(math.hypot(*middle), 300, middle)
    for corner in ((-384, -384), (384, 384), (-384, 384), (384, -384)):
      self.assertIn(256, {leaf.xs[1] - leaf.xs[0] for leaf in self.bumped.quads[(0 if corner[0] < 0 else 3,
                                                                                    0 if corner[1] < 0 else 3)]})

  def test_the_ground_is_within_the_tolerance_of_the_heightmap(self):
    # within the tolerance, and the half a unit that rounding a vertex's height may add
    for terrain, height, z_range, tolerance in ((self.bumped, bump, (0, 200), 2), (self.hilly, hills, (-40, 200), 1)):
      x0, x1, y0, y1 = terrain.xs[0], terrain.xs[-1], terrain.ys[0], terrain.ys[-1]
      lo, hi = z_range
      worst = 0
      for x in range(x0, x1 + 1, 7):
        for y in range(y0, y1 + 1, 7):
          land = lo + (hi - lo) * height((x - x0) / (x1 - x0), (y - y0) / (y1 - y0))
          worst = max(worst, abs(terrain.z(x, y) - land))
      self.assertLessEqual(worst, tolerance + 0.5)

  def test_leaves_of_different_sizes_meet_without_a_crack(self):
    for terrain in (self.bumped, self.hilly):
      watertight(self, terrain)
      self.assertGreater(len(self.sizes(terrain)), 1)

  def test_the_tops_tile_the_terrain_exactly(self):
    for terrain, area in ((self.bumped, 1024 * 1024), (self.hilly, 1000 * 600)):
      self.assertEqual(sum(cross(sub(b, a), sub(c, a))[2] for a, b, c in terrain.triangles()), 2 * area)

  def test_every_leaf_is_two_sound_prisms(self):
    brushes = terrain_brushes(self.hilly, TEXTURE, 0.5)
    self.assertEqual(len(brushes), 2 * sum(self.sizes(self.hilly).values()))
    fractions = 0
    for brush in brushes:
      self.assertEqual(len(brush.lines), 5)
      self.assertGreater(volume(brush), 0)
      # a vertex on a larger leaf's edge lies on it exactly, though not on a whole unit
      fractions += any(isinstance(p[2], Fraction) for p in brush.points)
    self.assertGreater(fractions, 0)

  def test_finer_tolerance_lays_more_leaves(self):
    coarse = build_terrain(hills, (1000, 600), 96, (-40, 200), tolerance=4, finest=12)
    self.assertLess(sum(self.sizes(coarse).values()), sum(self.sizes(self.hilly).values()))

  def test_rejects_bad_parameters(self):
    for tolerance, finest in ((0, 12), (-1, 12), (1, 1), (1, 200)):
      with self.assertRaises(TerrainError, msg=(tolerance, finest)):
        build_terrain(hills, (1000, 600), 96, (-40, 200), tolerance=tolerance, finest=finest)

  @staticmethod
  def groove(fx, fy):
    """Ground 100 up with a railway's bed along y = 16, between two lattice lines: 4 down, 12 across, its sides sloping back to the ground."""
    d = abs(fy * 1024 - 512 - 16)
    z = 96.0 if d <= 6 else 96.0 + 0.667 * (d - 6) if d < 12 else 100.0
    return min(z, 100.0) / 200.0

  @staticmethod
  def surface(terrain, x, y):
    """The height of the laid ground at a point: the triangle that holds it, interpolated."""
    for a, b, c in terrain.triangles():
      det = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
      if det == 0:
        continue
      u = ((b[1] - c[1]) * (x - c[0]) + (c[0] - b[0]) * (y - c[1])) / det
      v = ((c[1] - a[1]) * (x - c[0]) + (a[0] - c[0]) * (y - c[1])) / det
      if min(u, v, 1 - u - v) >= -1e-9:
        return float(u * a[2] + v * b[2] + (1 - u - v) * c[2])
    raise AssertionError("no triangle holds the point")

  def test_a_zone_that_asks_for_it_halves_to_a_finer_leaf_than_the_shore_so_that_the_brushes_carry_a_graded_bed(self):
    plain = build_terrain(self.groove, (1024, 1024), 256, (0, 200), tolerance=6, finest=32, shore=32)
    zones = [(-300.0 + 20.0 * k - 30.0, -14.0, -300.0 + 20.0 * k + 30.0, 46.0, 0.5) for k in range(31)]
    fine = build_terrain(self.groove, (1024, 1024), 256, (0, 200), tolerance=6, finest=32, shore=32, zones=zones, zone_finest=8)
    # a groove that is less than the tolerance deep is not carried at all, and is, with the zone
    self.assertGreater(self.surface(plain, 0.0, 16.0), 98.0)
    self.assertLess(abs(self.surface(fine, 0.0, 16.0) - 96.0), 1.6)
    self.assertLess(abs(self.surface(fine, 100.0, 16.0) - 96.0), 1.6)
    self.assertEqual(min(self.sizes(plain)), 256, "whole cells")
    self.assertEqual(min(self.sizes(fine)), 8)
    # the leaves are finer only where the zones are
    self.assertEqual(self.sizes(fine).get(8, 0) > 0, True)
    far = [leaf for leaves in fine.quads.values() for leaf in leaves if leaf.xs[1] - leaf.xs[0] < 32 and abs(leaf.ys[0] - 16) > 100]
    self.assertEqual(far, [])
    # a zone with no zone_finest halves no further than the lattice's smallest, which is the shore's: the map is as it was
    same = build_terrain(self.groove, (1024, 1024), 256, (0, 200), tolerance=6, finest=32, shore=32, zones=zones)
    self.assertEqual(min(self.sizes(same)), 32)
    with self.assertRaises(TerrainError):
      build_terrain(self.groove, (1024, 1024), 256, (0, 200), tolerance=6, finest=32, shore=32, zones=zones, zone_finest=64)

  @staticmethod
  def rugged(fx, fy):
    """Rolling hills, 22 high over 70 across, on a hill of 60: a leaf of 128 is within a loose tolerance of it with its edge up to 22 off."""
    x, y = fx * 1024 - 512, fy * 1024 - 512
    d = abs(y - 16)
    bed = 0.0 if d >= 12 else (-4.0 if d <= 6 else -4.0 + 0.667 * (d - 6))
    return (100 + 60 * math.sin(x / 150.0) * math.cos(y / 190.0) + 22 * math.sin(x / 11.0) * math.sin(y / 14.0) + bed) / 200.0

  def edge_steps(self, terrain):
    """How far each vertex inside a larger leaf's edge stands from the ground, with the width of the finest leaf that has it for a corner."""
    leaves = [leaf for quad in terrain.quads.values() for leaf in quad]
    corners = {}
    for leaf in leaves:
      for x in leaf.xs:
        for y in leaf.ys:
          corners[(x, y)] = min(corners.get((x, y), 1e9), leaf.xs[1] - leaf.xs[0])
    steps = []
    for big in leaves:
      x0, x1, y0, y1 = big.xs[0], big.xs[1], big.ys[0], big.ys[1]
      for (x, y), width in corners.items():
        if ((x in (x0, x1) and y0 < y < y1) or (y in (y0, y1) and x0 < x < x1)) and width < x1 - x0:
          steps.append((abs(terrain.z(x, y) - 200 * self.rugged((x + 512) / 1024, (y + 512) / 1024)), width, x, y))
    return steps

  def test_a_grade_halves_the_larger_leaf_whose_edge_would_make_a_wall_beside_a_finer_one(self):
    zones = [(-300.0 + 20.0 * k - 30.0, -14.0, -300.0 + 20.0 * k + 30.0, 46.0, 0.5) for k in range(31)]
    build = lambda grade: build_terrain(self.rugged, (1024, 1024), 256, (0, 200), tolerance=30, finest=32, shore=32, zones=zones, zone_finest=8, grade=grade)
    free, graded = build(None), build(0.25)
    # no grade, no change: the same leaves as a terrain built before the option, and a vertex on a larger leaf's edge as far from the ground as 18 units,
    # beside a leaf that is 8 across
    walls = [step for step in self.edge_steps(free) if step[0] > 2 + 0.25 * step[1]]
    self.assertGreater(len(walls), 0)
    # with it, none is further from the ground than the grade allows over the finer leaf's width, a zone's tolerance, and the unit that rounding adds
    for error, width, x, y in self.edge_steps(graded):
      self.assertLessEqual(error, max(0.5, 0.25 * width) + 1.0, (x, y, width))
    self.assertGreater(sum(self.sizes(graded).values()), sum(self.sizes(free).values()))
    watertight(self, graded)

  @staticmethod
  def ridged(x, y):
    """The ground of a strip 4096 long and 376 across, in units: a long swell, and across it, near x = 2800, rough rock of 90 high."""
    return 300 + 120 * math.sin(x / 1500.0) + 90 * math.exp(-((x - 2800.0) / 350.0) ** 2) * math.sin(x / 80.0) * math.cos(y / 80.0) + 0.1 * y

  def test_a_strip_of_a_cell_halves_across_its_length_alone_where_it_is_more_than_twice_as_long_as_it_is_wide(self):
    ground = lambda fx, fy: self.ridged(fx * 4096.0, fy * 4096.0) / 600.0
    terrain = build_terrain(ground, (4096, 4096), 188, (0, 600), tolerance=10, finest=60, shore=23, lines=([0, 4096], [0, 188, 376]))
    leaves = [leaf for quad in terrain.quads.values() for leaf in quad]
    shapes = {(leaf.xs[1] - leaf.xs[0], leaf.ys[1] - leaf.ys[0]) for leaf in leaves}
    # the swell halves a cell across its length, so there are leaves the strip's cell is wide, and a half or a quarter as long; the rock makes finer
    self.assertTrue(any(h == 188 and w < 4096 for w, h in shapes), shapes)
    self.assertTrue(any(h < 188 for w, h in shapes), shapes)
    # a leaf halves across its width only once it is no more than twice as long as it is wide, or cannot halve across its length any more, which is at
    # the lattice's smallest, 512: so a leaf that is less than 188 across is as wide as twice its height, or 512
    for w, h in shapes:
      self.assertTrue(h == 188 or w <= 2 * h or w == 512, (w, h))
    watertight(self, terrain)
    # and no leaf strays further from the ground than the tolerance, over its middle or at its corners, and the unit that rounding adds, unless it is
    # the lattice's smallest, which the ground may ask more of
    for leaf in [leaf for leaf in leaves if leaf.xs[1] - leaf.xs[0] > 512]:
      for x in (leaf.xs[0], (leaf.xs[0] + leaf.xs[1]) / 2, leaf.xs[1]):
        for y in (leaf.ys[0], (leaf.ys[0] + leaf.ys[1]) / 2, leaf.ys[1]):
          self.assertLessEqual(abs(terrain.z(x, y) - self.ridged(x, y)), 10 + 1.0, (x, y))

  def test_a_leaf_that_is_not_thin_halves_in_four_as_it_did(self):
    ground = lambda fx, fy: 0.5 + 0.2 * math.sin(fx * 20) * math.cos(fy * 25)
    square = build_terrain(ground, (1024, 1024), 256, (0, 400), tolerance=4, finest=16)
    for quad in square.quads.values():
      for leaf in quad:
        self.assertEqual(leaf.xs[1] - leaf.xs[0], leaf.ys[1] - leaf.ys[0])

  def test_the_zones_of_a_graded_footprint_follow_its_pixels_a_run_to_a_row(self):
    from terrainfu.brushes import footprint_zones
    mask = np.zeros((11, 11), dtype=bool)
    mask[3, 2:5] = True
    mask[3, 7] = True
    mask[8, 0:11] = True
    zones = footprint_zones(mask, 100.0, 2.0, 0.5)
    # two runs in the one row, one in the other: a pixel is 10 units across, and the runs cover their pixels and 2 more all round
    self.assertEqual(len(zones), 3)
    first = [z for z in zones if abs((z[1] + z[3]) / 2 - 20.0) < 1e-9]
    self.assertEqual(len(first), 2)
    x0, y0, x1, y1, tol = sorted(first)[0]
    self.assertEqual((x0, x1, tol), (-30.0 - 5.0 - 2.0, -10.0 + 5.0 + 2.0, 0.5))
    self.assertEqual((y1 - y0), 10.0 + 4.0)
    whole = [z for z in zones if abs((z[1] + z[3]) / 2 + 30.0) < 1e-9][0]
    self.assertEqual((whole[0], whole[2]), (-50.0 - 5.0 - 2.0, 50.0 + 5.0 + 2.0))

  def test_main_lays_the_bed_of_a_railway_in_fine_leaves_where_a_footprint_says(self):
    with tempfile.TemporaryDirectory() as d:
      image = Path(d) / "groove.png"
      Image.fromarray(np.array([[round(255 * self.groove(c / 63, 1 - r / 63)) for c in range(64)] for r in range(64)], dtype=np.uint8), "L").save(image)
      mask = np.zeros((64, 64), dtype=np.uint8)
      mask[30:33, 10:54] = 255  # the rows about y = 16 (the groove's bed), 16 units a pixel
      Image.fromarray(mask, "L").save(Path(d) / "grade.png")
      args = ["brushes", str(image), "--size", "1024", "1024", "--cell", "256", "--z-range", "0", "200", "--texture", TEXTURE,
              "--tolerance", "6", "--finest", "32"]
      plain, railed = Path(d) / "plain.map", Path(d) / "railed.map"
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(args + ["-o", str(plain)]), 0)
        self.assertEqual(terrainfu.main(args + ["--rail-footprint", str(Path(d) / "grade.png"), "--rail-finest", "8", "-o", str(railed)]), 0)
        self.assertEqual(terrainfu.main(["brushes", str(image), "--size", "1024", "1024", "--texture", TEXTURE, "--rail-footprint", str(Path(d) / "grade.png")]), 1)
      self.assertGreater(railed.stat().st_size, plain.stat().st_size)

  def test_main_lays_a_quadtree(self):
    with tempfile.TemporaryDirectory() as d:
      image = Path(d) / "hills.png"
      Image.fromarray(np.array([[round(255 * hills(c / 63, 1 - r / 63)) for c in range(64)] for r in range(64)],
                               dtype=np.uint8), "L").save(image)
      out = Path(d) / "hills.map"
      err = io.StringIO()
      with contextlib.redirect_stderr(err):
        code = terrainfu.main(["brushes", str(image), "--size", "1024", "1024", "--cell", "256", "--z-range", "0", "200",
                               "--texture", TEXTURE, "--tolerance", "2", "--finest", "32", "-o", str(out)])
      self.assertEqual(code, 0, err.getvalue())
      self.assertIn("leaves within 2 of the heightmap", err.getvalue())
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(["brushes", str(image), "--size", "1024", "1024", "--texture", TEXTURE,
                                         "--finest", "32"]), 1)


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class LayeredWaterTest(unittest.TestCase):
  """Water as the painting holds it: the heightmap is the surface under the water, the blue above its half is the depth."""

  def plan(self, ground, blue, depth=5.0, fine=20.0):
    from terrainfu.water import plan_water
    spec = WaterSpec(blue, 0.5, depth, layered=True)
    return plan_water(spec, ground, (-500.0, 500.0), (-300.0, 300.0), fine)

  def test_the_surface_is_the_heightmaps_in_whole_quarters_and_the_bed_is_the_depth_under_it(self):
    blue = np.zeros((61, 101))
    blue[20:41, 30:71] = 1.0
    plan = self.plan(lambda x, y: 100.13 + 0.0 * x, blue, 5.0, 10.0)
    self.assertEqual(plan.level_at(0.0, 0.0), 100.25)
    self.assertEqual(float(plan.level[0, 0]), 100.25)  # the nearest water's, beyond it
    self.assertEqual(plan.bed_at(-100.0, -50.0), 95.25)
    self.assertEqual(plan.bed_at(-400.0, 200.0), float("inf"))
    self.assertEqual(len(plan.bodies), 1)

  def test_a_thinner_opacity_is_a_shallower_bed(self):
    blue = np.zeros((61, 101))
    blue[20:41, 30:71] = 0.75   # half the depth
    plan = self.plan(lambda x, y: 100.0 + 0.0 * x, blue, 5.0, 10.0)
    self.assertEqual(plan.bed_at(0.0, 0.0), 97.5)

  def test_water_standing_over_its_bank_is_said_with_its_place(self):
    import contextlib
    import io
    blue = np.zeros((61, 101))
    blue[20:41, 30:71] = 1.0
    ground = lambda x, y: 100.0 if (-200 <= x <= 200 and -100 <= y <= 100) else 90.0
    err = io.StringIO()
    with contextlib.redirect_stderr(err):
      self.plan(ground, blue)
    self.assertIn("stands over its bank", err.getvalue())


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class WaterEndsTest(unittest.TestCase):
  """A river that runs over a ridge between two valleys: a mouth in each, and the water rises to the ridge."""

  @staticmethod
  def ground(ridge, other=5.0):
    """Valleys at x 100 (20 m) and 900 (20 + `other`), a ridge `ridge` above the lower at x 500, rising to the sides"""
    def height(x, y):
      if x <= 100:
        z = 20 + (100 - x) * 0.25
      elif x <= 500:
        z = 20 + (x - 100) * ridge / 400
      elif x <= 900:
        z = 20 + ridge - (x - 500) * (ridge - other) / 400
      else:
        z = 20 + other + (x - 900) * 0.25
      return z + 0.3 * abs(y - 300)
    return height

  @staticmethod
  def blue():
    blue = np.zeros((61, 101))
    blue[29:32, 5:96] = 1.0
    return blue

  def plan(self, ridge, **kwargs):
    return water.plan_water(WaterSpec(self.blue(), **kwargs), self.ground(ridge), (0, 1000), (0, 600), 20)

  def level_along(self, plan, xs):
    return [plan.level_at(x, 300) for x in xs]

  def test_the_ends_of_a_body_are_the_bottoms_that_ridges_part(self):
    body = np.zeros((5, 12), dtype=bool)
    body[2, 1:11] = True
    ground = np.full(body.shape, np.nan)
    # two bottoms, 3 and 3.5, and a ridge of 40 between them: two ends, the lower first
    ground[2, 1:11] = [5, 4, 3, 4, 40, 6, 4.5, 3.5, 4, 8]
    self.assertEqual(water.low_ends(ground, body, 18), [(2, 3), (2, 8)])
    # a ridge of 15 is 11.5 above the higher bottom, which is a dip in the lower one's valley
    ground[2, 1:11] = [5, 4, 3, 4, 15, 6, 4.5, 3.5, 4, 8]
    self.assertEqual(water.low_ends(ground, body, 18), [(2, 3)])
    self.assertEqual(water.low_ends(ground, body, 10), [(2, 3), (2, 8)])

  def test_a_flat_body_has_one_end(self):
    body = np.zeros((5, 12), dtype=bool)
    body[1:4, 1:11] = True
    ground = np.where(body, 10.0, np.nan)
    self.assertEqual(len(water.low_ends(ground, body, 18)), 1)
    self.assertEqual(water.low_ends(ground, body, 18), [(1, 1)])

  def test_two_valleys_over_a_ridge_have_a_mouth_each_and_the_water_rises_to_the_ridge(self):
    plan = self.plan(100.0)
    self.assertEqual(len(plan.bodies), 1)
    self.assertEqual(plan.bodies[0].ends, 2)
    west, ridge, east = self.level_along(plan, (150, 500, 850))
    # the water stands near the ridge's own height, as a stream that rises there, and falls to both mouths
    self.assertGreater(ridge, 100)
    self.assertLess(west, 60)
    self.assertLess(east, 70)
    for xs in ((150, 250, 350, 450, 500), (850, 750, 650, 550, 500)):
      levels = self.level_along(plan, xs)
      self.assertEqual(levels, sorted(levels), xs)

  def test_a_ridge_a_river_may_be_cut_through_is_cut_through(self):
    plan = self.plan(10.0)
    self.assertEqual(plan.bodies[0].ends, 1)
    # one mouth, the lower valley's: the water falls the whole way to it from the higher one
    levels = self.level_along(plan, (150, 400, 500, 600, 850))
    self.assertEqual(levels, sorted(levels))

  def test_a_body_with_one_end_is_planned_as_it_was(self):
    plan = self.plan(10.0)
    old = self.replan(10.0, 1e9)
    self.assertTrue(np.array_equal(plan.bed, old.bed))
    self.assertTrue(np.array_equal(plan.level, old.level, equal_nan=True))

  def replan(self, ridge, prominence):
    was, water.PROMINENCE = water.PROMINENCE, prominence
    try:
      return self.plan(ridge)
    finally:
      water.PROMINENCE = was

  def test_a_canyon_is_an_error(self):
    # one mouth for a body whose ridge is 100 high: the water is held down at the lower valley's, through the ridge
    with self.assertRaisesRegex(TerrainError, "lies .* under the ground beside it"):
      self.replan(100.0, 1e9)
    # and the limit is the spec's
    with self.assertRaises(TerrainError):
      self.plan(100.0, max_below=2.0)
    self.plan(100.0, max_below=60.0)


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class WaterStreamTest(unittest.TestCase):
  """A stream, which is narrow, on a steep fall: its water keeps to the ground, where a river's lies a dozen metres under it."""

  @staticmethod
  def ground(slope):
    return lambda x, y: 400.0 - slope * x

  @staticmethod
  def blue(rows):
    blue = np.zeros((61, 101))
    blue[30 - rows // 2:31 + rows // 2, 5:96] = 1.0
    return blue

  def plan(self, rows, slope, streams=True):
    # a wide river on a steep fall is a canyon by the planner's own check, which this does not test
    return water.plan_water(WaterSpec(self.blue(rows), max_below=1e9, streams=streams), self.ground(slope), (0, 1000), (0, 600), 20)

  def under(self, plan, slope):
    """How far the water lies under the ground along the stream's middle."""
    ground = self.ground(slope)
    return [ground(x, 300) - plan.level_at(x, 300) for x in range(250, 800, 50)]

  def test_without_the_map_asking_for_it_a_stream_is_planned_as_every_river_is(self):
    plain = water.plan_water(WaterSpec(self.blue(3), max_below=1e9), self.ground(0.4), (0, 1000), (0, 600), 20)
    old, new = self.plan(3, 0.4, streams=False), self.plan(3, 0.4)
    self.assertTrue(np.array_equal(plain.bed, old.bed, equal_nan=True))
    self.assertTrue(np.array_equal(plain.level, old.level, equal_nan=True))
    self.assertFalse(np.array_equal(plain.level, new.level, equal_nan=True))

  def test_a_stream_on_a_steep_fall_keeps_to_the_ground(self):
    old, new = self.plan(3, 0.4, streams=False), self.plan(3, 0.4)
    self.assertGreater(max(self.under(old, 0.4)), 8.0)
    # a pixel's fall, which the bank takes the lowest of, and the freeboard
    self.assertLessEqual(max(self.under(new, 0.4)), 5.0)
    # and still falls downstream, never rising
    levels = [new.level_at(x, 300) for x in range(100, 900, 50)]
    self.assertEqual(levels, sorted(levels, reverse=True))

  def test_a_wide_river_on_a_steep_fall_is_planned_as_it_was(self):
    old, new = self.plan(9, 0.4, streams=False), self.plan(9, 0.4)
    self.assertTrue(np.array_equal(old.bed, new.bed))
    self.assertTrue(np.array_equal(old.level, new.level, equal_nan=True))

  def test_a_stream_on_a_gentle_fall_is_planned_as_it_was(self):
    old, new = self.plan(3, 0.05, streams=False), self.plan(3, 0.05)
    self.assertTrue(np.array_equal(old.bed, new.bed))
    self.assertTrue(np.array_equal(old.level, new.level, equal_nan=True))

  def test_the_streams_are_the_narrow_steep_pixels(self):
    body = self.blue(3) > 0
    ground = np.fromfunction(lambda r, c: 400.0 - 0.4 * c * 10.0, body.shape)
    self.assertTrue(water._streams(body, ground, 10.0, 10.0)[30, 40])
    self.assertFalse(water._streams(self.blue(9) > 0, ground, 10.0, 10.0)[30, 40])
    self.assertFalse(water._streams(body, ground * 0.1, 10.0, 10.0)[30, 40])


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class QuadtreeWaterTest(WaterTest):
  """The rivers and ponds of WaterTest, on terrain laid as quadtrees, whose finest leaves the water refines to."""

  @classmethod
  def build(cls, height, wet, **kwargs):
    return build_terrain(height, (1000, 600), 96, (0, 200), None, WaterSpec(cls.blue(wet), **kwargs), tolerance=2,
                         finest=24)

  def test_the_carve_leaves_the_land_where_there_is_no_water(self):
    # a vertex of the water's leaves, away from the water, is the land's height there, rounded, but for a seam or
    # a pin, which lies on a larger leaf's edge
    uncarved = 0
    for child in self.river.children.values():
      for m in (0, 1):
        for n in (0, 1):
          x, y = child.xs[m], child.ys[n]
          if (m, n) not in child.moved and (x, y) not in self.river.seams | set(self.river.pins) and \
              self.river.plan.bed_at(x, y) == math.inf:
            self.assertLessEqual(abs(child.zs[n][m] - ripple((x + 500) / 1000, (y + 300) / 600) * 200), 0.5)
            uncarved += 1
    self.assertGreater(uncarved, 0)

  def test_refined_cells_stitch_to_the_coarse_ones_without_a_crack(self):
    for terrain in (self.pond, self.river, self.stream):
      sizes = {leaf.xs[1] - leaf.xs[0] for leaves in terrain.quads.values() for leaf in leaves}
      self.assertGreater(len(sizes), 1)
      # the tops meet with no crack, after the water was laid
      self.assertGreater(len(terrain.children), 0)
      watertight(self, terrain)

  def test_rejects_bad_water(self):
    pass


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class QuadtreeShoreTest(QuadtreeWaterTest):
  """The rivers and ponds of WaterTest on quadtrees whose leaves halve to 12 along the water's painted edge, and
  to no less than 24 elsewhere, so that the water's leaves are of more than one size."""

  @classmethod
  def build(cls, height, wet, **kwargs):
    return build_terrain(height, (1000, 600), 96, (0, 200), None, WaterSpec(cls.blue(wet), **kwargs), tolerance=2,
                         finest=24, shore=12)

  def test_the_shore_is_laid_in_the_shores_leaves(self):
    plan = self.pond.plan
    sizes = {}
    for child in self.pond.children.values():
      x0, x1, y0, y1 = child.xs[0], child.xs[1], child.ys[0], child.ys[1]
      corners = np.array([(x0, y0), (x1, y0), (x0, y1), (x1, y1)], dtype=float)
      crossed = len(set(plan.blue_along(corners) > plan.threshold)) == 2
      sizes.setdefault(crossed, set()).add(x1 - x0)
    # every leaf the painted edge crosses is the shore's, and the pond's flat bed, away from it, is larger
    self.assertLessEqual(sizes[True], {12, 13})
    self.assertGreater(max(sizes[False]), 24)
    self.assertGreater(len(self.pond.pins), 0)

  def test_pins_lie_on_their_edges(self):
    for terrain in (self.pond, self.river):
      ground = {c[:2]: c[2] for t in terrain.triangles() for c in t}
      for v, (a, b, t) in terrain.pins.items():
        self.assertEqual(Fraction(ground[v]), Fraction(ground[a]) + (Fraction(ground[b]) - Fraction(ground[a])) * t)

  def test_adjacent_columns_share_their_top_edges_exactly(self):
    # the water over every point of an edge, as each column that stands there has it; a triangle that stands
    # there without a column has its ground above the water
    for terrain in (self.pond, self.river):
      columns = []
      for brush, planes, _ in self.columns(terrain):
        groups = [Fraction(c) for c in WATER_FACE.match(brush.lines[1]).groups()]
        columns.append(([tuple(groups[k:k + 3]) for k in (0, 3, 6)], planes[0]))
      tops = {frozenset(c[:2] for c in triangle): top for triangle, top in columns}
      triangles = [t for t in terrain.triangles() if any(terrain.water.get(c[:2], -math.inf) > c[2] for c in t)]
      checked = 0
      for triangle, _ in columns:
        for a, b in zip(triangle, triangle[1:] + triangle[:1]):
          x, y = (a[0] + b[0]) / 2, (a[1] + b[1]) / 2
          heights = set()
          for other in triangles:
            if contains(other, x, y):
              top = tops.get(frozenset(c[:2] for c in other))
              if top:
                (n, d) = top
                heights.add((d - n[0] * x - n[1] * y) / n[2])
          self.assertEqual(len(heights), 1, (x, y, heights))
          checked += 1
      self.assertGreater(checked, 100)


class UsageTest(unittest.TestCase):
  def test_a_subcommand_is_needed_and_must_be_known(self):
    with contextlib.redirect_stdout(io.StringIO()) as out, contextlib.redirect_stderr(io.StringIO()):
      self.assertEqual(terrainfu.main([]), 2)
      self.assertEqual(terrainfu.main(["scenery"]), 2)
      self.assertEqual(terrainfu.main(["--help"]), 0)
    for name in terrainfu.COMMANDS:
      self.assertIn(name, out.getvalue())


class HeightsTest(unittest.TestCase):
  def test_heights_span_0_to_1_and_follow_the_seed(self):
    preset = terrainfu.heights.PRESETS["farmland"]
    a = terrainfu.heights.heightmap(preset, 16224, 48, 1)
    self.assertEqual((len(a), len(a[0])), (48, 48))
    values = [h for row in a for h in row]
    self.assertEqual((min(values), max(values)), (0.0, 1.0))
    self.assertEqual(a, terrainfu.heights.heightmap(preset, 16224, 48, 1))
    self.assertNotEqual(a, terrainfu.heights.heightmap(preset, 16224, 48, 2))

  def test_flatten_levels_a_field_and_eases_back_to_the_land(self):
    preset = terrainfu.heights.PRESETS["farmland"]
    size, pixels = 4000.0, 81
    land = terrainfu.heights.heightmap(preset, size, pixels, 3)
    heights = [row[:] for row in land]
    # a field 1000 by 500 units, centred 500 east and 1000 north of the middle, easing back over 200
    terrainfu.heights.flatten(heights, size, (500.0, 1000.0, 1000.0, 500.0), 200.0)

    unit = (pixels - 1) / size

    def at(x, y):
      return heights[int(round((size / 2 - y) * unit))][int(round((x + size / 2) * unit))]

    level = at(500, 1000)
    for x in (0, 250, 750, 1000):
      for y in (750, 1000, 1250):
        self.assertAlmostEqual(at(x, y), level, places=9)
    # beyond the falloff the land is as it was; within it, between the two
    r, c = int(round((size / 2 - 1000) * unit)), int(round((1300 + size / 2) * unit))
    self.assertEqual(heights[r][c], land[r][c])
    self.assertNotEqual(land[r][c], level)
    with self.assertRaises(ValueError):
      terrainfu.heights.flatten(heights, size, (9000.0, 0.0, 10.0, 10.0), 200.0)

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_main_writes_a_16_bit_png(self):
    with tempfile.TemporaryDirectory() as d:
      path = str(Path(d) / "heights.png")
      self.assertEqual(terrainfu.main(["heights", path, "--size", "4000", "--pixels", "32"]), 0)
      image = read_image(path)
      self.assertEqual((image.mode, image.size), ("I;16", (32, 32)))
      self.assertEqual(image.getextrema(), (0, 65535))
      self.assertEqual(terrainfu.main(["heights", path, "--size", "4000", "--pixels", "1"]), 1)


def valley(n=128):
  """Heights of a valley running west to east, its floor falling to the east edge, its sides gentle."""
  y, x = np.mgrid[0:n, 0:n] / (n - 1)
  return np.clip(0.6 * np.abs(y - 0.5) * 2 + 0.3 * (1 - x), 0, 1)


@unittest.skipUnless(terrainmap, "terrainfu map needs numpy, scipy, scikit-image and Pillow")
class TerrainMapTest(unittest.TestCase):
  @classmethod
  def setUpClass(cls):
    cls.preset = terrainmap.PRESETS["farmland"]
    cls.rgb, cls.villages, cls.woods = terrainmap.overlay(valley(), (8000, 8000), (0, 200), 256, cls.preset, 7,
                                                         [(2000, 2500, 300)])

  def test_densities_fill_the_extent(self):
    self.assertEqual(self.rgb.shape, (256, 256, 3))
    self.assertGreaterEqual(self.rgb.min(), 0.0)
    self.assertLessEqual(self.rgb.max(), 1.0)

  def test_a_river_runs_down_the_valley_floor_to_the_edge(self):
    blue = self.rgb[..., 2]
    floor = blue[118:138, :]
    self.assertGreater(floor[:, -8:].max(), 0.5, "the river reaches the east edge")
    self.assertGreater((floor.max(axis=0) > 0.5).mean(), 0.4, "the river runs much of the way along the floor")
    self.assertLess(blue[:60].max(), 0.5, "no river runs high on the valley's side")

  def test_water_leaves_a_hollow_along_its_floor(self):
    # a valley that bends, its floor falling east but for a hollow in its middle, deepest at its bend. Filled,
    # the hollow would drain in a straight line from its lip, across the inside of the bend
    n = 96
    y, x = np.mgrid[0:n, 0:n] / (n - 1)
    centre = 0.5 + 0.25 * np.sin(np.pi * x)
    z = 0.3 * (1 - x) - 0.2 * np.exp(-((x - 0.5) / 0.12) ** 2) + 2 * np.abs(y - centre) + 0.2
    receiver, _ = terrainmap.drainage(z)
    idx, off = round(centre[0, 9] * (n - 1)) * n + 9, []
    while idx >= 0:
      row, col = divmod(idx, n)
      if 0.3 < col / (n - 1) < 0.7:
        off.append(abs(row - centre[0, col] * (n - 1)))
      idx = receiver[idx]
    self.assertGreater(len(off), 20)
    self.assertLessEqual(max(off), 1.5)

  def test_a_deep_hollow_ends_the_rivers_that_run_into_it(self):
    # a valley that falls gently east, with a hollow in it 0.28 below the lip on its east side
    n = 65
    y, x = np.mgrid[0:n, 0:n] / (n - 1)
    z = 0.7 - 0.1 * x - 0.3 * np.exp(-((x - 0.4) / 0.08) ** 2) + 2 * np.abs(y - 0.5)
    floor, upstream = int(np.argmin(z)), (n // 2) * n + 5

    def end(receiver, idx):
      while receiver[idx] >= 0:
        idx = receiver[idx]
      return idx

    # a hollow shallower than `deepest` drains on over its lip to an edge; a deeper one holds what runs into it
    self.assertEqual(end(terrainmap.drainage(z, 0.5)[0], upstream) % n, n - 1)
    deep = terrainmap.drainage(z, 0.2)[0]
    self.assertEqual((end(deep, upstream), deep[floor]), (floor, -1))

  def test_a_ravine_has_a_river_though_it_drains_little(self):
    # a ravine 240 m deep across a map 4 km square, all of which drains less than a river needs to show
    n = 128
    y, x = np.mgrid[0:n, 0:n] / (n - 1)
    z = 0.6 + 0.3 * x - 0.6 * np.exp(-((y - 0.5) / 0.04) ** 2)
    self.assertLess(16e6, self.preset["rivers_area"])
    blue = terrainmap.overlay(z, (4000, 4000), (0, 400), 256, self.preset, 7)[0][..., 2]
    # its floor drains a fifth of a square kilometre a few hundred metres below the head, and the river climbs
    # on from there, to short of the divide at the east edge, where the ground drains off the map
    wet = np.nonzero(blue[120:136, :].max(axis=0) > 0.5)[0]
    self.assertEqual((wet[0], len(wet)), (0, wet[-1] + 1), "the river runs on unbroken from the west edge")
    self.assertLess((255 - wet[-1]) * 4000 / 255, 150, "to its head")
    self.assertLess(np.delete(blue, np.s_[112:144], axis=0).max(), 0.5, "and nowhere else")

  def test_rivers_rise_either_side_of_a_divide_in_a_ravine(self):
    # a ravine 240 m deep across a map 4 km square, whose floor rises 60 m from either edge to a divide in its
    # middle, and whose lips fall away from it to the north and south edges
    n = 128
    y, x = np.mgrid[0:n, 0:n] / (n - 1)
    z = 0.1 + 0.15 * (1 - np.abs(2 * x - 1)) + 0.6 - 0.6 * np.exp(-((y - 0.5) / 0.06) ** 2) - 0.2 * np.abs(y - 0.5)
    blue = terrainmap.overlay(z, (4000, 4000), (0, 400), 256, self.preset, 7)[0][..., 2]
    wet = np.nonzero(blue[112:144, :].max(axis=0) > 0.5)[0]
    west, east = wet[wet < 128], wet[wet >= 128]
    self.assertEqual((west[0], len(west)), (0, west[-1] + 1), "one river runs unbroken to the west edge")
    self.assertEqual(len(east), east[-1] - east[0] + 1, "and one to the east edge")
    self.assertGreaterEqual(east[-1], 254)
    # either side of the divide, the floor drains far less than a river needs, but the rivers climb to it, and
    # stop short of it, so that the water need not fall both ways
    gap = (east[0] - west[-1] - 1) * 4000 / 255
    self.assertGreaterEqual(gap, self.preset["divide_gap"])
    self.assertLess(gap, 300)
    self.assertLess(np.delete(blue, np.s_[104:152], axis=0).max(), 0.5, "and nowhere else")

  def test_a_river_climbs_a_ravines_floor_while_it_is_gentle(self):
    # a ravine's floor along a row of 50 m cells, rising east 4 in 100 to the foot of its head, then 20 in 100
    n, m, cell = 7, 40, (50.0, 50.0)
    c = np.arange(m)
    floor = np.where(c <= 30, 2.0 * c, 60.0 + 10.0 * (c - 30))
    z = floor[None, :] + 100.0 * np.abs(np.arange(n) - 3)[:, None]
    receiver, _ = terrainmap.drainage(z)
    deep, ok = -z + floor[None, :], np.ones((n, m), dtype=bool)
    # from where the river rises, it climbs the floor to the foot of the head, which is too steep
    path = terrainmap.climb([(10, 3), (9, 3)], receiver, z, cell, deep, ok, 7)
    self.assertEqual(path, [(col, 3) for col in range(30, 8, -1)])
    # and no further than the ravine allows
    ok[:, 21:] = False
    path = terrainmap.climb([(10, 3), (9, 3)], receiver, z, cell, deep, ok, 7)
    self.assertEqual(path[0], (20, 3))

  def test_a_gully_too_short_to_be_a_tributary_is_left_out(self):
    # a river along a row, 100 m cells, to the west edge, fed by gullies from the south 200 m and 400 m long
    m = 20
    receiver, wet = np.full(m * m, -1), np.zeros((m, m), dtype=bool)
    for c in range(1, m):
      receiver[5 * m + c] = 5 * m + c - 1
    for col, rows in ((5, 2), (10, 4)):
      for r in range(6, 6 + rows):
        receiver[r * m + col] = (r - 1) * m + col
    wet[5, :], wet[6:8, 5], wet[6:10, 10] = True, True, True
    area = np.zeros(m * m)
    for idx in range(m * m):
      while idx >= 0:
        area[idx] += 1
        idx = receiver[idx]
    paths = [path for path, _ in terrainmap.rivers(receiver, area, (100, 100), 1e12, m, wet, 250)]
    stem, gully = [(c, 5) for c in range(m - 1, -1, -1)], [(10, r) for r in range(9, 4, -1)]
    self.assertEqual(sorted(paths), sorted([stem, gully]))

  def test_woods_stand_off_the_water_and_the_roads(self):
    green, wet, roads = self.rgb[..., 1], self.rgb[..., 2], self.rgb[..., 0]
    self.assertTrue(np.all(green[(wet > 0.5) | (roads > 0.5)] == 0))
    self.assertGreater((green > 0.5).mean(), 0.0)
    self.assertAlmostEqual(np.median(green[green < 0.5]), self.preset["lone_trees"], places=6)

  def test_a_wood_is_where_it_is_asked_for(self):
    self.assertEqual(self.woods[0], (2000, 2500, 300))
    # (2000, 2500) lies a quarter of the way from the east edge, and less than that from the north
    px, py = round((2000 + 4000) / 8000 * 255), round((4000 - 2500) / 8000 * 255)
    self.assertGreater(self.rgb[py, px, 1], 0.5)
    self.assertEqual(len(self.woods), self.preset["woods"] + 1)

  def test_open_country_has_no_random_woods(self):
    # --woods 0 scatters none, so that a map with few trees, such as Ypres, has only the woods it is given
    open_preset = dict(self.preset, woods=0)
    _, _, woods = terrainmap.overlay(valley(), (8000, 8000), (0, 200), 256, open_preset, 7, [(2000, 2500, 300)])
    self.assertEqual(woods, [(2000, 2500, 300)])

  def test_roads_join_the_villages(self):
    self.assertGreaterEqual(len(self.villages), 2)
    roads = self.rgb[..., 0]
    for x, y in self.villages:
      px, py = round(x * 255 / 511), round(y * 255 / 511)
      self.assertGreater(roads[max(0, py - 2):py + 3, max(0, px - 2):px + 3].max(), 0.5)

  def test_main_writes_an_rgb_png(self):
    with tempfile.TemporaryDirectory() as d:
      heights, out = str(Path(d) / "heights.png"), str(Path(d) / "terrain.png")
      Image.fromarray(np.round(valley() * 65535).astype("<u2"), "I;16").save(heights)
      self.assertEqual(terrainfu.main(["map", heights, out, "--size", "8000", "8000", "--z-range", "0", "200",
                                   "--pixels", "128", "--seed", "3"]), 0)
      self.assertEqual(read_image(out).mode, "RGB")
      self.assertEqual(read_image(out).size, (128, 128))
      self.assertEqual(terrainfu.main(["map", str(Path(d) / "missing.png"), out, "--size", "8000", "8000",
                                   "--z-range", "0", "200"]), 1)
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(["map", heights, out, "--size", "8000", "4000", "--z-range", "0", "200",
                                         "--pixels", "128"]), 1)


@unittest.skipUnless(ground, "terrainfu ground needs numpy, scipy and Pillow")
class GroundWritesNothingForTilesTest(unittest.TestCase):

  def test_the_whole_painter_refuses_the_files_that_only_the_tiled_painter_writes(self):
    for flag in ("--detail-image", "--borders-dat"):
      with self.assertRaises(SystemExit) as caught:
        terrainfu.main(["ground", "h.png", "o.jpg", "--size", "100", "100", "--z-range", "0", "10", flag, "x"])
      self.assertIn("terrainfu tiles", str(caught.exception))


@unittest.skipUnless(ground, "terrainfu ground needs numpy, scipy and Pillow")
class SampledArraysTest(unittest.TestCase):
  """A tile's seasons share what they sample of an input, but never what another array held that lay at the same address."""

  def setUp(self):
    from terrainfu.window import MEMO
    MEMO.clear()
    self.addCleanup(MEMO.clear)

  def test_a_freed_array_is_not_taken_for_the_next(self):
    import numpy as np
    from terrainfu.ground import at_texels
    from terrainfu.window import Window
    win = Window(64, (8, 40), (8, 40))
    for k in range(50):  # each is freed as the next is made, and is often laid where it was
      self.assertTrue((at_texels(np.full((257, 257), k, dtype=np.float32), win) == k).all())

  def test_an_array_that_stands_is_sampled_once(self):
    import numpy as np
    from terrainfu import par
    from terrainfu.ground import at_texels
    from terrainfu.window import Window
    image, win = np.random.default_rng(1).random((65, 65)).astype(np.float32), Window(64, (8, 40), (8, 40))
    with unittest.mock.patch.object(par, "map_grid", wraps=par.map_grid) as sampled:
      first, second = at_texels(image, win), at_texels(image, win)
    self.assertEqual(1, sampled.call_count)
    self.assertTrue((first == second).all())


@unittest.skipUnless(ground, "terrainfu ground needs numpy, scipy and Pillow")
class FieldLayoutTest(unittest.TestCase):
  """The fields' layout is frozen: a map's ground is committed, and the land beyond its edge (#1368) is to go on from it without a
  pixel of it changing. The layout is what a seed draws, in this order, for a size: the tables of `Fields`. Whoever changes what is
  drawn, or its order, or what `size` shapes, repaints every map's fields: change these hashes only on purpose."""

  @staticmethod
  def hashed(array):
    """The array to nine places: arm64 fuses a multiply and an add that x86 rounds apart, and a number's last bit differs."""
    import hashlib
    return hashlib.sha256((np.round(np.asarray(array, np.float64), 9) + 0.0).tobytes()).hexdigest()[:16]

  def layout(self, size):
    fields = terrainfu.ground.Fields(np.random.default_rng(1918), size, terrainfu.ground.PRESETS["farmland"])
    return (fields.lo, fields.span, [self.hashed(getattr(fields, name)) for name in
                                     ("jitter", "width", "striped", "phase", "tint", "spacings", "grown")])

  def test_cappy_s_fields_are_those_that_its_ground_was_painted_with(self):
    self.assertEqual(self.layout((16224.0, 16224.0)),
                     ((-18, -18), (37, 37), ["1ec6b0fc43acc648", "bd27c115b8789490", "aabf841fb1504d30", "7aba0bd922ef5c07",
                                             "cdb8b1af6e01181c", "53295d8e82242ef0", "d194a8d6e00ddfcf"]))

  def test_a_smaller_map_s_fields_are_its_own(self):
    self.assertEqual(self.layout((4000.0, 3000.0)),
                     ((-6, -5), (13, 11), ["177aa3379cd1c5e6", "3b616d9346e6d8d5", "a87930101e5ddee1", "3168f524f97ec263",
                                           "3606389ed21417de", "b0ad6f0735e414aa", "447bc211e289fed3"]))

  def test_the_farmland_preset_keeps_its_parcel_and_its_seed(self):
    self.assertEqual(terrainfu.ground.PRESETS["farmland"]["parcel"], 520.0)
    self.assertEqual(terrainfu.ground.PRESETS["farmland"]["seed"], 1918)


@unittest.skipUnless(ground, "terrainfu ground needs numpy, scipy and Pillow")
class GroundTest(unittest.TestCase):
  @classmethod
  def setUpClass(cls):
    cls.preset = ground.PRESETS["farmland"]

  def colour(self, name):
    return np.array(self.preset[name]) / 255.0

  def test_fields_are_painted_from_the_crops(self):
    rgb, crops_height, masks = ground.ground(np.zeros((16, 16)), None, (4000, 4000), (0, 100), 128, self.preset, 1)
    self.assertEqual(rgb.shape, (128, 128, 3))
    self.assertEqual(crops_height.shape, (128, 128))
    self.assertIsNone(masks)
    # the crops stand, with their rows' ridges and the hedges' height on them, and not much beyond
    heights = [c[2] for c in self.preset["crops"]]
    slack = self.preset["row_relief"] + self.preset["hedge"][2]
    self.assertTrue(np.all((crops_height >= min(heights) - slack) & (crops_height <= max(heights) + slack)))
    # their texture and hedges move each colour about the crops', but the fields stay the crops' colours on
    # the whole
    crops = np.array([c[0] for c in self.preset["crops"]]) / 255.0
    np.testing.assert_allclose(rgb.reshape(-1, 3).mean(axis=0), crops.mean(axis=0), atol=0.1)
    self.assertTrue(np.all((rgb >= 0.0) & (rgb <= 1.0)))
    # many fields and strips, not one colour
    self.assertGreater(len(np.unique(np.round(rgb.reshape(-1, 3) * 64), axis=0)), 20)
    self.assertTrue(np.array_equal(rgb, ground.ground(np.zeros((16, 16)), None, (4000, 4000), (0, 100), 128,
                                                        self.preset, 1)[0]))

  def test_fields_have_texture_within_them(self):
    rgb, crops_height, _ = ground.ground(np.zeros((16, 16)), None, (4000, 4000), (0, 100), 512, self.preset, 1)
    # the grain, the rows and the mottling leave a field's texels unlike their neighbours, as a flat
    # colour per strip would not: the finest differences, from a texel to the next, are plain
    step = np.abs(np.diff(rgb.mean(axis=2), axis=1))
    self.assertGreater(float(np.median(step)), 0.005)
    # the rows are in the relief too, for the normal map
    self.assertGreater(float(np.abs(np.diff(crops_height, axis=1)).mean()), 0.01)
    # and hedges darken the parcels' edges
    self.assertLess(float(rgb.min()), 0.2)

  def test_terrain_map_paints_woods_water_and_roads_where_its_texels_lie(self):
    terrain = np.zeros((65, 65, 3))
    terrain[:, :20, 1] = 1.0  # woods in the west
    terrain[:, 40:45, 2] = 1.0  # a river running north and south
    terrain[50:55, :, 0] = 1.0  # a road running east and west, in the south
    rgb, _, _ = ground.ground(np.zeros((16, 16)), terrain, (6400, 6400), (0, 100), 128, self.preset, 2)
    # a texel's center at column c samples the terrain map at (c + 0.5) / 128 * 64
    np.testing.assert_allclose(rgb[10:40, 5:30].mean(axis=(0, 1)), self.colour("forest_floor"), atol=0.1)  # dappled
    np.testing.assert_allclose(rgb[10:40, 84:86].mean(axis=(0, 1)), self.colour("water"), atol=0.01)
    np.testing.assert_allclose(rgb[102:108, 50:70].mean(axis=(0, 1)), self.colour("road"), atol=0.01)

  def test_the_steepest_slopes_are_bare(self):
    ramp = np.tile(np.linspace(0, 1, 16), (16, 1))
    steep, _, _ = ground.ground(ramp, None, (1000, 1000), (0, 2000), 64, self.preset, 3)
    flat, _, _ = ground.ground(ramp, None, (1000, 1000), (0, 10), 64, self.preset, 3)
    chalk = self.colour("chalk")
    self.assertLess(np.abs(steep - chalk).mean(), np.abs(flat - chalk).mean() * 0.5)

  def test_relief_raises_the_woods_and_shines_the_water(self):
    terrain = np.zeros((65, 65, 3))
    terrain[:, :20, 1] = 1.0  # woods in the west
    terrain[:, 40:45, 2] = 1.0  # a river running north and south
    _, crops, masks = ground.ground(np.zeros((16, 16)), terrain, (6400, 6400), (0, 100), 128, self.preset, 4)
    normal, specular, height, _ = ground.relief(np.zeros((16, 16)), crops, masks, (6400, 6400), (0, 100), 184.0, 128,
                                               self.preset, 4)
    self.assertEqual((normal.shape, specular.shape, height.shape), ((128, 128, 3), (128, 128, 3), (128, 128)))
    # the height is from 0 to 1, the river sunk into the ground below the woods' floor
    self.assertTrue(0.0 <= float(height.min()) and float(height.max()) <= 1.0)
    self.assertGreater(float(height[10:100, 5:15].mean()), float(height[10:100, 84:86].mean()))
    n = normal * 2 - 1
    np.testing.assert_allclose(np.linalg.norm(n, axis=2), 1.0, atol=1e-5)
    self.assertTrue(np.all(n[..., 2] > 0))
    # the woods' east edge, at column 40, falls away eastward, so its normals lean east there, red above
    # the middle, and nowhere else
    lean = n[20:100, 30:48, 0].mean(axis=0)
    self.assertIn(int(np.argmax(lean)) + 30, range(37, 41))
    self.assertGreater(lean.max(), 0.03)
    self.assertLess(np.abs(lean[:4]).max(), 0.005)
    shine = self.preset["shine"]
    self.assertAlmostEqual(float(specular[10:100, 84:86, 0].mean()), shine["water"], delta=0.05)
    self.assertAlmostEqual(float(specular[10:100, 10:30, 0].mean()), shine["woods"], delta=0.02)
    self.assertLess(specular[10:100, 60:70, 0].mean(), shine["roads"])

  def test_relief_leaves_the_woods_canopy_out_of_the_height(self):
    flat = np.zeros((16, 16))
    terrain = np.zeros((65, 65, 3))
    terrain[:, :20, 1] = 1.0  # woods in the west
    terrain[:, 40:45, 2] = 1.0  # a river running north and south
    _, crops, masks = ground.ground(flat, terrain, (6400, 6400), (0, 100), 128, self.preset, 4)
    normal, _, height, _ = ground.relief(flat, crops, masks, (6400, 6400), (0, 100), 184.0, 128, self.preset, 4)

    bare = np.zeros((65, 65, 3))
    bare[:, 40:45, 2] = 1.0  # the same river, and no woods
    _, crops2, masks2 = ground.ground(flat, bare, (6400, 6400), (0, 100), 128, self.preset, 4)
    normal2, _, height2, _ = ground.relief(flat, crops2, masks2, (6400, 6400), (0, 100), 184.0, 128, self.preset, 4)

    # the canopy is in the normal map, where it shades, and not in the height, where parallax would shift it: the
    # woods' floor is as high as the same ground without woods
    self.assertGreater(float(np.abs(normal[10:100, 5:15] - normal2[10:100, 5:15]).mean()), 0.001)
    np.testing.assert_allclose(height[10:100, 5:15].mean(), height2[10:100, 5:15].mean(), atol=0.05)

  def test_relief_paints_the_canopy_that_much_shallower_for_the_materials_roughness(self):
    # the material multiplies the normal map's slopes as it draws them, and the land's faint relief is painted for that; a
    # crown's lumps are its own relief in metres, so a roughness of 4 paints them a quarter as steep, or they are black
    flat = np.zeros((16, 16))
    woods = np.zeros((128, 128), dtype=np.float32)
    woods[:, :64] = 1.0
    masks = (np.zeros_like(woods), woods, np.zeros_like(woods))
    preset = {**self.preset, "undulation": (0.0, 40.0)}  # so that the lumps are all that tilts the woods

    def slope(roughness):
      normal, _, _, _ = ground.relief(flat, np.zeros_like(woods), masks, (512, 512), (0, 100), 184.0, 128, preset, 4,
                                      roughness=roughness)
      n = normal[10:100, 12:50] * 2 - 1
      return float((np.hypot(n[..., 0], n[..., 1]) / n[..., 2]).mean())

    plain, rough = slope(1.0), slope(4.0)
    self.assertGreater(plain, 0.02)
    self.assertAlmostEqual(plain / rough, 4.0, delta=0.12)

  def test_the_earth_is_deepened_and_the_greens_water_and_snow_are_not(self):
    straw, green, snow = (0.72, 0.62, 0.42), (0.30, 0.50, 0.20), (232 / 255, 236 / 255, 242 / 255)
    colour = np.array([[straw, green, snow, straw]], dtype=np.float32)
    deep = colour.copy()
    ground.deepen(deep, (1.5, 1.45), np.array([[0.0, 0.0, 0.0, 0.5]], dtype=np.float32))
    lightness = lambda c: c.mean(axis=-1)
    chroma = lambda c: c.max(axis=-1) - c.min(axis=-1)
    self.assertLess(lightness(deep)[0, 0], lightness(colour)[0, 0] - 0.05)
    self.assertGreater(chroma(deep)[0, 0] / lightness(deep)[0, 0], chroma(colour)[0, 0] / lightness(colour)[0, 0])
    np.testing.assert_array_equal(deep[0, 1], colour[0, 1])  # a green is as it was, and the snow's bluish white all but
    np.testing.assert_allclose(deep[0, 2], colour[0, 2], atol=0.01)
    # under half a snow's cover it is half deepened
    np.testing.assert_allclose(deep[0, 3], (colour[0, 0] + deep[0, 0]) / 2, atol=1e-5)
    # a power and a saturation of 1 do nothing, and the greens' step leaves a soft edge, not a cliff
    same = colour.copy()
    ground.deepen(same, (1.0, 1.0))
    np.testing.assert_array_equal(same, colour)
    steps = np.array([[(0.5, 0.5 - d, 0.3) for d in np.linspace(-0.04, 0.04, 9)]], dtype=np.float32)
    after = steps.copy()
    ground.deepen(after, (1.5, 1.45))
    moved = np.abs(after - steps).max(axis=-1)[0]
    self.assertEqual(moved[0], 0.0)
    self.assertGreater(moved[-1], 0.05)
    self.assertTrue(np.all(np.diff(moved) >= -1e-6))

  def test_no_mans_land_takes_its_own_earth_in_place_of_the_seasons_and_not_on_top_of_it(self):
    straw = (0.72, 0.62, 0.42)
    colour = np.array([[straw, straw, straw, straw]], dtype=np.float32)
    shelled = np.array([[0.0, 0.5, 1.0, 1.0]], dtype=np.float32)
    deep = colour.copy()
    ground.deepen(deep, (1.5, 1.45), None, shelled, (2.0, 1.5))
    # a texel that is all front is as the front's pair alone makes it, whatever the season's
    alone = colour.copy()
    ground.deepen(alone, (2.0, 1.5))
    np.testing.assert_allclose(deep[0, 2], alone[0, 2], atol=1e-6)
    np.testing.assert_allclose(deep[0, 3], alone[0, 3], atol=1e-6)
    # none of it, and it is the season's alone
    plain = colour.copy()
    ground.deepen(plain, (1.5, 1.45))
    np.testing.assert_allclose(deep[0, 0], plain[0, 0], atol=1e-6)
    # half of it lies between the two, darker than the one and lighter than the other
    self.assertLess(deep[0, 2].mean(), deep[0, 1].mean())
    self.assertLess(deep[0, 1].mean(), deep[0, 0].mean())
    # no pair of its own: the front is as the rest; and winter, none, leaves it all as it was
    same = colour.copy()
    ground.deepen(same, (1.5, 1.45), None, shelled, None)
    np.testing.assert_allclose(same, np.broadcast_to(plain[0, 0], same.shape), atol=1e-6)
    winter = colour.copy()
    ground.deepen(winter, None, None, shelled, None)
    np.testing.assert_array_equal(winter, colour)

  def test_the_earth_is_not_deepened_where_the_texels_are_kept(self):
    straw = (0.72, 0.62, 0.42)
    colour = np.array([[straw, straw, straw, straw]], dtype=np.float32)
    keep = np.array([[0.0, 0.25, 1.0, 0.0]], dtype=np.float32)
    deep, plain = colour.copy(), colour.copy()
    ground.deepen(deep, (1.5, 1.45), None, None, None, keep)
    ground.deepen(plain, (1.5, 1.45))
    np.testing.assert_array_equal(deep[0, 2], colour[0, 2])  # a kept texel is as it was
    np.testing.assert_array_equal(deep[0, 0], plain[0, 0])  # one that is not is deepened as it would be
    np.testing.assert_allclose(deep[0, 1], colour[0, 1] + (plain[0, 1] - colour[0, 1]) * 0.75, atol=1e-5)
    # with no keep the pass is the same as it was
    none = colour.copy()
    ground.deepen(none, (1.5, 1.45), None, None, None, None)
    np.testing.assert_array_equal(none, plain)

  def test_the_citys_terraces_keep_their_colours_through_the_earths_pass(self):
    from unittest import mock
    from terrainfu import london
    mock.patch.object(london, "PlotData").start()
    self.addCleanup(mock.patch.stopall)
    pixels, size = 32, (320.0, 320.0)
    preset = ground.season_preset(ground.PRESETS["london"], "summer")
    drawn = np.zeros((pixels * london.SUPER, pixels * london.SUPER), dtype=np.uint8)
    drawn[16:40, 16:40] = 1 + london.KINDS.index("tile")
    town = london.City(np.zeros((pixels, pixels), dtype=np.uint8), "houses.list", np.ones((pixels, pixels), dtype=np.float32), size,
                       pixels, preset, 7)
    self.assertIsNone(town.kept)
    colour = np.zeros((pixels, pixels, 3), dtype=np.float32)
    with mock.patch.object(london, "plots", return_value=drawn), mock.patch.object(london, "PlotData"):
      town.land(colour, np.ones((pixels, pixels), dtype=np.float32), np.zeros((pixels, pixels), dtype=np.float32),
                np.zeros((pixels, pixels), dtype=np.float32))
    roof = np.array(preset["london"]["plots"]["tile"], dtype=np.float32) / 255.0
    inside = colour[10:18, 10:18].copy()
    self.assertEqual(town.kept.shape, (pixels, pixels))
    self.assertTrue((town.kept[9:19, 9:19] > 0.99).all())
    self.assertEqual(float(town.kept[0:4, 0:4].max()), 0.0)
    before = colour.copy()
    ground.deepen(colour, preset["earth"], None, None, None, town.kept)
    np.testing.assert_array_equal(colour[10:18, 10:18], inside)  # the roofs are as painted, redder than green as they are
    self.assertGreater(float((roof[0] - roof[1])), 0.0)
    # without the keep the same pass would have darkened them
    unkept = before.copy()
    ground.deepen(unkept, preset["earth"])
    self.assertLess(float(unkept[10:18, 10:18].mean()), float(inside.mean()))

  def test_londons_plots_drawn_in_windows_are_the_whole_pictures(self):
    import tempfile
    import londonfu
    from terrainfu import london
    from terrainfu.window import Window
    names = [f"{n}.obj" for n in londonfu.model_names()]
    rng = np.random.default_rng(5)
    far = np.array([i for i, n in enumerate(londonfu.model_names()) if n.startswith("far")])
    near = names.index("near0.obj")
    records = [(float(rng.uniform(-90, 90)), float(rng.uniform(-90, 90)), 0.0, int(rng.integers(0, 65536)), int(rng.choice(far)), near) for _ in range(60)]
    records += [(0.0, 0.0, 0.0, 1000, names.index("shed.obj"), 255)]
    with tempfile.TemporaryDirectory() as folder:
      path = f"{folder}/list"
      londonfu.write_list(path, names, records)
      data = london.PlotData(path, 5)
    size, pixels = (200.0, 200.0), 200
    whole = london.plots(data, size, pixels)
    self.assertGreater(int((whole > 0).sum()), 0)
    # a tile is painted with a halo, as `tiled` does: a polygon that leaves the canvas is rasterized as it is clipped, so that the canvas's own edge rows are not the
    # whole's, and the halo holds them
    halo = 80
    for rows, cols in (((0, 70), (0, 200)), ((70, 130), (30, 160)), ((100, 130), (90, 110))):
      window = Window.around(pixels, rows, cols, halo)
      part = london.plots(data, size, pixels, window)[rows[0] - window.r0:rows[1] - window.r0, cols[0] - window.c0:cols[1] - window.c0]
      np.testing.assert_array_equal(part, whole[rows[0]:rows[1], cols[0]:cols[1]])

  def test_the_maps_presets_deepen_the_earth_by_season_and_winter_does_not(self):
    for name in ("picardy", "verdun", "st-mihiel", "argonne", "flanders", "vosges", "grappa", "london"):
      summer = ground.season_preset(ground.PRESETS[name], "summer")
      self.assertEqual(summer["earth"], (1.5, 1.45), name)
      self.assertEqual(summer["front_earth"], (2.0, 1.5), name)
      self.assertEqual(ground.season_preset(ground.PRESETS[name], "autumn")["earth"], (1.25, 1.25), name)
      self.assertEqual(ground.season_preset(ground.PRESETS[name], "spring")["front_earth"], (1.6, 1.4), name)
      winter = ground.season_preset(ground.PRESETS[name], "winter")
      self.assertIsNone(winter["earth"], name)
      self.assertIsNone(winter["front_earth"], name)
    # and the preset's own seasons kept what they had: picardy's autumn still has its girdle
    self.assertIn("girdle", ground.season_preset(ground.PRESETS["picardy"], "autumn"))

  def test_a_presets_earth_deepens_the_fields_and_leaves_the_roads_to_their_colour(self):
    terrain = np.zeros((65, 65, 3))
    terrain[50:55, :, 0] = 1.0  # a road running east and west, in the south
    args = (np.zeros((16, 16)), terrain, (6400, 6400), (0, 100), 128)
    plain, _, _ = ground.ground(*args, self.preset, 2)
    deep, _, _ = ground.ground(*args, {**self.preset, "earth": (1.5, 1.45)}, 2)
    # the road's colour is laid after the earth is deepened; the fields about it are darker
    np.testing.assert_allclose(deep[102:108, 50:70], plain[102:108, 50:70], atol=1e-6)
    self.assertLess(deep[:90].mean(), plain[:90].mean() - 0.01)
    # and the same without it as before, with the seed's layout unmoved: only the colour differs
    again, _, _ = ground.ground(*args, {**self.preset, "earth": (1.0, 1.0)}, 2)
    np.testing.assert_array_equal(again, plain)

  def test_earth_is_an_option_of_the_painter(self):
    p = argparse.ArgumentParser()
    ground.add_arguments(p)
    args = p.parse_args(["h.png", "o.jpg", "--size", "1", "1", "--z-range", "0", "1", "--earth", "1.5", "1.45"])
    self.assertEqual(args.earth, [1.5, 1.45])
    self.assertEqual(p.parse_args(["h.png", "o.jpg", "--size", "1", "1", "--z-range", "0", "1", "--front-earth", "2", "1.5"]).front_earth, [2.0, 1.5])
    self.assertIsNone(p.parse_args(["h.png", "o.jpg", "--size", "1", "1", "--z-range", "0", "1"]).earth)

  def test_flat_ground_lies_at_the_bands_low_over_its_span_in_the_height_image(self):
    # the parallax plane: where the relief less its blur is 0 m, of the band from black to white
    self.assertAlmostEqual(ground.flat_height((-5.0, 2.0)), 5.0 / 7.0)
    self.assertAlmostEqual(ground.flat_height((-6.0, 3.0)), 2.0 / 3.0)
    self.assertAlmostEqual(ground.flat_height((-8.0, 3.0)), 8.0 / 11.0)
    flat = np.zeros((16, 16))
    pixels = 128
    _, _, height, band = ground.relief(flat, np.zeros((pixels, pixels), dtype=np.float32), None, (512, 512), (0, 100), 184.0, pixels,
                                       {**self.preset, "undulation": (0.0, 40.0), "relief": 0.0}, 4)
    self.assertAlmostEqual(float(np.median(height)), ground.flat_height(band), delta=1.0 / 255)

  def test_the_fronts_relief_is_painted_steeper_in_the_normal_map_alone(self):
    # a low roughness takes the craters' depth from the front, and --front-relief gives it back to the normals, and not to the
    # height that parallax reads
    class Shelled:
      pass

    flat = np.zeros((16, 16))
    zeros = np.zeros((128, 128), dtype=np.float32)
    shelled = Shelled()
    shelled.alpha = np.ones_like(zeros)
    shelled.specular = np.full_like(zeros, 0.5)
    shelled.height = np.zeros_like(zeros)
    shelled.height[40:90, 40:90] = -8.0 * np.hanning(50)[:, None] * np.hanning(50)[None, :]
    masks = (zeros, zeros, zeros, shelled)
    preset = {**self.preset, "undulation": (0.0, 40.0)}

    def painted(gain):
      normal, _, height, _ = ground.relief(flat, shelled.height, masks, (512, 512), (0, 100), 184.0, 128, preset, 4,
                                           roughness=1.5, front_relief=gain)
      n = normal[40:90, 40:90] * 2 - 1
      return float((np.hypot(n[..., 0], n[..., 1]) / n[..., 2]).mean()), height

    plain, plain_height = painted(1.0)
    steep, steep_height = painted(3.0)
    self.assertGreater(plain, 0.02)
    self.assertAlmostEqual(steep / plain, 3.0, delta=0.2)
    np.testing.assert_array_equal(plain_height, steep_height)

  def test_rows_enter_the_relief_for_the_materials_roughness_and_where_the_texels_hold_them(self):
    flat = np.zeros((16, 16))

    def furrows(period, roughness):
      # what the rows add to the crops' height: the crops with the roughness 1, less those with the roughness asked
      preset = {**self.preset, "row_spacing": (period, period)}
      args = (flat, None, (1024, 1024), (0, 100), 128, preset, 3)
      return ground.ground(*args)[1] - ground.ground(*args, roughness=roughness)[1]

    # 8 m texels: a row every 48 m is 6 texels, which they hold, and every 24 m is 3, which they do not
    held, lost = furrows(48.0, 4.0), furrows(24.0, 4.0)
    self.assertGreater(float(held.std()), 0.01)
    self.assertLess(float(lost.std()), 1e-6)
    # a roughness of 4 leaves a quarter of the depth, and 2 a half: 3/4 and 1/2 are taken away
    self.assertAlmostEqual(float(held.std() / furrows(48.0, 2.0).std()), 1.5, delta=0.02)
    # and the colours are not touched by either
    colours = [ground.ground(flat, None, (1024, 1024), (0, 100), 128, {**self.preset, "row_spacing": (p, p)}, 3,
                             roughness=r)[0] for p, r in ((24.0, 1.0), (24.0, 4.0))]
    np.testing.assert_array_equal(colours[0], colours[1])

  def test_holds_fades_a_wave_in_from_three_and_a_half_texels_to_five(self):
    self.assertEqual(float(ground.holds(2.5, 1.0)), 0.0)
    self.assertEqual(float(ground.holds(3.5, 1.0)), 0.0)
    self.assertAlmostEqual(float(ground.holds(4.25, 1.0)), 0.5, places=6)
    self.assertEqual(float(ground.holds(5.0, 1.0)), 1.0)
    self.assertEqual(float(ground.holds(40.0, 8.0)), 1.0)

  def test_main_writes_the_height_as_an_image_of_its_own(self):
    import tempfile, os
    from PIL import Image
    with tempfile.TemporaryDirectory() as d:
      heights = os.path.join(d, "heights.png")
      Image.fromarray((np.tile(np.linspace(0, 255, 16), (16, 1))).astype(np.uint8), "L").save(heights)
      out, jpg, png, norm = (os.path.join(d, n) for n in ("ground.jpg", "ground_height.jpg", "ground_height.png",
                                                          "ground_norm.jpg"))
      base = ["ground", heights, out, "--size", "1000", "1000", "--z-range", "0", "100", "--pixels", "64"]
      self.assertEqual(terrainfu.main(base + ["--normalmap", norm, "--height-image", jpg]), 0)
      self.assertEqual(terrainfu.main(base + ["--height-image", png]), 0)
      # the height is a grayscale image, and the normal map holds none of it
      self.assertEqual(read_image(jpg).mode, "L")
      self.assertEqual(read_image(png).mode, "L")
      levels = np.asarray(read_image(png))
      self.assertGreater(int(levels.max()), int(levels.min()))
      self.assertEqual(read_image(norm).mode, "RGB")
      # the range is two percentiles, the low below the high
      with contextlib.redirect_stderr(io.StringIO()):
        for bad in (["2", "2"], ["3", "-3"]):
          self.assertEqual(terrainfu.main(base + ["--height-image", png, "--height-range", *bad]), 1)
        self.assertEqual(terrainfu.main(base + ["--height-image", png, "--height-detail", "0"]), 1)
        self.assertEqual(terrainfu.main(base + ["--normalmap", norm, "--roughness", "0"]), 1)

  def test_main_writes_the_normal_specular_and_height_at_the_textures_size(self):
    import tempfile, os
    from PIL import Image
    with tempfile.TemporaryDirectory() as d:
      heights = os.path.join(d, "heights.png")
      Image.fromarray((np.tile(np.linspace(0, 255, 16), (16, 1))).astype(np.uint8), "L").save(heights)
      out, norm, spec, height = (os.path.join(d, n) for n in ("ground.jpg", "ground_norm.jpg", "ground_spec.jpg",
                                                              "ground_height.png"))
      base = ["ground", heights, out, "--size", "1000", "1000", "--z-range", "0", "100", "--pixels", "64"]
      self.assertEqual(terrainfu.main(base + ["--normalmap", norm, "--specularmap", spec, "--height-image", height]), 0)
      for path in (out, norm, spec, height):
        self.assertEqual(read_image(path).size, (64, 64))
      # any one of them alone, and none is smaller, as there is no option to ask it
      os.remove(height)
      self.assertEqual(terrainfu.main(base + ["--height-image", height]), 0)
      self.assertEqual(read_image(height).size, (64, 64))
      with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
        terrainfu.main(base + ["--relief-pixels", "32"])

  def test_true_parallax_is_the_depth_in_texels_squared(self):
    # a height 8 m from black to white, 2 m a texel: 4 texels deep, which is the parallax 2, squared
    self.assertAlmostEqual(ground.true_parallax((-3.0, 5.0), 2.0), 2.0)
    self.assertAlmostEqual(ground.true_parallax((1.0, 1.0), 2.0), 0.0)
    # and the default band's 7 m, at the 1.98 m of Cappy's texel, is 1.88
    self.assertAlmostEqual(ground.true_parallax((-5.0, 2.0), 16224 / 8192), 1.88, places=2)

  def test_relief_height_is_the_fine_relief_in_a_band_of_metres(self):
    flat = np.zeros((16, 16))
    pixels, size = 128, 6400  # 50 m a texel: a blur of 60 m is a texel or so wide
    x = np.arange(pixels)[None, :] * np.ones((pixels, 1))
    swell = (8.0 * np.sin(x / pixels * 2 * np.pi * 2)).astype(np.float32)  # 8 m high and 3200 m between crests
    pit = np.zeros((pixels, pixels), np.float32)
    pit[60:63, 40:43] = -3.0  # a crater, 150 m across and 3 m deep
    _, _, height, band = ground.relief(flat, swell + pit, None, (size, size), (0, 100), 184.0, pixels, self.preset, 4, 100.0,
                                       (-2.5, 2.5))
    self.assertEqual(band, (-2.5, 2.5))
    self.assertEqual(height.shape, (pixels, pixels))
    # the broad swell is not in it: a crest and a trough stand at the same height, give or take the undulation, but the
    # crater is far below them
    crest, trough = float(height[:, 28:36].mean()), float(height[:, 92:100].mean())
    self.assertLess(abs(crest - trough), 0.1)
    self.assertLess(float(height[60:63, 40:43].mean()), crest - 0.25)
    # the band is clipped at both ends
    _, _, narrow, _ = ground.relief(flat, swell + pit, None, (size, size), (0, 100), 184.0, pixels, self.preset, 4, 100.0,
                                    (-0.5, 0.5))
    self.assertGreater(float((narrow <= 0).mean()), float((height <= 0).mean()))
    self.assertEqual((float(narrow.min()), float(narrow.max())), (0.0, 1.0))

  def test_main_writes_a_jpeg(self):
    with tempfile.TemporaryDirectory() as d:
      heights, terrain, out = (str(Path(d) / n) for n in ("heights.png", "terrain.png", "ground.jpg"))
      Image.fromarray(np.zeros((8, 8), dtype=np.uint8), "L").save(heights)
      Image.fromarray(np.zeros((8, 8, 3), dtype=np.uint8), "RGB").save(terrain)
      args = ["ground", heights, out, "--size", "2000", "2000", "--z-range", "0", "50", "--terrain", terrain]
      self.assertEqual(terrainfu.main(args + ["--pixels", "64"]), 0)
      image = read_image(out)
      self.assertEqual((image.format, image.size), ("JPEG", (64, 64)))
      self.assertEqual(terrainfu.main(args + ["--pixels", "8"]), 1)
      with contextlib.redirect_stderr(io.StringIO()):
        rectangle = args[:4] + ["1000", "2000"] + args[6:]
        self.assertEqual(terrainfu.main(rectangle + ["--pixels", "64"]), 1)

      maps = [str(Path(d) / n) for n in ("ground_norm.jpg", "ground_spec.jpg")]
      self.assertEqual(terrainfu.main(args + ["--pixels", "64", "--normalmap", maps[0], "--specularmap", maps[1]]), 0)
      for path in maps:
        self.assertEqual(read_image(path).size, (64, 64))


  def test_main_takes_the_road_widths_and_refuses_what_it_cannot_use(self):
    with tempfile.TemporaryDirectory() as d:
      heights, terrain, main, small, out = (str(Path(d) / n) for n in ("heights.png", "terrain.png", "main.png", "small.png", "ground.jpg"))
      Image.fromarray(np.zeros((8, 8), dtype=np.uint8), "L").save(heights)
      red = np.zeros((65, 65, 3), dtype=np.uint8)
      red[30:34, :, 0] = 255
      red[50:54, :, 0] = 255
      Image.fromarray(red, "RGB").save(terrain)
      lacking = red.copy()
      lacking[48:56, :, 0] = 0
      Image.fromarray(lacking, "RGB").save(main)
      Image.fromarray(red[:32, :32], "RGB").save(small)
      args = ["ground", heights, out, "--size", "1000", "1000", "--z-range", "0", "50", "--pixels", "256"]
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(args + ["--terrain", terrain, "--road-width", "5", "9", "--main-roads", main]), 0)
        self.assertEqual(terrainfu.main(args + ["--terrain", terrain, "--road-width", "6", "--road-main-over", "0"]), 0)
        for bad in (["--terrain", terrain, "--road-width", "0"], ["--terrain", terrain, "--road-width", "5", "6", "7"],
                    ["--terrain", terrain, "--road-width", "6", "--road-main-over", "-1"],
                    ["--terrain", terrain, "--road-width", "6", "--main-roads", small], ["--road-width", "6"]):
          self.assertEqual(terrainfu.main(args + bad), 1, bad)

  def test_the_same_seed_paints_the_same_land_at_any_size(self):
    terrain = np.zeros((65, 65, 3), dtype=np.float32)
    terrain[5:25, 5:25, 1] = 1.0  # a wood
    terrain[:, 40:43, 2] = 1.0  # a river
    terrain[50:52, :, 0] = 1.0  # a road
    paint = lambda pixels, seed: ground.ground(np.zeros((16, 16)), terrain, (4000, 4000), (0, 100), pixels, self.preset,
                                               seed)[0]
    coarse = paint(128, 7)
    # the finer is the coarser, but for each texel's own grain and their edges; another seed is other land
    alike = float(np.abs(ground.shrink(paint(256, 7), 2) - coarse).mean())
    self.assertLess(alike, 0.4 * float(np.abs(paint(128, 8) - coarse).mean()))

  def test_a_finer_texture_shows_a_roads_verges_and_ruts(self):
    terrain = np.zeros((257, 257, 3), dtype=np.float32)
    terrain[127:130, :, 0] = 1.0  # a road three pixels wide, 12 units, east and west across the middle
    preset = {**self.preset, "detail": {**self.preset["detail"], "verge": ((0, 0, 255), 3.0)}}

    def rows(pixels):
      """Each row's distance from the road's middle, and its mean colour."""
      rgb, _, _ = ground.ground(np.zeros((16, 16)), terrain, (1024, 1024), (0, 100), pixels, preset, 3)
      return np.abs(512 - (np.arange(pixels) + 0.5) * 1024 / pixels), rgb.mean(axis=1)

    # a unit a texel: the ruts darken two lanes a little in from the road's edges, and the verge runs beyond them
    y, fine = rows(1024)
    light = fine.mean(axis=1)
    self.assertGreater(float(light[np.argmin(y)] - light[y < 7].min()), 0.08)
    self.assertGreater(float(fine[(y > 6) & (y < 12), 2].max()), 0.7)
    # four units a texel: no ruts, and the verge only in part
    y, coarse = rows(256)
    self.assertLess(float(np.ptp(coarse[y < 5].mean(axis=1))), 1e-6)
    self.assertLess(float(coarse[(y > 6) & (y < 12), 2].max()), 0.6)

  @staticmethod
  def runs(edge, column):
    """The lengths, in texels, of the stretches of a column that lie within a road, from the north."""
    inside = np.concatenate(([False], np.asarray(edge[:, column]) < 0, [False]))
    steps = np.flatnonzero(np.diff(inside.astype(int)))
    return [int(b - a) for a, b in zip(steps[::2], steps[1::2])]

  @staticmethod
  def narrowed(red, widths, apart=None):
    """The edge distances of the roads of a terrain map of red 257 pixels across, 4 units each, at a texel a unit, and the
    widths that are painted."""
    widths.apart = apart
    return ground.painted_road_edges(red, 1024, 1.0, widths)

  def three_roads(self):
    """Three east-west roads of 3, 2 and 4 pixels, 4 units each, which come to different widths as painted."""
    red = np.zeros((257, 257), dtype=np.float32)
    for top, width in ((30, 3), (70, 2), (110, 4)):
      red[top:top + width, :] = 1.0
    return red

  def asked(self, **keys):
    import argparse
    return argparse.Namespace(**keys)

  def test_the_widths_a_command_asks_for_are_made_in_one_place(self):
    from terrainfu import roadwidths
    red = np.zeros((16, 16, 3), dtype=np.float32)
    red[4:6, :, 0] = 1.0
    self.assertEqual(roadwidths.from_arguments(self.asked(), red, ValueError), (None, None))
    self.assertEqual(roadwidths.from_arguments(self.asked(road_width=None), red, ValueError), (None, None))
    widths, deep = roadwidths.from_arguments(self.asked(road_width=[6.0]), red, ValueError)
    self.assertEqual((widths.side, widths.main, widths.main_over, widths.square), (6.0, 6.0, roadwidths.ROAD_MAIN_OVER, roadwidths.ROAD_SQUARE))
    self.assertIsNone(widths.apart)
    self.assertIsNone(deep)
    widths, deep = roadwidths.from_arguments(self.asked(road_width=[6.0, 8.0], road_main_over=0.0, road_square=3.0), red, ValueError, 100.0)
    self.assertEqual((widths.side, widths.main, widths.main_over, widths.square), (6.0, 8.0, 0.0, 3.0))
    self.assertEqual((deep.size, deep.pixels), (100.0, roadwidths.ROAD_PIXELS))
    self.assertIsNone(deep.water)

  def test_the_widths_a_command_asks_for_are_refused_in_the_commands_own_error(self):
    from PIL import Image
    from terrainfu import roadwidths
    red = np.zeros((16, 16, 3), dtype=np.float32)
    for bad in ([6.0, 8.0, 9.0], [0.0], [-1.0]):
      with self.assertRaisesRegex(KeyError, "larger than 0"):
        roadwidths.from_arguments(self.asked(road_width=bad), red, KeyError)
    with self.assertRaisesRegex(KeyError, "larger than 0"):
      roadwidths.from_arguments(self.asked(road_width=[6.0], road_main_over=-1.0), red, KeyError)
    with tempfile.TemporaryDirectory() as folder:
      path = str(Path(folder) / "houses.png")
      Image.new("RGB", (8, 8)).save(path)
      with self.assertRaisesRegex(KeyError, "as large as the terrain map"):
        roadwidths.from_arguments(self.asked(road_width=[6.0], main_roads=path), red, KeyError)
      Image.new("RGB", (16, 16)).save(path)
      widths, _ = roadwidths.from_arguments(self.asked(road_width=[6.0], main_roads=path), red, KeyError)
      self.assertEqual(widths.apart.shape, (16, 16))

  def test_a_road_is_painted_as_narrow_as_asked_and_never_wider_than_it_is(self):
    red = self.three_roads()
    plain = self.runs(ground.road_edge_distance(red, 1024, 1.0), 600)
    self.assertEqual(len(plain), 3)
    self.assertTrue(plain[1] < plain[0] < plain[2], plain)
    # all of them 6 wide
    narrow = self.runs(self.narrowed(red, ground.RoadWidths(6.0))[0], 600)
    self.assertEqual(len(narrow), 3)
    for width in narrow:
      self.assertAlmostEqual(width, 6.0, delta=1.5)
    # side roads 5 wide, and main roads, those painted wider than the narrowest one, 9, as painted
    classes = self.runs(self.narrowed(red, ground.RoadWidths(5.0, 9.0, plain[1] + 1.0))[0], 600)
    self.assertEqual(len(classes), 3)
    self.assertAlmostEqual(classes[0], 9.0, delta=1.5)
    self.assertAlmostEqual(classes[1], 5.0, delta=1.5)
    self.assertAlmostEqual(classes[2], 9.0, delta=1.5)
    # none are main roads where the map's roads are drawn alike, and none is wider than it was painted
    alike = self.runs(self.narrowed(red, ground.RoadWidths(5.0, 9.0, 0.0))[0], 600)
    for width, was in zip(alike, plain):
      self.assertAlmostEqual(width, min(9, was), delta=1.5)
    for was, width in zip(plain, self.runs(self.narrowed(red, ground.RoadWidths(40.0, 60.0, 100.0))[0], 600)):
      self.assertTrue(was - 3 <= width <= was, (was, width))

  def test_a_road_painted_wider_in_places_has_one_width_along_it_and_a_narrow_place_stays_narrow(self):
    red = np.zeros((257, 257), dtype=np.float32)
    red[126:130, :200] = 1.0  # four pixels wide, 16 units, for the first 800 units
    red[127:129, 200:] = 1.0  # then two, 8, to the end
    plain = ground.road_edge_distance(red, 1024, 1.0)
    now = [self.runs(plain, c)[0] for c in (300, 900)]
    self.assertLess(now[1], now[0] - 4)
    # the branch is a main road, over 9 as painted along most of its length, so it is 12 wide where it is painted wider than that
    edge, width = self.narrowed(red, ground.RoadWidths(6.0, 12.0, 9.0))
    self.assertAlmostEqual(self.runs(edge, 300)[0], 12.0, delta=1.5)
    self.assertTrue(now[1] - 3 <= self.runs(edge, 900)[0] <= now[1], (now, self.runs(edge, 900)))
    self.assertAlmostEqual(float(width[512, 300]), 12.0, delta=0.5)

  def test_a_narrowed_road_is_as_narrow_beside_a_crossing_and_a_square_is_kept(self):
    red = np.zeros((257, 257), dtype=np.float32)
    red[126:129, :] = 1.0  # east and west, the middle of the map
    red[:, 60:63] = 1.0  # north and south, 240 units from its west edge
    red[190:230, 180:230] = 1.0  # a square, 200 units by 160, in the south east
    plain = ground.road_edge_distance(red, 1024, 1.0)
    edge, _ = self.narrowed(red, ground.RoadWidths(6.0))
    # the east-west road, 60 and 400 units from the crossing, and the north-south one, 150 units north of it, are 6 wide
    for column in (300, 650):
      self.assertAlmostEqual(self.runs(edge, column)[0], 6.0, delta=1.5)
    across = [int(w) for w in self.runs(edge.T, 150)]
    self.assertAlmostEqual(across[0], 6.0, delta=1.5)
    # the square is as it was drawn, its middle deep within, and its extent that of the plain edge
    self.assertLess(float(edge[840, 820]), -30.0)
    self.assertLess(abs(self.runs(edge, 820)[-1] - self.runs(plain, 820)[-1]), 3)

  def test_a_gap_of_under_three_texels_and_a_hole_under_a_roads_width_squared_are_filled(self):
    from terrainfu.roadwidths import fill_slivers

    def edge(mask):
      return np.where(mask, -1.0, 1.0).astype(np.float32)

    # two bands of road with a gap of two texels between them, and another with three
    mask = np.zeros((60, 60), dtype=bool)
    mask[10:20, :] = mask[22:32, :] = True
    mask[40:50, :] = mask[53:58, :] = True
    out = fill_slivers(edge(mask), 1.0, 36.0)
    self.assertTrue((out[20:22, 5:55] < 0).all())
    self.assertTrue((out[50:53, 5:55] > 0).all())
    # a hole of 4 by 4 at a texel a unit is 16 square units, under a road of 6's 36, and one of 8 by 8 is 64
    mask = np.zeros((80, 80), dtype=bool)
    mask[10:70, 10:70] = True
    mask[20:24, 20:24] = False
    mask[40:48, 40:48] = False
    out = fill_slivers(edge(mask), 1.0, 36.0)
    self.assertTrue((out[20:24, 20:24] < 0).all())
    self.assertTrue((out[41:47, 41:47] > 0).all())  # its corners are rounded a texel
    # what is not a gap or a hole is as it was, and an open end is not closed
    mask = np.zeros((60, 60), dtype=bool)
    mask[20:30, 10:50] = True
    self.assertTrue(np.array_equal(fill_slivers(edge(mask), 1.0, 36.0), edge(mask)))

  def test_the_roads_that_the_main_map_lacks_are_back_roads_whatever_their_width(self):
    # two roads of 4 pixels: the second is the one that the map of main roads does not have
    red = np.zeros((257, 257), dtype=np.float32)
    red[30:34, :] = 1.0
    red[110:114, :] = 1.0
    main = red.copy()
    main[100:120, :] = 0.0
    classes = self.runs(self.narrowed(red, ground.RoadWidths(5.0, 9.0, 0.0), np.clip(red - main, 0.0, 1.0))[0], 600)
    self.assertEqual(len(classes), 2)
    self.assertAlmostEqual(classes[0], 9.0, delta=1.5)
    self.assertAlmostEqual(classes[1], 5.0, delta=1.5)

  def test_a_narrowed_road_is_painted_and_sunk_where_it_is_narrow(self):
    terrain = np.zeros((257, 257, 3), dtype=np.float32)
    terrain[127:130, :, 0] = 1.0  # three pixels, 12 units, east and west across the middle
    preset = {**self.preset, "detail": {**self.preset["detail"], "verge": ((0, 0, 255), 3.0)}}
    heights = np.zeros((16, 16))
    road = np.array(preset["road"]) / 255.0
    painted = lambda rgb: int((np.abs(rgb[:, 512] - road).sum(axis=1) < 0.12).sum())
    plain, _, wide = ground.ground(heights, terrain, (1024, 1024), (0, 100), 1024, preset, 3)
    thin, _, narrow = ground.ground(heights, terrain, (1024, 1024), (0, 100), 1024, preset, 3, road_widths=ground.RoadWidths(6.0))
    # the colour is painted narrower, and the mask that the relief sinks and shines is as narrow as the road is painted
    self.assertLess(painted(thin), painted(plain) - 3)
    self.assertAlmostEqual(float((narrow[0][:, 512] > 0.5).sum()), 6.0, delta=1.5)
    self.assertGreater(float((wide[0][:, 512] > 0.5).sum()), 9.0)


@unittest.skipUnless(front, "terrainfu front needs numpy, scipy and Pillow")
class FrontTest(unittest.TestCase):
  SIZE = (4000, 4000)
  PIXELS = 256

  @classmethod
  def setUpClass(cls):
    cls.preset = ground.PRESETS["farmland"]
    # a band down the middle, whose core is 1 and which fades to nothing over some pixels either side
    x = np.abs(np.arange(64) - 31.5)
    cls.band = np.tile(np.clip(1.0 - (x - 4.0) / 8.0, 0.0, 1.0), (64, 1)).astype(np.float32)

  def painted(self, band=None, seed=5, terrain=None):
    return ground.ground(np.zeros((16, 16)), terrain, self.SIZE, (0, 100), self.PIXELS, self.preset, seed,
                         self.band if band is None else band)

  def test_the_front_is_painted_only_where_the_mask_is(self):
    plain, plain_crops, _ = ground.ground(np.zeros((16, 16)), None, self.SIZE, (0, 100), self.PIXELS, self.preset, 5)
    rgb, crops, masks = self.painted()
    # the fields are untouched, bit for bit, well clear of the band: it reaches 12 mask pixels, 190 texels, from the middle
    for far in (slice(0, 40), slice(216, 256)):
      self.assertTrue(np.array_equal(plain[:, far], rgb[:, far]))
      self.assertTrue(np.array_equal(plain_crops[:, far], crops[:, far]))
    # inside, the earth is browns and greys with the fields' greens gone, and craters stand and sink
    core = rgb[:, 100:156].reshape(-1, 3)
    self.assertTrue(np.all(core[:, 0] >= core[:, 2] - 0.02), "no blue earth")
    self.assertLess(float((core[:, 1] - core[:, 0]).mean()), 0.0)
    self.assertGreater(float(crops[:, 100:156].std()), 0.3)
    self.assertLess(float(crops[:, 100:156].min()), -1.0)
    self.assertEqual(masks[-1].alpha.shape, (self.PIXELS, self.PIXELS))

  def test_the_front_fades_out_at_its_edges(self):
    _, _, masks = self.painted()
    alpha = masks[-1].alpha
    row = alpha[100:150].mean(axis=0)
    self.assertGreater(float(row[128]), 0.99)
    self.assertLess(float(row[10]), 0.01)
    # it thins across the fade, never rising away from the middle
    half = row[128:]
    self.assertTrue(np.all(np.diff(half[:int(np.argmax(half < 0.01))]) <= 0.02))
    self.assertGreater(int(np.sum((row > 0.05) & (row < 0.95))), 20, "a few texels at least")

  def test_the_front_is_the_same_for_a_seed_and_not_for_another(self):
    a, b = self.painted(seed=5)[0], self.painted(seed=5)[0]
    self.assertTrue(np.array_equal(a, b))
    self.assertGreater(float(np.abs(a - self.painted(seed=6)[0]).mean()), 0.001)

  def test_an_empty_mask_changes_nothing(self):
    plain, plain_crops, _ = ground.ground(np.zeros((16, 16)), None, self.SIZE, (0, 100), self.PIXELS, self.preset, 5)
    rgb, crops, _ = self.painted(band=np.zeros((8, 8), dtype=np.float32))
    self.assertTrue(np.array_equal(plain, rgb))
    self.assertTrue(np.array_equal(plain_crops, crops))

  def test_the_trenches_lie_along_the_cores_edges_and_break_at_rivers(self):
    terrain = np.zeros((65, 65, 3))
    terrain[20:24, :, 2] = 1.0  # a river across the band
    shelled = front.Front(self.band, self.SIZE, self.PIXELS, self.preset, 5, None, ground.at_texels(terrain, self.PIXELS)[..., 2])
    plain = front.Front(self.band, self.SIZE, self.PIXELS, self.preset, 5)
    # a trench sinks: much of the relief about the core's edge, at columns 91 and 164, is lower than anywhere inside
    self.assertLess(float(plain.height[:, 80:100].min()), float(plain.height[:, 120:136].min()) + 0.5)
    # at the river, rows 80 to 96, there is less trench than in the same rows elsewhere
    self.assertGreater(float(plain.alpha[:, 60:90].mean()), 0.0)
    river = slice(78, 98)
    other = slice(150, 170)
    self.assertLess(float(shelled.height[river, 60:100].min()), 0.0)
    self.assertGreater(float(shelled.height[river, 60:100].min()), float(plain.height[other, 60:100].min()) - 6.0)

  def test_woods_in_the_front_are_stumps(self):
    terrain = np.zeros((65, 65, 3))
    terrain[:, :, 1] = 1.0
    plain, _, _ = ground.ground(np.zeros((16, 16)), terrain, self.SIZE, (0, 100), self.PIXELS, self.preset, 5)
    rgb, _, masks = self.painted(terrain=terrain)
    forest = np.array(self.preset["forest_floor"]) / 255.0
    self.assertLess(float(np.abs(plain[:, 100:156].mean(axis=(0, 1)) - forest).mean()), 0.06)
    self.assertGreater(float(np.abs(rgb[:, 100:156].mean(axis=(0, 1)) - forest).mean()), 0.05)
    # the wood the maps are painted by is gone from the middle of the band, and stands outside it
    self.assertLess(float(masks[1][:, 120:136].max()), 0.01)
    self.assertGreater(float(masks[1][:, :20].min()), 0.99)

  def test_craters_fill_with_water_that_shines(self):
    _, crops, masks = self.painted()
    _, specular, _, _ = ground.relief(np.zeros((16, 16)), crops, masks, self.SIZE, (0, 100), 184.0, self.PIXELS, self.preset, 5)
    shine = self.preset["front"]["shine"]
    pool = masks[-1].water > 0.9
    self.assertGreater(int(pool.sum()), 20)
    # the water shines as the preset says, but no more than 110 of 255: the seasons share the normal map, whose walls would throw the sun back in flecks
    self.assertGreater(shine["water"], front.POOL_SHINE)
    self.assertAlmostEqual(float(specular[..., 0][pool & (masks[-1].alpha > 0.99)].mean()), front.POOL_SHINE, delta=0.02)
    self.assertLessEqual(float(specular[..., 0][pool].max()), front.POOL_SHINE + 1e-6)
    self.assertLess(float(specular[:, :20, 0].mean()), 0.15, "the fields beside do not shine")

  def test_the_craters_lie_where_they_do_at_any_resolution(self):
    coarse = front.Front(self.band, self.SIZE, 256, self.preset, 5)
    fine = front.Front(self.band, self.SIZE, 512, self.preset, 5)
    other = front.Front(self.band, self.SIZE, 256, self.preset, 6)
    self.assertEqual(coarse.count, fine.count)
    core = slice(100, 156)
    a, b, c = coarse.height[:, core].ravel(), ground.shrink(fine.height, 2)[:, core].ravel(), other.height[:, core].ravel()
    self.assertGreater(np.corrcoef(a, b)[0, 1], 0.8)
    self.assertLess(abs(np.corrcoef(a, c)[0, 1]), 0.3)

  def test_draw_makes_a_kinked_band_clear_of_the_places(self):
    points = [(100, 3900, 200), (-300, 0, 240), (150, -3900, 180)]
    mask_ = front.draw(points, 8000, 256, wander=0.0)
    self.assertEqual((mask_.shape, mask_.dtype), ((256, 256), np.float32))
    self.assertTrue(np.array_equal(mask_, front.draw(points, 8000, 256, wander=0.0)))
    self.assertTrue(np.array_equal(front.draw(points, 8000, 256), front.draw(points, 8000, 256)))
    self.assertFalse(np.array_equal(front.draw(points, 8000, 256), front.draw(points, 8000, 256, seed=3)))
    # the core is 1 along the line and the mask 0 a long way off: the band is about 300 to 600 wide at its core
    middle = mask_[128]
    self.assertGreater(float(middle[int(256 * (8000 / 2 - 300) / 8000)]), 0.99)
    self.assertEqual(float(middle[:20].max()), 0.0)
    self.assertEqual(float(mask_[:, 250:].max()), 0.0)
    # it kinks: the line's x is west of the middle at y = 0, and east of it at the ends
    west = float(np.argmax(mask_[128])) * 8000 / 255 - 4000
    east = float(np.argmax(mask_[2])) * 8000 / 255 - 4000
    self.assertLess(west, east)
    # and where it is 0.8, between the trenches, no man's land is 300 to 600 across
    row = mask_[128] >= 0.8
    self.assertTrue(300 <= row.sum() * 8000 / 255 <= 620)

  def test_clear_woods_thins_the_green_with_the_mask(self):
    terrain = np.zeros((64, 64, 3), dtype=np.float32)
    terrain[..., 1] = 1.0
    cleared = front.clear_woods(terrain, self.band)
    self.assertEqual(float(cleared[:, 31:33, 1].max()), 0.0)
    self.assertEqual(float(cleared[:, :8, 1].min()), 1.0)
    self.assertTrue(np.all(cleared[..., [0, 2]] == 0.0))

  def test_mask_keeps_grass_out_of_the_front(self):
    terrain = np.zeros((64, 64, 3))
    grass = mask.fields(terrain, 1, self.band)
    self.assertLess(float(grass[:, 31:33].max()), 0.01)
    self.assertGreater(float(grass[:, :8].min()), 0.99)
    self.assertTrue(np.array_equal(mask.fields(terrain, 1), np.ones((64, 64))))

  def test_a_band_fades_as_a_drawn_front_does(self):
    drawn = front.draw([(0, 2000, 200), (0, -2000, 200)], 4000, 256)
    again = front.from_band(drawn >= 0.5, 4000)
    self.assertLess(float(np.abs(again - drawn).max()), 0.05)

  def test_a_bands_edges_are_a_half_and_its_trenches_inside_them(self):
    band = np.zeros((64, 64), dtype=bool)
    band[:, 28:36] = True
    mask = front.from_band(band, 6400)  # 100 units a pixel, so the mask is gone 225 units out
    row = mask[32]
    self.assertAlmostEqual(float(row[27] + row[28]), 1.0, places=5)
    self.assertLess(float(row[27]), 0.5)
    self.assertEqual(float(row[31]), 1.0)
    self.assertEqual(float(row[24]), 0.0)
    self.assertTrue(row[28] < front.LEVEL <= row[29])

  def test_an_empty_or_whole_band_is_no_front_or_all_front(self):
    self.assertEqual(float(front.from_band(np.zeros((8, 8), dtype=bool), 800).max()), 0.0)
    self.assertEqual(float(front.from_band(np.ones((8, 8), dtype=bool), 800).min()), 1.0)

  def test_main_draws_a_mask_and_paints_it(self):
    with tempfile.TemporaryDirectory() as d:
      heights, terrain, out, painted = (str(Path(d) / n) for n in ("heights.png", "terrain.png", "front.png", "ground.jpg"))
      Image.fromarray(np.zeros((8, 8), dtype=np.uint8), "L").save(heights)
      Image.fromarray(np.full((8, 8, 3), 255, dtype=np.uint8), "RGB").save(terrain)
      cleared = str(Path(d) / "clear.png")
      args = ["front", out, "--size", "4000", "--pixels", "64", "--point", "0", "2000", "200", "--point", "0", "-2000", "200"]
      self.assertEqual(terrainfu.main(args + ["--terrain", terrain, "--clear-woods", cleared]), 0)
      self.assertEqual(read_image(out).mode, "L")
      self.assertLess(read_image(cleared).getpixel((4, 4))[1], 100)
      self.assertEqual(read_image(cleared).getpixel((0, 4))[1], 255)
      self.assertEqual(terrainfu.main(["ground", heights, painted, "--size", "4000", "4000", "--z-range", "0", "50",
                                       "--pixels", "64", "--front", out]), 0)
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(["front", out, "--size", "4000", "--point", "0", "0"]), 1)
        self.assertEqual(terrainfu.main(["front", out, "--size", "4000", "--point", "0", "0", "100"]), 1)


@unittest.skipUnless(ground, "terrainfu ground needs numpy and scipy")
class AlpineTest(unittest.TestCase):

  SIZE = (4000, 4000)

  def land(self, season, snowline=None, terrain=None):
    """A mountainside that rises from 0 in the west to 2,000 m in the east, at 17 degrees or so."""
    heights = np.tile(np.linspace(0.0, 1.0, 33), (33, 1))
    preset = ground.season_preset(ground.PRESETS["alpine"], season)
    rgb, _, _ = ground.ground(heights, terrain, self.SIZE, (0, 1200), 256, preset, 5, snowline=snowline)
    return rgb

  def test_snow_lies_above_the_line_in_spring_and_not_in_summer(self):
    white = lambda rgb: (rgb.min(axis=2) > 0.7).mean(axis=0)  # the share of each column that is white
    spring = white(self.land("spring", 700))
    self.assertLess(spring[:80].max(), 0.02, "none far below the line")
    self.assertGreater(spring[-40:].mean(), 0.8, "white far above it")
    self.assertLess(white(self.land("summer", 700)).max(), 0.02)
    self.assertLess(white(self.land("autumn", 700))[-40:].mean(), spring[-40:].mean(), "autumn's line is higher")

  def test_the_line_moves_nothing_below_it(self):
    with_line, without = self.land("spring", 700), self.land("spring")
    self.assertTrue(np.array_equal(with_line[:, :60], without[:, :60]))

  def test_a_faint_blue_is_a_rivers_shingle(self):
    terrain = np.zeros((33, 33, 3))
    terrain[:, 4:8, 2] = 0.3
    bed, bare = self.land("spring", terrain=terrain), self.land("spring", terrain=np.zeros((33, 33, 3)))
    pale = np.array(ground.PRESETS["alpine"]["shingle"]) / 255.0
    at = slice(40, 56)
    self.assertLess(np.abs(bed[:, at] - pale).mean(), 0.5 * np.abs(bare[:, at] - pale).mean())


@unittest.skipUnless(ground, "terrainfu ground needs numpy, scipy and Pillow")
class CountryTest(unittest.TestCase):
  """What a preset paints besides its fields: `picardy`'s lie of the land, village girdle and shell holes."""

  SIZE = (2048, 2048)
  PIXELS = 512

  @classmethod
  def setUpClass(cls):
    from terrainfu import country
    cls.country = country
    cls.preset = ground.PRESETS["picardy"]

  def flat(self, value=(0.3, 0.4, 0.15)):
    return np.full((self.PIXELS, self.PIXELS, 3), value, dtype=np.float32)

  def test_what_is_measured_of_the_whole_picture_is_kept_by_name_in_the_inputs_store(self):
    """A copy of the heights, at another address, finds the measure that the first call made: the store is the inputs', and its keys name the measure."""
    heights = np.random.default_rng(1).random((65, 65)).astype(np.float32)
    store = {}
    first = self.country._land(heights, self.SIZE, (0, 60), 256, measures=store)
    (key,) = store
    held = store[key]
    again = self.country._land(heights.copy(), self.SIZE, (0, 60), 256, measures=store)
    self.assertEqual(len(store), 1)
    self.assertIs(store[key], held, "made once")
    self.assertTrue(all((a == b).all() for a, b in zip(first, again)))
    self.country._land(heights, self.SIZE, (0, 60), 256)
    self.assertEqual(len(store), 1, "without a store nothing is kept")

  def test_chalk_shows_on_a_rise_and_damp_in_a_hollow(self):
    y, x = np.mgrid[0:129, 0:129]
    heights = (0.5 + 0.2 * np.exp(-((x - 32) ** 2 + (y - 64) ** 2) / 60.0)
               - 0.2 * np.exp(-((x - 96) ** 2 + (y - 64) ** 2) / 60.0)).astype(np.float32)
    colour = self.flat((0.55, 0.45, 0.3))
    self.country.lie(colour, heights, self.SIZE, (0, 60), self.preset, 1)
    at = lambda col: colour[240:272, col * 4 - 16:col * 4 + 16].mean(axis=(0, 1))
    self.assertGreater(at(32)[2], at(64)[2], "paler on the rise")
    self.assertLess(at(96).sum(), at(64).sum(), "darker in the hollow")

  def test_paddocks_lie_about_a_village_and_not_on_an_airfield(self):
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    village = [("house", x, y, 0.0, 0.0, (10.0, 8.0)) for x in range(-90, 100, 30) for y in range(-90, 100, 30)]
    field = ground.kept_mask([(100.0, -200.0, 400.0, 200.0)], self.SIZE, self.PIXELS)
    before = colour.copy()
    self.country.girdle(colour, crops, village, self.SIZE, self.preset, 1, lambda x, y: ground.gardens(x, y, self.preset, 1),
                        field)
    changed = np.abs(colour - before).sum(axis=2) > 0.02
    self.assertTrue(changed[230:282, 230:282].mean() > 0.8, "the village's ground is painted")
    self.assertFalse(changed[:40, :40].any(), "far from it, none")
    self.assertFalse(changed[field].any(), "and none on the airfield")

  def test_shell_holes_thin_out_behind_the_front_and_keep_off_what_they_are_told(self):
    front = np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    front[:, :64] = 1.0
    keep = np.zeros((2048, 2048), dtype=bool)
    keep[:1024] = True  # the north half
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    self.country.holes(colour, crops, front, keep, self.SIZE, self.preset, 1)
    holed = crops != 0.0
    self.assertFalse(holed[:240].any(), "none where they are kept off")
    south = holed[272:]
    near, far = south[:, 68:180].mean(), south[:, 300:].mean()
    self.assertGreater(near, 2 * far)
    self.assertGreater(near, 0.01)

  def test_holes_and_hedges_stand_out_of_snow(self):
    front = np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    front[:, :64] = 1.0
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    through = np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    self.country.holes(colour, crops, front, np.zeros((2048, 2048), dtype=bool), self.SIZE, self.preset, 1, through)
    self.assertGreater(through.max(), 0.5)
    self.assertGreater(through[:, 68:180].mean(), 2 * through[:, 300:].mean())
    village = [("house", x, y, 0.0, 0.0, (10.0, 8.0)) for x in range(-90, 100, 30) for y in range(-90, 100, 30)]
    through[:] = 0.0
    self.country.girdle(colour, crops, village, self.SIZE, self.preset, 1,
                        lambda x, y: ground.gardens(x, y, self.preset, 1), None, through)
    self.assertGreater(through[200:312, 200:312].mean(), 0.1)
    self.assertFalse(through[:40, :40].any())

  def test_the_farmland_preset_has_none_of_them(self):
    for key in ("lie", "girdle", "scatter", "tracks", "squares", "row_breaks", "lengths", "ditch", "ponds", "rubble",
                "paths", "flood", "meadows", "ridges", "reeds", "summits", "terraces", "planted", "braids"):
      self.assertNotIn(key, ground.PRESETS["farmland"])
    for key in ("lie", "girdle", "scatter", "tracks", "squares", "row_breaks"):
      self.assertIn(key, self.preset)

  def test_every_preset_keeps_the_parcels_that_the_hedgerows_were_planted_along(self):
    for name, preset in ground.PRESETS.items():
      self.assertEqual(preset["parcel"], ground.PRESETS["farmland"]["parcel"], name)
      self.assertEqual(preset["seed"], ground.PRESETS["farmland"]["seed"], name)

  def test_a_strip_is_cut_unevenly_and_some_not_at_all(self):
    preset = ground.PRESETS["flanders"]
    farm = ground.Fields(np.random.default_rng(3), self.SIZE, preset)
    run = np.arange(-4000.0, 4000.0, 1.0, dtype=np.float32)
    cx = np.full(run.shape, 3, dtype=np.int32)
    lengths, whole = [], 0
    for strip in range(40):
      piece, _, _ = farm.pieces(cx, cx, np.full(run.shape, strip, dtype=np.int64), run)
      cuts = run[1:][np.diff(piece) != 0]
      if not len(cuts):
        whole += 1
        continue
      self.assertTrue((np.diff(piece) >= 0).all(), "the pieces come in turn")
      lengths += list(np.diff(cuts))
    self.assertGreater(whole, 2)
    self.assertLess(whole, 20)
    self.assertGreater(np.std(lengths), 0.25 * np.mean(lengths))

  def test_flanders_cuts_its_strips_into_short_fields(self):
    preset = ground.PRESETS["flanders"]
    farm = ground.Fields(np.random.default_rng(3), self.SIZE, preset)
    x, y = np.meshgrid(np.linspace(-500, 500, 400, dtype=np.float32), np.linspace(-500, 500, 400, dtype=np.float32))
    cut = farm.colour(x, y, 2.5)[..., 9]
    whole = dict(preset)
    del whole["lengths"]
    uncut = ground.Fields(np.random.default_rng(3), self.SIZE, whole).colour(x, y, 2.5)[..., 9]
    self.assertTrue((cut <= uncut + 1e-3).all(), "a cut is never farther than the strip's edge")
    self.assertGreater((cut < 2.0).mean(), 1.2 * (uncut < 2.0).mean(), "and there are cuts across the strips")

  def test_ditches_run_along_the_lines_between_fields(self):
    preset = ground.PRESETS["flanders"]
    edges = np.full((self.PIXELS, self.PIXELS), 100.0, dtype=np.float32)
    edges[:, 200:202] = 0.0
    gaps = np.full_like(edges, 1e4)
    colour, crops = self.flat(), np.zeros_like(edges)
    before = colour.copy()
    water = self.country.ditches(colour, crops, edges, gaps, self.SIZE, preset, 1)
    self.assertGreater(water[:, 200:202].max(), 0.4)
    self.assertFalse(water[:, :190].any())
    self.assertTrue((crops[water > 0] < 0).all(), "a ditch is sunk")
    self.assertFalse((np.abs(colour - before).sum(axis=2) > 0.01)[:, :190].any())

  def test_ponds_lie_by_farms_and_clear_of_their_buildings(self):
    preset = dict(ground.PRESETS["flanders"])
    preset["ponds"] = {**preset["ponds"], "share": 1.0}
    farms = [("farmhouse", x, y, 0.0, 0.0, (12.0, 8.0)) for x in (-500, 0, 500) for y in (-500, 0, 500)]
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    water = self.country.ponds(colour, crops, farms, self.SIZE, preset, 1)
    built = self.country.footprints(farms, self.SIZE, self.PIXELS)
    self.assertGreater((water > 0.5).sum(), 20)
    self.assertFalse((water > 0.5)[built].any())

  def test_rubble_lies_about_ruins_alone(self):
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    before = colour.copy()
    self.country.rubble(colour, crops, [("ruin_stonehouse", 0.0, 0.0, 0.0, 0.0, (10.0, 8.0))], self.SIZE,
                        ground.PRESETS["flanders"], 1)
    changed = np.abs(colour - before).sum(axis=2) > 0.05
    self.assertTrue(changed[252:260, 252:260].mean() > 0.5)
    self.assertFalse(changed[:200].any())

  def test_paths_are_about_the_front_and_not_far_behind_it(self):
    front = np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    front[:, :64] = 1.0
    colour = self.flat()
    before = colour.copy()
    self.country.paths(colour, front, self.SIZE, ground.PRESETS["flanders"], 1)
    changed = np.abs(colour - before).sum(axis=2) > 0.01
    self.assertTrue(changed[:, :200].any())
    self.assertFalse(changed[:, 420:].any())

  def test_a_flood_stands_in_the_low_ground_by_the_becks(self):
    preset = ground.season_preset(ground.PRESETS["flanders"], "winter")
    x = np.mgrid[0:129, 0:129][1]
    heights = (0.5 - 0.3 * np.exp(-((x - 32) / 8.0) ** 2) - 0.3 * np.exp(-((x - 96) / 8.0) ** 2)).astype(np.float32)
    rivers = np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    rivers[:, 127:130] = 1.0  # a beck down the west valley, and none down the east
    colour = self.flat()
    under = self.country.flood(colour, heights, rivers, self.SIZE, (0, 20), preset, 1)
    self.assertGreater(under[:, 100:160].mean(), 0.3)
    self.assertLess(under[:, 360:420].mean(), 0.02)

  def test_reeds_stand_about_broad_water_and_not_along_a_beck(self):
    preset = ground.PRESETS["st-mihiel"]
    x = (np.arange(self.PIXELS) + 0.5) * self.SIZE[0] / self.PIXELS
    y, x = np.meshgrid(x, x, indexing="ij")
    pond = 150.0 - np.hypot(x - 512, y - 512)  # units within a pond's shore, or minus those outside it
    beck = 6.0 - np.abs(x - 1700)
    edge = -np.maximum(pond, beck).astype(np.float32)
    colour = self.flat()
    before = colour.copy()
    self.country.reeds(colour, edge, self.SIZE, preset, 1)
    changed = np.abs(colour - before).sum(axis=2) > 0.02
    ring = (edge > 1.0) & (edge < 15.0)
    self.assertGreater(changed[ring & (x < 900)].mean(), 0.5)
    self.assertLess(changed[ring & (x > 1500)].mean(), 0.05)

  def test_terraces_wall_the_slopes_of_their_band_alone(self):
    preset = ground.PRESETS["grappa"]
    # flat, then a slope falling to the south across the band, then flat again
    rows = np.clip((np.arange(129) - 40) / 48.0, 0.0, 1.0)
    heights = (0.3 - 0.2 * rows)[:, None].repeat(129, 1).astype(np.float32)
    settings = {**preset["terraces"], "patches": (-9.0, -8.0)}
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    before = colour.copy()
    self.country.terraces(colour, crops, heights, self.SIZE, (0, 2000), {"terraces": settings}, 1)
    changed = np.abs(colour - before).sum(axis=2) > 0.05
    self.assertGreater(changed[200:300].mean(), 0.5)
    self.assertFalse(changed[:100].any())
    self.assertFalse(changed[420:].any())

  def test_the_summit_is_painted_above_its_height_and_holds_its_ponds(self):
    preset = ground.PRESETS["grappa"]
    heights = np.full((65, 65), 0.2, dtype=np.float32)
    heights[:, 32:] = 0.7  # a high plateau in the east
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    before = colour.copy()
    water = self.country.summits(colour, crops, heights, self.SIZE, (0, 2000), preset, 1)
    changed = np.abs(colour - before).sum(axis=2) > 0.02
    self.assertTrue(changed[:, 320:].any())
    self.assertFalse(changed[:, :200].any())
    self.assertTrue((water > 0.5).any())
    self.assertFalse((water > 0.5)[:, :200].any())

  def test_the_plain_is_planted_and_the_hills_are_not(self):
    preset = ground.PRESETS["grappa"]
    heights = np.full((65, 65), 0.05, dtype=np.float32)
    heights[:, 32:] = 0.5
    colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    self.country.planted(colour, crops, heights, self.SIZE, (0, 2000), preset, 1)
    self.assertGreater((crops[:, :220] > 0).mean(), 0.01)
    self.assertFalse((crops[:, 300:] > 0).any())

  def test_the_planted_crowns_are_painted_for_the_materials_roughness_and_softened_a_texel(self):
    preset = ground.PRESETS["grappa"]
    heights = np.full((65, 65), 0.05, dtype=np.float32)

    def crowns(roughness):
      colour, crops = self.flat(), np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
      self.country.planted(colour, crops, heights, self.SIZE, (0, 2000), preset, 1, roughness=roughness)
      return crops, colour

    plain, _ = crowns(1.0)
    rough, colour = crowns(4.0)
    # the roughness 4 paints a quarter of the height, the same crowns
    np.testing.assert_allclose(rough, plain / 4.0, rtol=1e-5, atol=1e-7)
    # a crown's relief is spread: it is higher than the whole of one crown's own 1.8 only nowhere, and no texel is a
    # hard step from its neighbour
    self.assertLess(float(plain.max()), 1.8)
    self.assertLess(float(np.abs(np.diff(plain, axis=1)).max()), 1.2)

  def test_a_braided_bed_is_painted_within_its_banks(self):
    bed = np.zeros((self.PIXELS, self.PIXELS), dtype=np.float32)
    bed[200:300] = 1.0
    colour = self.flat((0.7, 0.68, 0.65))
    before = colour.copy()
    self.country.braids(colour, bed, self.SIZE, ground.PRESETS["grappa"], 1)
    changed = np.abs(colour - before).sum(axis=2) > 0.05
    self.assertGreater(changed[200:300].mean(), 0.1)
    self.assertFalse(changed[:200].any() or changed[300:].any())

  def test_every_preset_of_a_country_paints_in_every_season(self):
    terrain = np.zeros((65, 65, 3))
    terrain[30:34, :, 0] = 1.0
    terrain[:, 40:42, 2] = 1.0
    front = np.zeros((65, 65))
    front[:, :12] = 1.0
    buildings = [("house", 200.0, 200.0, 0.0, 0.0, (10.0, 8.0)), ("ruin_stonehouse", -200.0, 0.0, 0.0, 0.0, (10.0, 8.0))]
    for name, base in ground.PRESETS.items():
      if "girdle" not in base:
        continue
      for season in ground.SEASONS:
        preset = ground.season_preset(base, season)
        rgb, crops, maps = ground.ground(np.zeros((33, 33)), terrain, self.SIZE, (0, 100), 256, preset, 3, front,
                                         buildings=buildings)
        self.assertTrue(np.isfinite(rgb).all() and np.isfinite(crops).all(), (name, season))
        self.assertTrue(np.isfinite(maps[2]).all(), (name, season))

  def test_quieten_turns_down_greens_alone_and_keeps_their_lightness(self):
    colour = np.array([[[0.20, 0.40, 0.10], [0.70, 0.60, 0.40], [0.50, 0.50, 0.50], [0.90, 0.92, 0.95]]],
                      dtype=np.float32)
    before = colour.copy()
    ground.quieten(colour, 0.8)
    weights = np.array((0.299, 0.587, 0.114), dtype=np.float32)
    self.assertLess(np.ptp(colour[0, 0]), 0.81 * np.ptp(before[0, 0]))
    self.assertAlmostEqual(float(colour[0, 0] @ weights), float(before[0, 0] @ weights), places=5)
    np.testing.assert_allclose(colour[0, 1:3], before[0, 1:3], atol=1e-6)

  def test_picardy_paints_in_every_season(self):
    terrain = np.zeros((65, 65, 3))
    terrain[30:34, :, 0] = 1.0
    for season in ground.SEASONS:
      preset = ground.season_preset(self.preset, season)
      front = np.zeros((65, 65))
      front[:, :12] = 1.0
      rgb, _, _ = ground.ground(np.zeros((33, 33)), terrain, self.SIZE, (0, 100), 256, preset, 3, front,
                                buildings=[("house", 200.0, 200.0, 0.0, 0.0, (10.0, 8.0))])
      self.assertTrue(np.isfinite(rgb).all(), season)
      if season != "summer":
        self.assertNotEqual(preset["girdle"]["crown"], self.preset["girdle"]["crown"], season)
        self.assertEqual(preset["girdle"]["reach"], self.preset["girdle"]["reach"], season)


@unittest.skipUnless(ground, "terrainfu ground needs numpy, scipy and Pillow")
class SeasonTest(unittest.TestCase):
  SIZE = (6400, 6400)

  @classmethod
  def setUpClass(cls):
    cls.summer = ground.PRESETS["farmland"]
    cls.terrain = np.zeros((65, 65, 3))
    cls.terrain[:, :20, 1] = 1.0  # woods in the west
    cls.terrain[:, 40:45, 2] = 1.0  # a river running north and south
    cls.terrain[50:55, :, 0] = 1.0  # a road running east and west, in the south
    cls.cache = {}

  def painted(self, season, seed=3):
    key = (season, seed)
    if key not in self.cache:
      preset = ground.season_preset(self.summer, season)
      rgb, crops, masks = ground.ground(np.zeros((16, 16)), self.terrain, self.SIZE, (0, 100), 192, preset, seed)
      self.cache[key] = (preset, rgb, crops, masks)
    return self.cache[key]

  def test_summer_is_the_preset_itself_and_the_others_keep_its_seed(self):
    self.assertIs(ground.season_preset(self.summer, "summer"), self.summer)
    for season in ground.SEASONS[1:]:
      preset = ground.season_preset(self.summer, season)
      self.assertEqual((preset["seed"], preset["parcel"], preset["season"]), (self.summer["seed"], self.summer["parcel"], season))
      self.assertEqual(set(preset["shine"]) - set(self.summer["shine"]), {"ice"} if season == "winter" else set())
      self.assertEqual(set(preset["front"]) & set(self.summer["front"]), set(self.summer["front"]))
    with self.assertRaises(KeyError):
      ground.season_preset(self.summer, "monsoon")

  def test_each_season_is_the_same_for_a_seed_and_not_for_another(self):
    for season in ground.SEASONS:
      preset = ground.season_preset(self.summer, season)
      again = ground.ground(np.zeros((16, 16)), self.terrain, self.SIZE, (0, 100), 192, preset, 3)[0]
      self.assertTrue(np.array_equal(self.painted(season)[1], again), season)
      self.assertGreater(float(np.abs(self.painted(season)[1] - self.painted(season, 4)[1]).mean()), 0.001, season)

  def test_the_fields_lie_where_they_do_in_summer(self):
    # the strips and parcels are the same in every season, so the fields' relief matches, but for the crops' own heights
    heights = [self.painted(s)[2][10:100, 80:170] for s in ground.SEASONS]
    for other in heights[1:]:
      self.assertGreater(float(np.corrcoef(heights[0].ravel(), other.ravel())[0, 1]), 0.4)

  def test_the_seasons_are_distinct_in_colour(self):
    mean = {s: self.painted(s)[1][10:100, 80:170].mean(axis=(0, 1)) for s in ground.SEASONS}
    # winter is snow: light, with little colour; the others are darker and have more
    self.assertGreater(float(mean["winter"].mean()), float(mean["summer"].mean()) + 0.15)
    self.assertLess(float(np.ptp(mean["winter"])), 0.5 * float(np.ptp(mean["summer"])))
    # spring is greener than summer, and autumn browner than either: more red against green
    greenness = {s: float(m[1] - m[0]) for s, m in mean.items()}
    self.assertGreater(greenness["spring"], greenness["autumn"] + 0.04)
    self.assertGreater(greenness["spring"], greenness["summer"])
    self.assertLess(greenness["autumn"], greenness["summer"])
    # no two seasons paint alike
    for a in ground.SEASONS:
      for b in ground.SEASONS:
        if a < b:
          self.assertGreater(float(np.abs(self.painted(a)[1] - self.painted(b)[1]).mean()), 0.03, (a, b))

  def test_woods_turn_in_autumn_and_stand_bare_in_winter(self):
    woods = {s: self.painted(s)[1][10:180, 4:50].reshape(-1, 3) for s in ground.SEASONS}
    # autumn's canopy is rust and ochre, with red above green; summer's and spring's is green
    self.assertGreater(float((woods["autumn"][:, 0] - woods["autumn"][:, 1]).mean()), 0.02)
    self.assertLess(float((woods["summer"][:, 0] - woods["summer"][:, 1]).mean()), -0.02)
    self.assertLess(float((woods["spring"][:, 0] - woods["spring"][:, 1]).mean()), -0.02)
    # winter's is grey-brown, with snow among it: little colour, and the specks light
    self.assertLess(float(np.ptp(woods["winter"].mean(axis=0))), 0.2)
    self.assertGreater(float(woods["winter"].max()), 0.7)

  def test_winter_roads_are_dark_and_its_water_dark_with_ice(self):
    preset, rgb, _, _ = self.painted("winter")
    road, river = rgb[158:164, 20:70], rgb[10:180, 120:130]
    fields = rgb[10:100, 80:110]
    self.assertLess(float(road.mean()), float(fields.mean()) - 0.25)
    self.assertLess(float(river.min()), 0.25, "open water is dark")
    self.assertGreater(float(river.max()), 0.4, "and some of it is ice")
    self.assertTrue(preset["ruts"] > 0 and preset["ice"] > 0)

  def test_snow_smooths_the_normal_map_and_changes_how_the_ground_shines(self):
    def made(season):
      preset, _, crops, masks = self.painted(season)
      return preset, ground.relief(np.zeros((16, 16)), crops, masks, self.SIZE, (0, 100), 184.0, 192, preset, 3)
    _, (summer_normal, summer_specular, _, _) = made("summer")
    preset, (winter_normal, winter_specular, _, _) = made("winter")
    # the fields' rows and hedges are filled in
    rough = lambda n: float(np.abs(np.diff(n[10:100, 80:170, 0], axis=1)).mean())
    self.assertLess(rough(winter_normal), 0.6 * rough(summer_normal))
    # snow shines more than fields, and ice, in patches, less than open water
    self.assertGreater(float(winter_specular[10:100, 90:110, 0].mean()), float(summer_specular[10:100, 90:110, 0].mean()) + 0.15)
    river = (slice(10, 180), slice(120, 130))
    self.assertLess(float(winter_specular[river][..., 0].mean()), float(summer_specular[river][..., 0].mean()))
    self.assertLessEqual(float(winter_specular[..., 0].max()), preset["shine"]["water"] + 1e-6)
    # autumn's wet earth shines more than summer's
    _, (_, autumn_specular, _, _) = made("autumn")
    self.assertGreater(float(autumn_specular[10:100, 90:110, 0].mean()), float(summer_specular[10:100, 90:110, 0].mean()))

  def test_the_front_takes_each_season(self):
    band = np.tile(np.clip(1.0 - (np.abs(np.arange(64) - 31.5) - 4.0) / 8.0, 0.0, 1.0), (64, 1)).astype(np.float32)
    shelled = {}
    for season in ground.SEASONS:
      shelled[season] = front.Front(band, (4000, 4000), 256, ground.season_preset(self.summer, season), 5)
    core = {s: f.colour[:, 110:146].mean(axis=(0, 1)) for s, f in shelled.items()}
    # mud in autumn: darker than summer's dry earth
    self.assertLess(float(core["autumn"].mean()), float(core["summer"].mean()))
    # winter's craters hold ice or snow: lighter than the water, and shining less
    summer_pool = shelled["summer"].water > 0.9
    winter_pool = shelled["winter"].water > 0.9
    self.assertGreater(int(winter_pool.sum()), 10)
    self.assertGreater(float(shelled["winter"].colour[winter_pool].mean()), float(shelled["summer"].colour[summer_pool].mean()) + 0.1)
    self.assertLessEqual(float(shelled["winter"].specular[winter_pool].mean()), float(shelled["summer"].specular[summer_pool].mean()) + 0.01)
    # no pool shines more than 110 of 255, in any season, where the walls of a crater are summer's
    for season, shelled_in in shelled.items():
      self.assertLessEqual(float(shelled_in.specular[shelled_in.water > 0.9].max()), front.POOL_SHINE + 1e-6, season)
    # the same craters lie in every season, from the same seed
    self.assertTrue(np.array_equal(shelled["summer"].height[summer_pool], shelled["summer"].height[summer_pool]))
    self.assertTrue(np.array_equal(shelled["summer"].height, shelled["spring"].height))

  def test_main_takes_a_season(self):
    with tempfile.TemporaryDirectory() as d:
      heights = str(Path(d) / "heights.png")
      Image.fromarray(np.zeros((8, 8), dtype=np.uint8), "L").save(heights)
      args = ["--size", "2000", "2000", "--z-range", "0", "50", "--pixels", "64"]
      made = {}
      for season in ground.SEASONS:
        out = str(Path(d) / f"ground_{season}.jpg")
        self.assertEqual(terrainfu.main(["ground", heights, out] + args + ["--season", season]), 0)
        made[season] = np.asarray(read_image(out), dtype=float)
      default = str(Path(d) / "ground.jpg")
      self.assertEqual(terrainfu.main(["ground", heights, default] + args), 0)
      self.assertTrue(np.array_equal(np.asarray(read_image(default), dtype=float), made["summer"]))
      self.assertGreater(float(np.abs(made["winter"] - made["summer"]).mean()), 10.0)
      with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
        terrainfu.main(["ground", heights, default] + args + ["--season", "monsoon"])


@unittest.skipUnless(town, "terrainfu town needs numpy, scipy and Pillow")
class TownTest(unittest.TestCase):

  def test_a_town_keeps_its_blocks_across_its_streets_and_no_village(self):
    city = np.zeros((200, 200), bool)
    city[20:60, 20:50] = city[20:60, 55:90] = True  # two blocks of a town, a street of 25 apart
    city[150:170, 150:170] = True  # a village, far off
    kept = town.town(city, (1000, 1000), [(-350, 300)])
    self.assertTrue(np.array_equal(kept[:100], city[:100]))
    self.assertFalse(kept[100:].any())
    with self.assertRaises(town.TownError):
      town.town(city, (1000, 1000), [(0, 0)])

  def test_gardens_are_painted_within_their_mask_and_the_rest_of_the_city_is_paved(self):
    preset = ground.PRESETS["farmland"]
    terrain = np.zeros((64, 64, 3), np.float32)
    city = np.zeros((64, 64))
    city[8:24, 8:24] = city[40:56, 40:56] = 1.0
    yards = np.where(np.indices((64, 64))[0] < 32, city, 0.0)
    paint = lambda garden_city: ground.ground(np.zeros((16, 16)), terrain, (640, 640), (0, 100), 64, preset, 7,
                                              city=city, garden_city=garden_city)[0]
    paved, both, one = paint(None), paint(city), paint(yards)
    self.assertFalse(np.allclose(paved[10:22, 10:22], both[10:22, 10:22]))
    self.assertTrue(np.allclose(one[10:22, 10:22], both[10:22, 10:22]), "gardens in the town")
    self.assertTrue(np.allclose(one[42:54, 42:54], paved[42:54, 42:54]), "and the village as it was")


@unittest.skipUnless(mask, "terrainfu mask needs numpy, scipy and Pillow")
class MaskTest(unittest.TestCase):
  def test_fields_are_what_roads_woods_and_rivers_leave(self):
    terrain = np.zeros((64, 64, 3))
    terrain[:, 10, 0] = 1.0  # a road
    terrain[30:40, 30:40, 1] = 1.0  # a wood
    terrain[:, 55, 2] = 1.0  # a river
    terrain[..., 1] = np.maximum(terrain[..., 1], 3 / 255)  # lone trees between the woods

    density = mask.fields(terrain, 1)

    self.assertGreater(density[5, 30], 0.99, "open field is grass")
    self.assertLess(density[20, 10], 0.1, "a road is not")
    self.assertLess(density[35, 35], 0.1, "a wood is not")
    self.assertLess(density[20, 55], 0.1, "a river is not")
    self.assertLess(density[20, 11], 0.5, "its margin is kept clear")
    self.assertGreater(density[20, 20], 0.99, "lone trees are not woods")

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_main_writes_a_grayscale_rgb_mask(self):
    with tempfile.TemporaryDirectory() as d:
      source, out = str(Path(d) / "terrain.png"), str(Path(d) / "grass.png")
      Image.fromarray(np.zeros((16, 16, 3), dtype=np.uint8), "RGB").save(source)
      self.assertEqual(terrainfu.main(["mask", source, out]), 0)
      image = read_image(out)
      self.assertEqual((image.mode, image.size), ("RGB", (16, 16)))
      self.assertEqual(image.getextrema(), ((255, 255),) * 3)
      self.assertEqual(terrainfu.main(["mask", str(Path(d) / "missing.png"), out]), 1)


@unittest.skipUnless(teams, "terrainfu teams needs numpy and scipy")
class TeamsTest(unittest.TestCase):
  SIZE = 1000.0
  WEST, EAST = (1, "West field", -400.0, 0.0), (2, "East field", 400.0, 0.0)

  @staticmethod
  def front(bend=0.0):
    """A band 10% of the map across, down its middle, which bends by a share of the map."""
    y, x = np.mgrid[0:200, 0:200] / 199.0
    return (np.abs(x - 0.5 - bend * np.sin(y * 2.0 * np.pi)) < 0.05).astype(np.float64)

  def test_each_side_is_the_team_whose_aerodrome_stands_there(self):
    grid = teams.teams(self.front(), self.SIZE, [self.WEST, self.EAST], 100)
    self.assertEqual((grid.shape, grid.dtype), ((100, 100), np.uint8))
    self.assertEqual([grid[50, 5], grid[50, 50], grid[50, 95]], [1, 0, 2])
    self.assertEqual(set(np.unique(grid)), {0, 1, 2})
    other = teams.teams(self.front(), self.SIZE, [(2, *self.WEST[1:]), (1, *self.EAST[1:])], 100)
    self.assertEqual([other[50, 5], other[50, 95]], [2, 1])

  def test_the_first_row_is_the_north(self):
    # a front from west to east, a quarter of the way down: the narrow part is to the north
    band = np.zeros((200, 200))
    band[45:55] = 1.0
    grid = teams.teams(band, self.SIZE, [(1, "North", 0.0, 450.0), (2, "South", 0.0, -400.0)], 100)
    self.assertEqual([grid[0, 50], grid[25, 50], grid[99, 50]], [1, 0, 2])

  def test_a_front_that_bends_far_keeps_its_sides(self):
    # so far that some of the west lies east of some of the east
    grid = teams.teams(self.front(0.3), self.SIZE, [self.WEST, self.EAST], 100)
    self.assertEqual([grid[25, 60], grid[75, 40]], [1, 2])
    # and no square of one team's touches one of the other's
    for a, b in ((grid[1:], grid[:-1]), (grid[:, 1:], grid[:, :-1])):
      self.assertFalse(((a != b) & (a > 0) & (b > 0)).any())

  def test_no_side_is_guessed(self):
    broken = self.front()
    broken[90:110] = 0.0
    whole = self.front()
    crossed = whole.copy()
    crossed[95:105] = 1.0
    fields = [self.WEST, self.EAST]
    for front_mask, held, what in ((broken, fields, "1 parts"), (crossed, fields, "4 parts"),
                                   (whole, [self.WEST], "no team"),
                                   (whole, [self.WEST, (2, "Lost", -300.0, 100.0), self.EAST], "both teams"),
                                   (whole, [self.WEST, (1, "Far", 400.0, 0.0)], "both sides"),
                                   (whole, [*fields, (1, "Off", 900.0, 0.0)], "outside the map")):
      with self.subTest(what), self.assertRaisesRegex(teams.TeamsError, what):
        teams.teams(front_mask, self.SIZE, held, 100)

  def test_a_start_over_no_mans_land_says_nothing(self):
    fields = [self.WEST, self.EAST, (2, "Air start", 0.0, 0.0)]
    np.testing.assert_array_equal(teams.teams(self.front(), self.SIZE, fields, 100),
                                  teams.teams(self.front(), self.SIZE, fields[:2], 100))

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_main_writes_a_byte_to_a_square(self):
    with tempfile.TemporaryDirectory() as d:
      mask_path, scenario, out = (str(Path(d) / n) for n in ("front.png", "a.ent", "teams.dat"))
      Image.fromarray((self.front() * 255).astype(np.uint8), "L").save(mask_path)
      Path(scenario).write_text("".join('{\n\t"classname" "func_aerodrome_team%d"\n\t"name" "%s"\n\t"origin" "%g %g 10"\n}\n' % f
                                        for f in (self.WEST, self.EAST)))
      args = ["teams", mask_path, out, "--size", "1000", "--scenario", scenario]
      self.assertEqual(terrainfu.main(args), 0)
      data = Path(out).read_bytes()
      self.assertEqual(len(data), 512 * 512)
      self.assertEqual((data[256 * 512], data[256 * 512 + 256], data[256 * 512 + 511]), (1, 0, 2))
      self.assertEqual(terrainfu.main([*args, "--picture", str(Path(d) / "p.png")]), 1, "a picture needs a chart")


@unittest.skipUnless(chart, "terrainfu chart needs numpy, scipy, scikit-image and Pillow")
class ChartTest(unittest.TestCase):
  SIZE = 4000.0

  @classmethod
  def setUpClass(cls):
    ys, xs = np.mgrid[0:32, 0:32] / 31.0
    cls.heights = (0.5 + 0.3 * np.sin(xs * 6.0) * np.cos(ys * 4.0)).astype(np.float64)
    cls.terrain = np.zeros((32, 32, 3), np.float32)
    cls.terrain[8:14, 6:12, 1] = 1.0  # a wood
    cls.terrain[:, 24:26, 2] = 1.0  # a river
    cls.terrain[16:18, :, 0] = 1.0  # a road
    # a village of 40 houses, and a lone farm far from it
    cls.built = [("house", -1500.0 + 40.0 * (i % 8), 1000.0 + 40.0 * (i // 8), 0.0, 0.0, (10.0, 8.0)) for i in range(40)]
    cls.built.append(("barn", 1500.0, -1500.0, 0.0, 0.0, (20.0, 10.0)))
    # a front down the middle, as FrontTest's: a core of 1, 750 units across, fading to nothing 500 units either side
    x = np.abs(np.arange(64) - 31.5)
    cls.band = np.tile(np.clip(1.0 - (x - 4.0) / 8.0, 0.0, 1.0), (64, 1))

  def paint(self, built=None, seed=1, pixels=128, terrain=None, front=None):
    terrain = self.terrain if terrain is None else terrain
    built = self.built if built is None else built
    return chart.chart(self.heights, terrain, built, self.SIZE, (0, 100), pixels, seed, front=front)

  def test_is_the_size_asked_for_and_deterministic(self):
    a = self.paint()
    self.assertEqual(a.shape, (128, 128, 3))
    self.assertEqual(a.dtype, np.uint8)
    self.assertTrue(np.array_equal(a, self.paint()))
    self.assertFalse(np.array_equal(a, self.paint(seed=2)))

  def test_buildings_are_inked_where_they_stand(self):
    without = self.paint(built=[])
    with_ = self.paint()
    # north up: the village at (-1500..-1220, 1000..1160) of 4000 is at column 13 to 22 of 128, row 36 to 41
    self.assertGreater(int(np.abs(with_[34:44, 10:26].astype(int) - without[34:44, 10:26]).sum()), 0)
    self.assertTrue(np.array_equal(with_[90:128, 0:10], without[90:128, 0:10]))

  def test_only_a_village_is_tinted(self):
    farm = [self.built[-1]]
    found = chart.villages([(b[1], b[2]) for b in self.built])
    self.assertEqual([list(v) for v in found], [list(range(40))])
    self.assertEqual(chart.villages([(b[1], b[2]) for b in farm]), [])

  def test_read_buildings_takes_either_footprint_and_reports_a_bad_map(self):
    with tempfile.TemporaryDirectory() as d:
      d = Path(d)
      house = 'models/mapobjects/buildings/house/house.obj'
      (d / "m.map").write_text('{\n"classname" "misc_model"\n"model" "' + house + '"\n"origin" "1 2 3"\n"angles" "0 90 0"\n}\n')
      for footprint in ([10, 8], {"x": 10, "y": 8}):
        (d / "b.json").write_text(json.dumps([dict(HOUSE, footprint=footprint)]))
        self.assertEqual(chart.read_buildings(str(d / "m.map"), str(d / "b.json")),
                         [("house", 1.0, 2.0, 3.0, 90.0, (10.0, 8.0))])

      (d / "m.map").write_text('{\n"classname" "misc_model"\n"model" "' + house + '"\n"origin" "1 2"\n}\n')
      with self.assertRaises(chart.ChartError):
        chart.read_buildings(str(d / "m.map"), str(d / "b.json"))

  def test_a_front_is_drawn_within_its_mask_alone(self):
    from scipy.ndimage import binary_erosion
    plain, drawn = self.paint(pixels=512), self.paint(pixels=512, front=self.band)
    # beyond the front the chart is the chart without it, pixel for pixel, the wood that runs into it too, but for the
    # few pixels that a tree felled at its very edge reached
    outside = binary_erosion(ground.at_texels(self.band.astype(np.float32), 512) <= 0.0, iterations=6, border_value=1)
    self.assertGreater(int(outside.sum()), 512 * 200)
    self.assertTrue(np.array_equal(plain[outside], drawn[outside]))
    self.assertGreater(float(np.abs(plain[~outside].astype(int) - drawn[~outside]).mean()), 4.0)
    self.assertTrue(np.array_equal(drawn, self.paint(pixels=512, front=self.band)))

  def test_the_front_inks_its_trenches_on_both_edges_and_breaks_them_at_a_river(self):
    terrain = np.zeros((32, 32, 3), np.float32)
    terrain[15:17, :, 2] = 1.0  # a river across the front, at rows 478 to 544 of 1024
    # about 4 units to a pixel, as cappy's chart is
    drawn = self.paint(built=[], pixels=1024, terrain=terrain, front=self.band).astype(int)
    # the trenches' and the wire's ink is black, which nothing else is on a chart with no roads or buildings; the core's
    # edges, where the mask is 0.8, are at columns 420 and 603
    black = drawn.max(axis=2) < 90
    self.assertFalse(black[8:-8, 8:300].any() or black[8:-8, 724:-8].any())
    for side in (black[:, 380:460], black[:, 563:643]):
      self.assertGreater(float(side[80:400].any(axis=1).mean()), 0.95)
      self.assertGreater(float(side[620:940].any(axis=1).mean()), 0.95)
      self.assertFalse(side[492:532].any(), "a trench crosses the river")

  def test_the_front_clears_the_woods_it_crosses(self):
    terrain = np.zeros((32, 32, 3), np.float32)
    terrain[..., 1] = 1.0  # a wood over everything
    drawn = self.paint(built=[], pixels=256, terrain=terrain, front=self.band).astype(int)
    green = drawn[..., 1] - drawn[..., 0]
    # the wood's wash, green, stands beyond the front, and is gone from its core, columns 110 to 145 of 256
    self.assertGreater(float(green[:, :60].mean()), 15.0)
    self.assertLess(float(green[:, 110:146].mean()), 5.0)

  def test_a_viaduct_carries_its_road_over_and_a_long_bridge_has_piers(self):
    from terrainfu.bridges import Bridge
    # 4 units to a pixel, over ground without roads: north up, the deck runs west to east through the middle of 512
    def draw(length, kind="road"):
      return chart.chart(self.heights, np.zeros_like(self.terrain), [], 2048, (0, 100), 512, 1, decks=[Bridge("b", kind, 0.0, 0.0, 0.0, length, 8.0)]).astype(int)

    plain = chart.chart(self.heights, np.zeros_like(self.terrain), [], 2048, (0, 100), 512, 1).astype(int)
    long, short, rail = draw(800.0), draw(60.0), draw(60.0, "rail")
    changed = lambda a: np.abs(a - plain).sum(2) > 30
    self.assertTrue(changed(long)[257:259, 160:352].all(), "the deck is unbroken from end to end")
    self.assertFalse(changed(long)[:, :150].any() or changed(long)[:, 362:].any(), "and nothing lies beyond its ends")
    self.assertGreater(changed(long)[247, 170:342].sum(), 20, "its piers stand out from its parapets")
    self.assertFalse(changed(short)[:, :240].any() or changed(short)[:, 272:].any())
    self.assertGreater(short[258, 258, 0] - short[258, 258, 2], rail[258, 258, 0] - rail[258, 258, 2] + 20, "a railway's deck is paper, not ochre")

  def test_main_writes_a_chart_and_rejects_a_rectangle(self):
    with tempfile.TemporaryDirectory() as d:
      d = Path(d)
      Image.fromarray(np.round(self.heights * 65535).astype(np.uint16)).save(d / "h.png")
      Image.fromarray((self.terrain * 255).astype(np.uint8), "RGB").save(d / "t.png")
      (d / "b.json").write_text(json.dumps({"buildings": [HOUSE]}))
      (d / "m.map").write_text('{\n"classname" "worldspawn"\n}\n{\n"classname" "misc_model"\n'
                               '"model" "models/mapobjects/buildings/house/house.obj"\n"origin" "0 0 0"\n"angles" "0 90 0"\n}\n')
      args = ["chart", str(d / "h.png"), str(d / "c.png"), "--z-range", "0", "100", "--terrain", str(d / "t.png"),
              "--map", str(d / "m.map"), "--buildings", str(d / "b.json"), "--pixels", "128"]
      Image.fromarray(np.round(self.band * 255).astype(np.uint8), "L").save(d / "f.png")
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(args + ["--size", "4000", "4000"]), 0)
        plain = np.asarray(read_image(d / "c.png"))
        self.assertEqual(terrainfu.main(args + ["--size", "4000", "4000", "--front", str(d / "f.png")]), 0)
        self.assertFalse(np.array_equal(plain, np.asarray(read_image(d / "c.png"))))
        self.assertEqual(terrainfu.main(args + ["--size", "4000", "4000", "--front", str(d / "missing.png")]), 1)
        self.assertEqual(terrainfu.main(args + ["--size", "4000", "4000", "--bridges", str(d / "missing.json")]), 1)
        self.assertEqual(terrainfu.main(args + ["--size", "4000", "2000"]), 1)
      self.assertEqual(read_image(d / "c.png").size, (128, 128))


@unittest.skipUnless(roads, "terrainfu roads needs numpy, scipy, scikit-image and Pillow")
class RoadsTest(unittest.TestCase):
  # a terrain map of some 8 m to a pixel, as cappy's is
  SIZE = (2040, 2040)

  @staticmethod
  def pixel(x, y, n=256, size=2040):
    return round((x + size / 2) / size * (n - 1)), round((size / 2 - y) / size * (n - 1))

  def test_a_road_runs_between_its_points_and_clears_the_trees(self):
    terrain = np.zeros((256, 256, 3))
    terrain[..., 1] = 3 / 255  # trees standing alone in the fields
    out, lengths = roads.lay(np.zeros((64, 64)), terrain, self.SIZE, (0, 100), [[(-800, 0), (800, 0)]])
    row = self.pixel(0, 0)[1]
    # as sceneryfu finds a road: where its red is a quarter or more
    self.assertGreater(out[row - 1:row + 2, self.pixel(-700, 0)[0]:self.pixel(700, 0)[0], 0].max(axis=0).min(), 0.25)
    self.assertEqual(out[row, 128, 1], 0.0, "no tree stands on the road")
    self.assertEqual(out[20, 128, 1], terrain[20, 128, 1], "the fields keep theirs")
    self.assertLess(out[:100, :, 0].max(), 0.5, "the road is drawn nowhere else")
    self.assertAlmostEqual(lengths[0], 1600, delta=60)

  def test_a_road_goes_round_a_river_to_its_bridge(self):
    terrain = np.zeros((256, 256, 3))
    terrain[:, 120:136, 2] = 1.0  # a river running north and south
    terrain[40:44, :, 0] = 1.0  # an old road crossing it, in the north
    out, lengths = roads.lay(np.zeros((64, 64)), terrain, self.SIZE, (0, 100), [[(-600, -400), (600, -400)]])
    # the new road does not ford the river where it is asked to cross, but crosses by the old road's bridge
    row = self.pixel(0, -400)[1]
    self.assertLess(out[row - 40:row + 40, 120:136, 0].max(), 0.25)
    self.assertTrue(np.array_equal(out[..., 2], terrain[..., 2]), "the river is left as it is")
    self.assertGreater(lengths[0], 1200)

  def test_only_what_leaves_the_old_roads_is_drawn(self):
    old = np.zeros((8, 8), dtype=bool)
    old[3, :] = True
    path = [(0, 0), (0, 1), (0, 2), (0, 3), (1, 3), (2, 3), (3, 3), (3, 4), (3, 5)]
    self.assertEqual(roads.stretches(path, old), [[(0, 0), (0, 1), (0, 2), (0, 3)], [(3, 3), (3, 4), (3, 5)]])
    self.assertEqual(roads.stretches([(1, 3), (2, 3)], old), [])

  def test_a_village_is_a_square_of_road(self):
    out, _ = roads.lay(np.zeros((64, 64)), np.zeros((256, 256, 3)), self.SIZE, (0, 100), [], [(300, -300)])
    c, r = self.pixel(300, -300)
    self.assertGreater(out[r - 1:r + 2, c - 1:c + 2, 0].min(), 0.5)
    self.assertLess(out[r, c + 8, 0], 0.5)

  def test_main_writes_the_terrain_map_again(self):
    with tempfile.TemporaryDirectory() as d:
      heights, terrain, out = (str(Path(d) / n) for n in ("heights.png", "terrain.png", "out.png"))
      Image.fromarray(np.zeros((16, 16), dtype=np.uint8), "L").save(heights)
      Image.fromarray(np.zeros((64, 64, 3), dtype=np.uint8), "RGB").save(terrain)
      args = ["roads", heights, terrain, out, "--size", "504", "504", "--z-range", "0", "50"]
      self.assertEqual(terrainfu.main(args + ["--road", "-200", "0", "200", "0", "--village", "0", "0"]), 0)
      image = read_image(out)
      self.assertEqual((image.mode, image.size), ("RGB", (64, 64)))
      self.assertGreater(image.getpixel((32, 32))[0], 127)
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(args + ["--road", "0", "0", "100"]), 1)
        self.assertEqual(terrainfu.main(args), 1)


@unittest.skipUnless(Image and streets, "Pillow, numpy, scipy and scikit-image are needed")
class StreetsTest(unittest.TestCase):
  """Roads painted thick on a 401 by 401 terrain map of a 400 unit square, a pixel to a unit."""

  def terrain(self):
    rgb = np.zeros((401, 401, 3), dtype=np.uint8)
    return rgb

  def width_at(self, road, column):
    return int(road[:, column].sum())

  def test_a_road_is_redrawn_at_its_width_about_its_middle(self):
    rgb = self.terrain()
    rgb[185:216, :, 0] = 255  # 31 wide, its middle at row 200
    out, lanes = streets.streets(rgb, None, 400, 8, 4, 100, 1)
    road = out[..., 0] == 255
    self.assertEqual(lanes, 0)
    for column in (50, 200, 350):
      self.assertIn(self.width_at(road, column), (8, 9))
      self.assertTrue(road[200, column])
    self.assertFalse(road[186, 200])

  def test_a_square_is_kept_as_painted(self):
    rgb = self.terrain()
    rgb[195:206, :, 0] = 255  # a road 11 wide, and a square of 81 on it
    rgb[160:241, 160:241, 0] = 255
    out, _ = streets.streets(rgb, None, 400, 4, 2, 100, 1)
    road = out[..., 0] == 255
    self.assertTrue(road[165:236, 165:236].all())
    self.assertIn(self.width_at(road, 50), (4, 5))

  def test_lanes_cut_a_citys_blocks_square_to_its_streets(self):
    rgb = self.terrain()
    for edge in (slice(0, 10), slice(391, 401)):
      rgb[edge, :, 0] = rgb[:, edge, 0] = 255
    rgb[300:401, 300:401, 1] = 255  # a wood in a corner, which no lane cuts
    city = np.ones((401, 401), dtype=bool)
    out, lanes = streets.streets(rgb, city, 400, 10, 4, 100, 7)
    self.assertGreater(lanes, 0)
    road = out[..., 0] == 255
    self.assertFalse(road[310:388, 310:388].any())
    self.assertTrue((out[..., 1] == rgb[..., 1]).all())
    # every block left is no longer than the longest allowed, and the lanes run nearly north-south or east-west
    from scipy import ndimage
    labels, count = ndimage.label(~road & (out[..., 1] < 128))
    self.assertGreater(count, 6)
    for box in ndimage.find_objects(labels):
      self.assertLessEqual(max(box[0].stop - box[0].start, box[1].stop - box[1].start), 110, box)
    lane = road[10:391, 10:391] & ~(rgb[10:391, 10:391, 0] == 255)
    rows, cols = np.nonzero(lane)
    straight = sum(1 for r, c in zip(rows, cols) if lane[r, max(c - 3, 0):c + 4].all() or lane[max(r - 3, 0):r + 4, c].all())
    self.assertGreater(straight / len(rows), 0.8)

  def test_the_seed_chooses_the_lanes(self):
    rgb = self.terrain()
    rgb[:10, :, 0] = 255
    city = np.ones((401, 401), dtype=bool)
    a, _ = streets.streets(rgb, city, 400, 10, 4, 100, 1)
    b, _ = streets.streets(rgb, city, 400, 10, 4, 100, 1)
    c, _ = streets.streets(rgb, city, 400, 10, 4, 100, 2)
    self.assertTrue((a == b).all())
    self.assertFalse((a == c).all())

  def test_rejects_bad_options(self):
    rgb = self.terrain()
    with self.assertRaises(streets.StreetsError):
      streets.streets(rgb, np.ones((10, 10), dtype=bool), 400, 10, 4, 100, 1)
    for width, lane, block in ((0, 4, 100), (10, -1, 100), (10, 4, 0)):
      with self.assertRaises(streets.StreetsError):
        streets.streets(rgb, None, 400, width, lane, block, 1)

  def test_main_writes_the_terrain_map(self):
    with tempfile.TemporaryDirectory() as d:
      rgb = self.terrain()
      rgb[185:216, :, 0] = 255
      rgb[:, :50, 2] = 255
      Image.fromarray(rgb, "RGB").save(Path(d) / "in.png")
      Image.fromarray(np.full((401, 401), 255, dtype=np.uint8), "L").save(Path(d) / "city.png")
      with contextlib.redirect_stderr(io.StringIO()) as err:
        code = terrainfu.main(["streets", str(Path(d) / "in.png"), str(Path(d) / "out.png"), "--size", "400",
                               "--city", str(Path(d) / "city.png"), "--width", "8", "--block", "120"])
      self.assertEqual(code, 0, err.getvalue())
      out = np.asarray(read_image(Path(d) / "out.png"))
      self.assertTrue((out[..., 2] == rgb[..., 2]).all())
      # the road is narrower, though lanes cross it
      road = out[..., 0] == 255
      self.assertTrue(road[200, 100:300].all())
      self.assertLess(road[187, :].mean(), 0.2)
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(["streets", str(Path(d) / "missing.png"), str(Path(d) / "o.png"),
                                         "--size", "400"]), 1)


@unittest.skipUnless(front, "terrainfu xcf needs numpy, scipy and Pillow")
class XcfTest(unittest.TestCase):
  """The images made of a map's rendered layer groups. GIMP renders the groups, which no test can run."""
  SIZE = 800  # units across the 8 pixels of the groups

  @staticmethod
  def groups(size=8):
    import numpy as np
    def layer(rgba=(0, 0, 0, 0)):
      return np.tile(np.array(rgba, np.uint8), (size, size, 1))
    groups = {name: layer() for name in terrainfu.xcf.GROUPS}
    groups["roads"][1, :] = (255, 0, 0, 255)
    groups["forest"][:, 2] = (0, 255, 0, 255)
    groups["water"][5, 5] = (0, 0, 255, 255)
    groups["water"][6, 6] = (0, 0, 255, 100)  # painted faintly, a faint river
    groups["forest"][7, 0] = (0, 255, 0, 40)  # a few trees
    groups["city"][3:5, 3:5] = (255, 255, 0, 255)
    groups["front"][:, 3:5] = (144, 94, 0, 255)
    groups["front"][0, 7] = (144, 94, 0, 100)  # painted faintly, which is not the front
    groups["heightmap"] = layer((128, 128, 128, 255))
    groups["heightmap"][0, 0] = (255, 255, 255, 255)
    return groups

  def test_the_terrain_map_is_the_layers_painting(self):
    import numpy as np
    made = terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE)
    terrain = np.asarray(made["terrain"])
    self.assertEqual(tuple(terrain[1, 0]), (255, 0, 0))
    self.assertEqual(tuple(terrain[0, 2]), (0, 255, 0))
    self.assertEqual(tuple(terrain[5, 5]), (0, 0, 255))
    self.assertEqual(tuple(terrain[7, 7]), (0, 0, 0))

  def test_the_terrain_map_keeps_the_levels_it_is_painted_in(self):
    import numpy as np
    terrain = np.asarray(terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE)["terrain"])
    self.assertEqual(tuple(terrain[6, 6]), (0, 0, 100))
    self.assertEqual(tuple(terrain[7, 0]), (0, 40, 0))

  def test_a_road_across_a_wood_is_both(self):
    import numpy as np
    terrain = np.asarray(terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE)["terrain"])
    self.assertEqual(tuple(terrain[1, 2]), (255, 255, 0))

  def test_a_water_layers_opacity_is_its_depth_in_a_picture_of_its_own_and_nowhere_else(self):
    import numpy as np
    made = terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE, water_depth=True)
    depth = np.asarray(made["water-depth"])
    self.assertEqual(depth[5, 5], 255)               # the deepest
    self.assertEqual(depth[6, 6], round((0.5 + 0.5 * 100 / 255) * 255))
    self.assertEqual(depth[7, 7], 0)                 # none painted
    self.assertGreater(depth[6, 6], 127)             # a faint river is water for every reader that tests a half

  def test_the_terrain_maps_blue_is_the_waters_coverage_soft_at_a_bank_and_wet_where_the_layer_is(self):
    import numpy as np
    groups = self.groups()
    water = np.zeros((16, 16, 4), np.uint8)
    water[:, 8:] = (0, 0, 255, 200)   # a bank down the middle; a stream a pixel wide at column 3
    water[:, 3] = (0, 0, 255, 30)
    groups = {k: np.zeros((16, 16, 4), np.uint8) for k in self.groups()}
    groups["water"] = water
    groups["heightmap"][..., :] = 128
    made = terrainfu.xcf.images(groups, 0, 0, 16 * 8, water_depth=True)
    blue = np.asarray(made["terrain"])[..., 2].astype(int)
    row = blue[8]
    self.assertTrue(((row > 0) & (row < 128)).any(), "dry pixels at the bank have a coverage between dry and wet")
    self.assertTrue(((row >= 128) & (row < 255)).any(), "and so have wet ones")
    wet = np.asarray(water[..., 3]) > 0
    self.assertTrue(((blue > 127) == wet).all(), "the wet set is the layer's, to the pixel")
    self.assertTrue((blue[:, 3] > 127).all(), "a stream a pixel wide stays")

  def test_the_layer_of_the_rails_earthworks_clears_the_woods_and_is_the_grade_footprint(self):
    import numpy as np
    groups = self.groups()
    groups["heightmap-rails"] = np.zeros((8, 8, 4), np.uint8)
    groups["heightmap-rails"][4, 2] = (200, 200, 200, 255)
    made = terrainfu.xcf.images(groups, 0, 0, self.SIZE)
    footprint = np.asarray(made["grade"])
    self.assertEqual(int(footprint[4, 2]), 255)
    self.assertEqual(int(footprint[3, 1]), 255)  # a pixel about it
    self.assertEqual(int(footprint[0, 7]), 0)
    self.assertEqual(int(np.asarray(made["terrain"])[4, 2, 1]), 0)  # no wood in the footprint, where the forest layer painted one

  def test_the_layer_of_the_roads_earthworks_is_a_footprint_too(self):
    import numpy as np
    groups = self.groups()
    groups["heightmap-roads"] = np.zeros((8, 8, 4), np.uint8)
    groups["heightmap-roads"][5, 5] = (200, 200, 200, 255)
    groups["heightmap-rails"] = np.zeros((8, 8, 4), np.uint8)
    groups["heightmap-rails"][4, 2] = (200, 200, 200, 255)
    footprint = np.asarray(terrainfu.xcf.images(groups, 0, 0, self.SIZE)["grade"])
    self.assertEqual(int(footprint[5, 5]), 255)
    self.assertEqual(int(footprint[6, 6]), 255)
    self.assertEqual(int(footprint[4, 2]), 255, "the rails' too")
    self.assertEqual(int(footprint[0, 7]), 0)

  def test_an_earthworks_layer_with_nothing_in_it_still_gives_an_empty_footprint(self):
    import numpy as np
    groups = self.groups()
    groups["heightmap-roads"] = np.zeros((8, 8, 4), np.uint8)
    footprint = np.asarray(terrainfu.xcf.images(groups, 0, 0, self.SIZE)["grade"])
    self.assertEqual(int(footprint.max()), 0)
    self.assertNotIn("grade", terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE), "no layer, no picture")

  def test_without_aerodromes_layers_there_is_no_houses_image(self):
    self.assertNotIn("houses", terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE))

  def test_a_railway_is_cut_through_a_wood_as_wide_as_a_road_and_never_written_in_red(self):
    import numpy as np
    groups = self.groups()
    groups["forest"][:, :] = (0, 255, 0, 255)  # a wood across all of it
    plain = np.asarray(terrainfu.xcf.images(groups, 0, 0, self.SIZE)["terrain"])
    # a line along row 5, over the 800 units: the pixel is 100 units
    line = [np.array([[-380.0, -100.0], [380.0, -100.0]])]
    made = terrainfu.xcf.images(groups, 0, 0, self.SIZE, rails=line)
    cleared = np.asarray(made["terrain"])
    row = 4 + 1  # y = -100 is 5 pixels down
    self.assertEqual(int(plain[row, 4, 1]), 255)
    self.assertEqual(int(cleared[row, 4, 1]), 0)
    self.assertLess(int(cleared[row - 1, 4, 1]), 255, "a texel beyond")
    self.assertEqual(int(cleared[row - 4, 4, 1]), 255, "and no more")
    # nothing else is changed, and no red is written
    self.assertTrue(np.array_equal(cleared[..., 0], plain[..., 0]))
    self.assertTrue(np.array_equal(cleared[..., 2], plain[..., 2]))

  def test_a_graded_railway_moves_the_heightmap_in_its_footprint_alone_and_clears_the_woods_from_the_slopes_too(self):
    import math
    import numpy as np
    size, n = 1000.0, 201
    cols = np.arange(n) * size / (n - 1) - size / 2
    ridge = 100.0 + 30.0 * np.exp(-(cols / 75.0) ** 2)  # a ridge across the line at x = 0
    groups = self.groups(n)
    gray = np.round(np.tile(ridge / 400.0 * 65535, (n, 1))).astype(np.uint16)
    groups["heightmap"] = np.stack([gray, gray, gray, np.full((n, n), 65535, np.uint16)], axis=-1)
    groups["forest"][:, :] = (0, 255, 0, 255)  # a wood across all of it
    line = [np.array([[-450.0, 0.0], [450.0, 0.0]])]
    plain = terrainfu.xcf.images(groups, 0, 0, size, rails=line)
    grade = {"lines": line, "z_range": (0.0, 400.0)}
    made = terrainfu.xcf.images(groups, 0, 0, size, rails=line, grade=grade)
    before, after = np.asarray(plain["heightmap"]).astype(np.int64), np.asarray(made["heightmap"]).astype(np.int64)
    moved = before != after
    self.assertTrue(moved.any())
    self.assertLess(int(moved.sum()), 0.2 * n * n)
    self.assertLess(int(after[100, 100]), int(before[100, 100]), "the ridge is cut through where the rails cross it")
    wood_before, wood_after = np.asarray(plain["terrain"])[..., 1], np.asarray(made["terrain"])[..., 1]
    # the woods are cleared from the footprint, slopes and bed, which reaches farther than the railway's own two texels
    self.assertTrue((wood_after[moved] == 0).all())
    self.assertGreater(int((wood_after == 0).sum()), int((wood_before == 0).sum()) + 100)
    self.assertEqual(int(wood_after[10, 10]), 255, "and none is cleared far from it")
    self.assertGreater(grade["report"]["lines"][0]["cut"], 3.0)
    # the footprint is made as an image, at the heightmap's pixels, for the brushes
    footprint = np.asarray(made["grade"]) > 127
    self.assertEqual(footprint.shape, after.shape)
    self.assertTrue(footprint[moved].all())
    self.assertNotIn("grade", plain)
    # a map without the switch is made as it was
    again = terrainfu.xcf.images(groups, 0, 0, size, rails=line)
    self.assertTrue(np.array_equal(np.asarray(again["heightmap"]), np.asarray(plain["heightmap"])))
    self.assertTrue(np.array_equal(np.asarray(again["terrain"]), np.asarray(plain["terrain"])))

  def test_a_layer_of_rails_is_the_railway_its_mask_is_written_and_the_woods_are_cleared_from_under_it(self):
    import numpy as np
    groups = self.groups()
    groups["forest"][:, :] = (0, 255, 0, 255)
    groups["rails"] = np.zeros((8, 8, 4), np.uint8)
    groups["rails"][5, 0:8] = (255, 255, 255, 255)
    made = terrainfu.xcf.images(groups, 0, 0, self.SIZE)
    mask = np.asarray(made["rails"])
    self.assertEqual(int(mask[5, 4]), 255)
    self.assertEqual(int(mask[4, 4]), 0)
    cleared = np.asarray(made["terrain"])
    self.assertEqual(int(cleared[5, 4, 1]), 0, "no tree on the drawn rails")
    self.assertEqual(int(cleared[1, 4, 1]), 255, "and the rest as it was")
    # the layer is the railway: lines given besides are not what is cleared
    elsewhere = [np.array([[-380.0, 300.0], [380.0, 300.0]])]
    again = np.asarray(terrainfu.xcf.images(groups, 0, 0, self.SIZE, rails=elsewhere)["terrain"])
    self.assertTrue(np.array_equal(again, cleared))
    # a layer with nothing painted writes no mask, and leaves the woods
    groups["rails"][:] = 0
    blank = terrainfu.xcf.images(groups, 0, 0, self.SIZE)
    self.assertNotIn("rails", blank)
    self.assertEqual(int(np.asarray(blank["terrain"])[5, 4, 1]), 255)

  def test_the_aerodromes_roads_have_the_woods_cleared_a_texel_from_them_and_are_left_out_of_the_houses_image(self):
    import numpy as np
    groups = self.groups()
    groups["roads-aerodromes"] = np.zeros((8, 8, 4), np.uint8)
    groups["roads-aerodromes"][4, 1:7] = (255, 0, 0, 255)
    made = terrainfu.xcf.images(groups, 0, 0, self.SIZE)
    terrain, houses = np.asarray(made["terrain"]), np.asarray(made["houses"])
    plain = np.asarray(terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE)["terrain"])
    # the houses image is the map as it was, to the last level
    self.assertTrue(np.array_equal(houses, plain))
    self.assertEqual(tuple(terrain[4, 3]), (255, 0, 0))
    self.assertEqual(int(houses[4, 3, 0]), 0)
    # the wood at column 2 is cleared on the road and on the rows beside it, and stands two rows away
    self.assertEqual(int(plain[4, 2, 1]), 255)
    self.assertEqual(int(terrain[4, 2, 1]), 0)
    self.assertEqual(int(terrain[3, 2, 1]), 0)
    self.assertEqual(int(terrain[2, 2, 1]), 255)
    # the roads that were painted stay, and so do the rivers
    self.assertEqual(tuple(terrain[1, 0]), (255, 0, 0))
    self.assertEqual(tuple(terrain[5, 5]), (0, 0, 255))

  def test_the_aerodromes_layers_are_groups_of_their_own_that_a_render_may_lack(self):
    self.assertEqual(terrainfu.xcf.APART, "-aerodromes")
    self.assertEqual(terrainfu.xcf.APART_GROUPS, ("roads-aerodromes", "forest-aerodromes"))
    for group in terrainfu.xcf.APART_GROUPS:
      self.assertNotIn(group, terrainfu.xcf.GROUPS)

  def test_the_trees_beside_the_aerodromes_roads_are_woods_laid_there_and_are_left_out_of_the_houses_image(self):
    import numpy as np
    groups = self.groups()
    groups["roads-aerodromes"] = np.zeros((8, 8, 4), np.uint8)
    groups["roads-aerodromes"][4, 1:7] = (255, 0, 0, 255)
    groups["forest-aerodromes"] = np.zeros((8, 8, 4), np.uint8)
    groups["forest-aerodromes"][3, 1:7] = (110, 170, 40, 255)
    groups["forest-aerodromes"][5, 3] = (110, 170, 40, 128)
    made = terrainfu.xcf.images(groups, 0, 0, self.SIZE)
    terrain, houses = np.asarray(made["terrain"]), np.asarray(made["houses"])
    plain = np.asarray(terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE)["terrain"])
    self.assertTrue(np.array_equal(houses, plain))
    # the row of trees stands where the woods were cleared beside the road, over a texel of it
    self.assertEqual(int(terrain[3, 4, 1]), 255)
    self.assertEqual(int(houses[3, 4, 1]), 0)
    # faintly laid, faintly green
    self.assertEqual(int(terrain[5, 3, 1]), 128)
    # and the trees alone are no roads
    only = self.groups()
    only["forest-aerodromes"] = groups["forest-aerodromes"]
    alone = terrainfu.xcf.images(only, 0, 0, self.SIZE)
    self.assertEqual(int(np.asarray(alone["terrain"])[3, 4, 0]), 0)
    self.assertEqual(int(np.asarray(alone["terrain"])[3, 4, 1]), 255)
    self.assertTrue(np.array_equal(np.asarray(alone["houses"]), plain))

  def test_the_city_mask_is_the_city_layer(self):
    import numpy as np
    city = np.asarray(terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE)["city"])
    self.assertEqual(int(city.sum()) // 255, 4)
    self.assertEqual(int(city[3, 3]), 255)
    self.assertEqual(int(city[0, 0]), 0)

  def test_the_front_is_its_painted_band_faded(self):
    import numpy as np
    made = np.asarray(terrainfu.xcf.images(self.groups(), 0, 0, self.SIZE)["front"])
    band = np.zeros((8, 8), dtype=bool)
    band[:, 3:5] = True
    self.assertTrue(np.array_equal(made, np.round(front.from_band(band, self.SIZE) * 255).astype(np.uint8)))
    self.assertTrue((made[:, 3:5] > 128).all())
    self.assertTrue(((made[:, 2] > 0) & (made[:, 2] < 128)).all())
    self.assertEqual(int(made[:, 0].max()), 0)

  def test_the_heightmap_is_sixteen_bit_and_its_blocks_a_mean(self):
    import numpy as np
    made = terrainfu.xcf.images(self.groups(8), 4, 0, self.SIZE)["heightmap"]
    self.assertEqual(made.mode, "I;16")
    self.assertEqual(made.size, (4, 4))
    values = np.asarray(made).astype(np.float64) / 65535.0
    self.assertAlmostEqual(values[3, 3], 128 / 255, places=3)
    # one white pixel of the block's four
    self.assertAlmostEqual(values[0, 0], (3 * 128 + 255) / 4 / 255, places=3)

  def test_smoothing_closes_a_step(self):
    import numpy as np
    step = np.zeros((16, 16))
    step[:, 8:] = 1.0
    blurred = terrainfu.xcf.smooth(step, 2.0)
    self.assertEqual(blurred.shape, step.shape)
    self.assertTrue(0.0 < blurred[8, 7] < blurred[8, 8] < 1.0)

  def test_a_sixteen_bit_heightmap_keeps_its_bits(self):
    import numpy as np
    groups = self.groups(8)
    groups["heightmap"] = np.full((8, 8, 4), 65535, np.uint16)
    groups["heightmap"][..., :3] = 12345
    made = np.asarray(terrainfu.xcf.images(groups, 0, 0, self.SIZE)["heightmap"])
    self.assertEqual(int(made[2, 2]), 12345)

  def test_a_size_that_does_not_divide_is_refused(self):
    with self.assertRaises(SystemExit):
      terrainfu.xcf.images(self.groups(8), 3, 0, self.SIZE)


@unittest.skipUnless(front, "terrainfu pack needs numpy, scipy and Pillow")
class PackTest(unittest.TestCase):
  """The layers a map's images are packed into, which `terrainfu xcf` reads back. GIMP writes the file, which no test
  can run, and renders a group of one layer as that layer."""

  @classmethod
  def setUpClass(cls):
    import terrainfu.pack
    cls.pack = terrainfu.pack
    rng = np.random.default_rng(1)
    cls.heightmap = rng.integers(0, 65536, (32, 32)) / 65535.0
    cls.terrain = rng.integers(0, 256, (64, 64, 3)) / 255.0
    cls.front = front.draw([(0, 800, 200), (0, -800, 200)], 1600, 64)
    cls.city = np.zeros((64, 64))
    cls.city[4:8, 4:8] = 1.0

  def test_the_layers_are_laid_out_and_coloured_as_verduns(self):
    layers = self.pack.layers(self.heightmap, self.terrain, self.city, self.front, 16)
    self.assertEqual(list(layers), ["forest", "roads", "city", "water", "front", "heightmap"])
    self.assertEqual(tuple(layers["roads"][0, 0, :3]), (65535, 0, 0))
    self.assertEqual(tuple(layers["front"][0, 0, :3]), (144 * 257, 94 * 257, 0))
    self.assertEqual(layers["heightmap"].dtype, np.uint16)
    self.assertTrue((layers["heightmap"][..., 3] == 65535).all())
    # the heightmap is repeated, two by two, to the terrain map's size
    self.assertEqual(layers["heightmap"].shape, (64, 64, 4))
    self.assertEqual(int(layers["heightmap"][1, 1, 0]), int(layers["heightmap"][0, 0, 0]))

  def test_xcf_reads_back_what_was_packed(self):
    made = terrainfu.xcf.images(self.pack.layers(self.heightmap, self.terrain, self.city, self.front, 16), 32, 0, 1600)
    self.assertTrue(np.array_equal(np.asarray(made["heightmap"]), np.round(self.heightmap * 65535).astype(np.uint16)))
    self.assertTrue(np.array_equal(np.asarray(made["terrain"]), np.round(self.terrain * 255).astype(np.uint8)))
    self.assertTrue(np.array_equal(np.asarray(made["city"]) > 0, self.city > 0))
    self.assertLess(float(np.abs(np.asarray(made["front"]) / 255.0 - self.front).max()), 0.05)

  def test_no_city_or_front_is_an_empty_layer(self):
    layers = self.pack.layers(self.heightmap, self.terrain, bits=8)
    self.assertEqual(layers["city"].dtype, np.uint8)
    self.assertEqual(int(layers["city"][..., 3].max()), 0)
    self.assertEqual(int(layers["front"][..., 3].max()), 0)


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class ViaductTest(unittest.TestCase):
  """No road lies on the ground under a deck that stands far over it."""

  def test_viaduct_mask(self):
    from terrainfu import bridges
    n, size = 128, 512.0
    texel = size / n
    cols = (np.arange(n) + 0.5) * texel - size / 2
    # a valley across the map from north to south, 40 units deep in the middle, with its banks level at 100
    z = np.tile(100.0 - 40.0 * np.clip(1.0 - np.abs(cols) / 100.0, 0.0, 1.0), (n, 1))
    deck = bridges.Bridge("v", "road", 0.0, 0.0, 0.0, 260.0, 8.0)
    mask = bridges.viaduct_mask([deck], z, size)
    # under the middle of the deck, 40 over the valley's floor, and not where the banks are less than 25 under it
    self.assertTrue(mask[n // 2, n // 2])
    self.assertFalse(mask[n // 2, 5])
    self.assertFalse(mask[n // 2, n - 5])
    # nor away from the deck's width
    self.assertFalse(mask[n // 2 + 20, n // 2])
    # a low bridge is none, and neither is a railway's
    self.assertFalse(bridges.viaduct_mask([deck], np.full((n, n), 99.0), size).any())
    self.assertFalse(bridges.viaduct_mask([bridges.Bridge("r", "rail", 0.0, 0.0, 0.0, 260.0, 4.0)], z, size).any())


class DetailMapTest(unittest.TestCase):
  """The detail map's road channels, which the stage draws gravel by."""

  def test_no_road_in_built_land(self):
    from terrainfu import detailmap
    n, size = 64, 256.0
    texel = size / n
    cols = (np.arange(n) + 0.5) * texel
    edge = np.tile(np.abs(cols - size / 2)[:, None] - 6.0, (1, n)).T.astype(np.float32)  # a road, 12 units wide, from north to south
    built = np.zeros((n, n), bool)
    built[:, :n // 4] = True
    plain = detailmap.make_detail(edge, (size, size), n)
    paved = detailmap.make_detail(edge, (size, size), n, built=built)
    road = n // 2
    self.assertGreater(plain[10, road, 0], 0)
    self.assertTrue(np.array_equal(plain[:, n // 4:], paved[:, n // 4:]))
    # where the land is built, there is no road, and the map says so by its marker: blue 255 with red below it, and red 0 where no street is near
    self.assertTrue((paved[:, :n // 4, 2] == 255).all())
    self.assertTrue((paved[:, :n // 4, 0] < 255).all())
    self.assertTrue((paved[:, :n // 4, 0] == 0).all())
    # a street in built land has its signed distance in red, as a road has it in blue
    built = np.zeros((n, n), bool)
    built[:, n // 4:] = True
    street = detailmap.make_detail(edge, (size, size), n, built=built)
    self.assertEqual(street[10, road, 2], 255)
    # the carriageway is 7 units about the road's middle, whose 12 units are the road (drawn at a unit a texel, as the smoothing is of a few texels)
    fine = np.tile(np.abs(np.arange(96) + 0.5 - 48.0)[None, :] - 6.0, (96, 1)).astype(np.float32)
    lane = detailmap.carriageway(fine, 1.0)
    self.assertGreaterEqual(int(lane[48, 48]), 128 + 2.0 / 0.25)
    self.assertLess(int(lane[48, 48 + 5]), 128)
    self.assertLess(int(lane[48, 48 + 30]), 40)
    self.assertTrue((street[:, :n // 4] == plain[:, :n // 4]).all())

  def test_a_street_keeps_its_carriageway_at_the_texels_of_a_large_map(self):
    from terrainfu import detailmap
    for half in (3.0, 4.0, 10.0):
      for offset in (0.0, 1.0, 2.0):
        across = np.abs((np.arange(96) + 0.5 - 48.0) * 4.0 + offset) - half
        lane = detailmap.carriageway(np.tile(across[None, :], (96, 1)).astype(np.float32), 4.0)[48].astype(float)
        wide = (np.interp(np.arange(0.0, 95.0, 0.05), np.arange(96), lane) > 128).sum() * 0.05 * 4.0
        self.assertGreater(wide, 4.5, f"a road of {half * 2:g} units, {offset:g} off the texels")
        self.assertLess(wide, 7.0 + 4.0)  # an axis between two texels takes both

  def test_a_narrow_lane_across_the_texels_is_cobbled_unbroken(self):
    from scipy.ndimage import map_coordinates
    from terrainfu import detailmap
    texel, n = 18000 / 4096, 160
    y, x = np.mgrid[:n, :n]
    along = np.linspace(-50.0, 50.0, 800)
    for half in (1.6, 2.5):
      for degrees in (5, 17, 33, 45):
        up, right = math.sin(math.radians(degrees)), math.cos(math.radians(degrees))
        edge = (np.abs((y - 80.3) * right - (x - 80.3) * up) * texel - half).astype(np.float32)
        lane = detailmap.carriageway(edge, texel).astype(float)
        middle = map_coordinates(lane, [80.3 + along * up, 80.3 + along * right], order=1)
        self.assertGreater(middle.min(), 128 + 3, f"a lane {half * 2:g} units wide at {degrees} degrees")


class DetailTest(unittest.TestCase):
  """The finer detail laid over a map of 512 pixels over 4000 units, about Cappy's 8 units a pixel: two roads that meet
  at a village, a river with soft banks, a wood, a city and a band of front. GIMP writes the layers, which no test can
  run."""

  SIZE = 4000.0
  SEED = 1918

  @classmethod
  def setUpClass(cls):
    import terrainfu.detail
    cls.detail = terrainfu.detail
    n = 512
    cls.terrain = np.zeros((n, n, 3), np.float32)
    cls.terrain[255:257, :, 0] = 1.0  # a road from west to east
    cls.terrain[:, 127:129, 0] = 1.0  # and one from north to south, which meets it at a village
    cls.terrain[:, 380:384, 2] = 1.0  # a river, its banks painted softly
    cls.terrain[:, (378, 385), 2] = 0.3
    cls.terrain[:, (377, 386), 2] = 0.03
    rows, cols = np.mgrid[:n, :n]
    cls.terrain[..., 1] = (np.hypot(rows - 100, cols - 300) < 30).astype(np.float32)  # a wood
    cls.city = np.zeros((n, n), bool)
    cls.city[400:460, 40:100] = True
    cls.terrain[420:440, 60:80, 1] = 1.0  # a park in the city
    cls.front = np.zeros((n, n), np.float32)
    cls.front[:, 460:] = 1.0
    cls.preset = ground.PRESETS["farmland"]
    cls.centers = cls.detail.villages(cls.terrain, cls.SIZE, 0.0)
    cls.layers, cls.cut = cls.detail.detail(cls.terrain, cls.city, cls.front, cls.SIZE, cls.SEED, cls.preset,
                                            centers=cls.centers)
    cls.texel = cls.SIZE / n

  def world(self, row, col):
    return -self.SIZE / 2 + (col + 0.5) * self.texel, self.SIZE / 2 - (row + 0.5) * self.texel

  def test_the_layers_are_the_passs_and_are_laid_over_the_woods(self):
    self.assertEqual(list(self.layers), [name for name, _ in self.detail.LAYERS])
    self.assertTrue(all(name.startswith("forest") for name in self.layers), "terrainfu xcf reads them as woods")
    self.assertFalse(self.cut.any(), "the woods are as painted, unless they are squared")

  def test_nothing_is_laid_in_the_water_on_the_roads_in_the_city_the_front_or_the_woods(self):
    roads, woods, water = self.terrain[..., 0], self.terrain[..., 1], self.terrain[..., 2]
    kept = (water >= 0.05) | (roads >= 0.3) | self.city | (self.front >= 0.2) | (woods >= 0.5)
    for name, layer in self.layers.items():
      self.assertEqual(float(layer[kept].max()), 0.0, name)

  def test_the_hedges_stand_on_the_grounds_hedges(self):
    # the ground's fields, cut from the same seed as `terrainfu ground` cuts them, whose first draw is the parcels
    fields = ground.Fields(np.random.default_rng(self.SEED), (self.SIZE, self.SIZE), self.preset)
    rows, cols = np.nonzero(self.layers["forest-hedges"] > 0.2)
    self.assertGreater(len(rows), 200)
    x, y = self.world(rows, cols)
    _, _, edge = fields.nearest(x.astype(np.float32), y.astype(np.float32))
    self.assertLess(float(np.abs(edge).max()), max(3.5, self.detail.ROW_TEXELS * self.texel / 2) + self.texel / 2)

  def test_a_share_of_the_fields_edges_are_hedged(self):
    fields = ground.Fields(np.random.default_rng(self.SEED), (self.SIZE, self.SIZE), self.preset)
    x, y = np.meshgrid(*self.world(np.arange(512), np.arange(512))[::-1])
    x, y = self.world(*np.mgrid[:512, :512])
    _, _, edge = fields.nearest(x.astype(np.float32), y.astype(np.float32))
    roads, woods, water = self.terrain[..., 0], self.terrain[..., 1], self.terrain[..., 2]
    open_edges = (np.abs(edge) < self.texel / 2) & (self.front == 0) & ~self.city & (woods == 0) & (water == 0) & \
                 (roads == 0)
    hedged = float((self.layers["forest-hedges"][open_edges] > 0).mean())
    self.assertGreater(hedged, 0.1)
    self.assertLess(hedged, 0.9)

  def test_trees_line_stretches_of_the_roads_and_the_rivers_banks(self):
    roadside = self.layers["forest-roadside"]
    beside = roadside[:240, 129:132]  # along the road to the north, outside the village
    self.assertLess(float((beside.max(axis=1) > 0).mean()), 0.95, "only stretches of the road")
    banks = self.layers["forest-riverside"][:, 386:390]
    self.assertGreater(float((banks.max(axis=1) > 0.3).mean()), 0.3)
    # misc_vegetation plants trees where the green is a half or more, and none where it is less: each row of trees
    # is a half or more along its middle, wherever it is laid, however narrow it is
    for name, across in (("roadside", beside), ("riverside", banks)):
      laid = across.max(axis=1)
      self.assertGreaterEqual(float(laid[laid > 0.1].min()), 0.5, name)
    self.assertGreaterEqual(float(self.layers["forest-hedges"].max()), 0.99)

  def test_the_village_is_where_the_roads_meet_and_has_its_orchards(self):
    junction = self.world(255.5, 127.5)
    self.assertTrue(any(math.hypot(x - junction[0], y - junction[1]) < 30 for x, y in self.centers))
    orchards = self.layers["forest-orchards"]
    self.assertEqual(float(orchards.max()), 1.0, "as green as the woods")
    rows, cols = np.nonzero(orchards)
    x, y = self.world(rows, cols)
    nearest = np.min([np.hypot(x - vx, y - vy) for vx, vy in self.centers], axis=0)
    self.assertLess(float(nearest.max()), self.detail.VILLAGE_RADIUS + 100 + self.texel)
    # behind the houses, their yards and the barns across them, which sceneryfu stands nowhere over a half
    road = np.minimum(np.abs(rows - 255.5), np.abs(cols - 127.5)) * self.texel - self.texel
    self.assertGreater(float(road.min()), self.detail.ORCHARD_BACK - self.texel)
    # and in rows, a half of the orchard planted
    from scipy.ndimage import binary_closing
    period = max(2, int(round(self.detail.ORCHARD_ROWS / self.texel)))
    plots = binary_closing(orchards > 0, np.ones((period + 1, period + 1), bool))
    self.assertGreater(float((orchards[plots] > 0).mean()), 0.35)
    self.assertLess(float((orchards[plots] > 0).mean()), 0.7)
    # and the houses along its streets stand among no trees by the road
    rows, cols = np.nonzero(self.layers["forest-roadside"])
    x, y = self.world(rows, cols)
    nearest = np.min([np.hypot(x - vx, y - vy) for vx, vy in self.centers], axis=0)
    self.assertGreater(float(nearest.min()), self.detail.VILLAGE_RADIUS - self.texel)

  def test_villages_given_are_the_villages(self):
    self.assertEqual(self.detail.villages(self.terrain, self.SIZE, 0.0, [(100.0, 200.0)]), [(100.0, 200.0)])

  def test_the_same_seed_lays_the_same_detail(self):
    again, _ = self.detail.detail(self.terrain, self.city, self.front, self.SIZE, self.SEED, self.preset,
                                  centers=self.centers)
    for name in self.layers:
      self.assertTrue(np.array_equal(again[name], self.layers[name]), name)
    other, _ = self.detail.detail(self.terrain, self.city, self.front, self.SIZE, self.SEED + 1, self.preset,
                                  centers=self.centers)
    self.assertFalse(np.array_equal(other["forest-hedges"], self.layers["forest-hedges"]))

  def test_the_layers_stack_as_gimp_stacks_them(self):
    woods = np.array([1.0, 1.0, 0.5, 0.0], np.float32)
    mask = np.array([1.0, 0.0, 1.0, 1.0], np.float32)
    layers = {name: np.zeros(4, np.float32) for name, _ in self.detail.LAYERS}
    layers["forest-hedges"] = np.array([0.0, 0.0, 0.5, 0.7], np.float32)
    self.assertTrue(np.allclose(self.detail.stack(woods, layers, mask), [1.0, 0.0, 0.75, 0.7]))

  def test_squared_woods_fill_or_clear_whole_plots_but_the_citys_parks(self):
    layers, cut = self.detail.detail(self.terrain, self.city, self.front, self.SIZE, self.SEED, self.preset,
                                     centers=self.centers, edge_cell=110.0)
    woods, edges = self.terrain[..., 1], layers["forest-edges"]
    squared = (edges + woods * (1.0 - cut) * (1.0 - edges))[50:150, 250:350]
    self.assertTrue(cut.any() and edges.any())
    # about as much wood as was painted, and every pixel of it wood or not
    self.assertLess(abs(float(squared.sum()) / float(woods[50:150, 250:350].sum()) - 1.0), 0.25)
    self.assertTrue(np.isin(squared, (0.0, 1.0)).all())
    self.assertFalse(np.array_equal(squared, woods[50:150, 250:350]))
    self.assertFalse(cut[self.city].any() or layers["forest-edges"][self.city].any())


@unittest.skipUnless(Image and water, "Pillow, numpy, scipy and scikit-image are needed")
class GradeTest(unittest.TestCase):
  """A river 20 units wide, painted straight across rolling land that rises to the east, on a 401 by 401 map of a
  2000 unit square, five units a pixel."""

  EXTENT = (2000.0, 2000.0)

  def land(self):
    xs = np.linspace(-1000, 1000, 401)
    x, y = np.meshgrid(xs, xs[::-1])
    return 100 + 0.01 * x + 20 * np.sin(x / 120) + 10 * np.cos(y / 170), x, y

  def river(self, y, lake=None):
    blue = (np.abs(y) <= 10).astype(float)
    if lake is not None:
      x = np.meshgrid(np.linspace(-1000, 1000, 401), np.linspace(-1000, 1000, 401))[0]
      blue[np.hypot(x - lake[0], y - lake[1]) <= lake[2]] = 1.0
    return blue

  def water_above_banks(self, z, blue, out):
    """The ground `out` units beside the water, less the water's height, at each pixel `out` from it."""
    def height(x, y):
      col, row = (x + 1000) / 5, (1000 - y) / 5
      return float(ndimage_map(z, row, col))
    from scipy import ndimage

    def ndimage_map(a, row, col):
      return ndimage.map_coordinates(a, [[row], [col]], order=1, mode="nearest")[0]
    plan = water.plan_water(WaterSpec(blue), height, (-1000, 1000), (-1000, 1000), 12)
    dist, (nr, nc) = ndimage.distance_transform_edt(blue <= 0.5, return_indices=True, sampling=5)
    ring = (blue <= 0.5) & (np.abs(dist - out) < 2.6)
    return z[ring] - plan.level[nr[ring], nc[ring]]

  def test_the_banks_never_rise_downstream_and_the_water_lies_just_below_them(self):
    z, x, y = self.land()
    blue = self.river(y)
    graded, report = grade.grade(z, blue, self.EXTENT)
    self.assertEqual(len(report), 1)
    # the river leaves the map at both ends: its mouth is the west, where its bank is lower
    self.assertLess(report[0]["mouth"][0], -900)
    bank = graded[np.abs(y[:, 0]) <= 40]
    self.assertTrue((np.diff(bank, axis=1) >= -1e-6).all())
    # the water lies a freeboard below its banks, and a little more where the river runs steep, as here it climbs
    # up to eight in a hundred, where `terrainfu brushes` lowers it toward the water just downstream
    before, after = self.water_above_banks(z, blue, 15), self.water_above_banks(graded, blue, 15)
    # (the ripples are 40 high, more than a ridge that the water is cut through: it rises to them, from each end)
    self.assertGreater(float(np.median(before)), 3)
    self.assertGreater(float(before.max()), 5)
    self.assertLess(float(np.median(after)), 1.6)
    self.assertLess(float(after.max()), 4)
    self.assertGreater(float(after.min()), 0)

  def test_the_land_beyond_is_cut_no_steeper_than_the_slope_and_far_land_is_untouched(self):
    z, x, y = self.land()
    graded, _ = grade.grade(z, self.river(y), self.EXTENT, slope=20)
    changed = np.abs(graded - z) > 0.01
    self.assertTrue(changed.any())
    gy, gx = np.gradient(graded, 5.0)
    steepest = np.degrees(np.arctan(np.hypot(gx, gy)))
    beyond = np.abs(y) > 10 + 60 + 10
    # the land itself is no steeper than 14 degrees: a valley's cut walls are no steeper than the slope, and where the
    # land lies below the river, it falls from the bank no steeper than the fall, 35
    cut, filled = beyond & (graded < z - 0.01), beyond & (graded > z + 0.01)
    self.assertTrue(cut.any() and filled.any())
    self.assertLess(float(steepest[cut].max()), 21)
    self.assertLess(float(steepest[filled].max()), 36)
    far = np.abs(y) > 600
    np.testing.assert_array_equal(graded[far], z[far])

  def test_a_lake_on_the_river_is_flat(self):
    z, x, y = self.land()
    blue = self.river(y, lake=(200, 0, 150))
    graded, _ = grade.grade(z, blue, self.EXTENT)
    middle = np.hypot(x - 200, y) <= 60
    self.assertLess(float(np.ptp(graded[middle])), 0.01)

  def test_the_cli_writes_a_heightmap_the_size_of_the_one_given(self):
    z, x, y = self.land()
    with tempfile.TemporaryDirectory() as d:
      heights, terrain, out = (str(Path(d) / n) for n in ("h.png", "t.png", "g.png"))
      Image.frombytes("I;16", (401, 401), np.round((z - 0) / 400 * 65535).astype("<u2").tobytes()).save(heights)
      # the terrain map twice the size, as Verdun's is
      big = np.kron(self.river(y), np.ones((2, 2)))[:801, :801]
      rgb = np.zeros((801, 801, 3), dtype=np.uint8)
      rgb[..., 2] = np.round(big * 255).astype(np.uint8)
      Image.fromarray(rgb, "RGB").save(terrain)
      args = ["grade", heights, terrain, out, "--size", "2000", "2000", "--z-range", "0", "400"]
      with contextlib.redirect_stderr(io.StringIO()):
        self.assertEqual(terrainfu.main(args), 0)
        self.assertEqual(terrainfu.main(args + ["--fill", "2"]), 1)
      graded = Image.open(out)
      self.assertEqual((graded.size, graded.mode), ((401, 401), "I;16"))
      self.assertFalse(np.array_equal(np.asarray(graded), np.asarray(Image.open(heights))))


def gimp_installed():
  try:
    terrainfu.xcf.find_gimp()
    return True
  except SystemExit:
    return False


@unittest.skipUnless(np and gimp_installed(), "adding layers to an .xcf needs numpy and GIMP 3")
class AddLayersTest(unittest.TestCase):
  """GIMP's own passes over a small .xcf, which take a few seconds each: where GIMP 3 is not installed they are skipped."""

  @classmethod
  def setUpClass(cls):
    from PIL import Image
    cls.folder = tempfile.mkdtemp(prefix="terrainfu-test-xcf-")
    folder = Path(cls.folder)
    Image.fromarray(np.full((16, 16), 128, np.uint8)).save(folder / "heightmap.png")
    Image.fromarray(np.zeros((16, 16, 3), np.uint8)).save(folder / "terrain.png")
    cls.base = str(folder / "base.xcf")
    with contextlib.redirect_stderr(io.StringIO()):
      code = terrainfu.main(["pack", cls.base, "--heightmap", str(folder / "heightmap.png"), "--terrain", str(folder / "terrain.png")])
    assert code == 0
    # three layers, laid in under the first two of the file's, the first of them the top
    cls.laid = str(folder / "laid.xcf")
    work = tempfile.mkdtemp(dir=cls.folder)
    terrainfu.xcf.add_layers(cls.base, cls.laid, [("Rails", cls.layer((1, 1))), ("rails-a", cls.layer((2, 2))), ("rails-b", cls.layer((3, 3)))],
                             work, position=2)

  @classmethod
  def tearDownClass(cls):
    import shutil
    shutil.rmtree(cls.folder, ignore_errors=True)

  def setUp(self):
    self.work = tempfile.mkdtemp(dir=self.folder)

  def names(self, xcf):
    """The top level layers of an .xcf, top first."""
    with contextlib.redirect_stderr(io.StringIO()):
      terrainfu.xcf.render(xcf, self.work)
    return Path(self.work, "layers.txt").read_text().split("\n")

  @staticmethod
  def layer(*pixels, colour=(255, 0, 0)):
    out = np.zeros((16, 16, 4), np.uint8)
    for x, y in pixels:
      out[y, x] = colour + (255,)
    return out

  def test_layers_are_laid_in_at_the_position_asked_the_first_of_them_the_top(self):
    with contextlib.redirect_stderr(io.StringIO()):
      sizes, _ = terrainfu.xcf.render(self.laid, self.work)
    self.assertEqual(Path(self.work, "layers.txt").read_text().split("\n"),
                     ["forest", "roads", "Rails", "rails-a", "rails-b", "city", "water", "front", "heightmap"])
    # the `rails` group is the three, over each other; the first was laid at (1, 1) and the last at (3, 3)
    alpha = terrainfu.xcf.load(self.work, "rails", sizes["rails"])[..., 3]
    self.assertEqual({(x, y) for y, x in zip(*np.nonzero(alpha))}, {(1, 1), (2, 2), (3, 3)})

  def test_layers_named_are_taken_out_whatever_their_case_and_every_other_is_as_it_was(self):
    xcf = str(Path(self.folder) / "out.xcf")
    # a pattern with a star needs both ends: `forest*-aerodromes` is not `forest`, and a name alone is the whole name
    terrainfu.xcf.add_layers(self.laid, xcf, directory=self.work, remove=["RAILS", "rails-*", "forest*-aerodromes", "road"])
    self.assertEqual(self.names(xcf), ["forest", "roads", "city", "water", "front", "heightmap"])

  def test_a_layer_of_the_wrong_size_and_a_step_that_stops_write_no_file(self):
    xcf = str(Path(self.folder) / "never.xcf")
    with self.assertRaisesRegex(terrainfu.xcf.XcfError, "the image is 16 x 16 pixels, not 8 x 8"):
      terrainfu.xcf.add_layers(self.base, xcf, [("rails", np.zeros((8, 8, 4), np.uint8))], self.work)
    with self.assertRaisesRegex(terrainfu.xcf.XcfError, "^stopped here$"):
      terrainfu.xcf.add_layers(self.base, xcf, directory=self.work, also="error = extra['why']", extra=dict(why="stopped here"))
    self.assertFalse(Path(xcf).exists())
    with self.assertRaisesRegex(terrainfu.xcf.XcfError, "not an RGBA image"):
      terrainfu.xcf.add_layers(self.base, xcf, [("a", self.layer()), ("b", np.zeros((8, 8, 4), np.uint8))], self.work)

  def test_a_railway_is_drawn_once_and_a_second_time_only_where_it_is_asked_for(self):
    folder = Path(self.folder)
    ent = folder / "_rails.ent"
    ent.write_text("".join(
      f'{{\n"classname" "path_corner"\n"targetname" "r{i}"\n"target" "r{i + 1}"\n"origin" "{x} 0 0"\n"net" "rail"\n}}\n'
      for i, x in enumerate((-300, -100, 100, 300))))
    like = folder / "terrain.png"
    xcf = str(folder / "railed.xcf")
    args = ["raillayer", self.base, xcf, "--rails", str(ent), "--size", "1024", "--like", str(like)]
    with contextlib.redirect_stderr(io.StringIO()):
      self.assertEqual(terrainfu.main(args), 0)
      # the file is the painter's now: drawn on, and not drawn over
      again = str(folder / "again.xcf")
      refused = io.StringIO()
      with contextlib.redirect_stderr(refused):
        self.assertEqual(terrainfu.main(["raillayer", xcf, again] + args[3:]), 1)
      self.assertIn("--replace", refused.getvalue())
      self.assertFalse(Path(again).exists())
      self.assertEqual(terrainfu.main(["raillayer", xcf, again, "--replace"] + args[3:]), 0)
    self.assertEqual(self.names(again).count("rails"), 1)


if __name__ == "__main__":
  unittest.main()


class SubTexelNoiseTest(unittest.TestCase):
    """noise() below a texel: a value a texel, the generator left where the lattice would have left it."""

    def test_the_generator_is_left_as_the_lattice_left_it_and_two_fields_in_a_row_differ(self):
        from terrainfu import ground
        a, b = np.random.default_rng(5), np.random.default_rng(5)
        one = ground.noise(a, 64, 6400.0, 3.0)  # a texel is 100 units: below it, a lattice of 2,136 across that is not built
        two = ground.noise(a, 64, 6400.0, 3.0)
        self.assertFalse(np.array_equal(one, two))
        b.standard_normal((2136, 2136))
        b.standard_normal((2136, 2136))
        self.assertEqual(a.standard_normal(4).tolist(), b.standard_normal(4).tolist())

    def test_it_is_as_wide_as_the_noise_it_stands_for(self):
        from terrainfu import ground
        below = ground.noise(np.random.default_rng(5), 256, 25600.0, 3.0)
        above = ground.noise(np.random.default_rng(5), 256, 25600.0, 300.0)
        self.assertAlmostEqual(float(below.std()), float(above.std()), places=3)
        self.assertLess(abs(float(below.mean())), 0.02)

    def test_a_wavelength_of_a_texel_or_more_is_as_it_was(self):
        from terrainfu import ground
        from terrainfu import par
        rng = np.random.default_rng(9)
        coarse = max(4, int(round(1000.0 / 40.0)) + 3)
        field = par.lattice(np.random.default_rng(9).standard_normal((coarse, coarse)), 64)
        want = (field / (2.5 * field.std())).astype(np.float32)
        # the deviation is measured on the lattice, sampled once a texel at least, and not on the field: the same to a few parts in a hundred
        got = ground.noise(rng, 64, 1000.0, 40.0)
        self.assertLess(float(np.abs(got - want).max()), 0.03 * float(np.abs(want).max()))


class BordersTest(unittest.TestCase):
  """`borders.parcel_borders`: the parcels' borders as the painter hedges or walls them, as segments with a kind, for what places models along them. The
  decision is the painter's own, read from its plan, and the painted picture is compared along them."""

  PIXELS, SIZE = 512, 4000.0

  @classmethod
  def setUpClass(cls):
    import argparse
    from terrainfu import borders, tiled
    cls.borders = borders
    cls.dir = tempfile.TemporaryDirectory()
    d = Path(cls.dir.name)
    heights = str(d / "heights.png")
    Image.fromarray((np.random.default_rng(3).random((64, 64)) * 40).astype(np.uint8), "L").save(heights)
    parser = argparse.ArgumentParser()
    ground.add_arguments(parser)
    args = parser.parse_args([heights, str(d / "g.jpg"), "--size", str(int(cls.SIZE)), str(int(cls.SIZE)), "--z-range", "0", "50",
                              "--pixels", str(cls.PIXELS), "--season", "summer", "--preset", "picardy"])
    cls.grp = tiled.prepare_group([args], allocate=False)
    pic = cls.grp.pics[0]
    cls.preset, cls.seed = pic.preset, pic.seed
    cls.rgb = ground.ground(**cls.grp.inp.arguments(pic.preset, pic.seed, plan=cls.grp.plan))[0]

  @classmethod
  def tearDownClass(cls):
    cls.dir.cleanup()

  def standing(self, n=256):
    return self.borders.hedge_standing(self.grp.plan.hedge, self.PIXELS, n)

  def borders_of(self, **more):
    return self.borders.parcel_borders(self.SIZE, self.seed, self.preset["parcel"], self.standing(), **more)

  def test_the_plan_holds_the_hedges_lattice(self):
    self.assertIsNotNone(self.grp.plan.hedge)
    self.assertTrue(0.05 < float((self.standing() >= 0.5).mean()) < 0.98)

  def test_segments_lie_in_the_map_with_a_kind(self):
    x1, y1, x2, y2, kind, a, b = self.borders_of(wall=ground.WALL_SHARE)
    self.assertGreater(len(x1), 10)
    for v in (x1, y1, x2, y2):
      self.assertLessEqual(float(np.abs(v).max()), self.SIZE / 2 + 1e-3)
    self.assertTrue(set(np.unique(kind)) <= {self.borders.HEDGE, self.borders.WALL})

  def test_the_painted_ground_is_dark_along_a_hedge_and_pale_along_a_wall(self):
    x1, y1, x2, y2, kind, a, b = self.borders_of(wall=0.3)
    half, texel = self.SIZE / 2, self.SIZE / self.PIXELS
    col = np.clip((((x1 + x2) / 2 + half) / texel).astype(int), 0, self.PIXELS - 1)
    row = np.clip(((half - (y1 + y2) / 2) / texel).astype(int), 0, self.PIXELS - 1)
    dark = self.rgb.mean(axis=2)
    off = (dark[np.clip(row - 6, 0, self.PIXELS - 1), col] + dark[np.clip(row + 6, 0, self.PIXELS - 1), col]) / 2
    # the painter paints a wall by ground.WALL_SHARE alone: a fresh share here would pick other borders, so only the shared ones are compared
    hedge, wall = kind == self.borders.HEDGE, kind == self.borders.WALL
    long = np.hypot(x2 - x1, y2 - y1) > 6 * texel
    self.assertGreater(int((hedge & long).sum()), 5)
    self.assertGreater(float((off - dark[row, col])[hedge & long].mean()), 0.03, "a hedge's stretches are darker than the fields beside them")

  def test_the_borders_painted_as_walls_are_pale_and_those_as_hedges_are_not(self):
    x1, y1, x2, y2, kind, a, b = self.borders_of(wall=ground.WALL_SHARE)
    half, texel = self.SIZE / 2, self.SIZE / self.PIXELS
    col = np.clip((((x1 + x2) / 2 + half) / texel).astype(int), 0, self.PIXELS - 1)
    row = np.clip(((half - (y1 + y2) / 2) / texel).astype(int), 0, self.PIXELS - 1)
    dark = self.rgb.mean(axis=2)
    off = (dark[np.clip(row - 6, 0, self.PIXELS - 1), col] + dark[np.clip(row + 6, 0, self.PIXELS - 1), col]) / 2
    hedge, wall = kind == self.borders.HEDGE, kind == self.borders.WALL
    long = np.hypot(x2 - x1, y2 - y1) > 6 * texel
    self.assertGreater(int((wall & long).sum()), 1)
    self.assertLess(float((off - dark[row, col])[wall & long].mean()), float((off - dark[row, col])[hedge & long].mean()) - 0.05)

  def test_a_wall_and_a_hedge_are_never_on_the_same_border(self):
    x1, y1, x2, y2, kind, a, b = self.borders_of(wall=ground.WALL_SHARE)
    pair = np.minimum(a, b) * 1000003 + np.maximum(a, b)
    hedged, walled = set(pair[kind == self.borders.HEDGE].tolist()), set(pair[kind == self.borders.WALL].tolist())
    self.assertFalse(hedged & walled)
    self.assertTrue(0.03 < len(walled) / max(1, len(hedged | walled)) < 0.4)

  def test_a_gate_cuts_the_stretches_where_it_is_false(self):
    s = self.standing()
    gate = np.ones(s.shape, bool)
    gate[:, s.shape[1] // 2 - 6:s.shape[1] // 2 + 6] = False
    full = self.borders_of(wall=0.5)
    cut = self.borders_of(wall=0.5, gate=gate)
    self.assertFalse((np.abs((cut[0] + cut[2]) / 2) < self.SIZE / s.shape[1] * 4).any())
    self.assertGreater(float(np.hypot(full[2] - full[0], full[3] - full[1]).sum()), float(np.hypot(cut[2] - cut[0], cut[3] - cut[1]).sum()))

  def test_the_file_reads_back(self):
    import struct
    x1, y1, x2, y2, kind, a, b = self.borders_of(wall=0.5)
    path = str(Path(self.dir.name) / "borders.dat")
    self.borders.write_borders_dat(path, x1, y1, x2, y2, kind)
    with open(path, "rb") as f:
      data = f.read()
    self.assertEqual(struct.unpack_from("<IIf", data), (2, len(x1), 0.0))
    self.assertEqual(len(data), 12 + 17 * len(x1))
    f = struct.unpack_from("<ffffB", data, 12)
    self.assertEqual(f[4], int(kind[0]))
    self.assertAlmostEqual(f[0], float(x1[0]), places=3)

  def test_the_file_holds_the_orchards_spacing_only_with_a_row(self):
    import struct
    path = str(Path(self.dir.name) / "orchard.dat")
    one = np.array([0.0], np.float32)
    for kind, spacing in ((3, 10.0), (1, 0.0)):
      self.borders.write_borders_dat(path, one, one, one + 20, one, np.array([kind], np.uint8), 10.0)
      with open(path, "rb") as f:
        self.assertEqual(struct.unpack_from("<IIf", f.read()), (2, 1, spacing))


@unittest.skipUnless(ground, "terrainfu ground needs numpy and scipy")
class GirdleLinesTest(unittest.TestCase):
  """`country.girdle_lines`: the hedges, walls and orchard rows about a village, from the closes that `girdle` paints."""

  SIZE = 1024.0

  def setUp(self):
    from terrainfu import country, ground as g
    self.country = country
    self.preset = g.PRESETS["picardy"]
    # a village: a cross of houses in the middle
    self.buildings = [(f"house_{k}", x, y, 0.0, 0.0, (10.0, 8.0)) for k, (x, y) in enumerate(
      [(i * 18.0, 0.0) for i in range(-6, 7) if i] + [(0.0, j * 18.0) for j in range(-6, 7) if j])]
    self.size = (self.SIZE, self.SIZE)
    self.zones = country.girdle_zones(self.buildings, self.size, self.preset, 7, 1024)

  def lines(self, **more):
    return self.country.girdle_lines(self.zones, self.buildings, self.size, self.preset, 7, **more)

  def test_it_hedges_the_paddocks_and_plants_rows(self):
    x1, y1, x2, y2, kind, spacing = self.lines()
    self.assertTrue(set(np.unique(kind)) <= {1, 2, 3})
    self.assertIn(3, set(kind.tolist()))
    self.assertTrue(set(kind.tolist()) & {1, 2})
    self.assertEqual(spacing, self.preset["girdle"]["trees"])

  def test_nothing_stands_on_a_building_or_the_gate(self):
    x1, y1, x2, y2, kind, spacing = self.lines()
    from terrainfu.country import footprints
    built = footprints(self.buildings, self.size, 1024)
    for k in range(len(x1)):
      for t in (0.0, 1.0):
        x, y = x1[k] + (x2[k] - x1[k]) * t, y1[k] + (y2[k] - y1[k]) * t
        self.assertFalse(built[int((self.SIZE / 2 - y)), int(x + self.SIZE / 2)], (kind[k], x, y))
    closed = np.zeros((64, 64), bool)
    self.assertIsNone(self.lines(gate=closed))

  def test_a_row_runs_from_tree_to_tree_along_the_grid(self):
    x1, y1, x2, y2, kind, spacing = self.lines()
    rows = kind == 3
    length = np.hypot(x2 - x1, y2 - y1)[rows]
    self.assertTrue((length >= spacing * 0.7).all())
    # its trees stand on the painter's grid, whose rows lie at (0.96, 0.28) turned: the row's direction is that
    d = np.stack((x2 - x1, y2 - y1), axis=-1)[rows] / length[:, None]
    self.assertTrue((np.abs(d @ np.array([0.96, 0.28])) > 0.97).all())


@unittest.skipUnless(ground, "terrainfu ground needs numpy and scipy")
class TilesProgramTest(unittest.TestCase):
  """`terrainfu tiles`, the grounds in tiles as a program of its own, which acemap runs after steps that leave threads about."""

  def test_it_paints_after_a_threaded_step_and_says_what_it_wrote(self):
    import os
    import subprocess
    import sys
    import threading
    from concurrent.futures import ThreadPoolExecutor
    from scipy import ndimage
    pool = ThreadPoolExecutor(3)
    list(pool.map(lambda i: ndimage.gaussian_filter(np.random.rand(256, 256), 2), range(6)))
    stop = threading.Event()
    churn = threading.Thread(target=lambda: [np.random.rand(128, 128) @ np.random.rand(128, 128) for _ in iter(stop.is_set, True)], daemon=True)
    churn.start()
    try:
      with tempfile.TemporaryDirectory() as d:
        heights = str(Path(d) / "heights.png")
        Image.fromarray((np.random.default_rng(1).random((32, 32)) * 255).astype(np.uint8), "L").save(heights)
        pictures = [str(Path(d) / f"ground-{season}.jpg") for season in ("summer", "winter")]
        words = ["--tile", "32", "--workers", "2"]
        for season, picture in zip(("summer", "winter"), pictures):
          words += ["--", heights, picture, "--size", "2000", "2000", "--z-range", "0", "50", "--pixels", "64", "--season", season]
        tools = str(Path(terrainfu.__file__).parent.parent)
        env = dict(os.environ, PYTHONPATH=tools)
        done = subprocess.run([sys.executable, "-m", "terrainfu", "tiles"] + words, capture_output=True, text=True, timeout=180, env=env)
        self.assertEqual(done.returncode, 0, done.stderr)
        told = [line[len("written "):] for line in done.stdout.splitlines() if line.startswith("written ")]
        for picture in pictures:
          self.assertIn(picture, told)
          with Image.open(picture) as image:
            self.assertEqual(image.size, (64, 64))
    finally:
      stop.set()
      pool.shutdown()
