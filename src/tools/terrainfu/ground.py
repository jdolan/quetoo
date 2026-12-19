"""Paint the ground of a whole terrain into one texture, a mega-map, from its heightmap and terrain map.

The mega-map is stretched once over the terrain, by `terrainfu brushes`'s --texture-span, so it shows no repeat
from any height. Its first texel lies at the terrain's north-west corner, where the heightmap's first
pixel lies, and each texel is coloured by the heightmap and the terrain map at its center.

The farmland preset paints the Western Front: a patchwork of fields, most of them in long strips of
crops, fallow, meadow and ploughed earth, in greens, yellows and browns; wet meadow along the rivers,
dark water in them, forest floor under the woods, pale dirt roads, and bare chalky earth on the steepest
slopes. The terrain map's channels are roads (R), woods (G) and rivers (B), as `terrainfu map` writes them.

No light is painted in: the engine lights the ground, and casts the sun's shadows on it. The colours are
those of an aerial photograph of farmland (FlightGear's uk_countryside textures were measured for them):
saturated greens, straw, and pinkish-brown earth, with wide differences of lightness from field to field.
Each field has its own texture too: mottled patches, rows of crop or furrows that run with its strips,
the pale tramlines of the sprayer, fine grain, and a hedge along most of its edges.

It may write the mega-map's normal map and specular map too, which the engine finds by their _norm and
_spec suffixes and stores in the layers it gives every material, so that they cost no more memory. The
normal map shows the relief finer than the terrain's cells, which its faces already show: the land's
smaller rises and hollows, the crops' rows and furrows, the hedges and the woods standing above the
fields, and the rivers and roads sunk into them. The specular map shines the water, the roads a little, and the fields and woods hardly at all.

Reading and writing the images needs Pillow, and the rest numpy and scipy.
"""

import sys

import numpy as np

from toolcommon import open_image, smoothstep

from .front import FRONT, Front
from . import sites as gunsites

PRESETS = {
  # the fields, woods, roads and rivers of the Western Front
  "farmland": {
    "seed": 1918,
    "front": FRONT,
    "parcel": 520.0,  # the spacing of the parcels of land, in units
    "strips": 0.6,  # the share of parcels farmed in strips
    "strip_width": (40.0, 120.0),
    "strip_turn": 0.3,  # how far, in radians, a parcel's strips turn from the run of the land's
    "crops_per_parcel": 3,
    "main_crop": 0.55,  # the share of a parcel's strips in its first crop, the rest sharing the others
    "contrast": 1.0,  # how far the crops' colours stand from their mean
    # the crops, as colours, how common they are, how tall they stand, in units, and how plainly their rows
    # show, from 0 to 1
    "crops": (
      ((172, 152, 104), 0.16, 1.0, 0.7),  # ripe wheat
      ((80, 106, 46), 0.09, 0.7, 0.6),  # green wheat
      ((134, 128, 82), 0.14, 0.8, 0.7),  # oats and barley
      ((62, 86, 36), 0.08, 0.4, 1.0),  # beet and potatoes
      ((86, 112, 52), 0.10, 0.3, 0.1),  # meadow
      ((120, 122, 76), 0.14, 0.2, 0.2),  # fallow
      ((130, 106, 82), 0.12, 0.0, 1.0),  # ploughed loam
      ((170, 150, 120), 0.05, 0.0, 0.9),  # ploughed over chalk
      ((70, 98, 42), 0.06, 0.4, 0.3),  # clover and lucerne
    ),
    "wet_meadow": (84, 114, 60),
    "forest_floor": (46, 66, 30),
    "road": (186, 176, 150),
    "water": (52, 62, 60),
    "chalk": (164, 156, 132),
    "bare_slope": (24.0, 40.0),  # degrees, from where the earth begins to show to where it is bare
    "variation": 0.09,  # the variation of colour across the land, and half of it from strip to strip
    # the texture within a field: the mottling's strength, from patch to grain; the rows' and the
    # tramlines' strength; and the hedges' colour, half-width and height, in units
    "mottle": 0.17,
    "grain": 0.045,
    "rows": 0.10,
    "tramlines": 0.12,
    "hedge": ((38, 58, 24), 4.5, 3.0),
    "row_relief": 0.18,  # the rows' depth, in units
    "row_spacing": (12.0, 18.0),  # the distance between rows, in units, from field to field
    # the relief, in units: the land's, exaggerated by this; the woods' canopy, and its lumps, a crown
    # across; the rivers' and the roads' depth; and the land's undulation, which fields hardly hide
    "relief": 1.5,
    "canopy": (10.0, 2.5, 14.0),
    "river_depth": 1.5,
    "road_depth": 0.25,
    "undulation": (0.4, 40.0),
    # the specular maps' shine, from 0 to 1, of the fields, the woods, the roads and the water
    "shine": {"fields": 0.10, "woods": 0.04, "roads": 0.22, "water": 0.85},
    # the gun sites, as `terrainfu.sites` lays them out: the bare, trampled earth of the clearing and its track,
    # paler than the road it leaves; the pits' spoil, the white chalk the Somme's gun pits were dug from, and the
    # height of their parapets, in units; and the ground before the muzzles, scorched dark by their blast
    "site": {"earth": (196, 186, 160), "spoil": (222, 216, 198), "blast": (88, 82, 66), "parapet": 0.8},
  },
}


