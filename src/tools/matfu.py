#!/usr/bin/env python3
"""
Mat-fu: comprehensive GUI tool for authoring Quetoo per-pixel material
assets (diffuse, normalmap+heightmap, specularmap).

Run with:
    python matfu.py                             # current dir, no args
    python matfu.py /path/to/normalmap.png
    python matfu.py --directory /path/to/textures/

File conventions
----------------
    <base>.jpg                    diffuse map (sRGB)
    <base>_norm.png               normalmap RGB + heightmap in alpha
    <base>_spec.jpg               specularmap (greyscale stored as RGB)

The diffuse map is read-only in this tool. The normalmap+heightmap is saved
as a single RGBA PNG. The specularmap is saved as JPG.
"""

import concurrent.futures
import json
import re
import sys
from pathlib import Path

import cv2
import numpy as np
from PIL import Image, ImageTk
import tkinter as tk
from tkinter import ttk, filedialog, messagebox


# ---------------------------------------------------------------------------
# File-naming conventions
# ---------------------------------------------------------------------------

NORMAL_SUFFIX = "_norm"
SPEC_SUFFIX = "_spec"
DIFFUSE_EXTS = (".jpg", ".jpeg", ".png", ".tga")
NORMAL_EXT = ".png"
SPEC_EXT = ".jpg"

THUMB_SIZE = 96
TILE_SIZE = 256

PRESET_FILENAME = ".mat-fu.json"

# Quetoo's renderer uses Quake's V-down texture coordinates, which makes the
# per-vertex bitangent point in the image-down direction. As a result the
# engine expects normalmaps where G encodes "+Y = image-down" -- i.e. the
# DirectX convention. The whole pipeline works in this convention: a source
# map is brought to it (to_engine_normal), the Sobel generators make it, and
# Frankot-Chellappa integrates it (q = -G/B is dh/drow), so a processed map is
# saved in it as it stands.
ENGINE_NORMAL_CONVENTION = "DirectX"


def _is_normal_map(path: Path) -> bool:
  return path.stem.lower().endswith(NORMAL_SUFFIX)


def _is_spec_map(path: Path) -> bool:
  return path.stem.lower().endswith(SPEC_SUFFIX)


def _strip_suffix(stem: str, suffix: str) -> str | None:
  if stem.lower().endswith(suffix):
    return stem[: len(stem) - len(suffix)]
  return None


def _base_of(path: Path) -> str:
  """Strip any known suffix (_norm, _spec) from the filename stem."""

  stem = path.stem
  for suf in (NORMAL_SUFFIX, SPEC_SUFFIX):
    base = _strip_suffix(stem, suf)
    if base is not None:
      return base
  return stem


def _find_diffuse(parent: Path, base: str) -> Path | None:
  for ext in DIFFUSE_EXTS:
    candidate = parent / (base + ext)
    if candidate.is_file() and not _is_normal_map(candidate) \
            and not _is_spec_map(candidate):
      return candidate
  return None


def _find_normal(parent: Path, base: str) -> Path | None:
  candidate = parent / (base + NORMAL_SUFFIX + NORMAL_EXT)
  return candidate if candidate.is_file() else None


def _find_spec(parent: Path, base: str) -> Path | None:
  candidate = parent / (base + SPEC_SUFFIX + SPEC_EXT)
  return candidate if candidate.is_file() else None


# ---------------------------------------------------------------------------
# .mat file resolution
# ---------------------------------------------------------------------------

# Quetoo materials are described by `<base>.mat` files that may redirect the
# normalmap/specularmap to a different path entirely (often shared across a
# variant family). Format is a brace-delimited block of `key value` lines:
#
#   {
#     diffusemap quake/adoor03_3
#     normalmap quake/adoor03_norm
#     specularmap quake/adoor03_spec
#   }
#
# Values are paths relative to the textures root (the parent directory named
# `textures`), without an extension.

_MAT_KEYS = ("diffusemap", "normalmap", "specularmap", "heightmap", "tintmap")
_MAT_RESOLVE_EXTS = {
  "diffusemap":  DIFFUSE_EXTS,
  "normalmap":   (NORMAL_EXT, ".tga", ".jpg"),
  "specularmap": (SPEC_EXT, ".png", ".tga"),
  "heightmap":   (".png", ".tga", ".jpg"),
  "tintmap":     (".png", ".tga", ".jpg"),
}


def _textures_root(start: Path) -> Path | None:
  """Walk up from `start` looking for an ancestor directory named `textures`."""
  for d in [start, *start.parents]:
    if d.name == "textures":
      return d
  return None


def _parse_mat(mat_path: Path) -> dict[str, str]:
  """Return {key: rel_path} for the keys we know about. Tolerant of comments
  and whitespace; ignores nested stages."""
  out: dict[str, str] = {}
  try:
    text = mat_path.read_text(errors="replace")
  except Exception:
    return out
  # Strip // line and /* */ block comments
  text = re.sub(r"/\*.*?\*/", " ", text, flags=re.DOTALL)
  text = re.sub(r"//[^\n]*", " ", text)
  # Tokenize on whitespace and braces
  tokens = re.findall(r"\{|\}|[^\s{}]+", text)
  depth = 0
  i = 0
  while i < len(tokens):
    tok = tokens[i]
    if tok == "{":
      depth += 1
    elif tok == "}":
      depth -= 1
    elif depth == 1 and tok in _MAT_KEYS and i + 1 < len(tokens):
      val = tokens[i + 1]
      if val not in ("{", "}"):
        out.setdefault(tok, val)
        i += 1
    i += 1
  return out


def _resolve_mat_value(textures_root: Path, rel: str, key: str) -> Path | None:
  """Resolve a .mat path value (e.g. 'quake/adoor03_norm') to an actual file.
  Mirrors Material_ResolveSuffixedAsset: try the engine's canonical suffix (_norm
  for normalmap, _spec for specularmap) first, then the literal name."""
  exts = _MAT_RESOLVE_EXTS.get(key, (".png", ".tga", ".jpg"))
  candidates: list[str] = []
  if key == "normalmap" and not rel.endswith(NORMAL_SUFFIX):
    candidates.append(rel + NORMAL_SUFFIX)
  if key == "specularmap" and not rel.endswith(SPEC_SUFFIX):
    candidates.append(rel + SPEC_SUFFIX)
  candidates.append(rel)
  for cand in candidates:
    for ext in exts:
      p = textures_root / (cand + ext)
      if p.is_file():
        return p
  return None


def _resolve_mat_assets(parent: Path, base: str) -> dict[str, Path]:
  """If `<parent>/<base>.mat` exists, parse it and resolve normalmap/
  specularmap (and diffusemap, for completeness) to concrete paths.
  Returns an empty dict if there's no .mat or no textures root."""
  mat_path = parent / (base + ".mat")
  if not mat_path.is_file():
    return {}
  root = _textures_root(parent)
  if root is None:
    return {}
  parsed = _parse_mat(mat_path)
  resolved: dict[str, Path] = {}
  for key, rel in parsed.items():
    p = _resolve_mat_value(root, rel, key)
    if p is not None:
      resolved[key] = p
  return resolved


# ---------------------------------------------------------------------------
# Image processing
# ---------------------------------------------------------------------------

def _to_luminance(rgb: np.ndarray) -> np.ndarray:
  """Convert uint8 HxWx3 RGB to float32 HxW luminance in [0, 1]."""

  return (np.dot(rgb[:, :, :3].astype(np.float32),
                 [0.2126, 0.7152, 0.0722]) / 255.0)


def _normalize(arr: np.ndarray) -> np.ndarray:
  """Linearly rescale a float array into [0, 1]."""

  lo, hi = float(arr.min()), float(arr.max())
  if hi - lo < 1e-6:
    return np.full_like(arr, 0.5, dtype=np.float32)
  return ((arr - lo) / (hi - lo)).astype(np.float32)


def _mirror_tile(a: np.ndarray, flip_x: bool = False, flip_y: bool = False) -> np.ndarray:
  """The array laid out in a 2 x 2 block of its mirror images, so that a Fourier transform of the block,
  which wraps, sees each edge meet itself and not the opposite edge. A gradient's component along a
  mirrored axis changes sign in the mirror (`flip_x`, `flip_y`)."""
  sx = -1.0 if flip_x else 1.0
  sy = -1.0 if flip_y else 1.0
  return np.block([[a, sx * a[:, ::-1]], [sy * a[::-1], sx * sy * a[::-1, ::-1]]])


def split_bands(img: np.ndarray, cutoff: float,
                low_gain: float, high_gain: float, tiling: bool = True) -> np.ndarray:
  """Frequency-band split with adjustable gains.

  Splits img into a low-frequency band (below cutoff) and a high-frequency
  band (above cutoff), scales each by its gain, and recombines.

  Parameters
  ----------
  img : float32 HxW
  cutoff : 0..1, normalized frequency where 1.0 is Nyquist.
           Smaller values keep less low-band detail in the "low" portion.
  low_gain : multiplier on the low-frequency band
  high_gain : multiplier on the high-frequency band

  Returns
  -------
  float32 HxW reconstructed image (not clipped, not renormalized).

  `tiling` says that the image tiles, so that its edges neighbour the opposite edges, as the
  Fourier transform takes them. Off, the image is split as the top left of its mirror images, so
  that nothing is taken from the opposite edge.
  """

  if abs(low_gain - 1.0) < 1e-3 and abs(high_gain - 1.0) < 1e-3:
    return img.astype(np.float32)

  if not tiling:
    h, w = img.shape
    return split_bands(_mirror_tile(img.astype(np.float32)), cutoff, low_gain, high_gain)[:h, :w]

  h, w = img.shape
  F = np.fft.fft2(img.astype(np.float32))

  u = np.fft.fftfreq(w) * 2.0
  v = np.fft.fftfreq(h) * 2.0
  uu, vv = np.meshgrid(u, v)
  radius = np.sqrt(uu * uu + vv * vv)

  sigma = max(cutoff, 0.01)
  low_mask = np.exp(-(radius * radius) / (2.0 * sigma * sigma))
  high_mask = 1.0 - low_mask

  F_out = F * (low_gain * low_mask + high_gain * high_mask)
  return np.real(np.fft.ifft2(F_out)).astype(np.float32)


def frankot_chellappa(p: np.ndarray, q: np.ndarray, tiling: bool = True) -> np.ndarray:
  """Integrate gradients (p, q) into a height field via Frankot-Chellappa. Without `tiling`, the
  gradients are mirrored about the edges first (p changing sign across the vertical edges, q across the
  horizontal), so that the field's edges do not take from the opposite edges."""

  if not tiling:
    h, w = p.shape
    return frankot_chellappa(_mirror_tile(p, flip_x=True), _mirror_tile(q, flip_y=True))[:h, :w]

  h, w = p.shape
  P = np.fft.fft2(p)
  Q = np.fft.fft2(q)

  u = np.fft.fftfreq(w) * 2.0 * np.pi
  v = np.fft.fftfreq(h) * 2.0 * np.pi
  uu, vv = np.meshgrid(u, v)

  denom = uu * uu + vv * vv
  denom[0, 0] = 1.0

  H = (1j * uu * P + 1j * vv * Q) / denom
  H[0, 0] = 0.0

  return np.real(np.fft.ifft2(H)).astype(np.float32)


def attenuate_normals(normals_u8: np.ndarray, strength: float) -> np.ndarray:
  """Scale the XY of a tangent-space normalmap and renormalize Z."""

  if abs(strength - 1.0) < 1e-3:
    return normals_u8.copy()

  n = normals_u8.astype(np.float64) / 127.5 - 1.0
  nx = n[:, :, 0] * strength
  ny = n[:, :, 1] * strength

  xy_sq = nx * nx + ny * ny
  too_large = xy_sq > 0.999
  scale = np.where(too_large, np.sqrt(0.999 / np.maximum(xy_sq, 1e-10)), 1.0)
  nx *= scale
  ny *= scale

  nz = np.sqrt(np.maximum(1.0 - nx * nx - ny * ny, 0.0))
  result = np.stack([nx, ny, nz], axis=2)
  return np.clip((result + 1.0) * 127.5, 0, 255).astype(np.uint8)


def heightmap_from_normals(normals_u8: np.ndarray,
                           cutoff: float, low_gain: float, high_gain: float,
                           strength: float, y_flip: bool, invert: bool,
                           tiling: bool = True) -> np.ndarray:
  """Generate a heightmap from an RGB normalmap via Frankot-Chellappa,
     then apply frequency-band reweighting + contrast strength."""

  n = normals_u8.astype(np.float32) / 127.5 - 1.0
  nx, ny, nz = n[:, :, 0], n[:, :, 1], np.clip(n[:, :, 2], 0.01, None)

  p = -nx / nz
  q = -ny / nz
  if y_flip:
    q = -q

  height = frankot_chellappa(p, q, tiling)
  height = _normalize(height)

  height = split_bands(height, cutoff, low_gain, high_gain, tiling)
  height = np.clip(height, 0.0, 1.0)

  height = 0.5 + (height - 0.5) * strength
  height = np.clip(height, 0.0, 1.0)

  if invert:
    height = 1.0 - height

  return (height * 255.0).astype(np.uint8)


