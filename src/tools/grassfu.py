#!/usr/bin/env python3
"""Make the grass misc_grass grows: its models from a pack of grass textures, and its density mask.

  pack   makes a crossed-quad model, a material and a grey texture for each texture set of a pack
         of grass cards, as Nobiax's Grass Pack #01 (CC0, https://opengameart.org/content/grass-pack-01)
         lays them out: grass_01/diffus.tga and so on, the alpha of each diffuse being the card's opacity.
  mask   makes a density mask of the fields, from a scenery map of roads (R), woods (G) and rivers (B),
         as overlayfu writes it. The scenery map has no channel of its own for fields, which are
         what is left once the roads, woods, rivers and villages (which overlayfu paints as road) are taken.

Each model is two quads crossed at right angles, standing on the origin, `--height` tall and as wide, in
the units of its file: metres, as aces's are. misc_grass scales each clump to the height its map gives. Both
windings are written, because the engine culls the back faces, and the normals point up, so that a card is
lit as the ground beside it is, whichever way it faces the sun.

The pack's tufts are dry and yellow, so `pack` makes them light grey, neutral in hue (`--brightness` is the
scale of the grey), keeping the alpha. misc_grass tints each clump by the colour of the ground
it stands on, so the grey is what that colour is multiplied into: green over a green field, straw over a
dry one. The grey's colour at the opaque edge pixels is spread under the transparent ones, so that mipmaps
do not leave dark halos.

It needs numpy, scipy and Pillow, as the other image tools do.
"""

import argparse
import sys
from pathlib import Path

import numpy as np

MODEL = "mapobjects/grass"
SETS = ("grass_01", "grass_02", "grass_03")


class GrassError(ValueError):
  pass


def load_image(path):
  try:
    from PIL import Image
  except ImportError:
    raise GrassError("reading images needs Pillow, which is not installed: pip install pillow") from None
  try:
    image = Image.open(path)
    image.load()
  except OSError as e:
    raise GrassError(f"cannot read {path}: {e}") from None
  return image


def grey(rgba, brightness):
  """Makes an RGBA image's colours neutral grey, of the tuft's own lights and darks, and returns it as floats from 0 to 1.

  The grey is each pixel's brightest channel, lifted by a gamma, which raises the dark foot of a tuft that the
  lighting will darken further, and scaled so that the opaque pixels would average `brightness`, and clipped at white, which the brightest tufts reach. The alpha is kept,
  and the grey of the nearest opaque pixel is spread under the transparent ones, which the card's own
  colour does not fill.
  """
  from scipy import ndimage

  alpha = rgba[..., 3]
  solid = alpha > 0.5

  lift = rgba[..., :3].max(axis=-1) ** 0.7
  if solid.any():
    lift = lift * brightness / max(lift[solid].mean(), 1e-6)
  lift = lift.clip(0.0, 1.0)

  if solid.any() and not solid.all():
    _, (iy, ix) = ndimage.distance_transform_edt(~solid, return_indices=True)
    lift = np.where(alpha > 0.02, lift, lift[iy, ix])

  return np.dstack([lift, lift, lift, alpha])


def card_obj(name, height):
  """The OBJ of two crossed quads `height` tall and as wide, with both windings, in OBJ's Y-up axes."""
  half = height / 2
  corners = [(-half, 0.0, 0.0), (half, 0.0, 0.0), (half, height, 0.0), (-half, height, 0.0),
             (0.0, 0.0, -half), (0.0, 0.0, half), (0.0, height, half), (0.0, height, -half)]
  lines = [f"# two crossed quads of Nobiax's Grass Pack #01, by grassfu.py: {height:g} tall and as wide"]
  lines += [f"vt {u:.6f} {v:.6f}" for u, v in ((0.0146, 0.0033), (0.9854, 0.0033), (0.9854, 0.9741), (0.0146, 0.9741))]
  lines += [f"v {x:.6f} {y:.6f} {z:.6f}" for x, y, z in corners]
  lines += ["vn 0.000000 1.000000 0.000000"]
  lines += [f"usemtl {name}"]
  for quad in (1, 5):
    a, b, c, d = quad, quad + 1, quad + 2, quad + 3
    lines += [f"f {a}/1/1 {b}/2/1 {c}/3/1", f"f {a}/1/1 {c}/3/1 {d}/4/1",
              f"f {a}/1/1 {c}/3/1 {b}/2/1", f"f {a}/1/1 {d}/4/1 {c}/3/1"]
  return "\n".join(lines) + "\n"