SEASONS = ("summer", "autumn", "winter", "spring")

# what each season changes of the farmland preset, which is summer's. A key replaces the preset's; "front" and "shine"
# change some of theirs. Only a season's own keys are here, and the preset's seed is its own for every season, so that
# the fields, strips and hedges lie where they do in summer, and are only otherwise coloured.
OVERRIDES = {
  # harvested stubble and fresh ploughland among the late crops, browner meadows, the woods turned, and the
  # earth dark and wet
  "autumn": {
    "contrast": 0.9,
    "crops": (
      ((176, 158, 110), 0.18, 0.15, 0.7),  # wheat stubble
      ((156, 136, 94), 0.12, 0.12, 0.7),  # barley and oat stubble
      ((92, 70, 50), 0.17, 0.0, 1.0),  # fresh ploughed loam
      ((146, 126, 98), 0.06, 0.0, 0.9),  # ploughed over chalk
      ((86, 104, 48), 0.08, 0.4, 1.0),  # beet and potatoes, late
      ((112, 114, 62), 0.12, 0.25, 0.1),  # meadow gone brown
      ((112, 100, 72), 0.11, 0.2, 0.2),  # fallow
      ((92, 108, 54), 0.06, 0.3, 0.3),  # clover and lucerne
      ((98, 120, 52), 0.05, 0.2, 0.5),  # winter wheat just up
      ((124, 108, 78), 0.05, 0.1, 0.4),  # stubble, rain-darkened
    ),
    "wet_meadow": (88, 98, 56),
    "forest_floor": (84, 62, 34),
    # the crowns, painted from above, in rust, ochre, brown and the last green, patched from tree to tree
    "woods_palette": ((150, 82, 30), (164, 122, 40), (112, 74, 38), (104, 98, 42), (86, 104, 40), (130, 62, 28)),
    "road": (146, 130, 106),
    "water": (44, 54, 52),
    "chalk": (142, 132, 108),
    "hedge": ((56, 58, 28), 4.5, 3.0),
    "variation": 0.1,
    "shine": {"fields": 0.18, "woods": 0.08, "roads": 0.32, "water": 0.85},
    "site": {"earth": (176, 162, 134), "spoil": (210, 202, 182), "blast": (76, 68, 56), "parapet": 0.8},
    "front": {
      "earth": ((112, 94, 70), (84, 70, 54), (100, 94, 82), (70, 58, 44)),
      "mud": (50, 43, 34), "chalk": (156, 146, 124), "water": (62, 66, 58), "pools": 0.34, "stump": (50, 40, 30),
      "shine": {"earth": 0.14, "mud": 0.34, "water": 0.88},
    },
  },
  # snow over the open ground, the fields' strips, furrows and hedges faint under it; the woods bare and grey-brown
  # with snow among them; the rivers dark, with ice in patches; the roads dark and rutted lines
  "winter": {
    "contrast": 0.55,
    "crops": (
      ((150, 134, 100), 0.16, 0.1, 0.8),  # stubble
      ((120, 112, 90), 0.12, 0.1, 0.7),  # frosted fallow
      ((92, 80, 64), 0.20, 0.0, 1.0),  # ploughland, frozen
      ((132, 124, 104), 0.08, 0.0, 0.9),  # ploughed over chalk
      ((100, 108, 70), 0.14, 0.1, 0.6),  # winter wheat
      ((112, 112, 80), 0.12, 0.1, 0.2),  # meadow
      ((104, 100, 80), 0.18, 0.1, 0.3),  # fallow and clover
    ),
    "wet_meadow": (110, 112, 96),
    "forest_floor": (82, 74, 64),
    "road": (84, 76, 68),
    "water": (34, 44, 48),
    "chalk": (150, 146, 132),
    "hedge": ((58, 52, 42), 4.5, 3.0),
    "variation": 0.05,
    "snow": 0.78,  # how much of the open ground it covers, the rest showing through
    "snow_colour": (232, 236, 242),
    "woods_snow": 0.4,  # how much of the woods it lies on, in specks
    "ruts": 0.45,
    "ice": 0.45,  # the share of the water under ice
    "ice_colour": (146, 160, 170),
    "shine": {"fields": 0.34, "woods": 0.10, "roads": 0.12, "water": 0.85, "ice": 0.6},
    # the snow trodden to slush and mud about the guns, its chalk spoil muddied, and blackened before them
    "site": {"earth": (118, 108, 94), "spoil": (164, 158, 144), "blast": (64, 60, 56), "parapet": 0.8},
    "front": {
      "earth": ((96, 82, 66), (74, 64, 52), (88, 84, 76), (62, 54, 44)),
      "mud": (46, 40, 34), "chalk": (150, 142, 124), "water": (46, 54, 54), "pools": 0.34, "stump": (46, 40, 34),
      "snow": 0.38, "frozen": 0.8, "snow_colour": (232, 236, 242), "ice": (152, 166, 176),
      "shine": {"earth": 0.2, "mud": 0.22, "water": 0.85, "ice": 0.6},
    },
  },
  # fresh bright greens, young crops in pale green rows, wet brown ploughland
  "spring": {
    "contrast": 1.0,
    "crops": (
      ((132, 168, 86), 0.16, 0.2, 1.0),  # young wheat, in pale green rows
      ((92, 148, 58), 0.12, 0.3, 0.7),  # wheat
      ((116, 156, 72), 0.10, 0.2, 0.9),  # oats and barley, sown
      ((196, 180, 70), 0.025, 0.4, 0.4),  # rape in flower
      ((96, 152, 62), 0.10, 0.2, 0.1),  # meadow
      ((112, 128, 72), 0.08, 0.1, 0.2),  # fallow
      ((106, 78, 56), 0.16, 0.0, 1.0),  # wet ploughland
      ((158, 136, 108), 0.06, 0.0, 0.9),  # ploughed over chalk
      ((82, 138, 54), 0.08, 0.3, 0.3),  # clover
      ((146, 170, 96), 0.10, 0.1, 1.0),  # sprouting beet and potatoes
    ),
    "wet_meadow": (86, 138, 66),
    "forest_floor": (80, 122, 46),
    "road": (156, 140, 112),
    "water": (60, 76, 72),
    "chalk": (172, 160, 134),
    "hedge": ((54, 92, 38), 4.5, 3.0),
    "shine": {"fields": 0.16, "woods": 0.06, "roads": 0.30, "water": 0.85},
    "site": {"earth": (188, 174, 146), "spoil": (220, 212, 192), "blast": (84, 78, 62), "parapet": 0.8},
    "front": {
      "earth": ((108, 90, 68), (82, 68, 52), (98, 92, 80), (70, 58, 44)),
      "mud": (54, 46, 36), "chalk": (164, 154, 132), "water": (70, 76, 66), "pools": 0.36,
      "shine": {"earth": 0.12, "mud": 0.32, "water": 0.88},
    },
  },
}


