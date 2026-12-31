"""The ground's detail map, `detail.png`: what the engine's detail stage reads to draw the ground sharper than the ground's picture, close to the eye.

One 8-bit RGBA picture over the map, for all four seasons, lossless and read as data (no mipmaps, no colour conversion):

  R  the type of the ground: 0 none, 1 road or its verge
  G  the direction of the road that is nearest, 256 steps over 180 degrees from east, turned towards north
  B  the road's edge as a signed distance: 128 at the edge itself, more inside the road and less outside it, a quarter of a unit a step, so 32 units
     either way. A signed distance passes straight through a filter, where an unsigned one has its kink at the edge and rounds it off
  A  the distance to the nearest hedge or wall, a quarter of a unit a step and 255 for none or farther than 63 (see `borders`)

The distances are of the painter's own measures (`plan`), so that the detail stage's edge is where the ground's picture has painted it.
"""

import numpy as np

STEP = 0.25  # units a step of a distance
ZERO = 128   # the edge itself, in the signed distance


def at_pixels(a, pixels: int):
  """`a`, a square picture, at `pixels` across, by taking the mean of the texels that cover each (when smaller) or the nearest texel (when larger)."""
  n = a.shape[0]
  if pixels == n:
    return a
  if n % pixels == 0:
    k = n // pixels
    return a.reshape(pixels, k, pixels, k).mean(axis=(1, 3), dtype=np.float32)
  index = np.minimum(((np.arange(pixels) + 0.5) * n / pixels).astype(np.int64), n - 1)
  return a[index][:, index]


def make_detail(road_edge, size, pixels: int, hedge_distance=None):
  """The detail map's four channels as an array of bytes, `pixels` square. `road_edge` is the painter's signed distance to the road's edge, in units, over the
  whole ground (negative within a road), or None for a map without roads."""
  out = np.zeros((pixels, pixels, 4), dtype=np.uint8)
  out[..., 2] = ZERO
  out[..., 3] = 255
  if road_edge is not None:
    texel = size[0] / pixels
    edge = at_pixels(np.asarray(road_edge, dtype=np.float32), pixels)
    out[..., 2] = np.clip(np.round(ZERO - edge / STEP), 0, 255).astype(np.uint8)
    near = np.abs(edge) < 32.0
    out[..., 0] = near.astype(np.uint8)
    # a road runs along its edge: the gradient of the signed distance points across it
    south, east = np.gradient(edge)
    along = np.arctan2(-south, east) + np.pi / 2  # turned a quarter, and `south` is down the picture, so north is minus
    out[..., 1] = (np.floor((along % np.pi) / np.pi * 256.0).astype(np.int64) % 256).astype(np.uint8) * near
  if hedge_distance is not None:
    h = at_pixels(np.asarray(hedge_distance, dtype=np.float32), pixels)
    out[..., 3] = np.clip(np.round(h / STEP), 0, 255).astype(np.uint8)
  return out


def write_detail(path: str, road_edge, size, pixels: int, hedge_distance=None):
  """Writes `make_detail` as the PNG at `path`, renamed into place."""
  from PIL import Image
  from toolcommon import save_image
  save_image(Image.fromarray(make_detail(road_edge, size, pixels, hedge_distance), "RGBA"), path, compress_level=6)
