"""The ground's detail map, `detail.png`: what the engine's detail stage reads to draw the ground sharper than the ground's picture, close to the eye.

One 8-bit RGBA picture over the map, for all four seasons, lossless and read as data (no mipmaps, no colour conversion):

  R  the road's half width, a sixteenth of a unit a step: the widest in reach of the texel (8 units), so that it is large at a square or a junction, where
     a road's rows of ruts do not run; 0 for none
  G  the direction of the road that is nearest, 256 steps over 180 degrees from east, turned towards north
  B  the road's edge as a signed distance: 128 at the edge itself, more inside the road and less outside it, a quarter of a unit a step, so 32 units
     either way. A signed distance passes straight through a filter, where an unsigned one has its kink at the edge and rounds it off
  A  the distance to the nearest hedge or wall, a quarter of a unit a step and 255 for none or farther than 63 (see `borders`)

Where the land is built (a village's or a city's), whose streets are paved their own way, the stage draws no gravel road, and the map says so by a marker that
no map without one holds: B is 255 with R below 255 (a road that deep holds R at 255, so an older map never has the pair). R is then the street's signed
distance, as B has it for a road (128 at the edge, a quarter of a unit a step, 254 at most), or 0 where no street is near; G is the street's direction, as for a road.
A map of an older painting had zeros there, and the stage draws it as it did: no road.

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


CARRIAGE = 7.0  # a street's cobbled width, as `terracefu` has it


def unsmoothed(away, sigma: float):
  """The distance to a line that a Gaussian of `sigma` has made into `away`: smoothing lifts the distance on the line itself, by 0.8 of `sigma`, which at texels of
  4 units is more than half a street's width, so that no street of a large map would have any carriageway."""
  from scipy.special import erf
  true = np.linspace(0.0, 6.0 * sigma, 256)
  lifted = sigma * np.sqrt(2.0 / np.pi) * np.exp(-true ** 2 / (2.0 * sigma ** 2)) + true * erf(true / (sigma * np.sqrt(2.0)))
  return np.where(away >= lifted[-1], away, np.interp(away, lifted, true))


def carriageway(edge, texel: float):
  """The street's cobbled carriageway, as `CARRIAGE` wide about the road's middle, in the red's encoding: the signed distance to its edge, 128 at the edge, a
  quarter of a unit a step and more inside, and 0 far outside. The painter's streets in a village are as wide as the land they pave, 20 units or so, with a
  verge and a pavement beside the carriageway, which stays as the ground painted it. The middle is the road's medial axis, less its short spurs to the corners
  (kept only where the road is as deep as half of its local depth), and the carriageway is the road within half of `CARRIAGE` of it; at a junction the
  carriageways meet."""
  from scipy.ndimage import distance_transform_edt, maximum_filter
  from skimage.morphology import medial_axis
  depth = np.maximum(-edge, 0.0)
  # a road that is hardly wider than the carriageway is paved from edge to edge: its middle falls between the texels
  narrow = maximum_filter(depth, size=int(np.ceil(24.0 / texel)) | 1) <= CARRIAGE / 2.0 + texel / 2.0
  # (the axis breaks its ties at random, so its seed is fixed: a map painted again is the same). Where a road opens into a square, whose depth would hide its own middle, the middle is kept until the two meet
  mouth = maximum_filter(narrow & (depth > 0.0), size=int(np.ceil(40.0 / texel)) | 1)
  axis = medial_axis(depth > 0.0, rng=0) & (mouth | (depth >= 0.5 * maximum_filter(depth, size=int(np.ceil(16.0 / texel)) | 1)))
  if axis.any():
    # the axis follows the painting's texels, a step at a time: the distance is smoothed over a few, so that the carriageway's edge is not a stair
    from scipy.ndimage import gaussian_filter
    away = unsmoothed(gaussian_filter(distance_transform_edt(~axis), 1.5), 1.5).astype(np.float32) * texel
  else:
    away = np.full(edge.shape, 1e3, dtype=np.float32)
  inner = np.maximum(away - CARRIAGE / 2.0, edge)
  # and where it is so narrow that its middle is lost between two texels, it is paved as wide as the texels can hold: else its cobbles are a row of beads
  # (the narrowest may have no texel within them at all, and go by the nearest)
  deepest = maximum_filter(-edge, size=int(np.ceil(12.0 / texel)) | 1)
  wider = np.where(deepest > -0.75 * texel, np.maximum(min(CARRIAGE / 2.0, 0.8 * texel) - deepest, 0.0), 0.0)
  inner = np.where(narrow, edge - wider, inner)
  out = np.clip(np.round(ZERO - inner / STEP), 0, 254).astype(np.uint8)
  out[np.abs(inner) >= 32.0] = np.where(inner[np.abs(inner) >= 32.0] < 0.0, 254, 0).astype(np.uint8)
  return out