def season_preset(preset: dict, season: str) -> dict:
  """A preset as it looks in a season: summer's is the preset itself. Another season's keeps the preset's seed,
  so that the fields lie where they do in summer."""
  if season == "summer":
    return preset
  changes = OVERRIDES[season]
  out = {**preset, **{k: v for k, v in changes.items() if k not in ("shine", "front")}}
  out["shine"] = {**preset["shine"], **changes.get("shine", {})}
  out["front"] = {**preset["front"], **changes.get("front", {})}
  out["season"] = season
  return out


class GroundError(ValueError):
  pass


def load_gray(path: str):
  image = open_image(path, GroundError)
  if image.mode in ("I;16", "I;16L", "I;16B", "I;16N", "I"):
    return np.asarray(image, dtype=np.float64) / 65535.0
  return np.asarray(image.convert("L"), dtype=np.float64) / 255.0


def load_rgb(path: str):
  image = open_image(path, GroundError)
  return np.asarray(image.convert("RGB"), dtype=np.float32) / 255.0


def at_texels(image, pixels: int, order: int = 1):
  """Samples an image whose corner pixels' centers lie on the terrain's corners at the centers of a
  texture's texels, whose edges lie on them, bilinearly, or by the spline of the order."""
  from scipy.ndimage import map_coordinates
  h, w = image.shape[:2]
  rows = (np.arange(pixels) + 0.5) / pixels * (h - 1)
  cols = (np.arange(pixels) + 0.5) / pixels * (w - 1)
  r, c = np.meshgrid(rows.astype(np.float32), cols.astype(np.float32), indexing="ij")
  if image.ndim == 2:
    return map_coordinates(image, (r, c), order=order, mode="nearest").astype(np.float32)
  return np.dstack([map_coordinates(image[..., k], (r, c), order=order, mode="nearest") for k in range(image.shape[2])])


def noise(rng, pixels: int, size: float, wavelength: float):
  """Smooth noise from about -1 to 1, with features about `wavelength` units across."""
  from scipy.ndimage import zoom
  coarse = max(4, int(round(size / wavelength)) + 3)
  field = zoom(rng.standard_normal((coarse, coarse)), pixels / coarse, order=3, grid_mode=True, mode="grid-wrap")
  field = field[:pixels, :pixels]
  return (field / (2.5 * field.std())).astype(np.float32)