def normals_from_diffuse(diffuse_u8: np.ndarray,
                         strength: float,
                         cutoff: float, low_gain: float, high_gain: float,
                         tiling: bool = True
                         ) -> tuple[np.ndarray, np.ndarray]:
  """Generate a normalmap (and matching heightmap) from a diffuse texture.

  Builds a luminance height field, frequency-band reweights it, then derives
  tangent-space normals from Sobel gradients. Returns (normals_u8_HxWx3,
  height_u8_HxW).

  The texture is taken to tile (`tiling`): its edges are neighbours of the opposite edges. For a
  sheet that does not tile, such as an aircraft's, pass `tiling=False`: the edges are mirrored
  instead, in the frequency split and in the slopes, so that no seam is drawn along them.
  """

  height = _to_luminance(diffuse_u8)
  height = split_bands(height, cutoff, low_gain, high_gain, tiling)
  height_norm = _normalize(height)
  height_u8 = (height_norm * 255.0).astype(np.uint8)

  pad = 2
  h_padded = np.pad(height_norm, pad, mode='wrap' if tiling else 'symmetric')
  dx = cv2.Sobel(h_padded, cv2.CV_32F, 1, 0, ksize=3) * strength
  dy = cv2.Sobel(h_padded, cv2.CV_32F, 0, 1, ksize=3) * strength
  dx = dx[pad:-pad, pad:-pad]
  dy = dy[pad:-pad, pad:-pad]

  nz = np.ones_like(dx)
  length = np.sqrt(dx * dx + dy * dy + nz * nz)
  nx = -dx / length
  ny = -dy / length
  nz = nz / length

  normals = np.stack([nx, ny, nz], axis=2)
  normals_u8 = np.clip((normals + 1.0) * 127.5, 0, 255).astype(np.uint8)
  return normals_u8, height_u8


def normals_from_height(height_u8: np.ndarray, strength: float, tiling: bool = True) -> np.ndarray:
  """Derive a tangent-space normalmap from a heightmap via Sobel gradients.

  Larger 'strength' steepens the slope (taller bumps).  Output is unit-length.
  """

  h = height_u8.astype(np.float32) / 255.0
  pad = 2
  h_padded = np.pad(h, pad, mode='wrap' if tiling else 'symmetric')
  dx = cv2.Sobel(h_padded, cv2.CV_32F, 1, 0, ksize=3) * strength
  dy = cv2.Sobel(h_padded, cv2.CV_32F, 0, 1, ksize=3) * strength
  dx = dx[pad:-pad, pad:-pad]
  dy = dy[pad:-pad, pad:-pad]
  nz = np.ones_like(dx)
  length = np.sqrt(dx * dx + dy * dy + nz * nz)
  nx = -dx / length
  ny = -dy / length
  nz = nz / length
  normals = np.stack([nx, ny, nz], axis=2)
  return np.clip((normals + 1.0) * 127.5, 0, 255).astype(np.uint8)


def fix_tiling_borders_rgba(rgba: np.ndarray, strength: float = 1.0) -> np.ndarray:
  """Fix the outermost 1px border of an RGBA normalmap for seamless tiling. Run only with Tiling on.

  Recomputes only the border pixels from the alpha-channel heightmap using
  wrap-aware Sobel, leaving the entire interior completely unchanged.
  Y-axis convention is auto-detected by correlating interior normals.
  """

  alpha = rgba[:, :, 3]
  if float(np.std(alpha)) < 1.0:
    return rgba  # flat heightmap, nothing to do

  h = alpha.astype(np.float32) / 255.0
  H, W = h.shape

  # Compute interior normals (non-wrap; identical to wrap for non-edge pixels)
  # to detect Y convention by correlating against the original green channel.
  b = 8
  flip_y = False
  if H > b * 2 + 4 and W > b * 2 + 4:
    dx0 = cv2.Sobel(h, cv2.CV_32F, 1, 0, ksize=3) * strength
    dy0 = cv2.Sobel(h, cv2.CV_32F, 0, 1, ksize=3) * strength
    dx_s = dx0[b:-b, b:-b].ravel()
    dy_s = dy0[b:-b, b:-b].ravel()
    orig_g = rgba[b:-b, b:-b, 1].astype(np.float32).ravel()
    mag = np.maximum(np.sqrt(dx_s ** 2 + dy_s ** 2 + 1), 1e-8)
    corr_normal = float(np.corrcoef(orig_g, (-dy_s / mag * 0.5 + 0.5) * 255)[0, 1])
    corr_flip   = float(np.corrcoef(orig_g, ( dy_s / mag * 0.5 + 0.5) * 255)[0, 1])
    flip_y = corr_flip > corr_normal

  # Recompute with wrap padding
  pad = 1
  h_padded = np.pad(h, pad, mode='wrap')
  dx = cv2.Sobel(h_padded, cv2.CV_32F, 1, 0, ksize=3) * strength
  dy = cv2.Sobel(h_padded, cv2.CV_32F, 0, 1, ksize=3) * strength
  dx = dx[pad:-pad, pad:-pad]
  dy = dy[pad:-pad, pad:-pad]

  nx = -dx
  ny = dy if flip_y else -dy
  nz = np.ones_like(nx)
  length = np.maximum(np.sqrt(nx * nx + ny * ny + nz * nz), 1e-8)
  nx /= length; ny /= length; nz /= length

  r = np.clip((nx * 0.5 + 0.5) * 255, 0, 255).astype(np.uint8)
  g = np.clip((ny * 0.5 + 0.5) * 255, 0, 255).astype(np.uint8)
  b_ch = np.clip((nz * 0.5 + 0.5) * 255, 0, 255).astype(np.uint8)
  new_border = np.stack([r, g, b_ch], axis=-1)

  result = rgba.copy()
  result[0,    :,   :3] = new_border[0,    :]
  result[-1,   :,   :3] = new_border[-1,   :]
  result[1:-1, 0,   :3] = new_border[1:-1, 0]
  result[1:-1, -1,  :3] = new_border[1:-1, -1]
  return result


def specular_from_diffuse(diffuse_u8: np.ndarray, height_u8: np.ndarray | None,
                          input_black: float, input_white: float,
                          output_black: float, output_white: float,
                          cavity_strength: float) -> np.ndarray:
  """Generate a specularmap from diffuse luminance, darkened by heightmap
     cavity. Levels are applied Photoshop-style (input range remapped to
     output range)."""

  lum = _to_luminance(diffuse_u8)

  if height_u8 is not None and cavity_strength > 1e-3:
    h, w = lum.shape
    if height_u8.shape != lum.shape:
      height_resized = cv2.resize(height_u8, (w, h), interpolation=cv2.INTER_LINEAR)
    else:
      height_resized = height_u8
    cavity = height_resized.astype(np.float32) / 255.0
    lum = lum * (1.0 - cavity_strength * (1.0 - cavity))

  ib = max(0.0, min(input_black, input_white - 1e-3))
  iw = max(input_white, ib + 1e-3)
  spec = np.clip((lum - ib) / (iw - ib), 0.0, 1.0)
  spec = output_black + spec * (output_white - output_black)
  return np.clip(spec * 255.0, 0, 255).astype(np.uint8)


# The renderer decodes a texture by a plain power (toLinear in gamma.glsl), and not by sRGB's piecewise curve:
# these are its own, so that a reflectance written here is the one that it reads.
GAMMA = 2.2


def srgb_to_linear(c: np.ndarray) -> np.ndarray:
  """Encoded [0, 1] to linear light, as the renderer's toLinear."""
  return (np.clip(np.asarray(c, dtype=np.float32), 0.0, 1.0) ** GAMMA).astype(np.float32)


def linear_to_srgb(c: np.ndarray) -> np.ndarray:
  """Linear light [0, 1] to encoded, as the renderer's toGamma."""
  return (np.clip(np.asarray(c, dtype=np.float32), 0.0, 1.0) ** (1.0 / GAMMA)).astype(np.float32)


# The renderer's highlight exponent is (1 + specularity * gloss)^4 (sampleMaterialSpecular in material.glsl).
def gloss_exponent(gloss: float, specularity: float) -> float:
  return (1.0 + specularity * gloss) ** 4


def _as_size(a: np.ndarray, like: np.ndarray) -> np.ndarray:
  """An estimate at the diffusemap's size: a model works at a size of its own."""
  h, w = like.shape[:2]
  if a.shape[:2] == (h, w):
    return a
  shrink = a.shape[0] > h or a.shape[1] > w
  return cv2.resize(a, (w, h), interpolation=cv2.INTER_AREA if shrink else cv2.INTER_CUBIC)


def delight_diffuse(diffuse_u8: np.ndarray, albedo_u8: np.ndarray, *,
                    low: float = 1.0, high: float = 0.0, cutoff: float = 0.1,
                    chroma: float = 0.0, tiling: bool = True) -> np.ndarray:
  """Take the painted light out of a diffusemap, by a model's estimate of its unlit color.

  The light is the ratio of the two luminances. It is split at `cutoff` (as split_bands), and `low` of
  its broad part (a gradient, a pool of light) and `high` of its fine part (an edge's highlight and its
  shadow) are divided out of the diffusemap. The fine part is also where seams, rivets' outlines and
  painted lines are, which describe the thing, and a model smooths them away: `high` is 0 unless a
  texture needs it. `chroma` of the estimate's hue is taken too, for a light that was painted in color.
  The result keeps the diffusemap's average color, in linear light, so that a room is as bright and as
  colored as it was. The texels are the diffusemap's own: nothing of the estimate's blur comes over.
  """
  d = srgb_to_linear(diffuse_u8[:, :, :3].astype(np.float32) / 255.0)
  a = srgb_to_linear(_as_size(albedo_u8[:, :, :3], diffuse_u8).astype(np.float32) / 255.0)
  weights = np.array([0.2126, 0.7152, 0.0722], dtype=np.float32)
  ld = np.maximum(d @ weights, 1e-4)
  la = np.maximum(a @ weights, 1e-4)
  light = np.log(ld) - np.log(la)
  light -= float(light.mean())
  removed = split_bands(light, cutoff, low, high, tiling) if (low, high) != (1.0, 1.0) else light
  out = d * np.exp(-removed)[:, :, None]
  if chroma > 1e-3:
    lo = np.maximum(out @ weights, 1e-4)
    out = out * (1.0 - chroma) + (a * (lo / la)[:, :, None]) * chroma
  mean_in = d.reshape(-1, 3).mean(axis=0)
  mean_out = np.maximum(out.reshape(-1, 3).mean(axis=0), 1e-6)
  out = out * (mean_in / mean_out)
  return np.clip(linear_to_srgb(out) * 255.0 + 0.5, 0, 255).astype(np.uint8)


DIELECTRIC_REFLECTANCE = 0.04
METAL_REFLECTANCE = 0.55

# What a texture is made of, as a person judged it: the models that estimate metal and roughness from a
# picture were trained on photographs, and give a dark painted game texture much the same answer whether
# it is stone or steel. Their answers do differ within a texture, where a rivet is not the plate and a
# seam is not the slab. So the level comes from here, and the variation about it from the estimate.
# Each is a set of parameters that a texture's own override; `specularity` is the material's, which
# --mat writes: the sharpest highlight that the texture's gloss reaches is (1 + specularity)^4.
# `albedo` is the linear luminance that such a thing has on average in the world, as published tables of
# measured albedo give it (coal 0.04, weathered iron and rust 0.08 to 0.15, dark wood 0.1, old stone and
# brick 0.15 to 0.3, old concrete 0.25): what a set that was painted too dark is brought toward (brighten).
MATERIALS = {
  "steel":    {"s_metal": 0.70, "s_metal_tint": 0.15, "s_gloss": 0.65, "specularity": 3.2, "albedo": 0.20},
  "metal":    {"s_metal": 0.35, "s_metal_tint": 0.30, "s_gloss": 0.50, "specularity": 2.8, "albedo": 0.09},
  "copper":   {"s_metal": 0.50, "s_metal_tint": 1.00, "s_gloss": 0.55, "specularity": 2.8, "albedo": 0.12},
  "rust":     {"s_metal": 0.12, "s_metal_tint": 0.50, "s_gloss": 0.40, "specularity": 2.4, "albedo": 0.10},
  "paint":    {"s_metal": 0.05, "s_metal_tint": 0.15, "s_gloss": 0.55, "specularity": 2.5},
  # no part of these is metal, whatever the estimate makes of a dark seam. Stone and brick have exponents
  # of about 10 to 15: at 1 to 4 a torch beside a wall gives no glint at all, and a room reads as matt
  # card (Jay, on cistern). That holds for textures of a true albedo: on ones painted ten times too dark
  # the same highlight is a pale sheen over the whole surface. A worn or wet floor names a higher gloss
  # and specularity of its own, for an exponent of 40 or so
  "concrete": {"s_metal": 0.00, "s_metal_vary": 0.0, "s_gloss": 0.30, "specularity": 1.2, "albedo": 0.25},
  "stone":    {"s_metal": 0.00, "s_metal_vary": 0.0, "s_gloss": 0.50, "specularity": 1.8, "albedo": 0.15},
  "wood":     {"s_metal": 0.00, "s_metal_vary": 0.0, "s_gloss": 0.40, "specularity": 1.6, "albedo": 0.10},
  "earth":    {"s_metal": 0.00, "s_metal_vary": 0.0, "s_gloss": 0.20, "specularity": 1.0, "albedo": 0.12},
}


def material_params(params: dict) -> dict:
  """The parameters with their material's beneath them: {"material": "rust", "s_gloss": 0.4}."""
  return {**MATERIALS.get(str(params.get("material", "")), {}), **params}


def _about_mean(a: np.ndarray | None, like: np.ndarray) -> np.ndarray:
  """An estimate's variation about its own mean, at the diffusemap's size; nothing, with no estimate."""
  if a is None:
    return np.zeros(like.shape[:2], dtype=np.float32)
  a = _as_size(a.astype(np.float32), like)
  return a - float(a.mean())


LUMA = np.array([0.2126, 0.7152, 0.0722], dtype=np.float32)


