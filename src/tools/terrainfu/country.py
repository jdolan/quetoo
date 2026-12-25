"""What a country's ground shows besides its fields, for `terrainfu ground`: a preset that has a key below has it
painted, and one that has none is painted as it was. Every draw is from a stream of its own, so that none moves what
another paints.

  lie       chalk that shows pale where the soil is thin, on rises and drawn out down their slopes; damp, darker ground
            in the hollows; and blotches in a crop
  girdle    what lies about a village's buildings, which the map places: trodden yards, kitchen gardens in small plots,
            and paddocks and orchards with hedges and paths
  holes     single shell holes in the fields behind the front, thinning with the distance from it
"""

import numpy as np

from toolcommon import smoothstep


def _stream(seed: int, k: int):
  return np.random.default_rng([seed, 83, k])


def _smooth_noise(rng, pixels: int, big: float, wavelength: float):
  """As `ground.noise`, here to keep the import one way."""
  from scipy.ndimage import zoom
  coarse = max(4, int(round(big / wavelength)) + 3)
  field = zoom(rng.standard_normal((coarse, coarse)).astype(np.float32), pixels / coarse, order=3, grid_mode=True,
               mode="grid-wrap")[:pixels, :pixels]
  return (field / (2.5 * field.std())).astype(np.float32)


def _enlarge(image, pixels: int):
  """An image bilinearly at `pixels` square over the same extent, its texels' edges on the extent's."""
  from scipy.ndimage import map_coordinates
  k = ((np.arange(pixels) + 0.5) * image.shape[0] / pixels - 0.5).astype(np.float32)
  out = np.empty((pixels, pixels), dtype=np.float32)
  for row in range(0, pixels, 512):
    r, c = np.meshgrid(k[row:row + 512], k, indexing="ij")
    out[row:row + 512] = map_coordinates(image, (r, c), order=1, mode="nearest")
  return out