def ice_sheet(seed: int, pixels: int, big: float, share: float):
  """How much of the water is ice, from 0 to 1: patches of it, about `share` of the whole, the same for the texture
  and its specular map."""
  rng = np.random.default_rng(seed + 53)
  return smoothstep(-0.1, 0.2, noise(rng, pixels, big, 90.0) + 2.0 * (share - 0.5) + 0.25 * noise(rng, pixels, big, 25.0))


class Fields:
  """The fields: parcels of land around jittered points, most of them farmed in strips of one crop each.

  Strips run with the lie of the land, which turns slowly from parcel to parcel. Each parcel grows a few
  crops, and each strip one of them, by a hash of the parcel and the strip. Where a texel straddles the
  edge of a strip or of a parcel, it takes the colours on either side as they cover it, so that the edges
  are smooth rather than stepped.
  """

  def __init__(self, rng, size, preset):
    from scipy.ndimage import gaussian_filter
    self.preset = preset
    self.spacing = preset["parcel"]
    self.lo = (int(np.floor(-size[0] / 2 / self.spacing)) - 2, int(np.floor(-size[1] / 2 / self.spacing)) - 2)
    self.span = (int(np.ceil(size[0] / self.spacing)) + 5, int(np.ceil(size[1] / self.spacing)) + 5)
    shape = (self.span[1], self.span[0])
    self.jitter = rng.uniform(0.1, 0.9, (2,) + shape).astype(np.float32)
    run = gaussian_filter(rng.standard_normal(shape), 2.0, mode="wrap")
    self.angle = run / run.std() * np.pi / 2 + rng.uniform(-1, 1, shape) * preset["strip_turn"]
    self.width = rng.uniform(*preset["strip_width"], shape)
    self.striped = rng.random(shape) < preset["strips"]
    self.phase = rng.random(shape)
    self.tint = rng.uniform(-1, 1, shape).astype(np.float32)
    self.spacings = rng.uniform(*preset["row_spacing"], shape).astype(np.float32)
    colours = np.array([c[0] for c in preset["crops"]], dtype=np.float32) / 255.0
    self.colours = colours.mean(axis=0) + preset["contrast"] * (colours - colours.mean(axis=0))
    self.heights = np.array([c[2] for c in preset["crops"]], dtype=np.float32)
    self.rows = np.array([c[3] for c in preset["crops"]], dtype=np.float32)
    weights = np.cumsum([c[1] for c in preset["crops"]])
    self.grown = np.searchsorted(weights / weights[-1], rng.random((shape[0] * shape[1], preset["crops_per_parcel"])))

  def crop(self, cx, cy, strip):
    """The colour of a strip of a parcel, the height of its crop, and how plainly its rows show, as RGBHR."""
    parcel = cy.astype(np.int64) * self.span[0] + cx
    h = (parcel * 73856093) ^ ((strip + 1000003) * 19349663)
    h = (h ^ (h >> 13)) * 1274126177
    h = (h ^ (h >> 16)) & 0x7fffffff
    pick = np.where((h >> 9) % 1000 < self.preset["main_crop"] * 1000, 0, h % self.preset["crops_per_parcel"])
    crop = self.grown[parcel, pick]
    shade = 1.0 + self.preset["variation"] * (0.5 * ((h >> 17) % 1000 / 500.0 - 1.0) + 0.5 * self.tint[cy, cx])
    return np.concatenate((self.colours[crop] * shade[..., None], self.heights[crop][..., None],
                           self.rows[crop][..., None]), axis=-1)

  def parcel(self, cx, cy, x, y, texel):
    """The colour of a parcel at each point, its crops' height, and how plainly their rows show, as RGBHR,
    its strips' edges smoothed over a texel."""
    theta = self.angle[cy, cx]
    width = self.width[cy, cx]
    along = (x * np.cos(theta) + y * np.sin(theta)) / width + self.phase[cy, cx]
    strip = np.floor(along)
    frac = along - strip
    striped = self.striped[cy, cx]
    strip = np.where(striped, strip, 0).astype(np.int64)
    beside = np.where(frac < 0.5, strip - 1, strip + 1)
    cover = np.where(striped, np.clip(0.5 + np.minimum(frac, 1 - frac) * width / texel, 0.5, 1.0), 1.0)
    return self.crop(cx, cy, strip) * cover[..., None] + self.crop(cx, cy, beside) * (1 - cover[..., None])

  def colour(self, x, y, texel):
    """The colour of the fields at each point, their crops' height, and how plainly their rows show, as
    RGBHR, the parcels' edges smoothed over a texel; then, of the nearest parcel, the distance to its
    edge, the point's distance across its rows, the rows' spacing and the parcel's tint, from -1 to 1."""
    gx, gy = x / self.spacing, y / self.spacing
    ax, ay = np.floor(gx).astype(np.int32), np.floor(gy).astype(np.int32)
    inf = np.full(x.shape, np.inf, dtype=np.float32)
    best, second = inf, inf.copy()
    best_xy = [np.zeros(x.shape, dtype=np.int32) for _ in range(4)]
    second_xy = [np.zeros(x.shape, dtype=np.int32) for _ in range(4)]
    for dy in (-1, 0, 1):
      for dx in (-1, 0, 1):
        cx, cy = ax + dx - self.lo[0], ay + dy - self.lo[1]
        px, py = ax + dx + self.jitter[0, cy, cx], ay + dy + self.jitter[1, cy, cx]
        d = (gx - px) ** 2 + (gy - py) ** 2
        nearest, nearer = d < best, d < second
        second = np.where(nearest, best, np.where(nearer, d, second))
        for k, (old, new) in enumerate(zip(best_xy, (cx, cy, px, py))):
          second_xy[k] = np.where(nearest, old, np.where(nearer, new, second_xy[k]))
        for k, new in enumerate((cx, cy, px, py)):
          best_xy[k] = np.where(nearest, new, best_xy[k])
        best = np.where(nearest, d, best)
    # the distance to the edge between the nearest parcel and the next, in units
    (cx1, cy1, px1, py1), (cx2, cy2, px2, py2) = best_xy, second_xy
    apart = np.hypot(px2 - px1, py2 - py1)
    edge = (second - best) / (2 * np.maximum(apart, 1e-6)) * self.spacing
    cover = np.clip(0.5 + edge / texel, 0.5, 1.0)[..., None]
    blend = self.parcel(cx1, cy1, x, y, texel) * cover + self.parcel(cx2, cy2, x, y, texel) * (1 - cover)
    theta = self.angle[cy1, cx1]
    across = x * np.cos(theta) + y * np.sin(theta)
    extra = np.stack((edge, across, self.spacings[cy1, cx1], self.tint[cy1, cx1]), axis=-1)
    return np.concatenate((blend, extra.astype(np.float32)), axis=-1)