def brighten_gain(diffuse_u8: np.ndarray, params: dict, glow: np.ndarray | None = None) -> float:
  """The gain, in linear light, that brings a texture painted too dark to what it shows. `d_gain` is its
  set's, one for all of a folder, so that the textures stay in the proportion that their painters gave
  them. `d_albedo_pull` of the way from there to its material's `albedo` it is corrected, by at most
  `d_albedo_limit` times either way. Nothing reflects more light than falls on it: the gain is no more
  than brings the texture's brightest fiftieth to `d_peak`, which holds a pale panel among dark ones.
  1 with no `d_gain`: a set that is as bright as it should be."""
  params = material_params(params)
  gain = float(params.get("d_gain", 1.0))
  target = float(params.get("albedo", 0.0))
  if abs(gain - 1.0) < 1e-3 or target <= 0.0:
    return gain
  lum = srgb_to_linear(diffuse_u8[:, :, :3].astype(np.float32) / 255.0) @ LUMA
  if glow is not None:
    lum = lum[glow < 0.1] if bool((glow < 0.1).any()) else lum
  limit = float(params.get("d_albedo_limit", 1.4))
  correct = np.clip(target / max(gain * float(lum.mean()), 1e-5), 1.0 / limit, limit)
  gain *= float(correct) ** float(params.get("d_albedo_pull", 0.5))
  peak = float(np.percentile(lum, 98))
  return max(1.0, min(gain, float(params.get("d_peak", 0.8)) / max(peak, 1e-5)))


def brighten(diffuse_u8: np.ndarray, gain: float, glow: np.ndarray | None = None,
             seed: int = 0) -> np.ndarray:
  """The diffusemap times `gain` in linear light, which keeps its hues and its contrast. What would pass
  white is eased under it, from 0.6. Texels that glow (`glow`, in [0, 1], from the texture's glow stage:
  a lamp, lava, a screen) are light and not albedo, and stay. Eight bits stretched this far show bands
  in the shadows, so the result is dithered as it is rounded, alike every time for one `seed`."""
  if abs(gain - 1.0) < 1e-3:
    return diffuse_u8
  lin = srgb_to_linear(diffuse_u8[:, :, :3].astype(np.float32) / 255.0)
  out = lin * gain
  knee = 0.6
  out = np.where(out > knee, knee + (1.0 - knee) * np.tanh((out - knee) / (1.0 - knee)), out)
  if glow is not None:
    g = np.clip(_as_size(glow.astype(np.float32), diffuse_u8), 0.0, 1.0)[:, :, None]
    out = out * (1.0 - g) + lin * g
  rng = np.random.RandomState(seed)
  noise = rng.uniform(-0.5, 0.5, out.shape) + rng.uniform(-0.5, 0.5, out.shape)
  return np.clip(linear_to_srgb(out) * 255.0 + 0.5 + 0.5 * noise, 0, 255).astype(np.uint8)


# the textures of a material's glowing stage, by the names that Quetoo's sets give them
GLOW_SUFFIXES = ("_luma", "_glow", "_fx", "fx")


def _load_glow(parent: Path, base: str, diffuse_u8: np.ndarray | None = None,
               above: float = 0.0) -> np.ndarray | None:
  """Where a texture glows, in [0, 1]: its glow stage's texture, by name. A lamp with none is found by
  `above`, a linear luminance that no surface of a set painted dark has: what is brighter is light."""
  for suffix in GLOW_SUFFIXES:
    for ext in DIFFUSE_EXTS:
      path = parent / (base + suffix + ext)
      if path.is_file():
        glow = np.array(Image.open(path).convert("L")).astype(np.float32) / 255.0
        glow = cv2.GaussianBlur(glow, (0, 0), 1.5)
        return np.clip(glow * 4.0, 0.0, 1.0)
  if diffuse_u8 is not None and above > 0.0:
    lum = srgb_to_linear(diffuse_u8[:, :, :3].astype(np.float32) / 255.0) @ LUMA
    glow = cv2.GaussianBlur((lum > above).astype(np.float32), (0, 0), 1.5)
    if float(glow.max()) > 0.1:
      return np.clip(glow * 4.0, 0.0, 1.0)
  return None


def metal_mask(like: np.ndarray, metal: np.ndarray | None, params: dict) -> tuple[np.ndarray, np.ndarray]:
  """How much of each texel is bare metal, in [0, 1], and the estimate's variation that made it so."""
  params = material_params(params)
  vary = _about_mean(metal, like) * float(params.get("s_metal_vary", 1.0))
  return np.clip(float(params.get("s_metal", 0.0)) + vary, 0.0, 1.0), vary


def darken_metal(diffuse_u8: np.ndarray, metal: np.ndarray | None, params: dict) -> np.ndarray:
  """The diffusemap with what its metal reflects taken out of it. These textures paint metal in the color
  that it is seen in, and the renderer adds the reflection to that: a steel panel under a lamp is then
  lit twice. Metal's linear color is multiplied by 1 - `d_metal` * its reflectance, and not to black, as
  a strict metal would be: indoors there is little for it to mirror."""
  params = material_params(params)
  amount = float(params.get("d_metal", 1.0))
  m, _ = metal_mask(diffuse_u8, metal, params)
  if amount < 1e-3 or float(m.max()) < 1e-3:
    return diffuse_u8
  keep = 1.0 - amount * float(params.get("s_metal_reflectance", METAL_REFLECTANCE)) * m
  lin = srgb_to_linear(diffuse_u8[:, :, :3].astype(np.float32) / 255.0) * keep[:, :, None]
  return np.clip(linear_to_srgb(lin) * 255.0 + 0.5, 0, 255).astype(np.uint8)


def compose_specular(diffuse_u8: np.ndarray, metal: np.ndarray | None, rough: np.ndarray | None,
                     height_u8: np.ndarray | None, params: dict) -> np.ndarray:
  """The specularmap that the renderer reads: rgb is the reflectance at normal incidence, encoded as the
  renderer decodes it, and alpha is gloss, which scales the material's `specularity`.

  `s_metal` is how much of the texture is bare metal, and `s_gloss` how glossy it is, as its material
  says (MATERIALS). `metal` and `rough` are a model's estimates in [0, 1], or None: `s_metal_vary` and
  `s_gloss_vary` of their variation about their means is added. What is not metal reflects
  DIELECTRIC_REFLECTANCE, in `s_tint` of the diffusemap's hue. `s_gloss_detail` makes the darker fine shades duller. Metal reflects `s_metal_reflectance` in the hue of the
  diffusemap, as much as `s_metal_tint` says: steel hardly has one, and brass and copper have. Where
  there is more metal the texture is glossier too, by `s_gloss_metal`, as rust and dirt are dull.
  Cavities, by the heightmap, reflect less and are duller.
  """
  params = material_params(params)
  h, w = diffuse_u8.shape[:2]
  get = lambda k, d: float(params.get(k, d))
  m, vary = metal_mask(diffuse_u8, metal, params)
  gloss = get("s_gloss", 0.5) - _about_mean(rough, diffuse_u8) * get("s_gloss_vary", 1.0) \
    + vary * get("s_gloss_metal", 0.5)
  detail = get("s_gloss_detail", 0.0)
  if abs(detail) > 1e-3:
    # dirt, soot and rust are darker than what they lie on, and duller: the diffusemap's fine shades, in
    # units of their own spread, so that a dark texture counts as a bright one does
    shade = _to_luminance(diffuse_u8)
    sigma = max(2.0, min(h, w) / 16.0)
    pad = min(int(3 * sigma), h, w)
    broad = cv2.GaussianBlur(np.pad(shade, pad, mode="wrap"), (0, 0), sigma)[pad:pad + h, pad:pad + w]
    shade = shade - broad
    gloss = gloss + detail * np.clip(shade / max(float(shade.std()), 1e-4), -2.0, 2.0)

  cavity = np.ones((h, w), dtype=np.float32)
  strength = get("s_cavity_strength", 0.5)
  if height_u8 is not None and strength > 1e-3:
    cavity = 1.0 - strength * (1.0 - _as_size(height_u8, diffuse_u8).astype(np.float32) / 255.0)

  lin = srgb_to_linear(diffuse_u8[:, :, :3].astype(np.float32) / 255.0)
  lum = np.maximum(lin @ np.array([0.2126, 0.7152, 0.0722], dtype=np.float32), 1e-4)
  hue = np.minimum(lin / lum[:, :, None], 3.0)
  tint = get("s_metal_tint", 0.5)
  metal_rgb = get("s_metal_reflectance", METAL_REFLECTANCE) * ((1.0 - tint) + tint * hue)
  # what is not metal reflects without color, in the world. The sets that were painted before this had
  # specularmaps in the diffusemap's own hue, and their glints were golden on brick and green on moss:
  # `s_tint` of that hue is kept, at the same luminance, where a set's look depends on it
  plain = DIELECTRIC_REFLECTANCE * ((1.0 - get("s_tint", 0.0)) + get("s_tint", 0.0) * hue)
  reflectance = plain * (1.0 - m[:, :, None]) + metal_rgb * m[:, :, None]
  # `s_reflect` scales it all: a floor or a ceiling is seen at a shallow angle with a lamp beyond it, where
  # a highlight is at its strongest and longest, and is cooled by it
  reflectance *= cavity[:, :, None] * get("s_reflect", 1.0)
  gloss = np.clip(gloss * cavity, 0.0, 1.0)

  rgba = np.empty((h, w, 4), dtype=np.uint8)
  rgba[:, :, :3] = np.clip(linear_to_srgb(reflectance) * 255.0 + 0.5, 0, 255).astype(np.uint8)
  rgba[:, :, 3] = np.clip(gloss * 255.0 + 0.5, 0, 255).astype(np.uint8)
  return rgba


def add_structure(normal_u8: np.ndarray, structure_u8: np.ndarray, weight: float) -> np.ndarray:
  """A normalmap with `weight` of another's slopes added: one model draws the fine grain, and another
  the frames, rivets and slabs, which it does not mistake paint for."""
  a = normal_u8.astype(np.float32) / 127.5 - 1.0
  b = _as_size(structure_u8, normal_u8).astype(np.float32) / 127.5 - 1.0
  x = a[:, :, 0] / np.maximum(a[:, :, 2], 0.05) + weight * b[:, :, 0] / np.maximum(b[:, :, 2], 0.05)
  y = a[:, :, 1] / np.maximum(a[:, :, 2], 0.05) + weight * b[:, :, 1] / np.maximum(b[:, :, 2], 0.05)
  v = np.stack([x, y, np.ones_like(x)], axis=2)
  v /= np.linalg.norm(v, axis=2, keepdims=True)
  return np.clip((v + 1.0) * 127.5, 0, 255).astype(np.uint8)


def update_mat(mat_path: Path, diffusemap: str, values: dict, drop: tuple = ()):
  """Set `values` in a material's outer block, and remove the keys in `drop`; its other lines stay.
  A material that does not exist is made, for `diffusemap`."""
  if mat_path.is_file():
    lines = mat_path.read_text().splitlines()
  else:
    lines = ["{", f"\tdiffusemap {diffusemap}", "}"]
  out, depth, done = [], 0, set()
  for line in lines:
    token = line.split()[0] if line.split() else ""
    if token == "}" and depth == 1:
      for key, value in values.items():
        if key not in done:
          out.append(f"\t{key} {value}")
    if depth == 1 and token in drop:
      continue
    if depth == 1 and token in values:
      line = f"\t{token} {values[token]}"
      done.add(token)
    depth += line.count("{") - line.count("}")
    out.append(line)
  mat_path.write_text("\n".join(out) + "\n")


def _material_of(parent: Path, base: str) -> Path:
  """The .mat that wears the diffusemap `base`: its own, or one of another name that names it
  (ex_floor.mat with `diffusemap evil/ex_floor_d`), whose name the normalmap and specularmap then take."""
  own = parent / (base + ".mat")
  if own.is_file():
    return own
  for mat in sorted(parent.glob("*.mat")):
    if _parse_mat(mat).get("diffusemap", "").split("/")[-1] == base:
      return mat
  return own


# ---------------------------------------------------------------------------
# Pipeline (pure functions, shared by GUI and CLI)
# ---------------------------------------------------------------------------

def to_engine_normal(raw_u8: np.ndarray, *, source_is_directx: bool) -> np.ndarray:
  """Return the normalmap in the engine's convention (DirectX, Y down), flipping G if the source
  is the other way up."""
  if source_is_directx == (ENGINE_NORMAL_CONVENTION == "DirectX"):
    return raw_u8
  out = raw_u8.copy()
  out[:, :, 1] = 255 - out[:, :, 1]
  return out


def process_normal(orig_normal_u8: np.ndarray, params: dict) -> np.ndarray:
  """Apply strength + denoise + slope-gate + freq reweight to a normalmap.

  The input is assumed to already be in the engine's convention (DirectX, Y
  down), which the output keeps; callers are responsible for converting via
  `to_engine_normal` first if needed.
  """
  n = attenuate_normals(orig_normal_u8, float(params.get("normal_strength", 1.0)))

  v = n.astype(np.float32) / 127.5 - 1.0
  x = v[:, :, 0].copy()
  y = v[:, :, 1].copy()

  denoise = float(params.get("n_denoise", 0.0))
  if denoise > 0.05:
    sigma_color = denoise / 100.0
    sigma_space = max(2.0, denoise * 0.4)
    x = cv2.bilateralFilter(x, d=0, sigmaColor=sigma_color, sigmaSpace=sigma_space)
    y = cv2.bilateralFilter(y, d=0, sigmaColor=sigma_color, sigmaSpace=sigma_space)

  gate = float(params.get("n_slope_gate", 0.0))
  if gate > 1e-4:
    mag = np.sqrt(x * x + y * y)
    knee = max(gate * 0.5, 1e-4)
    attenuation = np.clip((mag - gate + knee) / (knee * 2.0), 0.0, 1.0)
    x *= attenuation
    y *= attenuation

  cutoff = float(params.get("n_freq_cutoff", 0.5))
  low_g = float(params.get("n_freq_low_gain", 1.0))
  high_g = float(params.get("n_freq_high_gain", 1.0))
  if abs(low_g - 1.0) > 1e-3 or abs(high_g - 1.0) > 1e-3:
    tiling = bool(params.get("tiling", True))
    x = split_bands(x, cutoff, low_g, high_g, tiling)
    y = split_bands(y, cutoff, low_g, high_g, tiling)

  mag2 = x * x + y * y
  scale = np.where(mag2 > 0.999, np.sqrt(0.999 / np.maximum(mag2, 1e-10)),
                   1.0).astype(np.float32)
  x *= scale
  y *= scale
  z = np.sqrt(np.maximum(1.0 - x * x - y * y, 0.0))
  v = np.stack([x, y, z], axis=2)
  n = np.clip((v + 1.0) * 127.5, 0, 255).astype(np.uint8)

  return n


