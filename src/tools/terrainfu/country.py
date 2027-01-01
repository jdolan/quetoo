"""What a country's ground shows besides its fields, for `terrainfu ground`: a preset that has a key below has it
painted, and one that has none is painted as it was. Every draw is from a stream of its own, so that none moves what
another paints.

  lie       chalk that shows pale where the soil is thin, on rises and drawn out down their slopes; damp, darker ground
            in the hollows; and blotches in a crop
  girdle    what lies about a village's buildings, which the map places: trodden yards, kitchen gardens in small plots,
            and paddocks and orchards with hedges and paths
  holes     single shell holes in the fields behind the front, thinning with the distance from it
  ditch     water-filled ditches along the lines between fields
  ponds     a pond by some farms
  rubble    what a ruin stands in
  paths     footpaths and duckboards about the front
  flood     water over the low ground by the becks
  meadows   unbroken meadow down the valley floors, with their rivers' old courses
  reeds     belts of reeds about the ponds
  terraces  walled benches along the contour on sunny slopes
  summits   heath, stone ledges and cattle ponds on the high pasture
  planted   rows of pollarded vine trees in a plain's fields
  braids    the threads and scrub islands of a braided river
"""

import numpy as np

from toolcommon import smoothstep

from . import par


def _stream(seed: int, k: int):
  return np.random.default_rng([seed, 83, k])


def _smooth_noise(rng, pixels: int, big: float, wavelength: float, win=None):
  """As `ground.noise`, which draws and measures its lattice once and samples it at a window's texels."""
  from .ground import noise
  return noise(rng, pixels, big, wavelength, win)


def _enlarge(image, pixels, win=None, origin=(0, 0, None)):
  """An image bilinearly at `pixels` square over the same extent, its texels' edges on the extent's. With a `win` of that picture, its texels alone, from
  the image, which is the whole picture's or, if `origin` says (row, column, texels of the image to one of the picture's), a window of it."""
  from .window import Window
  win = win if win is not None else Window(pixels)
  scale = image.shape[0] / pixels if origin[2] is None else origin[2]
  k_r = ((win.rows() + 0.5) * scale - 0.5 - origin[0]).astype(np.float32)
  k_c = ((win.cols() + 0.5) * scale - 0.5 - origin[1]).astype(np.float32)
  return par.map_grid(image, k_r, k_c, 1, "nearest").astype(np.float32, copy=False)


def _global(measures, key, make):
  """What is the same for every tile of a picture, made once: in `measures`, the dict that the picture's inputs own (`ground.Inputs.measures`), under a key that
  names the measure and what it depends on besides the inputs, which are the store's. Without `measures`, it is made each time."""
  if measures is None:
    return make()
  hit = measures.get(key)
  if hit is None:
    hit = measures[key] = make()
  return hit


def half_window(win, half: int, margin: int):
  """The window, in the picture of `half` texels square, of the part that `win`'s texels read when `half` is sampled at them, and `margin` texels more."""
  from .window import Window
  scale = half / win.pixels
  r0 = max(0, int(np.floor((win.r0 + 0.5) * scale - 0.5)) - 1 - margin)
  r1 = min(half, int(np.ceil((win.r1 - 0.5) * scale - 0.5)) + 2 + margin)
  c0 = max(0, int(np.floor((win.c0 + 0.5) * scale - 0.5)) - 1 - margin)
  c1 = min(half, int(np.ceil((win.c1 - 0.5) * scale - 0.5)) + 2 + margin)
  return Window(half, (r0, r1), (c0, c1))


def lie_margin(size, half: int) -> int:
  """The half-texels that the pattern of `lie` reads beyond the texel it makes: the longest step along the fall of the land, and the filter's own."""
  return int(np.ceil(2.0 * 16.0 / (size[0] / half))) + 3


def lie_pattern(heights, size, z_range, preset: dict, seed: int, hwin, half: int, measures=None):
  """What `lie` measures: the chalk's pattern, before it is divided by its own deviation, over the window `hwin` of a picture `half` texels square, the
  convexity there, from the lie of the land, and the stream that it drew from, in the state that `lie` goes on from."""
  from .par import gaussian_filter, map_coordinates
  settings = preset["lie"]
  big = max(size)
  lo, hi = z_range
  texel = size[0] / half

  def made():
    land = (lo + (hi - lo) * heights).astype(np.float32)
    spacing = size[0] / (land.shape[1] - 1)
    near = gaussian_filter(land, 24.0 / spacing)
    relief = near - gaussian_filter(land, settings["span"] / spacing)
    gy, gx = np.gradient(near, spacing)
    return land.shape, gx, gy, relief

  shape, gx, gy, relief = _global(measures, ("lie", tuple(z_range), settings["span"], tuple(size)), made)
  rows = ((hwin.rows() + 0.5) / half * (shape[0] - 1)).astype(np.float32)
  cols = ((hwin.cols() + 0.5) / half * (shape[1] - 1)).astype(np.float32)
  east, south, convex = (par.map_grid(a, rows, cols, 1, "nearest") for a in (gx, gy, relief))
  convex = convex.astype(np.float32)
  steep = np.hypot(east, south)
  ux, uy = (east / np.maximum(steep, 1e-6)).astype(np.float32), (south / np.maximum(steep, 1e-6)).astype(np.float32)
  # drawn out down the slope, the more the steeper it is: the noise is averaged along the fall of the ground
  drawn = smoothstep(0.01, 0.06, steep).astype(np.float32)
  del east, south, steep

  rng = _stream(seed, 1)
  grain = _smooth_noise(rng, half, big, 30.0, hwin) + 0.6 * _smooth_noise(rng, half, big, 11.0, hwin)
  r, c = np.meshgrid(np.arange(hwin.shape[0], dtype=np.float32), np.arange(hwin.shape[1], dtype=np.float32), indexing="ij")
  pattern = np.zeros(hwin.shape, dtype=np.float32)
  for k in (-2.0, -1.0, 0.0, 1.0, 2.0):
    step = np.float32(k * 16.0 / texel)
    pattern += map_coordinates(grain, (r + uy * drawn * step, c + ux * drawn * step), order=1, mode="nearest")
  return pattern, convex, rng