def ground(heights, terrain, size, z_range, pixels: int, preset: dict, seed: int, front=None, sites=None):
  """The mega-map, `pixels` square, as an array of RGB from 0 to 1; the height of the crops, their rows
  and the hedges at its texels, in units; and the terrain map's roads, woods and rivers at them, as the
  woods are painted, or None without a terrain map.

  `front` is a mask of no man's land over the terrain's extent, as `terrainfu front` draws: wherever it is
  white the fields give way to cratered, trench-cut earth, and the crops' height to the craters', and the
  woods to stumps. The `Front` painted is then a fourth of the terrain's maps returned, for `relief`.

  `sites` are gun sites, as `terrainfu.sites` loads them: each is painted over the fields, the woods and the
  roads, a clearing of trampled earth with its track to the nearest road, its pits and its blast, and its
  clearing returned with the roads, so that `relief` lays it flat and shines it as a road."""
  from scipy.ndimage import gaussian_filter
  rng = np.random.default_rng(seed)
  sx, sy = size
  lo, hi = z_range
  big = max(sx, sy)

  # the texels' centers in the world, rows from the north, painted a band of rows at a time
  xs = (-sx / 2 + (np.arange(pixels) + 0.5) / pixels * sx).astype(np.float32)
  ys = (sy / 2 - (np.arange(pixels) + 0.5) / pixels * sy).astype(np.float32)
  texel = sx / pixels
  farm = Fields(rng, size, preset)
  colour = np.empty((pixels, pixels, 3), dtype=np.float32)
  crops = np.empty((pixels, pixels), dtype=np.float32)
  amplitude = np.empty((pixels, pixels), dtype=np.float32)
  edges = np.empty((pixels, pixels), dtype=np.float32)
  furrows = np.empty((pixels, pixels), dtype=np.float32)
  tramlines = np.empty((pixels, pixels), dtype=np.float32)
  for row in range(0, pixels, 256):
    x, y = np.meshgrid(xs, ys[row:row + 256])
    f = farm.colour(x, y, texel)
    band = slice(row, row + 256)
    colour[band], crops[band], edges[band] = f[..., :3], f[..., 3], f[..., 5]
    amplitude[band] = 0.7 + 0.5 * f[..., 8]
    # rows run with the strips, a crop's as ridges, a ploughed field's as furrows; the sprayer's
    # tramlines run every eighth row, in the crops that stand
    turns = f[..., 6] / f[..., 7]
    furrows[band] = f[..., 4] * np.cos(2 * np.pi * turns)
    tramlines[band] = f[..., 4] * smoothstep(0.9, 1.0, np.cos(2 * np.pi * turns / 8)) * np.minimum(1.0, f[..., 3] * 2)
  del x, y, f

  vary = 1.0 + preset["variation"] * (noise(rng, pixels, big, 1200.0) + 0.5 * noise(rng, pixels, big, 250.0))
  colour *= vary[..., None]
  del vary

  # the fields' own texture: patches of lighter, warmer, drier ground and darker, greener, damper, then
  # fine grain, each field with a strength of its own
  mottle = 0.5 * noise(rng, pixels, big, 500.0) + 0.8 * noise(rng, pixels, big, 150.0) + \
           0.6 * noise(rng, pixels, big, 45.0) + 0.4 * noise(rng, pixels, big, 14.0)
  mottle *= preset["mottle"] * amplitude
  del amplitude
  grain = gaussian_filter(rng.standard_normal((pixels, pixels)).astype(np.float32), 0.6)
  grain *= preset["grain"] / grain.std()
  light = 1.0 + mottle + grain + preset["rows"] * furrows + preset["tramlines"] * tramlines
  warm = 0.2 * mottle
  colour[..., 0] *= light + warm
  colour[..., 1] *= light
  colour[..., 2] *= light - warm
  del mottle, grain, light, warm
  crops += preset["row_relief"] * furrows
  snow = preset.get("snow", 0.0)
  rows = furrows if snow else None
  del furrows, tramlines

  def paint(where, rgb):
    nonlocal colour
    colour += (np.asarray(rgb, dtype=np.float32) / 255.0 - colour) * where[..., None]

  # a hedge along the edges of the parcels, with gaps
  hedge_colour, half, tall = preset["hedge"]
  hedge = smoothstep(half, 0.3 * half, edges) * smoothstep(-0.6, 0.0, noise(rng, pixels, big, 300.0))
  hedge *= 0.8 + 0.2 * noise(rng, pixels, big, 20.0)
  paint(hedge * 0.9, hedge_colour)
  crops += hedge * tall
  hedged = hedge if snow else None
  del edges, hedge

  # the slope of the ground, in degrees
  h, w = heights.shape
  gy, gx = np.gradient(lo + (hi - lo) * heights, sy / (h - 1), sx / (w - 1))
  slope = at_texels(np.degrees(np.arctan(np.hypot(gx, gy))), pixels)
  paint(smoothstep(*preset["bare_slope"], slope) * 0.7, preset["chalk"])

  # snow, laid after the fields' colours and their texture, so that their strips, furrows and hedges show faintly
  # through it, and not so thickly on the steepest slopes; the seasons' own noise has a stream of its own, so that they
  # paint the fields as summer does
  srng = np.random.default_rng(seed + 31)
  lay_snow = None
  if snow:
    white = np.array(preset["snow_colour"], dtype=np.float32) / 255.0
    cover = snow * (1.0 - 0.65 * smoothstep(26.0, 44.0, slope)) * (0.94 + 0.06 * noise(srng, pixels, big, 160.0))
    cover = (cover * (1.0 - 0.55 * hedged)).astype(np.float32)
    drift = 1.0 + 0.025 * noise(srng, pixels, big, 40.0) + 0.04 * rows
    del hedged, rows

    def lay_snow():
      nonlocal colour
      colour += (white * drift[..., None] - colour) * cover[..., None]
  del slope

  if terrain is None and (front is not None or sites):
    terrain = np.zeros((2, 2, 3), dtype=np.float32)
  if terrain is None and lay_snow:
    lay_snow()
  if terrain is not None:
    scene = at_texels(terrain, pixels)
    roads, woods, rivers = scene[..., 0], scene[..., 1], scene[..., 2]
    banks = np.clip(gaussian_filter(rivers, 20.0 * pixels / sx) * 4.0, 0.0, 1.0)
    paint(banks * 0.8, preset["wet_meadow"])
    if lay_snow:
      lay_snow()
    # the terrain map keeps its woods off the roads and rivers that cross them, but the forest floor runs
    # on under their edges, so that the water and the roads, painted over it, meet it without a seam
    from scipy.ndimage import maximum_filter
    near = np.maximum(roads, rivers) > 0.02
    woods = np.where(near, maximum_filter(woods, size=7), woods)
    if front is not None:
      # no fields, hedges or woods in no man's land: the earth is painted over them, after the woods and
      # before the roads and water, which cross it
      shelled = Front(front, size, pixels, preset, seed, woods, rivers)
      woods = woods * (1.0 - shelled.alpha)
    canopy = smoothstep(0.3, 0.7, woods)
    paint(canopy * (0.85 + 0.15 * noise(rng, pixels, big, 60.0)), preset["forest_floor"])
    if "woods_palette" in preset:
      # the crowns turn, a tree at a time and a stand at a time
      palette = np.array(preset["woods_palette"], dtype=np.float32) / 255.0
      at = np.clip(0.5 + 0.5 * (0.8 * noise(srng, pixels, big, 110.0) + 0.5 * noise(srng, pixels, big, 400.0)), 0.0, 1.0)
      at *= len(palette) - 1
      first = np.minimum(at.astype(np.int32), len(palette) - 2)
      turned = palette[first] + (palette[first + 1] - palette[first]) * (at - first)[..., None]
      colour += (turned - colour) * (canopy * 0.92)[..., None]
      del at, first, turned
    # the crowns, dappled
    colour *= (1.0 + canopy * (0.35 * noise(rng, pixels, big, 18.0) + 0.2 * noise(rng, pixels, big, 7.0)))[..., None]
    if snow:
      # snow among the bare trees, in specks
      speck = smoothstep(-0.2, 0.5, noise(srng, pixels, big, 9.0) + 0.4 * noise(srng, pixels, big, 3.0))
      colour += (white - colour) * (canopy * preset["woods_snow"] * speck)[..., None]
      del speck
    del canopy
    if front is not None:
      colour += (shelled.colour - colour) * shelled.alpha[..., None]
      crops *= 1.0 - shelled.alpha
      crops += shelled.height
      # a road through the front is churned, and broken by craters, but still shows
      track = smoothstep(0.25, 0.75, roads) * (1.0 - 0.7 * shelled.alpha)
    else:
      track = smoothstep(0.25, 0.75, roads)
    if preset.get("ruts"):
      # a road in snow is a dark, trodden line, ruts darker and lighter by turns
      worn = np.clip(0.5 + 0.9 * noise(srng, pixels, big, 5.0) + 0.5 * noise(srng, pixels, big, 30.0), 0.0, 1.0)
      road = np.array(preset["road"], dtype=np.float32) / 255.0
      colour += (road * (1.15 - preset["ruts"] * worn[..., None]) - colour) * track[..., None]
    else:
      paint(track, preset["road"])
    if sites:
      # the gun sites, over the roads that their tracks leave, so that a road does not paint out a pit
      clearing, pits, blast = gunsites.layers(sites, xs, ys, terrain, size)
      site = preset["site"]
      paint(clearing * 0.95, site["earth"])
      paint(blast * 0.5, site["blast"])
      paint(pits * 0.85, site["spoil"])
      crops *= 1.0 - clearing
      crops += pits * site["parapet"]
      roads = np.maximum(roads, clearing)
      del clearing, pits, blast
    paint(smoothstep(0.25, 0.75, rivers), preset["water"])
    if preset.get("ice"):
      paint(smoothstep(0.25, 0.75, rivers) * ice_sheet(seed, pixels, big, preset["ice"]), preset["ice_colour"])
    maps = (roads, woods, rivers) + ((shelled,) if front is not None else ())
    return np.clip(colour, 0.0, 1.0), crops, maps

  return np.clip(colour, 0.0, 1.0), crops, None


