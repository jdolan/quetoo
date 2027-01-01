"""Tests for jxlfu: what is data comes back pixel for pixel, and what is color comes back close."""

import random
import shutil
import tempfile
import unittest
import zipfile
from pathlib import Path
from unittest import mock

try:
  from PIL import Image
except ImportError:
  Image = None

import check_manifests
import jxlfu


def noise(mode, size=(37, 23)):
  """An image that no predictor flatters, some of it transparent, with color beneath."""
  channels = len(mode)
  pixels = bytearray(random.Random(1).randbytes(size[0] * size[1] * channels))
  if mode == "RGBA":
    pixels[3:400:4] = bytes(len(pixels[3:400:4]))
  return Image.frombytes(mode, size, bytes(pixels))


@unittest.skipUnless(Image and shutil.which("cjxl") and shutil.which("djxl"), "needs Pillow, cjxl and djxl")
class JxlfuTest(unittest.TestCase):

  def setUp(self):
    directory = tempfile.TemporaryDirectory()
    self.addCleanup(directory.cleanup)
    self.source, self.output = Path(directory.name) / "in", Path(directory.name) / "out"
    (self.source / "wall").mkdir(parents=True)

  def decoded(self, name):
    back = self.output / "back.png"
    jxlfu.run("djxl", self.output / name, back)
    return jxlfu.pixels(back)

  def test_data_comes_back_exactly(self):
    (self.source / "wall" / "a.mat").write_text("{\n\tmaterial a\n\tnormalmap wall/odd\n\t{\n\t\tdetail wall/weave 4\n\t}\n}\n")
    images = {name: noise(mode) for name, mode in
              (("a_norm", "RGBA"), ("a-autumn_norm", "RGBA"), ("b_norm", "RGB"), ("a_height", "RGB"), ("a_tint", "RGBA"),
               ("odd", "RGBA"), ("weave", "RGBA"))}
    for name, image in images.items():
      image.save(self.source / "wall" / f"{name}.png", gamma=0.5)
    images["c_norm"] = noise("RGBA")
    images["c_norm"].save(self.source / "wall" / "c_norm.tga")

    files = jxlfu.convert_directory(self.source, self.output)
    self.assertEqual(len(files), len(images))
    for name, image in images.items():
      self.assertEqual(self.decoded(f"wall/{name}.jxl").convert("RGBA").tobytes(), image.convert("RGBA").tobytes(), name)

  def test_a_picture_of_color_comes_back_close_and_its_alpha_exactly(self):
    image = Image.linear_gradient("L").resize((64, 64)).convert("RGB")
    image.putalpha(Image.radial_gradient("L").resize((64, 64)))
    image.save(self.source / "wall" / "a_spec.png")
    jxlfu.convert_directory(self.source, self.output)
    back = self.decoded("wall/a_spec.jxl")
    self.assertEqual(back.getchannel("A").tobytes(), image.getchannel("A").tobytes())
    self.assertLess(max(abs(a - b) for a, b in zip(back.convert("RGB").tobytes(), image.convert("RGB").tobytes())), 12)

  def test_a_jpeg_of_data_comes_back_byte_for_byte(self):
    path = self.source / "wall" / "a_norm.jpg"
    noise("RGB").save(path)
    jxlfu.convert_directory(self.source, self.output)
    back = self.output / "back.jpg"
    jxlfu.run("djxl", self.output / "wall" / "a_norm.jxl", back)
    self.assertEqual(back.read_bytes(), path.read_bytes())

  def test_a_jpeg_of_color_keeps_its_pixels_and_not_the_file(self):
    image = Image.linear_gradient("L").resize((64, 64)).convert("RGB")
    image.save(self.source / "wall" / "a.jpg")
    jxlfu.convert_directory(self.source, self.output)
    self.assertLess(jxlfu.mean_error(self.decoded("wall/a.jxl"), jxlfu.pixels(self.source / "wall" / "a.jpg")), 1)
    self.assertNotIn(b"jbrd", (self.output / "wall" / "a.jxl").read_bytes())

  def test_a_jpeg_of_color_that_would_drift_comes_back_byte_for_byte(self):
    path = self.source / "wall" / "a_spec.jpg"
    noise("RGB").save(path)
    with mock.patch.object(jxlfu, "MAX_ERROR", 0):
      jxlfu.convert_directory(self.source, self.output)
    back = self.output / "back.jpg"
    jxlfu.run("djxl", self.output / "wall" / "a_spec.jxl", back)
    self.assertEqual(back.read_bytes(), path.read_bytes())

  def test_of_two_files_of_one_name_the_engines_is_taken(self):
    for extension in "tga", "jpg", "png":
      noise("RGB").save(self.source / f"a.{extension}")
    files = jxlfu.convert_directory(self.source, self.output)
    self.assertEqual([f[0].name for f in files], ["a.png"])

  def test_a_dry_run_writes_nothing_and_says_what_each_would_be(self):
    noise("RGBA").save(self.source / "a_norm.png")
    dry = jxlfu.convert_directory(self.source, self.output, dry_run=True)
    self.assertFalse(self.output.exists())
    self.assertEqual(dry, jxlfu.convert_directory(self.source, self.output))
    self.assertEqual(dry[0][1:], ("normalmaps", (self.output / "a_norm.jxl").stat().st_size))

  def test_sprites_skies_and_decals_are_left_out(self):
    for name in "textures/decals/a", "models/b", "sprites/c", "sky/d", "decals/e":
      (self.source / name).parent.mkdir(parents=True, exist_ok=True)
      noise("RGB").save(self.source / f"{name}.png")

    def converted(source, **options):
      return sorted(f[0].stem for f in jxlfu.convert_directory(source, self.output, dry_run=True, **options))

    self.assertEqual(converted(self.source), ["a", "b"])
    self.assertEqual(converted(self.source, game=self.source), ["a", "b"])
    self.assertEqual(converted(self.source, everything=True), ["a", "b", "c", "d", "e"])
    self.assertEqual(converted(self.source / "textures" / "decals", game=self.source), ["a"])
    self.assertEqual(converted(self.source / "sprites", game=self.source), [])
    self.assertEqual(converted(self.source / "sprites"), [])

  def test_what_trenchbroom_may_load_is_left_alone(self):
    (self.source / "wall" / "a.mat").write_text("{\n\tmaterial a\n\tnormalmap wall/bumps\n\theightmap wall/a_height\n}\n")
    for name in "a", "a_norm", "a-autumn_norm", "a_spec", "bumps", "a_height", "a_tint", "a_glow", "a_luma", "a_fx", "norm", "spec_a":
      noise("RGB").save(self.source / "wall" / f"{name}.png")

    files = jxlfu.convert_directory(self.source, self.output, trenchbroom=True)
    self.assertEqual({f[0].stem: f[1] for f in files},
                     {"a_norm": "normalmaps", "a-autumn_norm": "normalmaps", "a_spec": "specularmaps"})
    self.assertEqual(sorted(p.stem for p in self.output.rglob("*.jxl")), ["a-autumn_norm", "a_norm", "a_spec"])

  def test_refusals(self):
    with self.assertRaises(jxlfu.JxlError):
      jxlfu.convert_directory(self.source, self.source)
    Image.new("I;16", (4, 4)).save(self.source / "a.png")
    with self.assertRaises(jxlfu.JxlError):
      jxlfu.convert_directory(self.source, self.output)


class ManifestTest(unittest.TestCase):

  def test_maps_that_name_a_converted_texture(self):
    with tempfile.TemporaryDirectory() as directory:
      game = Path(directory)
      (game / "textures").mkdir()
      for name in "a", "b":
        (game / "textures" / f"{name}.png").touch()
        with zipfile.ZipFile(game / f"map-{name}.pk3", "w") as pk3:
          pk3.writestr(f"maps/{name}.bsp", "")
          pk3.writestr(f"maps/{name}.mf", f"0 0 maps/{name}.bsp\n0 0 textures/{name}.png\n")

      self.assertEqual(jxlfu.find_game(game / "textures"), game.resolve())
      self.assertEqual(jxlfu.maps_to_package(game, [game / "textures" / "a.png"]), {"a": 1})
      self.assertEqual(check_manifests.missing(game), {})
      (game / "textures" / "a.png").rename(game / "textures" / "a.jxl")
      self.assertEqual(check_manifests.missing(game), {"a": ["textures/a.png"]})


if __name__ == "__main__":
  unittest.main()
