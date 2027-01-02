"""London's ground, painted over the farmland of `terrainfu ground --preset london`: the yards and gardens of its city,
a garden behind each house and a pavement before it, from the list of its terraces (--houses), and its parks, squares,
cemeteries, allotments, railways and main roads, from the survey's classes (--survey, which aces-data's
scripts/aces/london_survey.py draws)."""

import math
import posixpath

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

import docksfu
import londonfu
from toolcommon import smoothstep

from .ground import cover, noise

# the survey's classes
ROAD, RAIL, SQUARE, PARK, CEMETERY, ALLOTMENTS, FORESHORE, LINE = range(1, 9)
GREEN = (SQUARE, PARK, CEMETERY, ALLOTMENTS)
# the kinds of plot, each a colour of the preset's "plots", in this order; 0 is no plot
KINDS = ("pavement", "lawn", "grass", "vegetables", "beds", "earth", "flags", "shrubs", "shed", "slate", "brown", "tile")
# how common each kind of yard is
YARDS = {"lawn": 0.24, "grass": 0.16, "vegetables": 0.18, "beds": 0.09, "earth": 0.13, "flags": 0.12, "shrubs": 0.08}
ROOFS = {"slate": 0.66, "brown": 0.2, "tile": 0.14}
SUPER = 2  # the plots are drawn this much finer than the texels, and averaged down
FRONT = 2.5  # the pavement before a terrace's front
PAVEMENT = 3.0  # the pavement beside a street
WALL = 0.3  # half the wall between two yards
SHED_IN_YARD = 0.35  # the share of yards with a shed at their end
BUILT_REACH = 60.0  # how far the city's yards reach over what gaps its mask leaves
APRON = 9.0  # the flagstones before a dock's building, to the quay
PAVED = 3.0  # and about it
BANK = 7.0  # a railway's cutting or embankment, either side of it
CHUNK = 100000


def rgb(colour):
  return np.asarray(colour, dtype=np.float32) / 255.0


def corners(records, u0, u1, v0, v1, size, pixels: int):
  """The corners, in pixels, of a rectangle of each record's own frame: `u` along its terrace from its middle, `v`
  back from it."""
  turn = records["turn"].astype(np.float64) * (2.0 * math.pi / 65536.0)
  cos, sin = np.cos(turn), np.sin(turn)
  out = np.empty((len(records), 8), dtype=np.float32)
  for k, (u, v) in enumerate(((u0, v0), (u1, v0), (u1, v1), (u0, v1))):
    x = records["x"] + u * cos - v * sin
    y = records["y"] + u * sin + v * cos
    out[:, 2 * k] = (x + size[0] / 2) / size[0] * pixels
    out[:, 2 * k + 1] = (size[1] / 2 - y) / size[1] * pixels
  return out


class PlotData:
  """The plots of the list's terraces and sheds, decided once for the whole list, in the order that `plots` has always drawn them: what kind of plot each yard and each roof is
  does not depend on the window that is drawn."""

  def __init__(self, path: str, seed: int):
    paths, records = londonfu.read_list(path)
    names = [posixpath.splitext(posixpath.basename(p))[0] for p in paths]
    rng = np.random.default_rng([seed, 97])
    shed = names.index("shed")
    houses = np.array([h for h, _ in londonfu.DESIGNS] + [0], dtype=np.int64)
    built = np.array([n.endswith("_far") for n in names] + [False] * (256 - len(names)))  # the docks' buildings, which the building set makes
    self.names = names
    self.docks = records[built[records["far"]]]
    self.terraces = terraces = records[(records["far"] != shed) & ~built[records["far"]]]
    self.count = houses[terraces["far"]]
    self.long = self.count * londonfu.HOUSE

    def choose(shares, n):
      p = np.array(list(shares.values()))
      return np.array([_kind(k) for k in shares], dtype=np.uint8)[rng.choice(len(p), size=n, p=p / p.sum())]

    near = np.array([n.startswith("near") for n in names] + [False] * (256 - len(names)))
    self.yarded = yarded = terraces[near[terraces["near"]]]
    each = houses[yarded["far"]]
    one = np.repeat(np.arange(len(yarded)), each)
    nth = np.arange(len(one)) - np.repeat(np.cumsum(each) - each, each)
    self.of = yarded[one]
    self.u0 = -(each[one] * londonfu.HOUSE) / 2 + nth * londonfu.HOUSE
    self.u1 = self.u0 + londonfu.HOUSE
    self.yard_kinds = choose(YARDS, len(self.of))
    self.held = rng.random(len(self.of)) < SHED_IN_YARD
    self.sheds = records[records["far"] == shed]
    self.roof_kinds = choose(ROOFS, len(terraces))


