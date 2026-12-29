"""Tests for terrainfu's ring: the land past a map's edge, and the sky box about it."""

import tempfile
import unittest
from pathlib import Path

import mapfile
import terrainfu

try:
  import numpy as np
  import scipy  # noqa: F401
  from PIL import Image
  from terrainfu import ring, ringheights
  HAVE = True
except ImportError:
  HAVE = False

SIZE, CELL, WORLD = 256, 64, 1024
Z, RING_Z = (0.0, 64.0), (-32.0, 96.0)


def flat_png(path, value, shape=(16, 16)):
  Image.fromarray(np.full(shape, value, np.uint16)).save(path)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RingLinesTest(unittest.TestCase):

  def test_the_cells_grow_outward_to_the_limit_and_end_at_the_worlds_edge(self):
    for half in (9000, 32000, 32001, 31999):
      lines = ring.outward(8112, 184, half, 1.3, 2048)
      self.assertEqual(lines[-1], half)
      steps = np.diff([8112] + lines)
      self.assertTrue((steps > 0).all())
      self.assertLessEqual(steps[:-1].max(), 2048)
      self.assertGreaterEqual(steps[-1], 1)
      self.assertTrue((np.diff(steps[:-1]) >= 0).all(), "the cells never shrink on the way out")

  def test_the_worlds_lines_keep_the_maps_and_run_on_either_way(self):
    inner = [-128, -64, 0, 64, 128]
    lines = ring.world_lines(inner, 512)
    self.assertEqual(lines[0], -512)
    self.assertEqual(lines[-1], 512)
    self.assertEqual(lines, sorted(set(lines)))
    self.assertEqual(lines[lines.index(-128):lines.index(128) + 1], inner)
    self.assertEqual([-x for x in reversed(lines)], lines, "the world is the same either way about the origin")
    with self.assertRaises(ring.TerrainError):
      ring.world_lines(inner, 128)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RingHeightsTest(unittest.TestCase):

  def test_the_coarse_land_has_no_mean_and_a_deviation_of_one_and_is_the_same_each_time(self):
    land = ringheights.coarse_land(32000.0, 256)
    self.assertEqual(land.shape, (256, 256))
    self.assertAlmostEqual(float(land.mean()), 0.0, places=3)
    self.assertAlmostEqual(float(land.std()), 1.0, places=3)
    self.assertTrue((land == ringheights.coarse_land(32000.0, 256)).all())
    self.assertFalse((land == ringheights.coarse_land(32000.0, 256, seed=7)).all())

  def test_the_perimeter_runs_round_the_square_with_its_normals_inward(self):
    x, y, nx, ny, along = ringheights.perimeter(100.0, 10.0)
    self.assertTrue((np.maximum(abs(x), abs(y)) == 100.0).all())
    self.assertTrue((x * nx + y * ny <= 0).all(), "the normals point in")
    self.assertTrue((np.maximum(abs(x + nx * 5), abs(y + ny * 5)) <= 100.0).all())
    self.assertAlmostEqual(float(along[-1] + 10.0), 800.0)

  def heights(self, inside, level=100.0, relief=20.0):
    return ringheights.ring_heights(inside, 2000.0, (0.0, 800.0), 8000.0, 256, RING_Z, level, relief, 2000.0, 300.0, 500.0)

  def test_the_ring_meets_the_maps_edge_where_it_stands_and_is_the_coarse_land_far_off(self):
    heights = self.heights(lambda x, y: np.full(np.shape(x), 400.0))
    scale = 255 / 16000.0
    at = lambda x, y: heights[int(round((8000 - y) * scale)), int(round((8000 + x) * scale))]
    for x, y in ((1000, 0), (-1000, 0), (0, 1000), (0, -1000), (1000, 1000)):
      self.assertAlmostEqual(float(at(x, y)), 400.0, delta=25.0, msg=f"at ({x}, {y})")
    far = heights[:16].mean()
    self.assertLess(abs(far - 100.0), 80.0, "far from the map the land is the coarse land about its level")

  def test_at_the_edge_the_ring_is_the_maps_height_there_whatever_its_roughness(self):
    inside = lambda x, y: 400.0 + 30.0 * np.sin(np.asarray(y) / 500.0) + 20.0 * np.sin(np.asarray(x) / 200.0) + 5.0 * np.sin(np.asarray(y) / 37.0)
    pixels = 2049   # 16000 units over 2048 steps: 7.8125, which puts the edge, at 1000, on a pixel
    heights = ringheights.ring_heights(inside, 2000.0, (0.0, 800.0), 8000.0, pixels, RING_Z, 100.0, 20.0, 2000.0, 300.0, 500.0)
    scale = (pixels - 1) / 16000.0
    column = int(round((8000 + 1000) * scale))
    self.assertAlmostEqual(column / scale - 8000, 1000.0, places=6)
    for row in range(1024 - 100, 1024 + 100, 7):
      y = 8000 - row / scale
      self.assertAlmostEqual(float(heights[row, column]), float(inside(1000.0, y)), delta=1.0, msg=f"at y {y}")

  def test_a_slope_at_the_edge_is_met_each_side_by_its_own_height(self):
    heights = self.heights(lambda x, y: 100.0 + 0.2 * (np.asarray(x) + 1000.0))
    scale = 255 / 16000.0
    at = lambda x, y: heights[int(round((8000 - y) * scale)), int(round((8000 + x) * scale))]
    self.assertGreater(at(1000, 0) - at(-1000, 0), 250.0)

  def test_main_writes_a_16_bit_png_and_says_when_the_range_is_too_small(self):
    with tempfile.TemporaryDirectory() as d:
      heightmap, out = str(Path(d) / "heights.png"), str(Path(d) / "ring.png")
      flat_png(heightmap, 32768)
      args = ["ring-heights", out, "--heightmap", heightmap, "--size", "2000", "--z-range", "0", "64", "--ring-size", "16000",
              "--pixels", "128", "--relief", "300"]
      self.assertEqual(terrainfu.main(args + ["--ring-z-range", "-1500", "1600"]), 0)
      image = Image.open(out)
      self.assertEqual(image.size, (128, 128))
      self.assertEqual(image.mode, "I;16")
      self.assertEqual(terrainfu.main(args + ["--ring-z-range", "30", "40"]), 1)
      self.assertEqual(terrainfu.main(args + ["--ring-z-range", "200", "100"]), 1)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RingTerrainTest(unittest.TestCase):

  def setUp(self):
    self.dir = tempfile.TemporaryDirectory()
    self.addCleanup(self.dir.cleanup)
    d = Path(self.dir.name)
    self.heightmap, self.ring = str(d / "heights.png"), str(d / "ring.png")
    # the map's land is a ramp, east high; the ring's the same ramp, so that nothing is a step
    ramp = np.tile(np.linspace(0, 65535, 16), (16, 1)).astype(np.uint16)
    Image.fromarray(ramp).save(self.heightmap)
    flat_png(self.ring, 40000, (64, 64))

  def sample(self):
    return ring.RingSample(self.heightmap, SIZE, Z, self.ring, WORLD / 2, RING_Z)

  def test_the_sample_is_the_maps_inside_its_extent_and_the_rings_outside(self):
    sample = self.sample()
    to = lambda x: (x + WORLD / 2) / WORLD
    z = lambda f: RING_Z[0] + f * (RING_Z[1] - RING_Z[0])
    self.assertAlmostEqual(z(sample(to(-SIZE / 2), 0.5)), 0.0, places=2)
    self.assertAlmostEqual(z(sample(to(SIZE / 2), 0.5)), 64.0, places=2)
    self.assertAlmostEqual(z(sample(to(0), 0.5)), 32.0, places=2)
    self.assertAlmostEqual(z(sample(to(SIZE / 2 + 1), 0.5)), RING_Z[0] + 40000 / 65535 * 128, places=2)
    self.assertAlmostEqual(z(sample(to(-WORLD / 2), to(WORLD / 2))), RING_Z[0] + 40000 / 65535 * 128, places=2)

  def test_the_array_form_agrees_with_the_point_form(self):
    sample = self.sample()
    fx, fy = np.meshgrid(np.linspace(0, 1, 9), np.linspace(0, 1, 7))
    grid = sample.grid(fx, fy)
    for i in range(7):
      for j in range(9):
        self.assertAlmostEqual(float(grid[i, j]), sample(fx[i, j], fy[i, j]), places=9)

  def test_the_terrain_leaves_the_maps_cells_out_and_covers_the_rest_of_the_world(self):
    terrain = ring.ring_terrain(self.sample(), SIZE, CELL, WORLD // 2, RING_Z, -96, 4.0, 30.0, 400.0, 8)
    self.assertEqual(terrain.xs[0], -WORLD // 2)
    self.assertEqual(terrain.xs[-1], WORLD // 2)
    self.assertEqual(len(terrain.holes), (SIZE // CELL) ** 2)
    triangles = list(terrain.triangles())
    self.assertTrue(triangles)
    h = SIZE / 2
    for t in triangles:
      xs, ys = [p[0] for p in t], [p[1] for p in t]
      middle = (sum(xs) / 3, sum(ys) / 3)
      self.assertFalse(abs(middle[0]) < h and abs(middle[1]) < h, f"a triangle at {middle} stands in the map")
    # the area of the tops is the world's but the map's
    area = sum(abs((b[0] - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (b[1] - a[1])) / 2 for a, b, c in triangles)
    self.assertAlmostEqual(area, WORLD ** 2 - SIZE ** 2, delta=1.0)

  def test_the_rings_surface_meets_the_maps_along_its_edge_to_within_half_a_unit(self):
    from mapfile import load_image
    from terrainfu.brushes import build_terrain, terrain_brushes
    rough = np.random.default_rng(5).uniform(10000, 50000, (16, 16)).astype(np.uint16)
    Image.fromarray(rough).save(self.heightmap)
    interior = build_terrain(load_image(self.heightmap), (SIZE, SIZE), CELL, Z, -64, tolerance=3.0, finest=8)
    brushes = [b.lines for b in terrain_brushes(interior, "t/ground")]
    h = SIZE / 2
    profile = ring.boundary_profile(brushes, h)
    self.assertEqual(sorted(profile), ["east", "north", "south", "west"])
    for side, points in profile.items():
      self.assertEqual((points[0][0], points[-1][0]), (-h, h), side)
    sample = ring.RingSample(self.heightmap, SIZE, Z, self.ring, WORLD / 2, RING_Z, profile)
    terrain = ring.ring_terrain(sample, SIZE, CELL, WORLD // 2, RING_Z, -96, 4.0, 30.0, 400.0, 8)
    e = 1e-6
    for t in np.linspace(-h, h, 97):
      for inside, outside in (((h - e, t), (h + e, t)), ((-h + e, t), (-h - e, t)), ((t, h - e), (t, h + e)), ((t, -h + e), (t, -h - e))):
        # its vertices are whole units, and where the map has none the edge between two of its own is a half unit off
        self.assertAlmostEqual(interior.z(*inside), terrain.z(*outside), delta=0.51, msg=f"at {inside}")

  def test_the_tolerance_is_looser_the_further_the_land_is_from_the_map(self):
    rough = np.random.default_rng(3).uniform(0, 65535, (64, 64)).astype(np.uint16)
    Image.fromarray(rough).save(self.ring)
    fine = ring.ring_terrain(self.sample(), SIZE, CELL, WORLD // 2, RING_Z, -96, 1.0, 1.0, 400.0, 8)
    graded = ring.ring_terrain(self.sample(), SIZE, CELL, WORLD // 2, RING_Z, -96, 1.0, 60.0, 400.0, 8)
    count = lambda terrain: sum(len(leaves) for leaves in terrain.quads.values())
    self.assertLess(count(graded), count(fine))

  def test_main_replaces_the_sky_box_and_puts_the_ring_and_a_new_one_about_the_world(self):
    d = Path(self.dir.name)
    base = str(d / "terrain.map")
    args = ["brushes", self.heightmap, "--size", str(SIZE), str(SIZE), "--cell", str(CELL), "--z-range", "0", "64",
            "--texture", "cappy/ground", "--sky-box", "256", "--key", "fog_edge", "900", "-o", base]
    self.assertEqual(terrainfu.main(args), 0)
    before = mapfile.read_map(base)[0]
    sky = [b for b in before.brushes if all(p.texture == mapfile.SKY for p in mapfile.brush_planes(b))]
    self.assertEqual(len(sky), 5)
    out = str(d / "ring.map")
    ring_args = ["ring", "-i", base, "-o", out, "--heightmap", self.heightmap, "--size", str(SIZE), "--z-range", "0", "64",
                 "--cell", str(CELL), "--ring", self.ring, "--ring-size", str(WORLD), "--ring-z-range", "-32", "96",
                 "--texture", "cappy/ring", "--texture-span", "1024", "1024", "--sky-box", "512", "--wall", "16",
                 "--finest", "8", "--key", "fog_edge", "0"]
    self.assertEqual(terrainfu.main(ring_args), 0)
    after = mapfile.read_map(out)[0]
    self.assertEqual(after.keys["fog_edge"], "0")
    sky_after = [b for b in after.brushes if all(p.texture == mapfile.SKY for p in mapfile.brush_planes(b))]
    self.assertEqual(len(sky_after), 5)
    # the maps own brushes are all kept
    kept = len(before.brushes) - 5
    ringed = [b for b in after.brushes if any(p.texture == "cappy/ring" for p in mapfile.brush_planes(b))]
    self.assertEqual(len(after.brushes), kept + len(ringed) + 5)
    self.assertGreater(len(ringed), 12)
    # the new walls stand round the world, outside the ring
    top = max(max(abs(float(c)) for c in line.replace("(", " ").replace(")", " ").split()[:3])
              for b in sky_after for line in b if line.lstrip().startswith("("))
    self.assertEqual(top, WORLD // 2 + 16)
    self.assertEqual(terrainfu.main(ring_args[:-5] + ["--ring-size", "65530", "--wall", "16"] + ring_args[-5:]), 1)


if __name__ == "__main__":
  unittest.main()
