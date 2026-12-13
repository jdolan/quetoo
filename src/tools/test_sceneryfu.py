import math
import tempfile
import unittest
from pathlib import Path

import mapfile
import sceneryfu
from mapfile import CAULK, SKY, Entity, box_brush, parse_map
from sceneryfu import Ground, Scatter, SceneryError, include, scatter

try:
  from PIL import Image
except ImportError:
  Image = None

GRASS = "aces/grass"


def ramp(x0, x1, y0, y1, z0, z1, base=-16):
  """A brush over [x0, x1] by [y0, y1], whose top rises from z0 at x0 to z1 at x1."""
  return [
    f"( {x0} {y0} {z0} ) ( {x0} {y1} {z0} ) ( {x1} {y0} {z1} ) {GRASS} [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 1 1",
    f"( {x0} {y0} {base} ) ( {x1} {y0} {base} ) ( {x0} {y1} {base} ) {CAULK} [ 1 0 0 0 ] [ 0 -1 0 0 ] 0 1 1",
    f"( {x0} {y0} {base} ) ( {x0} {y1} {base} ) ( {x0} {y0} {base + 1} ) {CAULK} [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 1 1",
    f"( {x1} {y0} {base} ) ( {x1} {y0} {base + 1} ) ( {x1} {y1} {base} ) {CAULK} [ 0 1 0 0 ] [ 0 0 -1 0 ] 0 1 1",
    f"( {x0} {y0} {base} ) ( {x0} {y0} {base + 1} ) ( {x1} {y0} {base} ) {CAULK} [ 1 0 0 0 ] [ 0 0 -1 0 ] 0 1 1",
    f"( {x0} {y1} {base} ) ( {x1} {y1} {base} ) ( {x0} {y1} {base + 1} ) {CAULK} [ 1 0 0 0 ] [ 0 0 -1 0 ] 0 1 1",
  ]


def flat(x0, y0, x1, y1, z=0, texture=GRASS):
  return box_brush((x0, y0, z - 16), (x1, y1, z), (CAULK, CAULK, CAULK, texture, CAULK, CAULK), 1)


def world(*brushes, keys=None):
  return [Entity(dict({"classname": "worldspawn"}, **(keys or {})), list(brushes))]


def models(entities):
  out = []
  for e in entities:
    if e.classname == "misc_model":
      x, y, z = (float(v) for v in e.keys["origin"].split())
      out.append((x, y, z))
  return out


class GroundTest(unittest.TestCase):
  def test_height_on_a_sloped_brush(self):
    ground = Ground(world(ramp(0, 100, 0, 50, 10, 60)))
    self.assertEqual([round(v, 6) for v in ground.bounds], [0, 0, 100, 50])
    z, normal = ground.at(40, 25)
    self.assertAlmostEqual(z, 30)
    self.assertAlmostEqual(math.degrees(math.acos(normal[2])), math.degrees(math.atan(0.5)))
    self.assertAlmostEqual(ground.at(100, 50)[0], 60)
    self.assertIsNone(ground.at(101, 25))
    self.assertIsNone(ground.at(50, -1))

  def test_the_highest_top_wins_and_tool_brushes_are_not_ground(self):
    sky = box_brush((-1000, -1000, 500), (1000, 1000, 600), (SKY,) * 6, 1)
    clip = box_brush((0, 0, 0), (10, 10, 200), ("common/clip",) * 6, 1)
    ground = Ground(world(flat(-100, -100, 100, 100), flat(-10, -10, 10, 10, 40), sky, clip,
                          keys={"message": "x"}))
    self.assertEqual([round(v, 6) for v in ground.bounds], [-100, -100, 100, 100])
    self.assertAlmostEqual(ground.at(0, 0)[0], 40)
    self.assertAlmostEqual(ground.at(50, 50)[0], 0)
    self.assertEqual(ground.at(5, 5)[1], (0.0, 0.0, 1.0))

  def test_func_groups_are_ground_and_other_entities_are_not(self):
    entities = world(flat(0, 0, 10, 10)) + [Entity({"classname": "func_group"}, [flat(0, 0, 10, 10, 20)]),
                                           Entity({"classname": "func_door"}, [flat(0, 0, 10, 10, 90)])]
    self.assertAlmostEqual(Ground(entities).at(5, 5)[0], 20)

  def test_a_map_without_ground_is_refused(self):
    with self.assertRaises(SceneryError):
      Ground(world(box_brush((0, 0, 0), (10, 10, 10), (SKY,) * 6, 1)))


