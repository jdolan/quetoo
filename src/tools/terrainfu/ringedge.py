"""The two grounds of a map and its ring meet at the map's edge, and are made to fit there: `terrainfu ground --edge-soften` for the map's
ground, and `--edge-map` for the ring's.

The map's ground is painted at about 2 units a texel and the ring's, over the whole world, at 8, so that at the edge a step shows twice: the
ground goes soft, and a field that the two paint in two colours changes colour in a straight line along the edge.

The map's own ground keeps its colours and, over its outermost `ease` units, takes the share `soften` of the way to the softness of a texel of the
ring's (`soften_at_edge`). The ring's ground takes the map's colours in the parcels that cross the edge (`carry_onto_ring`): where a field of
the map reaches the edge, the ring's painting of the same field beyond it is brought to the colour that the map has there, out to `reach` units,
and a field that begins beyond the edge, which the map knows nothing of, is left as it was painted.
"""

import math

import numpy as np


def ramp(pixels: int, texel: float, ease: float) -> np.ndarray:
  """The weight along an axis of a square of `pixels` texels, 1 at its two ends and 0 from `ease` units in, smooth between."""
  d = np.minimum(np.arange(pixels) + 0.5, pixels - np.arange(pixels) - 0.5) * texel
  t = np.clip(1.0 - d / ease, 0.0, 1.0)
  return (t * t * (3.0 - 2.0 * t)).astype(np.float32)


def soften_at_edge(rgb, size: float, ring_size: float, ring_pixels: int, ease: float, soften: float, win=None):
  """`rgb`, the map's ground over `size` units as floats from 0 to 1, softened near its edge: over the outermost `ease` units, a ramp from
  nothing inside to one at the edge takes the share `soften` of the way to a texel of the ring's, `ring_size` units over `ring_pixels`
  texels (a box of its width is a Gaussian of a third of it). `win`, a window of the picture that `rgb` holds the part of, softens that part as the whole is."""
  from .par import gaussian_filter
  pixels = rgb.shape[0] if win is None else win.pixels
  texel = size / pixels
  wx = ramp(pixels, texel, ease)
  weight = np.maximum(wx[None, :], wx[:, None]) if win is None else np.maximum(wx[None, win.c0:win.c1], wx[win.r0:win.r1, None])
  soft_sigma = max(0.5, (ring_size / ring_pixels) / texel / 3.0)
  softer = gaussian_filter(rgb, (soft_sigma, soft_sigma, 0))
  share = (soften * weight)[..., None]
  return np.clip(rgb * (1.0 - share) + softer * share, 0.0, 1.0).astype(np.float32)


CARRY_SLOPE = (20.0, 32.0)   # degrees: the map's colour is carried onto no steeper land than this, which is rock and wood by its own rule, not a field's


def steepness(heights, z_range, ring_size: float, pixels: int, slope=CARRY_SLOPE) -> np.ndarray:
  """How steep the ring's land is, from 0 (gentler than `slope`'s first, in degrees) to 1 (steeper than its second), at `pixels` square: `heights`, the world's, as
  floats from 0 to 1 over `z_range`, `ring_size` units across."""
  from PIL import Image
  from .par import gaussian_filter
  from toolcommon import smoothstep
  texel = ring_size / heights.shape[0]
  z = z_range[0] + (z_range[1] - z_range[0]) * np.asarray(heights, dtype=np.float32)
  z = gaussian_filter(z, (1.5, 1.5))
  gy, gx = np.gradient(z, texel)
  degrees = np.degrees(np.arctan(np.hypot(gx, gy))).astype(np.float32)
  del z, gx, gy
  if degrees.shape[0] != pixels:
    degrees = np.asarray(Image.fromarray(degrees, "F").resize((pixels, pixels), Image.BILINEAR))
  return smoothstep(slope[0], slope[1], degrees).astype(np.float32)


