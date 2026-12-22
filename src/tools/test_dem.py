import contextlib
import io
import math
import tempfile
import unittest
from pathlib import Path

import terrainfu

try:
  from PIL import Image
  import numpy as np
  import scipy  # noqa: F401
  from terrainfu import dem
except ImportError:
  Image = np = dem = None


def plane_grid(path, cols, rows, cell, left, bottom, height):
  """Writes an ESRI ASCII grid of heights `height(x, y)` at each cell's centre, in metres."""
  lines = [f"ncols {cols}", f"nrows {rows}", f"xllcorner {left:g}", f"yllcorner {bottom:g}", f"cellsize {cell:g}",
           "NODATA_value -9999"]
  for r in range(rows):
    y = bottom + (rows - r - 0.5) * cell
    lines.append(" ".join(f"{height(left + (c + 0.5) * cell, y):g}" for c in range(cols)))
  Path(path).write_text("\n".join(lines) + "\n")


def read_heights(png, z_min, z_max):
  """Reads a heightmap PNG back into metres."""
  values = np.asarray(Image.open(png), dtype=np.float64) / 65535.0
  return z_min + values * (z_max - z_min)


@unittest.skipUnless(dem, "terrainfu dem needs numpy, scipy and Pillow")
class DemTest(unittest.TestCase):

  def run_dem(self, *args):
    out = io.StringIO()
    with contextlib.redirect_stderr(out):
      status = terrainfu.main(["dem", *args])
    return status, out.getvalue()

  def test_plane_is_sampled_exactly(self):
    # z = 2x + 3y over a 100 m grid of 1 m cells, centred on the origin; the map's 40 m square is at its centre
    with tempfile.TemporaryDirectory() as d:
      asc = Path(d) / "plane.asc"
      plane_grid(asc, 100, 100, 1.0, -50.0, -50.0, lambda x, y: 2 * x + 3 * y)
      png = Path(d) / "map.png"
      status, _ = self.run_dem(str(png), str(asc), "--size", "40", "--pixels", "41", "--centre", "0", "0",
                               "--z-range", "-200", "200")
      self.assertEqual(status, 0)
      z = read_heights(png, -200, 200)
      self.assertEqual(z.shape, (41, 41))
      # the north-west corner is (-20, 20), the south-east (20, -20), and the centre the origin
      self.assertAlmostEqual(z[0, 0], 2 * -20 + 3 * 20, delta=0.01)
      self.assertAlmostEqual(z[-1, -1], 2 * 20 + 3 * -20, delta=0.01)
      self.assertAlmostEqual(z[20, 20], 0.0, delta=0.01)

  def test_north_turns_the_map(self):
    # with true north at grid east (--north 90), the map's +Y runs along grid +X, so the north edge is at x = 20
    with tempfile.TemporaryDirectory() as d:
      asc = Path(d) / "plane.asc"
      plane_grid(asc, 100, 100, 1.0, -50.0, -50.0, lambda x, y: 2 * x + 3 * y)
      png = Path(d) / "map.png"
      status, _ = self.run_dem(str(png), str(asc), "--size", "40", "--pixels", "41", "--centre", "0", "0",
                               "--north", "90", "--z-range", "-200", "200")
      self.assertEqual(status, 0)
      z = read_heights(png, -200, 200)
      # the north-west corner (-20, 20) of the map is grid (20, 20): z = 40 + 60 = 100
      self.assertAlmostEqual(z[0, 0], 2 * 20 + 3 * 20, delta=0.01)
      # the south-west corner (-20, -20) of the map is grid (-20, 20)
      self.assertAlmostEqual(z[-1, 0], 2 * -20 + 3 * 20, delta=0.01)

  def test_geotiff_with_its_tags(self):
    with tempfile.TemporaryDirectory() as d:
      # a 100 by 100 model of 1 m cells whose top-left corner is at (-50, 50), heights 2x + 3y
      cols = rows = 100
      ys = 50 - (np.arange(rows) + 0.5)
      xs = -50 + (np.arange(cols) + 0.5)
      heights = (2 * xs[None, :] + 3 * ys[:, None]).astype(np.float32)
      tif = Path(d) / "model.tif"
      Image.fromarray(heights, mode="F").save(tif, tiffinfo={33550: (1.0, 1.0, 0.0),
                                                               33922: (0.0, 0.0, 0.0, -50.0, 50.0, 0.0)})
      png = Path(d) / "map.png"
      status, err = self.run_dem(str(png), str(tif), "--size", "40", "--pixels", "41", "--centre", "0", "0",
                                 "--z-range", "-200", "200")
      self.assertEqual(status, 0, err)
      z = read_heights(png, -200, 200)
      self.assertAlmostEqual(z[20, 20], 0.0, delta=0.01)
      self.assertAlmostEqual(z[0, 0], 2 * -20 + 3 * 20, delta=0.01)

  def test_clips_to_the_z_range_and_reports_it(self):
    with tempfile.TemporaryDirectory() as d:
      asc = Path(d) / "plane.asc"
      plane_grid(asc, 100, 100, 1.0, -50.0, -50.0, lambda x, y: 2 * x + 3 * y)
      png = Path(d) / "map.png"
      status, err = self.run_dem(str(png), str(asc), "--size", "40", "--pixels", "41", "--centre", "0", "0",
                                 "--z-range", "0", "100")
      self.assertEqual(status, 0)
      self.assertIn("clipped", err)
      z = read_heights(png, 0, 100)
      self.assertAlmostEqual(z.min(), 0.0, delta=0.01)
      self.assertAlmostEqual(z.max(), 100.0, delta=0.01)

  def test_flatten_levels_a_field(self):
    with tempfile.TemporaryDirectory() as d:
      asc = Path(d) / "plane.asc"
      plane_grid(asc, 100, 100, 1.0, -50.0, -50.0, lambda x, y: 2 * x + 3 * y)
      png = Path(d) / "map.png"
      status, _ = self.run_dem(str(png), str(asc), "--size", "40", "--pixels", "41", "--centre", "0", "0",
                               "--z-range", "-200", "200", "--flatten", "0", "0", "10", "10", "--falloff", "0")
      self.assertEqual(status, 0)
      z = read_heights(png, -200, 200)
      field = z[15:26, 15:26]
      # the field's mean is the plane's, which is zero at its centre, so the field lies flat at zero
      self.assertLess(float(field.max() - field.min()), 0.02)
      self.assertAlmostEqual(float(field.mean()), 0.0, delta=0.02)
      # and the land beyond it stands as it was
      self.assertAlmostEqual(z[0, 0], 2 * -20 + 3 * 20, delta=0.01)

  def test_nodata_inside_the_map_is_an_error(self):
    with tempfile.TemporaryDirectory() as d:
      asc = Path(d) / "holes.asc"
      plane_grid(asc, 100, 100, 1.0, -50.0, -50.0, lambda x, y: 2 * x + 3 * y)
      text = asc.read_text().split("\n")
      # blank out the cell at row 49, column 49, whose centre (-0.5, 0.5) is beside the map's centre
      row = text[6 + 50 - 1].split(" ")
      row[50 - 1] = "-9999"
      text[6 + 50 - 1] = " ".join(row)
      asc.write_text("\n".join(text))
      status, err = self.run_dem(str(Path(d) / "map.png"), str(asc), "--size", "40", "--pixels", "41",
                                 "--centre", "0", "0", "--z-range", "-200", "200")
      self.assertEqual(status, 1)
      self.assertIn("no height", err)

  def test_a_map_outside_the_model_is_an_error(self):
    with tempfile.TemporaryDirectory() as d:
      asc = Path(d) / "small.asc"
      plane_grid(asc, 10, 10, 1.0, 0.0, 0.0, lambda x, y: 1.0)
      status, err = self.run_dem(str(Path(d) / "map.png"), str(asc), "--size", "40", "--pixels", "41",
                                 "--centre", "5", "5", "--z-range", "0", "10")
      self.assertEqual(status, 1)
      self.assertIn("no height", err)

  def test_model_without_a_georeference_is_an_error(self):
    with tempfile.TemporaryDirectory() as d:
      tif = Path(d) / "plain.tif"
      Image.fromarray(np.zeros((10, 10), dtype=np.float32), mode="F").save(tif)
      status, err = self.run_dem(str(Path(d) / "map.png"), str(tif), "--size", "4", "--centre", "0", "0",
                                 "--z-range", "0", "10")
      self.assertEqual(status, 1)
      self.assertIn("georeference", err)

  def test_range_must_rise(self):
    with tempfile.TemporaryDirectory() as d:
      asc = Path(d) / "plane.asc"
      plane_grid(asc, 10, 10, 1.0, 0.0, 0.0, lambda x, y: 1.0)
      status, err = self.run_dem(str(Path(d) / "map.png"), str(asc), "--size", "4", "--centre", "5", "5",
                                 "--z-range", "10", "0")
      self.assertEqual(status, 1)
      self.assertIn("above MIN", err)

  def test_missing_model_is_an_error(self):
    with tempfile.TemporaryDirectory() as d:
      status, err = self.run_dem(str(Path(d) / "map.png"), str(Path(d) / "missing.asc"), "--size", "4",
                                 "--centre", "0", "0", "--z-range", "0", "10")
      self.assertEqual(status, 1)
      self.assertIn("cannot read", err)


if __name__ == "__main__":
  unittest.main()
