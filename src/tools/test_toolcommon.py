"""Tests for toolcommon and the pipe's helpers in mapfile: what the city tools share."""

import argparse
import contextlib
import io
import random
import tempfile
import unittest
from pathlib import Path

try:
  import numpy as np
  from PIL import Image
  import skimage  # noqa: F401
  import terracefu
except ImportError:
  terracefu = None

import mapfile
import toolcommon


class ToolError(ValueError):
  pass


@unittest.skipUnless(terracefu, "the city tools need numpy, Pillow and scikit-image")
class OpenImageTest(unittest.TestCase):

  def test_an_image_larger_than_pillows_limit_is_read(self):
    # a survey of 16384 pixels square is past the 179 million that Pillow refuses, so lower the limit instead of making one
    self.addCleanup(setattr, Image, "MAX_IMAGE_PIXELS", Image.MAX_IMAGE_PIXELS)
    with tempfile.TemporaryDirectory() as directory:
      path = Path(directory) / "big.png"
      Image.fromarray(np.zeros((16, 16), np.uint8)).save(path)
      Image.MAX_IMAGE_PIXELS = 100  # 256 pixels are more than twice that
      with self.assertRaises(Image.DecompressionBombError):
        Image.open(path)
      image = toolcommon.open_image(str(path), ToolError)
    self.assertEqual(image.size, (16, 16))

  def test_an_image_that_cannot_be_read_is_the_tools_own_error(self):
    with tempfile.TemporaryDirectory() as directory:
      path = Path(directory) / "broken.png"
      path.write_bytes(b"not an image")
      with self.assertRaises(ToolError) as caught:
        toolcommon.open_image(str(path), ToolError, "survey")
    self.assertIn("cannot read survey", str(caught.exception))


@unittest.skipUnless(terracefu, "the city tools need numpy, Pillow and scikit-image")
class CityImagesTest(unittest.TestCase):

  def test_the_city_images_are_read_as_bytes_and_a_mask(self):
    with tempfile.TemporaryDirectory() as directory:
      terrain, city = Path(directory) / "terrain.png", Path(directory) / "city.png"
      Image.fromarray(np.full((4, 6, 3), (255, 128, 0), np.uint8)).save(terrain)
      mask = np.zeros((4, 6), np.uint8)
      mask[1:3, 2:5] = 255
      mask[0, 0], mask[0, 1] = 127, 128
      Image.fromarray(mask).save(city)
      rgb, inside = toolcommon.load_city_images(str(terrain), str(city), ToolError)
    self.assertEqual(rgb.shape, (4, 6, 3))
    self.assertEqual(rgb.dtype, np.uint8)
    self.assertEqual(tuple(rgb[0, 0]), (255, 128, 0))
    self.assertEqual(inside.dtype, bool)
    self.assertTrue(inside[1:3, 2:5].all())
    self.assertFalse(inside[0, 0], "127 is not white")
    self.assertTrue(inside[0, 1], "128 is")

  def test_a_city_image_that_is_not_there_is_the_tools_own_error(self):
    with tempfile.TemporaryDirectory() as directory:
      with self.assertRaises(ToolError) as caught:
        toolcommon.load_city_images(str(Path(directory) / "nowhere.png"), str(Path(directory) / "city.png"), ToolError)
    self.assertIn("terrain map", str(caught.exception))
    self.assertIn("nowhere.png", str(caught.exception))

  def test_the_city_arguments_are_optional_unless_the_tool_requires_them(self):
    p = argparse.ArgumentParser()
    toolcommon.add_city_arguments(p)
    args = p.parse_args([])
    self.assertEqual((args.terrain, args.city), (None, None))
    p = argparse.ArgumentParser()
    toolcommon.add_city_arguments(p, required=True)
    with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
      p.parse_args([])
    p = argparse.ArgumentParser()
    toolcommon.add_city_arguments(p, terrain_note=", which bound the blocks")
    self.assertIn("which bound the blocks", p.format_help())

  def test_the_pipe_arguments_are_both_optional(self):
    p = argparse.ArgumentParser()
    mapfile.add_pipe_arguments(p)
    args = p.parse_args([])
    self.assertEqual((args.input, args.output), (None, None))
    args = p.parse_args(["-i", "a.map", "-o", "b.map"])
    self.assertEqual((args.input, args.output), ("a.map", "b.map"))

  def test_an_empty_input_is_the_tools_own_error(self):
    with tempfile.TemporaryDirectory() as directory:
      empty = Path(directory) / "empty.map"
      empty.write_text("")
      with self.assertRaises(ToolError) as caught:
        mapfile.read_piped_map(str(empty), ToolError)
    self.assertIn("empty.map holds no map", str(caught.exception))