def process_height(processed_normal_u8: np.ndarray, params: dict,
                   *, as_heightmap: bool) -> np.ndarray:
  """Derive heightmap (white=high) or depthmap (white=low) from a normalmap."""
  return heightmap_from_normals(
    processed_normal_u8,
    cutoff=float(params.get("h_freq_cutoff", 0.3)),
    low_gain=float(params.get("h_freq_low_gain", 1.0)),
    high_gain=float(params.get("h_freq_high_gain", 1.0)),
    strength=float(params.get("h_strength", 1.0)),
    y_flip=False,
    invert=as_heightmap,
    tiling=bool(params.get("tiling", True)),
  )


def apply_height_filters(height_u8: np.ndarray, params: dict,
                         *, as_heightmap: bool) -> np.ndarray:
  """Apply the same frequency / strength / invert pipeline used by
  heightmap_from_normals, but to an existing 8-bit heightmap. This lets
  the height sliders edit a loaded heightmap in place without re-deriving
  it from the normalmap on every change."""
  cutoff = float(params.get("h_freq_cutoff", 0.3))
  low_gain = float(params.get("h_freq_low_gain", 1.0))
  high_gain = float(params.get("h_freq_high_gain", 1.0))
  strength = float(params.get("h_strength", 1.0))

  height = height_u8.astype(np.float32) / 255.0
  height = split_bands(height, cutoff, low_gain, high_gain, bool(params.get("tiling", True)))
  height = np.clip(height, 0.0, 1.0)
  height = 0.5 + (height - 0.5) * strength
  height = np.clip(height, 0.0, 1.0)
  if as_heightmap:
    # 'Heightmap' mode shows white=high; if the loaded data is stored
    # as a depthmap (white=low) the user toggles this to flip back.
    height = 1.0 - height
  return (height * 255.0).astype(np.uint8)


def process_spec(diffuse_u8: np.ndarray, height_u8: np.ndarray | None,
                 params: dict) -> np.ndarray:
  return specular_from_diffuse(
    diffuse_u8, height_u8,
    input_black=float(params.get("s_input_black", 0.0)),
    input_white=float(params.get("s_input_white", 1.0)),
    output_black=float(params.get("s_output_black", 0.0)),
    output_white=float(params.get("s_output_white", 1.0)),
    cavity_strength=float(params.get("s_cavity_strength", 0.5)),
  )


# ---------------------------------------------------------------------------
# Asset model
# ---------------------------------------------------------------------------

class Asset:
  """An on-disk asset and its in-memory modified version, with toggle state."""

  def __init__(self, path: Path | None = None):
    self.path: Path | None = path
    self.original: np.ndarray | None = None
    self.modified: np.ndarray | None = None
    self.show_modified: tk.BooleanVar | None = None  # bound to UI toggle

  def display(self) -> np.ndarray | None:
    if self.show_modified is not None and self.show_modified.get() \
            and self.modified is not None:
      return self.modified
    return self.original


# ---------------------------------------------------------------------------
# Application
# ---------------------------------------------------------------------------

PARAM_GROUPS = {
  "normal": [
    ("normal_strength",   "Strength",         0.1,  3.0,    1.0,  False),
    ("n_freq_cutoff",     "Freq cutoff",      0.01, 2.0,    0.5,  False),
    ("n_freq_low_gain",   "Low-freq gain",    0.0,  3.0,    1.0,  False),
    ("n_freq_high_gain",  "High-freq gain",   0.0,  3.0,    1.0,  False),
    ("n_denoise",         "Denoise (edge-preserving)", 0.0, 50.0, 0.0, False),
    ("n_slope_gate",      "Slope gate",       0.0,  0.3,    0.0,  False),
  ],
  "height": [
    ("h_strength",        "Strength",         0.1,  4.0,    1.0,  False),
    ("h_freq_cutoff",     "Freq cutoff",      0.01, 2.0,    0.3,  False),
    ("h_freq_low_gain",   "Low-freq gain",    0.0,  3.0,    1.0,  False),
    ("h_freq_high_gain",  "High-freq gain",   0.0,  3.0,    1.0,  False),
  ],
  "spec": [
    ("s_input_black",     "Input black",      0.0,  1.0,    0.0,  False),
    ("s_input_white",     "Input white",      0.0,  1.0,    1.0,  False),
    ("s_output_black",    "Output black",     0.0,  1.0,    0.0,  False),
    ("s_output_white",    "Output white",     0.0,  1.0,    1.0,  False),
    ("s_cavity_strength", "Cavity strength",  0.0,  1.0,    0.5,  False),
  ],
}