def _kind(name):
  return 1 + KINDS.index(name)


def plots(data, size, pixels: int, win=None):
  """The plots of the list's terraces and sheds, as the kind of each pixel of an image `pixels` square, from the north-west corner, or of the part of it that `win`
  (a `Window` of the picture that `pixels` is the finer of) holds."""
  from .window import Window
  win = win if win is not None else Window(pixels)
  rows, cols = win.r1 - win.r0, win.c1 - win.c0
  image = Image.new("L", (cols, rows), 0)
  d = ImageDraw.Draw(image)

  def draw(records, u0, u1, v0, v1, kinds):
    """The rectangles of each record's own frame, that reach the window, in the window's pixels."""
    if not len(records):
      return
    c = corners(records, u0, u1, v0, v1, size, pixels)
    here = (c[:, 0::2].max(axis=1) >= win.c0) & (c[:, 0::2].min(axis=1) <= win.c1) & (c[:, 1::2].max(axis=1) >= win.r0) & (c[:, 1::2].min(axis=1) <= win.r1)
    c = c[here]
    c[:, 0::2] -= win.c0
    c[:, 1::2] -= win.r0
    kinds = kinds[here]
    for at in range(0, len(c), CHUNK):
      for polygon, kind in zip(c[at:at + CHUNK].tolist(), kinds[at:at + CHUNK].tolist()):
        d.polygon(polygon, fill=kind)

  def alike(n, name):
    return np.full(n, _kind(name), dtype=np.uint8)

  def reach(records, *extent):
    """The records near enough the window to matter: their corners are found for those alone, which is the same as for all of them."""
    margin = (max(abs(e) for e in extent) + 30.0) / (size[0] / pixels)
    x = (records["x"] + size[0] / 2) / size[0] * pixels
    y = (size[1] / 2 - records["y"]) / size[1] * pixels
    return (x >= win.c0 - margin) & (x <= win.c1 + margin) & (y >= win.r0 - margin) & (y <= win.r1 + margin)

  t = data.terraces
  deep = londonfu.DEPTH / 2
  long = data.long
  # the pavements, the yards over them, and the houses and sheds over all
  k = reach(t, 400.0)
  draw(t[k], -long[k] / 2 - 1.0, long[k] / 2 + 1.0, -deep - FRONT, -deep, alike(int(k.sum()), "pavement"))
  of = data.of
  k = reach(of, 400.0)
  draw(of[k], data.u0[k] + WALL, data.u1[k] - WALL, deep, deep + londonfu.YARD, data.yard_kinds[k])
  held = k & data.held
  draw(of[held], data.u0[held] + 0.4, data.u0[held] + 3.4, deep + londonfu.YARD - 2.6, deep + londonfu.YARD - 0.2, alike(int(held.sum()), "shed"))
  wide, depth, _ = londonfu.SHED
  sheds = data.sheds
  draw(sheds, -wide / 2, wide / 2, -depth / 2, depth / 2, alike(len(sheds), "shed"))
  k = reach(t, 400.0)
  draw(t[k], -long[k] / 2, long[k] / 2, -deep, deep, data.roof_kinds[k])
  for index, name in enumerate(data.names):  # a dock's building stands on flagstones, which reach APRON to its front and PAVED about it
    if not name.endswith("_far"):
      continue
    mine = data.docks[data.docks["far"] == index]
    if len(mine):
      x0, y0, x1, y1 = docksfu.models()[name[:-4]]["box"]
      draw(mine, x0 - PAVED, x1 + PAVED, y0 - APRON, y1 + PAVED, alike(len(mine), "flags"))
      draw(mine, x0, x1, y0, y1, alike(len(mine), "slate"))
  return np.asarray(image)


