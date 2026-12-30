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


class MatfuTilingOffTest(unittest.TestCase):
  def test_default_tiles_as_it_did(self):
    # the bytes that normals_from_diffuse made before it had `wrap`
    import hashlib
    d = (np.random.RandomState(7).rand(40, 56, 3) * 255).astype(np.uint8)
    normal, height = matfu.normals_from_diffuse(d, 1.0, 0.3, 0.5, 1.5)
    self.assertEqual(hashlib.sha256(normal.tobytes() + height.tobytes()).hexdigest(),
                     "bac643b69df414a3bb9ff224e3844ed04fb15e32fe5fbdc1f74cad9700ed14df")

  def test_no_tiling_keeps_edges_from_each_other(self):
    # a sheet that is bright on its left edge and dark on its right: tiling, a slope is drawn across the seam
    d = np.zeros((32, 32, 3), np.uint8)
    d[:, :16] = 255
    tiled, _ = matfu.normals_from_diffuse(d, 1.0, 0.5, 1.0, 1.0)
    flat, _ = matfu.normals_from_diffuse(d, 1.0, 0.5, 1.0, 1.0, tiling=False)
    self.assertGreater(int(np.abs(tiled[:, 0, 0].astype(int) - 127).max()), 20)
    self.assertLess(int(np.abs(flat[:, 0, 0].astype(int) - 127).max()), 4)
    self.assertEqual(flat.shape, tiled.shape)


class MatfuTilingTest(unittest.TestCase):
  def test_height_from_normals_without_tiling_keeps_a_ramp(self):
    # one slope across the sheet: tiled, the integration has no way to rise (a ramp does not tile) and is flat;
    # mirrored, it rises from one edge to the other
    n = np.zeros((32, 32, 3), np.uint8)
    n[..., 0] = 160
    n[..., 1] = 128
    n[..., 2] = 220
    tiled = matfu.heightmap_from_normals(n, 0.3, 1.0, 1.0, 1.0, False, False, True)
    mirrored = matfu.heightmap_from_normals(n, 0.3, 1.0, 1.0, 1.0, False, False, False)
    self.assertEqual(tiled.shape, mirrored.shape)
    rise = lambda h: abs(int(h[:, 0].mean()) - int(h[:, -1].mean()))
    self.assertGreater(rise(mirrored), rise(tiled) + 50)

  def test_preset_without_tiling_reads_as_tiling(self):
    with tempfile.TemporaryDirectory() as directory:
      parent = Path(directory)
      y, x = np.indices((24, 24))
      diffuse = np.stack([(x * 10), (y * 10), ((x + y) * 5)], axis=2).astype(np.uint8)
      Image.fromarray(diffuse).save(parent / "skin.png")

      def run(preset, no_tiling=False):
        path = parent / "preset.json"
        path.write_text(json.dumps(preset))
        args = SimpleNamespace(preset=str(path), save="normal,height", directory=None,
                               files=[str(parent / "skin.png")], filter=None, from_diffuse=True,
                               dry_run=False, no_tiling=no_tiling)
        with contextlib.redirect_stdout(io.StringIO()):
          self.assertEqual(matfu.cmd_batch(args), 0)
        return (parent / ("skin" + matfu.NORMAL_SUFFIX + matfu.NORMAL_EXT)).read_bytes()

      old = run({"params": {}, "generate_height": True})                  # a preset saved before the key
      self.assertEqual(old, run({"params": {}, "generate_height": True, "tiling": True}))
      self.assertNotEqual(old, run({"params": {}, "generate_height": True, "tiling": False}))
      self.assertEqual(run({"params": {}, "generate_height": True, "tiling": False}),
                       run({"params": {}, "generate_height": True}, no_tiling=True))

  def test_generate_from_diffuse_in_the_window_passes_tiling(self):
    # the window's button, called on a stand-in for the window: it once raised a TypeError
    d = (np.random.RandomState(3).rand(16, 16, 3) * 255).astype(np.uint8)
    values = {"normal_strength": 1.0, "n_freq_cutoff": 0.5, "n_freq_low_gain": 1.0, "n_freq_high_gain": 1.0}
    calls = []
    stand_in = SimpleNamespace(
      diffuse=SimpleNamespace(original=d), normal=SimpleNamespace(original=None, modified=None, path="n"),
      height=SimpleNamespace(original=None, modified=None, path="h"), base_path=None, base_name=None,
      normal_convention_var=SimpleNamespace(set=lambda v: None), tiling_var=SimpleNamespace(get=lambda: False),
      _fv=lambda k: values[k], _height_enabled=lambda: True, _update_all_tiles=lambda: None,
      _reprocess_height=lambda: calls.append("height"), _reprocess_spec=lambda: calls.append("spec"))
    matfu.NormalmapFuApp._generate_normal_from_diffuse(stand_in)
    expect, _ = matfu.normals_from_diffuse(d, 1.0, 0.5, 1.0, 1.0, tiling=False)
    np.testing.assert_array_equal(stand_in.normal.original, expect)
    self.assertEqual(calls, ["height", "spec"])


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
