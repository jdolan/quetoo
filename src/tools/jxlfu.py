#!/usr/bin/env python3
"""
jxlfu.py - convert a directory of textures to JPEG-XL

Usage:
    jxlfu.py [--dry-run] [--all | --trenchbroom] SOURCE OUTPUT

for example `jxlfu.py target/default/textures/quake ~/jxl/textures/quake`. Each .png, .jpg and .tga beneath SOURCE is
written to the same path beneath OUTPUT, as a .jxl. Nothing in SOURCE is changed: keep it, as the masters. The engine
takes a .png, a .jpg or a .tga of the same name before a .jxl, so OUTPUT must be another directory. With --dry-run
nothing is kept, and the sizes are those that the files would have.

Only the textures of materials are converted, which are those in a game's textures, models and players. The game saves
them as BC7 when they first load. It saves no sprite, sky, decal or picture, so one of those is decoded at every load,
which takes longer from a JPEG-XL: they are left out, unless --all is given.

With --trenchbroom, only what TrenchBroom never loads is converted. It can't read a .jxl, and mappers pick their textures from
the game's own directory, so a diffusemap there must stay a .png, a .jpg or a .tga. TrenchBroom passes over some names, which
Quetoo's GameConfig.cfg for it, in quetoo-data, excludes: *_norm, *_spec, *_glow, *_luma and *_fx. Of these only the first
two are converted, the normalmaps and the specularmaps. The others are pictures of a material's stages, which the game decodes at
every load. A file of any other name is left alone, even if a .mat names it as data, for a mapper may see it in the browser.

What a texture holds says how it is kept:

- a JPEG is repacked, with the same coefficients. One that holds data, as below, can be turned back into the same file,
  byte for byte: each is, and is compared. The game does so too, for the same pixels, and that takes it about twice as long
  as the JPEG alone did. A diffusemap or a specularmap leaves out what that needs, and the game decodes it at once, in less
  than half the JPEG's time. Its pixels are then libjxl's, a fraction of a step of 255 from the JPEG's on average, and only
  the master in SOURCE is the JPEG as it was. The few that come out more than a step away are kept as data is.
- a normalmap, with the height in its alpha, a heightmap, a tintmap or a detail map is data, and every pixel comes back
  as it was. Each is decoded again and compared, and there is no option to do otherwise. They are known by their
  suffixes, and by any .mat beneath SOURCE, or beneath --materials, that names one.
- any other diffusemap or specularmap loses a little of its color, about as much as the BC7 that it is drawn from does. Its
  alpha, coverage or gloss, is kept exactly, and so is the color beneath an alpha of 0.

A map's manifest names its textures with their extensions, so each map that names one of these must be packaged again in
the release that converts them. They are listed, from the map-*.pk3 of the game directory that holds SOURCE, or of
--game. check_manifests.py fails for as long as any is left.

It needs Pillow, and libjxl's `cjxl` and `djxl`: Homebrew's jpeg-xl, or a distribution's libjxl-tools.
"""

import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from check_manifests import manifests

DISTANCE = 0.5  # the loss of color, in Butteraugli's units: by RMS error, what BC7 loses of the same textures
EFFORT, FASTER = 5, 2  # of cjxl, for data: the slower settings save up to twice as much, and take several times as long to load
MAX_ERROR = 1.0  # the mean difference, in steps of 255, that is allowed between a repacked JPEG's pixels and the JPEG's own
KINDS = {"norm": "normalmaps", "height": "heightmaps", "tint": "tintmaps", "spec": "specularmaps"}
DATA = ("normalmaps", "heightmaps", "tintmaps", "detail maps")
NAMES_DATA = re.compile(r"^\s*(normalmap|heightmap|tintmap|detail)\s+\"?([^\s\"]+)", re.MULTILINE)
MATERIALS = ("textures", "models", "players")
PICTURES = ("sprites", "sky", "decals", "pics", "icons", "ui", "mapshots", "charts")
TRENCHBROOM = ("_norm", "_spec")  # the suffixes that TrenchBroom passes over, by its GameConfig.cfg, and that the game saves as BC7
EXTENSIONS = (".png", ".jpg", ".tga")  # in the order that the engine tries them


class JxlError(ValueError):
  pass