def lie(colour, heights, size, z_range, preset: dict, seed: int, win=None, stats=None, measures=None):
  """Paints what the lie of the land shows in the fields, from a heightmap whose corner pixels lie on the terrain's
  corners: convex ground, the rises and the shoulders of slopes, shows its chalk, and concave ground stays damp.
  The patches are drawn at half the texture's texels, over the window and the margin that the pattern reads; `stats`, the pattern's deviation over the
  whole picture, is measured once, and without it the window's own is used."""
  from .window import Window
  settings = preset["lie"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  big = max(size)

  # the patches are drawn at half the texture's texels, which holds what is ten units and more across
  half = max(pixels // 2, 16)
  hwin = half_window(win, half, lie_margin(size, half))
  pattern, convex, rng = lie_pattern(heights, size, z_range, preset, seed, hwin, half, measures)
  deviation = stats if stats is not None else float(pattern.std())
  pattern /= np.float32(2.0 * deviation + 1e-6)

  rise = smoothstep(*settings["rise"], convex)
  chalk = smoothstep(0.25, 0.85, pattern * 0.55 + rise * 0.8 + 0.25 * _smooth_noise(rng, half, big, 420.0, hwin) - 0.4)
  chalk *= 0.72 + 0.45 * _smooth_noise(rng, half, big, 9.0, hwin)
  # none on the flat of a hollow
  chalk *= smoothstep(-1.5, 0.3, convex)
  chalk = np.clip(chalk, 0.0, 1.0)
  damp = smoothstep(*settings["hollow"], -convex) * (0.75 + 0.25 * _smooth_noise(rng, half, big, 60.0, hwin))
  del pattern, rise, convex

  origin = (hwin.r0, hwin.c0, half / pixels)
  chalk = _enlarge(chalk.astype(np.float32), pixels, win, origin)
  damp = np.clip(_enlarge(damp.astype(np.float32), pixels, win, origin), 0.0, 1.0)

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
  light = settings["blotches"] * (_smooth_noise(rng, half, big, 55.0, hwin) + 0.6 * _smooth_noise(rng, half, big, 24.0, hwin))
  light = _enlarge(light.astype(np.float32), pixels, win, origin)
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


# the share of the paint of a tree or a hedge that stays where models stand: what is under them is their shadow and their foot, not a bush's crown seen
# from above, but beyond the distance that the models are drawn at, the paint is all that there is of them, so it is not taken away
STANDING_PAINT = 0.5


def girdle_zones(buildings, size, preset: dict, seed: int, pixels: int, keep=None):
  """The yards, gardens and paddocks about the buildings, each as how much of a texel it covers, from 0 to 1, over the whole picture at `coarse`
  texels square (at most 4096): the distances and the villages' extent reach farther than a tile's halo, so they are made once. (zones, coarse), or None."""
  from scipy.ndimage import distance_transform_edt
  from .par import gaussian_filter
  if not buildings:
    return None
  settings = preset["girdle"]
  big = max(size)
  texel = size[0] / pixels
  coarse = min(pixels, 4096)
  step = size[0] / coarse

  built = footprints(buildings, size, coarse)
  if not built.any():
    return None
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
  return (yard.astype(np.float32), garden.astype(np.float32), paddock.astype(np.float32)), coarse


def girdle(colour, crops, buildings, size, preset: dict, seed: int, plots, keep=None, through=None, win=None, zones=None):
  """Paints what lies about the buildings. Buildings stand in groups: a lone one has a yard and a garden, and a
  village, a ring of paddocks and orchards. `plots(xs, ys)` gives the colours of back gardens at a band of texels, as
  `ground.gardens` does. None of it lies on `keep`, a mask over the terrain of the airfields. `through`, if given,
  takes how much of each texel stands out of snow: hedges, trees, trodden ground and the beds of gardens. The crowns of the orchards and the hedges rise in `crops`, for the normal map.
  `zones` is `girdle_zones`' result, made once for the picture; without it they are made here, for the window."""
  from .window import Window
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  if zones is None:
    zones = girdle_zones(buildings, size, preset, seed, pixels, keep)
  if not zones:
    return
  (yard, garden, paddock), coarse = zones
  settings = preset["girdle"]
  big = max(size)
  texel = size[0] / pixels
  yard, garden, paddock = (_enlarge(a.astype(np.float32), pixels, win) if coarse != pixels else win.of(a).astype(np.float32)
                           for a in (yard, garden, paddock))

  xs, ys = win.xs(size[0]), win.ys(size[1])

  pasture = np.array(settings["pasture"], dtype=np.float32) / 255.0
  orchard = np.array(settings["orchard"], dtype=np.float32) / 255.0
  crown = np.array(settings["crown"], dtype=np.float32) / 255.0
  hedge = np.array(settings["hedge"], dtype=np.float32) / 255.0
  path = np.array(settings["path"], dtype=np.float32) / 255.0
  trodden = np.array(settings["yard"], dtype=np.float32) / 255.0
  closes = _Closes(_stream(seed, 3), size, settings["close"])
  mottle = _smooth_noise(_stream(seed, 4), pixels, big, 16.0, win)

  for row in range(0, colour.shape[0], 256):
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
      tone += (crown - tone) * (tree * STANDING_PAINT)[:, None]
      # a hedge between most closes, and a trodden path along some
      hedged = (pair % 100) < settings["hedged"] * 100
      line = np.clip((2.0 - edge) / texel + 0.5, 0.0, 1.0) * hedged
      tone += (hedge - tone) * (line * 0.92 * STANDING_PAINT)[:, None]
      walked = ((pair // 100) % 100) < settings["paths"] * 100
      way = np.clip((1.1 - np.abs(edge - 4.0)) / texel + 0.5, 0.0, 1.0) * walked
      tone += (path - tone) * (way * 0.8)[:, None]
      here += (tone - here) * share
      colour[band][y_index, x_index] = here
      crops[band][y_index, x_index] += (tree * 1.5 + line * 0.8) * STANDING_PAINT * share[:, 0]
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


def girdle_lines(zones, buildings, size, preset: dict, seed: int, gate=None, wall: float = 0.125):
  """What stands about a village that the paint of `girdle` shows, as lines for the models, from the same closes, and the same hashes: the closes' hedged edges
  within the paddocks, as hedges and, a share `wall` of them, walls, and the orchards' rows of trees. `zones` is `girdle_zones`' result, `buildings` as the
  painter reads them, and `gate`, if given, a mask of the places where a hedge or a row may stand at all (open land, off the roads and the water), at any size.

  Returns (x1, y1, x2, y2, kind, spacing): arrays, kind 1 for a hedge, 2 for a wall and 3 for an orchard row (each end a tree's middle, which stand `spacing`
  units apart along it), and the trees' spacing; or None. A hedge is cut where a yard or a garden, a building, or a road lies, and has a gate's gap now and then."""
  from scipy.spatial import Voronoi
  from .borders import _clip
  if not zones:
    return None
  (yard, garden, paddock), coarse = zones
  settings = preset["girdle"]
  step = size[0] / coarse
  half = size[0] / 2.0
  built = footprints(buildings, size, coarse)
  from scipy.ndimage import binary_dilation
  built = binary_dilation(built, iterations=max(1, int(round(3.0 / step))))
  room = (paddock >= 0.5) & (yard < 0.5) & (garden < 0.5) & ~built
  if gate is not None:
    at = ((np.arange(coarse) + 0.5) / coarse * gate.shape[0]).astype(np.int64)
    room &= gate[at][:, at]
  if not room.any():
    return None

  def inside(x, y):
    c = np.clip(((np.asarray(x) + half) / step).astype(np.int64), 0, coarse - 1)
    r = np.clip(((half - np.asarray(y)) / step).astype(np.int64), 0, coarse - 1)
    return room[r, c]

  closes = _Closes(_stream(seed, 3), size, settings["close"])
  spacing = closes.spacing
  points, idents = [], []
  for j in range(closes.span[1]):
    for i in range(closes.span[0]):
      points.append(((closes.lo[0] + i + closes.jitter[0, j, i]) * spacing, (closes.lo[1] + j + closes.jitter[1, j, i]) * spacing))
      idents.append(j * closes.span[0] + i)
  points = np.array(points, dtype=np.float64)
  idents = np.array(idents, dtype=np.int64)
  vor = Voronoi(points)
  out = [[], [], [], [], []]

  def add(x1, y1, x2, y2, kind):
    for lst, v in zip(out, (x1, y1, x2, y2, kind)):
      lst.append(v)

  for (i, j), verts in zip(vor.ridge_points, vor.ridge_vertices):
    if -1 in verts:
      continue
    clipped = _clip(vor.vertices[verts[0]], vor.vertices[verts[1]], half)
    if clipped is None:
      continue
    low, high = min(int(idents[i]), int(idents[j])), max(int(idents[i]), int(idents[j]))
    pair = ((low * 73856093) ^ (high * 19349663)) & 0x7fffffff
    if (pair % 100) >= settings["hedged"] * 100:
      continue
    p, q = clipped
    length = float(np.hypot(*(q - p)))
    steps = max(2, int(np.ceil(length / step)) + 1)
    t = np.linspace(0.0, 1.0, steps)
    x, y = p[0] + (q[0] - p[0]) * t, p[1] + (q[1] - p[1]) * t
    on = inside(x, y)
    # a gate in some of them: a few units' gap at a place along the edge
    if (pair >> 7) % 3 == 0 and length > 20.0:
      at = length * (0.2 + 0.6 * (((pair >> 11) % 100) / 100.0))
      on &= np.abs(t * length - at) > 2.5
    kind = 2 if ((pair // 10000) % 100) < wall * 100 else 1
    edges = np.flatnonzero(np.diff(np.concatenate(([0], on.astype(np.int8), [0]))))
    for s, e in zip(edges[::2], edges[1::2]):
      if e - 1 <= s or (e - 1 - s) * length / (steps - 1) < 5.0:
        continue
      add(x[s], y[s], x[e - 1], y[e - 1], kind)

  # the orchards' rows: the trees of `girdle`, on its grid, a little askew, kept where it keeps them, each row's runs from tree to tree
  tree_spacing = settings["trees"]
  rows, cols = np.nonzero(room)
  gx = -half + (cols + 0.5) * step
  gy = half - (rows + 0.5) * step
  us, vs = (gx * 0.96 + gy * 0.28) / tree_spacing, (gy * 0.96 - gx * 0.28) / tree_spacing
  u0, u1, v0, v1 = int(np.floor(us.min())) - 1, int(np.ceil(us.max())) + 1, int(np.floor(vs.min())) - 1, int(np.ceil(vs.max())) + 1
  for v_start in range(v0, v1 + 1, 256):
    cv, cu = np.meshgrid(np.arange(v_start, min(v_start + 256, v1 + 1)), np.arange(u0, u1 + 1), indexing="ij")
    cv, cu = cv.astype(np.int64), cu.astype(np.int64)
    jitter = ((cu * 73856093) ^ (cv * 19349663)) & 0xffff
    u = cu + 0.5 + ((jitter & 0xff) / 255.0 - 0.5) * 0.3
    v = cv + 0.5 + ((jitter >> 8) / 255.0 - 0.5) * 0.3
    x = (0.96 * u - 0.28 * v) * tree_spacing
    y = (0.28 * u + 0.96 * v) * tree_spacing
    near = (np.abs(x) < half) & (np.abs(y) < half) & (jitter % 11 > 0)
    standing = np.zeros(x.shape, bool)
    standing[near] = inside(x[near], y[near])
    if not standing.any():
      continue
    edge = np.zeros(x.shape, np.float32)
    which = np.zeros(x.shape, np.int64)
    edge[standing], which[standing], _ = closes.nearest_edge(x[standing], y[standing])
    standing &= (which % 100) < settings["orchards"] * 100
    standing &= edge > 4.0
    for k in np.flatnonzero(standing.any(axis=1)):
      on = standing[k]
      runs = np.flatnonzero(np.diff(np.concatenate(([0], on.astype(np.int8), [0]))))
      for s, e in zip(runs[::2], runs[1::2]):
        if e - 1 > s:
          add(x[k, s], y[k, s], x[k, e - 1], y[k, e - 1], 3)
  if not out[0]:
    return None
  return (np.array(out[0], np.float32), np.array(out[1], np.float32), np.array(out[2], np.float32), np.array(out[3], np.float32),
          np.array(out[4], np.uint8), float(tree_spacing))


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


def holes_dealt(front, keep, size, preset: dict, seed: int, pixels: int):
  """The shell holes behind the front: each one's middle in texels of the picture, its radius and age, and three phases for the lobes of its spoil; or
  None. The distance from the front reaches farther than a tile's halo, and the holes are drawn from a stream in order, so they are dealt once."""
  from scipy.ndimage import distance_transform_edt
  settings = preset["scatter"]
  mask = front
  texel = size[0] / pixels
  coarse = min(mask.shape[0], 2048)
  step = size[0] / coarse
  index = ((np.arange(coarse) + 0.5) / coarse * mask.shape[0]).astype(np.int64)
  core = mask[index][:, index] >= 0.5
  if not core.any():
    return None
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

  return y, x, radius, age, phase


def holes(colour, crops, front, keep, size, preset: dict, seed: int, through=None, win=None, dealt=None):
  """Paints single shell holes in the fields behind the front, each a dark middle in a ring of the pale earth that it
  threw out, fewer the farther from it. `front` is the mask of no man's land at any size, and `keep` a mask over the
  terrain of what none falls on: the roads and rivers, the buildings, the airfields and the gun pits. `through`, as
  `girdle`'s, takes how much of each texel stands out of snow. `dealt` is `holes_dealt`'s, made once for the picture."""
  from .window import Window
  win = win if win is not None else Window(colour.shape[0])
  settings = preset["scatter"]
  pixels = win.pixels
  texel = size[0] / pixels
  if dealt is None:
    dealt = holes_dealt(front, keep, size, preset, seed, pixels)
  if not dealt:
    return
  y, x, radius, age, phase = dealt
  rows, cols = colour.shape[:2]
  reach_of = (radius / texel * 2.4).astype(np.int64) + 2
  near = np.flatnonzero((y + reach_of >= win.r0) & (y - reach_of <= win.r1) & (x + reach_of >= win.c0) & (x - reach_of <= win.c1))
  y, x = y - win.r0, x - win.c0

  pale = np.array(settings["pale"], dtype=np.float32) / 255.0
  dark = np.array(settings["dark"], dtype=np.float32) / 255.0
  for j in near:
    r = float(radius[j]) / texel
    reach = int(r * 2.4) + 2
    y0, y1 = max(0, int(y[j]) - reach), min(rows, int(y[j]) + reach + 1)
    x0, x1 = max(0, int(x[j]) - reach), min(cols, int(x[j]) + reach + 1)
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
    open_ = float(np.clip((radius[j] - settings.get("open_from", 3.2)) / 2.0, 0.0, 1.0)) * age[j]
    middle = np.clip(r * 0.5 * (1.0 + 0.12 * np.sin(2 * turn + phase[1, j])) - d + 0.5, 0.0, 1.0)
    # an old hole's spoil has weathered into the field
    here = colour[y0:y1, x0:x1]
    old, fresh = settings.get("ring", (0.35, 0.5))  # how plainly the thrown earth shows, and more so when new
    here += (pale - here) * (ring * (old + fresh * age[j]))[..., None].astype(np.float32)
    here += (dark - here) * (middle * 0.8 * open_)[..., None].astype(np.float32)
    crops[y0:y1, x0:x1] += (ring * 0.2 - middle * 0.8 * (0.3 + open_)).astype(np.float32)
    if through is not None:
      # a fresh hole is dark in snow, and an old one filled
      shows = (np.maximum(middle * 0.95, ring * 0.55) * (0.35 + 0.65 * age[j])).astype(np.float32)
      np.maximum(through[y0:y1, x0:x1], shows, out=through[y0:y1, x0:x1])


def _stamp(x: float, y: float, reach: float, pixels: int, win=None):
  """The texels within `reach` of a point, in texels of the picture (or of `win`'s part of it): their slices, of the window's array, and each one's offset from
  the point. None if none are on the texture."""
  r0, r1, c0, c1 = (0, pixels, 0, pixels) if win is None else (win.r0, win.r1, win.c0, win.c1)
  y0, y1 = max(r0, int(y - reach)), min(r1, int(y + reach) + 2)
  x0, x1 = max(c0, int(x - reach)), min(c1, int(x + reach) + 2)
  if y1 <= y0 or x1 <= x0:
    return None
  yy, xx = np.ogrid[y0:y1, x0:x1]
  return (slice(y0 - r0, y1 - r0), slice(x0 - c0, x1 - c0)), (yy + 0.5 - y).astype(np.float32), (xx + 0.5 - x).astype(np.float32)


def ditches(colour, crops, edges, gaps, size, preset: dict, seed: int, through=None, win=None):
  """Paints ditches along the lines between fields, `edges` and `gaps` being each texel's distance, in units, to its
  parcel's edge and to its field's: water, with a margin of grass, but not along every line. Returns how much of each
  texel is the water."""
  from .window import Window
  settings = preset["ditch"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  texel = size[0] / pixels
  half, margin = settings["half"], settings["margin_width"]
  on = smoothstep(settings["on"] - 0.08, settings["on"] + 0.08,
                  _smooth_noise(_stream(seed, 6), pixels, max(size), 230.0, win)).astype(np.float32)

  def covered(distance, width):
    return np.clip((np.minimum(distance + 0.5 * texel, width) - np.maximum(distance - 0.5 * texel, -width))
                   / texel, 0.0, None).astype(np.float32)

  water = np.empty(win.shape, dtype=np.float32)
  grass = np.array(settings["margin"], dtype=np.float32) / 255.0
  wet = np.array(settings["water"], dtype=np.float32) / 255.0
  for row in range(0, win.shape[0], 512):
    band = slice(row, row + 512)
    line = np.minimum(edges[band], gaps[band])
    bank = covered(line - half - 0.5 * margin, 0.5 * margin) * on[band]
    water[band] = covered(line, half) * on[band]
    colour[band] += (grass - colour[band]) * (bank * settings.get("margin_strength", 0.75))[..., None]
    colour[band] += (wet - colour[band]) * water[band][..., None]
  crops -= water * settings["depth"]
  if through is not None:
    np.maximum(through, water * 0.9, out=through)
  return water


def ponds(colour, crops, buildings, size, preset: dict, seed: int, win=None, measures=None):
  """Paints a pond beside some of the knots of buildings, the farms: muddy water in a trodden bank, clear of every
  building. Returns how much of each texel is the water."""
  from .window import Window
  settings = preset["ponds"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  texel = size[0] / pixels
  water = np.zeros(win.shape, dtype=np.float32)
  if not buildings:
    return water
  # a farm is the buildings of one square of this many units
  farms = {}
  for building in buildings:
    farms.setdefault((int(building[1] // settings["farm"]), int(building[2] // settings["farm"])), building)
  built = _global(measures, ("built", tuple(size), 4096), lambda: footprints(buildings, size, 4096))
  step = size[0] / 4096
  rng = _stream(seed, 7)
  pond = np.array(settings["water"], dtype=np.float32) / 255.0
  bank = np.array(settings["bank"], dtype=np.float32) / 255.0
  lo, hi = settings["radius"]
  for key in sorted(farms):
    chosen, radius, away, turn, long = rng.random(), rng.uniform(lo, hi), rng.uniform(14.0, 26.0), \
        rng.uniform(0.0, 2.0 * np.pi), rng.uniform(1.0, 1.7)
    if chosen >= settings["share"]:
      continue
    _, x, y = farms[key][:3]
    px, py = x + np.cos(turn) * (away + radius), y + np.sin(turn) * (away + radius)
    col, row = (px + size[0] / 2) / step, (size[1] / 2 - py) / step
    reach = int(radius * long / step) + 3
    if not (reach <= col < 4096 - reach and reach <= row < 4096 - reach):
      continue
    if built[int(row) - reach:int(row) + reach, int(col) - reach:int(col) + reach].any():
      continue
    at = _stamp((px + size[0] / 2) / texel, (size[1] / 2 - py) / texel, (radius * long + 5.0) / texel, pixels, win)
    if at is None:
      continue
    where, dy, dx = at
    cos, sin = np.cos(turn * 3.1), np.sin(turn * 3.1)
    along, across = (dx * cos + dy * sin) * texel, (dy * cos - dx * sin) * texel
    d = np.hypot(along / long, across) * (1.0 + 0.12 * np.sin(3 * np.arctan2(across, along) + turn))
    inside = np.clip((radius - d) / texel + 0.5, 0.0, 1.0).astype(np.float32)
    rim = np.clip((radius + 3.5 - d) / texel + 0.5, 0.0, 1.0).astype(np.float32) - inside
    colour[where] += (bank - colour[where]) * (rim * 0.8)[..., None]
    colour[where] += (pond - colour[where]) * inside[..., None]
    np.maximum(water[where], inside, out=water[where])
    crops[where] -= inside * 1.0
  return water


def rubble(colour, crops, ruins, size, preset: dict, seed: int, through=None, win=None, measures=None):
  """Paints what a ruin stands in: its own walls' and roof's fall, pale and speckled with brick, trodden about."""
  from scipy.ndimage import distance_transform_edt
  if not ruins:
    return
  from .window import Window
  settings = preset["rubble"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  coarse = min(pixels, 4096)
  step = size[0] / coarse
  rng = _stream(seed, 8)

  def made():
    """The ruins' reach over the whole picture at `coarse` texels: its distances reach farther than a halo, and it is made once."""
    built = footprints(ruins, size, coarse)
    if not built.any():
      return None
    distance = distance_transform_edt(~built).astype(np.float32) * step
    ragged = _smooth_noise(_stream(seed, 8), coarse, max(size), 24.0)
    zone = np.clip((settings["reach"] * (1.0 + 0.8 * ragged) - distance) / (3.0 * step) + 0.5, 0.0, 1.0)
    return zone.astype(np.float32)

  zone = _global(measures, ("rubble", tuple(size), pixels, seed), made)
  if zone is None:
    return
  # the stream goes on as it did after the lattice that made the zone
  _smooth_noise(rng, coarse, max(size), 24.0)
  zone = _enlarge(zone, pixels, win)
  grit = _smooth_noise(rng, pixels, max(size), 9.0, win)
  brick = smoothstep(0.25, 0.65, _smooth_noise(rng, pixels, max(size), 14.0, win)).astype(np.float32)
  stone = np.array(settings["colour"], dtype=np.float32) / 255.0
  red = np.array(settings["brick"], dtype=np.float32) / 255.0
  for row in range(0, win.shape[0], 512):
    band = slice(row, row + 512)
    tone = stone + (red - stone) * brick[band][..., None]
    tone = tone * (1.0 + 0.22 * grit[band])[..., None]
    colour[band] += (tone - colour[band]) * (zone[band] * 0.85)[..., None]
  crops += zone * np.clip(grit, -0.5, 1.0) * 0.6
  if through is not None:
    np.maximum(through, zone * 0.45, out=through)


def paths_drawn(front, size, preset: dict, seed: int, pixels: int):
  """Draws the footpaths and duckboards that run over the ground about the front without heed of its fields: paths
  behind the line, making for it, and boards across the shelled ground itself. The picture's two masks, `pixels` square, as bytes; or None. They are drawn
  from a stream, a path after a path, over the whole picture, and made once."""
  from PIL import Image, ImageDraw
  from scipy.ndimage import distance_transform_edt
  from .par import gaussian_filter
  settings = preset["paths"]
  coarse = 1024
  step = size[0] / coarse
  index = ((np.arange(coarse) + 0.5) / coarse * front.shape[0]).astype(np.int64)
  core = front[index][:, index] >= 0.5
  if not core.any():
    return None
  distance = distance_transform_edt(~core).astype(np.float32) * step
  # toward the line, down the distance's slope
  south, east = np.gradient(gaussian_filter(distance, 4.0))
  rng = _stream(seed, 9)
  texel = size[0] / pixels
  image = Image.new("L", (pixels, pixels), 0)
  boards = Image.new("L", (pixels, pixels), 0)
  draw, plank = ImageDraw.Draw(image), ImageDraw.Draw(boards)

  def walk(pen, row, col, heading, length, steer, wander, shade):
    points = [(col * step / texel, row * step / texel)]
    for _ in range(int(length / 14.0)):
      r, c = int(row), int(col)
      if not (0 <= r < coarse and 0 <= c < coarse):
        break
      if steer and not core[r, c]:
        toward = np.arctan2(-south[r, c], -east[r, c])
        heading += steer * np.angle(np.exp(1j * (toward - heading)))
      heading += rng.normal(0.0, wander)
      row += np.sin(heading) * 14.0 / step
      col += np.cos(heading) * 14.0 / step
      points.append((col * step / texel, row * step / texel))
    if len(points) > 1:
      pen.line(points, fill=shade, width=1, joint="curve")

  for pen, zone, per, steer, wander in ((draw, ~core & (distance < settings["behind"]), settings["per_km2"], 0.22, 0.28),
                                       (plank, core | (distance < 60.0), settings["boards_per_km2"], 0.0, 0.12)):
    rows, cols = np.nonzero(zone)
    if not len(rows):
      continue
    count = int(round(per * len(rows) * step * step / 1e6))
    for _ in range(count):
      k = rng.integers(len(rows))
      walk(pen, rows[k] + rng.random(), cols[k] + rng.random(), rng.uniform(0.0, 2.0 * np.pi),
           rng.uniform(*settings["length"]), steer, wander, int(rng.uniform(150, 255)))
  return np.asarray(image), np.asarray(boards)


def paths(colour, front, size, preset: dict, seed: int, win=None, drawn=None):
  """Paints the footpaths and duckboards that `paths_drawn` draws, `drawn` being what it gives, at the window's texels."""
  from .window import Window
  settings = preset["paths"]
  win = win if win is not None else Window(colour.shape[0])
  if drawn is None:
    drawn = paths_drawn(front, size, preset, seed, win.pixels)
  if not drawn:
    return
  image, boards = drawn
  for mask, tone, strength in ((win.of(image), settings["colour"], settings["strength"]),
                               (win.of(boards), settings["board"], settings["strength"] * 1.2)):
    amount = mask.astype(np.float32) / 255.0 * min(strength, 1.0)
    rgb = np.array(tone, dtype=np.float32) / 255.0
    for k in range(3):
      colour[..., k] += (rgb[k] - colour[..., k]) * amount


def half_of(win):
  """The window, in the picture of half the texels, of the texels whose double lies in `win`: what a field drawn at half the texels, and sampled at the even texels
  of the window's rivers, covers."""
  from .window import Window
  half = win.pixels // 2
  return Window(half, (-(-win.r0 // 2), (win.r1 - 1) // 2 + 1), (-(-win.c0 // 2), (win.c1 - 1) // 2 + 1))


def flood(colour, heights, rivers, size, z_range, preset: dict, seed: int, win=None, measures=None):
  """Paints the water that stands over the low ground by the becks in a wet season. `rivers` are the terrain map's at
  the texels. Returns how much of each texel is under it. The water reaches `reach` units from a beck, and a window's halo holds that much of it."""
  from scipy.ndimage import distance_transform_edt
  from .par import gaussian_filter
  from .window import Window
  settings = preset["flood"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  lo, hi = z_range
  half = pixels // 2
  hwin = half_of(win)

  def made():
    land = (lo + (hi - lo) * heights).astype(np.float32)
    spacing = size[0] / (land.shape[1] - 1)
    return gaussian_filter(land, settings["span"] / spacing) - gaussian_filter(land, 20.0 / spacing)

  low = _global(measures, ("flood", tuple(z_range), tuple(size), settings["span"]), made)
  k_r = ((hwin.rows() + 0.5) / half * (low.shape[0] - 1)).astype(np.float32)
  k_c = ((hwin.cols() + 0.5) / half * (low.shape[1] - 1)).astype(np.float32)
  low = par.map_grid(low, k_r, k_c, 1, "nearest").astype(np.float32, copy=False)
  # the rivers at the even texels of the picture: this window's own, from its first even row and column
  wet = rivers[2 * hwin.r0 - win.r0::2, 2 * hwin.c0 - win.c0::2][:hwin.shape[0], :hwin.shape[1]] > 0.3
  if not wet.any():
    return np.zeros(win.shape, dtype=np.float32)
  far = distance_transform_edt(~wet).astype(np.float32) * (size[0] / half)
  near = smoothstep(settings["reach"], 0.4 * settings["reach"], far).astype(np.float32)
  del wet, far
  rng = _stream(seed, 10)
  ragged = 0.7 * _smooth_noise(rng, half, max(size), 130.0, hwin) + 0.45 * _smooth_noise(rng, half, max(size), 36.0, hwin)
  # a sharp shore, broken into bays and fingers, as water finds a flat field
  # the dip the map cuts for a beck is deep: held to a little, so that the noise shapes the shore
  dip = np.clip(low - settings["depth"], -0.4, 0.2)
  under = smoothstep(0.0, 0.07, dip + 0.75 * ragged - 0.5 * (1.0 - near)).astype(np.float32)
  under *= smoothstep(0.0, 0.3, near)
  del low, near, ragged
  under = np.clip(_enlarge(under, pixels, win, (hwin.r0, hwin.c0, half / pixels)), 0.0, 1.0)
  silt = np.array(settings["colour"], dtype=np.float32) / 255.0
  for row in range(0, colour.shape[0], 512):
    band = slice(row, row + 512)
    colour[band] += (silt - colour[band]) * (under[band] * settings["opaque"])[..., None]
  return under


def meadows(colour, heights, rivers, size, z_range, preset: dict, seed: int, win=None, measures=None):
  """Paints the valley floors as unbroken meadow, the old courses of their rivers darker curving bands in it."""
  from .window import Window
  settings = preset["meadows"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  under = flood(colour, heights, rivers, size, z_range, {"flood": settings}, seed + 1, win, measures)
  if not under.any():
    return
  half = pixels // 2
  hwin = half_of(win)
  n = _smooth_noise(_stream(seed, 11), half, max(size), 190.0, hwin)
  old = np.clip(1.0 - np.abs(n - 0.12) / 0.045, 0.0, 1.0).astype(np.float32)
  del n
  old = np.clip(_enlarge(old, pixels, win, (hwin.r0, hwin.c0, half / pixels)), 0.0, 1.0) * under
  tone = np.array(settings["old"], dtype=np.float32) / 255.0
  rng = _stream(seed, 18)
  # grazed and mown meadows are not one green: paler and darker patches, and a finer unevenness
  uneven = (0.11 * _smooth_noise(rng, pixels, max(size), 95.0, win)
            + 0.07 * _smooth_noise(rng, pixels, max(size), 28.0, win)).astype(np.float32)
  for row in range(0, colour.shape[0], 512):
    band = slice(row, row + 512)
    colour[band] += (tone - colour[band]) * (old[band] * 0.85)[..., None]
    colour[band] *= 1.0 + (uneven[band] * under[band])[..., None]


def reeds(colour, water_edge, size, preset: dict, seed: int, win=None):
  """Paints a belt of reeds about the broad water, the ponds and lakes, ragged, `water_edge` being each texel's distance
  from the water's edge, in units, negative within it."""
  from .par import maximum_filter
  from .window import Window
  settings = preset["reeds"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  texel = size[0] / pixels
  coarse = max(pixels // 4, 16)
  k = pixels // coarse
  # the water's depth is taken at blocks of k texels from the picture's own corner: a window starts its blocks at the first that its rows and columns hold
  o_r, o_c = (-win.r0) % k, (-win.c0) % k
  rows, cols = (water_edge.shape[0] - o_r) // k, (water_edge.shape[1] - o_c) // k
  if rows < 1 or cols < 1:
    return
  inside = np.maximum(-water_edge, 0.0)[o_r:o_r + rows * k, o_c:o_c + cols * k].reshape(rows, k, cols, k).max(axis=(1, 3))
  # broad where the water nearby reaches twenty units from its shore
  broad = maximum_filter(inside, size=max(3, int(round(80.0 / (texel * k))) | 1)) > 20.0
  del inside
  if not broad.any():
    return
  broad = _enlarge(broad.astype(np.float32), pixels, win, ((win.r0 + o_r) // k, (win.c0 + o_c) // k, coarse / pixels))
  ragged = _smooth_noise(_stream(seed, 12), pixels, max(size), 45.0, win)
  belt = np.clip((settings["width"] * (0.7 + 0.9 * ragged) - water_edge) / texel, 0.0, 1.0)
  belt *= np.clip(water_edge / texel + 0.5, 0.0, 1.0)
  amount = (belt * broad * (0.6 + 0.4 * _smooth_noise(_stream(seed, 13), pixels, max(size), 12.0, win))).astype(np.float32)
  tone = np.array(settings["colour"], dtype=np.float32) / 255.0
  colour += (tone - colour) * np.clip(amount, 0.0, 1.0)[..., None]


def _land(heights, size, z_range, pixels: int, smooth: float = 8.0, win=None, measures=None):
  """The ground's height at a texture's texels (or a window's), in metres, smoothed over `smooth` units, and its fall to the east and
  to the south, a metre's drop to the metre."""
  from .window import Window
  win = win if win is not None else Window(pixels)
  lo, hi = z_range

  def made():
    land = (lo + (hi - lo) * heights).astype(np.float32)
    spacing = size[0] / (land.shape[1] - 1)
    land = par.gaussian_filter(land, smooth / spacing)
    gy, gx = np.gradient(land, spacing)
    return land, gx, gy

  land, gx, gy = _global(measures, ("land", tuple(z_range), tuple(size), smooth), made)
  k_r = ((win.rows() + 0.5) / pixels * (land.shape[0] - 1)).astype(np.float32)
  k_c = ((win.cols() + 0.5) / pixels * (land.shape[1] - 1)).astype(np.float32)
  return [par.map_grid(image, k_r, k_c, 1, "nearest").astype(np.float32, copy=False) for image in (land, gx, gy)]


def terraces(colour, crops, heights, size, z_range, preset: dict, seed: int, land=None, win=None, measures=None):
  """Paints terraced slopes within a band of heights that face the sun: small parcels, each its own crop, whose benches
  are parted by dry stone walls along the contour, their tops pale and their feet in shadow. Not every parcel is
  terraced, each steps at its own height, and the walls are broken, so that they do not read as a map's contours."""
  from .window import Window
  settings = preset["terraces"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  texel = size[0] / pixels
  level, east, south = land or _land(heights, size, z_range, pixels, win=win, measures=measures)
  steep = np.hypot(east, south)
  lo, hi = settings["band"]
  # downhill is the way the slope faces: south, or east
  faces = np.clip((-south * 0.8 - east * 0.3) / np.maximum(steep, 1e-6) + settings["all_round"], 0.0, 1.0)
  rng = _stream(seed, 14)
  patches = smoothstep(*settings["patches"], _smooth_noise(rng, pixels, max(size), 160.0, win)).astype(np.float32)
  zone = smoothstep(lo - 20.0, lo + 20.0, level) * (1.0 - smoothstep(hi - 20.0, hi + 20.0, level))
  zone *= smoothstep(np.tan(np.radians(settings["slope"][0])), np.tan(np.radians(settings["slope"][0] + 3)), steep)
  zone *= 1.0 - smoothstep(np.tan(np.radians(settings["slope"][1])), np.tan(np.radians(settings["slope"][1] + 5)), steep)
  zone = (zone * faces * patches).astype(np.float32)
  del faces, patches, east, south
  if not (zone > 0.01).any():
    return
  wobble = _smooth_noise(rng, pixels, max(size), 45.0, win)
  broken = _smooth_noise(rng, pixels, max(size), 22.0, win)
  mottle = _smooth_noise(rng, pixels, max(size), 9.0, win)
  closes = _Closes(_stream(seed, 19), size, settings["parcel"])
  tones = np.array(settings["benches"], dtype=np.float32) / 255.0
  wall = np.array(settings["wall"], dtype=np.float32) / 255.0
  top = np.array(settings["top"], dtype=np.float32) / 255.0
  xs, ys = win.xs(size[0]), win.ys(size[1])
  for row in range(0, zone.shape[0], 256):
    band = slice(row, row + 256)
    r, c = np.nonzero(zone[band] > 0.01)
    if not len(c):
      continue
    edge, which, _ = closes.nearest_edge(xs[c], ys[row + r])
    share = zone[band][r, c]
    step = settings["step"] * (0.7 + 0.6 * ((which // 101) % 100) / 99.0).astype(np.float32)
    turns = (level[band][r, c] + 1.6 * wobble[band][r, c]) / step
    # the distance over the ground from the wall below each texel
    across = (turns - np.floor(turns)) * step / np.maximum(steep[band][r, c], 0.05)
    tone = tones[(which // 7 + np.floor(turns).astype(np.int64) * (which % 3 == 0)) % len(tones)]
    tone = tone * (1.0 + 0.12 * mottle[band][r, c])[:, None]
    walled = ((which // 1009) % 100 < settings["walled"] * 100) * smoothstep(-0.45, -0.1, broken[band][r, c])
    foot = np.clip((1.6 - across) / texel + 0.5, 0.0, 1.0) * walled * share
    lip = np.clip((0.9 - np.abs(across - 2.4)) / texel + 0.5, 0.0, 1.0) * walled * share
    # a path or a gully's edge between one parcel and the next
    between = np.clip((1.3 - edge) / texel + 0.5, 0.0, 1.0) * share
    here = colour[band][r, c]
    here += (tone - here) * (share * 0.82)[:, None]
    here += (wall - here) * (foot * 0.7)[:, None]
    here += (top - here) * (lip * 0.55)[:, None]
    here += (top - here) * (between * 0.4)[:, None]
    colour[band][r, c] = here
    crops[band][r, c] += lip * 0.6 - foot * 0.8


def summit_ponds(heights, size, z_range, preset: dict, seed: int, pixels: int, measures=None):
  """The round cattle ponds of the high pasture, dealt over the whole picture: each one's row and column in texels, and its radius; or None. Where they lie
  depends on the flat high ground in all of it, and each is drawn from the stream after the noise that the summits draw, so they are dealt once, with the
  stream brought to where the summits' noise leaves it."""
  from .window import Window
  settings = preset["summits"]
  if "ponds" not in settings:
    return None
  big = max(size)
  rng = _stream(seed, 15)
  tiny = Window(pixels, (0, 8), (0, 8))
  texel = size[0] / pixels
  total, count, flat, any_high = 0.0, 0, [], False
  for r in range(0, pixels, 1024):
    strip = Window(pixels, (r, min(pixels, r + 1024)))
    level, east, south = _land(heights, size, z_range, pixels, win=strip, measures=measures)
    high = smoothstep(settings["above"] - 90.0, settings["above"] + 90.0, level).astype(np.float32)
    any_high |= bool((high > 0.01).any())
    steep = np.hypot(east, south)
    total += float(high.sum(dtype=np.float64))
    count += high.size
    flat.append(np.flatnonzero(((high > 0.9) & (steep < 0.12)).ravel()) + r * pixels)
  if not any_high:
    return None
  # the stream as the summits' noise leaves it
  for key, wavelength in (("heath", 120.0), ("blotch", 14.0)):
    if key in settings:
      _smooth_noise(rng, pixels, big, wavelength, tiny)
  if "stone" in settings:
    for wavelength in (90.0, 17.0, 30.0, 6.0):
      _smooth_noise(rng, pixels, big, wavelength, tiny)
  wanted = int(round(settings["ponds"]["per_km2"] * (total / count) * size[0] * size[1] / 1e6))
  flat = np.concatenate(flat)
  if not len(flat) or not wanted:
    return None
  dealt = []
  for at in rng.choice(flat, min(wanted, len(flat)), replace=False):
    row, col = divmod(int(at), pixels)
    dealt.append((row, col, rng.uniform(5.0, 10.0)))
  return dealt


def summits(colour, crops, heights, size, z_range, preset: dict, seed: int, land=None, win=None, ponds=None, measures=None):
  """Paints the high pasture as it is, not one green: dry blotches, patches of heath, bare white or grey stone in
  patches and strewn lumps, and round stone-rimmed cattle ponds where it lies flat. Returns the ponds' water. `ponds` is `summit_ponds`' list, made
  once for a picture."""
  from .window import Window
  settings = preset["summits"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  texel = size[0] / pixels
  level, east, south = land or _land(heights, size, z_range, pixels, win=win, measures=measures)
  high = smoothstep(settings["above"] - 90.0, settings["above"] + 90.0, level).astype(np.float32)
  water = np.zeros(win.shape, dtype=np.float32)
  if not (high > 0.01).any():
    return water
  steep = np.hypot(east, south)
  rng = _stream(seed, 15)
  big = max(size)
  for key, wavelength, gate, strength in (("heath", 120.0, (0.1, 0.45), 0.75), ("blotch", 14.0, (0.15, 0.55), 0.6)):
    if key in settings:
      amount = smoothstep(*gate, _smooth_noise(rng, pixels, big, wavelength, win)) * high * strength
      tone = np.array(settings[key], dtype=np.float32) / 255.0
      colour += (tone - colour) * amount[..., None]
      del amount
  if "stone" in settings:
    share = settings["stone"]["share"]
    bands = _smooth_noise(rng, pixels, big, 90.0, win)
    broken = _smooth_noise(rng, pixels, big, 17.0, win)
    # ledges that run along the contour, where a bed of the stone comes out of the slope, broken into lengths
    turns = level / 11.0 + 0.35 * bands + 0.12 * broken
    ledge = np.clip(1.0 - np.abs(turns - np.floor(turns) - 0.5) / 0.08, 0.0, 1.0)
    ledge *= smoothstep(0.5 - 2.0 * share, 0.9 - 2.0 * share, broken + 0.6 * bands) * smoothstep(0.08, 0.3, steep)
    # and patches of it where the turf is worn, drawn out along the slope as the ledges are, not round
    course = np.clip(1.0 - np.abs(level / 23.0 + 0.5 * bands - np.floor(level / 23.0 + 0.5 * bands) - 0.5) / 0.17, 0.0, 1.0)
    patch = smoothstep(0.85 - share, 1.1 - share, _smooth_noise(rng, pixels, big, 30.0, win) + 0.4 * bands) * course
    del course
    grit = _smooth_noise(rng, pixels, big, 6.0, win)
    lumps = smoothstep(0.85, 1.05, grit) * smoothstep(0.0, 0.5, bands)
    amount = np.clip(np.maximum(ledge, patch) + lumps * 0.25, 0.0, 1.0) * high
    del ledge, patch, broken, turns
    tone = np.array(settings["stone"]["colour"], dtype=np.float32) / 255.0
    colour += (tone * (1.0 + 0.14 * grit)[..., None] - colour) * (amount * 0.9)[..., None]
    crops += amount * grit * 0.7
    del amount, grit, lumps, bands
  if "ponds" in settings:
    if ponds is None:
      ponds = summit_ponds(heights, size, z_range, preset, seed, pixels, measures)
    if ponds:
      ring = np.array(settings["ponds"]["ring"], dtype=np.float32) / 255.0
      wet = np.array(settings["ponds"]["water"], dtype=np.float32) / 255.0
      for row, col, radius in ponds:
        stamp = _stamp(col + 0.5, row + 0.5, (radius + 6.0) / texel, pixels, win)
        if stamp is None:
          continue
        where, dy, dx = stamp
        d = np.hypot(dy, dx) * texel
        inside = np.clip((radius - d) / texel + 0.5, 0.0, 1.0).astype(np.float32)
        rim = np.clip((radius + 3.5 - d) / texel + 0.5, 0.0, 1.0).astype(np.float32) - inside
        colour[where] += (ring - colour[where]) * (rim * 0.95)[..., None]
        colour[where] += (wet - colour[where]) * inside[..., None]
        np.maximum(water[where], inside, out=water[where])
        crops[where] -= inside * 1.0
  return water


def planted(colour, crops, heights, size, z_range, preset: dict, seed: int, land=None, farm=None, roughness: float = 1.0, win=None, measures=None):
  """Paints the planted fields of a low plain: in a share of the fields, rows of pollarded trees that carry vines along
  the field's own strips, a row each few strides, a crown each few paces along it. `farm` is the fields that the ground
  is cut into, so that the rows run as their strips do.

  The crowns are metres high, and the ground material's `roughness` multiplies the normal map's slopes as it is drawn:
  in the relief they are that much shallower, or each row is a wall of black in a low sun. They are a texel or two
  across, too, and a relief that small is drawn as squares whose edges the sun thresholds into stair steps, so it is
  softened by a texel."""
  from .par import gaussian_filter
  from .ground import Fields
  from .window import Window
  settings = preset["planted"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  texel = size[0] / pixels
  level = (land or _land(heights, size, z_range, pixels, win=win, measures=measures))[0]
  low = 1.0 - smoothstep(settings["below"] - 30.0, settings["below"] + 30.0, level).astype(np.float32)
  if not (low > 0.01).any():
    return
  farm = farm or Fields(np.random.default_rng(seed), size, preset)
  crown = np.array(settings["crown"], dtype=np.float32) / 255.0
  xs, ys = win.xs(size[0]), win.ys(size[1])
  apart, along_apart = settings["rows"], settings["trees"]
  bump = np.zeros(win.shape, dtype=np.float32)
  for row in range(0, win.shape[0], 256):
    band = slice(row, row + 256)
    r_index, c_index = np.nonzero(low[band] > 0.01)
    if not len(c_index):
      continue
    x, y = xs[c_index], ys[row + r_index]
    (cx, cy, _, _), _, edge = farm.nearest(x, y)
    theta = farm.angle[cy, cx]
    u = x * np.cos(theta) + y * np.sin(theta)
    v = y * np.cos(theta) - x * np.sin(theta)
    off = np.abs(u / apart - np.round(u / apart)) * apart
    step = np.abs(v / along_apart - np.round(v / along_apart)) * along_apart
    chosen = ((cx.astype(np.int64) * 73856093) ^ (cy.astype(np.int64) * 19349663)) % 100 < settings["share"] * 100
    tree = np.clip((2.3 - np.hypot(off, step * 0.8)) / texel + 0.5, 0.0, 1.0) * chosen
    tree = (tree * (edge > 3.0) * low[band][r_index, c_index]).astype(np.float32)
    here = colour[band][r_index, c_index]
    here += (crown - here) * (tree * 0.85)[:, None]
    colour[band][r_index, c_index] = here
    bump[band][r_index, c_index] = tree * 1.8
  crops += gaussian_filter(bump, 1.0) / np.float32(roughness)


def braids_drawn(rng, pixels: int, big: float, size, settings: dict, hwin, half: int):
  """The braided river's field, drawn out the way the river runs, over the window `hwin` of a picture of `half` texels square, before it is divided by its own
  deviation: the noise is taken at the rows and columns that its stretch reaches about the window, which wrap as the picture does."""
  from .par import map_coordinates
  from .window import Wrapped
  stretch = 26.0 / (size[0] / half)
  m = int(np.ceil(4 * stretch)) + 2
  ext = Wrapped(half, hwin.r0 - m, hwin.r1 + m, hwin.c0 - m, hwin.c1 + m)
  field = _smooth_noise(rng, half, big, 60.0, ext) + 0.5 * _smooth_noise(rng, half, big, 24.0, ext)
  turn = np.radians(settings["run"])
  r, c = np.meshgrid(np.arange(hwin.shape[0], dtype=np.float32) + m, np.arange(hwin.shape[1], dtype=np.float32) + m, indexing="ij")
  drawn = np.zeros(hwin.shape, dtype=np.float32)
  for k in range(-4, 5):
    drawn += map_coordinates(field, (r - np.float32(np.sin(turn) * k * stretch), c + np.float32(np.cos(turn) * k * stretch)), order=1, mode="nearest")
  return drawn


def braids_deviation(size, preset: dict, seed: int, pixels: int) -> float:
  """The deviation of the braids' field over the whole picture, which it is divided by: measured in bands of rows."""
  from .window import Window
  settings = preset["braids"]
  half = pixels // 2
  big = max(size)
  total = total_sq = 0.0
  count = 0
  for r in range(0, half, 512):
    hwin = Window(half, (r, min(half, r + 512)))
    drawn = braids_drawn(_stream(seed, 17), pixels, big, size, settings, hwin, half)
    total += float(drawn.sum(dtype=np.float64))
    total_sq += float(np.square(drawn, dtype=np.float32).sum(dtype=np.float64))
    count += drawn.size
  mean = total / count
  return float(np.sqrt(max(total_sq / count - mean * mean, 0.0)))


def braids(colour, bed, size, preset: dict, seed: int, win=None, deviation=None):
  """Paints a braided river's bed: pale bars, threads of water plaited through them and islands of scrub, drawn out the
  way the river runs. `bed` is how much of each texel is the bed."""
  from .window import Window
  settings = preset["braids"]
  win = win if win is not None else Window(colour.shape[0])
  pixels = win.pixels
  big = max(size)
  rng = _stream(seed, 17)
  half = pixels // 2
  hwin = half_of(win)
  drawn = braids_drawn(rng, pixels, big, size, settings, hwin, half)
  if deviation is None:
    deviation = float(drawn.std()) if win.whole else braids_deviation(size, preset, seed, pixels)
  drawn /= np.float32(deviation * 2.5 + 1e-6)
  origin = (hwin.r0, hwin.c0, half / pixels)
  drawn = _enlarge(drawn, pixels, win, origin)
  water = np.clip(1.0 - np.abs(drawn - 0.1) / 0.11, 0.0, 1.0) * bed
  scrub = smoothstep(0.55, 0.8, -drawn + 0.3 * _enlarge(_smooth_noise(rng, half, big, 12.0, hwin), pixels, win, origin)) * bed
  del drawn
  for tone, amount in ((settings["water"], water), (settings["scrub"], scrub)):
    rgb = np.array(tone, dtype=np.float32) / 255.0
    colour += (rgb - colour) * (amount * 0.92)[..., None]
