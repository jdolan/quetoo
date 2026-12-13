import math
import re
import tempfile
import unittest
from fractions import Fraction
from itertools import combinations
from pathlib import Path

import brushfu
from brushfu import BrushError, Hallway, build_curve, build_section, build_straight, build_terrain, terrain_brushes

try:
  from PIL import Image
except ImportError:
  Image = None

FACE = re.compile(r"\(\s*(-?\d+)\s+(-?\d+)\s+(-?\d+)\s*\)\s*\(\s*(-?\d+)\s+(-?\d+)\s+(-?\d+)\s*\)\s*"
                  r"\(\s*(-?\d+)\s+(-?\d+)\s+(-?\d+)\s*\)")


def sub(a, b):
  return tuple(x - y for x, y in zip(a, b))


def cross(a, b):
  return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def dot(a, b):
  return sum(x * y for x, y in zip(a, b))


def parse_planes(lines):
  planes = []
  for line in lines:
    v = [int(c) for c in FACE.match(line).groups()]
    a, b, c = tuple(v[0:3]), tuple(v[3:6]), tuple(v[6:9])
    n = cross(sub(c, a), sub(b, a))
    planes.append((n, dot(n, a)))
  return planes


def brush_vertices(planes):
  """Intersects every plane triple exactly, and keeps the corners inside every plane."""
  found = set()
  for (n1, d1), (n2, d2), (n3, d3) in combinations(planes, 3):
    det = dot(n1, cross(n2, n3))
    if not det:
      continue
    # Cramer's rule
    rows, ds, p = [n1, n2, n3], [d1, d2, d3], []
    for k in range(3):
      m = [list(r) for r in rows]
      for r in range(3):
        m[r][k] = ds[r]
      p.append(Fraction(dot(m[0], cross(m[1], m[2])), det))
    p = tuple(p)
    if all(dot(n, p) <= d for n, d in planes):
      found.add(p)
  return found


def points(group):
  return {p for brush in group for p in brush.points}


def volume(brush):
  """Six times the brush's volume, exactly: a fan of triangles over every face, against the origin."""
  total = 0
  for face in brush.faces:
    on = [p for p in brush.points if dot(face.normal, p) == face.dist]
    if len(on) < 3:
      continue
    centre = [sum(p[k] for p in on) / len(on) for k in range(3)]
    ref = sub(on[0], centre)
    third = cross(face.normal, ref)
    on.sort(key=lambda p: math.atan2(dot(sub(p, centre), third), dot(sub(p, centre), ref)))
    for a, b in zip(on[1:], on[2:]):
      sign = 1 if dot(cross(sub(a, on[0]), sub(b, on[0])), face.normal) > 0 else -1
      total += sign * dot(on[0], cross(a, b))
  return total


TEXTURE = "quake/city2_6"