def named_data(directories):
  """The textures that the .mat files beneath `directories` name as data: what each is, by its file name without an extension."""
  names = {}
  for directory in directories:
    for mat in Path(directory).rglob("*.mat"):
      for keyword, name in NAMES_DATA.findall(mat.read_text(errors="replace")):
        stem = re.sub(r"\.(png|jpg|tga|jxl)$", "", name.lower()).rsplit("/", 1)[-1]
        names[stem] = "detail maps" if keyword == "detail" else keyword + "s"
  return names


def kind_of(path, names):
  """What the texture holds. Its suffix says, or else the .mat that names it; any other is a diffusemap."""
  stem = path.stem.lower()
  _, _, suffix = stem.rpartition("_")
  return KINDS.get(suffix) or names.get(stem, "diffusemaps")


def is_material(path):
  """Whether the texture is a material's, by the first directory of a game's that `path`, from the game's directory, is in."""
  return next((part in MATERIALS for part in path.parts[:-1] if part in MATERIALS + PICTURES), True)


def pixels(path):
  """The image as the engine reads it: 8 bit RGB or RGBA."""
  from PIL import Image
  Image.MAX_IMAGE_PIXELS = None
  with Image.open(path) as image:
    if image.mode.startswith(("I", "F")):
      raise JxlError(f"{path}: more than 8 bits a channel")
    alpha = image.mode in ("RGBA", "LA", "PA") or "transparency" in image.info
    return image.convert("RGBA" if alpha else "RGB")


def mean_error(a, b):
  """The mean difference of two images' colors, in steps of 255."""
  from PIL import ImageChops, ImageStat
  return sum(ImageStat.Stat(ImageChops.difference(a.convert("RGB"), b.convert("RGB"))).mean) / 3


def run(*command):
  result = subprocess.run([str(c) for c in command], capture_output=True, text=True)
  if result.returncode:
    raise JxlError(f"{command[0]} failed: {result.stderr.strip()}")


def convert(source, output, kind, dry_run=False):
  """Writes `source` as the JPEG-XL `output`, or only makes it, and returns its size."""
  if not dry_run:
    output.parent.mkdir(parents=True, exist_ok=True)

  with tempfile.TemporaryDirectory(dir=None if dry_run else output.parent) as directory:
    made, plain, back = (Path(directory) / name for name in ("made.jxl", "plain.png", "back.png"))

    if source.suffix.lower() == ".jpg":
      close = False
      if kind not in DATA:
        run("cjxl", source, made, "--lossless_jpeg=1", "--allow_jpeg_reconstruction=0")
        run("djxl", made, back)
        close = mean_error(pixels(back), pixels(source)) <= MAX_ERROR
      if not close:
        back = back.with_suffix(".jpg")
        run("cjxl", source, made, "--lossless_jpeg=1")
        run("djxl", made, back)
        if back.read_bytes() != source.read_bytes():
          raise JxlError(f"{source}: the JPEG did not come back as it was")
    else:
      # without the color profile or gamma that a .png may carry, which the engine does not read
      image = pixels(source)
      image.info.clear()
      image.save(plain, compress_level=1)
      if kind in DATA:
        run("cjxl", plain, made, "-d", "0", "-e", EFFORT, f"--faster_decoding={FASTER}")
        run("djxl", made, back)
        if pixels(back).convert("RGBA").tobytes() != image.convert("RGBA").tobytes():
          raise JxlError(f"{source}: the pixels did not come back as they were")
      else:
        run("cjxl", plain, made, "-d", DISTANCE, "-a", "0", "--keep_invisible=1", "-e", "7")

    size = made.stat().st_size
    if not dry_run:
      os.replace(made, output)
    return size