def make_detail(road_edge, size, pixels: int, hedge_distance=None, road_width=None, built=None):
  """The detail map's four channels as an array of bytes, `pixels` square. `road_edge` is the painter's signed distance to the road's edge, in units, over the
  whole ground (negative within a road), or None for a map without roads. `road_width` is not used: the half width is
  read from the distance itself, which is what the painter painted. `built` is true, at `pixels` across, where the land is a village's or a city's, whose
  streets have a paving of their own: the stage draws no gravel road there, but cobbles on the streets, which the marker says (see the module's note)."""
  out = np.zeros((pixels, pixels, 4), dtype=np.uint8)
  out[..., 2] = ZERO
  out[..., 3] = 255
  if road_edge is not None:
    texel = size[0] / pixels
    edge = at_pixels(np.asarray(road_edge, dtype=np.float32), pixels)
    out[..., 2] = np.clip(np.round(ZERO - edge / STEP), 0, 255).astype(np.uint8)
    near = np.abs(edge) < 32.0
    from scipy.ndimage import maximum_filter
    depth = np.maximum(-edge, 0.0)
    # a signed distance has slope one: of two neighbours a and b, s apart along the gradient at a, the apex between them lies (a + b + s) / 2 deep, which is
    # the true half width of a road whose middle falls between the texels (the nearest texel to it is as much as half a texel short)
    gy, gx = np.gradient(depth, texel)
    steep = np.hypot(gx, gy) > 0.6
    nx, ny = np.where(steep, gx / np.maximum(np.hypot(gx, gy), 1e-6), 0.0), np.where(steep, gy / np.maximum(np.hypot(gx, gy), 1e-6), 0.0)
    apex = depth.copy()
    h, w = depth.shape
    for dy, dx in ((0, 1), (1, 0), (1, 1), (1, -1), (0, -1), (-1, 0), (-1, -1), (-1, 1)):
      ys, xs = slice(max(0, -dy), h - max(0, dy)), slice(max(0, -dx), w - max(0, dx))
      yt, xt = slice(max(0, dy), h - max(0, -dy)), slice(max(0, dx), w - max(0, -dx))
      a, b = depth[ys, xs], depth[yt, xt]
      along = np.abs(dx * texel * nx[ys, xs] + dy * texel * ny[ys, xs])
      q = np.where((a > 0) & (b > 0) & steep[ys, xs], (a + b + along) / 2.0, 0.0).astype(np.float32)
      np.maximum(apex[ys, xs], q, out=apex[ys, xs])
    reach = int(np.ceil(8.0 / texel))
    half = maximum_filter(apex, size=2 * reach + 1, mode="nearest")
    out[..., 0] = np.clip(np.round(half * 16.0), 0, 255).astype(np.uint8)
    # a road runs along its edge: the gradient of the signed distance points across it
    south, east = np.gradient(edge)
    along = np.arctan2(-south, east) + np.pi / 2  # turned a quarter, and `south` is down the picture, so north is minus
    out[..., 1] = (np.floor((along % np.pi) / np.pi * 256.0).astype(np.int64) % 256).astype(np.uint8) * near
  if built is not None:
    # no gravel road, so that the stage's gravel stays off the paved streets, and off the pavement beside them; the stage's cobbles are drawn by the marker,
    # with the street's own signed distance in red (0 where there is no street near), for its edge
    street = np.zeros(built.shape, np.uint8)
    if road_edge is not None:
      street = carriageway(edge, texel)
    out[built, 0] = street[built]
    out[built, 2] = 255
    if road_edge is None:
      out[built, 1] = 0
  if hedge_distance is not None:
    h = at_pixels(np.asarray(hedge_distance, dtype=np.float32), pixels)
    out[..., 3] = np.clip(np.round(h / STEP), 0, 255).astype(np.uint8)
  return out


def write_detail(path: str, road_edge, size, pixels: int, hedge_distance=None, road_width=None, built=None):
  """Writes `make_detail` as the PNG at `path`, renamed into place."""
  from PIL import Image
  from toolcommon import save_image
  save_image(Image.fromarray(make_detail(road_edge, size, pixels, hedge_distance, road_width, built), "RGBA"), path, compress_level=6)