def relief(heights, crops, terrain, size, z_range, cell: float, pixels: int, preset: dict, seed: int):
  """The mega-map's normal map and specular map, `pixels` square, as arrays of RGB from 0 to 1, and its
  height, from 0, the lowest, to 1, the highest, which parallax reads from a normal map's alpha.

  The normal map is in the texture's space, its red along the texture's s, east, and its green along
  its t, south, down the image, as the engine's tangents run. Its relief is the land's finer than its
  cells, whose faces show the rest, and what stands on it or is sunk into it: the crops, the woods,
  and the rivers and roads.
  """
  from scipy.ndimage import gaussian_filter
  rng = np.random.default_rng(seed + 1)
  sx, sy = size
  lo, hi = z_range
  texel = sx / pixels

  land = lo + (hi - lo) * at_texels(heights, pixels, order=3)
  height = (land - gaussian_filter(land, 0.5 * cell / texel)) * preset["relief"]
  del land

  amplitude, wavelength = preset["undulation"]
  # snow smooths the land: the rows, hedges and the land's undulation are filled in, and softened
  snow = preset.get("snow", 0.0)
  height += amplitude * (1.0 - 0.6 * snow) * noise(rng, pixels, max(sx, sy), wavelength) + crops * (1.0 - 0.8 * snow)
  if snow:
    height += snow * 0.7 * (gaussian_filter(height, 1.5) - height)

  shine = preset["shine"]
  specular = np.full((pixels, pixels), shine["fields"], dtype=np.float32)

  if terrain is not None:
    roads, woods, rivers = terrain[:3]
    stand, lumps, crown = preset["canopy"]
    canopy = gaussian_filter(smoothstep(0.3, 0.7, woods), 1.5)
    height += canopy * (stand + lumps * noise(rng, pixels, max(sx, sy), crown))
    height -= gaussian_filter(smoothstep(0.25, 0.75, rivers), 1.0) * preset["river_depth"]
    height -= gaussian_filter(smoothstep(0.25, 0.75, roads), 1.0) * preset["road_depth"]

    specular += (shine["woods"] - specular) * canopy
    specular += (shine["roads"] - specular) * smoothstep(0.25, 0.75, roads)
    if len(terrain) > 3:
      shelled = terrain[3]
      specular += (shelled.specular - specular) * shelled.alpha
    water = smoothstep(0.25, 0.75, rivers)
    specular += (shine["water"] - specular) * water
    if preset.get("ice"):
      specular += (shine["ice"] - specular) * water * ice_sheet(seed, pixels, max(sx, sy), preset["ice"])

  south, east = np.gradient(height, texel)
  normal = np.dstack((-east, -south, np.ones_like(east)))
  normal /= np.linalg.norm(normal, axis=2, keepdims=True)

  lowest, highest = float(height.min()), float(height.max())
  height = ((height - lowest) / (highest - lowest)) if highest > lowest else np.zeros_like(height)

  return normal * 0.5 + 0.5, np.repeat(specular[..., None], 3, axis=2), height.astype(np.float32)