class ScatterTest(unittest.TestCase):
  def test_models_stand_on_the_ground_inside_the_margin(self):
    entities = world(ramp(0, 1000, 0, 1000, 0, 100))
    placed, _ = scatter(entities, Ground(entities), Scatter("models/tree.obj", 200, (10, 20), 2.0, margin=50))
    self.assertEqual(len(placed), 200)
    for e in placed:
      x, y, z = (float(v) for v in e.keys["origin"].split())
      self.assertTrue(50 <= x <= 950 and 50 <= y <= 950)
      self.assertAlmostEqual(z, x / 10, places=2)
      self.assertEqual(e.keys["model"], "models/tree.obj")
      self.assertTrue(5.0 <= float(e.keys["scale"]) <= 10.0)
      self.assertRegex(e.keys["angles"], r"^0 \d+ 0$")
    self.assertEqual(list(placed[0].keys), ["classname", "model", "origin", "angles", "scale"])

  def test_slopes_steeper_than_the_limit_stay_bare(self):
    entities = world(flat(0, 0, 500, 500), ramp(500, 1000, 0, 500, 0, 500))
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, max_slope=30))
    self.assertTrue(all(x <= 500 for x, _, _ in models(placed)))
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, max_slope=50))
    self.assertTrue(any(x > 500 for x, _, _ in models(placed)))

  def test_spacing_keeps_models_apart_from_each_other_and_from_the_map_s(self):
    existing = Entity({"classname": "misc_model", "model": "m.obj", "origin": "500 500 0"})
    entities = world(flat(0, 0, 1000, 1000)) + [existing]
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 150, spacing=40, seed=3))
    points = [(x, y) for x, y, _ in models(placed)] + [(500, 500)]
    self.assertGreaterEqual(min(math.dist(a, b) for i, a in enumerate(points) for b in points[i + 1:]), 40)

  def test_keep_outs_and_impossible_requests(self):
    entities = world(flat(0, 0, 1000, 1000))
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, keep_out=[(500, 500, 200)]))
    self.assertTrue(all(math.dist((x, y), (500, 500)) > 200 for x, y, _ in models(placed)))
    with self.assertRaises(SceneryError):
      scatter(entities, Ground(entities), Scatter("m.obj", 100, spacing=200))
    with self.assertRaises(SceneryError):
      scatter(entities, Ground(entities), Scatter("m.obj", 10, margin=600))

  def test_clusters_gather_their_share(self):
    entities = world(flat(-2000, -2000, 2000, 2000))
    s = Scatter("m.obj", 400, clusters=0, cluster_at=[(1000, 1000, 100)], cluster_share=1.0, seed=5)
    placed, centers = scatter(entities, Ground(entities), s)
    self.assertEqual(centers, [(1000, 1000, 100)])
    self.assertTrue(all(math.dist((x, y), (1000, 1000)) < 300 for x, y, _ in models(placed)))

    s = Scatter("m.obj", 1000, clusters=4, cluster_radius=(50, 60), cluster_share=0.5, seed=6)
    placed, centers = scatter(entities, Ground(entities), s)
    self.assertEqual(len(centers), 4)
    near = sum(1 for x, y, _ in models(placed) if any(math.dist((x, y), c[:2]) < 3 * c[2] / 2 for c in centers))
    self.assertTrue(450 < near < 600, near)

  def test_the_mask_sets_the_density(self):
    entities = world(flat(0, 0, 1000, 1000))
    dense_east = lambda fx, fy: 1.0 if fx > 0.5 else 0.0
    placed, _ = scatter(entities, Ground(entities), Scatter("m.obj", 300, mask=dense_east, seed=7))
    self.assertTrue(all(x >= 500 for x, _, _ in models(placed)))

  def test_include_merges_keys_brushes_and_entities(self):
    base = world(flat(0, 0, 10, 10), keys={"message": "Base", "sky": "miramar"})
    hand = parse_map(mapfile.format_map(world(flat(0, 0, 1, 1, 5), keys={"message": "Hand"}) +
                                        [Entity({"classname": "info_player_start", "origin": "0 0 100"})]))
    self.assertEqual(include(base, hand), (1, 1))
    self.assertEqual(base[0].keys, {"classname": "worldspawn", "message": "Hand", "sky": "miramar"})
    self.assertEqual(len(base[0].brushes), 2)
    self.assertEqual([e.classname for e in base], ["worldspawn", "info_player_start"])
    with self.assertRaises(SceneryError):
      include([Entity({"classname": "light"})], hand)