class NormalmapFuApp:
  def __init__(self, root: tk.Tk):
    self.root = root
    self.root.title("Mat-fu")
    self.root.configure(bg="#2b2b2b")
    self.root.geometry("1700x1000")
    self.root.minsize(1100, 750)

    self.diffuse = Asset()
    self.normal = Asset()
    self.height = Asset()
    self.spec = Asset()

    self.base_path: Path | None = None  # parent / base name of current set
    self.base_name: str | None = None

    self.slider_vars: dict[str, tk.Variable] = {}

    self.normal_convention_var = tk.StringVar(master=self.root, value="DirectX")
    self.height_convention_var = tk.StringVar(master=self.root, value="Heightmap")
    # Master on/off switch for heightmap generation/rendering/saving.
    # Checked by default; unchecking disables all heightmap processing and
    # causes the normalmap to be saved without an alpha channel at all.
    self.generate_height_var = tk.BooleanVar(master=self.root, value=True)
    # Whether the textures tile: their edges neighbour the opposite edges, in the Fourier steps and the
    # slopes, and a saved normalmap's outer pixel is fixed to tile. Off, for a sheet that does not tile,
    # nothing is taken from the opposite edge and the border is left as it is made.
    self.tiling_var = tk.BooleanVar(master=self.root, value=True)

    self._build_ui()
    self._poll_directory()

  # --------------------------------------------------------------------
  # UI construction
  # --------------------------------------------------------------------

  def _build_ui(self):
    paned = tk.PanedWindow(self.root, orient=tk.VERTICAL, bg="#2b2b2b",
                           sashwidth=6, sashrelief=tk.RAISED)
    paned.pack(fill=tk.BOTH, expand=True)

    top_pane = tk.Frame(paned, bg="#2b2b2b")
    paned.add(top_pane, stretch="always", minsize=600)

    self._build_header(top_pane)
    self._build_action_bar(top_pane)
    self._build_controls(top_pane)
    self._build_tiles(top_pane)

    browser_pane = tk.Frame(paned, bg="#2b2b2b")
    paned.add(browser_pane, stretch="always", minsize=120)
    self._build_browser(browser_pane)

  def _build_header(self, parent):
    hdr = tk.Frame(parent, bg="#2b2b2b")
    hdr.pack(side=tk.TOP, fill=tk.X, padx=8, pady=(8, 0))

    self.file_var = tk.StringVar(master=self.root,
                                 value="Select a texture to begin")
    tk.Label(hdr, textvariable=self.file_var, anchor="w", bg="#2b2b2b",
             fg="#cccccc", font=("Helvetica", 11, "bold"))\
      .pack(side=tk.LEFT)

    # the Tiling switch governs the normalmap, the heightmap and the saving of both: it is seen from every tab
    ttk.Checkbutton(hdr, text="Tiling", variable=self.tiling_var,
                    command=self._on_toggle_tiling).pack(side=tk.RIGHT, padx=(12, 0))

    self.stats_var = tk.StringVar(master=self.root)
    tk.Label(hdr, textvariable=self.stats_var, anchor="e", bg="#2b2b2b",
             fg="#888888", font=("Helvetica", 10))\
      .pack(side=tk.RIGHT)

  def _build_action_bar(self, parent):
    bar = tk.Frame(parent, bg="#2b2b2b")
    bar.pack(side=tk.BOTTOM, fill=tk.X, padx=8, pady=(4, 4))

    tk.Button(bar, text="Set directory...", command=self._browse_directory)\
      .pack(side=tk.LEFT, padx=4)

    tk.Button(bar, text="Load preset...", command=self._load_preset_dialog)\
      .pack(side=tk.LEFT, padx=4)
    tk.Button(bar, text="Save preset...", command=self._save_preset_dialog)\
      .pack(side=tk.LEFT, padx=4)

    self.dir_var = tk.StringVar(master=self.root, value="(no directory)")
    tk.Label(bar, textvariable=self.dir_var, anchor="w", bg="#2b2b2b",
             fg="#999999", font=("Helvetica", 10))\
      .pack(side=tk.LEFT, padx=4)

    tk.Label(bar, text="Filter:", bg="#2b2b2b", fg="#cccccc",
             font=("Helvetica", 10)).pack(side=tk.LEFT, padx=(12, 2))
    self.filter_var = tk.StringVar(master=self.root, value="")
    tk.Entry(bar, textvariable=self.filter_var, width=20,
             font=("Helvetica", 10)).pack(side=tk.LEFT, padx=2)
    self._filter_after_id: str | None = None
    self.filter_var.trace_add("write", lambda *_: self._schedule_filter())

    self.browser_count_var = tk.StringVar(master=self.root)
    tk.Label(bar, textvariable=self.browser_count_var, anchor="e",
             bg="#2b2b2b", fg="#888888", font=("Helvetica", 10))\
      .pack(side=tk.RIGHT, padx=4)

  def _build_controls(self, parent):
    """Build the tabbed parameter notebook above the tiles."""

    notebook = ttk.Notebook(parent)
    notebook.pack(side=tk.BOTTOM, fill=tk.X, padx=8, pady=4)

    # --- Normal tab ---
    n_tab = tk.Frame(notebook, bg="#2b2b2b")
    notebook.add(n_tab, text="Normalmap")
    self._build_param_grid(n_tab, "normal")
    n_btns = tk.Frame(n_tab, bg="#2b2b2b")
    n_btns.grid(row=99, column=0, columnspan=3, padx=8, pady=6, sticky="w")
    ttk.Button(n_btns, text="Generate from diffuse",
               command=self._generate_normal_from_diffuse)\
      .pack(side=tk.LEFT, padx=(0, 6))
    ttk.Button(n_btns, text="Generate from heightmap",
               command=self._generate_normal_from_height)\
      .pack(side=tk.LEFT, padx=(0, 6))
    ttk.Button(n_btns, text="Sanitize",
               command=self._sanitize_normal)\
      .pack(side=tk.LEFT, padx=(0, 6))
    ttk.Button(n_btns, text="Save", width=10,
               command=self._save_normal).pack(side=tk.LEFT, padx=(12, 0))

    # --- Heightmap tab ---
    h_tab = tk.Frame(notebook, bg="#2b2b2b")
    notebook.add(h_tab, text="Heightmap")
    self._build_param_grid(h_tab, "height")
    h_btns = tk.Frame(h_tab, bg="#2b2b2b")
    h_btns.grid(row=99, column=0, columnspan=3, padx=8, pady=6, sticky="w")
    ttk.Checkbutton(h_btns, text="Generate heightmap",
                    variable=self.generate_height_var,
                    command=self._on_toggle_generate_height)\
      .pack(side=tk.LEFT, padx=(0, 12))
    self._h_gen_btn = ttk.Button(h_btns, text="Generate from normalmap",
               command=self._generate_height_from_normal)
    self._h_gen_btn.pack(side=tk.LEFT, padx=(0, 6))
    self._h_save_btn = ttk.Button(h_btns, text="Save", width=10,
               command=self._save_height)
    self._h_save_btn.pack(side=tk.LEFT, padx=(12, 0))

    # --- Specular tab ---
    s_tab = tk.Frame(notebook, bg="#2b2b2b")
    notebook.add(s_tab, text="Specularmap")
    self._build_param_grid(s_tab, "spec")
    s_btns = tk.Frame(s_tab, bg="#2b2b2b")
    s_btns.grid(row=99, column=0, columnspan=3, padx=8, pady=6, sticky="w")
    ttk.Button(s_btns, text="Generate from diffuse + height",
               command=self._reprocess_spec)\
      .pack(side=tk.LEFT, padx=(0, 6))
    ttk.Button(s_btns, text="Save", width=10,
               command=self._save_spec).pack(side=tk.LEFT, padx=(12, 0))

  def _build_param_grid(self, parent: tk.Frame, group: str):
    for row, (key, label, lo, hi, default, is_int) in \
            enumerate(PARAM_GROUPS[group]):
      var = tk.IntVar(master=self.root, value=default) if is_int \
        else tk.DoubleVar(master=self.root, value=default)
      self.slider_vars[key] = var

      tk.Label(parent, text=label, width=16, anchor="w", bg="#2b2b2b",
               fg="#cccccc").grid(row=row, column=0, padx=(8, 4), pady=2,
                                  sticky="w")

      val_label = tk.Label(parent, width=6, anchor="e", bg="#2b2b2b",
                           fg="#999999")
      val_label.grid(row=row, column=2, padx=(4, 8))

      def _update(v, vl=val_label, vr=var, is_i=is_int, g=group):
        vl.config(text=str(int(vr.get())) if is_i else f"{vr.get():.2f}")
        if g == "normal":
          self._reprocess_normal()
        elif g == "height":
          self._reprocess_height()
        elif g == "spec":
          self._reprocess_spec()

      ttk.Scale(parent, from_=lo, to=hi, variable=var, orient=tk.HORIZONTAL,
                command=_update, length=420)\
        .grid(row=row, column=1, padx=4, pady=2, sticky="ew")

      val_label.config(text=str(int(default)) if is_int else f"{default:.2f}")

    parent.columnconfigure(1, weight=1)

  def _build_tiles(self, parent):
    """Build the four 256×256 preview tiles with original/modified toggles."""

    frame = tk.Frame(parent, bg="#1e1e1e")
    frame.pack(side=tk.TOP, fill=tk.BOTH, expand=True, padx=8, pady=8)

    self._tile_widgets: dict[str, tk.Label] = {}
    self._tile_photos: dict[str, ImageTk.PhotoImage] = {}

    specs = [
      ("diffuse", "DIFFUSE",  "#cccc50", self.diffuse, False),
      ("normal",  "NORMAL",   "#5090dc", self.normal,  True),
      ("height",  "HEIGHT",   "#dc9050", self.height,  True),
      ("spec",    "SPECULAR", "#50dc50", self.spec,    True),
    ]

    for col, (key, title, color, asset, has_toggle) in enumerate(specs):
      cell = tk.Frame(frame, bg="#1e1e1e")
      cell.grid(row=0, column=col, padx=4, sticky="nsew")

      tk.Label(cell, text=title, bg="#1e1e1e", fg=color,
               font=("Helvetica", 10, "bold"))\
        .pack(side=tk.TOP, anchor="w")

      tile = tk.Label(cell, bg="#1e1e1e", text="(empty)", fg="#555555",
                      font=("Helvetica", 12),
                      width=TILE_SIZE, height=TILE_SIZE,
                      relief="sunken", borderwidth=2)
      tile.pack(side=tk.TOP, padx=0, pady=2)
      tile.config(width=0, height=0)  # unset char-based size after pack
      self._tile_widgets[key] = tile

      if has_toggle:
        toggle_frame = tk.Frame(cell, bg="#1e1e1e")
        toggle_frame.pack(side=tk.TOP, fill=tk.X)
        var = tk.BooleanVar(master=self.root, value=True)
        asset.show_modified = var
        ttk.Radiobutton(toggle_frame, text="Original", variable=var,
                        value=False,
                        command=lambda k=key: self._update_tile(k))\
          .pack(side=tk.LEFT, padx=4)
        ttk.Radiobutton(toggle_frame, text="Modified", variable=var,
                        value=True,
                        command=lambda k=key: self._update_tile(k))\
          .pack(side=tk.LEFT, padx=4)

      if key == "normal":
        conv = tk.Frame(cell, bg="#2b2b2b")
        conv.pack(side=tk.TOP, anchor="w", padx=4, pady=(2, 0))
        tk.Label(conv, text="Source:", bg="#2b2b2b", fg="#cccccc",
                 font=("Helvetica", 10)).pack(side=tk.LEFT)
        ttk.Radiobutton(conv, text="OpenGL", value="OpenGL",
                        variable=self.normal_convention_var,
                        command=self._on_normal_convention)\
          .pack(side=tk.LEFT, padx=2)
        ttk.Radiobutton(conv, text="DirectX", value="DirectX",
                        variable=self.normal_convention_var,
                        command=self._on_normal_convention)\
          .pack(side=tk.LEFT, padx=2)
      elif key == "height":
        conv = tk.Frame(cell, bg="#2b2b2b")
        conv.pack(side=tk.TOP, anchor="w", padx=4, pady=(2, 0))
        tk.Label(conv, text="Output:", bg="#2b2b2b", fg="#cccccc",
                 font=("Helvetica", 10)).pack(side=tk.LEFT)
        ttk.Radiobutton(conv, text="Heightmap", value="Heightmap",
                        variable=self.height_convention_var,
                        command=self._reprocess_height)\
          .pack(side=tk.LEFT, padx=2)
        ttk.Radiobutton(conv, text="Depthmap", value="Depthmap",
                        variable=self.height_convention_var,
                        command=self._reprocess_height)\
          .pack(side=tk.LEFT, padx=2)

      frame.columnconfigure(col, weight=1)

    frame.rowconfigure(0, weight=1)

    # Diffuse tile click loads file
    self._tile_widgets["diffuse"].bind("<Button-1>",
                                       lambda e: self._open_file_dialog())

  # --------------------------------------------------------------------
  # Browser
  # --------------------------------------------------------------------

  def _build_browser(self, parent):
    browser_frame = tk.Frame(parent, bg="#1e1e1e")
    browser_frame.pack(side=tk.TOP, fill=tk.BOTH, expand=True, padx=4, pady=4)

    self.browser_canvas = tk.Canvas(browser_frame, bg="#1e1e1e",
                                    highlightthickness=0)
    self.browser_scrollbar = ttk.Scrollbar(browser_frame, orient=tk.VERTICAL,
                                           command=self.browser_canvas.yview)
    self.browser_canvas.configure(yscrollcommand=self.browser_scrollbar.set)

    self.browser_scrollbar.pack(side=tk.RIGHT, fill=tk.Y)
    self.browser_canvas.pack(side=tk.LEFT, fill=tk.BOTH, expand=True)

    self.thumb_frame = tk.Frame(self.browser_canvas, bg="#1e1e1e")
    self._thumb_window = self.browser_canvas.create_window(
      (0, 0), window=self.thumb_frame, anchor="nw")

    self.thumb_frame.bind("<Configure>",
                          lambda e: self.browser_canvas.configure(
                            scrollregion=self.browser_canvas.bbox("all")))
    self.browser_canvas.bind("<Configure>", self._on_browser_resize)

    def _on_mousewheel(event):
      self.browser_canvas.yview_scroll(-1 * event.delta, "units")
    self.browser_canvas.bind("<MouseWheel>", _on_mousewheel)
    self.thumb_frame.bind("<MouseWheel>", _on_mousewheel)

    self.browser_dir: Path | None = None
    self._all_browser_files: list[Path] = []
    self.browser_files: list[Path] = []
    self._browser_set: set[Path] = set()
    self._thumb_path_map: dict[Path, tk.Label] = {}
    self._thumb_photos: dict[Path, ImageTk.PhotoImage] = {}
    self._decode_queued: set[Path] = set()
    self._selected_thumb: tk.Label | None = None
    self._browser_cols = 1
    self._thumb_executor = concurrent.futures.ThreadPoolExecutor(
      max_workers=4, thread_name_prefix="thumb")

  def _on_browser_resize(self, event):
    self.browser_canvas.itemconfigure(self._thumb_window, width=event.width)
    pad = 2 * 2 + 4
    cols = max(1, event.width // (THUMB_SIZE + pad))
    if cols != self._browser_cols:
      self._browser_cols = cols
      self._reflow_thumbs()

  def _filter_files(self, files: list[Path]) -> list[Path]:
    needle = self.filter_var.get().strip().lower()
    if not needle:
      return list(files)
    return [f for f in files if needle in f.name.lower()]

  def _schedule_filter(self):
    """Coalesce rapid keystrokes into a single filter pass."""
    if self._filter_after_id is not None:
      try:
        self.root.after_cancel(self._filter_after_id)
      except Exception:
        pass
    self._filter_after_id = self.root.after(200, self._apply_filter)

  def _apply_filter(self):
    if self.browser_dir is None:
      return
    self._incremental_update()

  def _browse_directory(self):
    path = filedialog.askdirectory(title="Select texture directory")
    if not path:
      return
    self._set_directory(Path(path))

  def _set_directory(self, directory: Path):
    self.browser_dir = directory
    self.dir_var.set(str(directory))

    # Auto-load directory-local preset if present
    preset_path = directory / PRESET_FILENAME
    if preset_path.is_file():
      try:
        self._apply_preset(json.loads(preset_path.read_text()))
        print(f"Preset: loaded {preset_path}")
      except Exception as exc:
        print(f"Preset: failed to load {preset_path}: {exc}")

    files = []
    for ext in ("*.tga", "*.png", "*.jpg", "*.jpeg"):
      files.extend(directory.rglob(ext))
    self._all_browser_files = sorted(files)
    self.browser_files = self._filter_files(self._all_browser_files)

    self.browser_count_var.set(f"{len(self.browser_files)} textures")
    print(f"Browser: {len(self.browser_files)} textures in {directory}")

    # New directory: nuke any previously-loaded thumbnails.
    for lbl in self._thumb_path_map.values():
      lbl.destroy()
    self._thumb_path_map.clear()
    self._thumb_photos.clear()
    self._decode_queued.clear()
    self._selected_thumb = None

    self._sync_browser_view()

  @staticmethod
  def _decode_thumbnail(path: Path) -> tuple | None:
    """Background worker: open + thumbnail an image. Returns (img, has_alpha).
       Pure CPU/IO; does NOT touch any Tk objects."""
    try:
      img = Image.open(path)
      img.load()
      has_alpha_height = False
      if img.mode in ("RGBA", "LA", "PA"):
        alpha = np.array(img.split()[-1])
        has_alpha_height = alpha.min() < 250 and np.std(alpha) >= 2.0
      img = img.convert("RGB")
      img.thumbnail((THUMB_SIZE, THUMB_SIZE), Image.LANCZOS)
      return (img, has_alpha_height)
    except Exception:
      return None

  def _queue_decode(self, path: Path):
    """Submit a thumbnail decode to the worker pool."""
    if path in self._thumb_path_map or path in self._decode_queued:
      return
    self._decode_queued.add(path)
    future = self._thumb_executor.submit(self._decode_thumbnail, path)
    future.add_done_callback(
      lambda fut, p=path: self.root.after(
        0, lambda: self._on_decode_done(p, fut.result())))

  def _on_decode_done(self, path: Path, result):
    """Main-thread callback: build the Label + PhotoImage from decoded data."""
    self._decode_queued.discard(path)
    if result is None:
      return
    if path in self._thumb_path_map:
      return  # raced; already built
    img, has_alpha_height = result
    photo = ImageTk.PhotoImage(img, master=self.root)
    self._thumb_photos[path] = photo

    needs_height = _is_normal_map(path) and not has_alpha_height
    border_color = "#cc3333" if needs_height else "#1e1e1e"
    pad = 3 if needs_height else 0
    lbl = tk.Label(self.thumb_frame, image=photo, bg=border_color,
                   relief="flat", borderwidth=0, cursor="hand2",
                   padx=pad, pady=pad,
                   highlightthickness=3 if needs_height else 0,
                   highlightbackground="#cc3333" if needs_height
                                                  else "#1e1e1e")
    lbl._default_highlight = "#cc3333" if needs_height else "#1e1e1e"
    lbl._needs_height = needs_height

    lbl.bind("<Button-1>",
             lambda e, p=path, l=lbl: self._on_thumb_click(p, l))
    name = path.stem
    lbl.bind("<Enter>",
             lambda e, n=name: self.browser_count_var.set(n))
    lbl.bind("<Leave>",
             lambda e: self.browser_count_var.set(
               f"{len(self.browser_files)} textures"))
    lbl.bind("<MouseWheel>",
             lambda e: self.browser_canvas.yview_scroll(-1 * e.delta, "units"))

    self._thumb_path_map[path] = lbl
    # Place into grid only if this path is in the current filtered view.
    if path in self._browser_set:
      try:
        idx = self.browser_files.index(path)
        row, col = divmod(idx, self._browser_cols)
        lbl.grid(row=row, column=col, padx=2, pady=2)
      except ValueError:
        pass

  def _sync_browser_view(self):
    """Show labels in current filter, hide others, queue any missing decodes."""
    self._browser_set = set(self.browser_files)

    # Hide labels that are no longer in the filter.
    for path, lbl in self._thumb_path_map.items():
      if path not in self._browser_set:
        lbl.grid_remove()

    # Place / queue thumbs for filtered set, in order.
    cols = self._browser_cols
    for idx, path in enumerate(self.browser_files):
      lbl = self._thumb_path_map.get(path)
      if lbl is not None:
        row, col = divmod(idx, cols)
        lbl.grid(row=row, column=col, padx=2, pady=2)
      else:
        self._queue_decode(path)

  def _reflow_thumbs(self):
    if not hasattr(self, "_browser_set"):
      self._browser_set = set(self.browser_files)
    cols = self._browser_cols
    for idx, path in enumerate(self.browser_files):
      lbl = self._thumb_path_map.get(path)
      if lbl is not None:
        row, col = divmod(idx, cols)
        lbl.grid(row=row, column=col, padx=2, pady=2)

  def _on_thumb_click(self, path: Path, label: tk.Label):
    if self._selected_thumb is not None:
      prev = self._selected_thumb
      prev.config(highlightbackground=prev._default_highlight,
                  highlightthickness=3 if prev._needs_height else 0)
    label.config(highlightbackground="#5090dc", highlightthickness=3)
    self._selected_thumb = label
    self._load_set(path)

  # --------------------------------------------------------------------
  # File I/O
  # --------------------------------------------------------------------

  def _open_file_dialog(self):
    path = filedialog.askopenfilename(
      title="Open texture",
      filetypes=[
        ("Image files", "*.tga *.png *.jpg *.jpeg"),
        ("All files",   "*"),
      ],
    )
    if path:
      self._load_set(Path(path))

  def _load_set(self, path: Path):
    """Resolve diffuse/normal/spec for the asset set sharing a base name.
    A sibling <base>.mat file, if present, can redirect normal/spec to a
    different shared file (typical for variant families)."""

    parent = path.parent
    base = _base_of(path)
    self.base_path = parent
    self.base_name = base

    diffuse_path = _find_diffuse(parent, base)
    normal_path = _find_normal(parent, base)
    spec_path = _find_spec(parent, base)

    # .mat overrides take precedence: a material may share its normalmap
    # or specularmap with sibling textures (e.g. all the variant frames of
    # an animated door point at one shared normalmap).
    mat = _resolve_mat_assets(parent, base)
    if "diffusemap" in mat:
      diffuse_path = mat["diffusemap"]
    if "normalmap" in mat:
      normal_path = mat["normalmap"]
    if "specularmap" in mat:
      spec_path = mat["specularmap"]
    if mat:
      print(f".mat: {base}  ->  "
            + ", ".join(f"{k}={v.name}" for k, v in mat.items()))

    self.diffuse = Asset(diffuse_path)
    self.diffuse.original = self._read_rgb(diffuse_path)
    self._tile_widgets["diffuse"].config(text="(no diffuse)" if
                                         self.diffuse.original is None
                                         else "")

    # Normal + height are coupled: read the normalmap PNG once.
    n_var = self.normal.show_modified
    h_var = self.height.show_modified
    self.normal = Asset(normal_path)
    self.height = Asset(normal_path)
    self.normal.show_modified = n_var
    self.height.show_modified = h_var

    if normal_path is not None:
      try:
        img = Image.open(normal_path)
        img.load()
        self.normal.original = np.array(img.convert("RGB"))
        if img.mode in ("RGBA", "LA", "PA"):
          alpha = np.array(img.split()[-1])
          if alpha.min() < 250:
            self.height.original = alpha
      except Exception as exc:
        messagebox.showerror("Error", f"Failed to read normalmap:\n{exc}")

    s_var = self.spec.show_modified
    self.spec = Asset(spec_path)
    self.spec.show_modified = s_var
    self.spec.original = self._read_rgb(spec_path)
    if self.spec.original is not None and self.spec.original.ndim == 3:
      # Specular stored as RGB; collapse to single luminance channel display
      self.spec.original = self.spec.original

    # Header
    parts = [base]
    if normal_path:
      h, w = self.normal.original.shape[:2]
      parts.append(f"({w}×{h})")
    self.file_var.set("  ".join(parts))

    # Initial preview generation; apply current slider settings so that
    # tuning carries across selections (useful for batching variant families).
    self._reprocess_normal()
    self._reprocess_spec()
    self._update_all_tiles()

  @staticmethod
  def _read_rgb(path: Path | None) -> np.ndarray | None:
    if path is None or not path.is_file():
      return None
    try:
      img = Image.open(path)
      img.load()
      return np.array(img.convert("RGB"))
    except Exception:
      return None

  # --------------------------------------------------------------------
  # Processing
  # --------------------------------------------------------------------

  def _fv(self, k: str) -> float:
    return float(self.slider_vars[k].get())

  def _params_dict(self) -> dict:
    params = {key: var.get() for key, var in self.slider_vars.items()}
    params["tiling"] = bool(self.tiling_var.get())
    return params

  def _on_toggle_tiling(self):
    self._reprocess_normal()
    self._reprocess_spec()

  def _reprocess_normal(self, cascade: bool = True):
    """Apply normal-strength attenuation + frequency reweighting."""

    if self.normal.original is None:
      self.normal.modified = None
      self._update_tile("normal")
      return

    self.normal.modified = process_normal(
      to_engine_normal(self.normal.original,
                       source_is_directx=self.normal_convention_var.get() == "DirectX"),
      self._params_dict())
    self._update_tile("normal")

    # Heightmap depends on normalmap; re-derive unless the caller asked us
    # not to (e.g. when the normal was just *generated* from the heightmap,
    # to avoid a feedback loop).
    if cascade:
      self._reprocess_height()

  def _on_normal_convention(self):
    """Switching DirectX/OpenGL rebuilds the normalmap and the heightmap."""
    self._reprocess_normal()

  def _height_enabled(self) -> bool:
    """Whether heightmap generation/rendering/saving is enabled."""
    return self.generate_height_var.get()

  def _on_toggle_generate_height(self):
    """Enable/disable the heightmap tab's action buttons and re-run the
    pipeline so the tile and any dependent saves reflect the new state."""

    state = "normal" if self._height_enabled() else "disabled"
    self._h_gen_btn.config(state=state)
    self._h_save_btn.config(state=state)
    self._reprocess_height()

  def _reprocess_height(self):
    """Apply height-tab sliders. If a heightmap is already loaded
    (self.height.original), filter it in place; otherwise derive a fresh
    heightmap from the (modified or original) normalmap."""

    if not self._height_enabled():
      self.height.modified = None
      self.stats_var.set("")
      self._update_tile("height")
      self._reprocess_spec()
      return

    as_heightmap = self.height_convention_var.get() == "Heightmap"

    if self.height.original is not None:
      self.height.modified = apply_height_filters(
        self.height.original, self._params_dict(), as_heightmap=as_heightmap)
    else:
      src = self.normal.modified if self.normal.modified is not None \
        else self.normal.original
      if src is None:
        self.height.modified = None
        self._update_tile("height")
        return
      self.height.modified = process_height(
        src, self._params_dict(), as_heightmap=as_heightmap)

    std = float(np.std(self.height.modified))
    self.stats_var.set(f"height std: {std:.1f}")
    self._update_tile("height")
    self._reprocess_spec()

  def _generate_height_from_normal(self):
    """Replace the loaded heightmap with one freshly integrated from the
    current normalmap, then run the slider filters on top."""

    if not self._height_enabled():
      messagebox.showinfo("Info", "Heightmap generation is disabled.")
      return

    src = self.normal.modified if self.normal.modified is not None \
      else self.normal.original
    if src is None:
      messagebox.showinfo("Info", "No normalmap loaded.")
      return

    as_heightmap = self.height_convention_var.get() == "Heightmap"
    # Integrate at neutral filter settings so the integration result is
    # the new "original"; sliders then act on top via _reprocess_height.
    neutral = {"h_freq_cutoff": 0.3, "h_freq_low_gain": 1.0,
               "h_freq_high_gain": 1.0, "h_strength": 1.0}
    self.height.original = process_height(src, neutral,
                                          as_heightmap=as_heightmap)
    self._reprocess_height()

  def _reprocess_spec(self):
    """Generate specularmap from diffuse + height."""

    if self.diffuse.original is None:
      self.spec.modified = None
      self._update_tile("spec")
      return

    height_src = None
    if self._height_enabled():
      height_src = self.height.modified if self.height.modified is not None \
        else self.height.original
    self.spec.modified = process_spec(
      self.diffuse.original, height_src, self._params_dict())
    self._update_tile("spec")

  def _generate_normal_from_diffuse(self):
    if self.diffuse.original is None:
      messagebox.showinfo("Info", "No diffuse texture loaded.")
      return

    normals, height = normals_from_diffuse(
      self.diffuse.original,
      strength=self._fv("normal_strength"),
      cutoff=self._fv("n_freq_cutoff"),
      low_gain=self._fv("n_freq_low_gain"),
      high_gain=self._fv("n_freq_high_gain"),
      tiling=bool(self.tiling_var.get()),
    )
    # Treat the generated normals as the new "original" so that subsequent
    # re-processing stays consistent. They are in the engine's convention,
    # whatever the loaded source's was, so the source is now that.
    self.normal_convention_var.set(ENGINE_NORMAL_CONVENTION)
    self.normal.original = normals
    self.normal.modified = normals
    if self._height_enabled():
      self.height.original = height
      self.height.modified = height
    else:
      self.height.original = None
      self.height.modified = None
    if self.normal.path is None and self.base_path is not None \
        and self.base_name is not None:
      self.normal.path = self.base_path / (self.base_name + NORMAL_SUFFIX
                                           + NORMAL_EXT)
    if self._height_enabled() and self.height.path is None:
      self.height.path = self.normal.path
    self._update_all_tiles()
    self._reprocess_height()
    self._reprocess_spec()

  def _generate_normal_from_height(self):
    src = self.height.display()
    if src is None:
      messagebox.showinfo("Info", "No heightmap loaded.")
      return

    normals = normals_from_height(src, strength=self._fv("normal_strength"),
                                  tiling=bool(self.tiling_var.get()))
    # in the engine's convention, whatever the loaded source's was
    self.normal_convention_var.set(ENGINE_NORMAL_CONVENTION)
    self.normal.original = normals
    self.normal.modified = None
    if self.normal.path is None and self.base_path is not None \
        and self.base_name is not None:
      self.normal.path = self.base_path / (self.base_name + NORMAL_SUFFIX
                                           + NORMAL_EXT)
    self._reprocess_normal(cascade=False)
    self._reprocess_spec()

  def _sanitize_normal(self):
    """Replace 'dead' RGB pixels (those baked under low-alpha heightmap
    regions) with flat normal (128, 128, 255). The source baker often
    leaves junk normals where the heightmap is deeply concave; image
    viewers hide them via alpha compositing, but the engine sees them.
    Lerps RGB toward flat by (1 - alpha/threshold) where alpha < threshold."""

    if self.normal.original is None:
      messagebox.showinfo("Info", "No normalmap loaded.")
      return
    if self.height.original is None:
      messagebox.showinfo("Info",
                          "No heightmap (alpha) to drive sanitization.")
      return

    rgb = self.normal.original.astype(np.float32)
    h, w = rgb.shape[:2]
    if self.height.original.shape[:2] != (h, w):
      messagebox.showinfo("Info", "Heightmap size mismatch; cannot sanitize.")
      return

    THRESHOLD = 64.0  # alpha below this is considered "dead"
    alpha = self.height.original.astype(np.float32)
    weight = np.clip(1.0 - alpha / THRESHOLD, 0.0, 1.0)[..., None]

    flat = np.array([128.0, 128.0, 255.0], dtype=np.float32)
    sanitized = (1.0 - weight) * rgb + weight * flat
    sanitized = np.clip(sanitized, 0.0, 255.0).astype(np.uint8)

    affected = int((weight > 0).sum())
    print(f"Sanitize: blended {affected} pixels (alpha < {int(THRESHOLD)})"
          f" toward flat normal")

    self.normal.original = sanitized
    self._reprocess_normal()

  # --------------------------------------------------------------------
  # Display
  # --------------------------------------------------------------------

  def _update_all_tiles(self):
    for k in ("diffuse", "normal", "height", "spec"):
      self._update_tile(k)

  def _update_tile(self, key: str):
    asset: Asset = getattr(self, key)

    if key == "height" and not self._height_enabled():
      tile = self._tile_widgets[key]
      tile.config(image="", text="(disabled)")
      self._tile_photos.pop(key, None)
      return

    arr = asset.display()
    tile = self._tile_widgets[key]

    if arr is None:
      tile.config(image="", text=f"(no {key})")
      self._tile_photos.pop(key, None)
      return

    if arr.ndim == 2:
      img = Image.fromarray(arr, mode="L").convert("RGB")
    else:
      img = Image.fromarray(arr, mode="RGB")

    w, h = img.size
    scale = TILE_SIZE / max(w, h)
    if scale != 1.0:
      img = img.resize((int(w * scale), int(h * scale)), Image.LANCZOS)

    photo = ImageTk.PhotoImage(img, master=self.root)
    self._tile_photos[key] = photo
    tile.config(image=photo, text="")

  # --------------------------------------------------------------------
  # Saving
  # --------------------------------------------------------------------

  # --------------------------------------------------------------------
  # Presets
  # --------------------------------------------------------------------

  def _collect_preset(self) -> dict:
    """Snapshot all slider values + conventions into a dict."""
    preset = {
      "normal_convention": self.normal_convention_var.get(),
      "height_convention": self.height_convention_var.get(),
      "generate_height": self.generate_height_var.get(),
      "tiling": bool(self.tiling_var.get()),
      "params": {key: var.get() for key, var in self.slider_vars.items()},
    }
    return preset

  def _apply_preset(self, preset: dict):
    """Apply a preset dict to the UI variables. Unknown keys are ignored."""
    nc = preset.get("normal_convention")
    if nc in ("OpenGL", "DirectX"):
      self.normal_convention_var.set(nc)
    hc = preset.get("height_convention")
    if hc in ("Heightmap", "Depthmap"):
      self.height_convention_var.set(hc)
    # a preset without the key, as every one saved before it, tiles
    self.tiling_var.set(bool(preset.get("tiling", True)))
    if "generate_height" in preset:
      self.generate_height_var.set(bool(preset["generate_height"]))
      self._on_toggle_generate_height()
    for key, val in (preset.get("params") or {}).items():
      var = self.slider_vars.get(key)
      if var is not None:
        try:
          var.set(val)
        except Exception:
          pass
    # Re-derive everything that may have changed
    self._reprocess_normal()
    self._reprocess_spec()

  def _save_preset_dialog(self):
    initial = str(self.browser_dir / PRESET_FILENAME) if self.browser_dir \
      else PRESET_FILENAME
    path = filedialog.asksaveasfilename(
      title="Save preset", defaultextension=".json",
      initialfile=Path(initial).name,
      initialdir=str(Path(initial).parent),
      filetypes=[("JSON preset", "*.json")])
    if not path:
      return
    Path(path).write_text(json.dumps(self._collect_preset(), indent=2) + "\n")
    print(f"Preset: saved {path}")

  def _load_preset_dialog(self):
    initial = str(self.browser_dir) if self.browser_dir else "."
    path = filedialog.askopenfilename(
      title="Load preset",
      initialdir=initial,
      filetypes=[("JSON preset", "*.json")])
    if not path:
      return
    try:
      self._apply_preset(json.loads(Path(path).read_text()))
      print(f"Preset: loaded {path}")
    except Exception as exc:
      messagebox.showerror("Error", f"Failed to load preset:\n{exc}")

  def _save_normal(self):
    """Save the modified normalmap (RGB), preserving existing height (A).

    If heightmap generation is disabled, the normalmap is saved with no
    alpha channel at all (mode RGB), regardless of any height data that
    may be loaded or on disk."""

    normals = self.normal.modified if self.normal.modified is not None \
      else self.normal.original
    if normals is None:
      messagebox.showinfo("Info", "No normalmap to save.")
      return
    if self.base_path is None or self.base_name is None:
      messagebox.showinfo("Info", "No output location.")
      return

    out_path = self.normal.path or (
      self.base_path / (self.base_name + NORMAL_SUFFIX + NORMAL_EXT))
    h, w = normals.shape[:2]

    if not self._height_enabled():
      # No heightmap at all: save RGB only, dropping any alpha channel.
      Image.fromarray(normals, mode="RGB").save(out_path, optimize=True)
      print(f"Saved: {out_path.name} (no heightmap)")

      self.normal.path = out_path
      self.normal.original = normals
      self._update_tile("normal")
      self._refresh_thumb_for(out_path)
      return

    rgba = np.zeros((h, w, 4), dtype=np.uint8)
    # WYSIWYG: save exactly what's shown in the Modified tile.
    rgba[:, :, :3] = normals
    # Re-merge the current heightmap into the alpha channel so the .mat-
    # referenced file ends up with both the edited normal and the edited
    # height. Fall back to whatever's on disk, then a flat 255.
    height = self.height.modified if self.height.modified is not None \
      else self.height.original
    if height is not None and height.shape[:2] == (h, w):
      rgba[:, :, 3] = height
    else:
      rgba[:, :, 3] = self._existing_alpha(out_path, w, h)

    if self.tiling_var.get():
      rgba = fix_tiling_borders_rgba(rgba)
    Image.fromarray(rgba, mode="RGBA").save(out_path, optimize=True)
    print(f"Saved: {out_path.name}")

    self.normal.path = out_path
    self.normal.original = normals
    self._update_tile("normal")
    self._refresh_thumb_for(out_path)

  def _save_height(self):
    """Save the modified heightmap (A), preserving existing normal (RGB)."""

    if not self._height_enabled():
      messagebox.showinfo("Info", "Heightmap generation is disabled.")
      return

    height = self.height.modified if self.height.modified is not None \
      else self.height.original
    if height is None:
      messagebox.showinfo("Info", "No heightmap to save.")
      return
    if self.base_path is None or self.base_name is None:
      messagebox.showinfo("Info", "No output location.")
      return

    out_path = self.height.path or self.normal.path or (
      self.base_path / (self.base_name + NORMAL_SUFFIX + NORMAL_EXT))
    h, w = height.shape[:2]
    rgba = np.zeros((h, w, 4), dtype=np.uint8)
    rgba[:, :, :3] = self._existing_rgb(out_path, w, h)
    rgba[:, :, 3] = height

    if self.tiling_var.get():
      rgba = fix_tiling_borders_rgba(rgba)
    Image.fromarray(rgba, mode="RGBA").save(out_path, optimize=True)
    print(f"Saved: {out_path.name}")

    self.height.path = out_path
    self.height.original = height
    self._update_tile("height")
    self._refresh_thumb_for(out_path)

  def _existing_alpha(self, path: Path, w: int, h: int) -> np.ndarray:
    """Return alpha channel of existing PNG at (w,h), or 255 if missing."""
    if path.exists():
      try:
        img = np.array(Image.open(path).convert("RGBA"))
        a = img[:, :, 3]
        if a.shape != (h, w):
          a = cv2.resize(a, (w, h), interpolation=cv2.INTER_LINEAR)
        return a
      except Exception:
        pass
    return np.full((h, w), 255, dtype=np.uint8)

  def _existing_rgb(self, path: Path, w: int, h: int) -> np.ndarray:
    """Return RGB channels of existing PNG at (w,h), or flat normal if missing."""
    if path.exists():
      try:
        img = np.array(Image.open(path).convert("RGBA"))
        rgb = img[:, :, :3]
        if rgb.shape[:2] != (h, w):
          rgb = cv2.resize(rgb, (w, h), interpolation=cv2.INTER_LINEAR)
        return rgb
      except Exception:
        pass
    flat = np.zeros((h, w, 3), dtype=np.uint8)
    flat[:, :, 0] = 128
    flat[:, :, 1] = 128
    flat[:, :, 2] = 255
    return flat

  def _save_spec(self):
    """Save the modified specularmap as a JPG."""

    spec = self.spec.modified if self.spec.modified is not None \
      else self.spec.original
    if spec is None:
      messagebox.showinfo("Info", "No specularmap to save.")
      return
    if self.base_path is None or self.base_name is None:
      messagebox.showinfo("Info", "No output location.")
      return

    if spec.ndim == 2:
      img = Image.fromarray(spec, mode="L").convert("RGB")
    else:
      img = Image.fromarray(spec, mode="RGB")

    out_path = self.spec.path or (
      self.base_path / (self.base_name + SPEC_SUFFIX + SPEC_EXT))
    img.save(out_path, quality=92, optimize=True)
    print(f"Saved: {out_path.name}")

    self.spec.path = out_path
    self.spec.original = np.array(img)
    self._update_tile("spec")
    self._refresh_thumb_for(out_path)

  # --------------------------------------------------------------------
  # Browser auto-refresh
  # --------------------------------------------------------------------

  def _refresh_thumb_for(self, path: Path):
    lbl = self._thumb_path_map.get(path)
    if lbl is None:
      # File is new in the directory; trigger a poll
      self.root.after(50, self._poll_directory_now)
      return

    # Re-decode the image so the thumbnail reflects what's now on disk.
    result = self._decode_thumbnail(path)
    if result is None:
      return
    img, has_alpha_height = result
    photo = ImageTk.PhotoImage(img, master=self.root)
    self._thumb_photos[path] = photo
    lbl.config(image=photo)

    needs_height = _is_normal_map(path) and not has_alpha_height
    lbl._needs_height = needs_height
    lbl._default_highlight = "#cc3333" if needs_height else "#1e1e1e"
    border_color = "#cc3333" if needs_height else "#1e1e1e"
    lbl.config(bg=border_color, padx=3 if needs_height else 0,
               pady=3 if needs_height else 0)
    if lbl is self._selected_thumb:
      lbl.config(highlightbackground="#5090dc", highlightthickness=3)
    else:
      lbl.config(highlightbackground=lbl._default_highlight,
                 highlightthickness=3 if needs_height else 0)

  def _poll_directory(self):
    self._poll_directory_now()
    self.root.after(1000, self._poll_directory)

  def _poll_directory_now(self):
    if self.browser_dir is None or not self.browser_dir.is_dir():
      return
    files = []
    for ext in ("*.tga", "*.png", "*.jpg", "*.jpeg"):
      files.extend(self.browser_dir.rglob(ext))
    files = sorted(files)
    if files != self._all_browser_files:
      self._all_browser_files = files
      self._incremental_update(self._filter_files(files))

  def _incremental_update(self, new_files: list[Path] | None = None):
    if new_files is None:
      new_files = self._filter_files(self._all_browser_files)
    self.browser_files = new_files
    self.browser_count_var.set(f"{len(self.browser_files)} textures")
    self._sync_browser_view()


# ---------------------------------------------------------------------------
# Batch CLI
# ---------------------------------------------------------------------------

def _load_image_rgb(path: Path) -> np.ndarray | None:
  if not path.is_file():
    return None
  try:
    img = Image.open(path)
    img.load()
    return np.array(img.convert("RGB"))
  except Exception as exc:
    print(f"  ! load failed {path.name}: {exc}", file=sys.stderr)
    return None


def _load_normal_rgba(path: Path) -> tuple[np.ndarray, np.ndarray] | None:
  """Returns (rgb, alpha) from a normalmap PNG, or (rgb, 255-filled) if no alpha."""
  if not path.is_file():
    return None
  try:
    img = Image.open(path)
    img.load()
    rgb = np.array(img.convert("RGB"))
    if img.mode in ("RGBA", "LA", "PA"):
      alpha = np.array(img.split()[-1])
    else:
      alpha = np.full(rgb.shape[:2], 255, dtype=np.uint8)
    return rgb, alpha
  except Exception as exc:
    print(f"  ! load failed {path.name}: {exc}", file=sys.stderr)
    return None


def _save_normal_rgba(out_path: Path, normal_rgb: np.ndarray,
                      height_a: np.ndarray, tiling: bool = True):
  h, w = normal_rgb.shape[:2]
  if height_a.shape != (h, w):
    height_a = cv2.resize(height_a, (w, h), interpolation=cv2.INTER_LINEAR)
  rgba = np.zeros((h, w, 4), dtype=np.uint8)
  # WYSIWYG: pipeline already produces the bytes we want on disk.
  rgba[:, :, :3] = normal_rgb
  rgba[:, :, 3] = height_a
  if tiling:
    rgba = fix_tiling_borders_rgba(rgba)
  Image.fromarray(rgba, mode="RGBA").save(out_path, optimize=True)


def _save_normal_rgb(out_path: Path, normal_rgb: np.ndarray):
  """Save a normalmap with no alpha channel at all (heightmap disabled)."""
  Image.fromarray(normal_rgb, mode="RGB").save(out_path, optimize=True)


def _save_spec_jpg(out_path: Path, spec: np.ndarray):
  if spec.ndim == 2:
    img = Image.fromarray(spec, mode="L").convert("RGB")
  else:
    img = Image.fromarray(spec, mode="RGB")
  img.save(out_path, quality=92, optimize=True)


def _save_rgba_png(out_path: Path, rgba: np.ndarray):
  Image.fromarray(rgba, mode="RGBA" if rgba.shape[2] == 4 else "RGB").save(out_path, optimize=True)


def _replace_siblings(out_path: Path):
  """Remove the same map in another format, which would otherwise ship beside the new one."""
  for ext in (".jpg", ".jpeg", ".png", ".tga"):
    other = out_path.with_suffix(ext)
    if other != out_path and other.is_file():
      other.unlink()


# A model's estimates for a texture are files in a folder that mirrors the textures': for
# textures/quake2/crate.jpg, <estimates>/quake2/crate.albedo.png and so on. Whatever made them, matfu
# reads them alike. The normal estimate is in the engine's convention already.
ESTIMATES = ("albedo", "metal", "rough", "normal", "normal2")


def _mirrored(root: Path | None, parent: Path) -> Path | None:
  """`parent`'s place under `root`, a folder that mirrors the textures' root."""
  if root is None:
    return None
  textures = _textures_root(parent)
  return root / parent.relative_to(textures) if textures else root


def _load_estimates(folder: Path | None, base: str) -> dict[str, np.ndarray]:
  found = {}
  if folder is None:
    return found
  for kind in ESTIMATES:
    path = folder / f"{base}.{kind}.png"
    if path.is_file():
      img = Image.open(path)
      if kind in ("albedo", "normal", "normal2"):
        found[kind] = np.array(img.convert("RGB"))
      else:
        found[kind] = np.array(img.convert("L")).astype(np.float32) / 255.0
  return found


def _enumerate_bases(directory: Path) -> list[tuple[str, Path]]:
  """Discover (base, parent) pairs by scanning for diffuse files."""
  bases: dict[tuple[Path, str], None] = {}
  for ext in DIFFUSE_EXTS:
    for path in directory.rglob(f"*{ext}"):
      if _is_normal_map(path) or _is_spec_map(path):
        continue
      bases[(path.parent, path.stem)] = None
  return [(stem, parent) for (parent, stem) in bases]


def cmd_batch(args) -> int:
  preset = json.loads(Path(args.preset).read_text())
  params = dict(preset.get("params") or {})
  # what was chosen for one texture, over the folder's: {"textures": {"crate": {"s_metal_gain": 0.5}}}
  per_texture = preset.get("textures") or {}
  estimates_root = Path(args.estimates).expanduser() if getattr(args, "estimates", None) else None
  originals_root = Path(args.originals).expanduser() if getattr(args, "originals", None) else None
  replace = getattr(args, "replace", False)
  # a preset without the key tiles, as every one saved before it; --no-tiling overrides it
  tiling = bool(preset.get("tiling", True)) and not getattr(args, "no_tiling", False)
  params["tiling"] = tiling
  source_is_directx = preset.get("normal_convention", "OpenGL") == "DirectX"
  as_heightmap = preset.get("height_convention", "Heightmap") == "Heightmap"
  generate_height = bool(preset.get("generate_height", True))
  save_set = set(s.strip() for s in args.save.split(",") if s.strip())
  unknown = save_set - {"diffuse", "normal", "height", "spec"}
  if unknown:
    print(f"Unknown --save targets: {', '.join(unknown)}", file=sys.stderr)
    return 2
  if not generate_height:
    # Heightmap generation is disabled: never write a height/alpha channel.
    save_set.discard("height")

  if args.directory:
    bases = _enumerate_bases(Path(args.directory).expanduser())
  elif args.files:
    bases = []
    for f in args.files:
      p = Path(f).expanduser()
      bases.append((_base_of(p), p.parent))
  else:
    print("--directory or --files required", file=sys.stderr)
    return 2

  if args.filter:
    needle = args.filter.lower()
    bases = [b for b in bases if needle in b[0].lower()]

  print(f"Batch: {len(bases)} candidates  "
        f"(normal={preset.get('normal_convention')}, "
        f"height={preset.get('height_convention')}, "
        f"generate_height={generate_height}, "
        f"save={','.join(sorted(save_set))})")

  ok = 0
  skipped = 0
  folder_params, folder_tiling, all_saves = params, tiling, save_set
  for base, parent in sorted(bases):
    own = per_texture.get(base) or {}
    # a folder's own version of a material, {"materials": {"metal": {"s_metal_tint": 0.8}}}: Quake's metal
    # is not a factory's
    kind = (preset.get("materials") or {}).get(str(own.get("material", folder_params.get("material", ""))), {})
    params = material_params({**folder_params, **kind, **own})
    if "specularity" in own and "specularity_mean" not in own:
      params.pop("specularity_mean", None)  # a texture's own specularity is the one written
    tiling = bool(params.get("tiling", folder_tiling)) and not getattr(args, "no_tiling", False)
    params["tiling"] = tiling
    # the diffusemap is read from the originals, where they are given: a pass never reads its own output
    source_parent = _mirrored(originals_root, parent) or parent
    diffuse_path = _find_diffuse(source_parent, base)
    estimates = _load_estimates(_mirrored(estimates_root, parent), base)
    gloss = bool(estimates) or bool(preset.get("gloss", False))
    # the maps take the material's name, which is the diffusemap's unless a .mat of another name wears it
    mat_path = _material_of(parent, base)
    normal_path = parent / (mat_path.stem + NORMAL_SUFFIX + NORMAL_EXT)
    spec_path = parent / (mat_path.stem + SPEC_SUFFIX + (".png" if gloss else SPEC_EXT))
    # "n_source": "keep" leaves the normalmap and the heightmap that the texture has as they are, where a
    # person made them and they are better than an estimate; cavities are still read from that heightmap
    keep = params.get("n_source") == "keep"
    save_set = all_saves - {"normal", "height"} if keep else all_saves
    # A material may borrow another's normalmap or specularmap: the color variants of one texture share
    # them. It goes on borrowing, and the map is made with the texture that owns it, not here. A map of
    # the material's own under another name (wizmet1_2_own) is written under that name.
    # "own_maps": true ends the borrowing: the texture gets a normalmap and a specularmap of its own, by its
    # own name, and its .mat no longer names another's
    own_maps = bool(params.get("own_maps", False))
    named = _parse_mat(mat_path) if mat_path.is_file() and not own_maps else {}
    for key, target in (("normalmap", "normal"), ("specularmap", "spec")):
      stem = named.get(key, "").split("/")[-1]
      if not stem:
        continue
      if stem.startswith(mat_path.stem):
        # the renderer looks for the name with the map's suffix before the bare name (material.c): a .mat
        # that says "specularmap quake/cop4_5_own" wears cop4_5_own_spec
        if key == "specularmap":
          spec_path = parent / (stem + ("" if stem.endswith(SPEC_SUFFIX) else SPEC_SUFFIX) + spec_path.suffix)
        else:
          normal_path = parent / (stem + ("" if stem.endswith(NORMAL_SUFFIX) else NORMAL_SUFFIX) + NORMAL_EXT)
      else:
        save_set = save_set - ({"normal", "height"} if target == "normal" else {"spec"})

    # Need a normal source for normal/height save targets
    needs_normal_src = bool({"normal", "height"} & save_set)
    needs_diffuse = bool({"spec", "diffuse"} & save_set)

    diffuse = None
    if needs_diffuse or "normal" in estimates:
      if diffuse_path is None:
        if needs_diffuse:
          print(f"  - {base}: no diffuse, skipping spec")
      else:
        diffuse = _load_image_rgb(diffuse_path)

    norm_rgb = None
    norm_alpha = None
    generated = None
    if keep:
      kept = _resolve_mat_assets(parent, mat_path.stem).get("normalmap") or normal_path
      loaded = _load_normal_rgba(kept)
      if loaded is not None:
        norm_alpha = loaded[1]
    if needs_normal_src and "normal" in estimates:
      norm_rgb = estimates["normal"]
      norm_alpha = np.full(norm_rgb.shape[:2], 255, dtype=np.uint8)
    elif needs_normal_src and args.from_diffuse:
      if diffuse_path is None:
        print(f"  - {base}: no diffuse, skipping")
        skipped += 1
        continue
      generated = normals_from_diffuse(
        _load_image_rgb(diffuse_path),
        strength=float(params.get("normal_strength", 1.0)),
        cutoff=float(params.get("n_freq_cutoff", 0.5)),
        low_gain=float(params.get("n_freq_low_gain", 1.0)),
        high_gain=float(params.get("n_freq_high_gain", 1.0)),
        tiling=tiling)
    elif needs_normal_src:
      kept = _resolve_mat_assets(source_parent, mat_path.stem).get("normalmap") \
        or source_parent / normal_path.name
      loaded = _load_normal_rgba(kept)
      if loaded is None:
        print(f"  - {base}: no normalmap, skipping")
        skipped += 1
        continue
      norm_rgb, norm_alpha = loaded

    # Process pipeline
    proc_normal = None
    proc_height = None
    if generated is not None:
      proc_normal, height = generated
      if generate_height:
        proc_height = apply_height_filters(height, params, as_heightmap=as_heightmap)
      norm_rgb = proc_normal
      norm_alpha = proc_height
    elif norm_rgb is not None:
      if "normal" in estimates:
        if diffuse is not None:
          norm_rgb = _as_size(norm_rgb, diffuse)
        if "normal2" in estimates and float(params.get("n_structure", 0.0)) > 1e-3:
          norm_rgb = add_structure(norm_rgb, estimates["normal2"], float(params["n_structure"]))
        proc_normal = process_normal(norm_rgb, params)
      else:
        proc_normal = process_normal(
          to_engine_normal(norm_rgb, source_is_directx=source_is_directx), params)
      if generate_height:
        proc_height = process_height(proc_normal, params, as_heightmap=as_heightmap)

    gain = 1.0
    glow = None
    if diffuse is not None and gloss:
      glow = _load_glow(source_parent, base, diffuse, float(params.get("d_glow_above", 0.0)))
      if glow is not None:
        glow = _as_size(glow, diffuse)
      gain = brighten_gain(diffuse, params, glow)
    proc_diffuse = None
    if diffuse is not None and "albedo" in estimates:
      proc_diffuse = delight_diffuse(
        diffuse, estimates["albedo"],
        low=float(params.get("d_low", 1.0)), high=float(params.get("d_high", 0.0)),
        cutoff=float(params.get("d_cutoff", 0.1)), chroma=float(params.get("d_chroma", 0.0)),
        tiling=tiling)

    proc_spec = None
    if diffuse is not None and "spec" in save_set:
      height_for_spec = None
      if generate_height:
        height_for_spec = proc_height if proc_height is not None else norm_alpha
      if gloss:
        # a texel is judged by its unlit color, where there is one, before its metal is darkened
        proc_spec = compose_specular(proc_diffuse if proc_diffuse is not None else diffuse,
                                     estimates.get("metal"), estimates.get("rough"),
                                     height_for_spec, params)
      else:
        proc_spec = process_spec(diffuse, height_for_spec, params)

    # Write
    actions = []
    if "normal" in save_set or "height" in save_set:
      out_normal = proc_normal if "normal" in save_set else norm_rgb
      actions.append(f"-> {normal_path.name}")
      if not args.dry_run:
        if generate_height:
          out_height = proc_height if "height" in save_set else norm_alpha
          _save_normal_rgba(normal_path, out_normal, out_height, tiling)
        else:
          _save_normal_rgb(normal_path, out_normal)

    if "spec" in save_set and proc_spec is not None:
      actions.append(f"-> {spec_path.name}")
      if not args.dry_run:
        if gloss:
          _save_rgba_png(spec_path, proc_spec)
        else:
          _save_spec_jpg(spec_path, proc_spec)
        if replace:
          _replace_siblings(spec_path)

    if "diffuse" in save_set and (proc_diffuse is not None or (gloss and diffuse is not None)):
      out_diffuse = parent / (base + "." + getattr(args, "diffuse_format", "png"))
      # a diffusemap with holes in it (a chain-link fence, a cobweb) keeps them: it stays a PNG, whatever
      # format was asked for, and its alpha is the original's
      holes = None
      with Image.open(diffuse_path) as src:
        if "A" in src.getbands():
          alpha = np.array(src.getchannel("A"))
          if int(alpha.min()) < 255:
            holes = alpha
            out_diffuse = parent / (base + ".png")
      actions.append(f"-> {out_diffuse.name}")
      if not args.dry_run:
        out = brighten(proc_diffuse if proc_diffuse is not None else diffuse, gain, glow,
                       seed=sum(base.encode()))
        out = darken_metal(out, estimates.get("metal"), params)
        if abs(gain - 1.0) > 1e-3:
          actions.append(f"gain {gain:.2f}")
        if holes is not None:
          out = np.dstack([out[:, :, :3], holes])
        if out_diffuse.suffix == ".jpg":
          # no chroma subsampling: a rust stain's edge stays where it is
          Image.fromarray(out, mode="RGB").save(out_diffuse, quality=95, subsampling=0, optimize=True)
        else:
          _save_rgba_png(out_diffuse, out)
        if replace:
          _replace_siblings(out_diffuse)

    if getattr(args, "mat", False) and actions:
      # the material reads the maps beside it, by its own name, and takes what was chosen for it
      values = {k: f"{float(params[k]):.2f}" for k in ("roughness", "specularity", "parallax") if k in params}
      if "specularity_mean" in params and gloss:
        # a specularity that was chosen by eye on a specularmap without gloss, which reads as 1: the
        # texture's average gloss gives the same highlight. A material that borrows its specularmap
        # reads the one on disk, which is this run's if its owner's name sorts before its own
        mean = None
        if proc_spec is not None and spec_path.is_file():
          mean = float(proc_spec[:, :, 3].mean()) / 255.0
        else:
          borrowed = _resolve_mat_assets(parent, mat_path.stem).get("specularmap")
          if borrowed is not None and borrowed.is_file():
            alpha = Image.open(borrowed).convert("RGBA").getchannel("A")
            mean = float(np.asarray(alpha).mean()) / 255.0
        if mean is not None:
          values["specularity"] = f"{float(params['specularity_mean']) / max(mean, 0.05):.2f}"
      actions.append(f"-> {mat_path.name}")
      if not args.dry_run:
        textures = _textures_root(parent)
        rel = (parent.relative_to(textures).as_posix() + "/") if textures else ""
        if "normal" not in save_set:
          values.pop("roughness", None)  # it scales the slopes of the normalmap, which is kept or borrowed
        update_mat(mat_path, rel + base, values,
                   drop=("hardness", "normalmap", "specularmap") if own_maps else ("hardness",))

    if actions:
      print(f"  + {base}  {' '.join(actions)}")
      ok += 1
    else:
      skipped += 1

  print(f"Done: {ok} written, {skipped} skipped"
        + (" (dry run)" if args.dry_run else ""))
  return 0


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

def cmd_gui(args) -> int:
  root = tk.Tk()
  app = NormalmapFuApp(root)

  directory = Path(args.directory).expanduser() if args.directory else None
  files = [Path(f).expanduser() for f in (args.files or [])]

  if directory and directory.is_dir():
    root.after(100, lambda: app._set_directory(directory))
  elif files and files[0].is_file():
    root.after(100, lambda: app._set_directory(files[0].parent))

  if files and files[0].is_file():
    root.after(200, lambda: app._load_set(files[0]))

  root.mainloop()
  return 0


def main() -> int:
  import argparse
  parser = argparse.ArgumentParser(
    prog="mat-fu",
    description="Author Quetoo per-pixel material assets (normal/height/spec).")
  sub = parser.add_subparsers(dest="cmd")

  gui = sub.add_parser("gui", help="Launch the GUI (default).")
  gui.add_argument("-d", "--directory")
  gui.add_argument("files", nargs="*")
  gui.set_defaults(func=cmd_gui)

  batch = sub.add_parser("batch", help="Reprocess assets headlessly.")
  batch.add_argument("--preset", required=True,
                     help="Path to preset .json (saved from the GUI).")
  group = batch.add_mutually_exclusive_group()
  group.add_argument("-d", "--directory",
                     help="Recursively process all bases under this directory.")
  group.add_argument("--files", nargs="+",
                     help="Explicit list of files (any of diffuse/norm/spec).")
  batch.add_argument("--save", default="normal,height,spec",
                     help="Comma-separated list of {diffuse,normal,height,spec}.")
  batch.add_argument("--estimates",
                     help="A folder that mirrors the textures', of a model's estimates: <base>.albedo.png, "
                          ".metal.png, .rough.png and .normal.png. With them the diffusemap is unlit, and the "
                          "specularmap is a PNG of reflectance with gloss in its alpha.")
  batch.add_argument("--originals",
                     help="A folder that mirrors the textures', of the diffusemaps to read in place of those "
                          "beside the outputs, so that a pass never reads what an earlier one wrote.")
  batch.add_argument("--diffuse-format", choices=("png", "jpg"), default="png",
                     help="The format that a diffusemap is written in: jpg is quality 95 without chroma subsampling.")
  batch.add_argument("--mat", action="store_true",
                     help="Write each texture's .mat: the roughness, specularity and parallax chosen for it. A "
                          "normalmap or specularmap that it borrows from another texture stays borrowed.")
  batch.add_argument("--replace", action="store_true",
                     help="Remove a written map's sibling in another format (crate_spec.jpg beside crate_spec.png).")
  batch.add_argument("--filter",
                     help="Only process bases whose name contains this substring.")
  batch.add_argument("--from-diffuse", action="store_true",
                     help="Generate normals from the diffuse, as the GUI's Generate from diffuse "
                          "then Save, instead of reprocessing the existing normalmap.")
  batch.add_argument("--no-tiling", action="store_true",
                     help="The textures do not tile (an aircraft's sheet): take nothing from the opposite edge.")
  batch.add_argument("--dry-run", action="store_true",
                     help="Report what would be written without writing.")
  batch.set_defaults(func=cmd_batch)

  # Default to GUI when no subcommand given.  Preserve backward-compatible
  # `--directory PATH` and bare-file forms by falling through to gui parsing.
  argv = sys.argv[1:]
  if not argv or argv[0] not in ("gui", "batch", "-h", "--help"):
    argv = ["gui", *argv]
  args = parser.parse_args(argv)
  return args.func(args) or 0


if __name__ == "__main__":
  sys.exit(main())