def save_with_height(normal, height, path: str) -> None:
  """Writes a normal map as a PNG with the height in its alpha, as matfu merges them, where parallax reads it."""
  from PIL import Image
  rgba = np.dstack((normal, height))
  Image.fromarray(np.round(np.clip(rgba, 0.0, 1.0) * 255).astype(np.uint8), "RGBA").save(path, optimize=True)

EPILOG = ("The texture's first texel lies at the terrain's north-west corner, where the heightmap's first pixel "
          "lies. Stretch it over the terrain with `terrainfu brushes --texture-span`.")


def add_arguments(p):
  p.add_argument("heightmap", help="a grayscale heightmap, 16 or 8 bit")
  p.add_argument("output", help="the JPEG to write")
  p.add_argument("--size", type=float, nargs=2, required=True, metavar=("X", "Y"), help="the terrain's extent, square")
  p.add_argument("--z-range", type=float, nargs=2, required=True, metavar=("MIN", "MAX"),
                 help="the z of the heightmap's black and white")
  p.add_argument("--terrain", help="a terrain map over the same extent: roads (R), woods (G), rivers (B)")
  p.add_argument("--pixels", type=int, default=4096, help="the texture's width and height (default 4096)")
  p.add_argument("--preset", choices=sorted(PRESETS), default="farmland", help="the ground's kind (default farmland)")
  p.add_argument("--season", choices=SEASONS, default="summer",
                 help="the ground's season (default summer, the preset as it is): autumn, with stubble, fresh ploughland "
                      "and turned woods; winter, under snow; or spring, in fresh greens. The fields lie where they do in summer")
  p.add_argument("--seed", type=int, help="the random seed (default: the preset's)")
  p.add_argument("--front", metavar="MASK",
                 help="a grayscale mask over the same extent, as `terrainfu front` draws: where it is white, paint no man's "
                      "land, cratered and trench-cut, in place of the fields, fading out where it does")
  p.add_argument("--sites", metavar="FILE",
                 help="a map's gun sites, one to a line, X Y ANGLE GUNS: paint each one's clearing of trampled earth, its "
                      "track to the nearest road of --terrain, its pits and the blast before its muzzles")
  p.add_argument("--quality", type=int, default=90, help="the JPEG's quality (default 90)")
  p.add_argument("--normalmap", metavar="IMAGE",
                 help="also write the mega-map's normal map: a PNG holds the relief's height in its alpha, which "
                      "parallax reads, as matfu merges a heightmap into a normal map; a JPEG holds none")
  p.add_argument("--specularmap", metavar="JPEG", help="also write the mega-map's specular map")
  p.add_argument("--cell", type=float, default=128.0,
                 help="the terrain's cell, as `terrainfu brushes`'s, whose relief its faces show, and the normal map does "
                      "not (default 128)")


