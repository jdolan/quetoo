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


class MatfuGlossTest(unittest.TestCase):
  def test_dielectric_reflects_four_percent_without_color(self):
    d = np.zeros((8, 8, 3), np.uint8)
    d[...] = (200, 40, 40)
    s = matfu.compose_specular(d, None, None, None, {"material": "stone"})
    self.assertEqual(s.shape, (8, 8, 4))
    self.assertTrue((s[..., :3] == 59).all())  # 0.04 linear, encoded as the renderer decodes it
    self.assertTrue((np.abs(s[..., 3].astype(int) - 128) <= 1).all())  # stone's gloss, 0.5

  def test_level_is_the_material_s_and_the_estimate_varies_it(self):
    # a model says 0.5 for everything, stone or steel: only where it differs within the texture does it count
    d = np.full((4, 8, 3), 128, np.uint8)
    est = np.full((4, 8), 0.5, np.float32)
    est[:, :2] = 0.9  # rivets
    steel = matfu.compose_specular(d, est, None, None, {"material": "rust"})
    plate = matfu.srgb_to_linear(steel[0, 7, :3] / 255.0).mean()
    rivet = matfu.srgb_to_linear(steel[0, 0, :3] / 255.0).mean()
    self.assertAlmostEqual(float(plate), 0.04 + (0.12 - 0.1) * (0.55 - 0.04), delta=0.01)
    self.assertGreater(float(rivet), float(plate) + 0.1)
    self.assertGreater(int(steel[0, 0, 3]), int(steel[0, 7, 3]))  # and the bare rivet is glossier than the rust
    stone = matfu.compose_specular(d, np.full((4, 8), 0.5, np.float32), None, None, {"material": "stone"})
    self.assertTrue((stone[..., :3] == 59).all())

  def test_metal_s_diffuse_gives_up_what_it_reflects(self):
    d = np.full((4, 4, 3), 128, np.uint8)
    steel = matfu.darken_metal(d, None, {"material": "steel"})
    lin = lambda v: float(matfu.srgb_to_linear(v / 255.0))
    self.assertAlmostEqual(lin(steel[0, 0, 0]) / lin(128), 1 - 0.7 * 0.55, delta=0.02)
    self.assertIs(matfu.darken_metal(d, None, {"material": "stone"}), d)
    self.assertIs(matfu.darken_metal(d, None, {"material": "steel", "d_metal": 0.0}), d)

  def test_a_dark_set_is_brightened_by_one_gain_and_a_material_corrects_it(self):
    dark = np.full((16, 16, 3), 20, np.uint8)  # about 0.0037 linear
    self.assertEqual(matfu.brighten_gain(dark, {"material": "stone"}), 1.0)  # no set gain: as it is
    g = matfu.brighten_gain(dark, {"material": "stone", "d_gain": 12.0})
    self.assertAlmostEqual(g, 12.0 * 1.4 ** 0.5, delta=0.05)  # far under stone's albedo: the most it may be corrected
    out = matfu.brighten(dark, 12.0)
    lin = lambda a: float(matfu.srgb_to_linear(a / 255.0).mean())
    self.assertAlmostEqual(lin(out) / lin(dark), 12.0, delta=0.5)
    self.assertGreater(len(np.unique(out)), 1)  # dithered
    self.assertTrue((matfu.brighten(dark, 12.0, seed=3) == matfu.brighten(dark, 12.0, seed=3)).all())

  def test_glowing_texels_stay_and_white_is_eased(self):
    d = np.full((8, 8, 3), 40, np.uint8)
    d[0, 0] = 250
    glow = np.zeros((8, 8), np.float32)
    glow[0, 0] = 1.0
    out = matfu.brighten(d, 10.0, glow)
    self.assertLessEqual(abs(int(out[0, 0, 0]) - 250), 1)
    self.assertGreater(int(out[4, 4, 0]), 100)
    bright = matfu.brighten(np.full((4, 4, 3), 200, np.uint8), 10.0)
    self.assertLess(int(bright.max()), 256)
    self.assertGreater(int(bright.min()), 240)

  def test_a_texture_overrides_its_material(self):
    p = matfu.material_params({"material": "steel", "s_gloss": 0.2})
    self.assertEqual(p["s_gloss"], 0.2)
    self.assertEqual(p["specularity"], 3.2)

  def test_cavity_is_duller_and_reflects_less(self):
    d = np.full((4, 4, 3), 128, np.uint8)
    height = np.full((4, 4), 255, np.uint8)
    height[0, 0] = 0
    s = matfu.compose_specular(d, None, None, height, {"material": "metal", "s_cavity_strength": 0.5})
    self.assertLess(int(s[0, 0, 0]), int(s[1, 1, 0]))
    self.assertLess(int(s[0, 0, 3]), int(s[1, 1, 3]))

  def test_dark_fine_shades_are_duller(self):
    d = np.full((64, 64, 3), 128, np.uint8)
    d[30:34, 30:34] = 40  # a spot of soot
    s = matfu.compose_specular(d, None, None, None, {"material": "paint", "s_gloss_detail": 0.1})
    self.assertLess(int(s[32, 32, 3]), int(s[5, 5, 3]) - 20)
    self.assertEqual(int(s[32, 32, 0]), int(s[5, 5, 0]))

  def test_an_estimate_of_another_size_is_brought_to_the_diffusemap(self):
    d = np.full((16, 32, 3), 128, np.uint8)
    s = matfu.compose_specular(d, np.ones((48, 96), np.float32), np.zeros((48, 96), np.float32), None, {})
    self.assertEqual(s.shape, (16, 32, 4))

  def test_exponent_is_the_renderer_s(self):
    self.assertAlmostEqual(matfu.gloss_exponent(1.0, 1.8), 2.8 ** 4)
    self.assertAlmostEqual(matfu.gloss_exponent(0.0, 1.8), 1.0)


