#!/usr/bin/env python3
"""Tests for aofu.py. Run: python3 test_aofu.py"""

import contextlib
import io
import tempfile
import unittest
from pathlib import Path

import numpy as np

import aofu

FLOOR = ((-10, -10, 0), (10, -10, 0), (10, 10, 0), (-10, 10, 0))
WALL = ((0, -10, 0), (0, 10, 0), (0, 10, 10), (0, -10, 10))
ROOF = ((-10, -10, 1), (10, -10, 1), (10, 10, 1), (-10, 10, 1))


class TestAofu(unittest.TestCase):

  def setUp(self):
    temp = tempfile.TemporaryDirectory()
    self.addCleanup(temp.cleanup)
    self.dir = Path(temp.name)

  def model(self, name, *quads, material="skin"):
    lines = [f"v {x} {y} {z}" for quad in quads for x, y, z in quad] + ["vt 0.25 0.5", "vn 0 0 1", f"usemtl {material}"]
    lines += ["f " + " ".join(f"{4 * q + k}/1/1" for k in (1, 2, 3, 4)) for q in range(len(quads))]
    path = self.dir / f"{name}.obj"
    path.write_text("\n".join(lines) + "\n")
    return aofu.Model(path)

  def hidden(self, *casters, at=(-0.2, 0, 0)):
    return aofu.occlusion(np.array([at], float), np.array([[0, 0, 1.0]]), casters, count=256, cells=192)[0]

  def test_open_ground_is_not_occluded(self):
    self.assertAlmostEqual(self.hidden(self.model("floor", FLOOR)), 0, places=2)

  def test_the_foot_of_a_wall_loses_half_the_sky(self):
    self.assertAlmostEqual(self.hidden(self.model("wall", FLOOR, WALL), at=(-0.5, 0, 0)), 0.475, delta=0.03)

  def test_a_low_roof_hides_nearly_all(self):
    self.assertGreater(self.hidden(self.model("roof", FLOOR, ROOF)), 0.95)

  def test_glass_casts_nothing(self):
    (self.dir / "glass.mat").write_text('{\n\tdiffusemap glass\n\tsurface "blend_66"\n}\n')
    self.assertAlmostEqual(self.hidden(self.model("floor", FLOOR), self.model("pane", ROOF, material="glass")), 0, places=2)

  def test_a_cut_out_casts_where_its_picture_is_solid(self):
    from PIL import Image
    (self.dir / "leaf.mat").write_text('{\n\tdiffusemap leaf\n\tsurface "alpha_test"\n\talpha_test 0.5\n}\n')
    for alpha, least, most in ((0, 0, 0.01), (255, 0.95, 1)):
      Image.new("RGBA", (4, 4), (0, 0, 0, alpha)).save(self.dir / "leaf.png")
      hidden = self.hidden(self.model("floor", FLOOR), self.model("leaf", ROOF, material="leaf"))
      self.assertTrue(least <= hidden <= most, hidden)

  def test_parts_cast_on_each_other_and_are_written_apart(self):
    floor, roof = self.model("floor", FLOOR), self.model("roof", ROOF)
    alone, (together, _) = aofu.bake([floor], count=64)[0], aofu.bake([floor, roof], count=64)
    self.assertAlmostEqual(alone.min(), 1, places=2)
    self.assertLess(together.max(), 0.95)
    self.assertGreaterEqual(together.min(), aofu.BOUNCED)

  def test_a_model_is_moved_to_where_it_stands(self):
    floor, roof = self.model("floor", FLOOR), self.model("roof", ROOF)
    lines = list(roof.lines)
    roof.move((0, 0, -5))
    self.assertAlmostEqual(self.hidden(floor, roof), 0, places=2)
    self.assertEqual(lines, roof.lines)

  def test_models_of_one_name_go_to_their_own_files_in_a_directory_that_is_made(self):
    for name in ("shotgun", "launcher"):
      (self.dir / name).mkdir()
      self.model(f"{name}/tris", FLOOR if name == "shotgun" else ROOF)
    out = self.dir / "baked" / "here"
    models = [str(self.dir / name / "tris.obj") for name in ("shotgun", "launcher")]
    with contextlib.redirect_stdout(io.StringIO()):
      self.assertEqual(aofu.main(["--directions", "8", "-o", str(out), *models]), 0)
    for name in ("shotgun", "launcher"):
      written = (out / name / "tris.obj").read_text()
      self.assertEqual(aofu.Model(out / name / "tris.obj").vertexes[0, 2], 0 if name == "shotgun" else 1, name)
      self.assertIn(" 1.00", written)
    self.assertEqual(aofu.outputs([models[0]], out), [out / "tris.obj"], "by its name alone where none shares it")
    with self.assertRaises(ValueError):
      aofu.outputs(["a/x/tris.obj", "b/x/tris.obj"], out)

  def test_what_is_written_reads_back_and_is_baked_afresh(self):
    floor = self.model("floor", FLOOR)
    before = floor.path.read_text()
    floor.write(floor.path, [1, 0.5, 0.4, 0.75])
    self.assertIn("v 10 -10 0 0.50 0.50 0.50\n", floor.path.read_text())
    again = aofu.Model(floor.path)
    self.assertTrue((again.vertexes == floor.vertexes).all())
    self.assertEqual([l for l in before.split("\n") if l[:2] != "v "], [l for l in again.lines if l[:2] != "v "])
    again.write(floor.path, [1, 1, 1, 1])
    self.assertIn("v 10 -10 0 1.00 1.00 1.00\n", floor.path.read_text())


if __name__ == "__main__":
  unittest.main()