class MainTest(unittest.TestCase):
  def test_passes_chain(self):
    with tempfile.TemporaryDirectory() as d:
      game = Path(d) / "game"
      (game / "models").mkdir(parents=True)
      (game / "models" / "tree.obj").write_text("v 0 0 0\nv 1 4 1\nf 1 2 2\n")
      terrain, first, second = (str(Path(d) / n) for n in ("terrain.map", "first.map", "second.map"))
      hand = str(Path(d) / "hand.map")
      mapfile.write_map(world(ramp(0, 1000, 0, 1000, 0, 100)), terrain)
      mapfile.write_map([Entity({"classname": "worldspawn", "fog_far": "4096"}),
                         Entity({"classname": "info_player_start", "origin": "500 500 300", "angle": "37"})], hand)

      args = ["--scatter", "models/tree.obj", "--game", str(game), "--count", "50", "--height", "8", "12"]
      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", first] + args + ["--seed", "1"]), 0)
      self.assertEqual(sceneryfu.main(["-i", first, "-o", second, "--include", hand, "--spacing", "5"] + args[:-3]
                                      + ["--seed", "2"]), 0)
      entities = mapfile.read_map(second)
      self.assertEqual(entities[0].keys["fog_far"], "4096")
      self.assertEqual(sum(1 for e in entities if e.classname == "misc_model"), 100)
      self.assertEqual(sum(1 for e in entities if e.classname == "info_player_start"), 1)
      scales = [float(e.keys["scale"]) for e in entities[1:51] if "scale" in e.keys]
      self.assertEqual(len(scales), 50)
      self.assertTrue(all(2.0 <= s <= 3.0 for s in scales))

      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", first, "--scatter", "models/missing.obj", "--game",
                                       str(game), "--count", "5", "--height", "1", "2"]), 1)
      with self.assertRaises(SystemExit):
        sceneryfu.parse_args(["--count", "5"])
      with self.assertRaises(SystemExit):
        sceneryfu.parse_args(["--scatter", "m.obj", "--count", "5", "--height", "1", "2"])

  @unittest.skipUnless(Image, "Pillow is not installed")
  def test_mask_channels_are_read_from_the_image(self):
    with tempfile.TemporaryDirectory() as d:
      terrain, out, mask = (str(Path(d) / n) for n in ("terrain.map", "out.map", "mask.png"))
      mapfile.write_map(world(flat(0, 0, 1000, 1000)), terrain)
      # trees (green) only in the west half, roads (red) only in the east
      Image.frombytes("RGB", (2, 1), bytes([0, 255, 0, 255, 0, 0])).resize((64, 1), Image.NEAREST).save(mask)
      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", out, "--scatter", "m.obj", "--count", "100",
                                       "--mask", mask, "--channel", "G"]), 0)
      # the mask blends across its middle pixels, a few units either side of x = 500
      self.assertTrue(all(x < 510 for x, _, _ in models(mapfile.read_map(out))))
      self.assertEqual(sceneryfu.main(["-i", terrain, "-o", out, "--scatter", "m.obj", "--count", "100",
                                       "--mask", mask, "--channel", "R"]), 0)
      self.assertTrue(all(x > 490 for x, _, _ in models(mapfile.read_map(out))))


if __name__ == "__main__":
  unittest.main()
