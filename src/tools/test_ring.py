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

  def test_the_edges_roughness_is_carried_on_out_for_the_carry_and_dies_away_past_it_without_a_crease(self):
    x = np.arange(0.0, 5000.0, 10.0)
    plain = ringheights.edge_weight(x, 600.0)
    carried = ringheights.edge_weight(x, 600.0, 300.0)
    self.assertEqual(float(plain[0]), 1.0)
    self.assertTrue((carried[x <= 300.0] == 1.0).all())
    self.assertTrue((np.diff(carried) <= 0).all(), "it never grows")
    self.assertAlmostEqual(float(ringheights.edge_weight(300.0 + 600.0, 600.0, 300.0)), 2.0 * np.exp(-1.0), places=9)
    self.assertLess(float(carried[-1]), 0.01)
    # no crease where it leaves the carry: the slope there is nothing, and does not jump
    slope = np.diff(carried) * 600.0 / 10.0
    self.assertLess(float(np.abs(slope[(x[:-1] >= 280.0) & (x[:-1] <= 320.0)]).max()), 0.05)
    self.assertLess(float(np.abs(slope).max()), 0.4, "and nowhere steeper than 1/e of the roughness a reach, where the exponential's first is the whole of it")

  def test_a_valley_at_the_edge_goes_on_out_for_the_carry(self):
    valley = lambda x, y: 400.0 - 250.0 * np.exp(-(np.asarray(y) / 120.0) ** 2)   # runs east and west through the map, 250 deep at its floor
    scale = 255 / 16000.0
    def floor(carry):
      heights = ringheights.ring_heights(valley, 2000.0, (0.0, 800.0), 8000.0, 256, RING_Z, 100.0, 20.0, 2000.0, 300.0, 500.0, ringheights.SEED, 600.0,
                                         carry)
      at = lambda x, y: heights[int(round((8000 - y) * scale)), int(round((8000 + x) * scale))]
      return at(1000, 0), at(1000 + 400, 0)
    edge0, out0 = floor(0.0)
    edge1, out1 = floor(500.0)
    self.assertAlmostEqual(float(edge0), float(edge1), delta=1.0)
    self.assertAlmostEqual(float(out1), float(edge1), delta=45.0, msg="the valley goes on at its depth for the carry")
    self.assertGreater(float(out0) - float(edge0), float(out1) - float(edge1) + 20.0, "it fills in sooner without one")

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
class RingWorldTest(unittest.TestCase):

  def test_the_worlds_inputs_hold_the_map_in_the_middle_and_the_ring_about_it(self):
    from terrainfu import ringworld
    with tempfile.TemporaryDirectory() as d:
      d = Path(d)
      Image.fromarray(np.full((16, 16), 32768, np.uint16)).save(d / "h.png")
      Image.fromarray(np.full((128, 128), 40000, np.uint16)).save(d / "ring.png")
      terrain = np.zeros((16, 16, 3), np.uint8)
      terrain[..., 0] = 200
      Image.fromarray(terrain).save(d / "t.png")
      args = ["ring-world", str(d / "wh.png"), str(d / "wt.png"), "--heightmap", str(d / "h.png"), "--terrain", str(d / "t.png"),
              "--ring", str(d / "ring.png"), "--size", "256", "--z-range", "0", "64", "--ring-size", "1024", "--ring-z-range", "-32", "96",
              "--ease", "100"]
      self.assertEqual(terrainfu.main(args), 0)
      heights = np.asarray(Image.open(d / "wh.png"), dtype=np.float64) / 65535.0
      world = np.asarray(Image.open(d / "wt.png"))
      self.assertEqual(heights.shape, (128, 128))
      self.assertEqual(world.shape, (128, 128, 3))
      # the map is 32 pixels across, from 48: 32 of 64 units over -32 to 96 is 0.5
      self.assertAlmostEqual(float(heights[64, 64]), 0.5, places=3)
      self.assertAlmostEqual(float(heights[0, 0]), 40000 / 65535, places=3)
      self.assertTrue((world[48:80, 48:80, 0] == 200).all())
      self.assertTrue((world[:48, :, 0] == 0).all())
      self.assertTrue((world[48:80, 48:80, 1] == 0).all())
      wood = float((world[..., 1] > 127).mean())
      self.assertTrue(0.05 < wood < 0.2, wood)
      # nothing at the map's edge, where the woods ease in
      mask = ringworld.woods_mask(512.0, 128, 256.0, 0.12, 100.0)
      self.assertTrue((mask[48:80, 48:80] == 0).all())
      self.assertTrue((mask[47, 64] == 0.0) or mask[47, 64] < 0.2)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class CarryFrontTest(unittest.TestCase):

  def band(self, slant=0.0, width=6, n=64):
    """A front across a map of n pixels, from the south to the north, of `width` pixels with a soft edge, its middle drifting `slant`
    pixels east for each row north."""
    front = np.zeros((n, n), np.float32)
    for row in range(n):
      middle = n / 2 + slant * (n - 1 - row)
      x = np.abs(np.arange(n) + 0.5 - middle)
      front[row] = np.clip(1.0 - (x - width / 2) / 2.0, 0.0, 1.0)
    return front

  def test_a_front_leaves_by_the_north_and_the_south_along_its_heading(self):
    from terrainfu import ringworld
    found = ringworld.exits(self.band(slant=0.25), 8.0)
    self.assertEqual(len(found), 2)
    north = [f for f in found if f["point"][1] > 0][0]
    south = [f for f in found if f["point"][1] < 0][0]
    self.assertAlmostEqual(north["point"][1], 256.0)
    self.assertAlmostEqual(south["point"][1], -256.0)
    # the middle drifts east as it goes north, a quarter of a unit each unit
    self.assertAlmostEqual(north["heading"][0] / north["heading"][1], 0.25, delta=0.02)
    self.assertAlmostEqual(south["heading"][0] / south["heading"][1], 0.25, delta=0.02)
    self.assertLess(south["heading"][1], 0)

  def test_it_is_carried_on_out_across_the_world_the_same_width_and_a_little_swayed(self):
    from terrainfu import ringworld
    front = self.band(slant=0.0)
    world = ringworld.carry_front(front, 512.0, 2048.0, 512)
    self.assertEqual(world.shape, (512, 512))
    texel = 8.0
    # the map's own is in the middle, from pixel 224
    self.assertTrue(np.array_equal(world[224:288, 224:288], front))
    for row in (200, 100, 10):
      line = world[row]
      middle = float((np.arange(512) * line).sum() / line.sum())
      self.assertLess(abs(middle - 256), 250 / texel + 3, row)  # within the sway
      self.assertAlmostEqual(float(line.sum()), float(front[0].sum()), delta=2.0)
    self.assertEqual(float(world[100, :30].max()), 0.0)
    # a slanted front keeps going slanted: the middle moves 0.25 pixel east for each row north
    slanted = ringworld.carry_front(self.band(slant=0.25), 512.0, 2048.0, 512, sway=0.0)
    middles = [float((np.arange(512) * slanted[row]).sum() / slanted[row].sum()) for row in (200, 150)]
    self.assertAlmostEqual(middles[1] - middles[0], 0.25 * 50, delta=2.0)

  def test_a_slanted_front_is_whole_where_it_leaves_with_no_wedge_missing(self):
    from terrainfu import ringworld
    front = self.band(slant=0.2)
    world = ringworld.carry_front(front, 512.0, 2048.0, 512, sway=0.0)
    # the square's first row north is pixel 223 of the world, and the map's own top row is front[0]
    for row in (223, 222, 221, 215):
      self.assertAlmostEqual(float(world[row].sum()), float(front[0].sum()), delta=1.0, msg=row)

  def test_a_map_without_a_front_has_none_beyond(self):
    from terrainfu import ringworld
    world = ringworld.carry_front(np.zeros((64, 64), np.float32), 512.0, 2048.0, 512)
    self.assertEqual(float(world.max()), 0.0)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class CoarseFrontTest(unittest.TestCase):

  def test_a_coarse_front_is_earth_and_its_larger_craters_with_no_trench_and_no_wire(self):
    from terrainfu import front, ground
    x = np.abs(np.arange(64) - 31.5)
    band = np.tile(np.clip(1.0 - (x - 4.0) / 8.0, 0.0, 1.0), (64, 1)).astype(np.float32)
    preset = ground.PRESETS["farmland"]
    plain = front.Front(band, (4000, 4000), 256, preset, 5)
    coarse = front.Front(band, (4000, 4000), 256, preset, 5, coarse=True)
    self.assertGreater(plain.count, coarse.count)
    self.assertGreater(coarse.count, 0)
    self.assertGreater(float(coarse.alpha[:, 120:136].min()), 0.95)
    self.assertEqual(float(coarse.alpha[:, :20].max()), 0.0)
    # without the trenches' lines the earth's alpha is the mask's alone; the trenches add to it in the plain front
    self.assertLessEqual(float(coarse.alpha.sum()), float(plain.alpha.sum()))
    self.assertEqual(coarse.colour.shape, (256, 256, 3))


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class EdgeStraightnessTest(unittest.TestCase):

  def test_a_leaf_on_the_edge_is_straight_when_the_map_is_between_its_corners(self):
    from terrainfu import ring
    h = 100.0
    s = np.array([-100.0, 0.0, 100.0])
    flat = {side: (s, np.array([10.0, 10.0, 20.0])) for side in ("east", "west", "north", "south")}
    straight = ring.edge_straightness(flat, h)
    # a leaf of the ring east of the edge, over the whole side: the bump at its middle is 5 off the chord
    self.assertAlmostEqual(straight(h, -h, h + 50, h), 5.0)
    # halves of it have no vertex of the map's inside them, so they are straight
    self.assertEqual(straight(h, -h, h + 50, 0.0), 0.0)
    self.assertEqual(straight(h, 0.0, h + 50, h), 0.0)
    # a leaf that does not stand on the edge is nothing to it, and nor is one beyond its end
    self.assertEqual(straight(h + 50, -h, h + 100, h), 0.0)
    self.assertEqual(straight(h, h, h + 50, h + 50), 0.0)
    # and the corners are rounded to whole units, as the vertices are: heights 10.4 and 10.4 are 10 and 10
    fraction = {side: (s, np.array([10.4, 10.4, 10.4])) for side in flat}
    self.assertAlmostEqual(ring.edge_straightness(fraction, h)(h, -h, h + 50, h), 0.4)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RingFieldsTest(unittest.TestCase):

  def test_a_world_painted_from_the_maps_size_has_the_maps_own_fields_at_its_edge(self):
    from terrainfu import ground
    preset = ground.PRESETS["farmland"]
    size = (1000.0, 1000.0)
    farm = ground.Fields(np.random.default_rng(3), size, preset)
    period = farm.span[0] * farm.spacing
    x = np.linspace(-700.0, 700.0, 41, dtype=np.float32)
    gx, gy = np.meshgrid(x, x)
    (cx, cy, px, py), _, _ = farm.nearest(gx, gy)
    # inside the map's tables, and a little past them, a point has its own cell, the same as in a Fields of the map alone
    other = ground.Fields(np.random.default_rng(3), size, preset)
    (ocx, ocy, _, _), _, _ = other.nearest(gx, gy)
    self.assertTrue(np.array_equal(cx, ocx) and np.array_equal(cy, ocy))
    self.assertTrue(((cx >= 0) & (cx < farm.span[0]) & (cy >= 0) & (cy < farm.span[1])).all())
    # the parcels repeat past them, every `period` units, at the world's place
    (cx2, cy2, px2, py2), _, _ = farm.nearest(gx + period, gy)
    self.assertTrue(np.array_equal(cx, cx2) and np.array_equal(cy, cy2))
    self.assertTrue(np.allclose(px2 - px, period / farm.spacing, atol=1e-4))

  def test_the_painter_takes_the_fields_from_the_size_it_is_given(self):
    from terrainfu import ground
    preset = ground.PRESETS["farmland"]
    heights = np.zeros((16, 16))
    plain, _, _ = ground.ground(heights, None, (4000, 4000), (0, 100), 128, preset, 5)
    same, _, _ = ground.ground(heights, None, (4000, 4000), (0, 100), 128, preset, 5, fields_size=(4000, 4000))
    other, _, _ = ground.ground(heights, None, (4000, 4000), (0, 100), 128, preset, 5, fields_size=(1000, 1000))
    self.assertTrue(np.array_equal(plain, same))
    self.assertFalse(np.array_equal(plain, other))


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RingEdgeTest(unittest.TestCase):

  def test_the_maps_ground_is_softened_at_its_edge_and_is_its_own_inside(self):
    from terrainfu import ringedge
    rng = np.random.default_rng(2)
    rgb = np.clip(0.3 + 0.1 * rng.standard_normal((128, 128, 3)), 0, 1).astype(np.float32)
    # texels are 2 units; the ring's, 4 units a texel over 512, are twice as wide: 20 of the map's are eased
    plain = ringedge.soften_at_edge(rgb, 256.0, 512.0, 128, 40.0, 0.0)
    softer = ringedge.soften_at_edge(rgb, 256.0, 512.0, 128, 40.0, 1.0)
    self.assertTrue(np.array_equal(plain, rgb))
    self.assertTrue(np.array_equal(softer[30:98, 30:98], rgb[30:98, 30:98]))
    self.assertLess(float(softer[:2, 20:108].std()), float(rgb[:2, 20:108].std()))
    # and the colours stay the map's
    self.assertAlmostEqual(float(softer[:2, 20:108].mean()), float(rgb[:2, 20:108].mean()), delta=0.01)
    ramp = ringedge.ramp(128, 2.0, 40.0)
    self.assertAlmostEqual(float(ramp[0]), 1.0, delta=0.05)
    self.assertEqual(float(ramp[64]), 0.0)
    self.assertTrue((np.diff(ramp[:20]) <= 0).all())

  def carried(self, ring, inside=0.36, reach=160.0):
    """The ring's ground, 128 texels over 512 units, with a map of `inside` grey in its middle 256 units carried onto it."""
    from terrainfu import ringedge
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "map.png"
      Image.fromarray(np.full((128, 128, 3), round(inside * 255), np.uint8)).save(path)
      return ringedge.carry_onto_ring(ring.copy(), 512.0, str(path), 256.0, reach, blur=8.0)

  def test_the_rings_parcel_that_crosses_the_edge_takes_the_maps_colour_less_and_less_out_to_the_reach(self):
    ring = np.full((128, 128, 3), 0.30, np.float32)
    carried = self.carried(ring, reach=100.0)
    row = carried[64, :, 0]
    # the map's edge, x = -128, is the 32nd texel: its colour just beyond it, and the ring's own 25 texels out
    self.assertAlmostEqual(float(row[31]), 0.36, delta=0.01)
    self.assertTrue((np.diff(row[:32]) >= -1e-6).all())
    self.assertGreater(float(row[20]), 0.30)
    self.assertLess(float(row[20]), float(row[31]))
    self.assertEqual(row[0], ring[64, 0, 0])
    # on every side, and past a corner
    for side in (carried[64, ::-1, 0], carried[:, 64, 0], carried[::-1, 64, 0]):
      self.assertAlmostEqual(float(side[31]), 0.36, delta=0.01)
    self.assertGreater(float(carried[28, 28, 0]), 0.30)
    # the map's own square is not touched, nor the ring beyond the reach
    self.assertTrue(np.array_equal(carried[33:95, 33:95], ring[33:95, 33:95]))

  def test_a_presets_ring_water_and_shine_are_the_rings_alone(self):
    from terrainfu import ground
    preset = {"water": (1, 2, 3), "shine": {"water": 0.85, "fields": 0.1}, "ring": {"water": {"winter": (9, 9, 9)}, "shine": {"water": 0.2}}}
    ring = ground.ring_preset(preset, "winter")
    self.assertEqual(ring["water"], (9, 9, 9))
    self.assertEqual(ring["shine"], {"water": 0.2, "fields": 0.1})
    self.assertEqual(preset["water"], (1, 2, 3))
    self.assertEqual(preset["shine"]["water"], 0.85)
    plain = {"water": (1, 2, 3)}
    self.assertIs(ground.ring_preset(plain, "summer"), plain)
    # and the map's ground, as season_preset makes it, has the preset's
    self.assertEqual(ground.season_preset(ground.PRESETS["grappa"], "summer")["shine"]["water"], 0.85)
    # any other key of a ring replaces the preset's: London's has no ice on its river, and none of its water shines
    london = ground.ring_preset(ground.season_preset(ground.PRESETS["london"], "winter"), "winter")
    self.assertEqual(london["ice"], 0.0)
    self.assertEqual((london["shine"]["water"], london["shine"]["ice"]), (0.0, 0.0))
    self.assertGreater(ground.season_preset(ground.PRESETS["london"], "winter")["ice"], 0.0)

  def test_the_water_is_not_carried(self):
    from terrainfu import ringedge
    ring = np.full((128, 128, 3), 0.30, np.float32)
    keep = np.zeros((128, 128), np.float32)
    keep[56:72, :32] = 1.0  # a river that leaves by the west edge
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "map.png"
      Image.fromarray(np.full((128, 128, 3), round(0.36 * 255), np.uint8)).save(path)
      carried = ringedge.carry_onto_ring(ring.copy(), 512.0, str(path), 256.0, 160.0, blur=8.0, keep=keep)
    # the river stays the ring's own, its bank beside it takes the map's
    self.assertTrue(np.array_equal(carried[58:70, :32], ring[58:70, :32]))
    self.assertAlmostEqual(float(carried[40, 31, 0]), 0.36, delta=0.01)

  def test_a_field_that_begins_beyond_the_edge_is_left_as_the_ring_painted_it(self):
    ring = np.full((128, 128, 3), 0.30, np.float32)
    ring[:, :24] = 0.80
    carried = self.carried(ring)
    # a different parcel, 8 texels out and further: not moved, though within reach
    self.assertTrue(np.array_equal(carried[60:68, :16], ring[60:68, :16]))
    # while the parcel that crosses the edge is, between the field's own end and the edge
    self.assertAlmostEqual(float(carried[64, 31, 0]), 0.36, delta=0.01)

  def test_a_road_or_a_railbed_that_meets_the_edge_is_no_parcels_colour_and_is_not_carried_out_as_a_pale_strip(self):
    from terrainfu import ringedge
    ring = np.full((128, 128, 3), 0.30, np.float32)
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "map.png"
      grey = np.full((128, 128, 3), 92, np.uint8)        # 0.36
      grey[60:64] = 230                                  # 8 units wide, crossing the west edge: a railbed
      grey[100:] = 120                                   # and a field that is really lighter, 0.47
      Image.fromarray(grey).save(path)
      carried = ringedge.carry_onto_ring(ring.copy(), 512.0, str(path), 256.0, 160.0, blur=8.0)
      plain = ringedge.carry_onto_ring(ring.copy(), 512.0, str(path), 256.0, 160.0, blur=8.0, share=100.0)
    # the bed's texel beyond the edge is lightened a little, and not to the map's own blurred 0.6 or so
    self.assertGreater(float(plain[62, 31, 0]), 0.50)
    self.assertLess(float(carried[62, 31, 0]), 0.48)
    self.assertGreater(float(carried[62, 31, 0]), 0.38)
    # a field that is wide is carried as it was
    self.assertAlmostEqual(float(carried[96, 31, 0]), 0.47, delta=0.02)
    self.assertAlmostEqual(float(carried[40, 31, 0]), 0.36, delta=0.02)

  def test_the_maps_colour_is_carried_along_the_roads_and_fields_it_has_at_each_place_of_the_edge(self):
    ring = np.full((128, 128, 3), 0.30, np.float32)
    from terrainfu import ringedge
    with tempfile.TemporaryDirectory() as d:
      path = Path(d) / "map.png"
      grey = np.full((128, 128, 3), 77, np.uint8)
      grey[:64] = 102  # the map's north half is lighter, 0.4
      Image.fromarray(grey).save(path)
      carried = ringedge.carry_onto_ring(ring.copy(), 512.0, str(path), 256.0, 160.0, blur=8.0)
    # the ring's rows beside the map's north half are lighter, beside its south half as the map is, 0.3: they follow the map's colours along the edge
    self.assertAlmostEqual(float(carried[40, 31, 0]), 0.40, delta=0.02)
    self.assertAlmostEqual(float(carried[90, 31, 0]), 0.30, delta=0.01)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class RingCoursesTest(unittest.TestCase):
  """A river or a road that leaves the map goes on over the ring: the river cut into its land and dying into it, the road painted."""

  EXIT = {"point": (128.0, 0.0), "out": (1.0, 0.0), "along": (0.0, 1.0), "slope": 0.0}

  def river(self, length=400.0):
    from terrainfu.ringlines import Course
    course = Course(self.EXIT, 0, 24.0, length, 0.0, True)
    course.shape = (np.array([-12.0, -6.0, 0.0, 6.0, 12.0]), np.array([0.0, 4.0, 8.0, 4.0, 0.0]))
    return course

  def terrain(self):
    """A map 512 across, 64 pixels, its river leaving by the east at y = 0, a road by the west a little north, and a band of red along
    the whole of the south, which is no road that leaves."""
    t = np.zeros((64, 64, 3), np.uint8)
    t[30:34, 40:, 2] = 255
    t[20, :20, 0] = 255
    t[62:, 10:50, 0] = 255
    return t

  def test_a_road_that_hooks_in_its_last_units_leaves_where_its_straight_run_reaches_the_border_and_a_river_where_the_mask_is(self):
    from terrainfu.ringlines import courses, exits
    n, texel = 128, 4.0                       # 512 across: the north border is row 0, x = -256 + 4 col
    t = np.zeros((n, n, 3), np.uint8)
    for row in range(n):
      col = 39 + max(0, 10 - row)             # a road at x = -100, which hooks 40 units east in its last 40
      t[row, col:col + 2, 0] = 255
      t[row, col:col + 12, 2] = 255 if row > 60 else 0
    t[:, :, 2] = 0
    mask = t[..., 0].astype(np.float32) / 255.0
    plain = exits(mask, texel)[0]
    near = exits(mask, texel, local=True)[0]
    self.assertGreater(plain["point"][0], -75.0)                  # the middle of the hooked band
    self.assertAlmostEqual(near["point"][0], -100.0, delta=5.0)
    self.assertAlmostEqual(near["slope"], 0.0, delta=0.05)
    self.assertEqual(near["out"], plain["out"])
    # courses takes it, for roads: the same rule is no part of a river's
    road = courses(mask, texel, 100, 1000.0, 0.0, False, narrowest=texel, local=True)[0]
    self.assertAlmostEqual(road.point[0], near["point"][0])
    # a stub with no straight run to read (it goes no farther in than 60 units) leaves by its middle over the whole of it, not by its mouth
    short = mask.copy()
    short[8:] = 0.0
    stub = exits(short, texel, local=True)[0]["point"][0]
    self.assertLess(stub, exits(short, texel)[0]["point"][0])
    self.assertGreater(stub, -100.0)

  def test_the_rivers_and_the_roads_that_leave_the_map_are_found_but_not_a_band_along_its_border(self):
    from terrainfu.ringlines import world_courses
    rivers, roads = world_courses(self.terrain(), 512.0)
    self.assertEqual(len(rivers), 1)
    self.assertEqual(rivers[0].out, (1.0, 0.0))
    self.assertAlmostEqual(rivers[0].point[1], 0.0, delta=8.0)
    self.assertAlmostEqual(rivers[0].width, 32.0, delta=8.0)
    self.assertEqual(len(roads), 1)
    self.assertEqual(roads[0].out, (-1.0, 0.0))
    self.assertAlmostEqual(roads[0].point[1], 256.0 - 20.5 * 8.0, delta=8.0)

  def test_a_rivers_bed_is_cut_where_it_leaves_and_dies_into_the_land_by_its_end(self):
    river = self.river()
    on = lambda out, across=0.0: float(river.carve(128.0 + out, across))
    self.assertEqual(on(-1.0), 0.0)
    self.assertAlmostEqual(on(0.01), 8.0, delta=0.05)
    self.assertAlmostEqual(on(200.0), 8.0 * 0.5 ** 1.5, delta=0.1)
    self.assertEqual(on(401.0), 0.0)
    self.assertEqual(on(10.0, 40.0), 0.0)
    self.assertGreater(on(10.0), on(10.0, 3.0))

  def test_a_river_narrows_as_it_goes_and_a_road_is_as_wide_all_along_and_fades_at_its_end(self):
    from terrainfu.ringlines import Course, ROAD_FADE
    river = self.river()
    texel = 4.0
    self.assertEqual(float(river.cover(130.0, 0.0, texel)), 1.0)
    self.assertEqual(float(river.cover(130.0, 8.0, texel)), 1.0)
    self.assertEqual(float(river.cover(130.0, 20.0, texel)), 0.0)
    self.assertEqual(float(river.cover(128.0 + 300.0, 8.0, texel)), 0.0)
    self.assertEqual(float(river.cover(128.0 + 300.0, 0.0, texel)), 1.0)
    road = Course(self.EXIT, 100, 8.0, 3000.0, 0.0, False)
    self.assertEqual(float(road.cover(128.0 + 100.0, 0.0, 8.0)), 1.0)
    self.assertEqual(float(road.cover(128.0 + 2000.0, 0.0, 8.0)), 1.0)
    self.assertAlmostEqual(float(road.cover(128.0 + 3000.0 - ROAD_FADE / 2, 0.0, 8.0)), 0.5, places=2)
    self.assertEqual(float(road.cover(128.0 + 3001.0, 0.0, 8.0)), 0.0)

  def test_a_rivers_bed_is_the_dip_of_the_edges_heights_below_the_line_between_its_banks(self):
    from terrainfu.ringlines import river_shape
    river = self.river()
    s = np.arange(-40.0, 41.0, 4.0)
    z = 100.0 - 6.0 * np.clip(1.0 - np.abs(s) / 10.0, 0.0, 1.0)
    river.shape = None
    river_shape(river, {"east": (s, z)})
    offsets, depths = river.shape
    self.assertAlmostEqual(float(depths.max()), 6.0, delta=1.0)
    self.assertAlmostEqual(float(offsets[int(np.argmax(depths))]), 0.0, delta=4.0)
    self.assertEqual(float(depths[0]), 0.0)
    self.assertEqual(float(depths[-1]), 0.0)

  def test_laying_them_paints_the_ring_and_cuts_the_bed_and_leaves_the_map_alone(self):
    from terrainfu.ringlines import lay_courses
    half, pixels = 512.0, 128
    world = np.zeros((pixels, pixels, 3), np.uint8)
    heights = np.full((pixels, pixels), 0.5)
    lay_courses(world, heights, [self.river(length=300.0)], [], half, 100.0)
    texel = 2 * half / pixels
    row, col = lambda y: int((half - y) / texel), lambda x: int((x + half) / texel)
    self.assertEqual(int(world[row(0.0), col(180.0), 2]), 255)
    self.assertEqual(int(world[row(0.0), col(100.0), 2]), 0)           # in the map: the map's own terrain goes there
    self.assertEqual(int(world[row(100.0), col(180.0), 2]), 0)
    self.assertLess(float(heights[row(0.0), col(140.0)]), 0.5 - 0.04)
    self.assertEqual(float(heights[row(0.0), col(100.0)]), 0.5)
    self.assertEqual(float(heights[row(100.0), col(180.0)]), 0.5)

  def test_a_river_that_is_kept_goes_on_as_wide_and_as_deep_and_widens_to_the_end(self):
    from terrainfu.ringlines import world_courses
    terrain = self.terrain()
    tapering, _ = world_courses(terrain, 512.0)
    kept, _ = world_courses(terrain, 512.0, keep=[0], widen={0: 2.0}, reach=4000.0)
    river = kept[0]
    river.shape = (np.array([-12.0, -6.0, 0.0, 6.0, 12.0]), np.array([0.0, 4.0, 8.0, 4.0, 0.0]))
    self.assertEqual(river.length, 4000.0)
    self.assertAlmostEqual(float(river.half_width(1.0)), 0.5 * river.width, delta=0.1)
    self.assertAlmostEqual(float(river.half_width(4000.0)), river.width, delta=0.1)
    self.assertLess(float(tapering[0].half_width(4000.0)), 0.5 * tapering[0].width)
    on = lambda out: float(river.carve(river.point[0] + out, river.point[1] + float(river.axis(np.array([out]))[1][0]) - river.point[1]))
    self.assertAlmostEqual(on(10.0), 8.0, delta=0.5)
    self.assertAlmostEqual(on(3500.0), 8.0, delta=0.5)
    self.assertEqual(float(river.cover(river.point[0] + 3990.0, river.axis(np.array([3990.0]))[1][0], 4.0)), 1.0)

  def test_a_lake_the_border_cuts_goes_straight_out_and_ends_in_an_oval(self):
    from terrainfu.ringlines import world_courses
    t = np.zeros((64, 64, 3), np.uint8)
    t[24:40, 40:, 2] = 255
    lakes, _ = world_courses(t, 512.0, lakes=[0], lake_length=300.0)
    lake = lakes[0]
    lake.shape = (np.array([-40.0, 0.0, 40.0]), np.array([0.0, 4.0, 0.0]))
    self.assertEqual((lake.slope, lake.amplitude, lake.length), (0.0, 0.0, 300.0))
    self.assertAlmostEqual(float(lake.scale(0.0)), 1.0, places=6)
    self.assertAlmostEqual(float(lake.scale(180.0)), 0.8, places=6)
    self.assertEqual(float(lake.scale(300.0)), 0.0)
    y = lake.point[1]
    self.assertEqual(float(lake.cover(lake.point[0] + 10.0, y, 2.0)), 1.0)
    self.assertEqual(float(lake.cover(lake.point[0] + 290.0, y + 30.0, 2.0)), 0.0)
    self.assertEqual(float(lake.cover(lake.point[0] + 301.0, y, 2.0)), 0.0)
    self.assertGreater(float(lake.carve(lake.point[0] + 10.0, y)), float(lake.carve(lake.point[0] + 250.0, y)))

  def test_no_wood_stands_in_a_river_that_is_laid(self):
    from terrainfu.ringlines import lay_courses
    half, pixels = 512.0, 128
    world = np.zeros((pixels, pixels, 3), np.uint8)
    world[..., 1] = 255
    lay_courses(world, np.full((pixels, pixels), 0.5), [self.river(length=300.0)], [], half, 100.0)
    texel = 2 * half / pixels
    row, col = lambda y: int((half - y) / texel), lambda x: int((x + half) / texel)
    self.assertEqual(int(world[row(0.0), col(180.0), 1]), 0)
    self.assertEqual(int(world[row(100.0), col(180.0), 1]), 255)

  def test_a_river_that_joins_another_runs_into_its_axis_and_ends_in_its_band(self):
    from terrainfu.ringlines import world_courses
    t = np.zeros((64, 64, 3), np.uint8)
    t[8:12, 40:, 2] = 255     # a creek, at y = 224
    t[30:38, 40:, 2] = 255    # a river, at y = 0, twice as wide as the creek
    rivers, _ = world_courses(t, 512.0, keep=[0, 1], joins=[(0, 1, 1000.0)], reach=3000.0)
    creek, river = rivers
    self.assertEqual(creek.out, river.out)
    x, y = river.axis(np.array([1000.0]))
    ex, ey = creek.axis(np.array([creek.length]))
    self.assertAlmostEqual(float(ey[0]), float(y[0]), delta=2.0)
    self.assertAlmostEqual(float(ex[0]), float(x[0]), delta=2.0)
    self.assertAlmostEqual(creek.length, 1000.0, delta=1.0)
    # it begins where the map has it, heading as the map's creek does
    self.assertAlmostEqual(float(creek.axis(np.array([0.0]))[1][0]), creek.point[1], delta=0.01)

  def test_a_road_that_runs_into_a_river_stops_before_its_bank_and_a_short_one_is_gone(self):
    from terrainfu.ringlines import Course, cut_roads
    river = self.river(length=2000.0)
    river.taper, river.fades, river.grow = False, False, 1.0
    far = Course({"point": (128.0, -400.0), "out": (1.0, 0.0), "along": (0.0, 1.0), "slope": 0.0}, 100, 8.0, 3000.0, 0.0, False)
    slant = Course({"point": (128.0, -300.0), "out": (1.0, 0.0), "along": (0.0, 1.0), "slope": 0.5}, 101, 8.0, 3000.0, 0.0, False)
    near = Course({"point": (128.0, -20.0), "out": (1.0, 0.0), "along": (0.0, 1.0), "slope": 0.1}, 102, 8.0, 3000.0, 0.0, False)
    kept = cut_roads([far, slant, near], [river])
    self.assertIn(far, kept)
    self.assertEqual(far.length, 3000.0)
    self.assertIn(slant, kept)
    self.assertGreater(slant.length, 500.0)   # it meets the river's band at about 530, ROAD_CLEAR before its bank
    self.assertLess(slant.length, 560.0)
    self.assertNotIn(near, kept)

  def road(self, k, point, out, slope, width=8.0, length=28000.0):
    from terrainfu.ringlines import Course
    along = (-out[1], out[0])
    return Course({"point": point, "out": out, "along": along, "slope": slope}, k, width, length, 0.0, False)

  def test_of_roads_that_leave_close_together_a_few_go_on_apart_and_the_rest_fade_in_the_belt(self):
    from terrainfu.ringlines import ROAD_APART, ROAD_BELT, thin_roads
    east = (1.0, 0.0)
    # three that leave 100 apart and run on parallel; one that leaves 2,000 away; one that leaves crossing the first's way
    a = self.road(100, (128.0, 0.0), east, 0.0, width=12.0)
    b = self.road(101, (128.0, 100.0), east, 0.0, width=8.0)
    c = self.road(102, (128.0, 200.0), east, 0.2, width=8.0)
    far = self.road(103, (128.0, 2000.0), east, 0.0, width=8.0)
    cross = self.road(104, (128.0, 400.0), east, -0.5, width=10.0)
    roads = [a, b, c, far, cross]
    thin_roads(roads, half=32000.0)
    self.assertEqual(a.length, 28000.0)        # the widest of its neighbours goes on
    self.assertEqual(far.length, 28000.0)      # one that is far from it does too
    for road in (b, c):                        # those within ROAD_APART of it, past the belt, fade out in the belt
      self.assertEqual(road.length, ROAD_BELT)
    self.assertEqual(cross.length, ROAD_BELT)  # and one that would cross it
    # those that go on are apart from one another from the belt out
    import numpy as np
    outs = np.arange(ROAD_BELT, 28000.0, 50.0)
    ax, ay = a.axis(outs)
    fx, fy = far.axis(outs)
    self.assertGreaterEqual(float(np.min(np.hypot(ax[:, None] - fx[None, :], ay[:, None] - fy[None, :]))), ROAD_APART)

  def test_a_road_that_a_river_cut_short_keeps_its_length_and_is_not_faded(self):
    from terrainfu.ringlines import ROAD_BELT, cut_roads, thin_roads
    river = self.river(length=3000.0)
    river.taper, river.fades, river.grow = False, False, 1.0
    stub = self.road(100, (128.0, -400.0), (1.0, 0.0), 0.5, length=28000.0)
    free = self.road(101, (128.0, 3000.0), (1.0, 0.0), 0.0, length=28000.0)
    roads = cut_roads([stub, free], [river])
    stopped = stub.length
    self.assertLess(stopped, 28000.0)
    thin_roads(roads, half=32000.0)
    self.assertEqual(stub.length, stopped)
    self.assertEqual(free.length, 28000.0)
    self.assertGreater(stopped, ROAD_BELT)

  def test_the_map_with_a_reach_thins_its_roads_and_without_one_leaves_them_as_they_were(self):
    from terrainfu.ringlines import ROAD_BELT, ROAD_LENGTH, world_courses
    terrain = np.zeros((2000, 2000, 3), dtype=np.uint8)
    # two roads that leave the east border 200 units apart, 10 wide, across 20000 units at 10 a texel
    for y in (1000, 1020):
      terrain[y - 1:y + 1, 1900:, 0] = 255
    _, as_was = world_courses(terrain, 20000.0)
    self.assertEqual([road.length for road in as_was], [ROAD_LENGTH, ROAD_LENGTH])
    _, thinned = world_courses(terrain, 20000.0, reach=22000.0, half=32000.0)
    self.assertEqual(sorted(road.length for road in thinned), [ROAD_BELT, 22000.0])

  def test_the_leaves_follow_a_rivers_bed_and_the_surface_is_cut_by_it(self):
    from terrainfu.ringlines import river_zones
    d = tempfile.TemporaryDirectory()
    self.addCleanup(d.cleanup)
    heightmap, ring_png = str(Path(d.name) / "h.png"), str(Path(d.name) / "r.png")
    flat_png(heightmap, 20000)
    flat_png(ring_png, 20000, (64, 64))
    river = self.river(length=400.0)
    plain = ring.RingSample(heightmap, SIZE, Z, ring_png, WORLD / 2, RING_Z)
    cut = ring.RingSample(heightmap, SIZE, Z, ring_png, WORLD / 2, RING_Z, courses=[river])
    flat = ring.ring_terrain(plain, SIZE, CELL, WORLD // 2, RING_Z, -96, 4.0, 30.0, 400.0, 8)
    follow = ring.ring_terrain(cut, SIZE, CELL, WORLD // 2, RING_Z, -96, 4.0, 30.0, 400.0, 8, zones=river_zones([river], 300.0))
    leaves = lambda terrain: sum(len(v) for v in terrain.quads.values())
    self.assertGreater(leaves(follow), leaves(flat))
    low = min(z for t in follow.triangles() for (x, y, z) in t if 130.0 < x < 300.0 and abs(y) < 8.0)
    high = min(z for t in flat.triangles() for (x, y, z) in t if 130.0 < x < 300.0 and abs(y) < 8.0)
    self.assertLess(low, high - 3.0)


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

  def test_the_walls_on_the_maps_edge_are_drawn_and_no_other(self):
    wall = lambda x: [f"( {x} 0 0 ) ( {x} 1 0 ) ( {x} 0 1 ) common/nodraw [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 1 1",
                      f"( {x} 0 0 ) ( {x} 0 1 ) ( {x} 1 0 ) common/nodraw [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 1 1"]
    inside = ["( 5 0 0 ) ( 5 1 0 ) ( 5 0 1 ) common/nodraw [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 1 1"]
    top = ["( 0 0 9 ) ( 1 0 9 ) ( 0 1 9 ) cappy/ground [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 1 1"]
    axes = "[ 1 0 0 0 ] [ 0 -1 0 0 ] 0 1 1"
    out = ring.show_walls(top + inside + wall(128) + wall(-128), 128.0, "cappy/ring", axes)
    self.assertEqual([line.split(")")[-1].split()[0] for line in out],
                     ["cappy/ground", "common/nodraw"] + ["cappy/ring"] * 4)
    self.assertTrue(out[2].endswith("cappy/ring " + axes))
    self.assertEqual(ring.show_walls(top + wall(128) + ["// water"], 128.0, "cappy/ring", axes, keep="water"), top + wall(128) + ["// water"])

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
    # the map's own brushes are all kept, the ones on its edge with their walls drawn, and the ring's beside them
    has = lambda texture, brushes: [b for b in brushes if any(p.texture == texture for p in mapfile.brush_planes(b))]
    self.assertEqual(len(has("cappy/ground", after.brushes)), len(has("cappy/ground", before.brushes)))
    ringed = has("cappy/ring", after.brushes)
    self.assertGreater(len(ringed), 12)
    self.assertEqual(len(after.brushes), len(before.brushes) - 5 + 5 + len(ringed) - len([b for b in has("cappy/ring", after.brushes) if has("cappy/ground", [b])]))
    walled = [b for b in has("cappy/ground", after.brushes) if has("cappy/ring", [b])]
    self.assertEqual(len(walled), 16, "the map's ground on its edge shows its walls: a triangle of each of the 16 cells along its four sides")
    # the new walls stand round the world, outside the ring
    top = max(max(abs(float(c)) for c in line.replace("(", " ").replace(")", " ").split()[:3])
              for b in sky_after for line in b if line.lstrip().startswith("("))
    self.assertEqual(top, WORLD // 2 + 16)
    self.assertEqual(terrainfu.main(ring_args[:-5] + ["--ring-size", "65530", "--wall", "16"] + ring_args[-5:]), 1)


@unittest.skipUnless(HAVE, "needs numpy, scipy and Pillow")
class TreelineTest(unittest.TestCase):
  """The belt of trees over a map's edge. A map 8192 units across, in a world of 16384, its mask 768 pixels over 8192 + 2 * 800."""

  WORLD, SIZE, MARGIN, PIXELS = 16384.0, 8192.0, 800.0, 768

  def make(self, terrain=None, front=None, rails=None, seed=7):
    from terrainfu import treeline
    if terrain is None:
      terrain = np.zeros((256, 256, 3), np.float32)
    return treeline.belt(terrain, self.WORLD, self.SIZE, self.MARGIN, self.PIXELS, front, rails, seed)

  def grid(self):
    """The mask's pixels' centres, x and y, rows from the north."""
    extent = self.SIZE + 2 * self.MARGIN
    axis = -extent / 2 + (np.arange(self.PIXELS) + 0.5) * extent / self.PIXELS
    return np.meshgrid(axis, axis[::-1], indexing="xy")

  def frame(self):
    """Each pixel's signed distance from the edge, negative inside the map, and its place along the perimeter."""
    from terrainfu.ringheights import edge_frame
    gx, gy = self.grid()
    d, u, inside = edge_frame(gx, gy, self.SIZE / 2)
    return np.where(inside, -d, d), u

  def widths(self, belt):
    """The belt's width inside the edge and outside it, at each texel's length of the perimeter, as the mask has it, in units."""
    d, u = self.frame()
    texel = (self.SIZE + 2 * self.MARGIN) / self.PIXELS
    bins = np.round(u / texel).astype(np.int64)
    n = int(bins.max()) + 1
    inner = np.zeros(n)
    outer = np.zeros(n)
    np.maximum.at(inner, bins[belt & (d < 0)], -d[belt & (d < 0)])
    np.maximum.at(outer, bins[belt & (d > 0)], d[belt & (d > 0)])
    # nan where the place has no pixel on that side to grow on: a corner has outside pixels alone, and a side inside ones
    inner[np.bincount(bins[d < 0], minlength=n) == 0] = np.nan
    outer[np.bincount(bins[d > 0], minlength=n) == 0] = np.nan
    return inner, outer

  def test_the_belt_runs_all_the_way_round_the_edge_on_both_sides_of_it(self):
    belt = self.make()
    inner, outer = self.widths(belt)
    self.assertTrue(belt.any())
    # every place along the perimeter has belt, and nearly every place has it on both sides of the edge: a pixel here is 23 units, and a border
    # strays by as much, so that the narrowest places, 40 inside and 60 outside, may have none of a side to show
    self.assertGreater(float(np.nanmin(np.nan_to_num(inner) + np.nan_to_num(outer))), 0.0)
    self.assertGreater(float((inner[~np.isnan(inner)] > 0).mean()), 0.9)
    self.assertGreater(float((outer[~np.isnan(outer)] > 0).mean()), 0.95)
    # and none of it reaches the mask's own border, which a tree would be cut across
    self.assertFalse(belt[0].any() or belt[-1].any() or belt[:, 0].any() or belt[:, -1].any())

  def test_its_width_changes_along_the_edge_within_the_range_that_it_is_given(self):
    from terrainfu import treeline
    inner, outer = self.widths(self.make())
    texel = (self.SIZE + 2 * self.MARGIN) / self.PIXELS
    slack = 3 * treeline.RAGGED + texel
    inner, outer = inner[~np.isnan(inner)], outer[~np.isnan(outer)]
    self.assertLess(float(inner.max()), treeline.INNER[1] + slack)
    self.assertLess(float(outer.max()), treeline.OUTER[1] + slack)
    self.assertGreater(float(np.percentile(inner, 95)), 0.5 * (treeline.INNER[0] + treeline.INNER[1]))
    self.assertGreater(float(np.percentile(outer, 95)), 0.5 * (treeline.OUTER[0] + treeline.OUTER[1]))
    # it changes, a good deal, and slowly: not a line ruled round the map
    for width, span in ((inner, treeline.INNER), (outer, treeline.OUTER)):
      self.assertGreater(float(np.percentile(width, 90) - np.percentile(width, 10)), 0.25 * (span[1] - span[0]))
      steps = np.abs(np.diff(width))
      self.assertLess(float(np.percentile(steps, 90)) , 0.5 * (span[1] - span[0]))

  def test_its_borders_stray_from_the_straight_and_the_seed_makes_another(self):
    belt = self.make()
    d, _ = self.frame()
    # along one side, at a distance from the edge that is inside the belt's widest and outside its narrowest, some pixels are belt and some are not
    gx, gy = self.grid()
    side = (gy > -3000) & (gy < 3000) & (gx > 0)
    band = side & (d > 200) & (d < 250)
    self.assertTrue(belt[band].any() and not belt[band].all())
    self.assertTrue(np.array_equal(belt, self.make()))
    self.assertFalse(np.array_equal(belt, self.make(seed=8)))

  def test_it_keeps_off_roads_rivers_the_railway_and_the_front(self):
    terrain = np.zeros((256, 256, 3), np.float32)
    # a road north and south through the world, 128 units wide (a world pixel is 64), and a river east and west
    terrain[:, 127:129, 0] = 1.0
    terrain[127:129, :, 2] = 1.0
    front = np.zeros((256, 256), np.float32)
    front[:, 192:] = 1.0  # the world east of 4096, the map's own eastern edge
    # a railway north from the middle of the map to its northern edge and on, and another that stops short of the edge
    rails = [[(2000.0, 0.0), (2000.0, 4090.0)], [(-2000.0, 0.0), (-2000.0, 3000.0)]]
    free = self.make()
    belt = self.make(terrain, front, rails)
    gx, gy = self.grid()
    texel = (self.SIZE + 2 * self.MARGIN) / self.PIXELS
    self.assertFalse(belt[np.abs(gx) < 64 + 8 - texel].any(), "the road")
    self.assertFalse(belt[np.abs(gy) < 64 + 8 - texel].any(), "the river")
    self.assertFalse(belt[gx > 4096.0].any(), "the front")
    self.assertFalse(belt[(np.abs(gx - 2000.0) < 8 - texel) & (gy > 0) & (gy < 4096 + 450)].any(), "the railway, and what carries it on")
    self.assertTrue(belt[(np.abs(gx + 2000.0) < 8) & (np.abs(gy - 4096.0) < 40)].any(), "a railway that stops short is no reason to leave the edge bare")
    self.assertLess(int(belt.sum()), int(free.sum()))
    # and it is the belt without them everywhere that they are not
    elsewhere = (np.abs(gx) > 64 + 8 + 2 * texel) & (np.abs(gy) > 64 + 8 + 2 * texel) & (gx < 4096.0 - 2 * texel) & (np.abs(gx - 2000.0) > 8 + 2 * texel)
    self.assertTrue(np.array_equal(belt[elsewhere], free[elsewhere]))

  def test_a_railway_that_comes_to_the_edge_is_carried_straight_on_past_it(self):
    from terrainfu import treeline
    out = treeline.extend([[(0.0, 0.0), (0.0, 4090.0)], [(100.0, 0.0), (100.0, 3000.0)]], 4096.0)
    self.assertEqual([tuple(p) for p in out[0][-2:]], [(0.0, 4090.0), (0.0, 4590.0)])
    self.assertEqual(len(out[1]), 2, "this one stops short of the edge")

  def test_a_margin_that_does_not_hold_the_belt_is_refused(self):
    from terrainfu import treeline
    with self.assertRaisesRegex(ValueError, "margin"):
      treeline.belt(np.zeros((256, 256, 3), np.float32), self.WORLD, self.SIZE, 200.0, 256)

  def test_the_trees_grow_on_the_belt_the_maps_woods_and_the_rings_but_not_in_the_front(self):
    from terrainfu import treeline
    terrain = np.zeros((256, 256, 3), np.float32)
    terrain[:, :, 1] = 1.0  # the ring's woods and the map's, as the world terrain has them: everywhere
    front = np.zeros((256, 256), np.float32)
    front[:, 192:] = 1.0
    chart = np.zeros((64, 64), np.float32)  # the chart's terrain map has no woods but in its west half, where the front's cleared the rest
    chart[:, :32] = 1.0
    belt = np.zeros((self.PIXELS, self.PIXELS), bool)
    belt[10:20, 10:20] = True
    grown = treeline.trees(belt, terrain, self.WORLD, self.SIZE, self.MARGIN, chart, front)
    gx, gy = self.grid()
    self.assertEqual(grown.dtype, np.uint8)
    self.assertTrue((grown[belt] == 255).all(), "the belt")
    inside = (np.abs(gx) < 4000) & (np.abs(gy) < 4000)
    self.assertTrue((grown[inside & (gx < -100) & ~belt] == 255).all(), "the map's woods, from its chart")
    self.assertTrue((grown[inside & (gx > 100) & ~belt] == 0).all(), "and none where the chart has cleared them")
    outside = (np.abs(gx) > 4200) | (np.abs(gy) > 4200)
    self.assertTrue((grown[outside & (gx < 4096 - 100) & ~belt] == 255).all(), "the ring's woods in the margin")
    self.assertTrue((grown[outside & (gx > 4096 + 100) & ~belt] == 0).all(), "but not on the front")

  def test_the_mask_is_laid_on_a_ground_of_any_size_and_is_nothing_beyond_it(self):
    from terrainfu import treeline
    mask = np.zeros((64, 64), np.float32)
    mask[:, 30:34] = 1.0  # a column of the mask's middle, 64 over 640 units: 10 a pixel, the column 40 units across at the middle
    ground = treeline.resample(mask, 640.0, 1280.0, 128)  # the ground is twice as wide
    self.assertEqual(ground.shape, (128, 128))
    self.assertEqual(float(ground[:, :32].max()), 0.0)
    self.assertEqual(float(ground[:, 96:].max()), 0.0)
    self.assertGreater(float(ground[64, 64]), 0.9)
    smaller = treeline.resample(mask, 640.0, 320.0, 64)  # the ground is half as wide, inside the mask
    self.assertGreater(float(smaller[:, 28:36].max()), 0.9)
    self.assertEqual(float(smaller[:, :20].max()), 0.0)


if __name__ == "__main__":
  unittest.main()