class MatfuPeakTest(unittest.TestCase):
  def test_a_pale_panel_is_not_brightened_past_white(self):
    dark = np.full((16, 16, 3), 30, np.uint8)
    pale = dark.copy()
    pale[:8] = 120
    params = {"d_gain": 12.0, "material": "metal"}
    self.assertGreater(matfu.brighten_gain(dark, params), 8.0)
    gain = matfu.brighten_gain(pale, params)
    peak = float(matfu.srgb_to_linear(np.float32(120 / 255.0))) * gain
    self.assertLessEqual(peak, 0.81)

  def test_a_lamp_without_a_glow_map_is_found_by_its_brightness(self):
    with tempfile.TemporaryDirectory() as tmp:
      lamp = np.full((32, 32, 3), 30, np.uint8)
      lamp[12:20, 12:20] = 250
      glow = matfu._load_glow(Path(tmp), "lamp", lamp, 0.3)
      self.assertGreater(float(glow[16, 16]), 0.9)
      self.assertLess(float(glow[2, 2]), 0.05)
      self.assertIsNone(matfu._load_glow(Path(tmp), "wall", np.full((32, 32, 3), 30, np.uint8), 0.3))


class MatfuBorrowTest(unittest.TestCase):
  def test_a_variant_goes_on_borrowing_its_specularmap(self):
    with tempfile.TemporaryDirectory() as tmp:
      folder = Path(tmp) / "textures" / "q"
      folder.mkdir(parents=True)
      for name in ("crate_blue", "crate_red"):
        Image.fromarray(np.full((16, 16, 3), 90, np.uint8)).save(folder / f"{name}.png")
      (folder / "crate_red.mat").write_text("{\n\tdiffusemap q/crate_red\n\tspecularmap q/crate_blue_spec\n}\n")
      preset = Path(tmp) / "preset.json"
      preset.write_text(json.dumps({"gloss": True, "params": {"material": "paint"}}))
      args = SimpleNamespace(preset=str(preset), save="spec", directory=str(folder), files=None, filter=None,
                             from_diffuse=False, dry_run=False, no_tiling=False, replace=True, mat=True)
      with contextlib.redirect_stdout(io.StringIO()):
        self.assertEqual(matfu.cmd_batch(args), 0)
      self.assertTrue((folder / "crate_blue_spec.png").exists())
      self.assertFalse((folder / "crate_red_spec.png").exists())
      self.assertIn("specularmap q/crate_blue_spec", (folder / "crate_red.mat").read_text())


class MatfuMatTest(unittest.TestCase):
  def test_update_keeps_other_lines_and_stages(self):
    with tempfile.TemporaryDirectory() as tmp:
      mat = Path(tmp) / "crate.mat"
      mat.write_text("{\n\tdiffusemap q/crate\n\tnormalmap q/other_norm\n\tspecularity 1.80\n\tfootsteps metal\n"
                     "\t{\n\t\ttexture q/crate_fx\n\t\tspecularity 9\n\t}\n}\n")
      matfu.update_mat(mat, "q/crate", {"specularity": "3.50", "roughness": "1.00"}, drop=("normalmap",))
      self.assertEqual(mat.read_text(), "{\n\tdiffusemap q/crate\n\tspecularity 3.50\n\tfootsteps metal\n"
                       "\t{\n\t\ttexture q/crate_fx\n\t\tspecularity 9\n\t}\n\troughness 1.00\n}\n")
      new = Path(tmp) / "wall.mat"
      matfu.update_mat(new, "q/wall", {"specularity": "1.80"})
      self.assertEqual(new.read_text(), "{\n\tdiffusemap q/wall\n\tspecularity 1.80\n}\n")

  def test_maps_take_the_name_of_the_material_that_wears_the_diffusemap(self):
    with tempfile.TemporaryDirectory() as tmp:
      (Path(tmp) / "ex_floor.mat").write_text("{\n\tdiffusemap evil/ex_floor_d\n}\n")
      self.assertEqual(matfu._material_of(Path(tmp), "ex_floor_d").stem, "ex_floor")
      self.assertEqual(matfu._material_of(Path(tmp), "other").stem, "other")


