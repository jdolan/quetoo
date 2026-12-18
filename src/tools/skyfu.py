#!/usr/bin/env python3
"""Compose Quetoo sky cubemap cross images from six face images, or paint a sky's sun out of it.

  skyfu --template sky/template.jpg --output sky/sky4.jpg --bk bk.png ...
  skyfu erase-sun --input sky/miramar.jpg --output aces/sky/miramar.jpg
"""

import argparse
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter


# Quetoo's cubemap cross layout in a 4x3 grid.
CELL_MAP = {
  "lf": (0, 1),
  "rt": (2, 1),
  "ft": (3, 1),
  "bk": (1, 1),
  "up": (1, 0),
  "dn": (1, 2),
}


def compose_sky(template: Path, output: Path, faces: dict[str, Path], quality: int) -> None:
  base = Image.open(template).convert("RGB")

  face_size = base.width // 4
  if base.height != face_size * 3:
    raise ValueError(f"Template must be 4x3 cubemap cross, got {base.width}x{base.height}")

  for key, src in faces.items():
    image = Image.open(src).convert("RGB")
    if image.size != (face_size, face_size):
      image = image.resize((face_size, face_size), Image.Resampling.LANCZOS)
    cx, cy = CELL_MAP[key]
    base.paste(image, (cx * face_size, cy * face_size))

  save_sky(base, output, quality)


def save_sky(image: Image.Image, output: Path, quality: int) -> None:
  output.parent.mkdir(parents=True, exist_ok=True)
  save_kwargs = {"optimize": True}
  if output.suffix.lower() in {".jpg", ".jpeg"}:
    save_kwargs["quality"] = quality
  image.save(output, **save_kwargs)


def find_sun(cross: np.ndarray, face_size: int) -> tuple[str, int, int]:
  """Returns the face that a painted sun is on, and its centre on that face: the brightest point of
  the faces once blurred, so that a sun's broad glare outshines a cloud's white edge."""
  best = None
  for key, (cx, cy) in CELL_MAP.items():
    face = cross[cy * face_size:(cy + 1) * face_size, cx * face_size:(cx + 1) * face_size]
    luminance = Image.fromarray(face.mean(axis=2).astype(np.uint8))
    blurred = np.asarray(luminance.filter(ImageFilter.GaussianBlur(face_size / 64)), dtype=np.float64)
    y, x = np.unravel_index(np.argmax(blurred), blurred.shape)
    if best is None or blurred[y, x] > best[0]:
      best = (blurred[y, x], key, int(x), int(y))
  return best[1], best[2], best[3]


def erase_sun(source: Path, output: Path, radius: float, quality: int) -> tuple[str, int, int]:
  """Paints a sky's sun, and the glare about it, out of its cubemap cross. The sky about it, in a ring
  from the radius to twice it, is fitted with a smooth surface, robustly, so that a cloud in the ring
  does not pull it; and the surface is blended in over the sun, within the radius. The radius is a
  fraction of a face's size."""
  cross = np.asarray(Image.open(source).convert("RGB"), dtype=np.float64)
  face_size = cross.shape[1] // 4
  if cross.shape[0] != face_size * 3:
    raise ValueError(f"The sky must be a 4x3 cubemap cross, got {cross.shape[1]}x{cross.shape[0]}")

  key, sx, sy = find_sun(cross, face_size)
  cx, cy = CELL_MAP[key]
  face = cross[cy * face_size:(cy + 1) * face_size, cx * face_size:(cx + 1) * face_size].copy()

  r = radius * face_size
  yy, xx = np.mgrid[0:face_size, 0:face_size]
  distance = np.hypot(xx - sx, yy - sy)

  # the sky's surface about the sun: a quadratic in x and y, for each channel
  u, v = (xx - sx) / r, (yy - sy) / r
  basis = np.stack([np.ones_like(u), u, v, u * u, u * v, v * v], axis=-1)
  ring = (distance >= r) & (distance <= 2 * r)
  fitted = np.zeros_like(face)
  for c in range(3):
    keep = ring.copy()
    for _ in range(4):
      coefficients, *_ = np.linalg.lstsq(basis[keep], face[..., c][keep], rcond=None)
      residual = basis @ coefficients - face[..., c]
      keep = ring & (np.abs(residual) < 2.5 * max(residual[keep].std(), 1.))
    fitted[..., c] = basis @ coefficients

  # blended in fully over the sun and its glare, and out to nothing at the radius
  t = np.clip((r - distance) / (.3 * r), 0., 1.)
  weight = (t * t * (3. - 2. * t))[..., None]
  face = face * (1. - weight) + fitted * weight

  result = cross.copy()
  result[cy * face_size:(cy + 1) * face_size, cx * face_size:(cx + 1) * face_size] = face
  save_sky(Image.fromarray(np.clip(result + .5, 0, 255).astype(np.uint8)), output, quality)

  return key, sx, sy


def parse_erase_sun_args(argv: list[str]) -> argparse.Namespace:
  parser = argparse.ArgumentParser(prog="skyfu erase-sun", description=erase_sun.__doc__)
  parser.add_argument("--input", required=True, help="The sky's cubemap cross (e.g. sky/miramar.jpg)")
  parser.add_argument("--output", required=True, help="The sky without its sun (e.g. aces/sky/miramar.jpg)")
  parser.add_argument("--radius", type=float, default=.18, help="The radius of the sun's glare, as a fraction of a face's size (default: 0.18)")
  parser.add_argument("--quality", type=int, default=95, help="JPEG quality for .jpg output (default: 95)")
  return parser.parse_args(argv)


def parse_args() -> argparse.Namespace:
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument("--template", required=True, help="Template cross image path (e.g. sky/template.jpg)")
  parser.add_argument("--output", required=True, help="Output sky image path (e.g. sky/sky4.jpg)")
  parser.add_argument("--bk", required=True, help="Back face image")
  parser.add_argument("--up", required=True, help="Up face image")
  parser.add_argument("--dn", required=True, help="Down face image")
  parser.add_argument("--ft", required=True, help="Front face image")
  parser.add_argument("--lf", required=True, help="Left face image")
  parser.add_argument("--rt", required=True, help="Right face image")
  parser.add_argument("--quality", type=int, default=95, help="JPEG quality for .jpg output (default: 95)")
  return parser.parse_args()


def main() -> int:
  if len(sys.argv) > 1 and sys.argv[1] == "erase-sun":
    args = parse_erase_sun_args(sys.argv[2:])
    source, output = Path(args.input).expanduser(), Path(args.output).expanduser()
    if not source.is_file():
      raise FileNotFoundError(f"--input not found: {source}")
    key, x, y = erase_sun(source, output, args.radius, quality=max(1, min(100, args.quality)))
    print(f"Erased the sun at ({x}, {y}) on the {key} face, and wrote {output}")
    return 0

  args = parse_args()

  faces = {
    "bk": Path(args.bk).expanduser(),
    "up": Path(args.up).expanduser(),
    "dn": Path(args.dn).expanduser(),
    "ft": Path(args.ft).expanduser(),
    "lf": Path(args.lf).expanduser(),
    "rt": Path(args.rt).expanduser(),
  }

  for key, path in faces.items():
    if not path.is_file():
      raise FileNotFoundError(f"--{key} not found: {path}")

  template = Path(args.template).expanduser()
  if not template.is_file():
    raise FileNotFoundError(f"--template not found: {template}")

  output = Path(args.output).expanduser()
  compose_sky(template, output, faces, quality=max(1, min(100, args.quality)))

  print(f"Wrote {output}")
  return 0


if __name__ == "__main__":
  raise SystemExit(main())

