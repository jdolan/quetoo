import contextlib
import io
import json
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace

import numpy as np
from PIL import Image

import matfu


class MatfuBatchTest(unittest.TestCase):
  def test_diffuse_height_filters_match_gui(self):
    with tempfile.TemporaryDirectory() as directory:
      parent = Path(directory)
      y, x = np.indices((16, 16))
      diffuse = np.stack([(x * 17), (y * 17), ((x + y) * 8)], axis=2).astype(np.uint8)
      path = parent / "skin.png"
      Image.fromarray(diffuse).save(path)
      params = {"h_strength": 0.4, "h_freq_low_gain": 0.7, "h_freq_high_gain": 1.3}
      normal, height = matfu.normals_from_diffuse(diffuse, 1.0, 0.5, 1.0, 1.0)
      for enabled in (True, False):
        with self.subTest(generate_height=enabled):
          preset = parent / "preset.json"
          preset.write_text(json.dumps({"params": params, "generate_height": enabled,
                                       "height_convention": "Heightmap"}))
          args = SimpleNamespace(preset=str(preset), save="normal,height,spec",
                                 directory=None, files=[str(path)], filter=None,
                                 from_diffuse=True, dry_run=False)
          with contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(matfu.cmd_batch(args), 0)
          output = parent / ("skin" + matfu.NORMAL_SUFFIX + matfu.NORMAL_EXT)
          with Image.open(output) as image:
            pixels = np.asarray(image)
          filtered = matfu.apply_height_filters(height, params, as_heightmap=True) if enabled else None
          if enabled:
            self.assertFalse(np.array_equal(filtered, height))
            expected_pixels = matfu.fix_tiling_borders_rgba(np.dstack([normal, filtered]))
            np.testing.assert_array_equal(pixels, expected_pixels)
          else:
            self.assertEqual(pixels.shape[2], 3)
            np.testing.assert_array_equal(pixels, normal)
          expected = parent / "expected.jpg"
          matfu._save_spec_jpg(expected, matfu.process_spec(diffuse, filtered, params))
          actual = parent / ("skin" + matfu.SPEC_SUFFIX + matfu.SPEC_EXT)
          self.assertEqual(actual.read_bytes(), expected.read_bytes())

  def test_reprocessed_normals_keep_the_engine_convention(self):
    """A map reprocessed from either convention is saved in the engine's: green down the image, so
    that a dome's lower slope is green above the middle, and its upper slope below it."""
    y, x = np.indices((32, 32))
    dome = (np.exp(-((x - 16) ** 2 + (y - 16) ** 2) / 40.0) * 255).astype(np.uint8)
    engine = matfu.normals_from_height(dome, 4.0)
    opengl = engine.copy()
    opengl[:, :, 1] = 255 - opengl[:, :, 1]
    for convention, source in (("DirectX", engine), ("OpenGL", opengl)):
      with self.subTest(source=convention), tempfile.TemporaryDirectory() as directory:
        parent = Path(directory)
        Image.fromarray(np.zeros((32, 32, 3), np.uint8)).save(parent / "skin.png")
        normal = parent / ("skin" + matfu.NORMAL_SUFFIX + matfu.NORMAL_EXT)
        Image.fromarray(source).save(normal)
        preset = parent / "preset.json"
        preset.write_text(json.dumps({"normal_convention": convention, "generate_height": False,
                                      "params": {}}))
        args = SimpleNamespace(preset=str(preset), save="normal", directory=None,
                               files=[str(normal)], filter=None, from_diffuse=False, dry_run=False)
        with contextlib.redirect_stdout(io.StringIO()):
          self.assertEqual(matfu.cmd_batch(args), 0)
        with Image.open(normal) as image:
          pixels = np.asarray(image).astype(int)
        self.assertLessEqual(np.abs(pixels[:, :, :2] - engine[:, :, :2].astype(int)).max(), 1)
        self.assertGreater(pixels[20, 16, 1], 128)
        self.assertLess(pixels[12, 16, 1], 128)


if __name__ == "__main__":
  unittest.main()
