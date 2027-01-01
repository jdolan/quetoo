import os
import tempfile
import unittest

import buildingfu


class BuildingfuTest(unittest.TestCase):
  def test_every_building_has_a_mass_and_its_uvs_lie_in_the_atlas(self):
    for name, build in buildingfu.BUILDINGS.items():
      far, near, footprint = build()
      self.assertTrue(far.faces, name)
      self.assertTrue(footprint, name)
      for mesh in (far, near):
        for corners, normal, uvs in mesh.faces:
          self.assertEqual(len(corners), len(uvs), name)
          for u, v in uvs:
            self.assertTrue(-1e-6 <= u <= 1 + 1e-6 and -1e-6 <= v <= 1 + 1e-6, f"{name}: {u}, {v}")

  def test_a_wall_thinner_than_a_bay_is_cropped_not_squeezed(self):
    mesh = buildingfu.Mesh()
    mesh.wall((0.0, 0.0), (0.5, 0.0), 0, 4, "arch")
    (corners, normal, uvs), = mesh.faces
    self.assertAlmostEqual(uvs[1][0] - uvs[0][0], 0.5 / 64)

  def test_a_wall_ends_where_it_ends_whatever_the_bay(self):
    mesh = buildingfu.Mesh()
    mesh.wall((-24.0, 0.0), (24.0, 0.0), 0, 0.9, "stone")
    xs = [p[0] for corners, normal, uvs in mesh.faces for p in corners]
    self.assertAlmostEqual(min(xs), -24.0)
    self.assertAlmostEqual(max(xs), 24.0)

  def test_the_models_and_the_atlas_are_written(self):
    with tempfile.TemporaryDirectory() as tmp:
      directory = os.path.join(tmp, "models", "mapobjects", "streets", "buildings")
      out = buildingfu.write_models(directory, only=["mill"])
      self.assertIn("mill", out)
      for name in ("mill_far.obj", "mill_near.obj", "atlas.jpg", "atlas_norm.jpg", "atlas_spec.png", "atlas-winter.jpg", "atlas.mat"):
        self.assertTrue(os.path.exists(os.path.join(directory, name)), name)


if __name__ == "__main__":
  unittest.main()