def carry_onto_ring(rgb, ring_size: float, ground, size: float, reach: float, blur: float = 24.0, likeness: float = 0.10, keep=None, steep=None,
                    narrow: float = 4.0, share: float = 0.12):
  """`rgb`, the ring's ground over `ring_size` units as floats from 0 to 1 (changed in place, and returned), with the colours of the map's own
  `ground`, a path or an array of bytes, an image over `size` units in the middle of it, carried out past the map's edge.

  A texel beyond the edge belongs to the parcel that the nearest point of the edge does, if its colour, at the scale of `blur` units, is within
  `likeness` of that point's: a field that goes on, the same on both sides. The ring's painting of that point and the map's differ by a ratio,
  and the texel takes that ratio, less and less of it out to `reach` units, by a smooth ramp, so that the ring's own grain stays and its colour
  is the map's. A texel of another parcel is not moved, and nor is any texel inside the map.

  `keep`, the ring's size square of floats from 0 to 1, is the share of each texel that is left as the ring painted it: the water. What the map's
  ground has where a river is is not what is drawn there, for the river's own brush covers it, so that a colour carried onto the ring's river
  is one that nobody sees on the map, and the river's two colours part at the edge.

  `steep`, the same size, is how steep the land is, from 0 to 1 (`steepness`): a steep face is the ring's own, rock or wood by the painter's rule at its height,
  and a colour that the map has at its foot, in a gorge, is not pulled up it in streaks.

  A road or a railway's bed that meets the edge is no parcel's colour, and is not carried as one, a pale strip out to the reach: the map's colour at
  a point of the edge is held to within `share` of what it is at `narrow` times the scale of `blur`, which a field's is and a feature a few units wide is not."""
  from PIL import Image
  from .par import gaussian_filter
  Image.MAX_IMAGE_PIXELS = None
  pixels = rgb.shape[0]
  texel = ring_size / pixels
  r0 = int(round((ring_size - size) / 2.0 / texel))
  r1 = int(round((ring_size + size) / 2.0 / texel))
  n = r1 - r0
  span = int(math.ceil(reach / texel)) + 1
  w0, w1 = max(r0 - span, 0), min(r1 + span, pixels)
  window = rgb[w0:w1, w0:w1]
  if isinstance(ground, np.ndarray):
    there = np.asarray(Image.fromarray(ground, "RGB").resize((n, n), Image.BOX), dtype=np.float32) / 255.0
  else:
    with Image.open(ground) as image:
      there = np.asarray(image.convert("RGB").resize((n, n), Image.BOX), dtype=np.float32) / 255.0
  sigma = blur / texel
  own = gaussian_filter(window, (sigma, sigma, 0))
  mine = gaussian_filter(there, (sigma, sigma, 0))
  wide = gaussian_filter(there, (sigma * narrow, sigma * narrow, 0))
  mine = np.clip(mine, wide * (1.0 - share), wide * (1.0 + share))
  # the nearest texel of the map's square to each texel of the window, and how far the texel is from it
  a, b = r0 - w0, r1 - w0
  index = np.arange(w1 - w0)
  near = np.clip(index, a, b - 1)
  rows, cols = np.meshgrid(index, index, indexing="ij")
  qr, qc = near[rows], near[cols]
  away = np.hypot(rows - qr, cols - qc) * texel
  edge = own[qr, qc]
  alike = np.exp(-np.square(np.linalg.norm(own - edge, axis=2) / likeness))
  t = np.clip(1.0 - away / reach, 0.0, 1.0)
  weight = np.where(away > 0, alike * t * t * (3.0 - 2.0 * t), 0.0).astype(np.float32)
  if keep is not None:
    weight *= 1.0 - keep[w0:w1, w0:w1]
  if steep is not None:
    weight *= 1.0 - steep[w0:w1, w0:w1]
  ratio = np.clip(mine[qr - a, qc - a] / np.maximum(edge, 1e-3), 0.5, 2.0)
  window *= ratio ** weight[..., None]
  np.clip(window, 0.0, 1.0, out=window)
  return rgb
