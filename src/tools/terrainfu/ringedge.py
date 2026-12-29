"""Ease a map's ground into its ring's at the map's edge, for `terrainfu ground --edge-ring`.

The map's ground is painted at about 2 units a texel and the ring's, over the whole world, at 8, from a parcel table of its own, so that
at the edge a step shows twice: the colours of the fields change, and the ground goes soft. Over the outermost `ease` units of the
map, a ramp from nothing inside to one at the edge takes the map's colour to the ring's, by the ratio of the two images' low
passes, so that the map's detail stays and its fields take on the ring's colour, and (`soften`) takes the detail itself away, by the
share `soften` of the way to the ring's own softness.
"""

import numpy as np


def ramp(pixels: int, texel: float, ease: float) -> np.ndarray:
  """The weight along an axis of a square of `pixels` texels, 1 at its two ends and 0 from `ease` units in, smooth between."""
  d = np.minimum(np.arange(pixels) + 0.5, pixels - np.arange(pixels) - 0.5) * texel
  t = np.clip(1.0 - d / ease, 0.0, 1.0)
  return (t * t * (3.0 - 2.0 * t)).astype(np.float32)


def ease_into_ring(rgb, size: float, ring, ring_size: float, ease: float, soften: float = 0.0, blur: float = 24.0, relief: float = None):
  """`rgb`, the map's ground over `size` units as floats from 0 to 1, eased into `ring`, the ring's over `ring_size`, near its edge.
  `blur` is the scale in units that the two images' colours are compared at: a field's, not a furrow's."""
  from PIL import Image
  from .par import gaussian_filter
  Image.MAX_IMAGE_PIXELS = None
  pixels = rgb.shape[0]
  texel = size / pixels
  wx = ramp(pixels, texel, ease)
  weight = np.maximum(wx[None, :], wx[:, None])
  # the ring's colours where the map lies, on the map's texels
  with Image.open(ring) as image:
    image = image.convert("RGB")
    side = image.size[0]
    scale = side / ring_size
    lo, hi = (ring_size - size) / 2.0 * scale, (ring_size + size) / 2.0 * scale
    there = np.asarray(image.crop((int(round(lo)), int(round(lo)), int(round(hi)), int(round(hi)))).resize((pixels, pixels), Image.BILINEAR),
                       dtype=np.float32) / 255.0
  sigma = blur / texel
  own, theirs = gaussian_filter(rgb, (sigma, sigma, 0)), gaussian_filter(there, (sigma, sigma, 0))
  ratio = np.clip(theirs / np.maximum(own, 1e-3), 0.5, 2.0)
  eased = rgb * ratio ** weight[..., None]
  if soften > 0:
    # as soft as a texel of the ring's: a box of its width is a Gaussian of a third of it
    soft_sigma = max(0.5, (ring_size / side) / texel / 3.0)
    softer = gaussian_filter(eased, (soft_sigma, soft_sigma, 0))
    share = (soften * weight)[..., None]
    eased = eased * (1.0 - share) + softer * share
  return np.clip(eased, 0.0, 1.0).astype(np.float32)