class MatfuDelightTest(unittest.TestCase):
  def _lit(self):
    # a flat grey wall with a dark seam, under a light that falls off from left to right
    albedo = np.full((32, 64, 3), 150, np.uint8)
    albedo[:, 30:32] = 40
    fall = np.linspace(1.3, 0.5, 64, dtype=np.float32)[None, :, None]
    lit = np.clip(matfu.linear_to_srgb(matfu.srgb_to_linear(albedo / 255.0) * fall) * 255, 0, 255).astype(np.uint8)
    return albedo, lit

  def test_gradient_goes_and_average_stays(self):
    albedo, lit = self._lit()
    out = matfu.delight_diffuse(lit, albedo, low=1.0, high=1.0, tiling=False)
    before = abs(float(lit[:, :8].mean()) - float(lit[:, -8:].mean()))
    after = abs(float(out[:, :8].mean()) - float(out[:, -8:].mean()))
    self.assertGreater(before, 40)
    self.assertLess(after, 4)
    mean = lambda i: matfu.srgb_to_linear(i / 255.0).mean()
    self.assertAlmostEqual(float(mean(out)), float(mean(lit)), delta=0.004)

  def test_seam_is_kept_when_the_estimate_loses_it(self):
    albedo, lit = self._lit()
    smooth = np.full_like(albedo, 150)  # a model that smoothed the seam away
    out = matfu.delight_diffuse(lit, smooth, low=1.0, high=0.0, cutoff=0.1, tiling=False)
    self.assertLess(int(out[16, 30, 0]), int(out[16, 26, 0]) - 40)

  def test_strength_zero_changes_nothing(self):
    albedo, lit = self._lit()
    out = matfu.delight_diffuse(lit, albedo, low=0.0, high=0.0)
    self.assertLessEqual(int(np.abs(out.astype(int) - lit.astype(int)).max()), 1)


class MatfuBatchEstimatesTest(unittest.TestCase):
  def test_batch_writes_the_three_maps_from_the_originals_and_the_estimates(self):
    with tempfile.TemporaryDirectory() as tmp:
      tmp = Path(tmp)
      folder = tmp / "target" / "textures" / "base"
      originals = tmp / "originals" / "base"
      estimates = tmp / "estimates" / "base"
      for d in (folder, originals, estimates):
        d.mkdir(parents=True)
      rng = np.random.RandomState(5)
      original = (rng.rand(32, 32, 3) * 120 + 60).astype(np.uint8)
      for name in ("crate", "wall"):
        Image.fromarray(original).save(originals / f"{name}.png")
        # what an earlier pass left beside the outputs: it must not be read
        Image.fromarray(np.zeros((32, 32, 3), np.uint8)).save(folder / f"{name}.jpg")
        Image.fromarray(np.zeros((32, 32, 3), np.uint8)).save(folder / f"{name}_spec.jpg")
        Image.fromarray(np.full((64, 64, 3), 128, np.uint8)).save(estimates / f"{name}.albedo.png")
        Image.fromarray(np.full((64, 64), 255, np.uint8)).save(estimates / f"{name}.metal.png")
        Image.fromarray(np.full((64, 64), 128, np.uint8)).save(estimates / f"{name}.rough.png")
        flat = np.zeros((64, 64, 3), np.uint8)
        flat[...] = (128, 128, 255)
        Image.fromarray(flat).save(estimates / f"{name}.normal.png")
      preset = tmp / "preset.json"
      # the model took the wall for metal, and it is painted
      preset.write_text(json.dumps({"params": {"s_cavity_strength": 0.0, "material": "steel"}, "textures": {"wall": {"material": "paint", "s_metal": 0.0}}}))
      args = SimpleNamespace(preset=str(preset), save="diffuse,normal,height,spec", directory=str(folder), files=None,
                             filter=None, from_diffuse=False, dry_run=False, no_tiling=False,
                             estimates=str(tmp / "estimates"), originals=str(tmp / "originals"), replace=True, mat=True)
      with contextlib.redirect_stdout(io.StringIO()):
        self.assertEqual(matfu.cmd_batch(args), 0)
      for name in ("crate", "wall"):
        self.assertFalse((folder / f"{name}.jpg").exists())
        self.assertFalse((folder / f"{name}_spec.jpg").exists())
        self.assertEqual(Image.open(folder / f"{name}.png").size, (32, 32))
        self.assertEqual(Image.open(folder / f"{name}_norm.png").mode, "RGBA")
        self.assertGreater(float(np.array(Image.open(folder / f"{name}.png")).mean()), 60)
      crate = np.array(Image.open(folder / "crate_spec.png"))
      wall = np.array(Image.open(folder / "wall_spec.png"))
      self.assertEqual(crate.shape, (32, 32, 4))
      self.assertGreater(int(crate[..., :3].mean()), 150)
      self.assertTrue((wall[..., :3] == 59).all())
      self.assertIn("specularity 3.20", (folder / "crate.mat").read_text())
      self.assertIn("specularity 2.50", (folder / "wall.mat").read_text())