def convert_directory(source, output, materials=(), dry_run=False, game=None, everything=False, trenchbroom=False):
  """Converts the materials' textures beneath `source`, or with `everything` the pictures as well. `game` is the game directory
  that holds it. With `trenchbroom`, only what TrenchBroom never loads is converted. Returns each file, with its kind and the
  size of its JPEG-XL."""
  source, output = Path(source), Path(output)
  if output.resolve() == source.resolve():
    raise JxlError("OUTPUT must be another directory than SOURCE: the engine would go on loading the files there")

  names = named_data([source, *materials])
  textures = sorted((p for p in source.rglob("*") if p.suffix.lower() in EXTENSIONS),
                    key=lambda p: (EXTENSIONS.index(p.suffix.lower()), p))
  if not everything:
    root = Path(game).resolve() if game else None
    inside = root is not None and source.resolve().is_relative_to(root)
    base = source.resolve().relative_to(root) if inside else Path(source.resolve().name)
    pictures = {p for p in textures if not is_material(base / p.relative_to(source))}
    textures = [p for p in textures if p not in pictures]
    if pictures:
      print(f"Left out {len(pictures)} sprites, skies, decals and pictures, which are decoded at every load: see --all", file=sys.stderr)
  files, seen = [], {}
  for path in textures:
    made = (output / path.relative_to(source)).with_suffix(".jxl")
    if made in seen:
      print(f"Skipping {path}: the engine loads {seen[made].name}", file=sys.stderr)
      continue
    seen[made] = path
    if trenchbroom and not path.stem.lower().endswith(TRENCHBROOM):
      continue
    files.append((path, made, kind_of(path, names)))

  with ThreadPoolExecutor(os.cpu_count()) as pool:
    sizes = list(pool.map(lambda f: convert(*f, dry_run), files))
  return [(path, kind, size) for (path, _, kind), size in zip(files, sizes)]


def find_game(source):
  """The game directory that holds `source`: the nearest above it with a map-*.pk3, or None."""
  return next((d for d in Path(source).resolve().parents if any(d.glob("map-*.pk3"))), None)


def maps_to_package(game, files):
  """The maps of the directory `game` that name any of the files, each with how many."""
  game = Path(game).resolve()
  converted = {p.resolve().relative_to(game).as_posix() for p in files if p.resolve().is_relative_to(game)}
  counts = {name: len(converted.intersection(paths)) for name, paths in manifests(game).items()}
  return {name: count for name, count in counts.items() if count}


def main():
  parser = argparse.ArgumentParser(description="Convert a directory of textures to JPEG-XL.")
  parser.add_argument("source", help="the directory of textures, which is not changed")
  parser.add_argument("output", help="the directory for the .jxl files, made if need be")
  parser.add_argument("--dry-run", action="store_true", help="make each file to check and to measure it, and keep none")
  which = parser.add_mutually_exclusive_group()
  which.add_argument("--all", action="store_true", help="convert sprites, skies, decals and pictures as well, which then take longer at every load")
  which.add_argument("--trenchbroom", action="store_true", help="convert normalmaps and specularmaps alone, by their suffixes, which TrenchBroom never loads")
  parser.add_argument("--materials", action="append", default=[], metavar="DIR", help="more .mat files that say which textures are data")
  parser.add_argument("--game", metavar="DIR", help="the game directory whose maps to look through, instead of the one that holds SOURCE")
  args = parser.parse_args()

  for tool in ("cjxl", "djxl"):
    if not shutil.which(tool):
      sys.exit(f"jxlfu: no {tool}: install Homebrew's jpeg-xl, or your distribution's libjxl-tools")

  game = args.game or find_game(args.source)
  try:
    files = convert_directory(args.source, args.output, args.materials, args.dry_run, game, args.all, args.trenchbroom)
  except (JxlError, OSError) as error:
    sys.exit(f"jxlfu: {error}")

  for kind in ("diffusemaps", "specularmaps", *DATA):
    for jpeg in False, True:
      some = [(p.stat().st_size, size) for p, k, size in files if k == kind and (p.suffix.lower() == ".jpg") == jpeg]
      if some:
        before, after = (sum(s) / 1e6 for s in zip(*some))
        kept = "each turned back into the same JPEG, byte for byte" if jpeg and kind in DATA else \
          f"the same coefficients, and pixels within {MAX_ERROR:g} of 255 on average" if jpeg else \
          "each pixel compared, and the same" if kind in DATA else f"color at distance {DISTANCE}, and alpha exact"
        print(f"{len(some):5} {kind}, {'JPEG' if jpeg else 'PNG or TGA'}: {before:.1f} MB to {after:.1f} MB ({kept})")

  if game:
    for name, count in maps_to_package(game, [f[0] for f in files]).items():
      print(f"Package {name} again: it names {count} of these")
  else:
    print("No map-*.pk3 above SOURCE: give --game to list the maps to package again")

  if args.dry_run:
    print("Nothing was written")
  return 0


if __name__ == "__main__":
  raise SystemExit(main())
