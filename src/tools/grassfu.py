#!/usr/bin/env python3
"""Make the grass misc_grass grows: its models from a pack of grass textures, and its density mask.

  pack   makes a crossed-quad model, a material and a recoloured texture for each texture set of a pack
         of grass cards, as Nobiax's Grass Pack #01 (CC0, https://opengameart.org/content/grass-pack-01)
         lays them out: grass_01/diffus.tga and so on, the alpha of each diffuse being the card's opacity.
  mask   makes a density mask of the fields, from a scenery map of roads (R), woods (G) and rivers (B),
         as overlayfu writes it. The scenery map has no channel of its own for fields, which are
         what is left once the roads, woods, rivers and villages (which overlayfu paints as road) are taken.

Each model is two quads crossed at right angles, standing on the origin, `--height` tall and as wide, in
the units of its file: metres, as aces's are. misc_grass scales each clump to the height its map gives. Both
windings are written, because the engine culls the back faces, and the normals point up, so that a card is
lit as the ground beside it is, whichever way it faces the sun.

The pack's tufts are dry and yellow, so `pack` turns their hue toward green (`--hue`, the degrees it is
turned), and takes up their saturation and brightness (with a gamma that lifts the dark feet), keeping the alpha. The colour of the opaque edge
pixels is spread under the transparent ones, so that mipmaps do not leave dark halos.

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


def recolour(rgba, hue, saturation, value):
  """Turns the hue of an RGBA image's colours by `hue` degrees and scales its saturation and value, keeping the alpha.

  Returns an image the same shape, as floats from 0 to 1. The colour under transparent pixels is not
  the card's own, so it is spread from the nearest opaque pixel.
  """
  from scipy import ndimage

  rgb = rgba[..., :3]
  alpha = rgba[..., 3]

  r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
  high = np.maximum(np.maximum(r, g), b)
  low = np.minimum(np.minimum(r, g), b)
  chroma = high - low

  h = np.zeros_like(high)
  nonzero = chroma > 1e-6
  safe = np.where(nonzero, chroma, 1.0)
  h = np.where(high == r, ((g - b) / safe) % 6.0, h)
  h = np.where(high == g, (b - r) / safe + 2.0, h)
  h = np.where(high == b, (r - g) / safe + 4.0, h)
  h = np.where(nonzero, h / 6.0, 0.0)

  s = np.where(high > 1e-6, chroma / np.where(high > 1e-6, high, 1.0), 0.0)
  v = high

  h = (h + hue / 360.0) % 1.0
  s = np.clip(s * saturation, 0.0, 1.0)
  # a gamma lifts the dark foot of a tuft, which the lighting will darken further
  v = np.clip(v ** 0.7 * value, 0.0, 1.0)

  # back to RGB
  i = np.floor(h * 6.0).astype(int) % 6
  f = h * 6.0 - np.floor(h * 6.0)
  p, q, t = v * (1.0 - s), v * (1.0 - s * f), v * (1.0 - s * (1.0 - f))
  out = np.empty_like(rgb)
  for k, (cr, cg, cb) in enumerate(((v, t, p), (q, v, p), (p, v, t), (p, q, v), (t, p, v), (v, p, q))):
    pick = i == k
    out[..., 0] = np.where(pick, cr, out[..., 0])
    out[..., 1] = np.where(pick, cg, out[..., 1])
    out[..., 2] = np.where(pick, cb, out[..., 2])

  # spread the opaque colour under the transparent pixels
  solid = alpha > 0.5
  if solid.any() and not solid.all():
    _, (iy, ix) = ndimage.distance_transform_edt(~solid, return_indices=True)
    spread = out[iy, ix]
    out = np.where((alpha > 0.02)[..., None], out, spread)

  return np.dstack([out.clip(0.0, 1.0), alpha])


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


def pack(source, output, height, hue, saturation, value, alpha_test):
  """Writes grass1, grass2 and grass3 under `output`, and returns their paths."""
  from PIL import Image

  written = []
  for n, name in enumerate(SETS, start=1):
    path = Path(source) / name / "diffus.tga"
    if not path.is_file():
      raise GrassError(f"{path} is not there: {source} is not the unpacked Grass Pack #01")

    rgba = np.asarray(load_image(path).convert("RGBA"), dtype=np.float64) / 255.0
    coloured = recolour(rgba, hue, saturation, value)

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
  p.add_argument("--hue", type=float, default=38.0, help="the degrees the colours' hue is turned toward green (default 38)")
  p.add_argument("--saturation", type=float, default=1.15, help="the multiple of the colours' saturation (default 1.15)")
  p.add_argument("--value", type=float, default=1.1, help="the multiple of the colours' brightness, after a gamma of 0.7 (default 1.1)")
  p.add_argument("--alpha-test", type=float, default=0.4, help="the opacity below which the material discards (default 0.4)")

  m = commands.add_parser("mask", help="make a density mask of the fields from a scenery map")
  m.add_argument("scenery", help="the scenery map: roads R, woods G, rivers B")
  m.add_argument("output", help="the mask to write, grass in every channel")
  m.add_argument("--margin", type=int, default=1, help="the pixels kept clear about roads, woods and rivers (default 1)")

  args = parser.parse_args(argv)

  try:
    if args.command == "pack":
      for directory in pack(args.source, args.output, args.height, args.hue, args.saturation, args.value,
                            args.alpha_test):
        print(f"grassfu: wrote {directory}", file=sys.stderr)
    else:
      density = mask(args.scenery, args.output, args.margin)
      print(f"grassfu: wrote {args.output}, {(density > 127).mean():.0%} of it grass", file=sys.stderr)
  except GrassError as e:
    sys.exit(f"grassfu: {e}")


if __name__ == "__main__":
  main()