def card_material(name, alpha_test):
  return (f"{{\n\tdiffusemap {name}\n\troughness 1\n\thardness 0\n\tspecularity 0\n\tsurface \"alpha_test\"\n"
          f"\talpha_test {alpha_test:g}\n}}\n")


def pack(source, output, height, brightness, alpha_test):
  """Writes grass1, grass2 and grass3 under `output`, and returns their paths."""
  from PIL import Image

  written = []
  for n, name in enumerate(SETS, start=1):
    path = Path(source) / name / "diffus.tga"
    if not path.is_file():
      raise GrassError(f"{path} is not there: {source} is not the unpacked Grass Pack #01")

    rgba = np.asarray(load_image(path).convert("RGBA"), dtype=np.float64) / 255.0
    coloured = grey(rgba, brightness)

    directory = Path(output) / f"grass{n}"
    directory.mkdir(parents=True, exist_ok=True)

    material = f"{MODEL}/grass{n}/grass{n}"
    (directory / f"grass{n}.obj").write_text(card_obj(material, height))
    (directory / f"grass{n}.mat").write_text(card_material(material, alpha_test))
    Image.fromarray(np.rint(coloured * 255.0).astype(np.uint8), "RGBA").save(directory / f"grass{n}.png", optimize=True)
    written.append(directory)

  return written


def fields(scenery, margin):
  """The density of grass over a scenery map's extent, from 0 to 1: 1 in the fields, and 0 on the roads, in the
  villages, under the woods and in the rivers, and for `margin` pixels about them, softened at their edges.

  The green of the lone trees the scenery map holds between its woods is a few 255ths, which is not a wood.
  """
  from scipy import ndimage

  red, green, blue = scenery[..., 0], scenery[..., 1], scenery[..., 2]

  taken = np.maximum.reduce([np.clip(red * 2.0, 0.0, 1.0), np.clip(blue * 2.0, 0.0, 1.0),
                             np.clip((green - 0.05) * 2.5, 0.0, 1.0)])
  if margin > 0:
    taken = ndimage.maximum_filter(taken, size=2 * margin + 1)

  return (1.0 - ndimage.gaussian_filter(taken, 0.7)).clip(0.0, 1.0)


def mask(scenery_path, output, margin):
  from PIL import Image

  scenery = np.asarray(load_image(scenery_path).convert("RGB"), dtype=np.float64) / 255.0
  density = np.rint(fields(scenery, margin) * 255.0).astype(np.uint8)

  Image.fromarray(np.dstack([density] * 3), "RGB").save(output, optimize=True)
  return density


def main(argv=None):
  parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  commands = parser.add_subparsers(dest="command", required=True)

  p = commands.add_parser("pack", help="make grass models from an unpacked Grass Pack #01")
  p.add_argument("source", help="the unpacked pack, which holds grass_01/diffus.tga and so on")
  p.add_argument("output", help="the directory to write grass1, grass2 and grass3 in, models/mapobjects/grass")
  p.add_argument("--height", type=float, default=0.4, help="the models' height and width, in metres (default 0.4)")
  p.add_argument("--brightness", type=float, default=1.1, help="the grey the opaque pixels average before the top is clipped; they average 0.87 after (default 1.1)")
  p.add_argument("--alpha-test", type=float, default=0.4, help="the opacity below which the material discards (default 0.4)")

  m = commands.add_parser("mask", help="make a density mask of the fields from a scenery map")
  m.add_argument("scenery", help="the scenery map: roads R, woods G, rivers B")
  m.add_argument("output", help="the mask to write, grass in every channel")
  m.add_argument("--margin", type=int, default=1, help="the pixels kept clear about roads, woods and rivers (default 1)")

  args = parser.parse_args(argv)

  try:
    if args.command == "pack":
      for directory in pack(args.source, args.output, args.height, args.brightness, args.alpha_test):
        print(f"grassfu: wrote {directory}", file=sys.stderr)
    else:
      density = mask(args.scenery, args.output, args.margin)
      print(f"grassfu: wrote {args.output}, {(density > 127).mean():.0%} of it grass", file=sys.stderr)
  except GrassError as e:
    sys.exit(f"grassfu: {e}")


if __name__ == "__main__":
  main()