@unittest.skipUnless(terracefu, "the city tools need numpy, Pillow and scikit-image")
class WriteTextureTest(unittest.TestCase):

  def test_a_texture_is_written_for_summer_and_winter_with_normal_maps_and_specular_maps_if_it_shines(self):
    colour = np.full((8, 8, 3), 100.0, np.float32)
    height = np.zeros((8, 8), np.float32)
    height[:, 4:] = 0.1
    snow = np.full((8, 8), 0.5, np.float32)
    shine = np.zeros((8, 8, 2), np.float32)
    shine[..., 0], shine[..., 1] = 0.5, 0.25
    with tempfile.TemporaryDirectory() as directory:
      path = Path(directory)

      def names():
        return sorted(p.name for p in path.iterdir())

      toolcommon.write_texture(str(path / "wall.jpg"), colour, height, snow, 2.0)
      self.assertEqual(names(), ["wall-winter.jpg", "wall-winter_norm.jpg", "wall.jpg", "wall_norm.jpg"])
      toolcommon.write_texture(str(path / "wall.jpg"), colour, height, snow, 2.0, shine)
      self.assertEqual(names(), ["wall-winter.jpg", "wall-winter_norm.jpg", "wall-winter_spec.png", "wall.jpg",
                                 "wall_norm.jpg", "wall_spec.png"])
      with Image.open(path / "wall_spec.png") as image:
        self.assertEqual(image.mode, "RGBA")
        self.assertEqual((image.getpixel((0, 0))[0], image.getpixel((0, 0))[3]), (167, 64),
                         "how much it reflects in its colour, 128 by the 1.31 that the engine makes up for, and how sharply in its alpha")
      with Image.open(path / "wall-winter_spec.png") as image:
        self.assertEqual(image.getpixel((0, 0))[0], 92, "snow dulls what it covers")
      with Image.open(path / "wall-winter.jpg") as winter, Image.open(path / "wall.jpg") as summer:
        self.assertGreater(winter.getpixel((0, 0))[0], summer.getpixel((0, 0))[0], "snow whitens it")


class FreeGrid:
  """A grid that every place is free on."""

  def clear(self, start, along, away, long, depth):
    return True


class FullGrid:
  """One that no place is."""

  def clear(self, start, along, away, long, depth):
    return False


@unittest.skipUnless(terracefu, "the city tools need numpy, Pillow and scikit-image")
class StreetSitesTest(unittest.TestCase):

  def walk(self, grid, segments, seed=5):
    rng = random.Random(seed)
    return list(terracefu.street_sites(grid, segments, rng, setbacks=(4, 8), shortest=8.0, miss=4,
                                       draw=lambda: rng.uniform(10, 20),
                                       sizes=lambda wish: [(wish, 9.0, "long"), (wish / 2, 9.0, "short"), (8.0, 9.0, "least")],
                                       gap=lambda: 3))

  def test_the_terraces_stand_on_both_sides_end_to_end_with_their_gaps_between(self):
    sites = self.walk(FreeGrid(), [((0.0, 0.0), (100.0, 0.0))])
    self.assertEqual({s[3] for s in sites}, {1, -1}, "both sides")
    for side in (1, -1):
      mine = [s for s in sites if s[3] == side]
      self.assertGreater(len(mine), 3)
      self.assertEqual(mine[0][0][1], 4 * side, "at the nearest setback, on its own side of the street")
      for a, b in zip(mine, mine[1:]):
        self.assertAlmostEqual(b[0][0] - a[0][0], a[4] + 3, msg="a terrace's length and a gap on")
        self.assertEqual(a[2], (0.0, side), "away from the street")
    self.assertTrue(all(s[0][0] + s[4] <= 104 for s in sites), "none runs past the street's end by more than 4")

  def test_the_longest_street_is_walked_first(self):
    sites = self.walk(FreeGrid(), [((0.0, 0.0), (30.0, 0.0)), ((0.0, 50.0), (200.0, 50.0))])
    self.assertEqual(abs(sites[0][0][1] - 50.0), 4, "at the longer street's nearest setback")

  def test_a_street_where_nothing_fits_yields_nothing_and_ends(self):
    self.assertEqual(self.walk(FullGrid(), [((0.0, 0.0), (100.0, 0.0))]), [])


if __name__ == "__main__":
  unittest.main()