def measure(survey, city, size, pixels: int, seed: int):
  """What London's ground needs of the whole picture, found once for every tile (see `tiled`): the built-up ground, the paths across the parks, and the shadows and crowns of
  the squares' planes and the cemeteries' trees. The generators are drawn from in the order that the ground has always drawn from them, so that a tile gets what the whole gets."""
  texel = size[0] / pixels
  small = survey
  half = 2048
  mask = np.asarray(Image.fromarray((city * 255).astype(np.uint8)).resize((half, half), Image.BILINEAR)) > 127
  # a closing, by distance transforms, whose cost does not grow with its radius: a structuring element of that many
  # pixels across would be vast where the world is small
  r = max(1.0, BUILT_REACH / (size[0] / half))
  mask = ndimage.distance_transform_edt(ndimage.distance_transform_edt(~mask) <= r) > r
  built = np.asarray(Image.fromarray((mask * 255).astype(np.uint8)).resize((pixels, pixels), Image.BILINEAR), dtype=np.float32) / 255.0
  del mask
  survey = whole_survey(survey, pixels)

  # paths across the parks, from gate to gate, where streets meet their edges
  paths = Image.new("L", (pixels, pixels), 0)
  d = ImageDraw.Draw(paths)
  rng = np.random.default_rng([seed, 98, 6])
  small = survey if pixels <= 2048 else np.asarray(Image.fromarray(survey).resize((2048, 2048), Image.NEAREST))
  scale = pixels / small.shape[0]
  cell = size[0] / small.shape[0]
  roads = ndimage.binary_dilation(small == ROAD, iterations=1)
  for value in (PARK, CEMETERY):
    labels, count = ndimage.label(small == value)
    for i, box in enumerate(ndimage.find_objects(labels)):
      part = np.pad(labels[box] == i + 1, 1)
      area = part.sum() * cell * cell
      if area < 6000.0:
        continue
      edge = part & ~ndimage.binary_erosion(part)
      at = np.argwhere(edge) + [box[0].start - 1, box[1].start - 1]
      at = at[(at >= 0).all(1) & (at < small.shape[0]).all(1)]
      if len(at) < 8:
        continue
      near = at[ndimage.binary_dilation(roads, iterations=3)[at[:, 0], at[:, 1]]]
      gates = near if len(near) >= 8 else at
      gates = gates[rng.choice(len(gates), size=min(len(gates), int(np.clip(area / 30000.0, 3, 12))), replace=False)]
      for p in gates:
        far = sorted(gates, key=lambda q: -((p - q) ** 2).sum())
        q = far[int(rng.integers(0, max(1, len(far) // 2)))]
        d.line([(p[1] * scale, p[0] * scale), (q[1] * scale, q[0] * scale)], fill=255,
               width=max(1, round((4.0 if value == PARK else 5.0) / texel)))
  paths = np.asarray(paths)

  # great planes about the squares, and the close trees of the cemeteries, each with its shadow
  shade, crowns = Image.new("L", (pixels, pixels), 0), Image.new("L", (pixels, pixels), 0)
  ds, dc = ImageDraw.Draw(shade), ImageDraw.Draw(crowns)
  rng = np.random.default_rng([seed, 98, 7])
  for value, each in ((SQUARE, 180.0), (CEMETERY, 130.0), (PARK, 2500.0)):
    rows, cols = np.nonzero(survey == value)
    if not len(rows):
      continue
    for k in rng.integers(0, len(rows), size=int(len(rows) * texel * texel / each)):
      r = float(rng.uniform(3.0, 6.5)) / texel
      x, y = cols[k] + 0.5, rows[k] + 0.5
      ds.ellipse([x - r + 0.7 * r, y - r + 0.7 * r, x + r + 0.7 * r, y + r + 0.7 * r], fill=255)
      dc.ellipse([x - r, y - r, x + r, y + r], fill=255)
  return {"built": built, "paths": paths, "shade": np.asarray(shade), "crowns": np.asarray(crowns)}


def whole_survey(survey, pixels: int):
  """The survey's classes at the picture's texels, by nearest (as an image's resize is)."""
  if survey.shape != (pixels, pixels):
    survey = np.asarray(Image.fromarray(survey).resize((pixels, pixels), Image.NEAREST))
  return survey


def survey_window(survey, pixels: int, win):
  """`whole_survey`'s part that `win` holds, made from the survey at its own size: a texel reads the survey pixel that its centre is over."""
  h, w = survey.shape
  rows = np.minimum(((win.rows() + 0.5) * h / pixels).astype(np.int64), h - 1)
  cols = np.minimum(((win.cols() + 0.5) * w / pixels).astype(np.int64), w - 1)
  return survey[np.ix_(rows, cols)]


class City:
  """London's ground, in two passes: `land` over the fields, before the roads and water are painted, and `streets`
  over the roads. It paints the window `win` of the picture; `measures` holds what the whole picture gives every window, made once (`measure`, `PlotData`)."""

  def __init__(self, survey, houses, city, size, pixels: int, preset: dict, seed: int, win=None, measures=None):
    from .window import Window
    from .country import _global
    self.size = size
    self.pixels = pixels
    self.win = win if win is not None and win.pixels == pixels else Window(pixels)
    self.texel = size[0] / pixels
    self.look = preset["london"]
    self.seed = seed
    self.plots = _global(measures, ("london", "plots", houses, seed), lambda: PlotData(houses, seed))
    # what the whole picture gives every window: each array has a key of its own, so that the tiles' planner spills them
    if measures is not None and ("london", "built", seed) in measures:
      self.whole = {name: measures[("london", name, seed)] for name in ("built", "paths", "shade", "crowns")}
    else:
      self.whole = measure(survey, city, size, pixels, seed)
      if measures is not None:
        for name, value in self.whole.items():
          measures[("london", name, seed)] = value
    win = self.win
    self.survey = survey_window(survey, pixels, win)
    # the built-up ground: the city's mask, closed over the gaps it leaves, clear of the open greens
    self.built = self.whole["built"][win.r0:win.r1, win.c0:win.c1] * ~np.isin(self.survey, GREEN)
    self.kept = None  # how much of each texel the terraces' plots cover, once `land` has painted them

  def stream(self, k: int):
    return np.random.default_rng([self.seed, 98, k])

  def land(self, colour, crops, woods, rivers):
    """Paints the city's yards, its open greens, and a garden, a pavement and a roof for each terrace."""
    pixels, size, texel, look, win = self.pixels, self.size, self.texel, self.look, self.win
    big = max(size)
    rows, cols = win.shape
    dry = (1.0 - smoothstep(0.3, 0.6, rivers)).astype(np.float32)

    def paint(where, tone):
      nonlocal colour
      colour += (tone - colour) * where[..., None]

    lut = np.zeros((1 + len(KINDS), 3), dtype=np.float32)
    lut[1:] = [rgb(look["plots"][k]) for k in KINDS]

    # the inner city's open ground is works' yards and waste, not fields
    cx, cy, near, far = look["inner"]
    x = (-size[0] / 2 + (win.cols() + 0.5) * texel - cx).astype(np.float32)
    y = (size[1] / 2 - (win.rows() + 0.5) * texel - cy).astype(np.float32)
    inner = 1.0 - smoothstep(near, far, np.hypot(x[None, :], y[:, None]))
    inner = (inner * (1.0 - self.built) * ~np.isin(self.survey, GREEN) * dry).astype(np.float32)
    tones = [rgb(c) for c in look["waste"]]
    broad = noise(self.stream(13), pixels, big, 90.0, win)
    waste = np.broadcast_to(tones[0], (rows, cols, 3)).copy()
    waste += (tones[1] - waste) * smoothstep(0.0, 0.3, broad)[..., None]
    waste += (tones[2] - waste) * smoothstep(0.0, 0.3, -broad)[..., None]
    del broad
    waste *= (1.0 + 0.09 * noise(self.stream(14), pixels, big, 20.0, win) + 0.06 * noise(self.stream(15), pixels, big, 7.0, win))[..., None]
    paint(inner, waste)
    del waste

    # where no house's yard lies, small plots on a grid askew, mostly green
    shares = np.array(list(YARDS.values()))
    pick = np.searchsorted(np.cumsum(shares / shares.sum()), np.linspace(0, 1, 997, endpoint=False), side="right")
    mixed_kinds = np.array([1 + KINDS.index(k) for k in YARDS], dtype=np.int64)[np.minimum(pick, len(shares) - 1)]
    xs = (-size[0] / 2 + (win.cols() + 0.5) * texel).astype(np.float32)
    ys = (size[1] / 2 - (win.rows() + 0.5) * texel).astype(np.float32)
    built = self.built * dry
    for row in range(0, rows, 512):
      x, y = np.meshgrid(xs, ys[row:row + 512])
      u, v = (x * 0.94 + y * 0.34) / look["plot"], (y * 0.94 - x * 0.34) / look["plot"]
      line = np.floor(v).astype(np.int64)
      col = np.floor(u + ((line * 2654435761) % 997) / 997.0).astype(np.int64)
      mixed = ((col * 73856093) ^ (line * 19349663) ^ (self.seed * 83492791)) & 0x7fffffff
      shade = 0.88 + ((mixed // 7) % 25) / 100.0
      tone = lut[mixed_kinds[mixed % 997]] * shade[..., None]
      band = slice(row, row + 512)
      colour[band] += (tone - colour[band]) * built[band][..., None]
    del x, y, u, v, line, col, mixed, shade, tone

    # the banks of the railways' cuttings and embankments
    rail = (self.survey == RAIL) | (self.survey == LINE)
    reach = max(1, int(round(BANK / texel)))
    banks = ndimage.binary_dilation(rail, iterations=reach) & ~rail
    paint((banks * dry * 0.9).astype(np.float32), rgb(look["bank"]))
    del banks

    green = self.greens(colour, dry)

    drawn = plots(self.plots, size, pixels * SUPER, _fine(win))
    premultiplied = np.zeros((rows, cols, 3), dtype=np.float32)
    alpha = np.zeros((rows, cols), dtype=np.float32)
    for row in range(0, rows, 512):
      part = drawn[row * SUPER:(row + 512) * SUPER]
      h = part.shape[0] // SUPER
      for k in range(SUPER):
        for j in range(SUPER):
          sample = part[k::SUPER, j::SUPER]
          premultiplied[row:row + h] += lut[sample] / SUPER ** 2
          alpha[row:row + h] += (sample > 0) / np.float32(SUPER ** 2)
    del drawn
    alpha *= dry
    premultiplied *= dry[..., None]
    colour *= 1.0 - alpha[..., None]
    colour += premultiplied
    del premultiplied

    # the terraces' roofs, pavements and gardens, which `deepen` leaves as they are: it is for the earth
    self.kept = alpha
    # soot, damp and trodden ground over it all
    worn = np.maximum(built, alpha)
    colour *= (1.0 + worn * (0.10 * noise(self.stream(1), pixels, big, 110.0, win) +
                             0.07 * noise(self.stream(2), pixels, big, 28.0, win)))[..., None]
    # none of it is ploughed
    crops *= 1.0 - np.maximum(np.maximum(worn, green), inner)
    return colour

  def greens(self, colour, dry):
    """Paints the parks, squares, cemeteries, allotments; returns where they are."""
    pixels, size, texel, look, win = self.pixels, self.size, self.texel, self.look, self.win
    big = max(size)
    rows, cols = win.shape
    survey = self.survey
    green = np.isin(survey, GREEN)

    def paint(where, tone):
      nonlocal colour
      colour += (tone - colour) * where[..., None]

    tones = [rgb(c) for c in look["grass"]]
    broad = noise(self.stream(3), pixels, big, 160.0, win)
    grass = np.broadcast_to(tones[0], (rows, cols, 3)).copy()
    grass += (tones[1] - grass) * smoothstep(0.0, 0.35, broad)[..., None]
    grass += (tones[2] - grass) * smoothstep(0.0, 0.35, -broad)[..., None]
    del broad
    grass *= (1.0 + 0.08 * noise(self.stream(4), pixels, big, 30.0, win) + 0.05 * noise(self.stream(5), pixels, big, 9.0, win))[..., None]
    paint((np.isin(survey, (SQUARE, PARK, CEMETERY)) * dry).astype(np.float32), grass)
    del grass

    # allotments: plots 9 by 28, dug or in leaf, with a path between their rows
    r, c = np.nonzero(survey == ALLOTMENTS)
    if len(r):
      x = -size[0] / 2 + (c + win.c0 + 0.5) * texel
      y = size[1] / 2 - (r + win.r0 + 0.5) * texel
      u, v = x * 0.9 + y * 0.44, y * 0.9 - x * 0.44
      cell = (np.floor(u / 9.0).astype(np.int64) * 73856093) ^ (np.floor(v / 28.0).astype(np.int64) * 19349663)
      cell &= 0x7fffffff
      palette = np.array([rgb(look["plots"]["earth"]), rgb(look["plots"]["vegetables"]), rgb(look["plots"]["beds"])],
                         dtype=np.float32)
      tone = palette[cell % 3] * (0.9 + (cell // 3 % 20) / 100.0)[:, None]
      tone[np.mod(v, 28.0) < texel] = rgb(look["path"])
      colour[r, c] = tone

    # paths across the parks, from gate to gate, where streets meet their edges
    paths = self.whole["paths"][win.r0:win.r1, win.c0:win.c1]
    paint((paths > 0) * np.isin(survey, (PARK, CEMETERY)) * dry * np.float32(0.85), rgb(look["path"]))
    del paths

    # a ring path about each square's garden
    square = survey == SQUARE
    within = ndimage.distance_transform_edt(square).astype(np.float32) * texel
    paint(cover(within - 6.0, 1.5, texel) * square * dry * np.float32(0.9), rgb(look["path"]))
    del within

    # great planes about the squares, and the close trees of the cemeteries, each with its shadow
    paint((self.whole["shade"][win.r0:win.r1, win.c0:win.c1] > 0) * dry * np.float32(0.7), rgb(look["shadow"]))
    crown = rgb(look["crown"]) * (1.0 + 0.18 * noise(self.stream(8), pixels, big, 9.0, win))[..., None]
    paint((self.whole["crowns"][win.r0:win.r1, win.c0:win.c1] > 0) * dry * np.float32(0.95), crown)
    return green.astype(np.float32)

  def streets(self, colour, track, road_edge, woods, rivers):
    """Paints over the roads: the main roads' wood blocks and tar, pavements beside the city's streets, and the
    railways."""
    pixels, texel, look, win = self.pixels, self.texel, self.look, self.win
    big = max(self.size)

    def paint(where, tone):
      nonlocal colour
      colour += (tone - colour) * where[..., None]

    paint((track * (self.survey == ROAD)).astype(np.float32), rgb(look["main"]))
    paint((self.built * (1.0 - woods) * cover(road_edge - PAVEMENT / 2, PAVEMENT / 2, texel) * 0.9).astype(np.float32),
          rgb(look["plots"]["pavement"]))
    # the streets' wear, patched and uneven
    colour *= (1.0 + track * (0.09 * noise(self.stream(9), pixels, big, 24.0, win) +
                              0.05 * noise(self.stream(10), pixels, big, 7.0, win)))[..., None]
    dry = (1.0 - smoothstep(0.3, 0.6, rivers)).astype(np.float32)
    ballast = rgb(look["ballast"]) * (1.0 + 0.12 * noise(self.stream(11), pixels, big, 9.0, win) +
                                      0.08 * noise(self.stream(12), pixels, big, 45.0, win))[..., None]
    paint((((self.survey == RAIL) | (self.survey == LINE)) * dry).astype(np.float32), ballast)
    paint(((self.survey == LINE) * dry * np.float32(0.8)).astype(np.float32), rgb(look["line"]))
    return colour


def _fine(win):
  """`win`'s window of the picture drawn SUPER times finer."""
  from .window import Window
  return Window(win.pixels * SUPER, (win.r0 * SUPER, win.r1 * SUPER), (win.c0 * SUPER, win.c1 * SUPER))