def lie(colour, heights, size, z_range, preset: dict, seed: int):
  """Paints what the lie of the land shows in the fields, from a heightmap whose corner pixels lie on the terrain's
  corners: convex ground, the rises and the shoulders of slopes, shows its chalk, and concave ground stays damp."""
  from scipy.ndimage import gaussian_filter, map_coordinates
  settings = preset["lie"]
  pixels = colour.shape[0]
  big = max(size)
  lo, hi = z_range
  land = (lo + (hi - lo) * heights).astype(np.float32)
  spacing = size[0] / (land.shape[1] - 1)
  near = gaussian_filter(land, 24.0 / spacing)
  relief = near - gaussian_filter(land, settings["span"] / spacing)
  gy, gx = np.gradient(near, spacing)

  # the patches are drawn at half the texture's texels, which holds what is ten units and more across
  half = max(pixels // 2, 16)
  texel = size[0] / half
  rows = (np.arange(half) + 0.5) / half * (land.shape[0] - 1)
  r, c = np.meshgrid(rows.astype(np.float32), rows.astype(np.float32), indexing="ij")
  east = map_coordinates(gx, (r, c), order=1, mode="nearest")
  south = map_coordinates(gy, (r, c), order=1, mode="nearest")
  convex = map_coordinates(relief, (r, c), order=1, mode="nearest").astype(np.float32)
  del r, c
  steep = np.hypot(east, south)
  ux, uy = (east / np.maximum(steep, 1e-6)).astype(np.float32), (south / np.maximum(steep, 1e-6)).astype(np.float32)
  # drawn out down the slope, the more the steeper it is: the noise is averaged along the fall of the ground
  drawn = smoothstep(0.01, 0.06, steep).astype(np.float32)
  del east, south, steep

  rng = _stream(seed, 1)
  grain = _smooth_noise(rng, half, big, 30.0) + 0.6 * _smooth_noise(rng, half, big, 11.0)
  r, c = np.meshgrid(np.arange(half, dtype=np.float32), np.arange(half, dtype=np.float32), indexing="ij")
  pattern = np.zeros((half, half), dtype=np.float32)
  for k in (-2.0, -1.0, 0.0, 1.0, 2.0):
    step = np.float32(k * 16.0 / texel)
    pattern += map_coordinates(grain, (r + uy * drawn * step, c + ux * drawn * step), order=1, mode="nearest")
  del r, c, grain, ux, uy, drawn
  pattern /= np.float32(2.0 * pattern.std() + 1e-6)

  rise = smoothstep(*settings["rise"], convex)
  chalk = smoothstep(0.25, 0.85, pattern * 0.55 + rise * 0.8 + 0.25 * _smooth_noise(rng, half, big, 420.0) - 0.4)
  chalk *= 0.72 + 0.45 * _smooth_noise(rng, half, big, 9.0)
  # none on the flat of a hollow
  chalk *= smoothstep(-1.5, 0.3, convex)
  chalk = np.clip(chalk, 0.0, 1.0)
  damp = smoothstep(*settings["hollow"], -convex) * (0.75 + 0.25 * _smooth_noise(rng, half, big, 60.0))
  del pattern, rise, convex

  chalk = _enlarge(chalk.astype(np.float32), pixels)
  damp = np.clip(_enlarge(damp.astype(np.float32), pixels), 0.0, 1.0)

  chalk_bare = np.array(settings["chalk"], dtype=np.float32) / 255.0
  chalk_crop = np.array(settings["crop_chalk"], dtype=np.float32) / 255.0
  on_bare, on_crop = settings["strength"]
  # soil, stubble and ripe straw are warmer than green: they show the chalk whole, and a crop only thinly
  bare = smoothstep(-0.04, 0.08, colour[..., 0] - colour[..., 1])
  amount = chalk * (on_crop + (on_bare - on_crop) * bare)
  del chalk
  for k in range(3):
    colour[..., k] += (chalk_crop[k] + (chalk_bare[k] - chalk_crop[k]) * bare - colour[..., k]) * amount
  del amount, bare

  dark = np.array(settings["damp"], dtype=np.float32)
  colour *= 1.0 - damp[..., None] * (1.0 - dark)
  del damp

  # a crop's own unevenness: some of it thinner or later than the rest
  light = settings["blotches"] * (_smooth_noise(rng, half, big, 55.0) + 0.6 * _smooth_noise(rng, half, big, 24.0))
  light = _enlarge(light.astype(np.float32), pixels)
  colour[..., 0] *= 1.0 + 1.25 * light
  colour[..., 1] *= 1.0 + light
  colour[..., 2] *= 1.0 + 0.55 * light


def footprints(buildings, size, pixels: int):
  """A mask of the buildings' footprints at `pixels` square, from (name, x, y, z, yaw, (length, width))."""
  from PIL import Image, ImageDraw
  image = Image.new("L", (pixels, pixels), 0)
  draw = ImageDraw.Draw(image)
  scale = pixels / size[0]
  for _, x, y, _, yaw, (length, width) in buildings:
    cos, sin = np.cos(np.radians(yaw)), np.sin(np.radians(yaw))
    corners = []
    for u, v in ((-length, -width), (length, -width), (length, width), (-length, width)):
      px, py = x + (u * cos - v * sin) / 2.0, y + (u * sin + v * cos) / 2.0
      corners.append(((px + size[0] / 2.0) * scale, (size[1] / 2.0 - py) * scale))
    draw.polygon(corners, fill=255)
  return np.asarray(image) > 0


def girdle(colour, crops, buildings, size, preset: dict, seed: int, plots, keep=None, through=None):
  """Paints what lies about the buildings. Buildings stand in groups: a lone one has a yard and a garden, and a
  village, a ring of paddocks and orchards. `plots(xs, ys)` gives the colours of back gardens at a band of texels, as
  `ground.gardens` does. None of it lies on `keep`, a mask over the terrain of the airfields. `through`, if given,
  takes how much of each texel stands out of snow: hedges, trees, trodden ground and the beds of gardens. The crowns of the orchards and the hedges rise in `crops`, for the normal map."""
  from scipy.ndimage import distance_transform_edt, gaussian_filter
  if not buildings:
    return
  settings = preset["girdle"]
  pixels = colour.shape[0]
  big = max(size)
  texel = size[0] / pixels
  coarse = min(pixels, 4096)
  step = size[0] / coarse

  built = footprints(buildings, size, coarse)
  if not built.any():
    return
  distance = distance_transform_edt(~built).astype(np.float32) * step
  # how much of a village there is about a place: the share of built ground within the span of one
  crowd = gaussian_filter(built.astype(np.float32), 70.0 / step)
  village = smoothstep(*settings["village"], crowd).astype(np.float32)
  village = np.clip(gaussian_filter(village, 40.0 / step) * 1.6, 0.0, 1.0)
  del built, crowd
  rng = _stream(seed, 2)
  ragged = (_smooth_noise(rng, coarse, big, 90.0) * 0.6 + _smooth_noise(rng, coarse, big, 31.0) * 0.4).astype(np.float32)
  yard_reach, garden_reach, paddock_reach = settings["reach"]
  # each zone's share of a texel: the yards about the walls, the gardens behind them, and the paddocks about the village
  yard = np.clip((yard_reach * (1.0 + 0.5 * ragged) - distance) / step + 0.5, 0.0, 1.0)
  garden = np.clip((garden_reach * (1.0 + 0.4 * ragged) - distance) / step + 0.5, 0.0, 1.0)
  paddock = np.clip((paddock_reach * village * (1.0 + 0.45 * ragged) - distance) / step + 0.5, 0.0, 1.0)
  paddock *= smoothstep(0.05, 0.3, village)
  del distance, village, ragged
  if keep is not None:
    at = ((np.arange(coarse) + 0.5) / coarse * keep.shape[0]).astype(np.int64)
    open_ = ~keep[at][:, at]
    yard, garden, paddock = yard * open_, garden * open_, paddock * open_
  yard, garden, paddock = (_enlarge(a.astype(np.float32), pixels) if coarse != pixels else a.astype(np.float32)
                           for a in (yard, garden, paddock))

  xs = (-size[0] / 2 + (np.arange(pixels) + 0.5) * texel).astype(np.float32)
  ys = (size[1] / 2 - (np.arange(pixels) + 0.5) * texel).astype(np.float32)

  pasture = np.array(settings["pasture"], dtype=np.float32) / 255.0
  orchard = np.array(settings["orchard"], dtype=np.float32) / 255.0
  crown = np.array(settings["crown"], dtype=np.float32) / 255.0
  hedge = np.array(settings["hedge"], dtype=np.float32) / 255.0
  path = np.array(settings["path"], dtype=np.float32) / 255.0
  trodden = np.array(settings["yard"], dtype=np.float32) / 255.0
  closes = _Closes(_stream(seed, 3), size, settings["close"])
  mottle = _smooth_noise(_stream(seed, 4), pixels, big, 16.0)

  for row in range(0, pixels, 256):
    band = slice(row, row + 256)
    y_index, x_index = np.nonzero(paddock[band] > 0.0)
    if len(x_index):
      x, y = xs[x_index], ys[row + y_index]
      edge, which, pair = closes.nearest_edge(x, y)
      share = paddock[band][y_index, x_index][:, None]
      here = colour[band][y_index, x_index]
      planted = (which % 100) < settings["orchards"] * 100
      tone = np.where(planted[:, None], orchard, pasture) * (0.9 + 0.2 * ((which // 101) % 100 / 100.0))[:, None]
      tone = tone * (1.0 + 0.16 * mottle[band][y_index, x_index])[:, None]
      # the orchards' trees, on a grid a little askew, each a crown of its own
      spacing = settings["trees"]
      u, v = (x * 0.96 + y * 0.28) / spacing, (y * 0.96 - x * 0.28) / spacing
      cu, cv = np.floor(u).astype(np.int64), np.floor(v).astype(np.int64)
      jitter = ((cu * 73856093) ^ (cv * 19349663)) & 0xffff
      du = (u - cu - 0.5 - ((jitter & 0xff) / 255.0 - 0.5) * 0.3) * spacing
      dv = (v - cv - 0.5 - ((jitter >> 8) / 255.0 - 0.5) * 0.3) * spacing
      across = np.hypot(du, dv)
      radius = 2.6 + 1.6 * ((jitter % 97) / 96.0)
      tree = np.clip((radius - across) / texel + 0.5, 0.0, 1.0) * (planted & (jitter % 11 > 0) & (edge > 4.0))
      tone += (crown - tone) * tree[:, None]
      # a hedge between most closes, and a trodden path along some
      hedged = (pair % 100) < settings["hedged"] * 100
      line = np.clip((2.0 - edge) / texel + 0.5, 0.0, 1.0) * hedged
      tone += (hedge - tone) * (line * 0.92)[:, None]
      walked = ((pair // 100) % 100) < settings["paths"] * 100
      way = np.clip((1.1 - np.abs(edge - 4.0)) / texel + 0.5, 0.0, 1.0) * walked
      tone += (path - tone) * (way * 0.8)[:, None]
      here += (tone - here) * share
      colour[band][y_index, x_index] = here
      crops[band][y_index, x_index] += (tree * 1.5 + line * 0.8) * share[:, 0]
      if through is not None:
        shows = np.maximum.reduce([line * 0.8, tree * 0.85, way * 0.45]) * share[:, 0]
        through[band][y_index, x_index] = np.maximum(through[band][y_index, x_index], shows)

    inside = garden[band]
    if inside.any():
      tone = (plots(xs, ys[band]) / 255.0).astype(np.float32)
      colour[band] += (tone - colour[band]) * (inside * 0.9)[..., None]
      crops[band] *= 1.0 - 0.5 * inside
      if through is not None:
        # the darker beds show under snow, and the lighter hardly
        dug = np.clip((0.45 - tone.mean(axis=2)) * 3.0, 0.0, 1.0)
        through[band] = np.maximum(through[band], inside * (0.15 + 0.4 * dug))
    near = yard[band]
    if near.any():
      worn = near * np.clip(0.75 + 0.35 * mottle[band], 0.0, 1.0)
      colour[band] += (trodden - colour[band]) * (worn * 0.85)[..., None]
      if through is not None:
        through[band] = np.maximum(through[band], worn * 0.45)


class _Closes:
  """The closes about a village, a few dozen units across: parcels about points jittered from a grid."""

  def __init__(self, rng, size, spacing: float):
    self.spacing = spacing
    self.lo = (int(np.floor(-size[0] / 2 / spacing)) - 2, int(np.floor(-size[1] / 2 / spacing)) - 2)
    self.span = (int(np.ceil(size[0] / spacing)) + 5, int(np.ceil(size[1] / spacing)) + 5)
    self.jitter = rng.uniform(0.1, 0.9, (2, self.span[1], self.span[0])).astype(np.float32)

  def nearest_edge(self, x, y):
    """At points, the distance to the nearest close's edge, in units, a number of the close's own, and one that the
    two closes on either side of that edge share."""
    gx, gy = x / self.spacing, y / self.spacing
    ax, ay = np.floor(gx).astype(np.int32), np.floor(gy).astype(np.int32)
    best = np.full(x.shape, np.inf, dtype=np.float32)
    second = best.copy()
    first_id, second_id = np.zeros(x.shape, dtype=np.int64), np.zeros(x.shape, dtype=np.int64)
    first_at = [np.zeros(x.shape, dtype=np.float32) for _ in range(2)]
    second_at = [np.zeros(x.shape, dtype=np.float32) for _ in range(2)]
    for dy in (-1, 0, 1):
      for dx in (-1, 0, 1):
        cx, cy = ax + dx - self.lo[0], ay + dy - self.lo[1]
        px = (ax + dx + self.jitter[0, cy, cx]).astype(np.float32)
        py = (ay + dy + self.jitter[1, cy, cx]).astype(np.float32)
        ident = cy.astype(np.int64) * self.span[0] + cx
        d = (gx - px) ** 2 + (gy - py) ** 2
        nearest, nearer = d < best, d < second
        second = np.where(nearest, best, np.where(nearer, d, second))
        second_id = np.where(nearest, first_id, np.where(nearer, ident, second_id))
        for k, new in enumerate((px, py)):
          second_at[k] = np.where(nearest, first_at[k], np.where(nearer, new, second_at[k]))
          first_at[k] = np.where(nearest, new, first_at[k])
        first_id = np.where(nearest, ident, first_id)
        best = np.where(nearest, d, best)
    apart = np.hypot(second_at[0] - first_at[0], second_at[1] - first_at[1])
    edge = (second - best) / (2 * np.maximum(apart, 1e-6)) * self.spacing
    which = (first_id * 2654435761) & 0x7fffffff
    low, high = np.minimum(first_id, second_id), np.maximum(first_id, second_id)
    pair = ((low * 73856093) ^ (high * 19349663)) & 0x7fffffff
    return edge.astype(np.float32), which, pair


def holes(colour, crops, front, keep, size, preset: dict, seed: int, through=None):
  """Paints single shell holes in the fields behind the front, each a dark middle in a ring of the pale earth that it
  threw out, fewer the farther from it. `front` is the mask of no man's land at any size, and `keep` a mask over the
  terrain of what none falls on: the roads and rivers, the buildings, the airfields and the gun pits. `through`, as
  `girdle`'s, takes how much of each texel stands out of snow."""
  from scipy.ndimage import distance_transform_edt
  settings = preset["scatter"]
  mask = front
  pixels = colour.shape[0]
  texel = size[0] / pixels
  coarse = min(mask.shape[0], 2048)
  step = size[0] / coarse
  index = ((np.arange(coarse) + 0.5) / coarse * mask.shape[0]).astype(np.int64)
  core = mask[index][:, index] >= 0.5
  if not core.any():
    return
  distance = distance_transform_edt(~core).astype(np.float32) * step
  rng = _stream(seed, 5)
  cell = settings["cell"]
  count = max(2, int(round(size[0] / cell)))
  at = ((np.arange(count) + 0.5) / count * coarse).astype(np.int64)
  chance = np.exp(-distance[at][:, at] / settings["reach"]) * settings["share"]
  chance *= np.clip(0.6 + 1.1 * _smooth_noise(rng, count, size[0], 320.0), 0.0, 2.0)
  chance[distance[at][:, at] > 4.0 * settings["reach"]] = 0.0
  spared = ((np.arange(count) + 0.5) / count * keep.shape[0]).astype(np.int64)
  chance[keep[spared][:, spared]] = 0.0
  cy, cx = np.nonzero(rng.random((count, count)) < chance)
  fall = rng.random((2, len(cy)))
  radius = rng.uniform(*settings["radius"], len(cy)) * (1.0 + 0.8 * (rng.random(len(cy)) < 0.06))
  age = rng.random(len(cy))
  phase = rng.uniform(0.0, 2.0 * np.pi, (3, len(cy)))
  y = (cy + fall[0]) / count * pixels
  x = (cx + fall[1]) / count * pixels

  pale = np.array(settings["pale"], dtype=np.float32) / 255.0
  dark = np.array(settings["dark"], dtype=np.float32) / 255.0
  for j in range(len(cy)):
    r = float(radius[j]) / texel
    reach = int(r * 2.4) + 2
    y0, y1 = max(0, int(y[j]) - reach), min(pixels, int(y[j]) + reach + 1)
    x0, x1 = max(0, int(x[j]) - reach), min(pixels, int(x[j]) + reach + 1)
    if y1 <= y0 or x1 <= x0:
      continue
    yy, xx = np.ogrid[y0:y1, x0:x1]
    dy, dx = yy + 0.5 - y[j], xx + 0.5 - x[j]
    d = np.hypot(dy, dx).astype(np.float32)
    turn = np.arctan2(dy, dx).astype(np.float32)
    # thrown farther to one side, and in tongues
    lobes = 1.0 + 0.22 * np.sin(turn + phase[0, j]) + 0.1 * np.sin(3 * turn + phase[1, j]) \
        + 0.05 * np.sin(5 * turn + phase[2, j])
    ring = smoothstep(r * 1.75 * lobes, r * 0.7, d).astype(np.float32)
    open_ = float(np.clip((radius[j] - 3.2) / 2.0, 0.0, 1.0)) * age[j]
    middle = np.clip(r * 0.5 * (1.0 + 0.12 * np.sin(2 * turn + phase[1, j])) - d + 0.5, 0.0, 1.0)
    # an old hole's spoil has weathered into the field
    here = colour[y0:y1, x0:x1]
    here += (pale - here) * (ring * (0.35 + 0.5 * age[j]))[..., None].astype(np.float32)
    here += (dark - here) * (middle * 0.8 * open_)[..., None].astype(np.float32)
    crops[y0:y1, x0:x1] += (ring * 0.2 - middle * 0.8 * (0.3 + open_)).astype(np.float32)
    if through is not None:
      # a fresh hole is dark in snow, and an old one filled
      shows = (np.maximum(middle * 0.95, ring * 0.55) * (0.35 + 0.65 * age[j])).astype(np.float32)
      np.maximum(through[y0:y1, x0:x1], shows, out=through[y0:y1, x0:x1])