class BrushfuTest(unittest.TestCase):
  @classmethod
  def setUpClass(cls):
    cls.hallway = Hallway()
    cls.curve = build_curve(cls.hallway, 90, 8)
    cls.straight = build_straight(cls.hallway, 128)

  def assertRecoversPoints(self, hall):
    for group in hall.groups:
      for brush in group:
        corners = brush_vertices(parse_planes(brush.lines))
        self.assertTrue(all(c.denominator == 1 for p in corners for c in p), brush.lines)
        self.assertEqual({tuple(int(c) for c in p) for p in corners}, set(brush.points))

  def test_curve_brushes_are_integer_and_convex(self):
    self.assertEqual(self.curve.stats["inverted"], 0)
    self.assertLess(self.curve.stats["radial"], 1.0)
    self.assertRecoversPoints(self.curve)

  def test_every_cell_is_one_brush_that_contains_its_tetrahedra(self):
    for kwargs in ({}, {"radius": 128}, {"arch_top": 96, "arch_bottom": 32, "facets_bottom": 8}):
      h = Hallway(**kwargs)
      pieces = len(build_section(h).pieces)
      plain = build_curve(h, 90, 6, TEXTURE, merge=False)
      hulls = build_curve(h, 90, 6, TEXTURE)
      self.assertEqual([len(g) for g in hulls.groups], [pieces] * 6)
      self.assertRecoversPoints(hulls)
      for a, b in zip(plain.groups, hulls.groups):
        self.assertLess(len(b), len(a))
        # a hull may grow past its tetrahedra where rounding warps a face, never shrink
        self.assertGreaterEqual(sum(volume(x) for x in b), sum(volume(x) for x in a))
        for tet in a:
          self.assertTrue(any(all(f.normal[0] * p[0] + f.normal[1] * p[1] + f.normal[2] * p[2] <= f.dist
                                  for f in hull.faces for p in tet.points) for hull in b))

  def test_curve_enters_and_leaves_square(self):
    self.assertEqual(len(self.curve.groups), 8)
    first, last = points(self.curve.groups[0]), points(self.curve.groups[-1])
    self.assertEqual(min(p[1] for p in first), 0)
    self.assertEqual(max(p[0] for p in first), 320)
    self.assertEqual(min(p[0] for p in last), 0)
    self.assertEqual(max(p[1] for p in last), 320)

  def test_curve_turns_the_requested_angle(self):
    for degrees, segments in ((45, 4), (180, 12)):
      curve = build_curve(self.hallway, degrees, segments)
      self.assertEqual(curve.stats["inverted"], 0)
      self.assertLess(curve.stats["radial"], 1.0)
      end = points(curve.groups[-1])
      if degrees == 180:
        self.assertEqual(min(p[0] for p in end), -320)
        self.assertEqual({p[1] for p in end if p[0] == -320}, {0})

  def test_other_parameters_stay_integer(self):
    for kwargs, segments in (({"radius": 64}, 4), ({"width": 240, "wall": 24, "arch_top": 64}, 5),
                           ({"arch_top": 64, "arch_bottom": 32, "facets_bottom": 8}, 4)):
      curve = build_curve(Hallway(**kwargs), 90, segments)
      self.assertEqual(curve.stats["inverted"], 0)
      self.assertRecoversPoints(curve)

  def test_straight_is_centered_prisms(self):
    self.assertEqual(len(self.straight.groups), 1)
    brushes = self.straight.groups[0]
    self.assertEqual(len(brushes), 2 + self.hallway.facets_top)
    pts = points(brushes)
    self.assertEqual((min(p[0] for p in pts), max(p[0] for p in pts)), (-64, 64))
    self.assertEqual((min(p[1] for p in pts), max(p[1] for p in pts)), (-160, 160))
    self.assertEqual((min(p[2] for p in pts), max(p[2] for p in pts)), (0, self.hallway.height))
    self.assertRecoversPoints(self.straight)

  def test_straight_shares_the_curves_cross_section(self):
    # the straight's rho runs toward -Y from +160, so a quarter turn and a move map it onto the curve
    straight = points(self.straight.groups[0])
    section = {(160 - p[1], p[2]) for p in straight if p[0] == -64}
    self.assertEqual(section, {(160 - p[1], p[2]) for p in straight if p[0] == 64})
    entry = {(p[0], p[2]) for p in points(self.curve.groups[0]) if p[1] == 0}
    exit_ = {(p[1], p[2]) for p in points(self.curve.groups[-1]) if p[0] == 0}
    # a hull drops a vertex that is collinear with its neighbours, which quemap's T-junction fix covers
    self.assertLessEqual(entry, section)
    self.assertLessEqual(exit_, section)
    self.assertGreater(len(entry), len(section) * 0.5)

  def texels(self, hall, scale=0.25):
    """Every textured corner's texture coordinates, as every textured face computes them."""
    texel = {}
    for group in hall.groups:
      for brush in group:
        for line in brush.lines:
          fields = line.split()
          if fields[15] != TEXTURE:
            continue
          self.assertEqual(fields[-2:], [f"{scale:g}"] * 2)
          axes, offsets = [], []
          for text in re.findall(r"\[ (.*?) \]", line):
            nums = [float(x) for x in text.split()]
            axes.append(nums[:3])
            offsets.append(nums[3])
          for corner in range(3):
            p = tuple(int(c) for c in fields[5 * corner + 1:5 * corner + 4])
            uv = tuple(sum(a * c for a, c in zip(ax, p)) / scale + off for ax, off in zip(axes, offsets))
            texel.setdefault(p, []).append(uv)
    self.assertTrue(texel)
    return texel

  def assertContinuous(self, texel):
    for p, uvs in texel.items():
      for uv in uvs:
        self.assertAlmostEqual(uv[0], uvs[0][0], places=3, msg=p)
        self.assertAlmostEqual(uv[1], uvs[0][1], places=3, msg=p)

  def test_curve_texture_is_continuous_across_every_shared_edge(self):
    for scale in (0.25, 0.5):
      self.assertContinuous(self.texels(build_curve(self.hallway, 90, 6, TEXTURE, scale), scale))

  def test_curve_texture_runs_straight_across_each_end(self):
    curve = self.texels(build_curve(self.hallway, 90, 6, TEXTURE))
    entry = {round(uvs[0][0], 3) for p, uvs in curve.items() if p[1] == 0}
    exit_ = {round(uvs[0][0], 3) for p, uvs in curve.items() if p[0] == 0}
    self.assertEqual(len(entry), 1)
    self.assertEqual(len(exit_), 1)
    self.assertAlmostEqual(entry.pop(), -exit_.pop(), places=2)

  def test_straight_texture_is_continuous_and_matches_the_curves_v(self):
    straight = self.texels(build_straight(self.hallway, 64, TEXTURE))
    self.assertContinuous(straight)
    curve = self.texels(build_curve(self.hallway, 90, 6, TEXTURE))
    seam = {(p[0], p[2]): round(uvs[0][1], 3) for p, uvs in curve.items() if p[1] == 0}
    ends = {(160 - p[1], p[2]): round(uvs[0][1], 3) for p, uvs in straight.items() if p[0] == -32}
    self.assertGreater(len(seam), len(ends) * 0.5)
    self.assertEqual(seam, {key: ends[key] for key in seam})

  def test_bottom_arch_closes_the_floor_asymmetrically(self):
    h = Hallway(arch_top=96, arch_bottom=32, facets_bottom=8)
    straight = build_straight(h, 64, TEXTURE)
    brushes = straight.groups[0]
    self.assertEqual(len(brushes), 2 + 16 + 8)
    pts = points(brushes)
    self.assertEqual((min(p[2] for p in pts), max(p[2] for p in pts)), (0, h.height))
    # the interior crowns are the arches' rises from the spring lines, a wall inside the outside
    inside = {p[2] for p in pts if p[1] == 0}
    self.assertEqual((min(inside), max(inside)), (0, h.height))
    crowns = sorted(p[2] for p in pts if p[0] == -32 and p[1] == 0 and p[2] in (32, h.height - 32))
    self.assertEqual(crowns, [32, h.height - 32])
    self.assertRecoversPoints(straight)
    self.assertContinuous(self.texels(straight))

    curve = build_curve(h, 90, 6, TEXTURE)
    self.assertEqual(curve.stats["inverted"], 0)
    self.assertRecoversPoints(curve)
    self.assertContinuous(self.texels(curve))
    faces = {}
    for group in curve.groups:
      for brush in group:
        for tri in combinations(sorted(brush.points), 3):
          faces[tri] = faces.get(tri, 0) + 1
    self.assertLessEqual(max(faces.values()), 2)

    section = {(160 - p[1], p[2]) for p in points(straight.groups[0]) if p[0] == -32}
    entry = {(p[0], p[2]) for p in points(curve.groups[0]) if p[1] == 0}
    self.assertLessEqual(entry, section)

  def test_arches_may_meet_without_walls(self):
    h = Hallway(arch_top=104, arch_bottom=104, height=272)
    self.assertEqual(h.spring_top, h.spring_bottom)
    straight = build_straight(h, 64, TEXTURE)
    self.assertEqual(len(straight.groups[0]), 32)
    self.assertRecoversPoints(straight)
    self.assertContinuous(self.texels(straight))

  def test_rejects_bad_parameters(self):
    with self.assertRaises(BrushError):
      build_curve(Hallway(facets_top=15), 90, 8)
    with self.assertRaises(BrushError):
      build_curve(Hallway(arch_bottom=32, facets_bottom=7), 90, 8)
    with self.assertRaises(BrushError):
      build_curve(Hallway(arch_bottom=-1), 90, 8)
    with self.assertRaises(BrushError):
      build_curve(Hallway(arch_bottom=100, height=240), 90, 8)
    with self.assertRaises(BrushError):
      build_curve(Hallway(width=0), 90, 8)
    with self.assertRaises(BrushError):
      build_curve(self.hallway, 90, 0)
    with self.assertRaises(BrushError):
      build_curve(self.hallway, 0, 8)
    with self.assertRaises(BrushError):
      build_curve(self.hallway, 181, 8)
    with self.assertRaises(BrushError):
      build_curve(self.hallway, 90, 4, TEXTURE, 0)
    with self.assertRaises(BrushError):
      build_curve(Hallway(width=64), 90, 8)
    with self.assertRaises(BrushError):
      build_curve(Hallway(height=128), 90, 8)
    with self.assertRaises(BrushError):
      build_straight(self.hallway, 0)
    with self.assertRaises(BrushError):
      build_straight(self.hallway, 63)
    with self.assertRaises(BrushError):
      build_straight(Hallway(width=255), 64)

  def test_main_writes_each_shape(self):
    with tempfile.TemporaryDirectory() as d:
      path = str(Path(d) / "hall.map")
      for args in (["--curve", "--segments", "4"], ["--curve", "45", "--segments", "3"],
                   ["--straight", "64", "--texture", TEXTURE]):
        self.assertEqual(brushfu.main(args + ["-o", path]), 0)
        text = Path(path).read_text()
        self.assertIn('"mapversion" "220"', text)
        self.assertEqual(text.count('"classname" "func_group"'), 1)
        self.assertEqual(re.findall(r"// entity (\d+)", text), ["0", "1"])
        brushes = re.findall(r"// brush (\d+)", text)
        self.assertEqual(brushes, [str(i) for i in range(len(brushes))])
    with self.assertRaises(SystemExit):
      brushfu.parse_args([])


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
    outline = 2 * (10 + 6)
    self.assertEqual(sum(1 for n in edges.values() if n == 1), outline)
    self.assertEqual(set(edges.values()), {1, 2})

  def test_only_the_tops_are_textured_and_project_straight_down(self):
    for brush in self.brushes:
      self.assertIn(f"{TEXTURE} [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 0.5 0.5", brush.lines[0])
      self.assertTrue(all(brushfu.CAULK in line for line in brush.lines[1:]))

  def test_z_lies_on_the_brushes_tops(self):
    triangles = [brush.points[:3] for brush in self.brushes]
    for x, y in ((-500, -300), (500, 300), (0, 0), (-123, 77), (499, -299), (3.5, -250.25), (-404, 11)):
      top = next(t for t in triangles if contains(t, x, y))
      self.assertAlmostEqual(self.terrain.z(x, y), float(plane_z(top, Fraction(x), Fraction(y))), places=9)
    with self.assertRaises(BrushError):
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

  def test_rejects_bad_parameters(self):
    for size, cell, z_range, base in (((101, 100), 10, (0, 1), None), ((100, 0), 10, (0, 1), None),
                                      ((100, 100), 0, (0, 1), None), ((100, 100), 10, (5, 4), None),
                                      ((100, 100), 10, (0, 1), 0)):
      with self.assertRaises(BrushError):
        build_terrain(hills, size, cell, z_range, base)
    with self.assertRaises(BrushError):
      terrain_brushes(self.terrain, TEXTURE, 0)

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_heightmap_samples_bilinearly_with_north_at_the_top(self):
    with tempfile.TemporaryDirectory() as d:
      wide = str(Path(d) / "wide.png")
      Image.frombytes("I;16", (3, 2), bytes([0, 0, 0, 128, 255, 255, 255, 255, 0, 64, 0, 0])).save(wide)
      sample = brushfu.load_heightmap(wide)
      self.assertAlmostEqual(sample(0, 1), 0)
      self.assertAlmostEqual(sample(1, 1), 1)
      self.assertAlmostEqual(sample(0, 0), 1)
      self.assertAlmostEqual(sample(0.5, 1), 0x8000 / 65535)
      self.assertAlmostEqual(sample(0.25, 0.5), (0 + 0x8000 + 0xffff + 0x4000) / 4 / 65535)

      narrow = str(Path(d) / "narrow.png")
      Image.frombytes("L", (2, 1), bytes([51, 255])).save(narrow)
      sample = brushfu.load_heightmap(narrow)
      self.assertAlmostEqual(sample(0, 0), 0.2)
      self.assertAlmostEqual(sample(0.5, 0.7), 0.6)

      with self.assertRaises(BrushError):
        brushfu.load_heightmap(str(Path(d) / "missing.png"))

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_main_writes_terrain(self):
    with tempfile.TemporaryDirectory() as d:
      heightmap, path = str(Path(d) / "heights.png"), str(Path(d) / "terrain.map")
      Image.frombytes("L", (4, 4), bytes(range(0, 256, 16))).save(heightmap)
      args = ["--terrain", heightmap, "--size", "256", "256", "--cell", "64", "--z-range", "0", "64"]
      self.assertEqual(brushfu.main(args + ["--texture", TEXTURE, "-o", path]), 0)
      text = Path(path).read_text()
      self.assertEqual(text.count('"classname" "func_group"'), 1)
      self.assertEqual(len(re.findall(r"// brush (\d+)", text)), 32)
      self.assertEqual(text.count(TEXTURE), 32)
      self.assertEqual(brushfu.main(["--terrain", heightmap, "-o", path]), 1)
      self.assertEqual(brushfu.main(args + ["--base", "0", "-o", path]), 1)


if __name__ == "__main__":
  unittest.main()