def save(rgb, path: str, quality: int):
  from PIL import Image
  Image.fromarray(np.round(np.clip(rgb, 0.0, 1.0) * 255).astype(np.uint8), "RGB").save(path, quality=quality, optimize=True)


def run(args) -> int:
  preset = season_preset(PRESETS[args.preset], args.season)
  seed = preset["seed"] if args.seed is None else args.seed
  try:
    if args.pixels < 16:
      raise GroundError("the texture needs at least 16 pixels across")
    if args.cell <= 0:
      raise GroundError("the cell must be larger than 0")
    if args.size[0] != args.size[1] or args.size[0] <= 0:
      raise GroundError("the terrain's extent must be square: woods, villages and fields are sized from its x")
    heights = load_gray(args.heightmap)
    terrain = load_rgb(args.terrain) if args.terrain else None
    front = load_gray(args.front) if args.front else None
    sites = gunsites.load(args.sites) if args.sites else None
    rgb, crops, masks = ground(heights, terrain, args.size, args.z_range, args.pixels, preset, seed, front, sites)
    save(rgb, args.output, args.quality)
    del rgb
    if args.normalmap or args.specularmap:
      normal, specular, height = relief(heights, crops, masks, args.size, args.z_range, args.cell, args.pixels, preset, seed)
      if args.normalmap:
        if args.normalmap.lower().endswith(".png"):
          save_with_height(normal, height, args.normalmap)
        else:
          save(normal, args.normalmap, args.quality)
      if args.specularmap:
        save(specular, args.specularmap, args.quality)
  except (GroundError, gunsites.SitesError, OSError) as e:
    print(f"terrainfu ground: {e}", file=sys.stderr)
    return 1
  print(f"terrainfu ground: wrote {args.output}, {args.pixels} x {args.pixels}, {args.preset}, {args.season}, seed {seed}", file=sys.stderr)
  return 0

